import { createClient, type SupabaseClient } from "@supabase/supabase-js";
import { tr } from "./i18n";

/*
 * Biến NEXT_PUBLIC_* được Next.js "nhúng cứng" vào bundle lúc BUILD.
 * Trên Vercel: khai báo ở Project → Settings → Environment Variables (cả Production lẫn Preview)
 * rồi Redeploy — thêm biến sau khi build thì bản đang chạy vẫn không có.
 * Phải viết process.env.NEXT_PUBLIC_… nguyên văn (không destructure) để Next thay được giá trị.
 */
const RAW_URL = process.env.NEXT_PUBLIC_SUPABASE_URL;
const RAW_KEY = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;

/** Bỏ khoảng trắng, dấu nháy, dấu / cuối — lỗi hay gặp khi dán giá trị vào Vercel. */
function clean(v: string | undefined): string {
  return (v ?? "").trim().replace(/^["']|["']$/g, "").trim();
}

interface ConfigError {
  vi: string;
  en: string;
}

function validate(): { url: string; key: string; error: ConfigError | null } {
  const url = clean(RAW_URL).replace(/\/+$/, "");
  const key = clean(RAW_KEY);
  if (!url || !key) {
    return {
      url,
      key,
      error: {
        vi: "Thiếu biến môi trường NEXT_PUBLIC_SUPABASE_URL / NEXT_PUBLIC_SUPABASE_ANON_KEY.",
        en: "Missing environment variables NEXT_PUBLIC_SUPABASE_URL / NEXT_PUBLIC_SUPABASE_ANON_KEY.",
      },
    };
  }
  try {
    const u = new URL(url);
    if (u.protocol !== "https:" && u.protocol !== "http:") throw new Error();
  } catch {
    return {
      url,
      key,
      error: {
        vi: `NEXT_PUBLIC_SUPABASE_URL không hợp lệ: "${url}" (cần dạng https://xxxx.supabase.co).`,
        en: `Invalid NEXT_PUBLIC_SUPABASE_URL: "${url}" (expected https://xxxx.supabase.co).`,
      },
    };
  }
  return { url, key, error: null };
}

const config = validate();

/** null nếu cấu hình đúng; ngược lại là thông báo lỗi {vi, en} (để hiện banner / log). */
export const supabaseConfigError: ConfigError | null = config.error;
export const isSupabaseConfigured = config.error === null;

let client: SupabaseClient | null = null;
let warned = false;

/**
 * Client Supabase dùng chung toàn app (chỉ gọi phía trình duyệt).
 * Ném lỗi khi thiếu cấu hình — mọi chỗ gọi phải nằm trong try/catch hoặc kiểm tra `isSupabaseConfigured` trước,
 * để app vẫn chạy bằng dữ liệu mẫu thay vì sập toàn trang.
 */
export function getSupabase(): SupabaseClient {
  if (config.error) {
    if (!warned && typeof window !== "undefined") {
      warned = true;
      console.error(`[Dekiru] ${config.error.vi} Đang dùng dữ liệu mẫu. Khai báo biến trên Vercel rồi Redeploy.`);
    }
    throw new Error(tr(config.error.vi, config.error.en));
  }
  if (!client) {
    client = createClient(config.url, config.key, {
      auth: { persistSession: true, autoRefreshToken: true, detectSessionInUrl: true, flowType: "pkce" },
    });
  }
  return client;
}
