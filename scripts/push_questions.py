"""
Ghép bản nháp tiếng Nhật (parse_exam.py → draft.json) với nội dung tiếng Việt (scripts/data/<đề>/*.json)
rồi ghi vào bảng questions (UPDATE nếu đã có exam_id + question_number, ngược lại INSERT).

    scripts/.venv/Scripts/python scripts/push_questions.py --exam R8-1 scripts/data/R8-1/batch_07_16.json

File lô (JSON, mảng):
  {
    "no": 7,
    "question_vi": "...",
    "options_vi": ["...", "...", "...", "..."],
    "explanation_vi": "...",            # xuống dòng bằng \\n thật
    "question_ja": "...",               # (tuỳ chọn) ghi đè bản nháp, vd. khi cần LaTeX
    "options_ja": ["...", ...],         # (tuỳ chọn) ghi đè
    "replace": [["cũ", "mới"], ...]     # (tuỳ chọn) thay thế trong question_ja + options_ja của bản nháp
    "cols": "イロ"                       # (tuỳ chọn) đáp án 2 cột "A　…　B" → "イ：A　ロ：B"
    "answer": 3                         # (chỉ khi PDF cho nhiều đáp án đúng, vd [3, 4]) chọn 1 trong số đó, đánh số từ 1;
                                        #   explanation_vi phải nói rõ các đáp án được chấp nhận
  }
correct_answer luôn lấy từ PDF đáp án (0-based), category theo số câu.
"""

from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

import extract_figures as ef

ROOT = Path(__file__).resolve().parent.parent


def check(no: int, row: dict) -> list[str]:
    errs = []
    if len(row["options"]) != 4:
        errs.append("không đủ 4 đáp án")
    for o in row["options"]:
        if not o["ja"] or not o["vi"]:
            errs.append("đáp án thiếu ja/vi")
    if not row["question_vi"] or not row["explanation_vi"]:
        errs.append("thiếu dịch/giải thích")
    if row["correct_answer"] not in (0, 1, 2, 3):
        errs.append("correct_answer không hợp lệ")
    allja = row["question_ja"] + "".join(o["ja"] for o in row["options"])
    if "_{" in re.sub(r"\$[^$]*\$", "", allja):
        errs.append("còn chỉ số dưới chưa chuyển LaTeX")
    bare = re.sub(r"<ruby>.*?</ruby>|\$[^$]*\$|<[^>]+>", "", allja)
    if re.search(r"[㐀-䶿一-鿿々]", bare):
        errs.append("còn Kanji thiếu Furigana: " + "".join(sorted(set(re.findall(r"[㐀-鿿々]", bare)))))
    if allja.count("<strong>") != allja.count("</strong>") or allja.count("<ruby>") != allja.count("</ruby>"):
        errs.append("thẻ HTML không cân")
    if "<strong>" not in row["question_ja"]:
        errs.append("chưa bôi đậm từ khoá hỏi")
    return errs


def build_row(it: dict, d: dict) -> dict:
    """Ghép 1 mục của file lô với bản nháp draft.json → dòng questions (chưa có exam_id)."""
    no = it["no"]
    q_ja = it.get("question_ja", d["question_ja"])
    o_ja = it.get("options_ja", d["options_ja"])
    for old, new in it.get("replace", []):
        if "question_ja" not in it:
            q_ja = q_ja.replace(old, new)
        if "options_ja" not in it:
            o_ja = [o.replace(old, new) for o in o_ja]
    if it.get("cols") and "options_ja" not in it:
        # "A　…　B" → "イ：A　ロ：B" cho đáp án tổ hợp nhiều cột không có tiêu đề (イ)(ロ)…
        labs = it["cols"]
        o_ja = ["　".join(f"{labs[i]}：{part}" for i, part in enumerate(o.split("　…　"))) for o in o_ja]
    correct = d["correct_answer"]
    if correct is None:
        if it.get("answer") in d["answers"]:
            correct = it["answer"] - 1
        else:
            sys.exit(f"No.{no}: PDF đáp án có nhiều/không có đáp án {d['answers']} — thêm \"answer\" (1 trong số đó) vào lô")
    return {
        "question_number": no,
        "category": d["category"],
        "question_ja": q_ja,
        "question_vi": it["question_vi"],
        "options": [{"ja": j, "vi": v} for j, v in zip(o_ja, it["options_vi"])],
        "correct_answer": correct,
        "explanation_vi": it["explanation_vi"],
    }


def build_rows(items: list[dict], draft: dict) -> list[dict]:
    """Dựng + kiểm tra toàn bộ lô; có lỗi thì dừng (không ghi gì)."""
    rows, bad = [], False
    for it in items:
        row = build_row(it, draft[str(it["no"])])
        errs = check(it["no"], row)
        if errs:
            bad = True
            print(f"  ✗ No.{it['no']}: {'; '.join(errs)}")
        rows.append(row)
    if bad:
        sys.exit("Dừng: sửa lỗi trước khi ghi.")
    return rows


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--exam", default="R8-1")
    ap.add_argument("batch", type=Path)
    ap.add_argument("--dry", action="store_true")
    args = ap.parse_args()

    draft = json.loads((ROOT / "scripts" / "output" / args.exam / "draft.json").read_text(encoding="utf-8"))
    items = json.loads(args.batch.read_text(encoding="utf-8"))

    env = ef.load_env()
    base = env["NEXT_PUBLIC_SUPABASE_URL"].rstrip("/")
    key = env["SUPABASE_SERVICE_ROLE_KEY"]
    st, exams = ef.http("GET", f"{base}/rest/v1/exams?select=id&year_label=eq.{args.exam}", key)
    if st != 200 or not exams:
        sys.exit(f"Không tìm thấy đề {args.exam}: {exams}")
    exam_id = exams[0]["id"]

    rows = build_rows(items, draft)
    for row in rows:
        row["exam_id"] = exam_id
    if args.dry:
        print(f"OK (dry run): {len(rows)} câu hợp lệ")
        return

    st, existing = ef.http("GET", f"{base}/rest/v1/questions?select=question_number&exam_id=eq.{exam_id}", key)
    have = {r["question_number"] for r in existing}
    done = []
    for row in rows:
        no = row["question_number"]
        if no in have:
            st, res = ef.http("PATCH", f"{base}/rest/v1/questions?exam_id=eq.{exam_id}&question_number=eq.{no}", key,
                              json.dumps(row).encode(), {"Content-Type": "application/json", "Prefer": "return=minimal"})
        else:
            st, res = ef.http("POST", f"{base}/rest/v1/questions", key,
                              json.dumps(row).encode(), {"Content-Type": "application/json", "Prefer": "return=minimal"})
        if st >= 300:
            sys.exit(f"  ✗ No.{no}: HTTP {st} {res}")
        done.append(no)
    st, back = ef.http("GET", f"{base}/rest/v1/questions?select=question_number,correct_answer&exam_id=eq.{exam_id}"
                       f"&question_number=in.({','.join(map(str, done))})", key)
    print(f"Đã ghi {len(done)} câu: No.{done[0]}–{done[-1]}; đọc lại thấy {len(back)} dòng.")


if __name__ == "__main__":
    main()
