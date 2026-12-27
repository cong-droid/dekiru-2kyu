"use client";

import Link from "next/link";
import { useEffect, useSyncExternalStore, type ReactNode } from "react";
import { CalendarDays, ChevronRight, Layers, PlayCircle, RotateCcw, Star, Zap } from "lucide-react";
import { progressSnapshot, statsFromSnapshot, subscribeProgress } from "@/lib/progress";
import { useAuth } from "@/components/AuthProvider";
import { DailyGoal } from "@/components/DailyGoal";
import { ExamCountdown } from "@/components/ExamCountdown";
import { LoginNudge } from "@/components/LoginNudge";
import { supabaseConfigError } from "@/lib/supabase";
import { bookmarkSnapshot, loadBookmarks, parseBookmarks, subscribeBookmarks } from "@/lib/bookmarks";
import { plural, useLang } from "@/lib/i18n";
import { quizTitle, resumeFromSnapshot, resumeHref, resumeSnapshot, subscribeResume } from "@/lib/resume";

/** Mốc phút hiện tại — để đếm câu đến hạn ôn mà không gọi Date.now() trong lúc render. */
function subscribeMinute(cb: () => void) {
  const id = window.setInterval(cb, 60_000);
  document.addEventListener("visibilitychange", cb);
  return () => {
    window.clearInterval(id);
    document.removeEventListener("visibilitychange", cb);
  };
}
const minuteSnapshot = () => Math.floor(Date.now() / 60_000) * 60_000;

export default function Home() {
  const snap = useSyncExternalStore(subscribeProgress, progressSnapshot, () => null);
  const nowMs = useSyncExternalStore(subscribeMinute, minuteSnapshot, () => null);
  const { user, ready } = useAuth();
  const { lang, t } = useLang();
  // Lịch sử chỉ có khi đã đăng nhập (bản đệm trên máy thuộc về tài khoản đang đăng nhập).
  const stats = statsFromSnapshot(user ? snap : null, nowMs);
  const resumeSnap = useSyncExternalStore(subscribeResume, resumeSnapshot, () => null);
  const resume = user ? resumeFromSnapshot(resumeSnap, nowMs) : null;
  const rate = stats.answered ? Math.round((stats.correct / stats.answered) * 100) : 0;
  const bookmarkSnap = useSyncExternalStore(subscribeBookmarks, bookmarkSnapshot, () => null);
  const savedCount = user ? parseBookmarks(bookmarkSnap).size : 0;
  // Lấy câu đã lưu từ tài khoản (máy khác có thể đã thêm / bỏ lưu) → cập nhật bản đệm, thẻ tự vẽ lại.
  useEffect(() => {
    if (user) void loadBookmarks(user.id);
  }, [user]);

  return (
    <div className="flex flex-col gap-5 px-4 py-5 pc:grid pc:grid-cols-[2fr_3fr] pc:items-start">
      {/* Máy tính: cột trái tiến độ, cột phải chế độ luyện tập. Điện thoại: `contents` = xếp dọc như thường */}
      <div className="contents pc:flex pc:min-w-0 pc:flex-col pc:gap-5">
      <section className="relative overflow-hidden rounded-3xl bg-charcoal p-5 text-white shadow-lg dark:ring-1 dark:ring-line">
        <div className="hazard-stripe absolute -top-6 -right-10 h-14 w-48 rotate-12 opacity-80" />
        <p className="text-xs font-bold tracking-widest text-safety uppercase">2級土木施工管理技士 · 第一次検定</p>
        <h1 className="mt-1 text-2xl leading-tight font-extrabold">
          {t("Ôn thi mỗi ngày,", "Study every day,")}
          <br />
          {t(
            <>
              <span className="text-safety">đỗ ngay</span> lần đầu! 💪
            </>,
            <>
              <span className="text-safety">pass</span> the first time! 💪
            </>,
          )}
        </h1>
        <div className="mt-4 grid grid-cols-3 gap-2 text-center">
          <Stat value={user ? stats.answered : "–"} label={t("Câu đã làm", "Answered")} />
          <Stat value={user ? `${rate}%` : "–"} label={t("Tỉ lệ đúng", "Accuracy")} />
          <Stat value={user ? stats.wrong : "–"} label={t("Câu hay sai", "Mistakes")} accent />
        </div>
        {ready && !user && (
          <p className="mt-3 text-xs text-white/60">
            {t("Đăng nhập Google để lưu lịch sử và xem tiến độ của bạn.", "Sign in with Google to save your history and see your progress.")}
          </p>
        )}
      </section>

      {resume && (
        <Link
          href={resumeHref(resume)}
          className="flex min-h-16 items-center gap-3 rounded-2xl border-2 border-safety bg-safety/10 p-3 shadow-sm transition active:scale-[0.98]"
        >
          <PlayCircle className="size-9 shrink-0 text-safety-deep dark:text-safety" />
          <span className="min-w-0 flex-1">
            <span className="block truncate font-bold">{t("Tiếp tục", "Continue")} {quizTitle(resume.href, resume.title, lang)}</span>
            <span className="block text-sm text-muted">
              {t("Câu", "Question")} {resume.idx + 1}/{resume.ids.length} · {t("đã làm", "answered")} {Object.keys(resume.answers).length}
              {resume.style === "timed" ? t(" · thi thử (đồng hồ đang dừng)", " · mock exam (timer paused)") : ""}
            </span>
          </span>
          <ChevronRight className="size-5 shrink-0 text-muted" />
        </Link>
      )}

      {user ? (
        <DailyGoal />
      ) : (
        <LoginNudge
          title={t("Đăng nhập để lưu tiến độ", "Sign in to save your progress")}
          text={t(
            "Không cần đăng nhập vẫn làm bài được, nhưng chỉ khi đăng nhập Google thì lịch sử làm bài, kho câu sai, mục tiêu mỗi ngày và bài làm dở mới được lưu.",
            "You can practice without an account, but your history, mistake bank, daily goal and unfinished sessions are only saved when you sign in with Google.",
          )}
        />
      )}

      <ExamCountdown />

      {supabaseConfigError && (
        <p role="status" className="rounded-2xl border border-warning/40 bg-warning/10 px-4 py-3 text-sm text-warning">
          ⚠️ {t("Chưa kết nối được máy chủ dữ liệu — đang dùng câu hỏi mẫu.", "Could not reach the data server — using sample questions.")} (
          {supabaseConfigError[lang]})
        </p>
      )}

      </div>

      <section className="grid grid-cols-1 gap-3 xl:pc:grid-cols-2">
        <h2 className="xl:pc:col-span-2 text-sm font-bold tracking-wider text-muted uppercase">{t("Chế độ luyện tập", "Practice modes")}</h2>
        <ModeCard
          href="/exams"
          icon={<CalendarDays className="size-7" />}
          title={t("Luyện theo Năm / Kỳ thi", "By year / exam")}
          desc={t("Đề thật 前期・後期 qua các năm", "Real 前期・後期 exams from past years")}
          tone="safety"
        />
        <ModeCard
          href="/topics"
          icon={<Layers className="size-7" />}
          title={t("Luyện theo Chuyên đề", "By topic")}
          desc="土木一般 · 専門土木 · 法規 · 施工管理"
          tone="safety"
        />
        <ModeCard
          href="/quiz?source=random&style=practice"
          icon={<Zap className="size-7" />}
          title={t("Luyện nhanh 10 câu", "Quick 10 questions")}
          desc={t("Ngẫu nhiên từ toàn bộ ngân hàng đề", "Random picks from the whole question bank")}
          tone="warning"
        />
        <ModeCard
          href="/wrong"
          icon={<RotateCcw className="size-7" />}
          title={t("Kho câu hay sai", "Mistake bank")}
          desc={
            !user
              ? t("Đăng nhập để lưu câu làm sai và ôn lại", "Sign in to save and review your mistakes")
              : stats.due
              ? t(`${stats.due} câu đến hạn ôn hôm nay`, `${plural(stats.due, "question")} due for review today`)
              : stats.wrong
                ? t(`${stats.wrong} câu trong kho · chưa đến hạn ôn`, `${plural(stats.wrong, "question")} saved · none due yet`)
                : t("Câu làm sai sẽ tự động vào đây", "Questions you miss are added here")
          }
          tone="warning"
          badge={stats.due || undefined}
        />
        <ModeCard
          href="/quiz?source=bookmark&style=practice"
          icon={<Star className="size-7" />}
          title={t("Câu đã lưu", "Saved questions") + (savedCount ? ` (${savedCount})` : "")}
          desc={
            !user
              ? t("Đăng nhập để lưu câu khó và luyện lại", "Sign in to save hard questions and practice them again")
              : savedCount
                ? t("Luyện lại các câu bạn đã đánh dấu ⭐", "Practice the questions you starred ⭐")
                : t("Bấm ⭐ ở câu bất kỳ để lưu lại", "Tap ⭐ on any question to save it")
          }
          tone="safety"
        />
      </section>
    </div>
  );
}

