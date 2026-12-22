"use client";

import { useSyncExternalStore } from "react";

/**
 * Ngôn ngữ giao diện: tiếng Việt (mặc định) / tiếng Anh. Nội dung đề luôn giữ tiếng Nhật.
 * Chữ giao diện viết ngay tại chỗ theo cặp: `const { t } = useLang(); t("Trang chủ", "Home")`.
 */
export type Lang = "vi" | "en";

/** Khoá localStorage — script trong layout.tsx cũng đọc khoá này trước khi vẽ trang. */
const KEY = "dekiru.lang";
const EVT = "dekiru-lang";

/** Ngôn ngữ đang chọn. Chỉ gọi trong effect / handler; lúc render dùng `useLang`. */
export function getLang(): Lang {
  try {
    return localStorage.getItem(KEY) === "en" ? "en" : "vi";
  } catch {
    return "vi";
  }
}

export function setLang(lang: Lang) {
  try {
    localStorage.setItem(KEY, lang);
  } catch {}
  window.dispatchEvent(new Event(EVT));
}

function subscribe(cb: () => void) {
  window.addEventListener(EVT, cb);
  window.addEventListener("storage", cb);
  return () => {
    window.removeEventListener(EVT, cb);
    window.removeEventListener("storage", cb);
  };
}

export function pick<T>(lang: Lang, vi: T, en: T): T {
  return lang === "en" ? en : vi;
}

/** Như `t` nhưng dùng ngoài component (handler, thông báo lỗi…). */
export const tr = (vi: string, en: string) => pick(getLang(), vi, en);

export function useLang() {
  const lang = useSyncExternalStore<Lang>(subscribe, getLang, () => "vi");
  return { lang, t: <T,>(vi: T, en: T): T => pick(lang, vi, en) };
}

/** plural(1, "question") → "1 question"; plural(3, "question") → "3 questions". */
export const plural = (n: number, one: string, many = `${one}s`) => `${n} ${n === 1 ? one : many}`;

/** Tên đề trong DB có phần tiếng Việt, vd "令和8年度 前期 (Reiwa 8 - Kỳ trước)". */
export function examTitle(title: string, lang: Lang): string {
  if (lang === "vi") return title;
  return title
    .replace("Kỳ trước", "First term")
    .replace("Kỳ sau", "Second term")
    .replace("Đề mẫu", "Sample exam");
}
