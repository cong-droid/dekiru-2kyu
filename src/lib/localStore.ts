/**
 * Lịch sử làm bài chỉ lưu cho người đã đăng nhập.
 * localStorage (tiến độ, mục tiêu ngày, bài làm dở) chỉ là bản đệm của ĐÚNG tài khoản đang đăng nhập:
 * khách → không có lịch sử; đăng xuất / đổi tài khoản → xoá bản đệm (dữ liệu vẫn còn trên tài khoản Supabase).
 */
const OWNER_KEY = "dekiru.owner";
/** Các khoá chứa lịch sử làm bài trên máy. */
const HISTORY_KEYS = ["dekiru.progress.v1", "dekiru.daily.v1", "dekiru.resume", "dekiru.loginNudge", "dekiru.bookmarks.v1", "dekiru.bookmarks.pending.v1", "dekiru.attempts.v1"];
/** Sự kiện để các màn hình đang mở đọc lại dữ liệu. */
const EVENTS = ["storage", "dekiru-daily", "dekiru-resume", "dekiru-bookmarks", "dekiru-attempts"];

/** Gọi khi biết chắc trạng thái đăng nhập: `userId` = null là khách. */
export function syncLocalOwner(userId: string | null) {
  try {
    const owner = localStorage.getItem(OWNER_KEY) ?? "";
    const hasHistory = HISTORY_KEYS.some((k) => localStorage.getItem(k) !== null);
    // Khách: không giữ lịch sử nào. Đăng nhập: bản đệm của tài khoản khác thì xoá;
    // bản đệm chưa ghi chủ (bản cũ trước khi có khoá owner) thì giữ cho tài khoản này.
    const foreign = userId ? !!owner && owner !== userId : true;
    if (foreign && hasHistory) {
      for (const k of HISTORY_KEYS) localStorage.removeItem(k);
      for (const e of EVENTS) window.dispatchEvent(new Event(e));
    }
    if (userId) localStorage.setItem(OWNER_KEY, userId);
    else localStorage.removeItem(OWNER_KEY);
  } catch {
    /* chế độ riêng tư / bị chặn localStorage: bỏ qua */
  }
}
