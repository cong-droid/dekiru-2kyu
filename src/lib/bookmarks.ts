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

/* ---------- Thao tác chưa gửi được lên tài khoản (mạng lỗi, quyền…) — gửi lại ở lần đồng bộ sau ---------- */
export const BOOKMARK_PENDING_KEY = "dekiru.bookmarks.pending.v1";
type Pending = Record<string, "add" | "del">;

function readPending(): Pending {
  try {
    const v = JSON.parse(localStorage.getItem(BOOKMARK_PENDING_KEY) || "{}");
    return v && typeof v === "object" ? (v as Pending) : {};
  } catch {
    return {};
  }
}

function writePending(p: Pending) {
  try {
    if (Object.keys(p).length) localStorage.setItem(BOOKMARK_PENDING_KEY, JSON.stringify(p));
    else localStorage.removeItem(BOOKMARK_PENDING_KEY);
  } catch {
    /* bỏ qua */
  }
}

/**
 * Gửi một thao tác lên bảng. Chỉ dùng insert / delete (bảng chỉ cấp 2 quyền này + select):
 * upsert sẽ cần quyền UPDATE và luôn bị từ chối. Đã có sẵn (23505) cũng tính là thành công.
 */
async function pushOp(userId: string, questionId: Id, op: "add" | "del"): Promise<boolean> {
  const sb = getSupabase();
  const { error } =
    op === "add"
      ? await sb.from("bookmarks").insert({ user_id: userId, question_id: questionId })
      : await sb.from("bookmarks").delete().eq("user_id", userId).eq("question_id", questionId);
  if (isMissingTable(error)) tableMissing = true;
  return !error || error.code === "23505";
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

  const pending = readPending();
  pending[id] = saved ? "add" : "del";
  writePending(pending);
  if (remoteReady(userId) && (await pushOp(userId, questionId, pending[id]))) {
    const p = readPending();
    // Chỉ xoá nếu trong lúc chờ người dùng chưa bấm đổi lại.
    if (p[id] === (saved ? "add" : "del")) {
      delete p[id];
      writePending(p);
    }
  }
  return saved;
}

/**
 * Đồng bộ với tài khoản rồi trả về danh sách id câu đã lưu, câu lưu gần nhất trước.
 * Đọc được bảng → bản trên tài khoản là chuẩn (máy khác có thể đã bỏ lưu), cộng các thao tác trên máy
 * chưa gửi được (gửi lại luôn). Lỗi đọc → dùng bản trên máy.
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
      const local = readLocal();
      const next: Store = Object.fromEntries(
        (data as { question_id: Id; created_at: string | null }[]).map((r) => [
          String(r.question_id),
          r.created_at ?? new Date(0).toISOString(),
        ]),
      );
      const pending = readPending();
      for (const [id, op] of Object.entries(pending)) {
        if (op === "add") next[id] = local[id] ?? next[id] ?? new Date().toISOString();
        else delete next[id];
        if (await pushOp(userId, id, op)) delete pending[id];
      }
      writePending(pending);
      store = next;
      writeLocal(store);
    }
  }
  return Object.entries(store)
    .sort((a, b) => b[1].localeCompare(a[1]))
    .map(([id]) => id);
}
