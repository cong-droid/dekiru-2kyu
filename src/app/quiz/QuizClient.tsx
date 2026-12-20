"use client";

import Link from "next/link";
import { useRouter, useSearchParams } from "next/navigation";
import { useCallback, useEffect, useMemo, useRef, useState } from "react";
import {
  Check,
  ChevronLeft,
  ChevronRight,
  Clock,
  Flag,
  Grid3x3,
  Languages,
  Lightbulb,
  RotateCcw,
  Send,
  Trophy,
  X,
} from "lucide-react";
import { useAuth } from "@/components/AuthProvider";
import { DemoBanner, Spinner } from "@/components/ui";
import { categoryVi, subcategoryVi } from "@/lib/categories";
import {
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
import { sectionGuide, sectionOf, sectionRange, sectionsFor, sectionSize, sectionTag, type ExamSection } from "@/lib/examSections";
import { getWrongBank, recordAnswers } from "@/lib/progress";
import { clearResume, loadResume, quizHref, resumeHref, saveResume, type ResumeState } from "@/lib/resume";
import { optionViExtra, toPlainText } from "@/lib/richText";
import { RichText } from "@/components/RichText";
import { QuestionImage } from "@/components/QuestionImage";
import { LoginNudge } from "@/components/LoginNudge";
import { examMinutes } from "@/lib/timing";
import type { Question, QuizStyle } from "@/lib/types";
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
  const [title, setTitle] = useState("");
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
  /** Thi thử (lúc đang làm): tuỳ chọn riêng, mặc định tắt — bản dịch đáp án dễ lộ đáp án đúng. */
  const [vi, setVi] = usePref(style === "timed" && phase === "doing" ? "vi.timed" : "vi", false);
  /** exam_id → "R7前期" + year_label: ghi nguồn đề, tra nhóm 必須/選択. */
  const [examInfo, setExamInfo] = useState<Map<string, ExamInfo> | null>(null);
  /** id câu → tiểu mục. */
  const [subOf, setSubOf] = useState<Map<string, string>>(() => new Map());

  const scrollRef = useRef<HTMLDivElement>(null);
  const explainRef = useRef<HTMLDivElement>(null);

  /* ----- Tải câu hỏi ----- */
  useEffect(() => {
    if (source === "wrong" && !ready) return;
    let alive = true;
    (async () => {
      let res: Loaded<Question[]>;
      let t = "";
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
        setTitle(saved.title);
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
        t = exam?.title ?? "Đề thi";
        limit = exam?.time_limit_minutes ?? 0;
      } else if (source === "topic") {
        res = await fetchQuestionsByCategory(cat, sub || undefined);
        if (pickN && res.data.length > pickN) res = { ...res, data: shuffle(res.data).slice(0, pickN) };
        t = sub
          ? `${sub} · ${subcategoryVi(sub) || cat}`
          : pickN
            ? `${cat} · ${pickN} câu ngẫu nhiên`
            : `${cat} · ${categoryVi(cat)}`;
      } else if (source === "wrong") {
        const all = await getWrongBank(user?.id);
        // Ưu tiên câu đến hạn ôn; nếu chưa câu nào đến hạn thì cho làm cả kho.
        const bank = all.some((b) => b.due) ? all.filter((b) => b.due) : all;
        const r = await fetchQuestionsByIds(bank.map((b) => b.questionId));
        const order = new Map(bank.map((b, i) => [b.questionId, i]));
        res = { ...r, data: [...r.data].sort((a, b) => (order.get(String(a.id)) ?? 0) - (order.get(String(b.id)) ?? 0)) };
        t = "Kho câu hay sai";
      } else {
        res = await fetchRandomQuestions(10);
        t = "Luyện nhanh 10 câu";
      }
      if (!alive) return;
      setLoaded(res);
      setTitle(t);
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
      title,
      style,
      ids: questions.map((qq) => String(qq.id)),
      answers: byId,
      idx,
      limitMin,
      remainingSec: style === "timed" && deadline ? Math.max(0, Math.round((deadline - Date.now()) / 1000)) : undefined,
    });
  }, [user, phase, questions, answers, href, title, style, idx, limitMin, deadline]);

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
    }
  }, [answers, questions, style, user?.id, href]);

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
  const choose = (opt: number) => {
    if (!q || phase !== "doing") return;
    if (style === "practice") {
      if (selected !== undefined) return;
      setAnswers((a) => ({ ...a, [idx]: opt }));
      void recordAnswers([{ questionId: q.id, selected: opt, isCorrect: opt === q.correct_answer }], "practice", user?.id);
      // Cuộn để khung giải thích hiện trên thanh thao tác dưới đáy (nhưng không đẩy mất câu hỏi quá nhiều)
      setTimeout(() => {
        const el = explainRef.current;
        if (!el) return;
        const r = el.getBoundingClientRect();
        const overflow = r.bottom - (window.innerHeight - 150);
        if (overflow > 0) window.scrollBy({ top: Math.min(overflow, r.top - 130), behavior: "smooth" });
      }, 60);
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

  /* ----- Kết quả ----- */
  const score = useMemo(
    () => questions.reduce((s, qq, i) => s + (answers[i] === qq.correct_answer ? 1 : 0), 0),
    [questions, answers],
  );

  /* ================= Render ================= */
  if (!loaded) return <Spinner label="Đang chuẩn bị đề…" />;

  if (!total) {
    return (
      <div className="flex flex-1 flex-col items-center justify-center gap-3 px-8 py-16 text-center">
        <p className="text-lg font-bold">Chưa có câu hỏi nào</p>
        <p className="text-sm text-muted">{source === "wrong"
            ? user
              ? "Kho câu hay sai đang trống."
              : "Đăng nhập Google để lưu câu làm sai và ôn lại."
            : "Đề này chưa có dữ liệu."}</p>
        <Link href="/" className="rounded-xl bg-safety px-5 py-3 font-bold text-charcoal">
          Về trang chủ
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
  const lowTime = style === "timed" && remaining < 300;

  return (
    <div ref={scrollRef} className={`flex flex-1 flex-col ${furigana ? "" : "furi-off"}`}>
      {/* Thanh trạng thái */}
      <div className="sticky top-[calc(3.75rem+env(safe-area-inset-top))] z-20 border-b border-line bg-bg/95 px-4 py-2 backdrop-blur">
        <div className="flex items-center gap-2">
          <button onClick={exit} aria-label="Thoát" className="grid size-9 place-items-center rounded-lg bg-surface">
            <X className="size-5" />
          </button>
          <div className="min-w-0 flex-1">
            <p className="truncate text-xs text-muted">
              {phase === "review" ? "Xem lại · " : ""}
              {title}
            </p>
            <p className="text-sm font-bold">
              Câu {idx + 1}
              <span className="font-normal text-muted">/{total}</span>
            </p>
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
            Bạn đang làm dở bài này (câu {pending.idx + 1}/{pending.ids.length}, đã làm {Object.keys(pending.answers).length}).
          </span>
          <Link
            href={resumeHref(pending)}
            replace
            className="flex h-10 shrink-0 items-center rounded-xl bg-safety px-3 font-bold text-charcoal"
          >
            Tiếp tục
          </Link>
        </div>
      )}

      {phase === "doing" && <LoginNudge compact />}

      {/* Nội dung câu hỏi: trên cùng; đáp án dồn xuống nửa dưới */}
      <div className="flex min-h-[calc(100dvh-15rem)] flex-1 flex-col gap-4 px-4 pt-4 pb-4">
        {examSections && qSection && q.question_number === qSection.from && (
          <p className="rounded-xl border-l-4 border-warning bg-warning/10 px-3 py-2 text-sm font-semibold">
            {sectionGuide(qSection)}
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
                {q.category} · {subOf.get(String(q.id)) ?? categoryVi(q.category)}
              </span>
            )}
          </div>
          <RichText as="div" jp text={q.question_ja} className="text-[17px] font-medium" />
          <QuestionImage url={q.image_url} />
          {vi && q.question_vi && (
            <p className="mt-3 rounded-xl border-l-4 border-safety bg-safety/10 p-3 text-[15px] leading-relaxed">
              🇻🇳 <RichText text={q.question_vi} />
            </p>
          )}
        </article>

        <div className="mt-auto grid grid-cols-1 gap-2.5" role="radiogroup" aria-label="Các đáp án">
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
                  <RichText jp text={opt.ja} className="block text-[15px]" />
                  {vi && optionViExtra(opt.ja, opt.vi) && (
                    <RichText text={optionViExtra(opt.ja, opt.vi)} className="mt-0.5 block text-sm leading-snug text-muted" />
                  )}
                </span>
              </button>
            );
          })}
        </div>

        {reveal && (
          <div
            ref={explainRef}
            className={`scroll-mb-44 rounded-2xl border-2 p-4 ${
              selected === q.correct_answer ? "border-ok/60 bg-ok/5" : "border-warning/60 bg-warning/5"
            }`}
          >
            <p className="mb-2 flex items-center gap-2 font-bold">
              {selected === undefined ? (
                <span className="text-muted">Chưa trả lời</span>
              ) : selected === q.correct_answer ? (
                <span className="text-ok">✓ Chính xác!</span>
              ) : (
                <span className="text-ng">✗ Chưa đúng</span>
              )}
              <span className="ml-auto text-sm font-semibold">
                Đáp án đúng: <span className="rounded bg-ok px-1.5 py-0.5 text-white">{q.correct_answer}</span>
              </span>
            </p>
            <p className="mb-1 flex items-center gap-1.5 text-sm font-bold text-safety-deep dark:text-safety">
              <Lightbulb className="size-4" /> Giải thích
            </p>
            {q.explanation_vi ? (
              <RichText as="div" text={q.explanation_vi} className="text-[15px] leading-relaxed" />
            ) : (
              <p className="text-[15px] text-muted">Chưa có giải thích cho câu này.</p>
            )}
          </div>
        )}
      </div>

      {/* Thanh thao tác dính đáy — vùng ngón cái */}
      <div data-quiz-nav className="fixed inset-x-0 bottom-0 z-30 border-t border-line bg-bg/95 pb-[calc(0.5rem+env(safe-area-inset-bottom))] backdrop-blur">
        <div className="mx-auto max-w-xl px-4 pt-2">
          <div className="mb-2 flex items-center gap-2">
            <Switch label="Furigana" sub="ふりがな" on={furigana} onChange={setFurigana} />
            <Switch label="Tiếng Việt" icon={<Languages className="size-3.5" />} on={vi} onChange={setVi} />
            {(style === "timed" || phase === "review") && (
              <button
                type="button"
                onClick={() => setShowGrid(true)}
                aria-label="Danh sách câu"
                className="ml-auto grid size-9 place-items-center rounded-lg border border-line bg-card"
              >
                <Grid3x3 className="size-4" />
              </button>
            )}
          </div>
          <div className="flex gap-2">
            <button
              type="button"
              onClick={() => goTo(idx - 1)}
              disabled={idx === 0}
              aria-label="Câu trước"
              className="grid h-14 w-14 shrink-0 place-items-center rounded-2xl border border-line bg-card disabled:opacity-40"
            >
              <ChevronLeft className="size-6" />
            </button>
            {phase === "review" ? (
              isLast ? (
                <MainBtn onClick={() => setPhase("result")} icon={<Trophy className="size-5" />}>
                  Về kết quả
                </MainBtn>
              ) : (
                <MainBtn onClick={() => goTo(idx + 1)} icon={<ChevronRight className="size-5" />}>
                  Câu tiếp
                </MainBtn>
              )
            ) : style === "practice" ? (
              isLast ? (
                <MainBtn onClick={submit} disabled={selected === undefined} icon={<Flag className="size-5" />}>
                  Xem kết quả
                </MainBtn>
              ) : (
                <MainBtn onClick={() => goTo(idx + 1)} muted={selected === undefined} icon={<ChevronRight className="size-5" />}>
                  {selected === undefined ? "Bỏ qua" : "Câu tiếp"}
                </MainBtn>
              )
            ) : (
              <>
                {!isLast && (
                  <MainBtn onClick={() => goTo(idx + 1)} icon={<ChevronRight className="size-5" />}>
                    Câu tiếp
                  </MainBtn>
                )}
                <button
                  type="button"
                  onClick={() => {
                    const left = total - answeredCount;
                    if (confirm(left ? `Còn ${left} câu chưa làm. Nộp bài?` : "Nộp bài và chấm điểm?")) submit();
                  }}
                  className={`flex h-14 items-center justify-center gap-2 rounded-2xl bg-warning px-4 font-bold text-white active:scale-[0.98] ${
                    isLast ? "flex-1 text-lg" : ""
                  }`}
                >
                  <Send className="size-5" /> Nộp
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
          sections={examSections}
          onPick={goTo}
          onClose={() => setShowGrid(false)}
        />
      )}
    </div>
  );
}

