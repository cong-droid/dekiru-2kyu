/**
 * Mục tiêu mỗi ngày + streak (IMPROVEMENTS Mục 6).
 * - Mỗi lần trả lời 1 câu (kể cả làm lại) cộng 1 vào ngày hôm nay (giờ Nhật).
 * - Mục tiêu ngày = số câu chưa làm / số ngày còn đến ngày thi (làm tròn lên, ít nhất 10);
 *   chốt lần đầu tính trong ngày rồi giữ nguyên cả ngày.
 * - Streak = số ngày liên tiếp đạt mục tiêu của chính ngày đó; hôm nay chưa đạt thì chuỗi chưa đứt.
 * Chỉ lưu khi đã đăng nhập: bản đệm localStorage + bảng `daily_activity` (supabase/daily_activity.sql),
 * gộp theo số lớn hơn mỗi ngày. Chưa có bảng → chỉ lưu bản đệm trên máy. Khách: không lưu.
 */
import { NEXT_EXAM, daysBetween, todayKeyJST } from "./examDates";
import { getSupabase, isSupabaseConfigured } from "./supabase";

const KEY = "dekiru.daily.v1";
const EVT = "dekiru-daily";
export const MIN_DAILY_GOAL = 10;
/** Số ngày gần nhất lấy về khi đồng bộ. */
const SYNC_DAYS = 120;

export interface DayEntry {
  done: number;
  /** 0 = chưa chốt mục tiêu (tính như MIN_DAILY_GOAL). */
  goal: number;
}
type Store = Record<string, DayEntry>;

function readLocal(): Store {
  try {
    const s = JSON.parse(localStorage.getItem(KEY) || "{}");
    return s && typeof s === "object" ? (s as Store) : {};
  } catch {
    return {};
  }
}

function writeLocal(s: Store) {
  try {
    localStorage.setItem(KEY, JSON.stringify(s));
    window.dispatchEvent(new Event(EVT));
  } catch {
    /* hết dung lượng / chế độ riêng tư: bỏ qua */
  }
}

/* ---------- Tính toán ---------- */

export function computeDailyGoal(totalQuestions: number, answered: number, today: string) {
  const days = daysBetween(today, NEXT_EXAM.examDate);
  if (days <= 0) return MIN_DAILY_GOAL;
  const remaining = Math.max(0, totalQuestions - answered);
  return Math.max(MIN_DAILY_GOAL, Math.ceil(remaining / days));
}

const goalOf = (e?: DayEntry) => e?.goal || MIN_DAILY_GOAL;
const reached = (e?: DayEntry) => !!e && e.done >= goalOf(e);

function prevDay(key: string) {
  return new Date(Date.parse(`${key}T00:00:00Z`) - 86_400_000).toISOString().slice(0, 10);
}

export function streakOf(store: Store, today: string) {
  let n = reached(store[today]) ? 1 : 0;
  for (let d = prevDay(today); reached(store[d]); d = prevDay(d)) n++;
  return n;
}

/** Cho trang chủ: hôm nay làm bao nhiêu / mục tiêu, streak. */
export function dailyFromSnapshot(snapshot: string | null, today: string | null) {
  if (snapshot == null || !today) return null;
  let store: Store = {};
  try {
    store = JSON.parse(snapshot || "{}");
  } catch {}
  const e = store[today];
  return { done: e?.done ?? 0, goal: goalOf(e), goalSet: !!e?.goal, streak: streakOf(store, today) };
}

/* ---------- Ghi ---------- */

/** Cộng `n` câu vào hôm nay (gọi mỗi khi lưu kết quả trả lời). */
export function addDailyAnswers(n: number, userId?: string | null) {
  if (n <= 0 || !userId) return;
  const today = todayKeyJST();
  const s = readLocal();
  const e = s[today] ?? { done: 0, goal: 0 };
  s[today] = { ...e, done: e.done + n };
  writeLocal(s);
  void syncDaily(userId, today);
}

/** Chốt mục tiêu hôm nay nếu chưa có. */
export function ensureTodayGoal(goal: number, userId?: string | null) {
  if (!userId) return;
  const today = todayKeyJST();
  const s = readLocal();
  const e = s[today] ?? { done: 0, goal: 0 };
  if (e.goal) return;
  s[today] = { ...e, goal };
  writeLocal(s);
  void syncDaily(userId, today);
}

/* ---------- Đồng bộ Supabase ---------- */
let tableMissing = false;

function isMissingTable(err: { code?: string; message?: string } | null) {
  if (!err) return false;
  return err.code === "42P01" || err.code === "PGRST205" || !!err.message?.includes("daily_activity");
}

interface RemoteDay {
  day: string;
  done: number | null;
  goal: number | null;
}

/**
 * Gộp dữ liệu máy với tài khoản: mỗi ngày lấy `done` lớn hơn; `goal` giữ bản đã chốt (ưu tiên tài khoản).
 * `onlyDay` = chỉ đồng bộ 1 ngày (sau mỗi lần trả lời); bỏ trống = SYNC_DAYS ngày gần nhất.
 */
export async function syncDaily(userId: string, onlyDay?: string) {
  if (!isSupabaseConfigured || tableMissing) return;
  try {
    const sb = getSupabase();
    let query = sb.from("daily_activity").select("day, done, goal").eq("user_id", userId);
    const today = todayKeyJST();
    if (onlyDay) query = query.eq("day", onlyDay);
    else {
      let from = today;
      for (let i = 0; i < SYNC_DAYS; i++) from = prevDay(from);
      query = query.gte("day", from);
    }
    const { data, error } = await query;
    if (error) {
      if (isMissingTable(error)) tableMissing = true;
      else console.warn("Không đọc được daily_activity:", error.message);
      return;
    }
    const remote = new Map(((data as RemoteDay[] | null) ?? []).map((r) => [String(r.day).slice(0, 10), r]));
    const local = readLocal();
    const days = onlyDay ? [onlyDay] : [...new Set([...Object.keys(local), ...remote.keys()])];
    const upserts: { user_id: string; day: string; done: number; goal: number; updated_at: string }[] = [];
    let changed = false;
    for (const d of days) {
      const l = local[d];
      const r = remote.get(d);
      const merged: DayEntry = {
        done: Math.max(l?.done ?? 0, r?.done ?? 0),
        goal: r?.goal || l?.goal || 0,
      };
      if (!merged.done && !merged.goal) continue;
      if (!l || l.done !== merged.done || l.goal !== merged.goal) {
        local[d] = merged;
        changed = true;
      }
      if (!r || (r.done ?? 0) !== merged.done || (r.goal ?? 0) !== merged.goal) {
        upserts.push({ user_id: userId, day: d, ...merged, updated_at: new Date().toISOString() });
      }
    }
    if (changed) writeLocal(local);
    if (upserts.length) {
      const { error: e2 } = await sb.from("daily_activity").upsert(upserts, { onConflict: "user_id,day" });
      if (e2) {
        if (isMissingTable(e2)) tableMissing = true;
        else console.warn("Không ghi được daily_activity:", e2.message);
      }
    }
  } catch (e) {
    console.warn("Không đồng bộ được mục tiêu ngày:", e);
  }
}

/* Cho useSyncExternalStore. */
export function subscribeDaily(cb: () => void) {
  window.addEventListener(EVT, cb);
  window.addEventListener("storage", cb);
  return () => {
    window.removeEventListener(EVT, cb);
    window.removeEventListener("storage", cb);
  };
}
export const dailySnapshot = () => localStorage.getItem(KEY) ?? "{}";
