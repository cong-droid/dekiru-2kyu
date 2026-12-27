"use client";

import Link from "next/link";
import { HardHat } from "lucide-react";
import { useLang } from "@/lib/i18n";
import { AuthButton } from "./AuthButton";
import { LangToggle } from "./LangToggle";
import { ShareButton } from "./ShareButton";
import { ThemeToggle } from "./ThemeToggle";
import { ViewToggle } from "./ViewToggle";

export function Header() {
  const { t } = useLang();
  return (
    <header className="sticky top-0 z-30 border-b border-line bg-bg/90 pt-[env(safe-area-inset-top)] backdrop-blur">
      <div className="mx-auto flex h-14 max-w-xl pc:max-w-wide pc:px-8 items-center gap-1 px-4 min-[400px]:gap-2">
        <Link href="/" className="mr-auto flex min-w-0 items-center gap-1.5 min-[400px]:gap-2" aria-label={t("Trang chủ Dekiru 2kyu", "Dekiru 2kyu home")}>
          <span className="grid size-8 shrink-0 place-items-center rounded-lg bg-safety min-[400px]:size-9 text-charcoal shadow-sm">
            <HardHat className="size-5" strokeWidth={2.4} />
          </span>
          <span className="truncate text-sm leading-tight font-extrabold tracking-tight min-[460px]:text-lg">
            Dekiru <br className="min-[460px]:hidden" />
            <span className="text-safety">2kyu</span>
          </span>
        </Link>
        <AuthButton />
        <ViewToggle />
        <ShareButton />
        <LangToggle />
        <ThemeToggle />
      </div>
      <div className="hazard-stripe h-1 opacity-90" />
    </header>
  );
}
