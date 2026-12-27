"use client";

import { AlertTriangle, Check, MessageSquareWarning, Send, X } from "lucide-react";
import { useEffect, useState, useSyncExternalStore } from "react";
import { type Lang, useLang } from "@/lib/i18n";
import { isReported, REPORT_KINDS, REPORT_NOTE_MAX, type ReportKind, sendReport, subscribeReported } from "@/lib/reports";
import type { Id } from "@/lib/types";

/** Nút "Báo lỗi câu này" ở cuối khung giải thích + bảng chọn loại lỗi. Dùng `key={q.id}` để mỗi câu có bản nháp riêng. */
export function ReportButton({ questionId, shownLang }: { questionId: Id; shownLang: Lang }) {
  const { t } = useLang();
  const stored = useSyncExternalStore(subscribeReported, () => isReported(questionId), () => false);
  const [open, setOpen] = useState(false);
  const [kind, setKind] = useState<ReportKind | null>(null);
  const [note, setNote] = useState("");
  const [status, setStatus] = useState<"idle" | "sending" | "error" | "sent">("idle");
  const [errorCode, setErrorCode] = useState("");

  useEffect(() => {
    if (!open) return;
    const onKey = (e: KeyboardEvent) => e.key === "Escape" && setOpen(false);
    window.addEventListener("keydown", onKey);
    return () => window.removeEventListener("keydown", onKey);
  }, [open]);

  if (stored || status === "sent") {
    return (
      <p role="status" className="mt-3 flex min-h-12 items-center gap-1.5 border-t border-line pt-2 text-sm text-muted">
        <Check className="size-4 shrink-0" /> {t("Đã báo lỗi câu này. Cảm ơn bạn!", "Reported. Thank you!")}
      </p>
    );
  }

  const label: Record<ReportKind, string> = {
    translation: t("Bản dịch", "Translation"),
    answer: t("Đáp án", "Answer"),
    furigana: "Furigana",
    image: t("Hình ảnh", "Image"),
    other: t("Khác", "Other"),
  };
  const needNote = kind === "other" && !note.trim();
  const sending = status === "sending";

  const submit = async () => {
    if (!kind || needNote || sending) return;
    setStatus("sending");
    const failed = await sendReport({ questionId, kind, note, lang: shownLang });
    setErrorCode(failed ?? "");
    setStatus(failed ? "error" : "sent");
    if (!failed) setOpen(false);
  };

  return (
    <div className="mt-3 border-t border-line pt-1">
      <button
        type="button"
        onClick={() => setOpen(true)}
        className="flex min-h-12 items-center gap-1.5 text-sm font-semibold text-muted active:scale-[0.98]"
      >
        <MessageSquareWarning className="size-4" /> {t("Báo lỗi câu này", "Report a problem")}
      </button>

      {open && (
        <div className="fixed inset-0 z-50 flex items-end justify-center pc:items-center" role="dialog" aria-modal="true" aria-labelledby="report-title">
          <button type="button" className="absolute inset-0 bg-black/50" aria-label={t("Đóng", "Close")} onClick={() => setOpen(false)} />
          <div className="animate-sheet relative max-h-[90dvh] w-full max-w-xl overflow-y-auto rounded-t-3xl pc:max-w-2xl pc:rounded-b-3xl border-t-4 border-safety bg-card p-5 pb-[calc(1.25rem+env(safe-area-inset-bottom))]">
            <div className="mb-3 flex items-center justify-between gap-3">
              <h2 id="report-title" className="text-lg font-bold">
                {t("Câu này sai ở đâu?", "What is wrong with this question?")}
              </h2>
              <button
                type="button"
                onClick={() => setOpen(false)}
                aria-label={t("Đóng", "Close")}
                className="grid size-12 shrink-0 place-items-center rounded-xl bg-surface"
              >
                <X className="size-5" />
              </button>
            </div>

            <div className="grid grid-cols-2 gap-2" role="group" aria-labelledby="report-title">
              {REPORT_KINDS.map((k) => (
                <button
                  key={k}
                  type="button"
                  aria-pressed={kind === k}
                  onClick={() => setKind(k)}
                  className={`min-h-12 rounded-xl border-2 px-3 text-sm font-semibold ${
                    kind === k ? "border-safety bg-safety/15" : "border-line bg-surface"
                  }`}
                >
                  {label[k]}
                </button>
              ))}
            </div>

            <label className="mt-4 block text-sm font-semibold" htmlFor="report-note">
              {kind === "other"
                ? t("Ghi chú (cần điền)", "Note (required)")
                : t("Ghi chú (không bắt buộc)", "Note (optional)")}
            </label>
            <textarea
              id="report-note"
              value={note}
              onChange={(e) => setNote(e.target.value)}
              maxLength={REPORT_NOTE_MAX}
              rows={3}
              placeholder={t("Ví dụ: ý (2) dịch sai chữ 路床", "Example: 路床 is mistranslated in (2)")}
              className="mt-1.5 block w-full resize-none rounded-xl border-2 border-line bg-surface p-3 text-base outline-none focus:border-safety"
            />
            <p className="mt-1 text-right text-xs text-muted tabular-nums">
              {note.length}/{REPORT_NOTE_MAX}
            </p>

            {status === "error" && (
              <p role="alert" className="mt-2 flex gap-2 rounded-xl bg-warning/10 p-3 text-sm font-semibold text-warning">
                <AlertTriangle className="mt-0.5 size-4 shrink-0" />
                <span>
                  {errorCode === "NETWORK"
                    ? t("Chưa gửi được. Kiểm tra mạng rồi thử lại nhé.", "Not sent. Check your connection and try again.")
                    : t("Chưa gửi được do lỗi máy chủ. Thử lại sau nhé.", "Not sent because of a server error. Please try again later.")}{" "}
                  <span className="font-normal">{t("Mã lỗi:", "Error code:")} {errorCode}</span>
                </span>
              </p>
            )}

            <button
              type="button"
              onClick={submit}
              disabled={!kind || needNote || sending}
              className="mt-3 flex h-14 w-full items-center justify-center gap-2 rounded-2xl bg-safety text-lg font-bold text-charcoal transition active:scale-[0.98] disabled:opacity-40"
            >
              <Send className="size-5" /> {sending ? t("Đang gửi…", "Sending…") : t("Gửi báo lỗi", "Send report")}
            </button>
          </div>
        </div>
      )}
    </div>
  );
}
