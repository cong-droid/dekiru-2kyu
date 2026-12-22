-- Lịch sử điểm thi thử (IMPROVEMENTS Mục 19).
-- Chạy 1 lần trong Supabase SQL Editor. Bảng mới, không đụng bảng cũ; chạy lại nhiều lần vẫn an toàn.
--
-- Mỗi dòng = 1 lần nộp bài thi thử trọn một đề, chấm như thi thật (src/lib/examSections.ts).
-- App (src/lib/attempts.ts) chỉ đọc và thêm; chưa chạy file này thì điểm nằm tạm trên máy và gửi lại sau.
-- `id` do app tạo để gửi lại không bị trùng.

-- exam_id lấy đúng kiểu của exams.id (uuid hoặc bigint) để làm khoá ngoại.
do $$
declare
  etype text;
begin
  select format_type(a.atttypid, a.atttypmod) into etype
  from pg_attribute a
  where a.attrelid = 'public.exams'::regclass and a.attname = 'id';

  execute format($f$
    create table if not exists public.exam_attempts (
      id           uuid        primary key,
      user_id      uuid        not null references auth.users (id) on delete cascade,
      exam_id      %s          not null references public.exams (id) on delete cascade,
      score        integer     not null check (score >= 0),
      max_score    integer     not null check (max_score > 0),
      pass_mark    integer     not null check (pass_mark >= 0),
      sections     jsonb       not null default '[]'::jsonb,
      duration_sec integer     not null check (duration_sec >= 0),
      taken_at     timestamptz not null default now(),
      check (score <= max_score and pass_mark <= max_score)
    )$f$, etype);
end $$;

create index if not exists exam_attempts_user_taken on public.exam_attempts (user_id, taken_at desc);

alter table public.exam_attempts enable row level security;

-- Supabase tự cấp mọi quyền cho bảng mới → thu hồi hết, chỉ cho người đăng nhập đọc và thêm.
revoke all on public.exam_attempts from anon, authenticated;
grant select, insert on public.exam_attempts to authenticated;

drop policy if exists "exam_attempts_select_own" on public.exam_attempts;
create policy "exam_attempts_select_own" on public.exam_attempts
  for select to authenticated using (auth.uid() = user_id);

drop policy if exists "exam_attempts_insert_own" on public.exam_attempts;
create policy "exam_attempts_insert_own" on public.exam_attempts
  for insert to authenticated with check (auth.uid() = user_id);

-- Cho PostgREST nhận bảng mới ngay.
notify pgrst, 'reload schema';
