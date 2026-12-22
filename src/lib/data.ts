import { getSupabase } from "./supabase";
import { tr } from "./i18n";
import { SAMPLE_EN, SAMPLE_EXAM, SAMPLE_QUESTIONS } from "./sampleData";
import type { EnglishText, Exam, Id, Question, QuizOption } from "./types";

const EXAM_COLUMNS = "id, title, year_label, total_questions, time_limit_minutes, order_index";
const Q_COLUMNS =
  "id, exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url";

export interface Loaded<T> {
  data: T;
  /** true khi đang dùng dữ liệu mẫu vì không đọc được Supabase. */
  demo: boolean;
  error?: string;
}

/* ---------------- Chuẩn hoá dữ liệu ---------------- */

function str(v: unknown): string | undefined {
  if (v === null || v === undefined) return undefined;
  const s = String(v).trim();
  return s ? s : undefined;
}

function toOption(o: unknown): QuizOption {
  if (o && typeof o === "object") {
    const r = o as Record<string, unknown>;
    return {
      ja: str(r.ja ?? r.text_ja ?? r.jp ?? r.text ?? r.label ?? r.content) ?? "",
      vi: str(r.vi ?? r.text_vi ?? r.translation ?? r.translation_vi),
    };
  }
  return { ja: str(o) ?? "" };
}

export function parseOptions(raw: unknown): QuizOption[] {
  let v: unknown = raw;
  if (typeof raw === "string") {
    try {
      v = JSON.parse(raw);
    } catch {
      return raw.split(/\r?\n/).filter(Boolean).map((s: string) => ({ ja: s.replace(/^\s*[\d１-４①-④]+[.)．、\s]\s*/, "") }));
    }
  }
  if (Array.isArray(v)) return v.map(toOption);
  if (v && typeof v === "object") {
    const r = v as Record<string, unknown>;
    // Dạng { ja: [...], vi: [...] }
    if (Array.isArray(r.ja)) {
      const vi = Array.isArray(r.vi) ? r.vi : [];
      return r.ja.map((ja, i) => ({ ja: str(ja) ?? "", vi: str(vi[i]) }));
    }
    // Dạng { "1": ..., "2": ... }
    return Object.keys(r)
      .sort((a, b) => Number(a) - Number(b))
      .map((k) => toOption(r[k]));
  }
  return [];
}

/**
 * Đáp án đúng trong DB là CHỈ SỐ MẢNG options, đánh số từ 0 (0 = đáp án (1)).
 * Trả về số thứ tự hiển thị, đánh số từ 1. Chữ cái / ký hiệu ①… vẫn hiểu như số thứ tự.
 */
function parseCorrect(raw: unknown): number {
  if (typeof raw === "number") return Number.isInteger(raw) ? raw + 1 : 0;
  const s = str(raw);
  if (!s) return 0;
  if (/^\d+$/.test(s)) return parseInt(s, 10) + 1;
  const map: Record<string, number> = { a: 1, b: 2, c: 3, d: 4, "①": 1, "②": 2, "③": 3, "④": 4, "１": 1, "２": 2, "３": 3, "４": 4 };
  const lower = s.toLowerCase();
  if (map[lower]) return map[lower];
  return 0;
}

export function normalizeQuestion(row: Record<string, unknown>): Question {
  return {
    id: row.id as Id,
    exam_id: (row.exam_id as Id) ?? null,
    question_number: typeof row.question_number === "number" ? row.question_number : Number(row.question_number) || null,
    category: str(row.category) ?? null,
    question_ja: str(row.question_ja) ?? "",
    question_vi: str(row.question_vi) ?? null,
    options: parseOptions(row.options),
    correct_answer: parseCorrect(row.correct_answer),
    explanation_vi: str(row.explanation_vi) ?? null,
    image_url: str(row.image_url) ?? null,
  };
}

/* ---------------- Truy vấn ---------------- */

