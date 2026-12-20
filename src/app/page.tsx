"use client";

import Link from "next/link";
import { useSyncExternalStore, type ReactNode } from "react";
import { CalendarDays, ChevronRight, Layers, PlayCircle, RotateCcw, Zap } from "lucide-react";
import { progressSnapshot, statsFromSnapshot, subscribeProgress } from "@/lib/progress";
import { useAuth } from "@/components/AuthProvider";
import { DailyGoal } from "@/components/DailyGoal";
import { ExamCountdown } from "@/components/ExamCountdown";
import { supabaseConfigError } from "@/lib/supabase";
import { resumeFromSnapshot, resumeHref, resumeSnapshot, subscribeResume } from "@/lib/resume";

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
  const stats = statsFromSnapshot(snap, nowMs);
  const resumeSnap = useSyncExternalStore(subscribeResume, resumeSnapshot, () => null);
  const resume = resumeFromSnapshot(resumeSnap, nowMs);
  const { user } = useAuth();
  const rate = stats.answered ? Math.round((stats.correct / stats.answered) * 100) : 0;

  return (
    <div className="flex flex-col gap-5 px-4 py-5">
      <section className="relative overflow-hidden rounded-3xl bg-charcoal p-5 text-white shadow-lg dark:ring-1 dark:ring-line">
        <div className="hazard-stripe absolute -top-6 -right-10 h-14 w-48 rotate-12 opacity-80" />
        <p className="text-xs font-bold tracking-widest text-safety uppercase">2級土木施工管理技士 · 第一次検定</p>
        <h1 className="mt-1 text-2xl leading-tight font-extrabold">
          Ôn thi mỗi ngày,
          <br />
          <span className="text-safety">đỗ ngay</span> lần đầu! 💪
        </h1>
        <div className="mt-4 grid grid-cols-3 gap-2 text-center">
          <Stat value={stats.answered} label="Câu đã làm" />
          <Stat value={`${rate}%`} label="Tỉ lệ đúng" />
          <Stat value={stats.wrong} label="Câu hay sai" accent />
        </div>
        {!user && (
          <p className="mt-3 text-xs text-white/60">Tiến độ đang lưu trên máy này. Đăng nhập Google để lưu vào tài khoản.</p>
        )}
      </section>

      {resume && (
        <Link
          href={resumeHref(resume)}
          className="flex min-h-16 items-center gap-3 rounded-2xl border-2 border-safety bg-safety/10 p-3 shadow-sm transition active:scale-[0.98]"
        >
          <PlayCircle className="size-9 shrink-0 text-safety-deep dark:text-safety" />
          <span className="min-w-0 flex-1">
            <span className="block truncate font-bold">Tiếp tục {resume.title}</span>
            <span className="block text-sm text-muted">
              Câu {resume.idx + 1}/{resume.ids.length} · đã làm {Object.keys(resume.answers).length}
              {resume.style === "timed" ? " · thi thử (đồng hồ đang dừng)" : ""}
            </span>
          </span>
          <ChevronRight className="size-5 shrink-0 text-muted" />
        </Link>
      )}

      <DailyGoal />

      <ExamCountdown />

      {supabaseConfigError && (
        <p role="status" className="rounded-2xl border border-warning/40 bg-warning/10 px-4 py-3 text-sm text-warning">
          ⚠️ Chưa kết nối được máy chủ dữ liệu — đang dùng câu hỏi mẫu. ({supabaseConfigError})
        </p>
      )}

      <section className="grid grid-cols-1 gap-3">
        <h2 className="text-sm font-bold tracking-wider text-muted uppercase">Chế độ luyện tập</h2>
        <ModeCard
          href="/exams"
          icon={<CalendarDays className="size-7" />}
          title="Luyện theo Năm / Kỳ thi"
          desc="Đề thật 前期・後期 qua các năm"
          tone="safety"
        />
        <ModeCard
          href="/topics"
          icon={<Layers className="size-7" />}
          title="Luyện theo Chuyên đề"
          desc="土木一般 · 専門土木 · 法規 · 施工管理"
          tone="safety"
        />
        <ModeCard
          href="/quiz?source=random&style=practice"
          icon={<Zap className="size-7" />}
          title="Luyện nhanh 10 câu"
          desc="Ngẫu nhiên từ toàn bộ ngân hàng đề"
          tone="warning"
        />
        <ModeCard
          href="/wrong"
          icon={<RotateCcw className="size-7" />}
          title="Kho câu hay sai"
          desc={
            stats.due
              ? `${stats.due} câu đến hạn ôn hôm nay`
              : stats.wrong
                ? `${stats.wrong} câu trong kho · chưa đến hạn ôn`
                : "Câu làm sai sẽ tự động vào đây"
          }
          tone="warning"
          badge={stats.due || undefined}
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
