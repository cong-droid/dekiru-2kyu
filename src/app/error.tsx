"use client"; // Error boundary phải là Client Component

import { useEffect } from "react";
import Link from "next/link";
import { RotateCcw, TriangleAlert } from "lucide-react";
import { useLang } from "@/lib/i18n";

/** Lỗi trong một trang (header/footer vẫn hiển thị) — thay cho màn "This page couldn't load". */
export default function ErrorPage({ error, retry }: { error: unknown; retry: () => void }) {
  const { t } = useLang();
  useEffect(() => {
    console.error(error);
  }, [error]);

  const message = error instanceof Error ? error.message : String(error);

  return (
    <div className="flex flex-1 flex-col items-center justify-center gap-4 px-6 py-16 text-center">
      <span className="grid size-16 place-items-center rounded-2xl bg-warning/15 text-warning">
        <TriangleAlert className="size-8" />
      </span>
      <div>
        <h1 className="text-lg font-extrabold">{t("Có lỗi khi tải trang", "Something went wrong")}</h1>
        <p className="mt-1 text-sm text-muted">
          {t("Bạn thử tải lại nhé. Nếu vẫn lỗi, hãy quay về trang chủ.", "Try again. If it still fails, go back to the home page.")}
        </p>
        {message && <p className="mt-3 rounded-lg bg-surface px-3 py-2 font-mono text-xs break-all text-muted">{message}</p>}
      </div>
      <div className="flex gap-2">
        <button
          type="button"
          onClick={() => retry()}
          className="inline-flex min-h-12 items-center gap-2 rounded-xl bg-safety px-5 font-bold text-charcoal"
        >
          <RotateCcw className="size-4" /> {t("Thử lại", "Try again")}
        </button>
        <Link href="/" className="inline-flex min-h-12 items-center rounded-xl border border-line px-5 font-semibold">
          {t("Trang chủ", "Home")}
        </Link>
      </div>
    </div>
  );
}
