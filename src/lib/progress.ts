import { addDailyAnswers } from "./daily";
import { fetchQuestionCategories } from "./data";
import { getSupabase, isSupabaseConfigured } from "./supabase";
import type { Id, ProgressEntry, QuizStyle } from "./types";

const KEY = "dekiru.progress.v1";

type Store = Record<string, ProgressEntry>;

/* ---------- Ôn lặp lại ngắt quãng ----------
 * Sai → quay lại sau 1 ngày. Đúng (khi đến hạn) lần 1 → sau 3 ngày. Đúng lần 2 liên tiếp → rời kho.
 * Làm đúng khi chưa đến hạn không được tính (lịch giữ nguyên); làm sai lúc nào cũng đưa về đầu.
 */
const DAY_MS = 86_400_000;
/** Khoảng chờ (ngày) theo số lần đúng liên tiếp hiện có: 0 → 1 ngày, 1 → 3 ngày. */
export const REVIEW_INTERVAL_DAYS = [1, 3] as const;
/** Đúng liên tiếp đủ số lần này thì rời Kho câu sai. */
export const CLEAR_STREAK = REVIEW_INTERVAL_DAYS.length;

interface ReviewState {
  wrongCount: number;
  streakCorrect: number;
  nextReviewAt: string | null;
}

/** Chuẩn hoá bản ghi (kể cả dữ liệu cũ chưa có streak/nextReviewAt). */
function reviewState(e: Pick<ProgressEntry, "isCorrect" | "wrongCount" | "streakCorrect" | "nextReviewAt"> | undefined): ReviewState {
  if (!e) return { wrongCount: 0, streakCorrect: 0, nextReviewAt: null };
  return {
    wrongCount: e.wrongCount ?? 0,
    // Dữ liệu cũ: đã từng sai mà lần gần nhất đúng → trước đây đã rời kho, giữ nguyên như vậy.
    streakCorrect: e.streakCorrect ?? (e.wrongCount > 0 && e.isCorrect ? CLEAR_STREAK : 0),
    nextReviewAt: e.nextReviewAt ?? null,
  };
}

export function inWrongBank(s: ReviewState) {
  return s.wrongCount > 0 && s.streakCorrect < CLEAR_STREAK;
}

export function isDue(s: ReviewState, nowMs: number) {
  return !s.nextReviewAt || Date.parse(s.nextReviewAt) <= nowMs;
}

/** Trạng thái mới sau một lần trả lời. */
export function nextReviewState(prev: ReviewState, isCorrect: boolean, nowMs: number): ReviewState {
  if (!isCorrect) {
    return {
      wrongCount: prev.wrongCount + 1,
      streakCorrect: 0,
      nextReviewAt: new Date(nowMs + REVIEW_INTERVAL_DAYS[0] * DAY_MS).toISOString(),
    };
  }
  if (!inWrongBank(prev) || !isDue(prev, nowMs)) return prev;
  const streak = prev.streakCorrect + 1;
  return {
    wrongCount: prev.wrongCount,
    streakCorrect: streak,
    nextReviewAt: streak >= CLEAR_STREAK ? null : new Date(nowMs + REVIEW_INTERVAL_DAYS[streak] * DAY_MS).toISOString(),
  };
}

/* ---------- localStorage ---------- */
function readLocal(): Store {
  if (typeof window === "undefined") return {};
  try {
    return JSON.parse(localStorage.getItem(KEY) || "{}") as Store;
  } catch {
    return {};
  }
}

function writeLocal(s: Store) {
  try {
    localStorage.setItem(KEY, JSON.stringify(s));
    window.dispatchEvent(new Event("storage"));
  } catch {
    /* hết dung lượng / chế độ riêng tư — bỏ qua */
  }
}

/* ---------- Supabase: cột mới có thể chưa được thêm (chưa chạy supabase/spaced_review.sql) ---------- */
const REVIEW_COLS = ["next_review_at", "streak_correct"];
let reviewColsMissing = false;

function isMissingColumn(err: { code?: string; message?: string } | null) {
  if (!err) return false;
  return err.code === "42703" || err.code === "PGRST204" || REVIEW_COLS.some((c) => err.message?.includes(c));
}

