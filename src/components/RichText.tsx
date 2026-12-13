"use client";

import { useMemo } from "react";
import { richTextToHtml } from "@/lib/richText";

/**
 * Hiển thị nội dung câu hỏi / đáp án / giải thích:
 * hỗ trợ đồng thời <ruby> (Furigana), công thức KaTeX $...$ / $$...$$ và xuống dòng.
 * `jp` = dùng giãn dòng rộng cho tiếng Nhật có Furigana.
 */
export function RichText({
  text,
  jp = false,
  className = "",
  as: Tag = "span",
}: {
  text: string | null | undefined;
  jp?: boolean;
  className?: string;
  as?: "span" | "div" | "p";
}) {
  const html = useMemo(() => richTextToHtml(text), [text]);
  if (!html) return null;
  return <Tag className={`rich ${jp ? "jp" : ""} ${className}`} dangerouslySetInnerHTML={{ __html: html }} />;
}
