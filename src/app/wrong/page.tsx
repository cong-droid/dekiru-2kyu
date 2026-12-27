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
import { plural, useLang } from "@/lib/i18n";
import { toPlainText } from "@/lib/richText";

type Item = WrongItem & { q?: Question; daysLeft: number };

export default function WrongPage() {
  const { user, ready } = useAuth();
  const { t } = useLang();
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
      <PageTitle title={t("Kho câu hay sai", "Mistake bank")} subtitle={user ? t("Đồng bộ theo tài khoản", "Synced to your account") : t("Cần đăng nhập", "Sign-in required")} />
      {demo && <DemoBanner />}
      {ready && !user ? (
        <div className="px-4 pt-2">
          <LoginNudge
            title={t("Đăng nhập để dùng Kho câu hay sai", "Sign in to use the Mistake bank")}
            text={t(
              "Câu làm sai chỉ được lưu và nhắc ôn lại khi bạn đăng nhập Google.",
              "Your mistakes are only saved and scheduled for review when you sign in with Google.",
            )}
          />
        </div>
      ) : !items ? (
        <Spinner />
      ) : items.length === 0 ? (
        <div className="flex flex-1 flex-col items-center justify-center gap-3 px-8 py-16 text-center">
          <PartyPopper className="size-12 text-safety" />
          <p className="text-lg font-bold">{t("Kho đang trống!", "Nothing here yet!")}</p>
          <p className="text-sm text-muted">
            {t(
              "Câu nào làm sai sẽ tự vào đây. Ôn đúng 2 lần liên tiếp thì câu đó rời khỏi kho.",
              "Questions you miss are added here. Get one right twice in a row and it leaves the bank.",
            )}
          </p>
          <Link href="/quiz?source=random&style=practice" className="mt-2 rounded-xl bg-safety px-5 py-3 font-bold text-charcoal">
            {t("Luyện nhanh 10 câu", "Quick 10 questions")}
          </Link>
        </div>
      ) : (
        <>
          <div className="flex flex-col gap-4 px-4 pt-2 pb-32">
            <p className="text-xs leading-relaxed text-muted">
              {t(
                `Câu sai sẽ quay lại sau 1 ngày, làm đúng thì sau 3 ngày. Đúng ${CLEAR_STREAK} lần liên tiếp (khi đến hạn) thì câu rời kho.`,
                `A missed question comes back after 1 day, then 3 days once you get it right. Answer it correctly ${CLEAR_STREAK} times in a row (when due) and it leaves the bank.`,
              )}
            </p>
            <WrongSection title={t("Đến hạn ôn", "Due for review")} items={due} />
            <WrongSection title={t("Chưa đến hạn", "Not due yet")} items={later} />
          </div>
          <div className="fixed inset-x-0 bottom-0 z-20 border-t border-line bg-bg/95 px-4 pt-3 pb-[calc(0.75rem+env(safe-area-inset-bottom))] backdrop-blur">
            <Link
              href="/quiz?source=wrong&style=practice"
              className="mx-auto flex h-14 max-w-xl items-center justify-center gap-2 rounded-2xl bg-warning text-lg font-bold text-white active:scale-[0.98]"
            >
              <Play className="size-5" />{" "}
              {due.length
                ? t(`Ôn ${due.length} câu đến hạn`, `Review ${plural(due.length, "due question")}`)
                : t(`Làm lại ${items.length} câu`, `Redo ${plural(items.length, "question")}`)}
            </Link>
          </div>
        </>
      )}
    </>
  );
}

function WrongSection({ title, items }: { title: string; items: Item[] }) {
  const { t } = useLang();
  if (!items.length) return null;
  return (
    <section className="flex flex-col gap-2">
      <h2 className="text-sm font-bold tracking-wider text-muted uppercase">
        {title} <span className="font-normal">({items.length})</span>
      </h2>
      <ul className="grid grid-cols-1 gap-2 pc:grid-cols-2">
        {items.map((it) => (
          <li key={it.questionId} className={`rounded-2xl border border-line bg-card p-3 ${it.due ? "" : "opacity-75"}`}>
            <div className="mb-1 flex flex-wrap items-center gap-2 text-xs">
              <span className="rounded-md bg-ng/15 px-2 py-0.5 font-bold text-ng">{t(`Sai ${it.wrongCount} lần`, `Missed ${plural(it.wrongCount, "time")}`)}</span>
              {it.due ? (
                <span className="rounded-md bg-warning/15 px-2 py-0.5 font-bold text-warning">{t("Đến hạn", "Due")}</span>
              ) : (
                <span className="rounded-md bg-surface px-2 py-0.5 font-semibold text-muted">
                  {t(`Ôn lại sau ${it.daysLeft} ngày`, `Review in ${plural(it.daysLeft, "day")}`)}
                </span>
              )}
              {it.streakCorrect > 0 && (
                <span className="font-semibold text-muted">
                  {t("Đúng", "Correct")} {it.streakCorrect}/{CLEAR_STREAK}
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
