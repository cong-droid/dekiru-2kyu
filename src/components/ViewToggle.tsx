"use client";

import { useSyncExternalStore } from "react";
import { Monitor, Smartphone } from "lucide-react";
import { useLang } from "@/lib/i18n";

/** Class trên <html> khi chọn giao diện điện thoại; script trong layout.tsx đặt lại trước khi vẽ trang. */
const CLASS = "phone-view";

function subscribe(cb: () => void) {
  const mo = new MutationObserver(cb);
  mo.observe(document.documentElement, { attributes: true, attributeFilter: ["class"] });
  return () => mo.disconnect();
}

const isPhone = () => document.documentElement.classList.contains(CLASS);

function setView(phone: boolean) {
  document.documentElement.classList.toggle(CLASS, phone);
  try {
    localStorage.setItem("dekiru.view", phone ? "phone" : "pc");
  } catch {}
}

/**
 * Chọn giao diện Điện thoại (một cột dọc) / Máy tính (rộng hết màn hình, biến thể `pc:` trong globals.css).
 * Chỉ hiện khi cửa sổ đủ rộng (56rem, cùng mốc với `pc:`); hẹp hơn thì luôn là giao diện dọc.
 */
export function ViewToggle() {
  const { t } = useLang();
  const phone = useSyncExternalStore(subscribe, isPhone, () => false);
  const options = [
    { phone: true, Icon: Smartphone, label: t("Điện thoại", "Phone"), title: t("Giao diện điện thoại (màn hình dọc)", "Phone layout (portrait)") },
    { phone: false, Icon: Monitor, label: t("Máy tính", "Desktop"), title: t("Giao diện máy tính (toàn màn hình)", "Desktop layout (full width)") },
  ];
  return (
    <div
      role="group"
      aria-label={t("Kiểu hiển thị", "Layout")}
      className="hidden h-10 shrink-0 items-center gap-0.5 rounded-xl border border-line bg-card p-0.5 min-[56rem]:flex"
    >
      {options.map(({ phone: value, Icon, label, title }) => (
        <button
          key={label}
          type="button"
          onClick={(e) => {
            setView(value);
            // Bấm chuột thì bỏ focus, để phím Enter ở màn làm bài vẫn là "câu sau"
            if (e.detail) e.currentTarget.blur();
          }}
          aria-pressed={phone === value}
          aria-label={title}
          title={title}
          className={`flex h-full min-w-9 items-center justify-center gap-1.5 rounded-lg px-2 text-sm font-semibold transition active:scale-95 ${
            phone === value ? "bg-safety text-charcoal" : "text-muted"
          }`}
        >
          <Icon className="size-5" />
          <span className="hidden pc:inline">{label}</span>
        </button>
      ))}
    </div>
  );
}
