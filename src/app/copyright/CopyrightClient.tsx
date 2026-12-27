"use client";

import { Ban, BookOpen, Info, Mail, PenLine, TriangleAlert } from "lucide-react";
import type { ReactNode } from "react";
import { PageTitle } from "@/components/ui";
import { useLang } from "@/lib/i18n";

/**
 * Trang "Về bản quyền". Chỉ viết điều đúng sự thật: không ghi "đã được cho phép" khi chưa có giấy phép,
 * không nhận đề thi là của mình. Nếu sau này có quảng cáo / thu phí / nhận tài trợ thì phải sửa mục đầu.
 */
export function CopyrightClient() {
  const { t } = useLang();
  return (
    <>
      <PageTitle title={t("Về bản quyền", "Copyright")} subtitle={t("Nguồn đề và điều kiện sử dụng", "Sources and terms of use")} />
      <div className="flex flex-col gap-3 px-4 pt-2 pb-8 pc:grid pc:grid-cols-2 pc:items-start">
        <Card icon={<Info className="size-5" />} title={t("Trang web này là gì?", "What is this site?")}>
          <p>
            {t(
              "Dekiru 2kyu do một cá nhân làm để tự học và ôn thi cùng một nhóm học riêng tư. Trang miễn phí, không bán đề, không thu phí, không đặt quảng cáo.",
              "Dekiru 2kyu is made by an individual for self-study and for one private study group. It is free: no exam papers for sale, no fees, no ads.",
            )}
          </p>
          <p>
            {t(
              "Đây không phải trang chính thức, không liên kết và không được bảo trợ bởi đơn vị tổ chức kỳ thi.",
              "This is not an official site. It is not affiliated with or endorsed by the exam organiser.",
            )}
          </p>
        </Card>

        <Card icon={<BookOpen className="size-5" />} title={t("Nguồn đề và quyền tác giả", "Sources and ownership")}>
          <p>
            {t("Đề, hình vẽ và đáp án lấy từ kỳ thi ", "Questions, figures and answer keys come from the ")}
            <span lang="ja">2級土木施工管理技術検定 第一次検定</span>
            {t(" (Reiwa 5–8), do ", " (Reiwa 5–8), published by ")}
            <a href="https://www.jctc.jp/mondai/" target="_blank" rel="noopener noreferrer" lang="ja" className="font-semibold text-fg underline underline-offset-2">
              一般財団法人 全国建設研修センター
            </a>
            {t(" công bố.", ".")}
          </p>
          <p>
            {t(
              "Quyền đối với đề thi thuộc về đơn vị trên hoặc chủ sở hữu tương ứng. Trang này không nhận đề thi là của mình.",
              "Rights in the exam material belong to that organisation or the respective owners. This site claims no ownership of it.",
            )}
          </p>
        </Card>

        <Card icon={<PenLine className="size-5" />} title={t("Phần do trang này biên soạn", "What this site added")}>
          <p>
            {t(
              "Bản dịch tiếng Việt / Anh, lời giải thích, cách trình bày và phần mềm do trang này thực hiện. Bản dịch không chính thức và có thể có sai sót; hãy đối chiếu với đề gốc tiếng Nhật.",
              "The Vietnamese and English translations, explanations, layout and software were made for this site. The translations are unofficial and may contain errors; please check them against the Japanese original.",
            )}
          </p>
        </Card>

        <Card icon={<Ban className="size-5" />} title={t("Điều kiện sử dụng", "Terms of use")}>
          <p>{t("Trang chỉ dành cho thành viên nhóm học Dekiru 2kyu. Nếu bạn không thuộc nhóm, xin không sử dụng. Thành viên không được:", "This site is only for members of the Dekiru 2kyu study group. If you are not a member, please do not use it. Members must not:")}</p>
          <ul className="list-disc space-y-1 pl-5">
            <li>{t("Gửi đường link hoặc nội dung cho người ngoài nhóm.", "Send the link or any content to people outside the group.")}</li>
            <li>{t("Bán hoặc dùng nội dung cho mục đích thương mại.", "Sell the content or use it commercially.")}</li>
            <li>{t("Sao chép hàng loạt, đăng lại hoặc phát tán câu hỏi, hình, bản dịch, lời giải.", "Bulk-copy, repost or redistribute questions, figures, translations or explanations.")}</li>
            <li>{t("Dùng công cụ tự động để tải nội dung về.", "Use automated tools to download the content.")}</li>
          </ul>
          <p>
            {t(
              "Trang này không có quyền cấp phép sử dụng đề thi. Muốn dùng lại đề, hãy hỏi trực tiếp chủ sở hữu.",
              "This site cannot license the exam material. To reuse it, please ask the rights holder directly.",
            )}
          </p>
        </Card>

        <Card wide icon={<TriangleAlert className="size-5" />} title={t("Miễn trừ trách nhiệm", "Disclaimer")}>
          <p>
            {t(
              "Đáp án, bản dịch và lời giải thích có thể sai hoặc không còn đúng với luật, tiêu chuẩn hiện hành. Hãy tự đối chiếu với đề gốc và tài liệu chính thức. Lịch thi, hồ sơ và điều kiện dự thi luôn theo thông báo của đơn vị tổ chức.",
              "Answers, translations and explanations may contain errors or be out of date with current laws and standards. Please check them against the original papers and official materials. For exam dates, applications and eligibility, always follow the organiser's announcements.",
            )}
          </p>
          <p>
            {t(
              "Trang không bảo đảm kết quả thi và không chịu trách nhiệm về thiệt hại phát sinh từ việc sử dụng nội dung, trong phạm vi pháp luật cho phép.",
              "This site does not guarantee exam results and, to the extent permitted by law, accepts no liability for any loss arising from use of its content.",
            )}
          </p>
        </Card>

        <Card wide icon={<Mail className="size-5" />} title={t("Yêu cầu sửa hoặc gỡ nội dung", "Correction and removal requests")}>
          <p>
            {t(
              "Nếu bạn là chủ sở hữu quyền hoặc người đại diện và thấy nội dung không phù hợp, hãy nhắn cho mình kèm tên đề, số câu và lý do. Mình sẽ kiểm tra và sửa hoặc gỡ sớm nhất có thể.",
              "If you hold the rights, or represent the holder, and object to any content, send a message with the exam, question number and reason. It will be checked and corrected or removed as soon as possible.",
            )}
          </p>
          <div lang="ja" className="space-y-2 rounded-xl bg-surface p-3">
            <p className="font-bold text-fg">権利者の方へ</p>
            <p>
              当サイトは、個人が運営する、学習グループのメンバー向けの無料の非公式学習サイトです。試験問題の権利は、一般財団法人 全国建設研修センターまたは各権利者に帰属します。掲載内容に問題がある場合は、下記までご連絡ください。確認のうえ、速やかに修正または削除いたします。
            </p>
          </div>
          <a
            href="https://www.facebook.com/congkysu"
            target="_blank"
            rel="noopener noreferrer"
            className="flex min-h-12 flex-wrap items-center justify-center gap-x-2 rounded-xl py-2 bg-safety px-4 font-bold text-charcoal active:scale-[0.98]"
          >
            <span>{t("Liên hệ qua Facebook", "Contact via Facebook")}</span>
            <span lang="ja">（お問い合わせ）</span>
          </a>
        </Card>
      </div>
    </>
  );
}

function Card({ icon, title, wide, children }: { icon: ReactNode; title: string; wide?: boolean; children: ReactNode }) {
  return (
    <section className={`rounded-2xl border border-line bg-card p-4 shadow-sm ${wide ? "pc:col-span-2" : ""}`}>
      <h2 className="mb-2 flex items-center gap-2 font-bold">
        <span className="text-safety-deep dark:text-safety">{icon}</span> {title}
      </h2>
      <div className="space-y-2 text-[15px] leading-relaxed text-muted">{children}</div>
    </section>
  );
}
