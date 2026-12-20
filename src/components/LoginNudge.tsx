"use client";

import { CloudUpload } from "lucide-react";
import { useAuth } from "./AuthProvider";
import { isSupabaseConfigured } from "@/lib/supabase";

/**
 * Báo cho khách: chưa đăng nhập thì kết quả không được lưu (lịch sử chỉ lưu theo tài khoản).
 * `compact` = một dòng trên màn hình làm bài; mặc định = thẻ đầy đủ (màn kết quả, trang chủ…).
 */
export function LoginNudge({
  compact,
  title = "Kết quả chưa được lưu",
  text = "Bạn chưa đăng nhập nên lịch sử làm bài, kho câu sai và mục tiêu mỗi ngày sẽ không được lưu. Đăng nhập Google để lưu tiến độ vào tài khoản.",
  className = "",
}: {
  compact?: boolean;
  title?: string;
  text?: string;
  className?: string;
}) {
  const { user, ready, signInWithGoogle } = useAuth();
  if (!isSupabaseConfigured || !ready || user) return null;

  if (compact) {
    return (
      <div
        role="status"
        className={`mx-4 mt-3 flex items-center gap-2 rounded-xl border border-safety/50 bg-safety/10 py-1.5 pr-1.5 pl-3 text-xs ${className}`}
      >
        <CloudUpload className="size-4 shrink-0 text-safety-deep dark:text-safety" />
        <span className="min-w-0 flex-1 leading-snug">Chưa đăng nhập: kết quả bài này sẽ không được lưu.</span>
        <button
          type="button"
          onClick={signInWithGoogle}
          className="flex h-9 shrink-0 items-center rounded-lg bg-safety px-3 font-bold text-charcoal active:scale-[0.98]"
        >
          Đăng nhập
        </button>
      </div>
    );
  }

  return (
    <div role="status" className={`flex items-start gap-3 rounded-2xl border border-safety/60 bg-safety/10 p-4 text-sm ${className}`}>
      <CloudUpload className="mt-0.5 size-5 shrink-0 text-safety-deep dark:text-safety" />
      <div className="min-w-0 flex-1">
        <p className="font-bold">{title}</p>
        <p className="text-muted">{text}</p>
        <button
          type="button"
          onClick={signInWithGoogle}
          className="mt-3 flex h-12 w-full items-center justify-center rounded-xl bg-safety px-3 font-bold text-charcoal active:scale-[0.98]"
        >
          Đăng nhập bằng Google
        </button>
      </div>
    </div>
  );
}
