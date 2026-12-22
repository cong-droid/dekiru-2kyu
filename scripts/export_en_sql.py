"""
Bản dịch tiếng Anh của một đề: kiểm tra scripts/data/<đề>/en_*.json rồi xuất supabase/<đề>_en.sql (chạy tay).

    python scripts/export_en_sql.py --exam R8-1

File lô en_*.json: [{"no": 1, "question_en": "...", "options_en": ["...", x4], "explanation_en": "..."}]
Chỉ dùng thư viện chuẩn; đọc câu gốc từ Supabase (chỉ ĐỌC, anon key trong .env.local) để đối chiếu:
đủ câu, đủ số lựa chọn, đáp án nêu trong giải thích, công thức, từ vựng, còn sót tiếng Việt.
SQL tự thêm cột question_en / options_en / explanation_en, không đụng cột cũ; chạy lại nhiều lần vẫn an toàn.
"""

from __future__ import annotations

import argparse
import json
import re
import sys
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
VIETNAMESE = re.compile(r"[ăâđêôơưĂÂĐÊÔƠƯàáảãạèéẻẽẹìíỉĩịòóỏõọùúủũụỳýỷỹỵ\u1ea0-\u1ef9]")
MATH = re.compile(r"\$[^$\n]+\$")
VOCAB = re.compile(r"^• (.+?): ", re.M)
# Câu mở đầu giải thích phải nêu đáp án: "Correct answer: (1)." / "(3) is the …" / "Answer (3): …" / "(2) 149.80 m is …"
LEAD = re.compile(r"(?:Correct answer: |Answer )?\((\d)\)")


def rest(path: str):
    env = {}
    for line in (ROOT / ".env.local").read_text(encoding="utf-8").splitlines():
        if "=" in line and not line.lstrip().startswith("#"):
            k, v = line.split("=", 1)
            env[k.strip()] = v.strip().strip("\"'")
    key = env["NEXT_PUBLIC_SUPABASE_ANON_KEY"]
    url = env["NEXT_PUBLIC_SUPABASE_URL"].rstrip("/") + "/rest/v1/" + path
    req = urllib.request.Request(url, headers={"apikey": key, "Authorization": f"Bearer {key}"})
    with urllib.request.urlopen(req, timeout=30) as r:
        return json.loads(r.read().decode("utf-8"))


def norm(s: str | None) -> str:
    """Như richText.ts: "\\\\frac" → "\\frac", "\\n" dạng chữ → xuống dòng."""
    s = re.sub(r"\\\\(?=[a-zA-Z{}_^%$#&,;:! ])", r"\\", s or "")
    return re.sub(r"\\n(?![a-z])", "\n", s)


def math_set(s: str) -> set[str]:
    return {re.sub(r"\s", "", m) for m in MATH.findall(s)}


def check(it: dict, row: dict) -> tuple[list[str], list[str]]:
    """(lỗi chặn xuất, cảnh báo cần nhìn lại)"""
    err, warn = [], []
    texts = [it["question_en"], *it["options_en"], it["explanation_en"]]
    if not all(t.strip() for t in texts):
        err.append("có phần trống")
    if len(it["options_en"]) != len(row["options"]):
        err.append(f"{len(it['options_en'])} lựa chọn, DB có {len(row['options'])}")
    m = LEAD.match(it["explanation_en"])
    if not m or int(m[1]) != row["correct_answer"] + 1:
        err.append(f"giải thích mở đầu không khớp đáp án ({row['correct_answer'] + 1})")
    for t in texts:
        if VIETNAMESE.search(t):
            err.append(f"còn chữ tiếng Việt: {t[:60]}")
        if t.count("$") % 2:
            err.append(f"lẻ dấu $: {t[:60]}")
    vi = norm(row["explanation_vi"])
    pairs = [("câu hỏi", norm(row["question_ja"]), it["question_en"]), ("giải thích", vi, it["explanation_en"])]
    pairs += [(f"lựa chọn {i + 1}", norm(o["ja"]), e) for i, (o, e) in enumerate(zip(row["options"], it["options_en"]))]
    for name, src, en in pairs:
        if math_set(src) != math_set(en):
            warn.append(f"{name}: công thức khác {sorted(math_set(src) ^ math_set(en))}")
    words, words_en = VOCAB.findall(vi.split("Từ vựng:")[-1]), VOCAB.findall(it["explanation_en"].split("Vocabulary:")[-1])
    if words != words_en:
        warn.append(f"từ vựng khác: {sorted(set(words) ^ set(words_en))}")
    return err, warn


def lit(s: str) -> str:
    return "'" + s.replace("'", "''") + "'"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--exam", required=True)
    exam = ap.parse_args().exam

    items = [it for f in sorted((ROOT / "scripts/data" / exam).glob("en_*.json")) for it in json.loads(f.read_text("utf-8"))]
    items.sort(key=lambda it: it["no"])
    exam_id = rest(f"exams?select=id&year_label=eq.{exam}")[0]["id"]
    rows = {r["question_number"]: r for r in rest(f"questions?select=*&exam_id=eq.{exam_id}")}

    nos = [it["no"] for it in items]
    errors = 0
    if sorted(rows) != nos:
        errors += 1
        print(f"✗ số câu không khớp: thiếu {sorted(set(rows) - set(nos))}, thừa/trùng {[n for n in nos if n not in rows or nos.count(n) > 1]}")
    for it in items:
        if it["no"] not in rows:
            continue
        err, warn = check(it, rows[it["no"]])
        errors += len(err)
        for e in err:
            print(f"✗ No.{it['no']}: {e}")
        for w in warn:
            print(f"? No.{it['no']}: {w}")
    if errors:
        sys.exit(f"{errors} lỗi — chưa xuất SQL.")

    out = [f"""-- Bản dịch tiếng Anh đề {exam} (No.{nos[0]}–{nos[-1]}). Sinh bởi scripts/export_en_sql.py — sửa ở scripts/data/{exam}/en_*.json rồi xuất lại.
-- Chạy trong Supabase → SQL Editor. Chỉ thêm / ghi 3 cột tiếng Anh, không đụng dữ liệu cũ; chạy lại vẫn an toàn.

begin;

alter table public.questions add column if not exists question_en text;
alter table public.questions add column if not exists options_en jsonb;
alter table public.questions add column if not exists explanation_en text;
"""]
    for it in items:
        # correct_answer trong điều kiện: đáp án trên DB đã đổi thì bản dịch cũ không được ghi vào
        out.append(f"""-- No.{it['no']}
update public.questions q set
  question_en = {lit(it['question_en'])},
  options_en = {lit(json.dumps(it['options_en'], ensure_ascii=False))}::jsonb,
  explanation_en = {lit(it['explanation_en'])}
from public.exams e
where q.exam_id = e.id and e.year_label = {lit(exam)} and q.question_number = {it['no']} and q.correct_answer = {rows[it['no']]['correct_answer']};
""")
    out.append(f"""commit;

-- Báo cho API biết cột mới
notify pgrst, 'reload schema';

-- Kiểm tra: phải ra {len(items)}
select count(*) as da_dich from public.questions q join public.exams e on e.id = q.exam_id
where e.year_label = {lit(exam)} and q.question_en is not null;
""")
    dst = ROOT / "supabase" / f"{exam.lower()}_en.sql"
    dst.write_text("\n".join(out), encoding="utf-8", newline="\n")
    print(f"OK: {len(items)} câu → {dst.relative_to(ROOT)} ({dst.stat().st_size // 1024} KB)")


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    main()
