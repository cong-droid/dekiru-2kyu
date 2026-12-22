"use client";

import { useEffect, useRef, useState } from "react";
import { Check, Share2 } from "lucide-react";
import { useLang } from "@/lib/i18n";

// Nút chia sẻ app: trên điện thoại mở bảng chia sẻ của hệ thống (Zalo, Messenger, LINE…);
// trình duyệt không hỗ trợ Web Share → chép link trang chủ vào bộ nhớ tạm.
export function ShareButton() {
  const { t } = useLang();
  const [copied, setCopied] = useState(false);
  const timer = useRef<ReturnType<typeof setTimeout>>(undefined);

  useEffect(() => () => clearTimeout(timer.current), []);

  const share = async () => {
    const url = window.location.origin;
    const shareText = t(
      "Ôn thi 2級土木施工管理技士 miễn phí: đề theo năm, Furigana, dịch & giải thích tiếng Việt.",
      "Free 2級土木施工管理技士 exam prep: past exams by year, furigana, translations & explanations.",
    );
    const data = { title: "Dekiru 2kyu", text: shareText, url };
    if (navigator.share && (!navigator.canShare || navigator.canShare(data))) {
      try {
        await navigator.share(data);
        return;
      } catch (e) {
        // Người dùng tự đóng bảng chia sẻ → không làm gì thêm
        if (e instanceof DOMException && e.name === "AbortError") return;
      }
    }
    try {
      await navigator.clipboard.writeText(url);
    } catch {
      try {
        window.prompt(t("Sao chép link để chia sẻ:", "Copy this link to share:"), url);
      } catch {
        /* trình duyệt nhúng không có prompt() — bỏ qua */
      }
      return;
    }
    setCopied(true);
    clearTimeout(timer.current);
    timer.current = setTimeout(() => setCopied(false), 2000);
  };

  return (
    <div className="relative shrink-0">
      <button
        type="button"
        onClick={share}
        aria-label={t("Chia sẻ Dekiru 2kyu", "Share Dekiru 2kyu")}
        title={t("Chia sẻ", "Share")}
        className="grid size-10 shrink-0 place-items-center rounded-xl border border-line bg-card text-fg transition active:scale-95"
      >
        {copied ? <Check className="size-5 text-green-600" /> : <Share2 className="size-5" />}
      </button>
      <span
        role="status"
        className={`pointer-events-none absolute top-full right-0 mt-2 whitespace-nowrap rounded-lg bg-charcoal px-2.5 py-1.5 text-xs font-semibold text-white shadow-lg transition-opacity ${copied ? "opacity-100" : "opacity-0"}`}
      >
        {copied ? t("Đã chép link!", "Link copied!") : ""}
      </span>
    </div>
  );
}
