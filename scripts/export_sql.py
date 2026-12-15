"""
Xuất file SQL INSERT (chạy tay trong Supabase → SQL Editor) thay vì ghi thẳng qua API như push_questions.py.
Dùng chung định dạng file lô + bộ kiểm tra với push_questions.py.

    scripts/.venv/Scripts/python scripts/parse_exam.py --exam R8-2 --from 7 --to 16      # tạo draft.json
    scripts/.venv/Scripts/python scripts/export_sql.py --exam R8-2 scripts/data/R8-2/batch_07_16.json
    → supabase/r8-2_q07_16.sql

- Nhận nhiều file lô một lần (gộp thành 1 file SQL).
- Tạo dòng exams cho đề nếu chưa có (theo year_label); câu hỏi chỉ INSERT nếu (exam_id, question_number)
  chưa tồn tại → chạy lại an toàn, không đụng đề khác. Muốn sửa câu đã nạp thì dùng push_questions.py.
- image_url: câu có hình (draft.has_figure) → URL public question-images/<đề>/qNN.png
  (ảnh do extract_figures.py --exam <đề> --upload đưa lên). Ghi đè trong lô bằng "image_url": "..." | null.
"""

from __future__ import annotations

import argparse
import json
import re
from pathlib import Path

import extract_figures as ef
from push_questions import build_rows

ROOT = Path(__file__).resolve().parent.parent


def exam_title(label: str) -> str:
    m = re.fullmatch(r"R(\d+)-([12])", label)
    if not m:
        raise SystemExit(f"Mã đề không hợp lệ: {label} (dạng R8-1 / R8-2)")
    term = ("前期", "Kỳ trước") if m.group(2) == "1" else ("後期", "Kỳ sau")
    return f"令和{m.group(1)}年度 {term[0]} (Reiwa {m.group(1)} - {term[1]})"


