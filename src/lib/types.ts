export type Id = string | number;

export interface Exam {
  id: Id;
  title: string;
  year_label: string | null;
  total_questions: number | null;
  time_limit_minutes?: number | null;
  order_index?: number | null;
}

export interface QuizOption {
  ja: string;
  vi?: string;
}

/** Câu hỏi đã chuẩn hoá để giao diện dùng. */
export interface Question {
  id: Id;
  exam_id: Id | null;
  question_number: number | null;
  category: string | null;
  question_ja: string;
  question_vi: string | null;
  options: QuizOption[];
  /** Đáp án đúng, đánh số từ 1. */
  correct_answer: number;
  explanation_vi: string | null;
  image_url: string | null;
}

/** Bản dịch tiếng Anh của một câu (đủ cả câu hỏi, lựa chọn, giải thích). */
export interface EnglishText {
  question: string;
  options: string[];
  explanation: string;
}

export type QuizStyle = "practice" | "timed";

export interface ProgressEntry {
  selected: number;
  isCorrect: boolean;
  wrongCount: number;
  updatedAt: string;
  /** Số lần đúng liên tiếp tính từ lần sai gần nhất (chỉ đếm khi câu đến hạn ôn). Thiếu = dữ liệu cũ. */
  streakCorrect?: number;
  /** ISO — lúc câu đến hạn ôn lại. null/thiếu = đến hạn ngay (nếu còn trong kho). */
  nextReviewAt?: string | null;
}