interface RemoteRow {
  id?: Id;
  question_id?: Id;
  is_correct?: boolean | null;
  wrong_count?: number | null;
  updated_at?: string | null;
  next_review_at?: string | null;
  streak_correct?: number | null;
}

/** select có cột ôn tập; nếu DB chưa có cột thì đọc lại bằng các cột cũ. */
async function selectProgress(
  build: (cols: string) => PromiseLike<{ data: unknown; error: { code?: string; message?: string } | null }>,
  baseCols: string,
) {
  if (!reviewColsMissing) {
    const res = await build(`${baseCols}, ${REVIEW_COLS.join(", ")}`);
    if (!isMissingColumn(res.error)) return res;
    reviewColsMissing = true;
  }
  return build(baseCols);
}

function remoteToEntryFields(r: RemoteRow): Pick<ProgressEntry, "isCorrect" | "wrongCount" | "streakCorrect" | "nextReviewAt"> {
  const hasReview = r.streak_correct !== undefined && r.streak_correct !== null;
  return {
    isCorrect: !!r.is_correct,
    wrongCount: r.wrong_count ?? 0,
    streakCorrect: hasReview ? (r.streak_correct as number) : undefined,
    nextReviewAt: hasReview ? (r.next_review_at ?? null) : undefined,
  };
}

export interface AnswerRecord {
  questionId: Id;
  selected: number;
  isCorrect: boolean;
}

/**
 * Lưu kết quả — CHỈ khi đã đăng nhập: bảng user_progress + bản đệm localStorage của tài khoản đó.
 * Khách (không userId): không lưu gì (xem src/lib/localStore.ts).
 */
export async function recordAnswers(records: AnswerRecord[], mode: QuizStyle, userId?: string | null) {
  if (!records.length || !userId) return;
  const store = readLocal();
  const nowMs = Date.now();
  const now = new Date(nowMs).toISOString();
  for (const r of records) {
    const k = String(r.questionId);
    const prev = store[k];
    const next = nextReviewState(reviewState(prev), r.isCorrect, nowMs);
    store[k] = { selected: r.selected, isCorrect: r.isCorrect, updatedAt: now, ...next };
  }
  writeLocal(store);
  addDailyAnswers(records.length, userId);

  if (!isSupabaseConfigured || records.every((r) => String(r.questionId).startsWith("s"))) return;
  const sb = getSupabase();
  await Promise.all(
    records
      .filter((r) => !String(r.questionId).startsWith("s"))
      .map(async (r) => {
        try {
          const { data } = await selectProgress(
            (cols) => sb.from("user_progress").select(cols).eq("user_id", userId).eq("question_id", r.questionId).maybeSingle(),
            "id, is_correct, wrong_count",
          );
          const existing = data as RemoteRow | null;
          const next = nextReviewState(reviewState(existing ? remoteToEntryFields(existing) : undefined), r.isCorrect, nowMs);
          const base = {
            user_id: userId,
            question_id: r.questionId,
            selected_answer: r.selected - 1, // lưu cùng quy ước với correct_answer (từ 0)
            is_correct: r.isCorrect,
            wrong_count: next.wrongCount,
            mode,
            updated_at: now,
          };
          const write = (row: object) =>
            existing ? sb.from("user_progress").update(row).eq("id", existing.id!) : sb.from("user_progress").insert(row);
          if (!reviewColsMissing) {
            const { error } = await write({ ...base, streak_correct: next.streakCorrect, next_review_at: next.nextReviewAt });
            if (!isMissingColumn(error)) return;
            reviewColsMissing = true;
          }
          await write(base);
        } catch (e) {
          console.warn("Không lưu được tiến độ lên Supabase:", e);
        }
      }),
  );
}

export interface WrongItem {
  questionId: string;
  wrongCount: number;
  updatedAt: string;
  streakCorrect: number;
  nextReviewAt: string | null;
  due: boolean;
}

type Merged = Pick<ProgressEntry, "isCorrect" | "wrongCount" | "streakCorrect" | "nextReviewAt" | "updatedAt">;

