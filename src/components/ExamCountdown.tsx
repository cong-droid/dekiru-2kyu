"use client";

import { useSyncExternalStore } from "react";
import { CalendarClock, FileText, PartyPopper } from "lucide-react";
import { NEXT_EXAM, examPhase, formatDayVi, todayKeyJST } from "@/lib/examDates";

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
  const today = useSyncExternalStore(subscribe, () => todayKeyJST(), () => null);
  if (!today) return <div className="h-[92px] rounded-2xl border border-line bg-card" aria-hidden />;

  const s = NEXT_EXAM;
  const phase = examPhase(s, today);
  if (phase.kind === "done") return null;

  const applyRange = `${formatDayVi(s.applyStart)} – ${formatDayVi(s.applyEnd, true)}`;

  return (
    <section aria-label="Đếm ngược kỳ thi" className="flex flex-col gap-2">
      {phase.kind === "applying" && (
        <div role="status" className="flex items-start gap-3 rounded-2xl border border-warning/40 bg-warning/10 px-4 py-3 text-warning">
          <FileText className="mt-0.5 size-5 shrink-0" />
          <p className="text-sm font-semibold leading-snug">
            Đang mở nộp hồ sơ ({applyRange}) —{" "}
            {phase.daysLeftToApply === 0 ? "hôm nay là ngày cuối!" : `còn ${phase.daysLeftToApply} ngày.`}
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
            <p className="text-lg font-extrabold">Hôm nay thi — chúc bạn may mắn! 🍀</p>
          ) : phase.kind === "waiting-result" ? (
            <p className="font-bold leading-snug">
              Kết quả công bố ngày {formatDayVi(s.resultDate, true)}
              <span className="block text-sm font-normal text-muted">Còn {phase.daysToResult} ngày</span>
            </p>
          ) : (
            <>
              <p className="leading-tight">
                Còn <span className="text-3xl font-extrabold text-safety-deep dark:text-safety">{phase.daysToExam}</span>{" "}
                <span className="font-bold">ngày</span> đến ngày thi {formatDayVi(s.examDate, true)}
              </p>
              {phase.kind === "before-apply" && (
                <p className="mt-0.5 text-sm text-muted">
                  Nộp hồ sơ {applyRange} (còn {phase.daysToApply} ngày đến ngày mở)
                </p>
              )}
              {phase.kind === "before-exam" && <p className="mt-0.5 text-sm text-muted">Đã hết hạn nộp hồ sơ</p>}
            </>
          )}
        </div>
      </div>
    </section>
  );
}
