"use client";

/* eslint-disable @next/next/no-img-element -- ảnh tĩnh 6KB, không cần next/image */

import Link from "next/link";
import { useLang } from "@/lib/i18n";

// Chân trang dùng chung. Ở màn hình làm bài có thanh thao tác cố định ở đáy ([data-quiz-nav]),
// nên chừa thêm khoảng trống phía dưới để footer không bị thanh đó che.
export function Footer() {
  const { t } = useLang();
  return (
    <footer className="mx-auto w-full max-w-xl pc:max-w-wide px-4 pt-6 pb-[calc(1.25rem+env(safe-area-inset-bottom))] [body:has([data-quiz-nav])_&]:pb-[calc(9.5rem+env(safe-area-inset-bottom))] pc:[body:has([data-quiz-nav])_&]:pb-[calc(6.5rem+env(safe-area-inset-bottom))]">
      <div className="flex flex-wrap items-center justify-center gap-x-1.5 gap-y-1 border-t border-line pt-4 text-xs text-muted">
        <span>
          Dekiru <span className="font-semibold text-safety">2kyu</span> • Crafted by
        </span>
        <a
          href="https://www.facebook.com/congkysu"
          target="_blank"
          rel="noopener noreferrer"
          aria-label={t("Minh Công trên Facebook (mở tab mới)", "Minh Công on Facebook (opens in a new tab)")}
          className="inline-flex min-h-9 items-center gap-1.5 rounded-full border border-line bg-card py-1 pr-3 pl-1 font-semibold text-fg transition-colors hover:border-safety hover:text-safety focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-safety"
        >
          <img
            src="/avatar.jpg"
            alt=""
            width={24}
            height={24}
            className="size-6 rounded-full object-cover ring-1 ring-line"
          />
          Minh Công
        </a>
      </div>
      <p className="mt-1 text-center text-xs text-muted">
        {t("Trang ôn thi cá nhân, miễn phí, không chính thức.", "A free, unofficial, personally run study site.")}{" "}
        <Link
          href="/copyright"
          className="inline-flex min-h-12 items-center px-1 font-semibold text-fg underline underline-offset-2 hover:text-safety"
        >
          {t("Về bản quyền", "Copyright")}
        </Link>
      </p>
    </footer>
  );
}
