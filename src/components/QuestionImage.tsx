"use client";

import { useCallback, useState } from "react";

/**
 * Chuyển image_url trong DB thành URL tải được. Trả về null nếu không hợp lệ.
 * - URL đầy đủ (http/https), data:image hoặc đường dẫn bắt đầu bằng "/" → dùng nguyên
 * - Chỉ có tên file (vd "R8_1_Q1.webp") → ghép với NEXT_PUBLIC_IMAGE_BASE_URL
 *   (vd URL public của bucket Supabase Storage), mặc định thư mục public/images/
 */
export function resolveImageUrl(raw: string | null | undefined): string | null {
  const v = raw?.trim();
  if (!v || /^(null|undefined|none|-)$/i.test(v)) return null;
  if (/^(https?:\/\/|data:image\/|\/)/i.test(v)) return v;
  if (/\s/.test(v) || !/\.(png|jpe?g|webp|gif|svg|avif)$/i.test(v)) return null;
  const base = (process.env.NEXT_PUBLIC_IMAGE_BASE_URL || "/images").replace(/\/+$/, "");
  return `${base}/${encodeURIComponent(v)}`;
}

/** Ảnh minh hoạ: không render gì nếu image_url rỗng/không hợp lệ hoặc ảnh tải lỗi. */
export function QuestionImage({ url }: { url: string | null | undefined }) {
  const src = resolveImageUrl(url);
  if (!src) return null;
  return <LoadedImage key={src} src={src} />;
}

function LoadedImage({ src }: { src: string }) {
  const [state, setState] = useState<"loading" | "ok" | "error">("loading");
  // Ảnh có thể tải xong (hoặc lỗi) trước khi React gắn onLoad/onError → kiểm tra ngay khi gắn vào DOM
  const ref = useCallback((img: HTMLImageElement | null) => {
    if (img?.complete) setState(img.naturalWidth > 0 ? "ok" : "error");
  }, []);
  if (state === "error") return null;
  return (
    // Khung chỉ hiện khi ảnh tải xong, tránh khung trống / icon ảnh vỡ.
    // Không dùng loading="lazy": ảnh lazy trong khung display:none sẽ không bao giờ được tải.
    <figure className={state === "ok" ? "mt-3 overflow-hidden rounded-xl border border-line bg-white" : "hidden"}>
      {/* eslint-disable-next-line @next/next/no-img-element */}
      <img
        src={src}
        alt="Hình minh hoạ câu hỏi"
        ref={ref}
        decoding="async"
        onLoad={() => setState("ok")}
        onError={() => setState("error")}
        className="mx-auto block h-auto max-h-[60dvh] w-full object-contain"
      />
    </figure>
  );
}
