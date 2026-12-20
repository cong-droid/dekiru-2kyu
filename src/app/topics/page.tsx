"use client";

import { useEffect, useState } from "react";
import { BookOpen, ChevronRight, ClipboardCheck, Construction, Scale } from "lucide-react";
import { fetchCategoryCounts, type Loaded } from "@/lib/data";
import { CATEGORIES, type Category } from "@/lib/categories";
import { examMinutes } from "@/lib/timing";
import { DemoBanner, ModePicker, PageTitle } from "@/components/ui";
import { CategoryStats } from "@/components/CategoryStats";

const ICONS = [BookOpen, Construction, Scale, ClipboardCheck];

/** Số câu cho thi thử theo chuyên đề (cả nhóm 88–160 câu thì quá dài). */
const TIMED_COUNTS = [10, 20, 30];

function timedCounts(total: number): number[] {
  const opts = TIMED_COUNTS.filter((n) => n < total);
  return opts.length ? opts : total > 0 ? [total] : [];
}

export default function TopicsPage() {
  const [res, setRes] = useState<Loaded<Record<string, number>> | null>(null);
  const [picked, setPicked] = useState<Category | null>(null);

  useEffect(() => {
    fetchCategoryCounts(CATEGORIES.map((c) => c.key)).then(setRes);
  }, []);

  const count = (k: string) => res?.data[k];

  return (
    <>
      <PageTitle title="Luyện theo Chuyên đề" subtitle="4 nhóm kiến thức của đề thi" />
      {res?.demo && <DemoBanner error={res.error} />}
      <CategoryStats />
      <div className="grid grid-cols-2 gap-3 px-4 pt-2 pb-8">
        {CATEGORIES.map((c, i) => {
          const Icon = ICONS[i];
          const n = count(c.key);
          return (
            <button
              key={c.key}
              type="button"
              disabled={n === 0}
              onClick={() => setPicked(c)}
              className="flex min-h-40 flex-col rounded-2xl border border-line bg-card p-4 text-left shadow-sm active:scale-[0.98] disabled:opacity-50"
            >
              <span
                className={`mb-3 grid size-12 place-items-center rounded-xl ${
                  i % 2 ? "bg-warning text-white" : "bg-safety text-charcoal"
                }`}
              >
                <Icon className="size-6" />
              </span>
              <span className="text-lg leading-tight font-extrabold">{c.key}</span>
              <span className="text-sm font-semibold">{c.vi}</span>
              <span className="mt-1 line-clamp-2 text-xs text-muted">{c.desc}</span>
              <span className="mt-auto flex items-center justify-between pt-2 text-sm text-muted">
                {n === undefined ? "…" : `${n} câu`}
                <ChevronRight className="size-4" />
              </span>
            </button>
          );
        })}
      </div>
      <ModePicker
        open={!!picked}
        title={picked ? `${picked.key} — ${picked.vi}` : ""}
        subtitle={picked ? `${count(picked.key) ?? 0} câu` : undefined}
        baseQuery={`source=topic&cat=${encodeURIComponent(picked?.key ?? "")}`}
        minutes={examMinutes(picked ? count(picked.key) : 0)}
        timedCounts={timedCounts(picked ? (count(picked.key) ?? 0) : 0)}
        onClose={() => setPicked(null)}
      />
    </>
  );
}
