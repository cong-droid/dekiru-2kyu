@AGENTS.md

# Dekiru 2kyu — ghi nhớ dự án

App web (PWA, mobile-first) giúp kỹ sư / tokutei người Việt tại Nhật ôn thi
**2級土木施工管理技士 第一次検定**. Câu hỏi tiếng Nhật (có Furigana `<ruby>`),
bản dịch + giải thích tiếng Việt.

## Stack
- Next.js 16 (App Router, `src/`, TypeScript, `cacheComponents: true`) — đọc
  `node_modules/next/dist/docs/` trước khi dùng API mới (xem AGENTS.md).
- Tailwind CSS v4 (cấu hình trong `src/app/globals.css`, không có tailwind.config).
- `@supabase/supabase-js` (gọi thẳng từ client bằng anon/publishable key), `lucide-react` cho icon.
- Biến môi trường trong `.env.local`: `NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_ANON_KEY`.
  `.env.local` KHÔNG lên GitHub → trên Vercel phải khai báo 2 biến này (Production + Preview) rồi **Redeploy**
  (biến `NEXT_PUBLIC_*` được nhúng lúc build). Thiếu/sai biến: `src/lib/supabase.ts` báo `supabaseConfigError`,
  app chạy bằng dữ liệu mẫu + banner, không được để lỗi Supabase làm sập layout (đã có `error.tsx` / `global-error.tsx`).

## Kiến trúc
- Toàn bộ dữ liệu lấy phía client (`"use client"`), không có API route riêng.
  Trang dùng `useSearchParams` phải được bọc `<Suspense>` trong `page.tsx` (yêu cầu của cacheComponents).
  Không gọi `Math.random()` / `Date.now()` / `localStorage` trong lúc render — chỉ trong effect / handler.
- `src/lib/supabase.ts` — client Supabase duy nhất (singleton).
- `src/lib/data.ts` — mọi truy vấn đề/câu hỏi + `normalizeQuestion()` chuẩn hoá dữ liệu
  (options có thể là mảng chuỗi, mảng object `{ja, vi}`, hoặc chuỗi JSON; `correct_answer` trong DB là chỉ số mảng
  **đánh số từ 0** → app đổi sang số thứ tự từ 1; `user_progress.selected_answer` cũng lưu từ 0).
  Nếu Supabase lỗi/trống → dùng `src/lib/sampleData.ts` (5 câu mẫu, có banner báo "dữ liệu mẫu").
- `src/lib/progress.ts` — tiến độ: **chỉ lưu khi đã đăng nhập** — bảng `user_progress` (select → update/insert,
  không phụ thuộc unique index) + bản đệm localStorage. Khách làm bài được nhưng không lưu gì (tiến độ, kho câu sai,
  mục tiêu ngày `daily.ts`, bài làm dở `resume.ts`); giao diện hiện `<LoginNudge>` thay cho lịch sử.
  `src/lib/localStore.ts` (`syncLocalOwner`, gọi trong `AuthProvider`): bản đệm trên máy thuộc về đúng tài khoản đang
  đăng nhập — khách / đăng xuất / đổi tài khoản → xoá. Thêm khoá localStorage mới chứa dữ liệu người dùng → thêm vào `HISTORY_KEYS`.
- `src/lib/bookmarks.ts` — câu đã lưu ⭐ (bảng `bookmarks`, bản đệm `dekiru.bookmarks.v1`, thao tác chưa gửi được nằm ở
  `dekiru.bookmarks.pending.v1` và gửi lại ở lần `loadBookmarks` sau). Nút ⭐ trong `QuizClient`, thẻ "Câu đã lưu" ở trang chủ.
- `src/lib/attempts.ts` + `<ExamHistory>` — lịch sử điểm thi thử trọn đề (chỉ `source=exam` + `style=timed`, đã đăng nhập, làm ≥ 1 câu; bảng `exam_attempts`,
  chỉ select/insert, `id` do app tạo). Bản đệm `dekiru.attempts.v1`, lần chưa gửi được có `sent: false` và gửi lại ở `syncAttempts`. Biểu đồ ở màn kết quả + bảng chọn chế độ của `/exams`.
