"""Dựng scripts/output/R6-1/draft.json từ src.txt (gõ tay từ ảnh trang PDF).
Chạy: scripts/.venv/Scripts/python scripts/manual/R6-1/build_draft.py  (answers.json = parse_answers của -seitou.pdf)

Cú pháp src: `@N pP [fig]`, `Q: …`, `1: …`–`4: …`. Furigana: `漢字{よみ|よみ}` (một âm / Kanji → ruby từng chữ;
một âm cho cả cụm → ruby cả cụm). `**…**` → <strong>. `\n` → xuống dòng. `$…$` giữ nguyên (KaTeX).
"""
import json
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "scripts"))
import parse_exam as pe  # noqa: E402

KANJI = r"[㐀-䶿一-鿿々〆ヶ]"
RUBY_RE = re.compile(rf"({KANJI}+)\{{([^}}]+)\}}")
errors = []


def conv(s: str, no: int) -> str:
    def rep(m):
        base, reads = m.group(1), m.group(2).split("|")
        if len(reads) == len(base):
            return "".join(f"<ruby>{k}<rt>{r}</rt></ruby>" for k, r in zip(base, reads))
        if len(reads) == 1:
            return f"<ruby>{base}<rt>{reads[0]}</rt></ruby>"
        errors.append(f"No.{no}: {base} có {len(base)} chữ nhưng {len(reads)} âm")
        return m.group(0)

    parts = re.split(r"(\$[^$]*\$)", s)
    out = []
    for p in parts:
        if p.startswith("$"):
            out.append(p)
            continue
        p = RUBY_RE.sub(rep, p)
        p = re.sub(r"\*\*(.+?)\*\*", r"<strong>\1</strong>", p)
        p = p.replace("\\n", "\n")
        bare = re.sub(r"<ruby>.*?</ruby>", "", p)
        for k in re.findall(KANJI, bare):
            errors.append(f"No.{no}: Kanji thiếu Furigana {k}")
        if "{" in bare or "}" in bare:
            errors.append(f"No.{no}: còn ngoặc {{}}")
        out.append(p)
    return "".join(out)


answers = json.loads((HERE / "answers.json").read_text())
data = {}
for block in re.split(r"\n(?=@\d)", (HERE / "src.txt").read_text(encoding="utf-8").strip()):
    lines = [l for l in block.splitlines() if l.strip()]
    m = re.match(r"@(\d+) p(\d+)( fig)?$", lines[0])
    no = int(m.group(1))
    q = next(l[3:] for l in lines if l.startswith("Q: "))
    opts = [l[3:] for l in lines if re.match(r"[1-4]: ", l)]
    if len(opts) != 4:
        errors.append(f"No.{no}: {len(opts)} đáp án")
    ans = answers[str(no)]
    data[str(no)] = {
        "question_number": no,
        "page": int(m.group(2)),
        "category": pe.category_of(no, 66),
        "question_ja": conv(q, no),
        "options_ja": [conv(o, no) for o in opts],
        "auto_fixes": ["gõ tay từ ảnh trang PDF (PDF không có lớp chữ)"],
        "answers": ans,
        "correct_answer": ans[0] - 1 if len(ans) == 1 else None,
        "missing_ruby": [],
        "has_figure": bool(m.group(3)),
    }

nos = sorted(map(int, data))
if nos != list(range(1, 67)):
    errors.append(f"thiếu/thừa câu: {sorted(set(range(1, 67)) ^ set(nos))}")
for k, d in data.items():
    if "<strong>" not in d["question_ja"]:
        errors.append(f"No.{k}: không có <strong>")
if errors:
    print("\n".join(errors))
    sys.exit(1)
out = ROOT / "scripts" / "output" / "R6-1"
out.mkdir(parents=True, exist_ok=True)
(out / "draft.json").write_text(json.dumps(data, ensure_ascii=False, indent=1), encoding="utf-8")
print(f"OK {len(data)} câu, hình: {[d['question_number'] for d in data.values() if d['has_figure']]}")
