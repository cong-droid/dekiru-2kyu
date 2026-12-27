"use client";

import Link from "next/link";
import { useRouter, useSearchParams } from "next/navigation";
import { useCallback, useEffect, useMemo, useRef, useState, useSyncExternalStore } from "react";
import {
  Check,
  ChevronDown,
  ChevronLeft,
  ChevronRight,
  Clock,
  Flag,
  Grid3x3,
  Languages,
  Lightbulb,
  RotateCcw,
  Send,
  Star,
  Trophy,
  X,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { DemoBanner, Spinner } from "@/components/ui";
import { categoryName } from "@/lib/categories";
import { plural, useLang } from "@/lib/i18n";
import {
  fetchEnglishTexts,
  fetchExam,
  fetchExamInfo,
  fetchQuestionSubcategories,
  fetchQuestionsByCategory,
  fetchQuestionsByExam,
  fetchQuestionsByIds,
  fetchRandomQuestions,
  shuffle,
  type ExamInfo,
  type Loaded,
} from "@/lib/data";
import {
  scoreLikeExam,
  sectionGuide,
  sectionOf,
  sectionRange,
  sectionsFor,
  sectionSize,
  sectionTag,
  type ExamScore,
  type ExamSection,
} from "@/lib/examSections";
import { getWrongBank, recordAnswers } from "@/lib/progress";
import { bookmarkSnapshot, loadBookmarks, parseBookmarks, subscribeBookmarks, toggleBookmark } from "@/lib/bookmarks";
import { clearResume, loadResume, quizHref, quizTitle, resumeHref, saveResume, type ResumeState } from "@/lib/resume";
import { optionViExtra, toPlainText } from "@/lib/richText";
import { RichText } from "@/components/RichText";
import { QuestionImage } from "@/components/QuestionImage";
import { LoginNudge } from "@/components/LoginNudge";
import { ExamHistory } from "@/components/ExamHistory";
import { ReportButton } from "@/components/ReportButton";
import { attemptsByExam, attemptsSnapshot, recordAttempt, subscribeAttempts } from "@/lib/attempts";
import { examMinutes } from "@/lib/timing";
import type { EnglishText, Question, QuizStyle } from "@/lib/types";
import { usePref } from "@/lib/usePref";

type Phase = "doing" | "result" | "review";

const PASS_RATE = 0.6;

function fmtTime(sec: number) {
  const s = Math.max(0, Math.floor(sec));
  const h = Math.floor(s / 3600);
  const m = Math.floor((s % 3600) / 60);
  const ss = String(s % 60).padStart(2, "0");
  return h ? `${h}:${String(m).padStart(2, "0")}:${ss}` : `${m}:${ss}`;
}

export function QuizClient() {
  const sp = useSearchParams();
  const router = useRouter();
  const { user, ready } = useAuth();
  const { lang, t } = useLang();

  const source = sp.get("source") ?? "random";
  const style: QuizStyle = sp.get("style") === "timed" ? "timed" : "practice";
  const examId = sp.get("id") ?? "";
  const cat = sp.get("cat") ?? "";
  /** Tiểu mục (chỉ cho source=topic). */
  const sub = sp.get("sub") ?? "";
  /** Số câu lấy ngẫu nhiên (chỉ cho source=topic); 0 = cả chuyên đề. */
  const pickN = Math.max(0, Math.min(200, parseInt(sp.get("n") ?? "", 10) || 0));
  /** Mở lại bài đang làm dở (từ thẻ "Tiếp tục" ở trang chủ). */
  const resume = sp.get("resume") === "1";
  const href = useMemo(
    () => quizHref({ source, id: examId, cat, sub, n: pickN, style }),
    [source, examId, cat, sub, pickN, style],
  );

  const [loaded, setLoaded] = useState<Loaded<Question[]> | null>(null);
  /** Tên đề (chỉ có khi source=exam); tên các bài khác suy từ `href` theo ngôn ngữ đang chọn. */
  const [examName, setExamName] = useState("");
  const title = quizTitle(href, examName, lang);
  const [idx, setIdx] = useState(0);
  const [answers, setAnswers] = useState<Record<number, number>>({});
  const [phase, setPhase] = useState<Phase>("doing");
  const [deadline, setDeadline] = useState<number | null>(null);
  const [now, setNow] = useState(0);
  const [showGrid, setShowGrid] = useState(false);
  const [limitMin, setLimitMin] = useState(0);
  /** Bài cùng đường dẫn đang làm dở (khi mở bài mới mà chưa chọn "Tiếp tục"). */
  const [pending, setPending] = useState<ResumeState | null>(null);

  const [furigana, setFurigana] = usePref("furigana", true);
  /** Câu đã lưu ⭐ (bản đệm trên máy của tài khoản đang đăng nhập). */
  const bookmarkSnap = useSyncExternalStore(subscribeBookmarks, bookmarkSnapshot, () => null);
  const bookmarked = useMemo(() => parseBookmarks(user ? bookmarkSnap : null), [user, bookmarkSnap]);
  /** Khách bấm ⭐ → hiện lời nhắc đăng nhập. */
  const [starHint, setStarHint] = useState(false);
  /** Thi thử (lúc đang làm): tuỳ chọn riêng, mặc định tắt — bản dịch đáp án dễ lộ đáp án đúng. */
  const [vi, setVi] = usePref(style === "timed" && phase === "doing" ? "vi.timed" : "vi", false);
  /** exam_id → "R7前期" + year_label: ghi nguồn đề, tra nhóm 必須/選択. */
  const [examInfo, setExamInfo] = useState<Map<string, ExamInfo> | null>(null);
  /** id câu → tiểu mục. */
  const [subOf, setSubOf] = useState<Map<string, string>>(() => new Map());
  /** Bản tiếng Anh của bộ câu đang mở (chỉ tải khi chọn tiếng Anh). */
  const [english, setEnglish] = useState<{ of: Loaded<Question[]>; map: Map<string, EnglishText> } | null>(null);

  const scrollRef = useRef<HTMLDivElement>(null);
  const explainRef = useRef<HTMLDivElement>(null);

  /* ----- Tải câu hỏi ----- */
  useEffect(() => {
    if ((source === "wrong" || source === "bookmark") && !ready) return;
    let alive = true;
    (async () => {
      let res: Loaded<Question[]>;
      let name = "";
      let limit = 0;
      const saved = loadResume(href);
      if (resume && saved) {
        const r = await fetchQuestionsByIds(saved.ids);
        const order = new Map(saved.ids.map((id, i) => [id, i]));
        res = { ...r, data: [...r.data].sort((a, b) => (order.get(String(a.id)) ?? 0) - (order.get(String(b.id)) ?? 0)) };
        if (!alive) return;
        const ans: Record<number, number> = {};
        res.data.forEach((qq, i) => {
          const a = saved.answers[String(qq.id)];
          if (a) ans[i] = a;
        });
        const mins = saved.limitMin || examMinutes(res.data.length);
        setLoaded(res);
        setExamName(source === "exam" ? saved.title : "");
        setIdx(Math.min(Math.max(saved.idx, 0), Math.max(res.data.length - 1, 0)));
        setAnswers(ans);
        setPhase("doing");
        setPending(null);
        setLimitMin(mins);
        if (style === "timed" && res.data.length) {
          const start = Date.now();
          setNow(start);
          setDeadline(start + (saved.remainingSec ?? mins * 60) * 1000);
        }
        return;
      }
      if (source === "exam") {
        const [r, exam] = await Promise.all([fetchQuestionsByExam(examId), fetchExam(examId)]);
        res = r;
        name = exam?.title ?? "";
        limit = exam?.time_limit_minutes ?? 0;
      } else if (source === "topic") {
        res = await fetchQuestionsByCategory(cat, sub || undefined);
        if (pickN && res.data.length > pickN) res = { ...res, data: shuffle(res.data).slice(0, pickN) };
      } else if (source === "wrong") {
        const all = await getWrongBank(user?.id);
        // Ưu tiên câu đến hạn ôn; nếu chưa câu nào đến hạn thì cho làm cả kho.
        const bank = all.some((b) => b.due) ? all.filter((b) => b.due) : all;
        const r = await fetchQuestionsByIds(bank.map((b) => b.questionId));
        const order = new Map(bank.map((b, i) => [b.questionId, i]));
        res = { ...r, data: [...r.data].sort((a, b) => (order.get(String(a.id)) ?? 0) - (order.get(String(b.id)) ?? 0)) };
      } else if (source === "bookmark") {
        const ids = await loadBookmarks(user?.id);
        const r = await fetchQuestionsByIds(ids);
        const order = new Map(ids.map((id, i) => [id, i]));
        res = { ...r, data: [...r.data].sort((a, b) => (order.get(String(a.id)) ?? 0) - (order.get(String(b.id)) ?? 0)) };
      } else {
        res = await fetchRandomQuestions(10);
      }
      if (!alive) return;
      setLoaded(res);
      setExamName(name);
      setIdx(0);
      setAnswers({});
      setPhase("doing");
      setPending(saved);
      const mins = limit || examMinutes(res.data.length);
      setLimitMin(mins);
      if (style === "timed" && res.data.length) {
        const start = Date.now();
        setNow(start);
        setDeadline(start + mins * 60_000);
      }
    })();
    return () => {
      alive = false;
    };
    // user?.id chỉ cần cho kho câu sai
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [source, style, examId, cat, sub, pickN, ready, resume, href]);

  const questions = useMemo(() => loaded?.data ?? [], [loaded]);

  /* ----- Thông tin đề (nguồn câu hỏi, nhóm 必須/選択) ----- */
  useEffect(() => {
    if (examInfo || !loaded?.data.length) return;
    let alive = true;
    void fetchExamInfo().then((m) => {
      if (alive) setExamInfo(m);
    });
    return () => {
      alive = false;
    };
  }, [examInfo, loaded]);

  /* ----- Tiểu mục của từng câu (chưa chạy supabase/subcategory.sql → rỗng) ----- */
  useEffect(() => {
    if (!loaded?.data.length) return;
    let alive = true;
    void fetchQuestionSubcategories(loaded.data.map((qq) => qq.id)).then((m) => {
      if (alive) setSubOf(m);
    });
    return () => {
      alive = false;
    };
  }, [loaded]);

  /* ----- Bản tiếng Anh (câu chưa dịch → hiện bản tiếng Việt kèm ghi chú) ----- */
  useEffect(() => {
    if (lang !== "en" || !loaded?.data.length) return;
    let alive = true;
    void fetchEnglishTexts(loaded.data.map((qq) => qq.id)).then((map) => {
      if (alive) setEnglish({ of: loaded, map });
    });
    return () => {
      alive = false;
    };
  }, [lang, loaded]);

  const examOf = (qq: Question | undefined) => (qq?.exam_id != null ? examInfo?.get(String(qq.exam_id)) : undefined);
  /** Làm theo một đề: cách chia 必須/選択 của đề đó (cho bảng câu + dòng hướng dẫn). */
  const examSections = source === "exam" ? sectionsFor(examOf(questions[0])?.year) : null;
  const q = questions[idx];
  const total = questions.length;
  const selected = answers[idx];
  const answeredCount = Object.keys(answers).length;
  const reveal = phase === "review" || (style === "practice" && selected !== undefined);

  /* ----- Đồng hồ thi thử ----- */
  const remaining = deadline ? (deadline - now) / 1000 : 0;

  /* ----- Lưu bài đang làm dở ----- */
  const persist = useCallback(() => {
    // Bài làm dở cũng là lịch sử: chỉ lưu khi đã đăng nhập.
    if (!user || phase !== "doing" || !questions.length || !Object.keys(answers).length) return;
    const byId: Record<string, number> = {};
    for (const [i, sel] of Object.entries(answers)) byId[String(questions[Number(i)].id)] = sel;
    saveResume({
      href,
      title: examName || title,
      style,
      ids: questions.map((qq) => String(qq.id)),
      answers: byId,
      idx,
      limitMin,
      remainingSec: style === "timed" && deadline ? Math.max(0, Math.round((deadline - Date.now()) / 1000)) : undefined,
    });
  }, [user, phase, questions, answers, href, examName, title, style, idx, limitMin, deadline]);

  useEffect(() => {
    persist();
    // Thi thử: lưu lại giây còn lại khi rời trang / ẩn tab
    const onHide = () => {
      if (document.visibilityState === "hidden") persist();
    };
    window.addEventListener("pagehide", persist);
    document.addEventListener("visibilitychange", onHide);
    return () => {
      window.removeEventListener("pagehide", persist);
      document.removeEventListener("visibilitychange", onHide);
    };
  }, [persist]);

  /** Làm theo cả một đề: chấm như thi thật (必須 + số câu 選択 được chọn). null = không áp dụng. */
  const examScore = useMemo(
    () =>
      scoreLikeExam(
        examSections,
        questions.map((qq, i) => ({
          no: qq.question_number,
          answered: answers[i] !== undefined,
          correct: answers[i] === qq.correct_answer,
        })),
      ),
    [examSections, questions, answers],
  );

  const submit = useCallback(() => {
    setPhase("result");
    setShowGrid(false);
    clearResume(href);
    if (style === "timed") {
      const recs = Object.entries(answers).map(([i, sel]) => {
        const qq = questions[Number(i)];
        return { questionId: qq.id, selected: sel, isCorrect: sel === qq.correct_answer };
      });
      void recordAnswers(recs, "timed", user?.id);
      // Trọn một đề: lưu điểm như thi thật vào lịch sử thi thử (nộp giấy trắng thì không tính).
      if (examScore && recs.length && deadline && !loaded?.demo) {
        const left = Math.max(0, (deadline - Date.now()) / 1000);
        recordAttempt(examId, examScore, limitMin * 60 - left, user?.id);
      }
    }
  }, [answers, questions, style, user?.id, href, examScore, deadline, loaded, examId, limitMin]);

  useEffect(() => {
    if (!deadline || phase !== "doing") return;
    const t = setInterval(() => {
      const n = Date.now();
      setNow(n);
      if (n >= deadline) {
        clearInterval(t);
        submit();
      }
    }, 1000);
    return () => clearInterval(t);
  }, [deadline, phase, submit]);

  /* ----- Thao tác ----- */
  /** Cuộn để khung giải thích hiện trên thanh dưới đáy (không đẩy mất câu hỏi quá nhiều). false = không cần cuộn nữa. */
  const scrollToExplain = () => {
    const el = explainRef.current;
    if (!el) return false;
    const r = el.getBoundingClientRect();
    const room = document.documentElement.scrollHeight - window.innerHeight - window.scrollY;
    const step = Math.min(r.bottom - (window.innerHeight - 150), r.top - 130, room);
    if (step <= 8) return false;
    window.scrollBy({ top: step, behavior: "smooth" });
    return true;
  };

  const choose = (opt: number) => {
    if (!q || phase !== "doing") return;
    if (style === "practice") {
      if (selected !== undefined) return;
      setAnswers((a) => ({ ...a, [idx]: opt }));
      void recordAnswers([{ questionId: q.id, selected: opt, isCorrect: opt === q.correct_answer }], "practice", user?.id);
      setTimeout(scrollToExplain, 60);
    } else {
      setAnswers((a) => ({ ...a, [idx]: opt }));
    }
  };

  const goTo = (i: number) => {
    setIdx(Math.min(Math.max(i, 0), total - 1));
    setShowGrid(false);
    scrollRef.current?.scrollIntoView({ block: "start" });
    window.scrollTo({ top: 0 });
  };

  const exit = () => {
    if (phase === "doing" && style === "timed") persist();
    router.push(source === "exam" ? "/exams" : source === "topic" ? "/topics" : source === "wrong" ? "/wrong" : "/");
  };

  /* ----- Phím tắt (máy tính): 1–4 chọn đáp án · ←/→ chuyển câu · Enter xem giải thích rồi sang câu sau ----- */
  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      if (!q || phase === "result" || e.defaultPrevented || e.isComposing || e.ctrlKey || e.metaKey || e.altKey || e.shiftKey) return;
      const el = e.target instanceof HTMLElement ? e.target : null;
      // Đang gõ chữ, hoặc đang mở bảng chọn câu / báo lỗi…
      if (el?.closest("input, textarea, select, [contenteditable=true]") || document.querySelector("[role=dialog]")) return;
      const last = idx === total - 1;
      const move = (i: number) => {
        // Bỏ focus khỏi đáp án vừa bấm: nút này dùng lại cho câu mới, Enter tiếp theo sẽ chọn nhầm.
        if (document.activeElement instanceof HTMLElement) document.activeElement.blur();
        goTo(i);
      };
      if (e.key === "ArrowLeft") {
        if (idx > 0) move(idx - 1);
      } else if (e.key === "ArrowRight") {
        if (!last) move(idx + 1);
      } else if (/^[1-9]$/.test(e.key)) {
        if (e.repeat || Number(e.key) > q.options.length) return;
        choose(Number(e.key));
      } else if (e.key === "Enter") {
        if (e.repeat) return;
        // Đang focus một nút / link khác → để trình duyệt bấm nút đó; đáp án đã chọn rồi thì Enter = đi tiếp.
        const control = el?.closest("button, a");
        if (control && control.getAttribute("aria-checked") !== "true") return;
        if (control?.getAttribute("role") === "switch") return;
        if (style === "practice" && phase === "doing" && selected === undefined) return;
        e.preventDefault();
        if (reveal && scrollToExplain()) return;
        if (!last) move(idx + 1);
        else if (phase === "review") setPhase("result");
        else if (style === "practice") submit();
        // Câu cuối bài thi thử: không nộp bằng phím, phải bấm nút Nộp.
      } else return;
      if (e.key !== "Enter") e.preventDefault();
    };
    window.addEventListener("keydown", onKey);
    return () => window.removeEventListener("keydown", onKey);
  });

  /* ----- Kết quả ----- */
  const score = useMemo(
    () => questions.reduce((s, qq, i) => s + (answers[i] === qq.correct_answer ? 1 : 0), 0),
    [questions, answers],
  );

  /* ================= Render ================= */
  if (!loaded) return <Spinner label={t("Đang chuẩn bị đề…", "Preparing questions…")} />;

  if (!total) {
    return (
      <div className="flex flex-1 flex-col items-center justify-center gap-3 px-8 py-16 text-center">
        <p className="text-lg font-bold">{t("Chưa có câu hỏi nào", "No questions yet")}</p>
        <p className="text-sm text-muted">{source === "wrong"
            ? user
              ? t("Kho câu hay sai đang trống.", "Your mistake bank is empty.")
              : t("Đăng nhập Google để lưu câu làm sai và ôn lại.", "Sign in with Google to save and review your mistakes.")
            : source === "bookmark"
              ? user
                ? t("Chưa lưu câu nào. Bấm ⭐ ở câu bất kỳ để lưu lại.", "No saved questions. Tap ⭐ on any question to save it.")
                : t("Đăng nhập Google để lưu câu và luyện lại.", "Sign in with Google to save questions and practice them again.")
              : t("Đề này chưa có dữ liệu.", "This exam has no questions yet.")}</p>
        <Link href="/" className="rounded-xl bg-safety px-5 py-3 font-bold text-charcoal">
          {t("Về trang chủ", "Back to home")}
        </Link>
      </div>
    );
  }

  if (phase === "result") {
    return (
      <ResultView
        title={title}
        style={style}
        questions={questions}
        answers={answers}
        score={score}
        examScore={examScore}
        examId={style === "timed" && source === "exam" && user ? examId : null}
        onReview={(i) => {
          setPhase("review");
          goTo(i);
        }}
        onRetry={() => {
          setAnswers({});
          setIdx(0);
          setPhase("doing");
          if (style === "timed") {
            const start = Date.now();
            setNow(start);
            setDeadline(start + limitMin * 60_000);
          }
        }}
      />
    );
  }

  const qSection = sectionOf(sectionsFor(examOf(q)?.year), q.question_number);
  const isLast = idx === total - 1;
  /* Bản dịch hiển thị: tiếng Anh nếu có; đang tải → chưa hiện gì; câu chưa dịch → tiếng Việt kèm ghi chú. */
  const englishMap = english?.of === loaded ? english.map : null;
  const enText = lang === "en" ? englishMap?.get(String(q.id)) : undefined;
  const loadingEnglish = lang === "en" && !englishMap;
  const untranslated = lang === "en" && !!englishMap && !enText;
  const tl = loadingEnglish
    ? null
    : (enText ?? { question: q.question_vi, options: q.options.map((o) => o.vi), explanation: q.explanation_vi });
  const lowTime = style === "timed" && remaining < 300;

  return (
    <div ref={scrollRef} className={`flex flex-1 flex-col ${furigana ? "" : "furi-off"}`}>
      {/* Thanh trạng thái */}
      <div className="sticky top-[calc(3.75rem+env(safe-area-inset-top))] z-20 border-b border-line bg-bg/95 px-4 py-2 backdrop-blur">
        <div className="flex items-center gap-2">
          <button onClick={exit} aria-label={t("Thoát", "Exit")} className="grid size-9 place-items-center rounded-lg bg-surface">
            <X className="size-5" />
          </button>
          <div className="min-w-0 flex-1">
            <p className="truncate text-xs text-muted">
              {phase === "review" ? t("Xem lại · ", "Review · ") : ""}
              {title}
            </p>
            <button
              type="button"
              onClick={() => setShowGrid(true)}
              aria-label={t("Chọn câu", "Pick a question")}
              className="-mx-1 flex items-center gap-1 rounded-md px-1 text-sm font-bold active:bg-surface"
            >
              {t("Câu", "Question")} {idx + 1}
              <span className="font-normal text-muted">/{total}</span>
              <ChevronDown className="size-4 text-muted" />
            </button>
          </div>
          {style === "timed" && phase === "doing" && (
            <span
              className={`flex items-center gap-1 rounded-lg px-2.5 py-1.5 font-mono text-sm font-bold tabular-nums ${
                lowTime ? "animate-pulse bg-warning text-white" : "bg-surface"
              }`}
            >
              <Clock className="size-4" /> {fmtTime(remaining)}
            </span>
          )}
        </div>
        <div className="mt-2 h-1.5 overflow-hidden rounded-full bg-surface">
          <div
            className="h-full rounded-full bg-safety transition-all"
            style={{ width: `${((style === "timed" ? answeredCount : idx + 1) / total) * 100}%` }}
          />
        </div>
      </div>

      {loaded.demo && <DemoBanner compact />}

      {pending && phase === "doing" && answeredCount === 0 && (
        <div className="mx-4 mt-3 flex items-center gap-3 rounded-2xl border border-safety/50 bg-safety/10 px-4 py-2.5 text-sm">
          <span className="min-w-0 flex-1">
            {t(
              `Bạn đang làm dở bài này (câu ${pending.idx + 1}/${pending.ids.length}, đã làm ${Object.keys(pending.answers).length}).`,
              `You have an unfinished session (question ${pending.idx + 1}/${pending.ids.length}, ${Object.keys(pending.answers).length} answered).`,
            )}
          </span>
          <Link
            href={resumeHref(pending)}
            replace
            className="flex h-10 shrink-0 items-center rounded-xl bg-safety px-3 font-bold text-charcoal"
          >
            {t("Tiếp tục", "Continue")}
          </Link>
        </div>
      )}

      {phase === "doing" && <LoginNudge compact />}

      {/* Nội dung câu hỏi: trên cùng; đáp án dồn xuống nửa dưới */}
      <div className="flex min-h-[calc(100dvh-15rem)] flex-1 flex-col gap-4 px-4 pt-4 pb-4 pc:grid pc:grid-cols-2 pc:content-start pc:items-start pc:gap-6">
        {/* Máy tính: đề bên trái (đứng yên khi cuộn), đáp án + giải thích bên phải. Điện thoại: `contents` = xếp dọc.
            key: sang câu khác thì khung bên trái cuộn lại từ đầu */}
        <div
          key={String(q.id)}
          className="contents pc:sticky pc:top-36 pc:flex pc:max-h-[calc(100dvh-15.5rem)] pc:min-w-0 pc:flex-col pc:gap-4 pc:overflow-y-auto"
        >
        {examSections && qSection && q.question_number === qSection.from && (
          <p className="rounded-xl border-l-4 border-warning bg-warning/10 px-3 py-2 text-sm font-semibold">
            {sectionGuide(qSection, lang)}
          </p>
        )}
        <article className="rounded-2xl border border-line bg-card p-4 shadow-sm">
          <div className="mb-2 flex flex-wrap items-center gap-2 text-xs">
            <span className="rounded-md bg-safety px-2 py-0.5 font-bold text-charcoal">
              {source !== "exam" && examOf(q) ? <>{examOf(q)!.short} </> : null}
              問{q.question_number ?? idx + 1}
            </span>
            {qSection && (
              <span
                className={`rounded-md px-2 py-0.5 font-bold ${
                  qSection.required ? "bg-warning/15 text-warning" : "bg-safety/15 text-safety-deep dark:text-safety"
                }`}
              >
                {sectionTag(qSection)}
              </span>
            )}
            {q.category && (
              <span className="rounded-md border border-line px-2 py-0.5 text-muted">
                {q.category} · {subOf.get(String(q.id)) ?? categoryName(q.category, lang)}
              </span>
            )}
            <BookmarkStar
              saved={bookmarked.has(String(q.id))}
              onToggle={() => {
                if (!user) setStarHint(true);
                else void toggleBookmark(q.id, user.id);
              }}
            />
          </div>
          {starHint && !user && (
            <p role="status" className="mb-2 rounded-xl bg-safety/10 px-3 py-2 text-sm">
              {t("Đăng nhập Google để lưu câu này và luyện lại sau.", "Sign in with Google to save this question for later.")}
            </p>
          )}
          <RichText as="div" jp text={q.question_ja} className="text-[17px] pc:text-xl font-medium" />
          <QuestionImage url={q.image_url} />
          {vi && tl?.question && (
            <div className="mt-3 rounded-xl border-l-4 border-safety bg-safety/10 p-3 text-[15px] pc:text-[17px] leading-relaxed">
              {untranslated && <UntranslatedNote />}
              <p>
                {/* Nhãn chữ, không dùng emoji cờ: Windows hiện cờ thành "GB" / "VN" */}
                <span className="mr-1.5 inline-block rounded bg-safety px-1.5 align-[1px] text-[11px] font-bold leading-[18px] text-charcoal">
                  {enText ? "EN" : "VI"}
                </span>
                <RichText text={tl.question} />
              </p>
            </div>
          )}
        </article>
        </div>

        <div className="contents pc:flex pc:min-w-0 pc:flex-col pc:gap-4">
        <div className="mt-auto pc:mt-0 grid grid-cols-1 gap-2.5" role="radiogroup" aria-label={t("Các đáp án", "Answer choices")}>
          {q.options.map((opt, i) => {
            const n = i + 1;
            const isSel = selected === n;
            const isAns = q.correct_answer === n;
            let cls = "border-line bg-card";
            let badge = "bg-surface text-fg";
            if (reveal && isAns) {
              cls = "border-ok bg-ok/10";
              badge = "bg-ok text-white";
            } else if (reveal && isSel) {
              cls = "border-ng bg-ng/10";
              badge = "bg-ng text-white";
            } else if (isSel) {
              cls = "border-safety bg-safety/15";
              badge = "bg-safety text-charcoal";
            }
            return (
              <button
                key={i}
                type="button"
                role="radio"
                aria-checked={isSel}
                disabled={reveal}
                onClick={() => choose(n)}
                className={`flex min-h-14 items-start gap-3 rounded-2xl border-2 p-3 text-left transition active:scale-[0.99] disabled:active:scale-100 ${cls}`}
              >
                <span className={`grid size-8 shrink-0 place-items-center rounded-full text-sm font-bold ${badge}`}>
                  {reveal && isAns ? <Check className="size-4" /> : reveal && isSel ? <X className="size-4" /> : n}
                </span>
                <span className="min-w-0 flex-1 pt-0.5">
                  <RichText jp text={opt.ja} className="block text-[15px] pc:text-lg" />
                  {vi && optionViExtra(opt.ja, tl?.options[i]) && (
                    <RichText text={optionViExtra(opt.ja, tl?.options[i])} className="mt-0.5 block text-sm pc:text-base leading-snug text-muted" />
                  )}
                </span>
              </button>
            );
          })}
        </div>

        {/* Chỉ hiện trên máy có chuột (điện thoại không có phím) */}
        <p className="hidden text-center text-xs text-muted [@media(hover:hover)_and_(pointer:fine)]:block">
          {phase === "doing" && (
            <>
              <Key>1</Key>–<Key>{q.options.length}</Key> {t("chọn đáp án", "answer")} ·{" "}
            </>
          )}
          <Key>←</Key> <Key>→</Key> {t("chuyển câu", "move")} · <Key>Enter</Key>{" "}
          {phase === "doing" && style === "timed" ? t("câu sau", "next") : t("giải thích / câu sau", "explanation / next")}
        </p>

        {reveal && (
          <div
            ref={explainRef}
            className={`scroll-mb-44 pc:scroll-mb-28 rounded-2xl border-2 p-4 ${
              selected === q.correct_answer ? "border-ok/60 bg-ok/5" : "border-warning/60 bg-warning/5"
            }`}
          >
            <p className="mb-2 flex items-center gap-2 font-bold">
              {selected === undefined ? (
                <span className="text-muted">{t("Chưa trả lời", "Not answered")}</span>
              ) : selected === q.correct_answer ? (
                <span className="text-ok">{t("✓ Chính xác!", "✓ Correct!")}</span>
              ) : (
                <span className="text-ng">{t("✗ Chưa đúng", "✗ Incorrect")}</span>
              )}
              <span className="ml-auto text-sm font-semibold">
                {t("Đáp án đúng:", "Correct answer:")} <span className="rounded bg-ok px-1.5 py-0.5 text-white">{q.correct_answer}</span>
              </span>
            </p>
            <p className="mb-1 flex items-center gap-1.5 text-sm font-bold text-safety-deep dark:text-safety">
              <Lightbulb className="size-4" /> {t("Giải thích", "Explanation")}
            </p>
            {untranslated && q.explanation_vi && <UntranslatedNote />}
            {loadingEnglish ? (
              <p className="text-[15px] text-muted">{t("Đang tải…", "Loading…")}</p>
            ) : tl?.explanation ? (
              <RichText as="div" text={tl.explanation} className="text-[15px] pc:text-[17px] leading-relaxed" />
            ) : (
              <p className="text-[15px] text-muted">{t("Chưa có giải thích cho câu này.", "No explanation for this question yet.")}</p>
            )}
            {!loaded?.demo && (
              <p className="mt-3 text-xs text-muted">
                <span lang="ja">出典：全国建設研修センター 2級土木 第一次検定 {examOf(q)?.short}</span>
                {t(" · Bản dịch và giải thích không chính thức", " · Unofficial translation and explanation")}
              </p>
            )}
            {!loaded?.demo && <ReportButton key={q.id} questionId={q.id} shownLang={enText ? "en" : "vi"} />}
          </div>
        )}
        </div>
      </div>

      {/* Thanh thao tác dính đáy — vùng ngón cái */}
      <div data-quiz-nav className="fixed inset-x-0 bottom-0 z-30 border-t border-line bg-bg/95 pb-[calc(0.5rem+env(safe-area-inset-bottom))] backdrop-blur">
        <div className="mx-auto max-w-xl px-4 pt-2 pc:flex pc:max-w-wide pc:items-center pc:gap-6 pc:px-8">
          <div className="mb-2 pc:mb-0 pc:flex-1 flex items-center gap-2">
            <Switch label="Furigana" sub="ふりがな" on={furigana} onChange={setFurigana} />
            <Switch label={t("Tiếng Việt", "English")} icon={<Languages className="size-3.5" />} on={vi} onChange={setVi} />
            <button
              type="button"
              onClick={() => setShowGrid(true)}
              aria-label={t("Chọn câu", "Pick a question")}
              className="ml-auto grid size-9 shrink-0 place-items-center rounded-lg border border-line bg-card"
            >
              <Grid3x3 className="size-4" />
            </button>
          </div>
          <div className="flex gap-2 pc:flex-1">
            <button
              type="button"
              onClick={() => goTo(idx - 1)}
              disabled={idx === 0}
              aria-label={t("Câu trước", "Previous question")}
              className="grid h-14 w-14 shrink-0 place-items-center rounded-2xl border border-line bg-card disabled:opacity-40"
            >
              <ChevronLeft className="size-6" />
            </button>
            {phase === "review" ? (
              isLast ? (
                <MainBtn onClick={() => setPhase("result")} icon={<Trophy className="size-5" />}>
                  {t("Về kết quả", "Back to results")}
                </MainBtn>
              ) : (
                <MainBtn onClick={() => goTo(idx + 1)} icon={<ChevronRight className="size-5" />}>
                  {t("Câu tiếp", "Next")}
                </MainBtn>
              )
            ) : style === "practice" ? (
              isLast ? (
                <MainBtn onClick={submit} disabled={selected === undefined} icon={<Flag className="size-5" />}>
                  {t("Xem kết quả", "See results")}
                </MainBtn>
              ) : (
                <MainBtn onClick={() => goTo(idx + 1)} muted={selected === undefined} icon={<ChevronRight className="size-5" />}>
                  {selected === undefined ? t("Bỏ qua", "Skip") : t("Câu tiếp", "Next")}
                </MainBtn>
              )
            ) : (
              <>
                {!isLast && (
                  <MainBtn onClick={() => goTo(idx + 1)} icon={<ChevronRight className="size-5" />}>
                    {t("Câu tiếp", "Next")}
                  </MainBtn>
                )}
                <button
                  type="button"
                  onClick={() => {
                    const left = total - answeredCount;
                    if (
                      confirm(
                        left
                          ? t(`Còn ${left} câu chưa làm. Nộp bài?`, `${plural(left, "question")} unanswered. Submit anyway?`)
                          : t("Nộp bài và chấm điểm?", "Submit and see your score?"),
                      )
                    )
                      submit();
                  }}
                  className={`flex h-14 items-center justify-center gap-2 rounded-2xl bg-warning px-4 font-bold text-white active:scale-[0.98] ${
                    isLast ? "flex-1 text-lg" : ""
                  }`}
                >
                  <Send className="size-5" /> {t("Nộp", "Submit")}
                </button>
              </>
            )}
          </div>
        </div>
      </div>

      {showGrid && (
        <QuestionGrid
          total={total}
          current={idx}
          answers={answers}
          questions={questions}
          review={phase === "review"}
          practice={style === "practice"}
          sections={examSections}
          onPick={goTo}
          onClose={() => setShowGrid(false)}
        />
      )}
    </div>
  );
}

