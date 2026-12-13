-- =====================================================================
-- Dekiru 2kyu — quyền truy cập & RLS cho 4 bảng đã có sẵn
-- Chạy 1 lần trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn.
-- (Không tạo/đổi cột: schema hiện tại được giữ nguyên.)
-- =====================================================================

-- 1) Đề thi & câu hỏi: ai cũng đọc được (kể cả khách chưa đăng nhập)
grant select on public.exams     to anon, authenticated;
grant select on public.questions to anon, authenticated;

alter table public.exams     enable row level security;
alter table public.questions enable row level security;

drop policy if exists "exams_read_all" on public.exams;
create policy "exams_read_all" on public.exams for select using (true);

drop policy if exists "questions_read_all" on public.questions;
create policy "questions_read_all" on public.questions for select using (true);

-- 2) Tiến độ: mỗi người chỉ đọc/ghi dòng của chính mình
grant select, insert, update, delete on public.user_progress to authenticated;
grant usage on all sequences in schema public to authenticated;

alter table public.user_progress enable row level security;

drop policy if exists "progress_select_own" on public.user_progress;
create policy "progress_select_own" on public.user_progress
  for select to authenticated using (auth.uid() = user_id);

drop policy if exists "progress_insert_own" on public.user_progress;
create policy "progress_insert_own" on public.user_progress
  for insert to authenticated with check (auth.uid() = user_id);

drop policy if exists "progress_update_own" on public.user_progress;
create policy "progress_update_own" on public.user_progress
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "progress_delete_own" on public.user_progress;
create policy "progress_delete_own" on public.user_progress
  for delete to authenticated using (auth.uid() = user_id);

-- Khuyến nghị: 1 dòng / (user, câu hỏi). Lệnh này lỗi nếu đang có dòng trùng — khi đó xoá trùng trước.
create unique index if not exists user_progress_user_question_uidx
  on public.user_progress (user_id, question_id);

-- 3) Hồ sơ: id = auth.users.id
grant select, insert, update on public.profiles to authenticated;

alter table public.profiles enable row level security;

drop policy if exists "profiles_select_own" on public.profiles;
create policy "profiles_select_own" on public.profiles
  for select to authenticated using (auth.uid() = id);

drop policy if exists "profiles_insert_own" on public.profiles;
create policy "profiles_insert_own" on public.profiles
  for insert to authenticated with check (auth.uid() = id);

drop policy if exists "profiles_update_own" on public.profiles;
create policy "profiles_update_own" on public.profiles
  for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);

-- 4) Script quản trị (scripts/extract_figures.py) dùng service_role: cần quyền đọc đề và cập nhật image_url
grant select on public.exams to service_role;
grant select, insert, update on public.questions to service_role;
-- scripts/push_questions.py thêm câu mới → cần dùng sequence id
grant usage, select on sequence public.questions_id_seq to service_role;
