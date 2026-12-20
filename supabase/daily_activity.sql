-- Mục tiêu mỗi ngày + streak (IMPROVEMENTS Mục 6).
-- Chạy 1 lần trong Supabase SQL Editor. Bảng mới, không đụng bảng cũ; chạy lại nhiều lần vẫn an toàn.
--
-- Mỗi dòng = 1 người × 1 ngày (giờ Nhật):
--   done = số lần trả lời trong ngày (kể cả làm lại), goal = mục tiêu đã chốt của ngày đó.
-- App (src/lib/daily.ts) gộp với dữ liệu trên máy theo số lớn hơn rồi upsert lại.
-- Chưa chạy file này thì app vẫn chạy, mục tiêu / streak chỉ lưu trên máy.

create table if not exists public.daily_activity (
  user_id    uuid    not null references auth.users (id) on delete cascade,
  day        date    not null,
  done       integer not null default 0 check (done >= 0),
  goal       integer not null default 0 check (goal >= 0),
  updated_at timestamptz not null default now(),
  primary key (user_id, day)
);

alter table public.daily_activity enable row level security;

grant select, insert, update on public.daily_activity to authenticated;

drop policy if exists "daily_activity_select_own" on public.daily_activity;
create policy "daily_activity_select_own" on public.daily_activity
  for select to authenticated using (auth.uid() = user_id);

drop policy if exists "daily_activity_insert_own" on public.daily_activity;
create policy "daily_activity_insert_own" on public.daily_activity
  for insert to authenticated with check (auth.uid() = user_id);

drop policy if exists "daily_activity_update_own" on public.daily_activity;
create policy "daily_activity_update_own" on public.daily_activity
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- Cho PostgREST nhận bảng mới ngay.
notify pgrst, 'reload schema';
