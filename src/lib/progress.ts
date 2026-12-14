import { getSupabase, isSupabaseConfigured } from "./supabase";
import type { Id, ProgressEntry, QuizStyle } from "./types";

const KEY = "dekiru.progress.v1";

type Store = Record<string, ProgressEntry>;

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

export interface AnswerRecord {
  questionId: Id;
  selected: number;
  isCorrect: boolean;
}

/** Lưu kết quả: luôn vào localStorage; nếu có userId thì đồng bộ thêm lên bảng user_progress. */
export async function recordAnswers(records: AnswerRecord[], mode: QuizStyle, userId?: string | null) {
  if (!records.length) return;
  const store = readLocal();
  const now = new Date().toISOString();
  for (const r of records) {
    const k = String(r.questionId);
    const prev = store[k];
    store[k] = {
      selected: r.selected,
      isCorrect: r.isCorrect,
      wrongCount: (prev?.wrongCount ?? 0) + (r.isCorrect ? 0 : 1),
      updatedAt: now,
    };
  }
  writeLocal(store);

  if (!userId || !isSupabaseConfigured || records.every((r) => String(r.questionId).startsWith("s"))) return;
  const sb = getSupabase();
  await Promise.all(
    records
      .filter((r) => !String(r.questionId).startsWith("s"))
      .map(async (r) => {
        try {
          const { data: existing } = await sb
            .from("user_progress")
            .select("id, wrong_count")
            .eq("user_id", userId)
            .eq("question_id", r.questionId)
            .maybeSingle();
          const row = {
            user_id: userId,
            question_id: r.questionId,
            selected_answer: r.selected - 1, // lưu cùng quy ước với correct_answer (từ 0)
            is_correct: r.isCorrect,
            wrong_count: (existing?.wrong_count ?? 0) + (r.isCorrect ? 0 : 1),
            mode,
            updated_at: now,
          };
          if (existing) await sb.from("user_progress").update(row).eq("id", existing.id);
          else await sb.from("user_progress").insert(row);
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
}

/**
 * Kho câu hay sai: các câu đã từng sai và lần gần nhất vẫn sai.
 * Gộp dữ liệu máy này với dữ liệu tài khoản (nếu đăng nhập), ưu tiên bản mới hơn.
 */
export async function getWrongBank(userId?: string | null): Promise<WrongItem[]> {
  const merged = new Map<string, { isCorrect: boolean; wrongCount: number; updatedAt: string }>();
  for (const [k, v] of Object.entries(readLocal())) merged.set(k, v);

  if (userId) {
    try {
      const { data } = await getSupabase()
        .from("user_progress")
        .select("question_id, is_correct, wrong_count, updated_at")
        .eq("user_id", userId);
      for (const r of data ?? []) {
        const k = String(r.question_id);
        const cur = merged.get(k);
        const remote = { isCorrect: !!r.is_correct, wrongCount: r.wrong_count ?? 0, updatedAt: r.updated_at ?? "" };
        if (!cur || remote.updatedAt > cur.updatedAt) {
          merged.set(k, { ...remote, wrongCount: Math.max(remote.wrongCount, cur?.wrongCount ?? 0) });
        }
      }
    } catch {
      /* offline — dùng dữ liệu máy */
    }
  }

  return [...merged.entries()]
    .filter(([, v]) => v.wrongCount > 0 && !v.isCorrect)
    .map(([questionId, v]) => ({ questionId, wrongCount: v.wrongCount, updatedAt: v.updatedAt }))
    .sort((a, b) => b.wrongCount - a.wrongCount || b.updatedAt.localeCompare(a.updatedAt));
}

/* Cho useSyncExternalStore: snapshot là chuỗi localStorage (ổn định giữa các lần render). */
export function subscribeProgress(cb: () => void) {
  window.addEventListener("storage", cb);
  return () => window.removeEventListener("storage", cb);
}
export const progressSnapshot = () => localStorage.getItem(KEY) ?? "{}";

/** Thống kê nhanh cho trang chủ. */
export function statsFromSnapshot(snapshot: string | null) {
  let store: Store = {};
  try {
    store = JSON.parse(snapshot || "{}");
  } catch {}
  const all = Object.values(store);
  return {
    answered: all.length,
    correct: all.filter((e) => e.isCorrect).length,
    wrong: all.filter((e) => e.wrongCount > 0 && !e.isCorrect).length,
  };
}
