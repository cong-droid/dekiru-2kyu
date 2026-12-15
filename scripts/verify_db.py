"""
Kiểm tra dữ liệu một đề trên Supabase sau khi chạy file SQL (chỉ ĐỌC, dùng anon key trong .env.local).

    scripts/.venv/Scripts/python scripts/verify_db.py --exam R7-1

So từng câu trong bảng questions với nội dung dựng từ scripts/data/<đề>/batch_*.json + draft.json:
- thiếu / thừa / trùng question_number
- nội dung khác file lô (category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
  → ví dụ câu bị chép nhầm từ đề khác: chạy export_sql.py --update để ghi đè
- correct_answer khác bảng 正答肢 (種別：土木) trong PDF đáp án
- còn ký tự \\r (CRLF do dán SQL trên Windows)
- image_url không tải được
Thoát với mã 1 nếu có lỗi.
"""

from __future__ import annotations

import argparse
import glob
import json
import sys
import urllib.parse
import urllib.request
from pathlib import Path

import extract_figures as ef
import parse_exam as pe
from push_questions import build_rows

ROOT = Path(__file__).resolve().parent.parent
FIELDS = ("category", "question_ja", "question_vi", "options", "correct_answer", "explanation_vi", "image_url")


def get(base: str, key: str, path: str):
    req = urllib.request.Request(f"{base}/rest/v1/{path}", headers={"apikey": key, "Authorization": f"Bearer {key}"})
    with urllib.request.urlopen(req, timeout=30) as r:
        return json.loads(r.read().decode("utf-8"))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--exam", required=True)
    args = ap.parse_args()
    exam = args.exam

    env = ef.load_env()
    base = env["NEXT_PUBLIC_SUPABASE_URL"].rstrip("/")
    key = env["NEXT_PUBLIC_SUPABASE_ANON_KEY"]

    exams = get(base, key, f"exams?select=id,title,total_questions&year_label=eq.{urllib.parse.quote(exam)}")
    if len(exams) != 1:
        sys.exit(f"✗ Bảng exams có {len(exams)} dòng year_label = {exam}")
    ex = exams[0]
    rows = get(base, key, f"questions?select=*&exam_id=eq.{ex['id']}&order=question_number")
    print(f"Đề {exam} (id {ex['id']}, {ex['title']}): {len(rows)}/{ex['total_questions']} câu trên DB")

    draft = json.loads((ROOT / "scripts" / "output" / exam / "draft.json").read_text(encoding="utf-8"))
    items = [it for f in sorted(glob.glob(str(ROOT / "scripts" / "data" / exam / "batch_*.json")))
             for it in json.loads(Path(f).read_text(encoding="utf-8"))]
    expected = {r["question_number"]: r for r in build_rows(items, draft)}
    for it in items:
        d = draft[str(it["no"])]
        img = (f"{base}/storage/v1/object/public/{ef.BUCKET}/{exam}/q{it['no']:02d}.png"
               if d["has_figure"] else None)
        expected[it["no"]]["image_url"] = it.get("image_url", img)
    answers = pe.parse_answers(ef.PDF_DIR / pe.ANSWER_PDFS[exam])

    problems: list[str] = []
    nos = [r["question_number"] for r in rows]
    db = {r["question_number"]: r for r in rows}
    if len(nos) != len(set(nos)):
        problems.append(f"trùng question_number: {sorted({n for n in nos if nos.count(n) > 1})}")
    missing = sorted(set(range(1, ex["total_questions"] + 1)) - set(nos))
    if missing:
        problems.append(f"DB thiếu câu: {missing}")
    no_batch = sorted(set(nos) - set(expected))
    if no_batch:
        problems.append(f"câu trên DB chưa có trong file lô (không so được nội dung): {no_batch}")

    for n, r in sorted(db.items()):
        if r["correct_answer"] + 1 not in answers.get(n, []):  # ô gộp (vd R5-2 No.12 = [3, 4]): khớp một trong các đáp án
            problems.append(f"No.{n}: correct_answer {r['correct_answer'] + 1} ≠ 正答肢 {answers.get(n)}")
        texts = [r["question_ja"], r["question_vi"], r["explanation_vi"]] + [
            v for o in (r["options"] or []) if isinstance(o, dict) for v in o.values() if isinstance(v, str)]
        if any("\r" in t for t in texts if t):
            problems.append(f"No.{n}: còn ký tự \\r (chạy lại file SQL bất kỳ của đề để dọn)")
        if n in expected:
            diff = [k for k in FIELDS if expected[n][k] != r[k]]
            if diff:
                problems.append(f"No.{n}: khác file lô ở {', '.join(diff)}")

    bad_img = []
    for n, r in sorted(db.items()):
        if r["image_url"]:
            try:
                urllib.request.urlopen(urllib.request.Request(r["image_url"], method="HEAD"), timeout=20)
            except Exception as e:  # noqa: BLE001
                bad_img.append(f"No.{n} ({e})")
    if bad_img:
        problems.append("ảnh không tải được: " + "; ".join(bad_img) + f" → extract_figures.py --exam {exam} --upload")

    if problems:
        print("\n".join("  ✗ " + p for p in problems))
        sys.exit(1)
    print(f"  ✓ Khớp file lô ({len(expected)} câu), đáp án đúng 正答肢, không còn \\r, "
          f"{sum(1 for r in rows if r['image_url'])} ảnh tải được.")


if __name__ == "__main__":
    main()
