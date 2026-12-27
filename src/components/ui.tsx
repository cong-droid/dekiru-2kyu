"use client";

import Link from "next/link";
import { useRouter } from "next/navigation";
import { AlertTriangle, ChevronLeft, ListChecks, Timer, X } from "lucide-react";
import type { ReactNode } from "react";
import { plural, useLang } from "@/lib/i18n";
import { examMinutes } from "@/lib/timing";

export function PageTitle({ title, subtitle, back = "/" }: { title: string; subtitle?: string; back?: string }) {
  const { t } = useLang();
  return (
    <div className="flex items-center gap-2 px-4 pt-4 pb-2">
      <Link
        href={back}
        aria-label={t("Quay lại", "Back")}
        className="grid size-10 shrink-0 place-items-center rounded-xl border border-line bg-card active:scale-95"
      >
        <ChevronLeft className="size-5" />
      </Link>
      <div className="min-w-0">
        <h1 className="truncate text-xl font-extrabold">{title}</h1>
        {subtitle && <p className="truncate text-sm text-muted">{subtitle}</p>}
      </div>
    </div>
  );
}

export function DemoBanner({ error, compact }: { error?: string; compact?: boolean }) {
  const { t } = useLang();
  if (compact) {
    return (
      <p className="mx-4 mt-3 flex items-center gap-2 rounded-lg bg-warning/10 px-3 py-1.5 text-xs font-semibold text-warning">
        <AlertTriangle className="size-3.5 shrink-0" />{" "}
        {t("Dữ liệu mẫu — chưa đọc được đề từ Supabase", "Sample data — could not load exams from Supabase")}
      </p>
    );
  }
  return (
    <div className="mx-4 my-2 flex gap-2 rounded-xl border border-warning/40 bg-warning/10 p-3 text-sm">
      <AlertTriangle className="mt-0.5 size-4 shrink-0 text-warning" />
      <div>
        <p className="font-semibold text-warning">{t("Đang dùng dữ liệu mẫu", "Using sample data")}</p>
        <p className="text-muted">
          {t("Chưa đọc được đề từ Supabase", "Could not load exams from Supabase")}
          {error ? ` (${error})` : ""}. {t("Chạy", "Run")} <code>supabase/setup.sql</code>{" "}
          {t("để cấp quyền đọc.", "to grant read access.")}
        </p>
      </div>
    </div>
  );
}

export function Spinner({ label }: { label?: string }) {
  const { t } = useLang();
  return (
    <div className="flex flex-1 flex-col items-center justify-center gap-3 py-16 text-muted">
      <div className="size-10 animate-spin rounded-full border-4 border-safety/30 border-t-safety" />
      <p className="text-sm">{label ?? t("Đang tải…", "Loading…")}</p>
    </div>
  );
}

