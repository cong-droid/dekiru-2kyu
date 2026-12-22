"use client";

import { useSyncExternalStore } from "react";
import { Moon, Sun } from "lucide-react";
import { useLang } from "@/lib/i18n";

function subscribe(cb: () => void) {
  const mo = new MutationObserver(cb);
  mo.observe(document.documentElement, { attributes: true, attributeFilter: ["class"] });
  return () => mo.disconnect();
}

const isDark = () => document.documentElement.classList.contains("dark");

export function ThemeToggle() {
  const { t } = useLang();
  const dark = useSyncExternalStore(subscribe, isDark, () => true);

  const toggle = () => {
    const next = !isDark();
    document.documentElement.classList.toggle("dark", next);
    try {
      localStorage.setItem("theme", next ? "dark" : "light");
    } catch {}
    document.querySelector('meta[name="theme-color"]')?.setAttribute("content", next ? "#111827" : "#F9FAFB");
  };

  return (
    <button
      type="button"
      onClick={toggle}
      aria-label={dark ? t("Chuyển sang chế độ Sáng", "Switch to light mode") : t("Chuyển sang chế độ Tối", "Switch to dark mode")}
      title={dark ? t("Chế độ Sáng", "Light mode") : t("Chế độ Tối", "Dark mode")}
      className="grid size-10 shrink-0 place-items-center rounded-xl border border-line bg-card text-fg transition active:scale-95"
    >
      {dark ? <Sun className="size-5 text-safety" /> : <Moon className="size-5 text-charcoal" />}
    </button>
  );
}
