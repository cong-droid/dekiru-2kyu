"use client";

import { useSyncExternalStore } from "react";
import { CloudUpload, X } from "lucide-react";
import { useAuth } from "./AuthProvider";
import { isSupabaseConfigured } from "@/lib/supabase";
import { progressSnapshot, statsFromSnapshot, subscribeProgress } from "@/lib/progress";

/** Nhắc khách đăng nhập khi đã làm từ ngần này câu (tiến độ trên máy sẽ được gộp lên tài khoản). */
const FIRST_AT = 20;
/** Bấm "Để sau" → nhắc lại khi làm thêm ngần này câu. */
const AGAIN_AFTER = 50;
const KEY = "dekiru.loginNudge";
const EVT = "dekiru-login-nudge";

function subscribeDismiss(cb: () => void) {
  window.addEventListener(EVT, cb);
  window.addEventListener("storage", cb);
  return () => {
    window.removeEventListener(EVT, cb);
    window.removeEventListener("storage", cb);
  };
}

/** Thẻ nhắc đăng nhập Google để không mất tiến độ (chỉ hiện cho khách đã làm ≥ 20 câu trên máy này). */
export function LoginNudge({ className = "" }: { className?: string }) {
  const { user, ready, signInWithGoogle } = useAuth();
  const snapshot = useSyncExternalStore(subscribeProgress, progressSnapshot, () => null);
  const dismissedRaw = useSyncExternalStore(subscribeDismiss, () => localStorage.getItem(KEY), () => null);

  if (!isSupabaseConfigured || !ready || user || snapshot === null) return null;
  const answered = statsFromSnapshot(snapshot).answered;
  const dismissedAt = Number(dismissedRaw) || 0;
  const showAt = dismissedAt ? dismissedAt + AGAIN_AFTER : FIRST_AT;
  if (answered < showAt) return null;

  const later = () => {
    try {
      localStorage.setItem(KEY, String(answered));
    } catch {}
    window.dispatchEvent(new Event(EVT));
  };

  return (
    <div
      role="status"
      className={`flex items-start gap-3 rounded-2xl border border-safety/60 bg-safety/10 p-3 text-sm ${className}`}
    >
      <CloudUpload className="mt-0.5 size-5 shrink-0 text-safety-deep dark:text-safety" />
      <div className="min-w-0 flex-1">
        <p className="font-bold">Bạn đã làm {answered} câu 👏</p>
        <p className="text-muted">
          Tiến độ đang lưu trên máy này. Đăng nhập Google để giữ tiến độ khi đổi máy hoặc xoá dữ liệu trình duyệt.
        </p>
        <div className="mt-2 flex gap-2">
          <button
            type="button"
            onClick={signInWithGoogle}
            className="flex h-12 flex-1 items-center justify-center rounded-xl bg-safety px-3 font-bold text-charcoal active:scale-[0.98]"
          >
            Đăng nhập Google
          </button>
          <button
            type="button"
            onClick={later}
            className="flex h-12 items-center justify-center rounded-xl border border-line bg-card px-4 font-semibold active:scale-[0.98]"
          >
            Để sau
          </button>
        </div>
      </div>
      <button type="button" onClick={later} aria-label="Đóng lời nhắc" className="-m-1 grid size-8 place-items-center text-muted">
        <X className="size-4" />
      </button>
    </div>
  );
}
