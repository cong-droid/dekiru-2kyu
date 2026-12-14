"use client";

import { createContext, useContext, useEffect, useState, type ReactNode } from "react";
import type { Session, User } from "@supabase/supabase-js";
import { getSupabase, isSupabaseConfigured } from "@/lib/supabase";

interface AuthState {
  user: User | null;
  ready: boolean;
  signInWithGoogle: () => Promise<void>;
  signOut: () => Promise<void>;
}

const AuthContext = createContext<AuthState>({
  user: null,
  ready: false,
  signInWithGoogle: async () => {},
  signOut: async () => {},
});

async function upsertProfile(user: User) {
  try {
    const meta = user.user_metadata ?? {};
    await getSupabase()
      .from("profiles")
      .upsert({ id: user.id, email: user.email, full_name: meta.full_name ?? meta.name ?? null }, { onConflict: "id" });
  } catch (e) {
    console.warn("Không lưu được profile:", e);
  }
}

export function AuthProvider({ children }: { children: ReactNode }) {
  const [session, setSession] = useState<Session | null>(null);
  // Không có Supabase thì coi như đã sẵn sàng (khách) ngay từ đầu
  const [ready, setReady] = useState(!isSupabaseConfigured);

  useEffect(() => {
    // Thiếu cấu hình Supabase (vd. chưa khai báo biến trên Vercel) → vẫn cho làm bài bằng dữ liệu mẫu, không sập trang
    if (!isSupabaseConfigured) return;
    let unsubscribe = () => {};
    try {
      const sb = getSupabase();
      sb.auth
        .getSession()
        .then(({ data }) => setSession(data.session))
        .catch((e) => console.warn("Không lấy được phiên đăng nhập:", e))
        .finally(() => setReady(true));
      const { data: sub } = sb.auth.onAuthStateChange((event, s) => {
        setSession(s);
        if (event === "SIGNED_IN" && s?.user) void upsertProfile(s.user);
      });
      unsubscribe = () => sub.subscription.unsubscribe();
    } catch (e) {
      console.error("Không khởi tạo được Supabase Auth:", e);
      void Promise.resolve().then(() => setReady(true)); // vẫn cho dùng như khách
    }
    return () => unsubscribe();
  }, []);

  const value: AuthState = {
    user: session?.user ?? null,
    ready,
    signInWithGoogle: async () => {
      try {
        const { error } = await getSupabase().auth.signInWithOAuth({
          provider: "google",
          options: { redirectTo: window.location.href },
        });
        if (error) throw error;
      } catch (e) {
        alert("Không đăng nhập được: " + (e instanceof Error ? e.message : String(e)));
      }
    },
    signOut: async () => {
      try {
        await getSupabase().auth.signOut();
      } catch (e) {
        console.warn("Đăng xuất lỗi:", e);
      }
    },
  };

  return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>;
}

export const useAuth = () => useContext(AuthContext);
