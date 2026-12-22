"use client";

import { Check, X } from "lucide-react";
import { useState } from "react";
import type { Attempt } from "@/lib/attempts";
import { formatDay, todayKeyJST } from "@/lib/examDates";
import { type Lang, plural, useLang } from "@/lib/i18n";

/** Số lần thi gần nhất vẽ trên biểu đồ. */
const SHOWN = 10;

function duration(sec: number, lang: Lang) {
  const m = Math.max(1, Math.round(sec / 60));
  const h = Math.floor(m / 60);
  const unit = lang === "en" ? ["h", "min"] : ["giờ", "phút"];
  return [h ? `${h} ${unit[0]}` : "", m % 60 || !h ? `${m % 60} ${unit[1]}` : ""].filter(Boolean).join(" ");
}

/** Điểm các lần thi thử của MỘT đề (cũ trước mới sau): cột điểm + vạch đỗ; chạm vào cột để xem chi tiết. */
export function ExamHistory({ attempts, className = "" }: { attempts: Attempt[]; className?: string }) {
  const { lang, t } = useLang();
  const [picked, setPicked] = useState<string | null>(null);
  if (!attempts.length) return null;

  const first = Math.max(0, attempts.length - SHOWN);
  const shown = attempts.slice(first);
  const pickedAt = attempts.findIndex((a) => a.id === picked);
  const at = pickedAt >= first ? pickedAt : attempts.length - 1;
  const cur = attempts[at];
  const prev = attempts[at - 1];
  const { max, passMark } = attempts[attempts.length - 1];
  const day = (a: Attempt) => formatDay(todayKeyJST(Date.parse(a.takenAt)), lang, true);
  const passed = cur.score >= cur.passMark;
  const diff = prev ? cur.score - prev.score : 0;

  return (
    <section className={`rounded-2xl border border-line bg-card p-4 ${className}`}>
      <div className="flex items-baseline justify-between gap-3">
        <h3 className="font-bold">{t("Điểm các lần thi thử", "Mock exam scores")}</h3>
        <span className="shrink-0 text-xs text-muted">
          {first
            ? t(`${SHOWN} lần gần nhất / ${attempts.length}`, `Last ${SHOWN} of ${attempts.length}`)
            : t(`${attempts.length} lần`, plural(attempts.length, "attempt"))}
        </span>
      </div>

      {attempts.length > 1 && (
        <div className="mt-3 flex">
          <div className="relative min-w-0 flex-1">
            <div className="relative flex h-32 border-b border-line">
              {shown.map((a, i) => (
                <button
                  key={a.id}
                  type="button"
                  aria-pressed={a.id === cur.id}
                  aria-label={
                    t(`Lần ${first + i + 1}`, `Attempt ${first + i + 1}`) +
                    `, ${day(a)}, ${a.score}/${a.max}, ` +
                    (a.score >= a.passMark ? t("đạt", "passed") : t("chưa đạt", "not passed"))
                  }
                  onClick={() => setPicked(a.id)}
                  onMouseEnter={() => setPicked(a.id)}
                  onFocus={() => setPicked(a.id)}
                  className="flex h-full min-w-0 flex-1 flex-col items-center justify-end"
                >
                  {a.id === cur.id && <span className="relative z-10 bg-card px-0.5 text-xs font-bold tabular-nums">{a.score}</span>}
                  <span
                    className="w-3/5 max-w-6 rounded-t bg-safety-deep"
                    // Chừa 1rem trên cùng cho số điểm của cột đang chọn
                    style={{ height: `calc((100% - 1rem) * ${a.score / a.max})` }}
                  />
                </button>
              ))}
              <span
                aria-hidden
                className="pointer-events-none absolute inset-x-0 border-t-2 border-dashed border-fg/60"
                style={{ bottom: `calc((100% - 1rem) * ${passMark / max})` }}
              />
            </div>
            <div aria-hidden className="mt-1 flex text-center text-xs text-muted tabular-nums">
              {shown.map((a, i) => (
                <span key={a.id} className={`min-w-0 flex-1 ${a.id === cur.id ? "font-bold text-fg" : ""}`}>
                  {first + i + 1}
                </span>
              ))}
            </div>
          </div>
          <div aria-hidden className="relative h-32 w-14 shrink-0 text-xs font-semibold">
            <span
              className="absolute left-1.5 translate-y-1/2 whitespace-nowrap"
              style={{ bottom: `calc((100% - 1rem) * ${passMark / max})` }}
            >
              {t("Đỗ", "Pass")} {passMark}
            </span>
          </div>
        </div>
      )}

      <div className="mt-3 text-sm" aria-live="polite">
        <p className="flex flex-wrap items-center gap-x-2 font-semibold">
          <span>
            {t(`Lần ${at + 1}`, `Attempt ${at + 1}`)}: {cur.score}/{cur.max}
          </span>
          <span className="inline-flex items-center gap-1">
            {passed ? <Check className="size-4 text-ok" /> : <X className="size-4 text-ng" />}
            {passed ? t("Đạt", "Passed") : t("Chưa đạt", "Not passed")}
          </span>
        </p>
        <p className="text-muted">
          {day(cur)} · {duration(cur.durationSec, lang)}
          {prev &&
            " · " +
              (diff
                ? t(
                    `${diff > 0 ? "tăng" : "giảm"} ${Math.abs(diff)} câu so với lần trước`,
                    `${diff > 0 ? "up" : "down"} ${Math.abs(diff)} from the previous attempt`,
                  )
                : t("bằng lần trước", "same as the previous attempt"))}
        </p>
        {attempts.length === 1 && (
          <p className="mt-1 text-muted">
            {t("Thi thử đề này thêm lần nữa để so sánh điểm.", "Take this mock exam again to compare your scores.")}
          </p>
        )}
      </div>
    </section>
  );
}
