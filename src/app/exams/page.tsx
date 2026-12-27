"use client";

import { useEffect, useMemo, useState, useSyncExternalStore } from "react";
import { ChevronRight, FileText } from "lucide-react";
import { fetchExams, type Loaded } from "@/lib/data";
import type { Exam } from "@/lib/types";
import { examMinutes } from "@/lib/timing";
import { examQuota, sectionsFor } from "@/lib/examSections";
import { examTitle, pick, plural, useLang, type Lang } from "@/lib/i18n";
import { attemptsByExam, attemptsSnapshot, subscribeAttempts, syncAttempts } from "@/lib/attempts";
import { useAuth } from "@/components/AuthProvider";
import { ExamHistory } from "@/components/ExamHistory";
import { DemoBanner, ModePicker, PageTitle, Spinner } from "@/components/ui";

/** "R7-1 · Đề 66 câu · chỉ cần làm 45 câu" (số câu phải làm theo cách chia 必須/選択 của đề). */
function examSubtitle(e: Exam | null, lang: Lang): string | undefined {
  if (!e) return undefined;
  const sec = sectionsFor(e.year_label);
  if (!sec) return e.year_label ?? undefined;
  const { mustAnswer, total } = examQuota(sec);
  const quota = pick(
    lang,
    `Đề ${total} câu · chỉ cần làm ${mustAnswer} câu`,
    `${total} questions · answer only ${mustAnswer}`,
  );
  return [e.year_label, quota].filter(Boolean).join(" · ");
}

export default function ExamsPage() {
  const { lang, t } = useLang();
  const [res, setRes] = useState<Loaded<Exam[]> | null>(null);
  const [picked, setPicked] = useState<Exam | null>(null);
  const { user } = useAuth();
  const snap = useSyncExternalStore(subscribeAttempts, attemptsSnapshot, () => null);
  const attempts = useMemo(() => attemptsByExam(user ? snap : null), [user, snap]);
  const userId = user?.id;
  useEffect(() => {
    if (userId) void syncAttempts(userId);
  }, [userId]);

  /** "Cao nhất 28/45 · Đạt · 3 lần thi" */
  const bestLine = (e: Exam) => {
    const list = attempts.get(String(e.id));
    if (!list) return null;
    const best = list.reduce((a, b) => (b.score > a.score ? b : a));
    return [
      t("Cao nhất", "Best") + ` ${best.score}/${best.max}`,
      best.score >= best.passMark ? t("Đạt", "Passed") : t("Chưa đạt", "Not passed"),
      t(`${list.length} lần thi`, plural(list.length, "attempt")),
    ].join(" · ");
  };

  useEffect(() => {
    fetchExams().then(setRes);
  }, []);

  const groups = useMemo(() => {
    const m = new Map<string, Exam[]>();
    for (const e of res?.data ?? []) {
      const k = e.year_label || "";
      m.set(k, [...(m.get(k) ?? []), e]);
    }
    return [...m.entries()];
  }, [res]);

  return (
    <>
      <PageTitle title={t("Luyện theo Năm / Kỳ thi", "By year / exam")} subtitle={t("Chọn một đề để bắt đầu", "Choose an exam to start")} />
      {!res ? (
        <Spinner />
      ) : (
        <>
          {res.demo && <DemoBanner error={res.error} />}
          <div className="flex flex-col gap-5 px-4 pt-2 pb-8 pc:grid pc:grid-cols-2 pc:gap-x-4">
            {groups.map(([year, exams]) => (
              <section key={year}>
                <h2 className="mb-2 flex items-center gap-2 text-sm font-bold text-muted">
                  <span className="h-4 w-1.5 rounded bg-safety" /> {year || t("Khác", "Other")}
                </h2>
                <div className="grid grid-cols-1 gap-2">
                  {exams.map((e) => (
                    <button
                      key={String(e.id)}
                      type="button"
                      onClick={() => setPicked(e)}
                      className="flex min-h-16 items-center gap-3 rounded-2xl border border-line bg-card p-4 text-left shadow-sm active:scale-[0.98]"
                    >
                      <FileText className="size-6 shrink-0 text-safety" />
                      <span className="min-w-0 flex-1">
                        <span className="block font-semibold">{examTitle(e.title, lang)}</span>
                        {e.total_questions ? (
                          <span className="block text-sm text-muted">{t(`${e.total_questions} câu`, plural(e.total_questions, "question"))}</span>
                        ) : null}
                        {bestLine(e) && <span className="block text-sm font-semibold">{bestLine(e)}</span>}
                      </span>
                      <ChevronRight className="size-5 text-muted" />
                    </button>
                  ))}
                </div>
              </section>
            ))}
          </div>
        </>
      )}
      <ModePicker
        open={!!picked}
        title={picked ? examTitle(picked.title, lang) : ""}
        subtitle={examSubtitle(picked, lang)}
        baseQuery={`source=exam&id=${encodeURIComponent(String(picked?.id ?? ""))}`}
        minutes={picked?.time_limit_minutes || examMinutes(picked?.total_questions)}
        top={picked && <ExamHistory key={String(picked.id)} attempts={attempts.get(String(picked.id)) ?? []} className="mb-4" />}
        onClose={() => setPicked(null)}
      />
    </>
  );
}