/* ---------------- Thành phần phụ ---------------- */

/** Đang dùng tiếng Anh nhưng câu này chưa có bản dịch → nội dung bên dưới là tiếng Việt. */
function UntranslatedNote() {
  return <p className="mb-1 text-xs font-semibold text-muted">No English translation yet — showing Vietnamese.</p>;
}

function Key({ children }: { children: React.ReactNode }) {
  return <kbd className="rounded border border-line bg-card px-1.5 py-0.5 font-sans font-semibold">{children}</kbd>;
}

function MainBtn({
  children,
  onClick,
  icon,
  disabled,
  muted,
}: {
  children: React.ReactNode;
  onClick: () => void;
  icon?: React.ReactNode;
  disabled?: boolean;
  muted?: boolean;
}) {
  return (
    <button
      type="button"
      onClick={onClick}
      disabled={disabled}
      className={`flex h-14 flex-1 items-center justify-center gap-2 rounded-2xl text-lg font-bold transition active:scale-[0.98] disabled:opacity-40 ${
        muted ? "border border-line bg-card text-fg" : "bg-safety text-charcoal"
      }`}
    >
      {children} {icon}
    </button>
  );
}

function Switch({
  label,
  sub,
  icon,
  on,
  onChange,
}: {
  label: string;
  sub?: string;
  icon?: React.ReactNode;
  on: boolean;
  onChange: (v: boolean) => void;
}) {
  return (
    <button
      type="button"
      role="switch"
      aria-checked={on}
      onClick={() => onChange(!on)}
      className={`flex h-9 items-center gap-2 rounded-full border pr-3 pl-1 text-xs font-semibold transition ${
        on ? "border-safety bg-safety/15" : "border-line bg-card text-muted"
      }`}
    >
      <span className={`relative h-6 w-10 rounded-full transition ${on ? "bg-safety" : "bg-line"}`}>
        <span
          className={`absolute top-0.5 size-5 rounded-full bg-white shadow transition-all ${on ? "left-[18px]" : "left-0.5"}`}
        />
      </span>
      {icon}
      {label}
      {sub && <span className="hidden font-normal text-muted min-[380px]:inline">{sub}</span>}
    </button>
  );
}