function errMsg(e: unknown): string {
  if (e && typeof e === "object" && "message" in e) return String((e as { message: unknown }).message);
  return String(e);
}

export async function fetchExams(): Promise<Loaded<Exam[]>> {
  try {
    const { data, error } = await getSupabase()
      .from("exams")
      .select(EXAM_COLUMNS)
      .order("order_index", { ascending: true, nullsFirst: false })
      .order("year_label", { ascending: false });
    if (error) throw error;
    if (!data?.length) return { data: [SAMPLE_EXAM], demo: true, error: tr("Bảng exams đang trống.", "The exams table is empty.") };
    return { data: data as Exam[], demo: false };
  } catch (e) {
    return { data: [SAMPLE_EXAM], demo: true, error: errMsg(e) };
  }
}

export async function fetchExam(id: string): Promise<Exam | null> {
  if (id === SAMPLE_EXAM.id) return SAMPLE_EXAM;
  try {
    const { data, error } = await getSupabase().from("exams").select(EXAM_COLUMNS).eq("id", id).maybeSingle();
    if (error) throw error;
    return (data as Exam) ?? null;
  } catch {
    return null;
  }
}

const baseQuery = () => getSupabase().from("questions").select(Q_COLUMNS);
type QB = ReturnType<typeof baseQuery>;

async function runQuestionQuery(
  build: (q: QB) => PromiseLike<{ data: unknown; error: unknown }>,
  fallback: () => Question[],
): Promise<Loaded<Question[]>> {
  try {
    const base = baseQuery();
    const { data, error } = await build(base);
    if (error) throw error;
    const rows = (data as Record<string, unknown>[]) ?? [];
    if (!rows.length) {
      const fb = fallback();
      return fb.length ? { data: fb, demo: true, error: tr("Chưa có câu hỏi trong Supabase.", "No questions in Supabase yet.") } : { data: [], demo: false };
    }
    return { data: rows.map(normalizeQuestion), demo: false };
  } catch (e) {
    return { data: fallback(), demo: true, error: errMsg(e) };
  }
}

export function fetchQuestionsByExam(examId: string) {
  if (examId === SAMPLE_EXAM.id) return Promise.resolve({ data: SAMPLE_QUESTIONS, demo: true } as Loaded<Question[]>);
  return runQuestionQuery(
    (q) => q.eq("exam_id", examId).order("question_number", { ascending: true }),
    () => [],
  );
}

/** Câu của một chuyên đề; `sub` = chỉ một tiểu mục (cột questions.subcategory, xem supabase/subcategory.sql). */
export function fetchQuestionsByCategory(cat: string, sub?: string) {
  return runQuestionQuery(
    (q) => {
      let b = q.eq("category", cat);
      if (sub) b = b.eq("subcategory", sub);
      return b.order("exam_id", { ascending: true }).order("question_number", { ascending: true });
    },
    () => (sub ? [] : SAMPLE_QUESTIONS.filter((s) => s.category === cat)),
  );
}

/**
 * Số câu theo tiểu mục của một chuyên đề. null = chưa có cột subcategory (chưa chạy SQL) / lỗi / chưa gán
 * → giao diện ẩn phần tiểu mục.
 */
export async function fetchSubcategoryCounts(cat: string): Promise<Record<string, number> | null> {
  try {
    const { data, error } = await getSupabase().from("questions").select("subcategory").eq("category", cat).limit(2000);
    if (error) throw error;
    const out: Record<string, number> = {};
    for (const r of data ?? []) {
      const k = (r as { subcategory: string | null }).subcategory;
      if (k) out[k] = (out[k] ?? 0) + 1;
    }
    return Object.keys(out).length ? out : null;
  } catch {
    return null;
  }
}