/* ---------------- Thành phần phụ ---------------- */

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
  sections,
  onPick,
  onClose,
}: {
  total: number;
  current: number;
  answers: Record<number, number>;
  questions: Question[];
  review: boolean;
  /** Làm theo một đề: chia bảng theo nhóm 必須/選択, đếm số câu đã làm mỗi nhóm. */
  sections?: ExamSection[] | null;
  onPick: (i: number) => void;
  onClose: () => void;
}) {
  const cell = (i: number) => {
    const a = answers[i];
    let cls = "border-line bg-surface";
    if (review) cls = a === questions[i].correct_answer ? "border-ok bg-ok text-white" : "border-ng bg-ng/80 text-white";
    else if (a !== undefined) cls = "border-safety bg-safety text-charcoal";
    return (
      <button
        key={i}
        onClick={() => onPick(i)}
        className={`h-11 rounded-xl border-2 text-sm font-bold ${cls} ${i === current ? "ring-2 ring-warning ring-offset-2 ring-offset-card" : ""}`}
      >
        {sections ? (questions[i].question_number ?? i + 1) : i + 1}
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
    <div className="fixed inset-0 z-50 flex items-end justify-center" role="dialog" aria-modal="true">
      <button className="absolute inset-0 bg-black/50" aria-label="Đóng" onClick={onClose} />
      <div className="animate-sheet relative max-h-[75dvh] w-full max-w-xl overflow-y-auto rounded-t-3xl border-t-4 border-safety bg-card p-5 pb-[calc(1.25rem+env(safe-area-inset-bottom))]">
        <div className="mb-3 flex items-center justify-between">
          <h2 className="font-bold">Danh sách câu</h2>
          <span className="text-sm text-muted">
            Đã làm {Object.keys(answers).length}/{total}
          </span>
        </div>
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
                  {over ? `Làm quá: ${done}/${need} — bị trừ điểm` : `Đã làm ${done}/${need}`}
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

function ResultView({
  title,
  style,
  questions,
  answers,
  score,
  onReview,
  onRetry,
}: {
  title: string;
  style: QuizStyle;
  questions: Question[];
  answers: Record<number, number>;
  score: number;
  onReview: (i: number) => void;
  onRetry: () => void;
}) {
  const total = questions.length;
  const pct = Math.round((score / total) * 100);
  const passed = score / total >= PASS_RATE;

  return (
    <div className="flex flex-col gap-4 px-4 py-5">
      <section
        className={`relative overflow-hidden rounded-3xl p-6 text-center shadow-lg ${
          passed ? "bg-safety text-charcoal" : "bg-charcoal text-white dark:ring-1 dark:ring-line"
        }`}
      >
        <div className="hazard-stripe absolute inset-x-0 top-0 h-2" />
        <Trophy className={`mx-auto mb-2 size-12 ${passed ? "" : "text-warning"}`} />
        <p className="text-sm font-semibold opacity-80">{title}</p>
        <p className="my-1 text-5xl font-extrabold tabular-nums">
          {score}
          <span className="text-2xl opacity-60">/{total}</span>
        </p>
        <p className="text-lg font-bold">
          {pct}% · {passed ? "ĐẠT 🎉" : "Chưa đạt — cố lên! 💪"}
        </p>
        <p className="mt-1 text-xs opacity-70">
          Mốc đỗ tham khảo: 60% số câu · Chế độ {style === "timed" ? "Thi thử bấm giờ" : "Luyện từng câu"}
        </p>
      </section>

      <div className="grid grid-cols-2 gap-2">
        <button
          onClick={onRetry}
          className="flex h-14 items-center justify-center gap-2 rounded-2xl border border-line bg-card font-bold active:scale-[0.98]"
        >
          <RotateCcw className="size-5" /> Làm lại
        </button>
        <Link href="/" className="flex h-14 items-center justify-center rounded-2xl bg-safety font-bold text-charcoal active:scale-[0.98]">
          Trang chủ
        </Link>
      </div>

      <LoginNudge />

      <h2 className="mt-2 text-sm font-bold tracking-wider text-muted uppercase">Xem lại từng câu</h2>
      <ul className="grid grid-cols-1 gap-2 pb-8">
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
                    Câu {i + 1} · Bạn chọn {a ?? "—"} · Đáp án {qq.correct_answer}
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