def lit(s: str | None) -> str:
    """Chuỗi SQL chuẩn (standard_conforming_strings = on: '\\' giữ nguyên, chỉ nhân đôi dấu ')."""
    return "NULL" if s is None else "'" + s.replace("'", "''") + "'"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--exam", required=True)
    ap.add_argument("batch", type=Path, nargs="*")
    ap.add_argument("--all", action="store_true",
                    help="gộp mọi scripts/data/<đề>/batch_*.json → một file supabase/<đề>_all.sql (phải đủ mọi câu)")
    ap.add_argument("--out", type=Path, help="mặc định supabase/<đề>_qNN_MM.sql (--update: <đề>_fix_qNN_MM.sql)")
    ap.add_argument("--update", action="store_true",
                    help="ghi đè các câu đã có (UPDATE theo exam + question_number) thay vì chỉ INSERT câu chưa có")
    args = ap.parse_args()

    exam = args.exam
    draft = json.loads((ROOT / "scripts" / "output" / exam / "draft.json").read_text(encoding="utf-8"))
    batches = args.batch
    if args.all:
        batches = sorted((ROOT / "scripts" / "data" / exam).glob("batch_*.json"))
    if not batches:
        raise SystemExit("Chưa có file lô (truyền đường dẫn hoặc --all).")
    items = [it for b in batches for it in json.loads(b.read_text(encoding="utf-8"))]
    items.sort(key=lambda it: it["no"])
    nos = [it["no"] for it in items]
    if len(set(nos)) != len(nos):
        raise SystemExit(f"Trùng số câu trong lô: {nos}")
    if args.all:
        missing = sorted(set(map(int, draft)) - set(nos))
        if missing:
            raise SystemExit(f"--all: còn thiếu câu {missing} — làm xong các lô trước khi xuất.")

    rows = build_rows(items, draft)
    base = ef.load_env()["NEXT_PUBLIC_SUPABASE_URL"].rstrip("/")
    for it, row in zip(items, rows):
        d = draft[str(it["no"])]
        default = f"{base}/storage/v1/object/public/{ef.BUCKET}/{exam}/q{it['no']:02d}.png" if d["has_figure"] else None
        row["image_url"] = it.get("image_url", default)

    order_index = list(ef.EXAM_PDFS).index(exam) + 1
    answers = ", ".join(f"No.{r['question_number']}→{r['correct_answer'] + 1}" for r in rows)
    figs = [f"No.{r['question_number']}" for r in rows if r["image_url"]]
    mode_note = ("UPDATE: ghi đè các câu đã có của đề (giữ nguyên id → tiến độ người dùng vẫn gắn đúng câu)."
                 if args.update else
                 "INSERT: đề chỉ tạo nếu chưa có; câu chỉ thêm nếu (exam_id, question_number) chưa tồn tại.")
    out = [f"""-- =====================================================================
-- Dekiru 2kyu — {exam_title(exam)} · {exam} · No.{nos[0]} ～ No.{nos[-1]}
-- Nguồn: {ef.EXAM_PDFS[exam]} + {ef.EXAM_PDFS[exam].replace('-mondai', '-seitou')}
-- 正答肢 (種別：土木, đánh số từ 1): {answers}
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn. Không đụng đề khác.
-- {mode_note}
-- Ảnh: {', '.join(figs) or '—'} → cần upload (extract_figures.py --exam {exam} --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select {lit(exam_title(exam))}, {lit(exam)}, '2kyu', '1次', {len(draft)}, 130, true, {order_index}
where not exists (select 1 from public.exams where year_label = {lit(exam)});
"""]
    for r in rows:
        n = r["question_number"]
        if args.update:
            out.append(f"""-- No.{n}
update public.questions q set
  category = {lit(r['category'])},
  question_ja = {lit(r['question_ja'])},
  question_vi = {lit(r['question_vi'])},
  options = {lit(json.dumps(r['options'], ensure_ascii=False))}::jsonb,
  correct_answer = {r['correct_answer']},
  explanation_vi = {lit(r['explanation_vi'])},
  image_url = {lit(r['image_url'])}
from public.exams e
where q.exam_id = e.id and e.year_label = {lit(exam)} and q.question_number = {n};
""")
            continue
        out.append(f"""-- No.{n}
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, {n}, {lit(r['category'])},
  {lit(r['question_ja'])},
  {lit(r['question_vi'])},
  {lit(json.dumps(r['options'], ensure_ascii=False))}::jsonb,
  {r['correct_answer']},
  {lit(r['explanation_vi'])},
  {lit(r['image_url'])}
from public.exams e
where e.year_label = {lit(exam)}
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = {n});
""")
    # Dán SQL qua trình soạn thảo trên Windows có thể biến xuống dòng thành CRLF → đưa về LF (chỉ đề này).
    out.append(f"""-- Chuẩn hoá xuống dòng CRLF → LF cho đề {exam}
update public.questions q set
  question_ja = replace(q.question_ja, chr(13), ''),
  question_vi = replace(q.question_vi, chr(13), ''),
  explanation_vi = replace(q.explanation_vi, chr(13), ''),
  options = (select jsonb_agg(jsonb_build_object('ja', replace(o->>'ja', chr(13), ''),
                                                 'vi', replace(o->>'vi', chr(13), '')) order by i)
             from jsonb_array_elements(q.options) with ordinality t(o, i))
from public.exams e
where q.exam_id = e.id and e.year_label = {lit(exam)} and jsonb_typeof(q.options) = 'array';
""")
    out.append(f"""commit;

-- Kiểm tra:
-- select question_number, category, correct_answer, image_url from public.questions
--  where exam_id = (select id from public.exams where year_label = {lit(exam)}) order by question_number;
""")
    rng = "all" if args.all else f"q{nos[0]:02d}_{nos[-1]:02d}"
    stem = f"{exam.lower()}_{'fix_' if args.update else ''}{rng}.sql"
    dst = args.out or ROOT / "supabase" / stem
    dst.write_text("\n".join(out), encoding="utf-8", newline="\n")
    print(f"OK: {len(rows)} câu → {dst.relative_to(ROOT) if dst.is_relative_to(ROOT) else dst}")


if __name__ == "__main__":
    main()