/** id câu → tiểu mục (để ghi trên nhãn câu hỏi). Lỗi / chưa có cột → bảng rỗng. */
export async function fetchQuestionSubcategories(ids: Id[]): Promise<Map<string, string>> {
  const out = new Map<string, string>();
  const real = ids.filter((id) => !SAMPLE_QUESTIONS.some((q) => String(q.id) === String(id)));
  if (!real.length) return out;
  const CHUNK = 150;
  try {
    const sb = getSupabase();
    const results = await Promise.all(
      Array.from({ length: Math.ceil(real.length / CHUNK) }, (_, i) =>
        sb.from("questions").select("id, subcategory").in("id", real.slice(i * CHUNK, (i + 1) * CHUNK) as string[]),
      ),
    );
    for (const { data, error } of results) {
      if (error) throw error;
      for (const r of (data ?? []) as { id: Id; subcategory: string | null }[]) {
        if (r.subcategory) out.set(String(r.id), r.subcategory);
      }
    }
  } catch {
    /* chưa chạy supabase/subcategory.sql */
  }
  return out;
}

/** DB chưa có cột tiếng Anh → khỏi hỏi lại trong phiên này. */
let englishMissing = false;

/**
 * id câu → bản tiếng Anh, đọc từ các cột questions.question_en / options_en (mảng chuỗi) / explanation_en.
 * Tách khỏi truy vấn chính để app vẫn chạy khi DB chưa có cột và người dùng tiếng Việt không phải tải thêm.
 * Câu chưa dịch thì không có trong bảng → giao diện hiện bản tiếng Việt kèm ghi chú.
 */
export async function fetchEnglishTexts(ids: Id[]): Promise<Map<string, EnglishText>> {
  const out = new Map<string, EnglishText>();
  const real: Id[] = [];
  for (const id of ids) {
    const s = SAMPLE_EN[String(id)];
    if (s) out.set(String(id), s);
    else real.push(id);
  }
  if (!real.length || englishMissing) return out;
  const CHUNK = 150;
  try {
    const sb = getSupabase();
    const results = await Promise.all(
      Array.from({ length: Math.ceil(real.length / CHUNK) }, (_, i) =>
        sb
          .from("questions")
          .select("id, question_en, options_en, explanation_en")
          .in("id", real.slice(i * CHUNK, (i + 1) * CHUNK) as string[]),
      ),
    );
    for (const { data, error } of results) {
      if (error) {
        if (error.code === "42703") englishMissing = true; // undefined_column
        throw error;
      }
      for (const r of (data ?? []) as Record<string, unknown>[]) {
        const question = str(r.question_en);
        const explanation = str(r.explanation_en);
        if (!question || !explanation || !Array.isArray(r.options_en)) continue;
        out.set(String(r.id), { question, explanation, options: r.options_en.map((o) => str(o) ?? "") });
      }
    }
  } catch {
    /* chưa có cột tiếng Anh / mất mạng → dùng bản tiếng Việt */
  }
  return out;
}

export function fetchQuestionsByIds(ids: Id[]) {
  const sample = SAMPLE_QUESTIONS.filter((s) => ids.some((i) => String(i) === String(s.id)));
  const real = ids.filter((i) => !SAMPLE_QUESTIONS.some((s) => String(s.id) === String(i)));
  if (!real.length) return Promise.resolve({ data: sample, demo: sample.length > 0 } as Loaded<Question[]>);
  return runQuestionQuery((q) => q.in("id", real as string[]), () => sample).then((r) => ({
    ...r,
    data: [...r.data, ...sample.filter((s) => !r.data.some((d) => d.id === s.id))],
  }));
}

export function shuffle<T>(arr: T[]): T[] {
  const a = [...arr];
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [a[i], a[j]] = [a[j], a[i]];
  }
  return a;
}

