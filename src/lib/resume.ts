/**
 * Bài đang làm dở — chỉ giữ 1 bài gần nhất, lưu localStorage trên máy này.
 * Lưu theo id câu (không theo vị trí) để mở lại đúng bộ câu, kể cả bộ ngẫu nhiên / kho câu sai.
 */
import { categoryName, subcategoryName } from "./categories";
import { examTitle, pick, type Lang } from "./i18n";
import type { QuizStyle } from "./types";

const KEY = "dekiru.resume";
const EVT = "dekiru-resume";
/** Bài bỏ dở quá lâu thì thôi không nhắc. */
const MAX_AGE_MS = 14 * 24 * 3600_000;

export interface ResumeState {
  /** Đường dẫn gốc của bài (không có `resume=1`). */
  href: string;
  /** Tên đề (chỉ dùng khi source=exam; bài khác tính lại từ `href`, xem `quizTitle`). */
  title: string;
  style: QuizStyle;
  /** Thứ tự id câu của bài. */
  ids: string[];
  /** Đáp án đã chọn theo id câu (đánh số từ 1). */
  answers: Record<string, number>;
  /** Vị trí câu đang xem (0-based). */
  idx: number;
  /** Thi thử: số giây còn lại lúc lưu (đồng hồ tạm dừng khi thoát). */
  remainingSec?: number;
  /** Thi thử: giới hạn phút của cả bài (để "Làm lại"). */
  limitMin?: number;
  savedAt: number;
}

function read(): ResumeState | null {
  try {
    const s = JSON.parse(localStorage.getItem(KEY) || "null") as ResumeState | null;
    if (!s || !Array.isArray(s.ids) || !s.ids.length || typeof s.href !== "string") return null;
    return s;
  } catch {
    return null;
  }
}

function notify() {
  window.dispatchEvent(new Event(EVT));
}

export function loadResume(href?: string): ResumeState | null {
  const s = read();
  if (!s) return null;
  if (href && s.href !== href) return null;
  return s;
}

export function saveResume(s: Omit<ResumeState, "savedAt">) {
  try {
    localStorage.setItem(KEY, JSON.stringify({ ...s, savedAt: Date.now() }));
    notify();
  } catch {
    /* hết dung lượng / chế độ riêng tư: bỏ qua */
  }
}

export function clearResume(href?: string) {
  try {
    const s = read();
    if (href && s && s.href !== href) return;
    localStorage.removeItem(KEY);
    notify();
  } catch {
    /* bỏ qua */
  }
}

/** Đường dẫn gốc của bài từ query hiện tại (bỏ `resume`, giữ thứ tự tham số cố định). */
export function quizHref(params: {
  source: string;
  id?: string;
  cat?: string;
  sub?: string;
  n?: number;
  style: QuizStyle;
}) {
  const q = new URLSearchParams({ source: params.source });
  if (params.source === "exam" && params.id) q.set("id", params.id);
  if (params.source === "topic" && params.cat) q.set("cat", params.cat);
  if (params.source === "topic" && params.sub) q.set("sub", params.sub);
  if (params.source === "topic" && params.n) q.set("n", String(params.n));
  q.set("style", params.style);
  return `/quiz?${q.toString()}`;
}

/** Tên bài theo ngôn ngữ đang chọn: theo đề → tên đề; các bài khác → suy từ tham số trong `href`. */
export function quizTitle(href: string, exam: string, lang: Lang): string {
  const p = new URLSearchParams(href.split("?")[1] ?? "");
  const cat = p.get("cat") ?? "";
  const sub = p.get("sub");
  const n = p.get("n");
  switch (p.get("source")) {
    case "exam":
      return exam ? examTitle(exam, lang) : pick(lang, "Đề thi", "Exam");
    case "topic":
      if (sub) return `${sub} · ${subcategoryName(sub, lang) || cat}`;
      return `${cat} · ${n ? pick(lang, `${n} câu ngẫu nhiên`, `${n} random questions`) : categoryName(cat, lang)}`;
    case "wrong":
      return pick(lang, "Kho câu hay sai", "Mistake bank");
    case "bookmark":
      return pick(lang, "Câu đã lưu", "Saved questions");
    default:
      return pick(lang, "Luyện nhanh 10 câu", "Quick 10 questions");
  }
}

export function resumeHref(s: ResumeState) {
  return `${s.href}${s.href.includes("?") ? "&" : "?"}resume=1`;
}

/* Cho useSyncExternalStore: snapshot là chuỗi localStorage. */
export function subscribeResume(cb: () => void) {
  window.addEventListener(EVT, cb);
  window.addEventListener("storage", cb);
  return () => {
    window.removeEventListener(EVT, cb);
    window.removeEventListener("storage", cb);
  };
}
export const resumeSnapshot = () => localStorage.getItem(KEY) ?? "";

/** Phân tích snapshot; bỏ bài quá cũ (cần `nowMs` từ ngoài để không gọi Date.now() khi render). */
export function resumeFromSnapshot(snapshot: string | null, nowMs: number | null): ResumeState | null {
  if (!snapshot || nowMs == null) return null;
  try {
    const s = JSON.parse(snapshot) as ResumeState;
    if (!s || !Array.isArray(s.ids) || !s.ids.length) return null;
    if (nowMs - (s.savedAt ?? 0) > MAX_AGE_MS) return null;
    return s;
  } catch {
    return null;
  }
}
