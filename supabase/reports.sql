-- Báo lỗi câu hỏi (IMPROVEMENTS Mục 18).
-- Chạy 1 lần trong Supabase SQL Editor. Bảng mới, không đụng bảng cũ; chạy lại nhiều lần vẫn an toàn.
--
-- Khách và người đăng nhập chỉ GỬI được (insert), không ai đọc / sửa / xoá được qua app.
-- Xem báo cáo trong Supabase:  select * from public.report_list;
-- Xử lý xong một báo cáo:      delete from public.reports where id = <id>;

-- question_id lấy đúng kiểu của questions.id (uuid hoặc bigint) để làm khoá ngoại.
do $$
declare
  qtype text;
begin
  select format_type(a.atttypid, a.atttypmod) into qtype
  from pg_attribute a
  where a.attrelid = 'public.questions'::regclass and a.attname = 'id';

  execute format($f$
    create table if not exists public.reports (
      id          bigint      generated always as identity primary key,
      question_id %s          not null references public.questions (id) on delete cascade,
      user_id     uuid        default auth.uid() references auth.users (id) on delete set null,
      kind        text        not null check (kind in ('translation', 'answer', 'furigana', 'image', 'other')),
      note        text        check (char_length(note) <= 500),
      lang        text        not null default 'vi' check (lang in ('vi', 'en')),
      created_at  timestamptz not null default now(),
      check (kind <> 'other' or char_length(btrim(coalesce(note, ''))) > 0)
    )$f$, qtype);
end $$;

alter table public.reports enable row level security;

-- Supabase tự cấp mọi quyền cho bảng mới → thu hồi hết, chỉ cho gửi 4 cột này.
-- user_id không nhận từ app: DB tự điền tài khoản đang đăng nhập (khách = null).
revoke all on public.reports from anon, authenticated;
grant insert (question_id, kind, note, lang) on public.reports to anon, authenticated;

drop policy if exists "reports_insert_any" on public.reports;
create policy "reports_insert_any" on public.reports
  for insert to anon, authenticated with check (user_id is not distinct from auth.uid());

-- Bảng xem gọn cho chủ app, chỉ mở được trong Supabase.
create or replace view public.report_list with (security_invoker = on) as
select
  r.id,
  e.year_label      as de,
  q.question_number as cau,
  case r.kind
    when 'translation' then 'Bản dịch'
    when 'answer'      then 'Đáp án'
    when 'furigana'    then 'Furigana'
    when 'image'       then 'Hình ảnh'
    else 'Khác'
  end               as loai,
  r.lang            as ngon_ngu,
  r.note            as ghi_chu,
  r.created_at at time zone 'Asia/Tokyo' as gui_luc_jst,
  r.question_id,
  r.user_id
from public.reports r
join public.questions q on q.id = r.question_id
left join public.exams e on e.id = q.exam_id
order by r.created_at desc;

revoke all on public.report_list from anon, authenticated;

-- Cho PostgREST nhận bảng mới ngay.
notify pgrst, 'reload schema';
