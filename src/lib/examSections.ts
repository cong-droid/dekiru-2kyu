/**
 * Cách chia 必須 / 選択 của từng đề, đọc từ trang 1 (【注意】) PDF đề gốc trong `2KYU ĐỀ THI/`.
 * Đề mới: đọc trang 1 rồi thêm dòng vào BY_YEAR (khoá = exams.year_label). Không đoán.
 */
export interface ExamSection {
  /** No. đầu / cuối của nhóm (theo question_number). */
  from: number;
  to: number;
  /** true = 必須 (làm hết); false = 選択 (chỉ làm `pick` câu). */
  required: boolean;
  /** Số câu phải làm của nhóm 選択. */
  pick?: number;
  /** Tên riêng của nhóm (nếu đề ghi), vd 施工管理法（基礎的な能力）. */
  name?: string;
}

/* R7, R8 (前期・後期): 66 câu, làm 45. */
const R7_R8: ExamSection[] = [
  { from: 1, to: 5, required: true },
  { from: 6, to: 16, required: false, pick: 9 },
  { from: 17, to: 36, required: false, pick: 6 },
  { from: 37, to: 47, required: false, pick: 6 },
  { from: 48, to: 66, required: true },
];

/* R6 (前期・後期): như R7–R8 nhưng tách riêng No.59–66 施工管理法（基礎的な能力）. */
const R6: ExamSection[] = [
  { from: 1, to: 5, required: true },
  { from: 6, to: 16, required: false, pick: 9 },
  { from: 17, to: 36, required: false, pick: 6 },
  { from: 37, to: 47, required: false, pick: 6 },
  { from: 48, to: 58, required: true },
  { from: 59, to: 66, required: true, name: "施工管理法（基礎的な能力）" },
];

/* R5 (前期・後期): 61 câu, làm 40. */
const R5: ExamSection[] = [
  { from: 1, to: 11, required: false, pick: 9 },
  { from: 12, to: 31, required: false, pick: 6 },
  { from: 32, to: 42, required: false, pick: 6 },
  { from: 43, to: 53, required: true },
  { from: 54, to: 61, required: true, name: "施工管理法（基礎的な能力）" },
];

const BY_YEAR: Record<string, ExamSection[]> = {
  "R8-1": R7_R8,
  "R8-2": R7_R8,
  "R7-1": R7_R8,
  "R7-2": R7_R8,
  "R6-1": R6,
  "R6-2": R6,
  "R5-1": R5,
  "R5-2": R5,
};

export function sectionsFor(yearLabel: string | null | undefined): ExamSection[] | null {
  return (yearLabel && BY_YEAR[yearLabel.trim()]) || null;
}

export function sectionOf(sections: ExamSection[] | null, no: number | null | undefined): ExamSection | null {
  if (!sections || no == null) return null;
  return sections.find((s) => no >= s.from && no <= s.to) ?? null;
}

export const sectionSize = (s: ExamSection) => s.to - s.from + 1;

/** Số câu phải làm / tổng số câu của đề. */
export function examQuota(sections: ExamSection[]) {
  return {
    mustAnswer: sections.reduce((n, s) => n + (s.required ? sectionSize(s) : (s.pick ?? 0)), 0),
    total: sections.reduce((n, s) => n + sectionSize(s), 0),
  };
}

/** Nhãn ngắn cạnh 問N: "必須" hoặc "選択 9/11". */
export function sectionTag(s: ExamSection) {
  return s.required ? "必須" : `選択 ${s.pick}/${sectionSize(s)}`;
}

const range = (s: ExamSection) => `No.${s.from}–${s.to}`;

/** Dòng hướng dẫn khi vào câu đầu của nhóm. */
export function sectionGuide(s: ExamSection) {
  if (s.required) {
    return `${range(s)}: 必須 — làm hết ${sectionSize(s)} câu${s.name ? ` (${s.name})` : ""}.`;
  }
  return `${range(s)}: 選択 — chỉ chọn làm ${s.pick}/${sectionSize(s)} câu (làm từ ${(s.pick ?? 0) + 1} câu trở lên bị trừ điểm).`;
}

export { range as sectionRange };