export async function fetchRandomQuestions(n = 10): Promise<Loaded<Question[]>> {
  try {
    const { data, error } = await getSupabase().from("questions").select("id").limit(5000);
    if (error) throw error;
    const ids = shuffle((data ?? []).map((r) => r.id as Id)).slice(0, n);
    if (!ids.length) return { data: shuffle(SAMPLE_QUESTIONS), demo: true, error: tr("Chưa có câu hỏi trong Supabase.", "No questions in Supabase yet.") };
    const res = await fetchQuestionsByIds(ids);
    return { ...res, data: shuffle(res.data) };
  } catch (e) {
    return { data: shuffle(SAMPLE_QUESTIONS), demo: true, error: errMsg(e) };
  }
}

/** Chuyên đề của các câu (chỉ đọc id, category) — cho thống kê theo chuyên đề. */
export async function fetchQuestionCategories(ids: Id[]): Promise<Map<string, string>> {
  const out = new Map<string, string>();
  const real: Id[] = [];
  for (const id of ids) {
    const s = SAMPLE_QUESTIONS.find((q) => String(q.id) === String(id));
    if (s) {
      if (s.category) out.set(String(id), s.category);
    } else real.push(id);
  }
  if (!real.length) return out;
  const CHUNK = 150; // giữ URL của .in(...) ngắn
  const chunks: Id[][] = [];
  for (let i = 0; i < real.length; i += CHUNK) chunks.push(real.slice(i, i + CHUNK));
  try {
    const sb = getSupabase();
    const results = await Promise.all(
      chunks.map((c) => sb.from("questions").select("id, category").in("id", c as string[])),
    );
    for (const { data, error } of results) {
      if (error) throw error;
      for (const r of data ?? []) if (r.category) out.set(String(r.id), String(r.category));
    }
  } catch {
    /* offline / chưa cấu hình — chỉ thống kê được câu mẫu */
  }
  return out;
}

/** Tổng số câu trong ngân hàng đề (lỗi / trống → số câu mẫu). */
export async function fetchTotalQuestionCount(): Promise<number> {
  try {
    const { count, error } = await getSupabase().from("questions").select("id", { count: "exact", head: true });
    if (error) throw error;
    return count || SAMPLE_QUESTIONS.length;
  } catch {
    return SAMPLE_QUESTIONS.length;
  }
}

/** Đếm số câu theo từng chuyên đề. */
export async function fetchCategoryCounts(keys: string[]): Promise<Loaded<Record<string, number>>> {
  try {
    const sb = getSupabase();
    const results = await Promise.all(
      keys.map((k) => sb.from("questions").select("id", { count: "exact", head: true }).eq("category", k)),
    );
    const err = results.find((r) => r.error)?.error;
    if (err) throw err;
    const counts = Object.fromEntries(keys.map((k, i) => [k, results[i].count ?? 0]));
    if (Object.values(counts).every((c) => c === 0)) throw new Error(tr("Chưa có câu hỏi trong Supabase.", "No questions in Supabase yet."));
    return { data: counts, demo: false };
  } catch (e) {
    const counts = Object.fromEntries(keys.map((k) => [k, SAMPLE_QUESTIONS.filter((s) => s.category === k).length]));
    return { data: counts, demo: true, error: errMsg(e) };
  }
}

/** Tên đề rút gọn để ghi nguồn câu hỏi: year_label "R7-1" → "R7前期", "R7-2" → "R7後期". */
export function examShortLabel(e: Pick<Exam, "year_label" | "title">): string {
  const m = /^R(\d+)-([12])$/.exec((e.year_label ?? "").trim());
  if (m) return `R${m[1]}${m[2] === "1" ? "前期" : "後期"}`;
  return e.year_label || e.title;
}

/** Bảng exam_id → tên đề rút gọn + year_label (ghi nguồn câu hỏi, tra cách chia 必須/選択). */
export interface ExamInfo {
  short: string;
  year: string | null;
}

export async function fetchExamInfo(): Promise<Map<string, ExamInfo>> {
  const { data } = await fetchExams();
  return new Map(data.map((e) => [String(e.id), { short: examShortLabel(e), year: e.year_label }]));
}
