"use client";

import { useEffect, useMemo, useState } from "react";
import { ChevronRight, FileText } from "lucide-react";
import { fetchExams, type Loaded } from "@/lib/data";
import type { Exam } from "@/lib/types";
import { examMinutes } from "@/lib/timing";
import { examQuota, sectionsFor } from "@/lib/examSections";
import { DemoBanner, ModePicker, PageTitle, Spinner } from "@/components/ui";

/** "R7-1 · Đề 66 câu · chỉ cần làm 45 câu" (số câu phải làm theo cách chia 必須/選択 của đề). */
function examSubtitle(e: Exam | null): string | undefined {
  if (!e) return undefined;
  const sec = sectionsFor(e.year_label);
  if (!sec) return e.year_label ?? undefined;
  const { mustAnswer, total } = examQuota(sec);
  return [e.year_label, `Đề ${total} câu · chỉ cần làm ${mustAnswer} câu`].filter(Boolean).join(" · ");
}

export default function ExamsPage() {
  const [res, setRes] = useState<Loaded<Exam[]> | null>(null);
  const [picked, setPicked] = useState<Exam | null>(null);

  useEffect(() => {
    fetchExams().then(setRes);
  }, []);

  const groups = useMemo(() => {
    const m = new Map<string, Exam[]>();
    for (const e of res?.data ?? []) {
      const k = e.year_label || "Khác";
      m.set(k, [...(m.get(k) ?? []), e]);
    }
    return [...m.entries()];
  }, [res]);

  return (
    <>
      <PageTitle title="Luyện theo Năm / Kỳ thi" subtitle="Chọn một đề để bắt đầu" />
      {!res ? (
        <Spinner />
      ) : (
        <>
          {res.demo && <DemoBanner error={res.error} />}
          <div className="flex flex-col gap-5 px-4 pt-2 pb-8">
            {groups.map(([year, exams]) => (
              <section key={year}>
                <h2 className="mb-2 flex items-center gap-2 text-sm font-bold text-muted">
                  <span className="h-4 w-1.5 rounded bg-safety" /> {year}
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
                        <span className="block font-semibold">{e.title}</span>
                        {e.total_questions ? (
                          <span className="block text-sm text-muted">{e.total_questions} câu</span>
                        ) : null}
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
        title={picked?.title ?? ""}
        subtitle={examSubtitle(picked)}
        baseQuery={`source=exam&id=${encodeURIComponent(String(picked?.id ?? ""))}`}
        minutes={picked?.time_limit_minutes || examMinutes(picked?.total_questions)}
        onClose={() => setPicked(null)}
      />
    </>
  );
}