function Stat({ value, label, accent }: { value: ReactNode; label: string; accent?: boolean }) {
  return (
    <div className="rounded-xl bg-white/5 px-2 py-2.5 ring-1 ring-white/10">
      <p className={`text-xl font-extrabold ${accent ? "text-warning" : "text-white"}`}>{value}</p>
      <p className="text-[11px] text-white/60">{label}</p>
    </div>
  );
}

function ModeCard({
  href,
  icon,
  title,
  desc,
  tone,
  badge,
}: {
  href: string;
  icon: ReactNode;
  title: string;
  desc: string;
  tone: "safety" | "warning";
  badge?: number;
}) {
  return (
    <Link
      href={href}
      className="group flex min-h-20 items-center gap-4 rounded-2xl border border-line bg-card p-4 shadow-sm transition active:scale-[0.98]"
    >
      <span
        className={`relative grid size-14 shrink-0 place-items-center rounded-2xl ${
          tone === "safety" ? "bg-safety text-charcoal" : "bg-warning text-white"
        }`}
      >
        {icon}
        {badge !== undefined && (
          <span className="absolute -top-1.5 -right-1.5 grid h-6 min-w-6 place-items-center rounded-full border-2 border-card bg-ng px-1 text-xs font-bold text-white">
            {badge}
          </span>
        )}
      </span>
      <span className="min-w-0 flex-1">
        <span className="block font-bold">{title}</span>
        <span className="block text-sm leading-snug text-muted">{desc}</span>
      </span>
      <ChevronRight className="size-5 text-muted transition group-hover:translate-x-0.5" />
    </Link>
  );
}
