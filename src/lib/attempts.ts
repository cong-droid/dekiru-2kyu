import type { ExamScore } from "./examSections";
import { getSupabase, isSupabaseConfigured } from "./supabase";
import type { Id } from "./types";

/**
 * Lịch sử điểm thi thử trọn một đề — CHỈ khi đã đăng nhập: bảng `exam_attempts` (supabase/exam_attempts.sql)
 * + bản đệm localStorage của tài khoản đó (xoá theo src/lib/localStore.ts).
 * Chưa chạy SQL / mất mạng → giữ trên máy (`sent` = false), gửi lại ở lần `syncAttempts` sau.
 */
const KEY = "dekiru.attempts.v1";
const EVT = "dekiru-attempts";
/** Số lần thi gần nhất lấy về khi đồng bộ (mọi đề). */
const SYNC_LIMIT = 500;

export interface AttemptSection {
  from: number;
  to: number;
  need: number;
  answered: number;
  correct: number;
}

export interface Attempt {
  id: string;
  examId: string;
  score: number;
  max: number;
  passMark: number;
  sections: AttemptSection[];
  durationSec: number;
  /** ISO */
  takenAt: string;
  /** Đã có trên tài khoản. */
  sent: boolean;
}

function parse(snapshot: string | null): Attempt[] {
  try {
    const v = JSON.parse(snapshot || "[]");
    return Array.isArray(v) ? (v as Attempt[]) : [];
  } catch {
    return [];
  }
}

const readLocal = () => parse(localStorage.getItem(KEY));

function writeLocal(list: Attempt[]) {
  try {
    localStorage.setItem(KEY, JSON.stringify(list));
    window.dispatchEvent(new Event(EVT));
  } catch {
    /* hết dung lượng / chế độ riêng tư: bỏ qua */
  }
}

/* ---------- Đọc trong lúc render (useSyncExternalStore) ---------- */
export function subscribeAttempts(cb: () => void) {
  window.addEventListener(EVT, cb);
  window.addEventListener("storage", cb);
  return () => {
    window.removeEventListener(EVT, cb);
    window.removeEventListener("storage", cb);
  };
}
export const attemptsSnapshot = () => localStorage.getItem(KEY) ?? "[]";

/** id đề → các lần thi, cũ trước mới sau. */
export function attemptsByExam(snapshot: string | null): Map<string, Attempt[]> {
  const m = new Map<string, Attempt[]>();
  for (const a of parse(snapshot).sort((x, y) => Date.parse(x.takenAt) - Date.parse(y.takenAt))) {
    m.set(a.examId, [...(m.get(a.examId) ?? []), a]);
  }
  return m;
}

/* ---------- Ghi ---------- */
function newId() {
  if (typeof crypto.randomUUID === "function") return crypto.randomUUID();
  // http:// trong mạng nội bộ không có randomUUID
  const b = crypto.getRandomValues(new Uint8Array(16));
  b[6] = (b[6] & 0x0f) | 0x40;
  b[8] = (b[8] & 0x3f) | 0x80;
  const h = Array.from(b, (x) => x.toString(16).padStart(2, "0")).join("");
  return `${h.slice(0, 8)}-${h.slice(8, 12)}-${h.slice(12, 16)}-${h.slice(16, 20)}-${h.slice(20)}`;
}

export function recordAttempt(examId: Id, s: ExamScore, durationSec: number, userId?: string | null) {
  if (!userId) return;
  const attempt: Attempt = {
    id: newId(),
    examId: String(examId),
    score: s.score,
    max: s.max,
    passMark: s.passMark,
    sections: s.sections.map((r) => ({
      from: r.section.from,
      to: r.section.to,
      need: r.need,
      answered: r.answered,
      correct: r.correct,
    })),
    durationSec: Math.max(0, Math.round(durationSec)),
    takenAt: new Date().toISOString(),
    sent: false,
  };
  writeLocal([...readLocal(), attempt]);
  void syncAttempts(userId);
}

/* ---------- Đồng bộ Supabase ---------- */
let tableMissing = false;
let queue: Promise<void> = Promise.resolve();

/** Gửi các lần thi chưa gửi được rồi lấy lịch sử từ tài khoản. Chạy lần lượt để không ghi đè nhau. */
export function syncAttempts(userId: string): Promise<void> {
  queue = queue.then(() => run(userId)).catch((e) => console.warn("Không đồng bộ được lịch sử thi thử:", e));
  return queue;
}

/** Trong lúc chờ mạng có thể đã đăng xuất / đổi tài khoản → không ghi vào bản đệm của người khác. */
const stillOwner = (userId: string) => localStorage.getItem("dekiru.owner") === userId;

function isMissingTable(err: { code?: string }) {
  return err.code === "42P01" || err.code === "PGRST205";
}

interface Row {
  id: string;
  exam_id: Id;
  score: number;
  max_score: number;
  pass_mark: number;
  sections: AttemptSection[] | null;
  duration_sec: number;
  taken_at: string;
}

async function run(userId: string) {
  if (!isSupabaseConfigured || tableMissing || !stillOwner(userId)) return;
  const sb = getSupabase();
  for (const a of readLocal().filter((x) => !x.sent)) {
    const { error } = await sb.from("exam_attempts").insert({
      id: a.id,
      user_id: userId,
      exam_id: a.examId,
      score: a.score,
      max_score: a.max,
      pass_mark: a.passMark,
      sections: a.sections,
      duration_sec: a.durationSec,
      taken_at: a.takenAt,
    });
    if (error && isMissingTable(error)) {
      tableMissing = true;
      return;
    }
    // 23505 = lần gửi trước đã tới nơi
    if (error && error.code !== "23505") {
      console.warn("Không gửi được điểm thi thử:", error.code, error.message);
      continue;
    }
    if (!stillOwner(userId)) return;
    writeLocal(readLocal().map((x) => (x.id === a.id ? { ...x, sent: true } : x)));
  }
  const { data, error } = await sb
    .from("exam_attempts")
    .select("id, exam_id, score, max_score, pass_mark, sections, duration_sec, taken_at")
    .eq("user_id", userId)
    .order("taken_at", { ascending: false })
    .limit(SYNC_LIMIT);
  if (error) {
    if (isMissingTable(error)) tableMissing = true;
    else console.warn("Không đọc được lịch sử thi thử:", error.code, error.message);
    return;
  }
  if (!stillOwner(userId)) return;
  const remote = ((data as Row[] | null) ?? []).map(
    (r): Attempt => ({
      id: r.id,
      examId: String(r.exam_id),
      score: r.score,
      max: r.max_score,
      passMark: r.pass_mark,
      sections: r.sections ?? [],
      durationSec: r.duration_sec,
      takenAt: r.taken_at,
      sent: true,
    }),
  );
  const ids = new Set(remote.map((r) => r.id));
  writeLocal([...remote, ...readLocal().filter((x) => !x.sent && !ids.has(x.id))]);
}