- `src/lib/reports.ts` + `<ReportButton>` — báo lỗi câu hỏi ở cuối khung giải thích (bảng `reports`, khách cũng gửi được, app chỉ có quyền insert,
  `user_id` do DB tự điền; mỗi máy 1 lần / câu qua `dekiru.reported`). Đọc báo cáo trong Supabase: `select * from report_list`.
- **Ghi Supabase: `upsert` cần quyền + policy UPDATE.** Bảng chỉ cấp insert/delete (như `bookmarks`) → dùng `insert`
  (lỗi `23505` = đã có) / `delete`, không dùng `upsert` (bị từ chối âm thầm). Bảng mới: ghi quyền đúng với lệnh app dùng.
- `src/lib/i18n.ts` — ngôn ngữ giao diện Việt (mặc định) / Anh, lưu `dekiru.lang`, nút EN/VI ở header (`LangToggle`).
  Chữ giao diện LUÔN viết theo cặp tại chỗ: `const { lang, t } = useLang(); t("Trang chủ", "Home")`; ngoài component dùng `tr(vi, en)`;
  số nhiều `plural(n, "question")`. Không lưu chữ đã dịch vào state (tên bài: `quizTitle` trong `resume.ts`, tên đề: `examTitle`).
  Nội dung câu tiếng Anh: `fetchEnglishTexts` đọc cột `questions.question_en`, `options_en` (jsonb mảng chuỗi), `explanation_en`
  → câu thiếu bản Anh hiện tiếng Việt kèm ghi chú.
  Bản dịch viết ở `scripts/data/<đề>/en_*.json` (`no`, `question_en`, `options_en`, `explanation_en`), rồi `python scripts/export_en_sql.py --exam R8-1`
  đối chiếu với DB (chỉ đọc) → `supabase/<đề>_en.sql` (tự thêm 3 cột) để chạy tay. Đã dịch + xuất SQL: cả 8 đề R5-1 → R8-2. Từ vựng dùng chung ở `scripts/data/en_glossary.json`. Giải thích mở đầu bằng số đáp án,
  cuối là `Vocabulary:` cùng các từ với bản Việt; lựa chọn sai dịch đúng như đề, không tự sửa.
- `src/components/ShareButton.tsx` — nút chia sẻ (Web Share API → chép link), **đã bỏ khỏi header** vì web chỉ dành cho nhóm học riêng, không gửi link ra ngoài; Open Graph khai báo trong `layout.tsx`.
- `src/components/AuthProvider.tsx` — context session Supabase, đăng nhập Google OAuth
  (`redirectTo = window.location.origin`), upsert `profiles` sau khi đăng nhập.
- Mọi nội dung câu hỏi / đáp án / bản dịch / giải thích PHẢI render qua `<RichText>` (`src/components/RichText.tsx`):
  hỗ trợ cùng lúc `<ruby>`, KaTeX `$...$` / `$$...$$`, chuẩn hoá NFC, `\n` dạng chữ → xuống dòng, `\\frac` → `\frac`
  (logic ở `src/lib/richText.ts`; xem trước dạng chữ thuần dùng `toPlainText`). CSS KaTeX import trong `layout.tsx`.
- `src/lib/sanitize.ts` — HTML câu hỏi chỉ cho phép `ruby rt rp br b strong i em u sub sup span`, bỏ mọi attribute.
- Ảnh: `<QuestionImage>` — `image_url` là URL đầy đủ hoặc chỉ tên file (vd `R8_1_Q1.webp`) ghép với
  `NEXT_PUBLIC_IMAGE_BASE_URL` (mặc định `/images` = `public/images/`). Rỗng/lỗi tải → không render khung ảnh.
