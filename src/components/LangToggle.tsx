"use client";

import { useEffect } from "react";
import { setLang, useLang } from "@/lib/i18n";

/** Nút đổi ngôn ngữ giao diện; chữ trên nút là ngôn ngữ sẽ chuyển sang (như nút Sáng/Tối). */
export function LangToggle() {
  const { lang } = useLang();

  useEffect(() => {
    document.documentElement.lang = lang;
    // Script trong layout.tsx ẩn trang khi đã chọn tiếng Anh, tránh nháy chữ tiếng Việt → giờ hiện lại
    document.documentElement.removeAttribute("data-lang-wait");
  }, [lang]);

  const next = lang === "vi" ? "en" : "vi";
  const label = next === "en" ? "Switch to English" : "Chuyển sang tiếng Việt";
  return (
    <button
      type="button"
      onClick={() => setLang(next)}
      lang={next}
      aria-label={label}
      title={label}
      className="grid size-10 shrink-0 place-items-center rounded-xl border border-line bg-card text-sm font-bold text-fg transition active:scale-95"
    >
      {next.toUpperCase()}
    </button>
  );
}
