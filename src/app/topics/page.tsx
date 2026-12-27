"use client";

import { useEffect, useState } from "react";
import Link from "next/link";
import { BookOpen, ChevronRight, ClipboardCheck, Construction, Scale } from "lucide-react";
import { fetchCategoryCounts, fetchSubcategoryCounts, type Loaded } from "@/lib/data";
import { CATEGORIES, SUBCATEGORIES, type Category } from "@/lib/categories";
import { examMinutes } from "@/lib/timing";
import { plural, useLang } from "@/lib/i18n";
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
  const { lang, t } = useLang();
  const [res, setRes] = useState<Loaded<Record<string, number>> | null>(null);
  const [picked, setPicked] = useState<Category | null>(null);

  useEffect(() => {
    fetchCategoryCounts(CATEGORIES.map((c) => c.key)).then(setRes);
  }, []);

  const count = (k: string) => res?.data[k];

  /** Số câu theo tiểu mục của chuyên đề đang chọn; null = chưa có dữ liệu tiểu mục → ẩn. */
  const [subs, setSubs] = useState<{ cat: string; counts: Record<string, number> | null } | null>(null);
  useEffect(() => {
    if (!picked) return;
    let alive = true;
    void fetchSubcategoryCounts(picked.key).then((counts) => {
      if (alive) setSubs({ cat: picked.key, counts });
    });
    return () => {
      alive = false;
    };
  }, [picked]);
  const subCounts = picked && subs?.cat === picked.key ? subs.counts : null;

  return (
    <>
      <PageTitle title={t("Luyện theo Chuyên đề", "By topic")} subtitle={t("4 nhóm kiến thức của đề thi", "The exam's 4 subject areas")} />
      {res?.demo && <DemoBanner error={res.error} />}
      <CategoryStats />
      <div className="grid grid-cols-2 gap-3 px-4 pt-2 pb-8 pc:grid-cols-[repeat(auto-fit,minmax(13rem,1fr))]">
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
              <span className="text-sm font-semibold">{c[lang]}</span>
              <span className="mt-1 line-clamp-2 text-xs text-muted">{c.desc[lang]}</span>
              <span className="mt-auto flex items-center justify-between pt-2 text-sm text-muted">
                {n === undefined ? "…" : t(`${n} câu`, plural(n, "question"))}
                <ChevronRight className="size-4" />
              </span>
            </button>
          );
        })}
      </div>
      <ModePicker
        open={!!picked}
        title={picked ? `${picked.key} — ${picked[lang]}` : ""}
        subtitle={picked ? t(`${count(picked.key) ?? 0} câu`, plural(count(picked.key) ?? 0, "question")) : undefined}
        baseQuery={`source=topic&cat=${encodeURIComponent(picked?.key ?? "")}`}
        minutes={examMinutes(picked ? count(picked.key) : 0)}
        timedCounts={timedCounts(picked ? (count(picked.key) ?? 0) : 0)}
        extra={picked && subCounts ? <SubcategoryList cat={picked.key} counts={subCounts} /> : null}
        onClose={() => setPicked(null)}
      />
    </>
  );
}

/** Luyện riêng từng tiểu mục của chuyên đề (chỉ hiện khi đã chạy supabase/subcategory.sql). */
function SubcategoryList({ cat, counts }: { cat: string; counts: Record<string, number> }) {
  const { lang, t } = useLang();
  const known = SUBCATEGORIES[cat] ?? [];
  const list = [
    ...known.filter((s) => counts[s.key]),
    ...Object.keys(counts)
      .filter((k) => !known.some((s) => s.key === k))
      .map((k) => ({ key: k, vi: "", en: "" })),
  ];
  if (!list.length) return null;
  return (
    <div className="mt-5">
      <p className="mb-2 text-xs font-semibold tracking-wider text-safety uppercase">{t("Luyện theo tiểu mục", "Practice by subtopic")}</p>
      <div className="grid grid-cols-2 gap-2">
        {list.map((s) => (
          <Link
            key={s.key}
            href={`/quiz?source=topic&cat=${encodeURIComponent(cat)}&sub=${encodeURIComponent(s.key)}&style=practice`}
            className="flex min-h-14 flex-col justify-center rounded-xl border border-line bg-surface px-3 py-2 active:scale-[0.98]"
          >
            <span className="flex items-baseline justify-between gap-2">
              <span className="text-sm leading-tight font-bold">{s.key}</span>
              <span className="shrink-0 text-xs text-muted tabular-nums">{counts[s.key]}</span>
            </span>
            {s[lang] && <span className="text-xs leading-tight text-muted">{s[lang]}</span>}
          </Link>
        ))}
      </div>
    </div>
  );
}
