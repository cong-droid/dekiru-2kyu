"use client";

import { useState } from "react";
import { LogOut, UserRound } from "lucide-react";
import { useLang } from "@/lib/i18n";
import { useAuth } from "./AuthProvider";

function GoogleIcon() {
  return (
    <svg viewBox="0 0 48 48" className="hidden size-4 shrink-0 min-[400px]:block" aria-hidden>
      <path fill="#FFC107" d="M43.6 20.5H42V20H24v8h11.3C33.7 32.7 29.2 36 24 36c-6.6 0-12-5.4-12-12s5.4-12 12-12c3.1 0 5.9 1.2 8 3.1l5.7-5.7C34 6.1 29.3 4 24 4 12.9 4 4 12.9 4 24s8.9 20 20 20 20-8.9 20-20c0-1.2-.1-2.3-.4-3.5z" />
      <path fill="#FF3D00" d="M6.3 14.7l6.6 4.8C14.7 15.1 19 12 24 12c3.1 0 5.9 1.2 8 3.1l5.7-5.7C34 6.1 29.3 4 24 4 16.3 4 9.7 8.3 6.3 14.7z" />
      <path fill="#4CAF50" d="M24 44c5.2 0 9.9-2 13.4-5.2l-6.2-5.2C29.2 35.1 26.7 36 24 36c-5.2 0-9.6-3.3-11.3-8l-6.5 5C9.5 39.6 16.2 44 24 44z" />
      <path fill="#1976D2" d="M43.6 20.5H42V20H24v8h11.3c-.8 2.2-2.2 4.2-4.1 5.6l6.2 5.2C37 39.2 44 34 44 24c0-1.2-.1-2.3-.4-3.5z" />
    </svg>
  );
}

export function AuthButton() {
  const { user, ready, signInWithGoogle, signOut } = useAuth();
  const { t } = useLang();
  const [open, setOpen] = useState(false);

  if (!ready) return <div className="h-10 w-10 animate-pulse rounded-xl bg-surface" />;

  if (!user) {
    return (
      <button
        type="button"
        onClick={signInWithGoogle}
        aria-label={t("Đăng nhập bằng Google", "Sign in with Google")}
        className="flex h-10 shrink-0 items-center gap-1.5 rounded-xl border border-line bg-card px-2 text-sm font-semibold whitespace-nowrap min-[400px]:gap-2 min-[400px]:px-3 text-fg transition active:scale-95"
      >
        <GoogleIcon />
        <span className="hidden min-[560px]:inline">{t("Đăng nhập bằng Google", "Sign in with Google")}</span>
        <span className="min-[560px]:hidden">{t("Đăng nhập", "Sign in")}</span>
      </button>
    );
  }

  const name = (user.user_metadata?.full_name as string) || user.email || t("Bạn", "You");
  const avatar = user.user_metadata?.avatar_url as string | undefined;

  return (
    <div className="relative">
      <button
        type="button"
        onClick={() => setOpen((o) => !o)}
        aria-label={t("Tài khoản", "Account")}
        className="grid size-10 place-items-center overflow-hidden rounded-xl border-2 border-safety bg-card"
      >
        {avatar ? (
          // eslint-disable-next-line @next/next/no-img-element
          <img src={avatar} alt="" referrerPolicy="no-referrer" className="size-full object-cover" />
        ) : (
          <UserRound className="size-5" />
        )}
      </button>
      {open && (
        <>
          <button className="fixed inset-0 z-40 cursor-default" aria-hidden tabIndex={-1} onClick={() => setOpen(false)} />
          <div className="absolute right-0 z-50 mt-2 w-60 rounded-2xl border border-line bg-card p-3 shadow-xl">
            <p className="truncate text-sm font-semibold">{name}</p>
            <p className="mb-3 text-xs text-muted">{t("Tiến độ đang được lưu vào tài khoản", "Your progress is saved to your account")}</p>
            <button
              type="button"
              onClick={() => {
                setOpen(false);
                void signOut();
              }}
              className="flex h-11 w-full items-center justify-center gap-2 rounded-xl bg-surface text-sm font-semibold"
            >
              <LogOut className="size-4" /> {t("Đăng xuất", "Sign out")}
            </button>
          </div>
        </>
      )}
    </div>
  );
}
