"use client";

import { useCallback, useState } from "react";
import { useLang } from "@/lib/i18n";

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

/** Tỉ lệ khung giữ chỗ khi chưa biết kích thước ảnh (trung vị hình đề thi ≈ 1,8). */
const FALLBACK_RATIO = 16 / 9;
/** Tỉ lệ thật của ảnh đã tải trong phiên — quay lại câu cũ thì khung đúng kích thước ngay. */
const knownRatios = new Map<string, number>();

/** Tỉ lệ rộng/cao ghi sẵn trong URL (`?w=824&h=547`, do scripts/extract_figures.py sinh). null nếu không có. */
export function ratioFromUrl(src: string): number | null {
  const q = src.indexOf("?");
  if (q < 0) return null;
  const params = new URLSearchParams(src.slice(q + 1).split("#")[0]);
  const w = Number(params.get("w"));
  const h = Number(params.get("h"));
  return w > 0 && h > 0 && Number.isFinite(w / h) ? w / h : null;
}

function LoadedImage({ src }: { src: string }) {
  const { t } = useLang();
  const [state, setState] = useState<"loading" | "ok" | "error">("loading");
  const settle = useCallback(
    (img: HTMLImageElement) => {
      if (img.naturalWidth > 0 && img.naturalHeight > 0) {
        knownRatios.set(src, img.naturalWidth / img.naturalHeight);
        setState("ok");
      } else setState("error");
    },
    [src],
  );
  // Ảnh có thể tải xong (hoặc lỗi) trước khi React gắn onLoad/onError → kiểm tra ngay khi gắn vào DOM
  const ref = useCallback(
    (img: HTMLImageElement | null) => {
      if (img?.complete) settle(img);
    },
    [settle],
  );
  if (state === "error") return null;
  const loading = state === "loading";
  return (
    // Trong lúc tải: khung giữ chỗ (skeleton) cùng chỗ với ảnh để các đáp án không bị đẩy xuống khi ảnh hiện ra.
    // Ảnh lỗi → bỏ hẳn khung. Không dùng loading="lazy" để ảnh tải ngay.
    <figure
      className={`relative mt-3 overflow-hidden rounded-xl border border-line ${loading ? "max-h-[60dvh] animate-pulse bg-surface pc:max-h-[40dvh]" : "bg-white"}`}
      style={
        loading
          ? { aspectRatio: knownRatios.get(src) ?? ratioFromUrl(src) ?? FALLBACK_RATIO }
          : undefined
      }
      aria-busy={loading || undefined}
    >
      {/* eslint-disable-next-line @next/next/no-img-element */}
      <img
        src={src}
        alt={t("Hình minh hoạ câu hỏi", "Figure for this question")}
        ref={ref}
        decoding="async"
        onLoad={(e) => settle(e.currentTarget)}
        onError={() => setState("error")}
        className={
          loading
            ? "absolute inset-0 h-full w-full object-contain opacity-0"
            : "mx-auto block h-auto max-h-[60dvh] w-full object-contain pc:max-h-[40dvh]"
        }
      />
    </figure>
  );
}
