"use client";

import { useSyncExternalStore } from "react";
import { CalendarClock, FileText, PartyPopper } from "lucide-react";
import { NEXT_EXAM, examPhase, formatDay, todayKeyJST } from "@/lib/examDates";
import { plural, useLang } from "@/lib/i18n";

/** Ngày hiện tại (JST) dưới dạng chuỗi — đổi khi qua ngày hoặc khi quay lại tab. */
function subscribe(cb: () => void) {
  const id = window.setInterval(cb, 60_000);
  document.addEventListener("visibilitychange", cb);
  return () => {
    window.clearInterval(id);
    document.removeEventListener("visibilitychange", cb);
  };
}

export function ExamCountdown() {
  const { lang, t } = useLang();
  const today = useSyncExternalStore(subscribe, () => todayKeyJST(), () => null);
  if (!today) return <div className="h-[92px] rounded-2xl border border-line bg-card" aria-hidden />;

  const s = NEXT_EXAM;
  const phase = examPhase(s, today);
  if (phase.kind === "done") return null;

  const applyRange = `${formatDay(s.applyStart, lang)} – ${formatDay(s.applyEnd, lang, true)}`;

  return (
    <section aria-label={t("Đếm ngược kỳ thi", "Exam countdown")} className="flex flex-col gap-2">
      {phase.kind === "applying" && (
        <div role="status" className="flex items-start gap-3 rounded-2xl border border-warning/40 bg-warning/10 px-4 py-3 text-warning">
          <FileText className="mt-0.5 size-5 shrink-0" />
          <p className="text-sm font-semibold leading-snug">
            {t("Đang mở nộp hồ sơ", "Applications are open")} ({applyRange}) —{" "}
            {phase.daysLeftToApply === 0
              ? t("hôm nay là ngày cuối!", "today is the last day!")
              : t(`còn ${phase.daysLeftToApply} ngày.`, `${plural(phase.daysLeftToApply, "day")} left.`)}
          </p>
        </div>
      )}

      <div className="flex items-center gap-4 rounded-2xl border border-line bg-card p-4 shadow-sm">
        <span className="grid size-14 shrink-0 place-items-center rounded-2xl bg-safety text-charcoal">
          {phase.kind === "exam-day" ? <PartyPopper className="size-7" /> : <CalendarClock className="size-7" />}
        </span>
        <div className="min-w-0 flex-1">
          <p className="text-xs font-bold tracking-wider text-muted">{s.label} · 第一次検定</p>
          {phase.kind === "exam-day" ? (
            <p className="text-lg font-extrabold">{t("Hôm nay thi — chúc bạn may mắn! 🍀", "Exam day — good luck! 🍀")}</p>
          ) : phase.kind === "waiting-result" ? (
            <p className="font-bold leading-snug">
              {t("Kết quả công bố ngày", "Results announced on")} {formatDay(s.resultDate, lang, true)}
              <span className="block text-sm font-normal text-muted">
                {t(`Còn ${phase.daysToResult} ngày`, `${plural(phase.daysToResult, "day")} to go`)}
              </span>
            </p>
          ) : (
            <>
              <p className="leading-tight">
                {t("Còn ", "")}
                <span className="text-3xl font-extrabold text-safety-deep dark:text-safety">{phase.daysToExam}</span>{" "}
                <span className="font-bold">{t("ngày", phase.daysToExam === 1 ? "day" : "days")}</span>{" "}
                {t("đến ngày thi", "until the exam on")} {formatDay(s.examDate, lang, true)}
              </p>
              {phase.kind === "before-apply" && (
                <p className="mt-0.5 text-sm text-muted">
                  {t(
                    `Nộp hồ sơ ${applyRange} (còn ${phase.daysToApply} ngày đến ngày mở)`,
                    `Apply ${applyRange} (opens in ${plural(phase.daysToApply, "day")})`,
                  )}
                </p>
              )}
              {phase.kind === "before-exam" && <p className="mt-0.5 text-sm text-muted">{t("Đã hết hạn nộp hồ sơ", "Applications are closed")}</p>}
            </>
          )}
        </div>
      </div>
    </section>
  );
}
