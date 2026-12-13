const ALLOWED = new Set(["ruby", "rt", "rp", "rb", "br", "b", "strong", "i", "em", "u", "sub", "sup", "span", "p"]);

/**
 * Làm sạch HTML của câu hỏi: chỉ giữ các thẻ trong danh sách cho phép
 * (đủ cho Furigana `<ruby>`), bỏ toàn bộ attribute và nội dung script/style.
 */
export function sanitizeHtml(input: string | null | undefined): string {
  if (!input) return "";
  return input
    .replace(/<(script|style|iframe|object)[\s\S]*?<\/\1>/gi, "")
    .replace(/<!--[\s\S]*?-->/g, "")
    .replace(/<\/?([a-zA-Z][a-zA-Z0-9]*)\b[^>]*>/g, (tag, name: string) => {
      const n = name.toLowerCase();
      if (!ALLOWED.has(n)) return "";
      if (tag.startsWith("</")) return `</${n}>`;
      return n === "br" ? "<br>" : `<${n}>`;
    })
    .replace(/\n/g, "<br>");
}
