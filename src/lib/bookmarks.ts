import { getSupabase, isSupabaseConfigured } from "./supabase";
import type { Id } from "./types";

/**
 * Đánh dấu câu ⭐ — CHỈ khi đã đăng nhập: bảng `bookmarks` (supabase/bookmarks.sql) + bản đệm localStorage
 * của tài khoản đó (xoá theo src/lib/localStore.ts). Chưa chạy SQL → chỉ lưu trên máy, app không lỗi.
 */
export const BOOKMARK_KEY = "dekiru.bookmarks.v1";
export const BOOKMARK_EVENT = "dekiru-bookmarks";

/** id câu → thời điểm lưu (ISO). */
type Store = Record<string, string>;

function readLocal(): Store {
  if (typeof window === "undefined") return {};
  try {
    const v = JSON.parse(localStorage.getItem(BOOKMARK_KEY) || "{}");
    return v && typeof v === "object" ? (v as Store) : {};
  } catch {
    return {};
  }
}

function writeLocal(s: Store) {
  try {
    localStorage.setItem(BOOKMARK_KEY, JSON.stringify(s));
    window.dispatchEvent(new Event(BOOKMARK_EVENT));
  } catch {
    /* hết dung lượng / chế độ riêng tư — bỏ qua */
  }
}

/* ---------- Đọc trong lúc render (useSyncExternalStore) ---------- */
export function subscribeBookmarks(cb: () => void) {
  window.addEventListener(BOOKMARK_EVENT, cb);
  window.addEventListener("storage", cb);
  return () => {
    window.removeEventListener(BOOKMARK_EVENT, cb);
    window.removeEventListener("storage", cb);
  };
}
export const bookmarkSnapshot = () => localStorage.getItem(BOOKMARK_KEY) ?? "{}";

export function parseBookmarks(snapshot: string | null): Set<string> {
  if (!snapshot) return new Set();
  try {
    return new Set(Object.keys(JSON.parse(snapshot) as Store));
  } catch {
    return new Set();
  }
}

/* ---------- Supabase: bảng có thể chưa được tạo ---------- */
let tableMissing = false;

function isMissingTable(err: { code?: string; message?: string } | null) {
  if (!err) return false;
  return err.code === "42P01" || err.code === "PGRST205" || !!err.message?.includes("Could not find the table");
}

function remoteReady(userId?: string | null): userId is string {
  return !!userId && isSupabaseConfigured && !tableMissing;
}

/**
 * Bật/tắt lưu một câu. Trả về trạng thái mới (true = đã lưu).
 * Khách (không userId): không lưu gì, trả về false.
 */
export async function toggleBookmark(questionId: Id, userId?: string | null): Promise<boolean> {
  if (!userId) return false;
  const id = String(questionId);
  const store = readLocal();
  const saved = !store[id];
  if (saved) store[id] = new Date().toISOString();
  else delete store[id];
  writeLocal(store);

  if (remoteReady(userId)) {
    const sb = getSupabase();
    const { error } = saved
      ? await sb.from("bookmarks").upsert({ user_id: userId, question_id: questionId }, { onConflict: "user_id,question_id" })
      : await sb.from("bookmarks").delete().eq("user_id", userId).eq("question_id", questionId);
    if (isMissingTable(error)) tableMissing = true;
  }
  return saved;
}

/**
 * Đồng bộ với tài khoản rồi trả về danh sách id câu đã lưu, câu lưu gần nhất trước.
 * Đọc được bảng → bản trên tài khoản là chuẩn (máy khác có thể đã bỏ lưu); lỗi → dùng bản trên máy.
 */
export async function loadBookmarks(userId?: string | null): Promise<string[]> {
  if (!userId) return [];
  let store = readLocal();
  if (remoteReady(userId)) {
    const { data, error } = await getSupabase()
      .from("bookmarks")
      .select("question_id, created_at")
      .eq("user_id", userId);
    if (isMissingTable(error)) tableMissing = true;
    else if (!error && data) {
      store = Object.fromEntries(
        (data as { question_id: Id; created_at: string | null }[]).map((r) => [
          String(r.question_id),
          r.created_at ?? new Date(0).toISOString(),
        ]),
      );
      writeLocal(store);
    }
  }
  return Object.entries(store)
    .sort((a, b) => b[1].localeCompare(a[1]))
    .map(([id]) => id);
}
