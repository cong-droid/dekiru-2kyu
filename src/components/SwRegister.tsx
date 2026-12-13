"use client";

import { useEffect } from "react";

/** Đăng ký service worker (chỉ ở bản production) để app cài được lên màn hình chính & chạy offline cơ bản. */
export function SwRegister() {
  useEffect(() => {
    if (process.env.NODE_ENV !== "production" || !("serviceWorker" in navigator)) return;
    navigator.serviceWorker.register("/sw.js").catch((e) => console.warn("SW register failed", e));
  }, []);
  return null;
}
