import Link from "next/link";
import { HardHat } from "lucide-react";
import { AuthButton } from "./AuthButton";
import { ThemeToggle } from "./ThemeToggle";

export function Header() {
  return (
    <header className="sticky top-0 z-30 border-b border-line bg-bg/90 pt-[env(safe-area-inset-top)] backdrop-blur">
      <div className="mx-auto flex h-14 max-w-xl items-center gap-2 px-4">
        <Link href="/" className="mr-auto flex min-w-0 items-center gap-2" aria-label="Trang chủ Dekiru 2kyu">
          <span className="grid size-9 shrink-0 place-items-center rounded-lg bg-safety text-charcoal shadow-sm">
            <HardHat className="size-5" strokeWidth={2.4} />
          </span>
          <span className="truncate text-lg font-extrabold tracking-tight">
            Dekiru <span className="text-safety">2kyu</span>
          </span>
        </Link>
        <AuthButton />
        <ThemeToggle />
      </div>
      <div className="hazard-stripe h-1 opacity-90" />
    </header>
  );
}
