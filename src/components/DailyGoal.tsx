"use client";

import Link from "next/link";
import { useEffect, useSyncExternalStore } from "react";
import { Flame, Target } from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { computeDailyGoal, dailyFromSnapshot, dailySnapshot, ensureTodayGoal, subscribeDaily, syncDaily } from "@/lib/daily";
import { fetchTotalQuestionCount } from "@/lib/data";
import { todayKeyJST } from "@/lib/examDates";
import { plural, useLang } from "@/lib/i18n";
import { countAnswered } from "@/lib/progress";

/** Ngày hiện tại (JST) — đổi khi qua ngày hoặc khi quay lại tab. */
function subscribeDay(cb: () => void) {
  const id = window.setInterval(cb, 60_000);
  document.addEventListener("visibilitychange", cb);
  return () => {
    window.clearInterval(id);
    document.removeEventListener("visibilitychange", cb);
  };
}

export function DailyGoal() {
  const { t } = useLang();
  const { user, ready } = useAuth();
  const today = useSyncExternalStore(subscribeDay, () => todayKeyJST(), () => null);
  const snap = useSyncExternalStore(subscribeDaily, dailySnapshot, () => null);
  const d = dailyFromSnapshot(snap, today);
  const goalSet = d?.goalSet ?? true;

  // Đăng nhập: gộp lịch sử các ngày với tài khoản.
  useEffect(() => {
    if (ready && user) void syncDaily(user.id);
  }, [ready, user]);

  // Chốt mục tiêu hôm nay (1 lần / ngày): số câu chưa làm / số ngày còn lại.
  useEffect(() => {
    if (!ready || !today || goalSet) return;
    let alive = true;
    (async () => {
      if (user) await syncDaily(user.id, today); // tài khoản có thể đã chốt mục tiêu hôm nay
      const [total, answered] = await Promise.all([fetchTotalQuestionCount(), countAnswered(user?.id)]);
      if (alive) ensureTodayGoal(computeDailyGoal(total, answered, today), user?.id);
    })();
    return () => {
      alive = false;
    };
  }, [ready, user, today, goalSet]);

  if (!d) return <div className="h-[132px] rounded-2xl border border-line bg-card" aria-hidden />;

  const pct = Math.min(100, Math.round((d.done / d.goal) * 100));
  const done = d.done >= d.goal;

  return (
    <section aria-label={t("Mục tiêu hôm nay", "Today's goal")} className="rounded-2xl border border-line bg-card p-4 shadow-sm">
      <div className="flex items-center gap-3">
        <span className="grid size-11 shrink-0 place-items-center rounded-xl bg-safety text-charcoal">
          <Target className="size-6" />
        </span>
        <div className="min-w-0 flex-1">
          <p className="text-xs font-bold tracking-wider text-muted">{t("MỤC TIÊU HÔM NAY", "TODAY'S GOAL")}</p>
          <p className="leading-tight">
            <span className="text-2xl font-extrabold tabular-nums">{d.done}</span>
            <span className="font-bold text-muted">/{t(`${d.goal} câu`, plural(d.goal, "question"))}</span>
            {done && <span className="ml-2 text-sm font-bold text-ok">{t("✓ Đã đạt!", "✓ Done!")}</span>}
          </p>
        </div>
        <span
          className={`flex shrink-0 items-center gap-1 rounded-xl px-2.5 py-1.5 text-sm font-bold ${
            d.streak ? "bg-warning/10 text-warning" : "bg-surface text-muted"
          }`}
          title={t("Số ngày liên tiếp đạt mục tiêu", "Days in a row you met your goal")}
        >
          <Flame className="size-4" /> {t(`${d.streak} ngày`, plural(d.streak, "day"))}
        </span>
      </div>
      <div
        className="mt-3 h-2.5 overflow-hidden rounded-full bg-surface"
        role="progressbar"
        aria-valuemin={0}
        aria-valuemax={d.goal}
        aria-valuenow={Math.min(d.done, d.goal)}
      >
        <div className={`h-full rounded-full transition-all ${done ? "bg-ok" : "bg-safety"}`} style={{ width: `${pct}%` }} />
      </div>
      <div className="mt-3 flex items-center gap-3">
        <p className="min-w-0 flex-1 text-xs leading-snug text-muted">
          {d.streak
            ? done
              ? t("Giữ chuỗi ngày mai nhé!", "Keep the streak going tomorrow!")
              : t(
                  `Đạt mục tiêu hôm nay để lên ${d.streak + 1} ngày liên tiếp.`,
                  `Meet today's goal to reach ${d.streak + 1} days in a row.`,
                )
            : t("Đạt mục tiêu mỗi ngày để tạo chuỗi ngày học liên tục.", "Meet your goal every day to build a study streak.")}
        </p>
        <Link
          href="/quiz?source=random&style=practice"
          className="flex h-11 shrink-0 items-center rounded-xl bg-safety px-4 text-sm font-bold text-charcoal active:scale-[0.98]"
        >
          {t("Làm tiếp 10 câu", "Do 10 more")}
        </Link>
      </div>
    </section>
  );
}
