"use client";

import Link from "next/link";
import { useEffect, useState } from "react";
import { PartyPopper, Play } from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { DemoBanner, PageTitle, Spinner } from "@/components/ui";
import { fetchQuestionsByIds } from "@/lib/data";
import { getWrongBank, type WrongItem } from "@/lib/progress";
import type { Question } from "@/lib/types";

import { toPlainText } from "@/lib/richText";

export default function WrongPage() {
  const { user, ready } = useAuth();
  const [items, setItems] = useState<(WrongItem & { q?: Question })[] | null>(null);
  const [demo, setDemo] = useState(false);

  useEffect(() => {
    if (!ready) return;
    let alive = true;
    (async () => {
      const bank = await getWrongBank(user?.id);
      const res = bank.length ? await fetchQuestionsByIds(bank.map((b) => b.questionId)) : { data: [], demo: false };
      if (!alive) return;
      const byId = new Map(res.data.map((q) => [String(q.id), q]));
      setDemo(res.demo);
      setItems(bank.map((b) => ({ ...b, q: byId.get(b.questionId) })).filter((b) => b.q));
    })();
    return () => {
      alive = false;
    };
  }, [ready, user?.id]);

  return (
    <>
      <PageTitle title="Kho câu hay sai" subtitle={user ? "Đồng bộ theo tài khoản" : "Lưu trên máy này"} />
      {demo && <DemoBanner />}
      {!items ? (
        <Spinner />
      ) : items.length === 0 ? (
        <div className="flex flex-1 flex-col items-center justify-center gap-3 px-8 py-16 text-center">
          <PartyPopper className="size-12 text-safety" />
          <p className="text-lg font-bold">Kho đang trống!</p>
          <p className="text-sm text-muted">Câu nào làm sai sẽ tự vào đây. Làm lại đúng thì câu đó sẽ rời khỏi kho.</p>
          <Link href="/quiz?source=random&style=practice" className="mt-2 rounded-xl bg-safety px-5 py-3 font-bold text-charcoal">
            Luyện nhanh 10 câu
          </Link>
        </div>
      ) : (
        <>
          <ul className="grid grid-cols-1 gap-2 px-4 pt-2 pb-32">
            {items.map((it) => (
              <li key={it.questionId} className="rounded-2xl border border-line bg-card p-3">
                <div className="mb-1 flex items-center gap-2 text-xs">
                  <span className="rounded-md bg-ng/15 px-2 py-0.5 font-bold text-ng">Sai {it.wrongCount} lần</span>
                  {it.q?.category && <span className="text-muted">{it.q.category}</span>}
                </div>
                <p className="line-clamp-2 text-sm">{toPlainText(it.q?.question_ja)}</p>
              </li>
            ))}
          </ul>
          <div className="fixed inset-x-0 bottom-0 z-20 border-t border-line bg-bg/95 px-4 pt-3 pb-[calc(0.75rem+env(safe-area-inset-bottom))] backdrop-blur">
            <Link
              href="/quiz?source=wrong&style=practice"
              className="mx-auto flex h-14 max-w-xl items-center justify-center gap-2 rounded-2xl bg-warning text-lg font-bold text-white active:scale-[0.98]"
            >
              <Play className="size-5" /> Làm lại {items.length} câu
            </Link>
          </div>
        </>
      )}
    </>
  );
}