function QuestionGrid({
  total,
  current,
  answers,
  questions,
  review,
  practice,
  sections,
  onPick,
  onClose,
}: {
  total: number;
  current: number;
  answers: Record<number, number>;
  questions: Question[];
  review: boolean;
  /** Luyện từng câu: câu đã làm hiện luôn đúng/sai (đáp án đã được mở). */
  practice?: boolean;
  /** Làm theo một đề: chia bảng theo nhóm 必須/選択, đếm số câu đã làm mỗi nhóm. */
  sections?: ExamSection[] | null;
  onPick: (i: number) => void;
  onClose: () => void;
}) {
  const { t } = useLang();
  const currentRef = useRef<HTMLButtonElement>(null);
  const [jump, setJump] = useState("");
  useEffect(() => {
    currentRef.current?.scrollIntoView({ block: "center" });
  }, []);
  /** Số hiển thị trên ô: theo đề → số câu trong đề, còn lại → thứ tự trong bài. */
  const label = (i: number) => (sections ? (questions[i].question_number ?? i + 1) : i + 1);
  const goJump = () => {
    const n = Number(jump);
    if (!Number.isInteger(n)) return;
    const i = sections ? questions.findIndex((qq, k) => label(k) === n) : n - 1;
    if (i >= 0 && i < total) onPick(i);
  };
  const firstOpen = Array.from({ length: total }, (_, i) => i).find((i) => answers[i] === undefined);
  const cell = (i: number) => {
    const a = answers[i];
    let cls = "border-line bg-surface";
    if (review || (practice && a !== undefined))
      cls = a === questions[i].correct_answer ? "border-ok bg-ok text-white" : "border-ng bg-ng/80 text-white";
    else if (a !== undefined) cls = "border-safety bg-safety text-charcoal";
    return (
      <button
        key={i}
        ref={i === current ? currentRef : undefined}
        onClick={() => onPick(i)}
        className={`h-11 rounded-xl border-2 text-sm font-bold ${cls} ${i === current ? "ring-2 ring-warning ring-offset-2 ring-offset-card" : ""}`}
      >
        {label(i)}
      </button>
    );
  };
  const all = Array.from({ length: total }, (_, i) => i);
  const groups = sections
    ? sections
        .map((s) => ({ s, idxs: all.filter((i) => sectionOf([s], questions[i].question_number)) }))
        .filter((g) => g.idxs.length)
    : [];
  const grouped = new Set(groups.flatMap((g) => g.idxs));
  const rest = all.filter((i) => !grouped.has(i));

  return (
    <div className="fixed inset-0 z-50 flex items-end justify-center pc:items-center" role="dialog" aria-modal="true">
      <button className="absolute inset-0 bg-black/50" aria-label={t("Đóng", "Close")} onClick={onClose} />
      <div className="animate-sheet relative max-h-[75dvh] w-full max-w-xl overflow-y-auto rounded-t-3xl pc:max-w-2xl pc:rounded-b-3xl border-t-4 border-safety bg-card p-5 pb-[calc(1.25rem+env(safe-area-inset-bottom))]">
        <div className="mb-3 flex items-center justify-between">
          <h2 className="font-bold">{t("Chọn câu", "Pick a question")}</h2>
          <span className="text-sm text-muted">
            {t("Đã làm", "Answered")} {Object.keys(answers).length}/{total}
          </span>
        </div>
        {!review && (
          <div className="mb-4 flex gap-2">
            <form
              className="flex min-w-0 flex-1 gap-2"
              onSubmit={(e) => {
                e.preventDefault();
                goJump();
              }}
            >
              <input
                type="number"
                inputMode="numeric"
                min={1}
                value={jump}
                onChange={(e) => setJump(e.target.value)}
                placeholder={t("Số câu…", "No.…")}
                aria-label={t("Đi tới câu số", "Go to question number")}
                className="h-11 min-w-0 flex-1 rounded-xl border border-line bg-surface px-3 text-base"
              />
              <button type="submit" className="h-11 shrink-0 rounded-xl bg-safety px-4 text-sm font-bold text-charcoal">
                {t("Đi", "Go")}
              </button>
            </form>
            {firstOpen !== undefined && firstOpen !== current && (
              <button
                type="button"
                onClick={() => onPick(firstOpen)}
                className="h-11 shrink-0 rounded-xl border border-line bg-card px-3 text-sm font-semibold"
              >
                {t("Câu chưa làm", "Next unanswered")}
              </button>
            )}
          </div>
        )}
        {groups.map(({ s, idxs }) => {
          const done = idxs.filter((i) => answers[i] !== undefined).length;
          const need = s.required ? sectionSize(s) : (s.pick ?? 0);
          const over = !s.required && done > need;
          return (
            <section key={s.from} className="mb-4">
              <p className="mb-2 flex items-center gap-2 text-xs">
                <span className={`rounded-md px-1.5 py-0.5 font-bold ${s.required ? "bg-warning/15 text-warning" : "bg-safety/15 text-safety-deep dark:text-safety"}`}>
                  {sectionTag(s)}
                </span>
                <span className="text-muted">{sectionRange(s)}</span>
                <span className={`ml-auto font-semibold tabular-nums ${over ? "text-warning" : done >= need ? "text-ok" : "text-muted"}`}>
                  {over
                    ? t(`Làm quá: ${done}/${need} — bị trừ điểm`, `Too many: ${done}/${need} — points deducted`)
                    : t(`Đã làm ${done}/${need}`, `Answered ${done}/${need}`)}
                </span>
              </p>
              <div className="grid grid-cols-6 gap-2 sm:grid-cols-8">{idxs.map(cell)}</div>
            </section>
          );
        })}
        {rest.length > 0 && <div className="grid grid-cols-6 gap-2 sm:grid-cols-8">{rest.map(cell)}</div>}
      </div>
    </div>
  );
}

