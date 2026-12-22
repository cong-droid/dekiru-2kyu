-- Đánh dấu câu ⭐ (IMPROVEMENTS Mục 17).
-- Chạy 1 lần trong Supabase SQL Editor. Bảng mới, không đụng bảng cũ; chạy lại nhiều lần vẫn an toàn.
--
-- Mỗi dòng = 1 người × 1 câu đã lưu. Bỏ lưu = xoá dòng.
-- App (src/lib/bookmarks.ts) ghi ngay khi bấm ⭐; chưa chạy file này thì câu đã lưu chỉ nằm trên máy.

-- question_id lấy đúng kiểu của questions.id (uuid hoặc bigint) để làm khoá ngoại.
do $$
declare
  qtype text;
begin
  select format_type(a.atttypid, a.atttypmod) into qtype
  from pg_attribute a
  where a.attrelid = 'public.questions'::regclass and a.attname = 'id';

  execute format($f$
    create table if not exists public.bookmarks (
      user_id     uuid        not null references auth.users (id) on delete cascade,
      question_id %s          not null references public.questions (id) on delete cascade,
      created_at  timestamptz not null default now(),
      primary key (user_id, question_id)
    )$f$, qtype);
end $$;

alter table public.bookmarks enable row level security;

grant select, insert, delete on public.bookmarks to authenticated;

drop policy if exists "bookmarks_select_own" on public.bookmarks;
create policy "bookmarks_select_own" on public.bookmarks
  for select to authenticated using (auth.uid() = user_id);

drop policy if exists "bookmarks_insert_own" on public.bookmarks;
create policy "bookmarks_insert_own" on public.bookmarks
  for insert to authenticated with check (auth.uid() = user_id);

drop policy if exists "bookmarks_delete_own" on public.bookmarks;
create policy "bookmarks_delete_own" on public.bookmarks
  for delete to authenticated using (auth.uid() = user_id);

-- Cho PostgREST nhận bảng mới ngay.
notify pgrst, 'reload schema';
