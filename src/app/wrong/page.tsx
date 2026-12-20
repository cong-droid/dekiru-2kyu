"use client";

import Link from "next/link";
import { useEffect, useState } from "react";
import { PartyPopper, Play } from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { DemoBanner, PageTitle, Spinner } from "@/components/ui";
import { LoginNudge } from "@/components/LoginNudge";
import { fetchQuestionsByIds } from "@/lib/data";
import { CLEAR_STREAK, getWrongBank, type WrongItem } from "@/lib/progress";
import type { Question } from "@/lib/types";

import { toPlainText } from "@/lib/richText";

type Item = WrongItem & { q?: Question; daysLeft: number };

export default function WrongPage() {
  const { user, ready } = useAuth();
  const [items, setItems] = useState<Item[] | null>(null);
  const [demo, setDemo] = useState(false);

  useEffect(() => {
    if (!ready || !user?.id) return;
    let alive = true;
    (async () => {
      const bank = await getWrongBank(user?.id);
      const res = bank.length ? await fetchQuestionsByIds(bank.map((b) => b.questionId)) : { data: [], demo: false };
      if (!alive) return;
      const byId = new Map(res.data.map((q) => [String(q.id), q]));
      setDemo(res.demo);
      const nowMs = Date.now();
      setItems(
        bank
          .map((b) => ({
            ...b,
            q: byId.get(b.questionId),
            daysLeft: b.nextReviewAt ? Math.max(1, Math.ceil((Date.parse(b.nextReviewAt) - nowMs) / 86_400_000)) : 0,
          }))
          .filter((b) => b.q),
      );
    })();
    return () => {
      alive = false;
    };
  }, [ready, user?.id]);

  const due = items?.filter((it) => it.due) ?? [];
  const later = items?.filter((it) => !it.due) ?? [];

  return (
    <>
      <PageTitle title="Kho câu hay sai" subtitle={user ? "Đồng bộ theo tài khoản" : "Cần đăng nhập"} />
      {demo && <DemoBanner />}
      {ready && !user ? (
        <div className="px-4 pt-2">
          <LoginNudge
            title="Đăng nhập để dùng Kho câu hay sai"
            text="Câu làm sai chỉ được lưu và nhắc ôn lại khi bạn đăng nhập Google."
          />
        </div>
      ) : !items ? (
        <Spinner />
      ) : items.length === 0 ? (
        <div className="flex flex-1 flex-col items-center justify-center gap-3 px-8 py-16 text-center">
          <PartyPopper className="size-12 text-safety" />
          <p className="text-lg font-bold">Kho đang trống!</p>
          <p className="text-sm text-muted">Câu nào làm sai sẽ tự vào đây. Ôn đúng 2 lần liên tiếp thì câu đó rời khỏi kho.</p>
          <Link href="/quiz?source=random&style=practice" className="mt-2 rounded-xl bg-safety px-5 py-3 font-bold text-charcoal">
            Luyện nhanh 10 câu
          </Link>
        </div>
      ) : (
        <>
          <div className="flex flex-col gap-4 px-4 pt-2 pb-32">
            <p className="text-xs leading-relaxed text-muted">
              Câu sai sẽ quay lại sau 1 ngày, làm đúng thì sau 3 ngày. Đúng {CLEAR_STREAK} lần liên tiếp (khi đến hạn) thì câu
              rời kho.
            </p>
            <WrongSection title="Đến hạn ôn" items={due} />
            <WrongSection title="Chưa đến hạn" items={later} />
          </div>
          <div className="fixed inset-x-0 bottom-0 z-20 border-t border-line bg-bg/95 px-4 pt-3 pb-[calc(0.75rem+env(safe-area-inset-bottom))] backdrop-blur">
            <Link
              href="/quiz?source=wrong&style=practice"
              className="mx-auto flex h-14 max-w-xl items-center justify-center gap-2 rounded-2xl bg-warning text-lg font-bold text-white active:scale-[0.98]"
            >
              <Play className="size-5" /> {due.length ? `Ôn ${due.length} câu đến hạn` : `Làm lại ${items.length} câu`}
            </Link>
          </div>
        </>
      )}
    </>
  );
}

function WrongSection({ title, items }: { title: string; items: Item[] }) {
  if (!items.length) return null;
  return (
    <section className="flex flex-col gap-2">
      <h2 className="text-sm font-bold tracking-wider text-muted uppercase">
        {title} <span className="font-normal">({items.length})</span>
      </h2>
      <ul className="grid grid-cols-1 gap-2">
        {items.map((it) => (
          <li key={it.questionId} className={`rounded-2xl border border-line bg-card p-3 ${it.due ? "" : "opacity-75"}`}>
            <div className="mb-1 flex flex-wrap items-center gap-2 text-xs">
              <span className="rounded-md bg-ng/15 px-2 py-0.5 font-bold text-ng">Sai {it.wrongCount} lần</span>
              {it.due ? (
                <span className="rounded-md bg-warning/15 px-2 py-0.5 font-bold text-warning">Đến hạn</span>
              ) : (
                <span className="rounded-md bg-surface px-2 py-0.5 font-semibold text-muted">Ôn lại sau {it.daysLeft} ngày</span>
              )}
              {it.streakCorrect > 0 && (
                <span className="font-semibold text-muted">
                  Đúng {it.streakCorrect}/{CLEAR_STREAK}
                </span>
              )}
              {it.q?.category && <span className="text-muted">{it.q.category}</span>}
            </div>
            <p className="line-clamp-2 text-sm">{toPlainText(it.q?.question_ja)}</p>
          </li>
        ))}
      </ul>
    </section>
  );
}
