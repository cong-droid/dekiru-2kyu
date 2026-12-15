"""
Kiểm tra toàn bộ một đề TRƯỚC khi đưa SQL cho người dùng chạy (chỉ đọc file, không gọi mạng).

    scripts/.venv/Scripts/python scripts/check_exam.py --exam R6-2

Gộp mọi scripts/data/<đề>/batch_*.json + scripts/output/<đề>/draft.json rồi kiểm tra:
  1. đủ câu, không trùng; bộ check() của push_questions (4 đáp án, Furigana, thẻ HTML, chỉ số → LaTeX…)
  2. correct_answer = 正答肢 đọc lại từ PDF đáp án (bảng 種別：土木)
  3. số liệu: các con số trong câu hỏi + đáp án (ja) khớp bản nháp đọc từ PDF (cảnh báo)
  4. ký tự rác: ký tự điều khiển / PUA, chữ font lỗi (挨 姶 葵, & * + ' sát chữ Nhật), "……", tiền tố ⑴,
     $ lẻ, ［］ không cân, nhãn イロハニ sót cuối câu, đáp án "A　…　B" khi đề có ô ［イ］ (thiếu cols)
  5. tiếng Việt: "Đáp án (n)" khớp đáp án đúng, có "Từ vựng:", không có \\r
  6. ảnh: câu có hình → scripts/output/<đề>/qNN.png tồn tại
  7. mọi file supabase/<đề>_*.sql khớp (phần dữ liệu, bỏ chú thích) với bản xuất lại từ file lô (không ai sửa tay / quên xuất lại)
Lỗi (✗) → thoát mã 1. Cảnh báo (!) chỉ để xem lại.
"""

from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
import tempfile
import unicodedata
from pathlib import Path

import extract_figures as ef
import parse_exam as pe
from push_questions import build_row, check

ROOT = Path(__file__).resolve().parent.parent
HERE = Path(__file__).resolve().parent

JUNK_RE = re.compile(r"[\x00-\x08\x0b-\x1f-]|[挨姶葵]|(?<=[぀-ヿ一-鿿])[&*+'](?=[぀-ヿ一-鿿])|…{2,}|・{3,}")


def bare(s: str) -> str:
    """Bỏ ruby (giữ chữ gốc), thẻ HTML, chuẩn hoá NFKC."""
    s = re.sub(r"<rt>.*?</rt>|<rp>.*?</rp>", "", s)
    s = re.sub(r"<[^>]+>", "", s)
    return unicodedata.normalize("NFKC", s)


def numbers(s: str) -> list[str]:
    s = bare(s)
    s = re.sub(r"\\[a-zA-Z]+", " ", s)  # \frac, \mathrm… không phải số
    return sorted(re.findall(r"\d+(?:\.\d+)?", s))


CRLF_BLOCK = re.compile(r"update public\.questions q set\n  question_ja = replace\(.*?;\n", re.S)