- Hình đề thi: `scripts/extract_figures.py --exam R8-1 [--upload]` (Python venv `scripts/.venv`, PyMuPDF) crop hình
  từ PDF trong `2KYU ĐỀ THI/` → `scripts/output/<đề>/qNN.png` → bucket public `question-images/<đề>/` →
  ghi URL public đầy đủ vào `questions.image_url` (cần `service_role` có quyền, xem `supabase/setup.sql`).
- Nạp câu hỏi: `scripts/parse_exam.py --exam R8-1 [--from N --to M] [--plain]` đọc PDF đề + đáp án → `scripts/output/<đề>/draft.json` (ruby từng Kanji, `<strong>` từ khoá hỏi, `［　］`, đáp án 0-based). Nội dung tiếng Việt viết tay ở `scripts/data/<đề>/batch_*.json` (`question_vi`, `options_vi`, `explanation_vi`, tuỳ chọn `replace`/`cols`/ghi đè ja), rồi `scripts/push_questions.py --exam R8-1 <batch.json> [--dry]` kiểm tra + UPDATE/INSERT theo `exam_id` + `question_number`,
  hoặc `scripts/export_sql.py --exam R8-2 <batch.json…>` cùng bộ kiểm tra → xuất `supabase/<đề>_qNN_MM.sql` (tạo đề nếu chưa có,
  chỉ INSERT câu chưa có; `--all` gộp mọi lô → `supabase/<đề>_all.sql`) để chạy tay trong SQL Editor. Mã đề: `R<năm>-1` = 前期, `R<năm>-2` = 後期 (`EXAM_PDFS` trong
  `extract_figures.py`). Đáp án chỉ lấy bảng 種別：土木 (PDF 後期 có thêm 鋼構造物塗装 / 薬液注入). Lô 10 câu / lần.
  Quy trình đầy đủ cho một đề mới + mẫu lời dặn cho phiên làm lô: `scripts/QUY_TRINH.md`. Sau khi chạy SQL:
  `scripts/verify_db.py --exam <đề>` (chỉ đọc) so DB với file lô + 正答肢 + ảnh. Trước khi đưa SQL:
  `scripts/check_exam.py --exam <đề>` (offline: đủ câu, 正答肢, rác, Furigana, SQL khớp file lô).
- PWA: `src/app/manifest.json`, icon trong `public/icons/` (tạo bằng `node scripts/generate-icons.mjs`),
  service worker `public/sw.js` (chỉ đăng ký ở production).

## Routes
| Route | Nội dung |
|---|---|
| `/` | 4 chế độ: Theo Năm/Kỳ thi · Theo Chuyên đề · Nhanh 10 câu · Kho câu hay sai |
| `/exams` | Danh sách đề (nhóm theo `year_label`) → bottom sheet chọn "Luyện từng câu" / "Thi thử bấm giờ" |
| `/topics` | 4 chuyên đề (土木一般, 専門土木, 法規, 施工管理) → chọn chế độ |
| `/wrong` | Kho câu hay sai (sắp theo số lần sai) |
| `/quiz?source=exam&id=…&style=practice\|timed` · `source=topic&cat=…` · `source=random` · `source=wrong` · `source=bookmark` | Màn hình làm bài |
| `/copyright` | Về bản quyền: nguồn đề, điều kiện sử dụng, liên hệ gỡ nội dung (link ở footer). Chỉ ghi điều đúng thực tế; thêm quảng cáo / thu phí thì phải sửa trang này |

## Supabase — 4 bảng gốc (đã có sẵn, KHÔNG đổi tên cột)
- `exams`: `id`, `title`, `year_label`, `total_questions`, `time_limit_minutes`, `order_index`, `grade`, `exam_stage`, `is_free`, `created_at`
- `questions`: `id`, `exam_id` → exams.id, `question_number`, `category` (土木一般 / 専門土木 / 法規 / 施工管理),
  `question_ja` (HTML, có `<ruby>` + KaTeX `$…$`), `question_vi`, `options` (jsonb `[{ja, vi}]`), `correct_answer` (0-based),
  `explanation_vi`, `image_url` (URL public Storage hoặc tên file), `created_at`
