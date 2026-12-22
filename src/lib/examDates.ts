import type { Lang } from "./i18n";

/**
 * Mốc kỳ thi 2級土木施工管理技士 第一次検定 hiển thị trên trang chủ.
 * Ngày theo giờ Nhật (JST), dạng "YYYY-MM-DD". Mỗi kỳ mới chỉ cần sửa file này.
 * Mốc 令和9年度 前期 lấy từ IMPROVEMENTS.md (MLIT: hồ sơ 3/3–3/17, thi 6/6, kết quả 7/6 — các ngày viết kiểu
 * tháng/ngày của Nhật, tức kết quả ngày 6 tháng 7). Đối chiếu lại khi có thông báo chính thức.
 */
export type ExamSchedule = {
  /** Tên kỳ thi hiển thị, vd "令和9年度 前期". */
  label: string;
  /** Ngày bắt đầu nhận hồ sơ. */
  applyStart: string;
  /** Ngày cuối nhận hồ sơ. */
  applyEnd: string;
  /** Ngày thi. */
  examDate: string;
  /** Ngày công bố kết quả (sau ngày này thẻ đếm ngược ẩn đi). */
  resultDate: string;
};

export const NEXT_EXAM: ExamSchedule = {
  label: "令和9年度 前期",
  applyStart: "2027-03-03",
  applyEnd: "2027-03-17",
  examDate: "2027-06-06",
  resultDate: "2027-07-06",
};

const DAY = 86_400_000;
const JST_OFFSET = 9 * 3_600_000;

/** Số ngày (theo lịch) tính từ ngày `fromKey` đến ngày `toKey`, cả hai dạng "YYYY-MM-DD". */
export function daysBetween(fromKey: string, toKey: string): number {
  return Math.round((Date.parse(`${toKey}T00:00:00Z`) - Date.parse(`${fromKey}T00:00:00Z`)) / DAY);
}

/** Ngày hôm nay theo giờ Nhật, dạng "YYYY-MM-DD". Chỉ gọi trong effect / store, không gọi lúc render. */
export function todayKeyJST(now = Date.now()): string {
  return new Date(now + JST_OFFSET).toISOString().slice(0, 10);
}

const MONTHS_EN = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];

/** "2027-03-17" → "17/3" · tiếng Anh "Mar 17" (kèm năm nếu `withYear`). */
export function formatDay(key: string, lang: Lang, withYear = false): string {
  const [y, m, d] = key.split("-").map(Number);
  if (lang === "en") return `${MONTHS_EN[m - 1]} ${d}${withYear ? `, ${y}` : ""}`;
  return withYear ? `${d}/${m}/${y}` : `${d}/${m}`;
}

export type ExamPhase =
  | { kind: "before-apply"; daysToApply: number; daysToExam: number }
  | { kind: "applying"; daysLeftToApply: number; daysToExam: number }
  | { kind: "before-exam"; daysToExam: number }
  | { kind: "exam-day" }
  | { kind: "waiting-result"; daysToResult: number }
  | { kind: "done" };

export function examPhase(s: ExamSchedule, today: string): ExamPhase {
  const daysToExam = daysBetween(today, s.examDate);
  if (today < s.applyStart) return { kind: "before-apply", daysToApply: daysBetween(today, s.applyStart), daysToExam };
  if (today <= s.applyEnd) return { kind: "applying", daysLeftToApply: daysBetween(today, s.applyEnd), daysToExam };
  if (daysToExam > 0) return { kind: "before-exam", daysToExam };
  if (daysToExam === 0) return { kind: "exam-day" };
  if (today < s.resultDate) return { kind: "waiting-result", daysToResult: daysBetween(today, s.resultDate) };
  return { kind: "done" };
}