/** Điểm từng nhóm 必須 / 選択 khi chấm như thi thật. */
function ExamScoreCard({ s, rawCorrect, answered, total }: { s: ExamScore; rawCorrect: number; answered: number; total: number }) {
  const { t } = useLang();
  const anyOver = s.sections.some((r) => r.over);
  return (
    <section className="rounded-2xl border border-line bg-card p-4 shadow-sm">
      <h2 className="font-bold">{t("Điểm theo từng nhóm", "Score by section")}</h2>
      <p className="mt-0.5 text-xs text-muted">
        {t(
          "必須 tính mọi câu · 選択 chỉ tính số câu được chọn (theo thứ tự câu đã làm)",
          "必須: every question counts · 選択: only the allowed number counts (in question order)",
        )}
      </p>
      <ul className="mt-3 flex flex-col gap-2">
        {s.sections.map((r) => (
          <li key={r.section.from} className="flex items-center gap-2 text-sm">
            <span
              className={`shrink-0 rounded-md px-1.5 py-0.5 text-xs font-bold ${
                r.section.required ? "bg-warning/15 text-warning" : "bg-safety/15 text-safety-deep dark:text-safety"
              }`}
            >
              {sectionTag(r.section)}
            </span>
            <span className="min-w-0 flex-1 truncate text-muted">{sectionRange(r.section)}</span>
            <span className="shrink-0 tabular-nums">
              <span className="font-bold">{r.correct}</span>
              <span className="text-muted">/{r.need}</span>
              {r.answered < r.need && <span className="ml-1 text-xs text-muted">
                  ({t("bỏ trống", "blank:")} {r.need - r.answered})
                </span>}
              {r.over && <span className="ml-1 text-xs font-bold text-warning">
                  ({t(`làm ${r.answered} câu`, `${r.answered} answered`)})
                </span>}
            </span>
          </li>
        ))}
      </ul>
      {anyOver && (
        <p className="mt-3 rounded-xl border-l-4 border-warning bg-warning/10 px-3 py-2 text-xs leading-relaxed">
          {t(
            "Có nhóm 選択 làm quá số câu cho phép. Ở đây chỉ tính các câu đầu tiên đến đủ số câu; khi thi thật, làm quá sẽ bị trừ điểm (減点).",
            "You answered too many questions in a 選択 section. Only the first ones up to the limit count here; in the real exam, points are deducted (減点).",
          )}
        </p>
      )}
      <p className="mt-3 text-xs text-muted">
        {t(
          `Tổng cộng: đúng ${rawCorrect}/${answered} câu đã làm (đề có ${total} câu).`,
          `Overall: ${rawCorrect} correct out of ${answered} answered (${total} questions in the exam).`,
        )}
      </p>
    </section>
  );
}