/** Gộp dữ liệu máy này với dữ liệu tài khoản (nếu đăng nhập), ưu tiên bản mới hơn. */
async function mergedProgress(userId?: string | null): Promise<Map<string, Merged>> {
  const merged = new Map<string, Merged>();
  if (!userId) return merged; // khách: không có lịch sử
  for (const [k, v] of Object.entries(readLocal())) merged.set(k, v);

  if (userId && isSupabaseConfigured) {
    try {
      const { data } = await selectProgress(
        (cols) => getSupabase().from("user_progress").select(cols).eq("user_id", userId),
        "question_id, is_correct, wrong_count, updated_at",
      );
      for (const r of (data as RemoteRow[] | null) ?? []) {
        const k = String(r.question_id);
        const cur = merged.get(k);
        const remote: Merged = { ...remoteToEntryFields(r), updatedAt: r.updated_at ?? "" };
        if (!cur || remote.updatedAt > cur.updatedAt) {
          merged.set(k, { ...remote, wrongCount: Math.max(remote.wrongCount, cur?.wrongCount ?? 0) });
        }
      }
    } catch {
      /* offline — dùng dữ liệu máy */
    }
  }
  return merged;
}

/** Số câu khác nhau đã làm (gộp máy + tài khoản). */
export async function countAnswered(userId?: string | null): Promise<number> {
  return (await mergedProgress(userId)).size;
}

export interface CategoryStat {
  answered: number;
  correct: number;
}

/** Tỉ lệ đúng theo chuyên đề, tính theo lần trả lời gần nhất của mỗi câu. */
export async function getCategoryStats(userId?: string | null): Promise<Record<string, CategoryStat>> {
  const merged = await mergedProgress(userId);
  const cats = await fetchQuestionCategories([...merged.keys()]);
  const out: Record<string, CategoryStat> = {};
  for (const [id, e] of merged) {
    const c = cats.get(id);
    if (!c) continue;
    const s = (out[c] ??= { answered: 0, correct: 0 });
    s.answered++;
    if (e.isCorrect) s.correct++;
  }
  return out;
}

/**
 * Kho câu hay sai: các câu đã từng sai và chưa đúng đủ CLEAR_STREAK lần liên tiếp.
 * Gộp dữ liệu máy này với dữ liệu tài khoản (nếu đăng nhập), ưu tiên bản mới hơn.
 * Thứ tự: câu đến hạn trước (sai nhiều trước), rồi câu chưa đến hạn (gần hạn trước).
 */
export async function getWrongBank(userId?: string | null): Promise<WrongItem[]> {
  const merged = await mergedProgress(userId);
  const nowMs = Date.now();
  return [...merged.entries()]
    .map(([questionId, v]) => ({ questionId, updatedAt: v.updatedAt, ...reviewState(v) }))
    .filter(inWrongBank)
    .map((s) => ({ ...s, due: isDue(s, nowMs) }))
    .sort(
      (a, b) =>
        Number(b.due) - Number(a.due) ||
        (a.due
          ? b.wrongCount - a.wrongCount || b.updatedAt.localeCompare(a.updatedAt)
          : (a.nextReviewAt ?? "").localeCompare(b.nextReviewAt ?? "")),
    );
}

/* Cho useSyncExternalStore: snapshot là chuỗi localStorage (ổn định giữa các lần render). */
export function subscribeProgress(cb: () => void) {
  window.addEventListener("storage", cb);
  return () => window.removeEventListener("storage", cb);
}
export const progressSnapshot = () => localStorage.getItem(KEY) ?? "{}";

/** Thống kê nhanh cho trang chủ (dữ liệu máy này). `nowMs` để đếm số câu đến hạn ôn. */
export function statsFromSnapshot(snapshot: string | null, nowMs?: number | null) {
  let store: Store = {};
  try {
    store = JSON.parse(snapshot || "{}");
  } catch {}
  const all = Object.values(store);
  const bank = all.map(reviewState).filter(inWrongBank);
  return {
    answered: all.length,
    correct: all.filter((e) => e.isCorrect).length,
    wrong: bank.length,
    due: nowMs ? bank.filter((s) => isDue(s, nowMs)).length : 0,
  };
}
