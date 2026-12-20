import katex from "katex";
import { sanitizeHtml } from "./sanitize";

/**
 * Chuẩn hoá chuỗi lấy từ DB:
 * - NFC để dấu tiếng Việt không bị tách (tránh "vỡ dấu" khi dữ liệu nhập dạng tổ hợp NFD)
 * - "\\frac" (backslash bị nhân đôi do escape 2 lần khi nhập SQL) → "\frac" cho KaTeX
 */
export function normalizeText(s: string | null | undefined): string {
  if (!s) return "";
  return s.normalize("NFC").replace(/\\\\(?=[a-zA-Z{}_^%$#&,;:! ])/g, "\\");
}

/** "\n" dạng chữ (backslash + n) → xuống dòng thật. Chỉ áp dụng cho phần chữ, không cho công thức. */
const literalNewlines = (s: string) => s.replace(/\\r\\n|\\n/g, "\n");

// $$...$$ (khối) hoặc $...$ (nội tuyến); bỏ qua \$ đã escape
const MATH_RE = /\$\$([\s\S]+?)\$\$|(?<!\\)\$((?:\\\$|[^$\n])+?)\$/g;

function renderMath(tex: string, displayMode: boolean): string {
  return katex.renderToString(tex.trim(), {
    displayMode,
    throwOnError: false,
    strict: "ignore",
    output: "htmlAndMathml",
  });
}

const textChunk = (s: string) => sanitizeHtml(literalNewlines(s));

/**
 * Chuyển chuỗi (HTML có <ruby> + công thức $...$ / $$...$$) thành HTML an toàn để render.
 * Phần chữ đi qua sanitizeHtml (giữ ruby/rt…), phần công thức do KaTeX sinh ra.
 */
export function richTextToHtml(input: string | null | undefined): string {
  const src = normalizeText(input);
  if (!src) return "";
  let out = "";
  let last = 0;
  for (const m of src.matchAll(MATH_RE)) {
    const i = m.index ?? 0;
    out += textChunk(src.slice(last, i));
    out += m[1] !== undefined ? renderMath(m[1], true) : renderMath(m[2], false);
    last = i + m[0].length;
  }
  out += textChunk(src.slice(last));
  return out;
}

const SYMBOLS: Record<string, string> = { times: "×", cdot: "·", le: "≤", ge: "≥", leqq: "≦", geqq: "≧", div: "÷" };

/** Bản chữ thuần để xem trước (bỏ Furigana, thẻ HTML, dấu $, lệnh LaTeX đơn giản). */
export function toPlainText(input: string | null | undefined): string {
  return normalizeText(input)
    .replace(/\\r\\n|\\n(?![a-z])/g, " ")
    .replace(/<rt>[\s\S]*?<\/rt>/g, "")
    .replace(/<[^>]+>/g, "")
    .replace(/\\frac\{([^}]*)\}\{([^}]*)\}/g, "$1/$2")
    .replace(/\\([a-zA-Z]+)/g, (_, c: string) => SYMBOLS[c] ?? "")
    .replace(/\$\$?|[{}]/g, "")
    .replace(/\s+/g, " ")
    .trim();
}

/**
 * Bản dịch hiển thị dưới một lựa chọn: khi lựa chọn là công thức ($…$) và bản dịch lặp lại y nguyên
 * phần tiếng Nhật rồi thêm chú thích (vd "$e = \frac{V_w}{V_s}$ (thể tích nước / …)"), chỉ giữ phần chú thích;
 * lặp y nguyên mà không có chú thích → null (không hiện). Các trường hợp khác giữ nguyên bản dịch.
 * So khớp bỏ qua khoảng trắng.
 */
export function optionViExtra(ja: string | null | undefined, vi: string | null | undefined): string | null {
  const v = normalizeText(vi).trim();
  if (!v) return null;
  const j = normalizeText(ja).trim();
  if (!j.includes("$")) return v;
  let i = 0;
  let k = 0;
  while (k < j.length) {
    if (/\s/.test(j[k])) {
      k++;
      continue;
    }
    while (i < v.length && /\s/.test(v[i])) i++;
    if (v[i] !== j[k]) return v;
    i++;
    k++;
  }
  const rest = v.slice(i).trim();
  return /[\p{L}\p{N}]/u.test(rest) ? rest : null;
}