/** Bottom sheet chọn chế độ: Luyện từng câu / Thi thử bấm giờ. */
export function ModePicker({
  open,
  title,
  subtitle,
  baseQuery,
  minutes,
  timedCounts,
  top,
  extra,
  onClose,
}: {
  open: boolean;
  title: string;
  subtitle?: string;
  baseQuery: string;
  minutes: number;
  /** Thi thử chọn số câu (vd chuyên đề 88–160 câu): mỗi lựa chọn → `&n=…`, thời gian theo `examMinutes`. */
  timedCounts?: number[];
  /** Nội dung trên các chế độ (vd điểm các lần thi thử của đề). */
  top?: ReactNode;
  /** Nội dung thêm dưới các chế độ (vd danh sách tiểu mục của chuyên đề). */
  extra?: ReactNode;
  onClose: () => void;
}) {
  const router = useRouter();
  const { t } = useLang();
  if (!open) return null;
  const go = (style: string) => router.push(`/quiz?${baseQuery}&style=${style}`);
  return (
    <div className="fixed inset-0 z-50 flex items-end justify-center pc:items-center" role="dialog" aria-modal="true">
      <button className="absolute inset-0 bg-black/50" aria-label={t("Đóng", "Close")} onClick={onClose} />
      <div className="animate-sheet relative max-h-[90dvh] w-full max-w-xl overflow-y-auto rounded-t-3xl pc:max-w-2xl pc:rounded-b-3xl border-t-4 border-safety bg-card p-5 pb-[calc(1.25rem+env(safe-area-inset-bottom))] shadow-2xl">
        <div className="mx-auto mb-4 h-1.5 w-12 rounded-full bg-line" />
        <div className="mb-4 flex items-start gap-3">
          <div className="min-w-0 flex-1">
            <p className="text-xs font-semibold tracking-wider text-safety uppercase">{t("Chọn chế độ", "Choose a mode")}</p>
            <h2 className="text-lg leading-snug font-bold">{title}</h2>
            {subtitle && <p className="text-sm text-muted">{subtitle}</p>}
          </div>
          <button onClick={onClose} aria-label={t("Đóng", "Close")} className="grid size-10 place-items-center rounded-xl bg-surface">
            <X className="size-5" />
          </button>
        </div>
        {top}
        <div className="grid grid-cols-1 gap-3">
          <SheetOption
            icon={<ListChecks className="size-6" />}
            title={t("Luyện từng câu", "Practice")}
            desc={t("Chấm ngay sau mỗi câu, hiện giải thích tiếng Việt", "Instant feedback and an explanation after each question")}
            onClick={() => go("practice")}
            primary
          />
          {timedCounts?.length ? (
            <div className="rounded-2xl border-2 border-warning/60 bg-warning/10 p-4">
              <div className="mb-3 flex items-center gap-4">
                <Timer className="size-6 shrink-0 text-warning" />
                <span>
                  <span className="block font-bold">{t("Thi thử bấm giờ", "Timed mock exam")}</span>
                  <span className="block text-sm text-muted">
                    {t("Câu ngẫu nhiên · khoảng 2 phút/câu · chấm điểm cuối", "Random questions · about 2 min each · scored at the end")}
                  </span>
                </span>
              </div>
              <div className="grid grid-cols-3 gap-2">
                {timedCounts.map((n) => (
                  <button
                    key={n}
                    type="button"
                    onClick={() => router.push(`/quiz?${baseQuery}&n=${n}&style=timed`)}
                    className="flex min-h-14 flex-col items-center justify-center rounded-xl border border-warning/60 bg-card px-2 py-1.5 active:scale-[0.97]"
                  >
                    <span className="font-bold">{t(`${n} câu`, plural(n, "question"))}</span>
                    <span className="text-xs text-muted">
                      {examMinutes(n)} {t("phút", "min")}
                    </span>
                  </button>
                ))}
              </div>
            </div>
          ) : (
            <SheetOption
              icon={<Timer className="size-6" />}
              title={t("Thi thử bấm giờ", "Timed mock exam")}
              desc={t(
                `Làm hết rồi nộp bài · ${minutes} phút · chấm điểm cuối`,
                `Answer everything, then submit · ${minutes} min · scored at the end`,
              )}
              onClick={() => go("timed")}
            />
          )}
        </div>
        {extra}
      </div>
    </div>
  );
}

function SheetOption({
  icon,
  title,
  desc,
  onClick,
  primary,
}: {
  icon: ReactNode;
  title: string;
  desc: string;
  onClick: () => void;
  primary?: boolean;
}) {
  return (
    <button
      type="button"
      onClick={onClick}
      className={`flex min-h-16 items-center gap-4 rounded-2xl border-2 p-4 text-left transition active:scale-[0.98] ${
        primary ? "border-safety bg-safety text-charcoal" : "border-warning/60 bg-warning/10 text-fg"
      }`}
    >
      <span className={primary ? "" : "text-warning"}>{icon}</span>
      <span>
        <span className="block font-bold">{title}</span>
        <span className={`block text-sm ${primary ? "text-charcoal/75" : "text-muted"}`}>{desc}</span>
      </span>
    </button>
  );
}
