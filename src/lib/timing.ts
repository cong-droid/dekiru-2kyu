/** Thời gian thi thử: đề đầy đủ (≥ 40 câu) = 130 phút như kỳ thi thật; đề ngắn ≈ 2 phút/câu. */
export function examMinutes(questionCount: number | null | undefined): number {
  const n = questionCount ?? 0;
  if (n >= 40) return 130;
  return Math.max(5, Math.ceil(n * 2));
}
