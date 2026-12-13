"use client";

import { useCallback, useSyncExternalStore } from "react";

const EVT = "dekiru-pref";

function subscribe(cb: () => void) {
  window.addEventListener(EVT, cb);
  window.addEventListener("storage", cb);
  return () => {
    window.removeEventListener(EVT, cb);
    window.removeEventListener("storage", cb);
  };
}

/** Tuỳ chọn bật/tắt lưu trong localStorage (Furigana, bản dịch…). */
export function usePref(key: string, initial: boolean): [boolean, (v: boolean) => void] {
  const k = `dekiru.pref.${key}`;
  const raw = useSyncExternalStore(
    subscribe,
    () => localStorage.getItem(k),
    () => null,
  );
  const value = raw === null ? initial : raw === "1";
  const set = useCallback(
    (v: boolean) => {
      try {
        localStorage.setItem(k, v ? "1" : "0");
      } catch {}
      window.dispatchEvent(new Event(EVT));
    },
    [k],
  );
  return [value, set];
}
