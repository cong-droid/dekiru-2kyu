-- =====================================================================
-- Dekiru 2kyu — sửa thứ tự hiển thị đề R5 trong /exams
-- Trước: R5-2 = 7, R5-1 = 9  →  Sau: R5-1 (前期) = 7, R5-2 (後期) = 8
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn. Không đụng đề khác.
-- =====================================================================
begin;
update public.exams set order_index = 7 where year_label = 'R5-1';
update public.exams set order_index = 8 where year_label = 'R5-2';
commit;

-- Kiểm tra:
select year_label, title, order_index from public.exams order by order_index;
