-- Ôn câu sai lặp lại ngắt quãng (IMPROVEMENTS Mục 7).
-- Chạy 1 lần trong Supabase SQL Editor. Không đổi cột cũ; chạy lại nhiều lần vẫn an toàn.
--
-- Quy tắc (app tính phía client, src/lib/progress.ts):
--   làm sai             → streak_correct = 0, next_review_at = bây giờ + 1 ngày
--   đúng lần 1 khi đến hạn → streak_correct = 1, next_review_at = bây giờ + 3 ngày
--   đúng lần 2 khi đến hạn → streak_correct = 2, next_review_at = null → rời Kho câu sai
-- next_review_at = null với câu còn trong kho nghĩa là "đến hạn ngay" (dữ liệu cũ).

alter table public.user_progress
  add column if not exists next_review_at timestamptz,
  add column if not exists streak_correct integer not null default 0;

-- Dữ liệu cũ: câu đã từng sai nhưng lần gần nhất làm đúng → coi như đã rời kho (giống hành vi trước đây).
update public.user_progress
   set streak_correct = 2
 where wrong_count > 0 and is_correct = true and streak_correct = 0 and next_review_at is null;

-- Cho PostgREST nhận cột mới ngay.
notify pgrst, 'reload schema';
