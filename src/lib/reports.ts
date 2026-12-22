import type { Lang } from "./i18n";
import { getSupabase, isSupabaseConfigured } from "./supabase";
import type { Id } from "./types";

/**
 * Báo lỗi câu hỏi → bảng `reports` (supabase/reports.sql). Khách cũng gửi được; app chỉ có quyền insert,
 * `user_id` do DB tự điền. Chưa chạy SQL / mất mạng → `sendReport` trả về mã lỗi để giao diện báo chưa gửi được.
 */
export const REPORT_KINDS = ["translation", "answer", "furigana", "image", "other"] as const;
export type ReportKind = (typeof REPORT_KINDS)[number];
export const REPORT_NOTE_MAX = 500;

/** Id các câu máy này đã báo — chỉ để chặn gửi trùng, không phải lịch sử học nên không nằm trong HISTORY_KEYS. */
const REPORTED_KEY = "dekiru.reported";
const REPORTED_EVENT = "dekiru-reported";

export function subscribeReported(cb: () => void) {
  window.addEventListener(REPORTED_EVENT, cb);
  window.addEventListener("storage", cb);
  return () => {
    window.removeEventListener(REPORTED_EVENT, cb);
    window.removeEventListener("storage", cb);
  };
}

function readReported(): string[] {
  try {
    const v = JSON.parse(localStorage.getItem(REPORTED_KEY) || "[]");
    return Array.isArray(v) ? v.map(String) : [];
  } catch {
    return [];
  }
}

export const isReported = (id: Id) => readReported().includes(String(id));

/** Gửi được → null; hỏng → mã lỗi ngắn (mã của Supabase, hoặc NETWORK khi yêu cầu không tới được máy chủ). */
export async function sendReport(r: { questionId: Id; kind: ReportKind; note: string; lang: Lang }): Promise<string | null> {
  if (!isSupabaseConfigured) return "CONFIG";
  try {
    const { error, status } = await getSupabase()
      .from("reports")
      .insert({ question_id: r.questionId, kind: r.kind, note: r.note.trim().slice(0, REPORT_NOTE_MAX) || null, lang: r.lang });
    if (error) {
      console.warn("Không gửi được báo lỗi:", status, error.code, error.message);
      return error.code || (status ? `HTTP ${status}` : "NETWORK");
    }
  } catch (e) {
    console.warn("Không gửi được báo lỗi:", e);
    return "NETWORK";
  }
  try {
    localStorage.setItem(REPORTED_KEY, JSON.stringify([...new Set([...readReported(), String(r.questionId)])]));
  } catch {
    /* chế độ riêng tư — báo cáo vẫn đã gửi */
  }
  window.dispatchEvent(new Event(REPORTED_EVENT));
  return null;
}