function ResultView({
  title,
  style,
  questions,
  answers,
  score,
  examScore,
  examId,
  onReview,
  onRetry,
}: {
  title: string;
  style: QuizStyle;
  questions: Question[];
  answers: Record<number, number>;
  score: number;
  examScore: ExamScore | null;
  /** Đề có lịch sử thi thử để vẽ biểu đồ (đã đăng nhập, vừa thi thử trọn đề); null = không hiện. */
  examId: string | null;
  onReview: (i: number) => void;
  onRetry: () => void;
}) {
  const { t } = useLang();
  const snap = useSyncExternalStore(subscribeAttempts, attemptsSnapshot, () => null);
  const attempts = useMemo(() => (examId ? (attemptsByExam(snap).get(examId) ?? []) : []), [snap, examId]);
  // Cả một đề: điểm như thi thật (mẫu số = số câu phải làm). Bộ câu khác: đúng / tổng số câu.
  const shown = examScore ? examScore.score : score;
  const total = examScore ? examScore.max : questions.length;
  const pct = Math.round((shown / total) * 100);
  const passed = examScore ? examScore.passed : shown / total >= PASS_RATE;
  const answeredCount = Object.keys(answers).length;

  return (
    <div className="flex flex-col gap-4 px-4 py-5">
      <div className="contents pc:grid pc:grid-cols-2 pc:items-start pc:gap-4">
      <section
        className={`relative overflow-hidden rounded-3xl p-6 text-center shadow-lg ${
          passed ? "bg-safety text-charcoal" : "bg-charcoal text-white dark:ring-1 dark:ring-line"
        }`}
      >
        <div className="hazard-stripe absolute inset-x-0 top-0 h-2" />
        <Trophy className={`mx-auto mb-2 size-12 ${passed ? "" : "text-warning"}`} />
        <p className="text-sm font-semibold opacity-80">{title}</p>
        <p className="my-1 text-5xl font-extrabold tabular-nums">
          {shown}
          <span className="text-2xl opacity-60">/{total}</span>
        </p>
        <p className="text-lg font-bold">
          {pct}% · {passed ? t("ĐẠT 🎉", "PASSED 🎉") : t("Chưa đạt — cố lên! 💪", "Not yet — keep going! 💪")}
        </p>
        <p className="mt-1 text-xs opacity-70">
          {examScore
            ? t(
                `Chấm như thi thật: mốc đỗ ${examScore.passMark}/${examScore.max} câu (60%)`,
                `Scored like the real exam: pass mark ${examScore.passMark}/${examScore.max} (60%)`,
              )
            : t("Mốc đỗ tham khảo: 60% số câu", "Reference pass mark: 60%")}{" "}
          · {t("Chế độ ", "")}
          {style === "timed" ? t("Thi thử bấm giờ", "Timed mock exam") : t("Luyện từng câu", "Practice")}
        </p>
      </section>

      {examScore && <ExamScoreCard s={examScore} rawCorrect={score} answered={answeredCount} total={questions.length} />}

      <ExamHistory attempts={attempts} />

      <div className="grid grid-cols-2 gap-2">
        <button
          onClick={onRetry}
          className="flex h-14 items-center justify-center gap-2 rounded-2xl border border-line bg-card font-bold active:scale-[0.98]"
        >
          <RotateCcw className="size-5" /> {t("Làm lại", "Retry")}
        </button>
        <Link href="/" className="flex h-14 items-center justify-center rounded-2xl bg-safety font-bold text-charcoal active:scale-[0.98]">
          {t("Trang chủ", "Home")}
        </Link>
      </div>

      <LoginNudge />
      </div>

      <h2 className="mt-2 text-sm font-bold tracking-wider text-muted uppercase">{t("Xem lại từng câu", "Review each question")}</h2>
      <ul className="grid grid-cols-1 gap-2 pb-8 pc:grid-cols-2">
        {questions.map((qq, i) => {
          const a = answers[i];
          const ok = a === qq.correct_answer;
          return (
            <li key={String(qq.id)}>
              <button
                onClick={() => onReview(i)}
                className="flex w-full items-start gap-3 rounded-2xl border border-line bg-card p-3 text-left active:scale-[0.99]"
              >
                <span
                  className={`grid size-8 shrink-0 place-items-center rounded-full text-white ${
                    a === undefined ? "bg-muted" : ok ? "bg-ok" : "bg-ng"
                  }`}
                >
                  {a === undefined ? "–" : ok ? <Check className="size-4" /> : <X className="size-4" />}
                </span>
                <span className="min-w-0 flex-1">
                  <span className="block text-xs text-muted">
                    {t("Câu", "Question")} {i + 1} · {t("Bạn chọn", "You chose")} {a ?? "—"} · {t("Đáp án", "Answer")}{" "}
                    {qq.correct_answer}
                  </span>
                  <span className="line-clamp-2 text-sm">{toPlainText(qq.question_ja)}</span>
                </span>
                <ChevronRight className="mt-2 size-4 shrink-0 text-muted" />
              </button>
            </li>
          );
        })}
      </ul>
    </div>
  );
}

/** Nút ⭐ lưu câu: vùng chạm 48px, phần thừa chồng lên lề thẻ để không làm cao dòng nhãn. */
function BookmarkStar({ saved, onToggle }: { saved: boolean; onToggle: () => void }) {
  const { t } = useLang();
  return (
    <button
      type="button"
      onClick={onToggle}
      aria-pressed={saved}
      aria-label={saved ? t("Bỏ lưu câu này", "Unsave this question") : t("Lưu câu này", "Save this question")}
      title={saved ? t("Bỏ lưu", "Unsave") : t("Lưu câu", "Save")}
      className="-my-3 -mr-3 ml-auto grid size-12 shrink-0 place-items-center rounded-xl transition active:scale-90"
    >
      <Star className={`size-6 ${saved ? "fill-safety text-safety" : "text-muted"}`} strokeWidth={2.2} />
    </button>
  );
}