- `user_progress`: `id`, `user_id` → auth.users.id, `question_id`, `selected_answer`, `is_correct`,
  `wrong_count`, `mode` (`practice` | `timed`), `updated_at`
- `profiles`: `id` (= auth.users.id), `email`, `full_name`, `created_at`
- Bảng / cột thêm sau (mỗi cái một file SQL chạy tay, app vẫn chạy khi chưa chạy): `spaced_review.sql`, `daily_activity.sql`,
  `subcategory.sql`, `bookmarks.sql` (`user_id`, `question_id`, `created_at`; quyền select/insert/delete),
  `reports.sql` (`question_id`, `user_id`, `kind`, `note`, `lang`, `created_at`; chỉ insert),
  `exam_attempts.sql` (`id`, `user_id`, `exam_id`, `score`, `max_score`, `pass_mark`, `sections` jsonb, `duration_sec`, `taken_at`; select/insert).
- Quyền + RLS: `supabase/setup.sql` (anon đọc exams/questions; user chỉ đọc/ghi progress & profile của mình).

## Quy tắc giao diện
- Font: Be Vietnam Pro (subset vietnamese, `--font-ui`) → Noto Sans JP (`--font-jp`) → font hệ thống; khai báo trong `layout.tsx` + `--font-sans` ở `globals.css`.
- Phong cách "công trường": Vàng bảo hộ `#F59E0B` (primary), Cam cảnh báo `#EA580C` (accent/nguy hiểm),
  nền Than `#111827` (dark) / `#F9FAFB` (light). Dùng token Tailwind đã khai báo trong `globals.css`:
  `bg-safety`, `text-warning`, `bg-charcoal`, `bg-surface`, `bg-card`, `border-line`, `text-muted`…
  Không hard-code màu khác; xanh lá/đỏ chỉ dùng cho đúng/sai.
- Dark mode theo class `.dark` trên `<html>` (custom variant `dark:`), lưu `localStorage.theme`,
  script chống nháy trong `layout.tsx`. Nút đổi Sáng/Tối ở góc trên bên phải header.
- Mobile-first: thiết kế cho 360–430px trước; kiểu Điện thoại giới hạn nội dung `max-w-xl` trên màn hình lớn.
- Hai kiểu hiển thị, đổi bằng `ViewToggle` ở header, nhớ ở `dekiru.view` (`phone` | `pc`): **Điện thoại** (một cột dọc) và
  **Máy tính** (rộng hết màn hình, mặc định khi cửa sổ ≥ 56rem). Hẹp hơn 56rem thì luôn là kiểu Điện thoại và ẩn nút.
- Kiểu Máy tính viết bằng biến thể `pc:` (khai báo trong `globals.css`), không dùng `md:` / `lg:` để dàn trang. Class không có `pc:`
  là giao diện điện thoại. Chọn Điện thoại → `<html>` có class `phone-view`, script trong `layout.tsx` đặt lại trước khi vẽ trang.
- Sửa màn hình nào thì xem lại cả hai kiểu.
- Màn hình làm bài: thao tác chính (đáp án, Trước/Sau, nộp bài) nằm ở nửa dưới, vùng chạm ≥ 48px,
  thanh điều hướng dính đáy có `pb-[env(safe-area-inset-bottom)]`.
- Phím tắt màn làm bài (`QuizClient`): 1–4 chọn, ←/→ chuyển câu, Enter = xem giải thích rồi sang câu sau; tự tắt khi đang gõ chữ hoặc có `[role=dialog]` mở
  (bảng mới phải có `role="dialog"`). Không nộp bài thi thử bằng phím. Gợi ý phím chỉ hiện trên máy có chuột.
- Văn bản giao diện có đủ tiếng Việt + tiếng Anh (`t(vi, en)`); nội dung đề giữ tiếng Nhật. Hoạ tiết sọc vàng-đen (`.hazard-stripe`) dùng tiết chế.
- Không bắt đăng nhập để làm bài, nhưng chỉ người đăng nhập mới được lưu lịch sử; nút "Đăng nhập bằng Google" ở header.