def sql_data(b: bytes) -> str:
    """Phần dữ liệu của file SQL: bỏ chú thích + khối dọn CRLF (file cũ xuất trước khi có khối này)."""
    t = CRLF_BLOCK.sub("", b.decode("utf-8"))
    return "\n".join(l for l in t.splitlines() if l.strip() and not l.lstrip().startswith("--"))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--exam", required=True)
    args = ap.parse_args()
    exam = args.exam

    draft = json.loads((HERE / "output" / exam / "draft.json").read_text(encoding="utf-8"))
    batches = sorted((HERE / "data" / exam).glob("batch_*.json"))
    items = [it for b in batches for it in json.loads(b.read_text(encoding="utf-8"))]
    errs: dict[int, list[str]] = {}
    warns: dict[int, list[str]] = {}
    E = lambda n, m: errs.setdefault(n, []).append(m)  # noqa: E731
    W = lambda n, m: warns.setdefault(n, []).append(m)  # noqa: E731

    # 1. đủ câu
    nos = [it["no"] for it in items]
    dup = sorted({n for n in nos if nos.count(n) > 1})
    missing = sorted(set(map(int, draft)) - set(nos))
    print(f"{exam}: {len(batches)} file lô, {len(set(nos))}/{len(draft)} câu"
          + (f" · THIẾU {missing}" if missing else "") + (f" · TRÙNG {dup}" if dup else ""))
    if dup:
        E(0, f"trùng câu {dup}")

    # 2. đáp án đọc lại từ PDF
    pdf_ans = pe.parse_answers(ef.PDF_DIR / pe.ANSWER_PDFS[exam])
    fig_dir = HERE / "output" / exam

    for it in sorted(items, key=lambda it: it["no"]):
        n = it["no"]
        d = draft.get(str(n))
        if d is None:
            E(n, "không có trong draft.json")
            continue
        try:
            row = build_row(it, d)
        except SystemExit as e:
            E(n, str(e))
            continue
        for m in check(n, row):
            E(n, m)
        ans = pdf_ans.get(n, [])
        if row["correct_answer"] + 1 not in ans or (len(ans) > 1 and "answer" not in it):
            E(n, f"correct_answer={row['correct_answer'] + 1} ≠ 正答肢 {ans}")

        ja = [row["question_ja"]] + [o["ja"] for o in row["options"]]
        # 3. số liệu
        a, b = numbers("".join(ja)), numbers(d["question_ja"] + "".join(d["options_ja"]))
        if a != b:
            extra = sorted(set(a) - set(b))
            lost = sorted(set(b) - set(a))
            if extra or lost:
                W(n, f"số liệu khác bản nháp: thêm {extra} bớt {lost}")
        # 4. rác
        for s in ja:
            if re.match(r"[⑴⑵⑶⑷]\s*\S", bare(s)):  # "図⑴" hợp lệ; "⑴ 本文" là tiền tố parser sót
                E(n, "đáp án còn tiền tố ⑴")
            for m in set(JUNK_RE.findall(re.sub(r"\$[^$]*\$", "", s))):
                E(n, f"ký tự lạ {m!r}")
            if s.count("$") % 2:
                E(n, "số dấu $ lẻ")
            if s.count("［") != s.count("］"):
                E(n, "［］ không cân")
        q = bare(row["question_ja"])
        if re.search(r"。\s*[イロハニ]{2,4}\s*$", q):
            E(n, "còn nhãn イロハニ cuối câu")
        if re.search(r"［[イロハニ]］", q) and any("　…　" in o["ja"] for o in row["options"]):
            W(n, "đề có ô ［イ］ nhưng đáp án còn dạng 'A　…　B' (thiếu cols?)")
        # 5. tiếng Việt
        vi = [row["question_vi"], row["explanation_vi"]] + [o["vi"] for o in row["options"]]
        if any("\r" in s for s in vi + ja):
            E(n, "có \\r")
        m = re.match(r"Đáp án \((\d)\)", row["explanation_vi"])
        if not m:
            W(n, "giải thích không mở đầu bằng 'Đáp án (n)'")
        elif int(m.group(1)) != row["correct_answer"] + 1:
            E(n, f"giải thích ghi đáp án ({m.group(1)}) ≠ {row['correct_answer'] + 1}")
        if "Từ vựng:" not in row["explanation_vi"]:
            W(n, "thiếu mục 'Từ vựng:'")
        # 6. ảnh
        if d["has_figure"] and "image_url" not in it and not (fig_dir / f"q{n:02d}.png").exists():
            E(n, f"thiếu ảnh {fig_dir.name}/q{n:02d}.png (chạy extract_figures.py --exam {exam})")

    # 7. file SQL khớp bản xuất lại
    sql_files = sorted((ROOT / "supabase").glob(f"{exam.lower()}_*.sql"))
    sql_ok = 0
    with tempfile.TemporaryDirectory() as tmp:
        for f in sql_files:
            m = re.fullmatch(rf"{re.escape(exam.lower())}_(fix_)?(all|q(\d+)_(\d+))\.sql", f.name)
            if not m:
                W(0, f"{f.name}: tên lạ, không kiểm tra")
                continue
            cmd = [sys.executable, str(HERE / "export_sql.py"), "--exam", exam, "--out", str(Path(tmp) / f.name)]
            if m.group(1):
                cmd.append("--update")
            if m.group(2) == "all":
                cmd.append("--all")
            else:
                aa, bb = int(m.group(3)), int(m.group(4))
                src = [b for b in batches
                       if (r := re.search(r"(\d+)_(\d+)", b.stem)) and aa <= int(r.group(1)) and int(r.group(2)) <= bb]
                if not src:
                    W(0, f"{f.name}: không tìm thấy file lô tương ứng")
                    continue
                cmd += [str(b) for b in src]
            res = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8")
            new = Path(tmp) / f.name
            if res.returncode or not new.exists():
                E(0, f"{f.name}: xuất lại lỗi — {(res.stdout + res.stderr).strip()[-200:]}")
            elif sql_data(new.read_bytes()) != sql_data(f.read_bytes()):
                E(0, f"{f.name}: KHÁC bản xuất lại từ file lô → chạy lại export_sql")
            else:
                sql_ok += 1
    print(f"SQL: {sql_ok}/{len(sql_files)} file khớp file lô" if sql_files else "SQL: chưa có file supabase/"
          f"{exam.lower()}_*.sql")

    for title, bag, mark in (("Lỗi", errs, "✗"), ("Cảnh báo", warns, "!")):
        if bag:
            print(f"{title}:")
            for n in sorted(bag):
                print(f"  {mark} {'chung' if n == 0 else f'No.{n}'}: {'; '.join(bag[n])}")
    if errs or missing:
        sys.exit(1)
    print(f"✓ {exam}: {len(set(nos))} câu, đáp án khớp 正答肢, không ký tự lạ.")


if __name__ == "__main__":
    main()
