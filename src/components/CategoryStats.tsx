"use client";

import Link from "next/link";
import { useEffect, useState } from "react";
import { BarChart3, Target } from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { CATEGORIES } from "@/lib/categories";
import { plural, useLang } from "@/lib/i18n";
import { getCategoryStats, subscribeProgress, type CategoryStat } from "@/lib/progress";
import { LoginNudge } from "./LoginNudge";

/** Mốc đỗ: đúng ≥ 60%. */
const PASS = 60;
/** Nhóm phải làm ít nhất chừng này câu mới được xét "yếu nhất". */
const MIN_FOR_WEAKEST = 5;
const DRILL_N = 10;

const pct = (s: CategoryStat) => Math.round((s.correct / s.answered) * 100);

export function CategoryStats() {
  const { user, ready } = useAuth();
  const { lang, t } = useLang();
  const [stats, setStats] = useState<Record<string, CategoryStat> | null>(null);

  useEffect(() => {
    if (!ready || !user?.id) return;
    let alive = true;
    const load = () =>
      getCategoryStats(user?.id).then((s) => {
        if (alive) setStats(s);
      });
    load();
    const unsub = subscribeProgress(load);
    return () => {
      alive = false;
      unsub();
    };
  }, [ready, user?.id]);

  if (ready && !user) {
    return (
      <LoginNudge
        className="mx-4"
        title={t("Thống kê chuyên đề", "Topic stats")}
        text={t(
          "Đăng nhập Google để lưu kết quả và xem tỉ lệ đúng của từng nhóm, cùng gợi ý nhóm yếu nhất.",
          "Sign in with Google to save your results, see your accuracy by topic and find your weakest one.",
        )}
      />
    );
  }

  if (!stats) {
    return <div className="mx-4 h-56 animate-pulse rounded-2xl border border-line bg-card" aria-hidden />;
  }

  const rows = CATEGORIES.map((c) => ({ ...c, stat: stats[c.key] }));
  const candidates = rows.filter((r) => r.stat && r.stat.answered >= MIN_FOR_WEAKEST);
  const weakest = candidates.length
    ? candidates.reduce((a, b) => (pct(b.stat!) < pct(a.stat!) ? b : a))
    : null;
  const anyAnswered = rows.some((r) => r.stat?.answered);

  return (
    <section className="mx-4 rounded-2xl border border-line bg-card p-4 shadow-sm">
      <h2 className="flex items-center gap-2 font-bold">
        <BarChart3 className="size-5 text-safety-deep dark:text-safety" />
        {t("Thống kê chuyên đề", "Topic stats")}
      </h2>
      <p className="mt-0.5 text-xs text-muted">
        {t("Tỉ lệ đúng theo lần làm gần nhất · vạch = mốc đỗ", "Accuracy on your latest attempts · line = pass mark")} {PASS}%
      </p>

      <ul className="mt-3 flex flex-col gap-3">
        {rows.map((r) => {
          const p = r.stat?.answered ? pct(r.stat) : null;
          const passed = p !== null && p >= PASS;
          return (
            <li key={r.key}>
              <div className="flex items-baseline justify-between gap-2 text-sm">
                <span className="min-w-0 truncate">
                  <span className="font-bold">{r.key}</span>
                  <span className="text-muted"> · {r[lang]}</span>
                </span>
                <span className="shrink-0 tabular-nums">
                  {p === null ? (
                    <span className="text-muted">{t("chưa làm", "not started")}</span>
                  ) : (
                    <>
                      <span className={`font-extrabold ${passed ? "text-ok" : "text-warning"}`}>{p}%</span>
                      <span className="text-xs text-muted">
                        {" "}
                        ({r.stat!.correct}/{r.stat!.answered})
                      </span>
                    </>
                  )}
                </span>
              </div>
              <div
                className="relative mt-1.5 h-2.5 rounded-full bg-surface ring-1 ring-line"
                role="meter"
                aria-label={`${r.key}: ${t("tỉ lệ đúng", "accuracy")}`}
                aria-valuemin={0}
                aria-valuemax={100}
                aria-valuenow={p ?? 0}
              >
                {p !== null && (
                  <div
                    className={`h-full rounded-full ${passed ? "bg-ok" : "bg-warning"}`}
                    style={{ width: `${Math.max(p, 2)}%` }}
                  />
                )}
                <div className="absolute -top-1 -bottom-1 w-0.5 rounded bg-fg/70" style={{ left: `${PASS}%` }} aria-hidden />
              </div>
            </li>
          );
        })}
      </ul>

      {weakest ? (
        <Link
          href={`/quiz?source=topic&cat=${encodeURIComponent(weakest.key)}&n=${DRILL_N}&style=practice`}
          className="mt-4 flex min-h-12 items-center justify-center gap-2 rounded-xl bg-warning px-4 font-bold text-white active:scale-[0.98]"
        >
          <Target className="size-5" />
          {t(`Luyện ${DRILL_N} câu nhóm yếu nhất`, `${DRILL_N} questions on your weakest topic`)} · {weakest.key}
        </Link>
      ) : (
        <p className="mt-4 rounded-xl bg-surface px-3 py-2.5 text-center text-xs text-muted">
          {anyAnswered
            ? t(
                `Làm thêm để mỗi nhóm có ít nhất ${MIN_FOR_WEAKEST} câu, app sẽ gợi ý nhóm yếu nhất.`,
                `Answer at least ${plural(MIN_FOR_WEAKEST, "question")} per topic to see your weakest one.`,
              )
            : t("Làm vài câu để xem tỉ lệ đúng từng nhóm.", "Answer a few questions to see your accuracy by topic.")}
        </p>
      )}
    </section>
  );
}
