"""
Đọc PDF đề thi + PDF đáp án → bản nháp từng câu (tiếng Nhật có <ruby>, <strong>, ô trống ［　］).

    scripts/.venv/Scripts/python scripts/parse_exam.py --exam R8-1 [--from 7 --to 16]

Kết quả: scripts/output/<đề>/draft.json (+ in bản xem trước ra màn hình).

- Furigana lấy đúng từ PDF: chữ cỡ nhỏ (~5pt) toàn kana nằm ngay trên chữ Kanji → gắn vào Kanji gần nhất
  (PDF đặt Furigana từng chữ một, giống định dạng mono-ruby trong DB).
- Chữ in đậm (font Gothic) → <strong>…</strong> (cụm từ khoá hỏi như 適当なもの, 誤っているもの).
- Ô trống trong câu điền từ (khung vẽ) → ［　］ hoặc ［イ］ nếu trong khung có nhãn.
- Chữ nằm trong vùng hình vẽ (tính bằng extract_figures) bị bỏ qua.
- Công thức (chỉ số dưới, phân số) KHÔNG tự chuyển được sang LaTeX → cần sửa tay khi duyệt.
"""

from __future__ import annotations

import argparse
import json
import re
import unicodedata
import tempfile
from dataclasses import dataclass, field
from pathlib import Path

import pymupdf

import extract_figures as ef

ROOT = Path(__file__).resolve().parent.parent
ANSWER_PDFS = {k: v.replace("-mondai", "-seitou") for k, v in ef.EXAM_PDFS.items()}

KANJI_RE = re.compile(r"[㐀-䶿一-鿿々〆ヶ]")
KANA_RE = re.compile(r"^[぀-ヿ　\s・ー]+$")
CJK_RE = re.compile(r"[　-ヿ㐀-鿿＀-￯（）「」『』，。、・〜～]")
OPT_MARK = {"⑴": 1, "⑵": 2, "⑶": 3, "⑷": 4}
COL_LABELS = "イロハニ"

RUBY_MAX_SIZE = 7.5

# Một số PDF nhúng font subset có bảng ToUnicode sai → chữ số / nhãn ra ký tự rác.
# Bảng giải mã xác định bằng cách render từng glyph (xem scripts/QUY_TRINH.md). Khoá: đề → tên font (PyMuPDF).
FONT_FIXES: dict[str, dict[str, dict[str, str]]] = {
    "R7-1": {
        "RyuminPr6N-Reg.": {"8": "1", "`": "2", "h": "3", "a": "4", ">": "5", "k": "7", "_": "8"},
        "ZZ-PIStd-819": {"愛": "+"},
    },
    "R7-2": {
        # "T" = 2 (cỡ chữ nhỏ → parser ghi _{2}, vd mm² → sửa tay bằng KaTeX).
        "RyuminPr6N-Reg.": {"8": "1", "T": "2", "j": "3", "S": "4", "_": "5", "^": "6", "`": "7", "]": "8",
                            "+": "イ", ",": "ロ", "-": "ハ", "h": "ニ"},
        "GothicMB101Pr6N-Medium.": {"\x04": "9", "\x05": "6", "\x06": "7"},
        "ZZ-PIStd-819": {"挨": "−"},
    },
    "R6-2": {
        # p, v, w, x, z in nghiêng = tên biến → để nguyên. "Z"/"[" = phút/giây góc (′ ″).
        "RyuminPr6N-Reg.": {"T": "1", "W": "2", "X": "3", "K": "4", "V": "5", "U": "8",
                            "&": "イ", "*": "ロ", "+": "ハ", "'": "ニ", "P": "ホ", "Z": "′", "[": "″"},
        "GothicMB101Pr6N-Medium.": {"\x02": "1", "\x03": "6", "\x04": "2"},
        "ZZ-PIStd-819": {"挨": "−", "姶": "×"},
    },
    "R5-1": {
        # "x" in nghiêng = x̄ (tên biến) → để nguyên. "Q" = phút góc ′ ("QQ" = giây ″, gộp trong clean_text).
        "RyuminPr6N-Reg.": {"<": "1", "@": "2", "S": "3", "R": "4", "I": "5", "U": "7",
                            "L": "イ", "N": "ロ", "M": "ハ", "T": "ニ", "Q": "′"},
        "GothicMB101Pr6N-Medium.": {"\x02": "1", "\x03": "5", "\x04": "2"},
        "ZZ-PIStd-819": {"姶": "×"},
    },
    "R5-2": {
        # "U" = phút góc ′, "V" = giây ″ (một glyph).
        "RyuminPr6N-Reg.": {"1": "1", "2": "2", "K": "1", "L": "2", "T": "3", "S": "4", "Q": "5", "M": "8",
                            "N": "イ", "O": "ロ", "P": "ハ", "W": "ニ", "U": "′", "V": "″"},
        "GothicMB101Pr6N-Medium.": {"\x02": "1", "\x03": "5", "\x04": "2"},
        "ZZ-PIStd-819": {"挨": "−", "葵": "±"},
    },
}
# Ký tự đặc biệt dùng chung: dấu dẫn (……) trong font riêng; ngoặc 「」 mất mã — CHỈ ở font KozMin
# (trong font Gothic đậm, \x02 / \x03 lại là chữ số → giải mã theo đề trong FONT_FIXES).
CHAR_FIXES = {"\ue050": "…"}
KOZMIN_FIXES = {"\x02": "「", "\x03": "」"}
_font_fix: dict[str, dict[str, str]] = {}


def category_of(no: int, total: int = 66) -> str:
    if total <= 61:  # đề cũ 61 câu (R5 trở về trước): 1–11 / 12–31 / 32–42 / 43–61
        return "土木一般" if no <= 11 else "専門土木" if no <= 31 else "法規" if no <= 42 else "施工管理"
    if no <= 16:
        return "土木一般"
    if no <= 36:
        return "専門土木"
    if no <= 47:
        return "法規"
    return "施工管理"


@dataclass
class Ch:
    c: str
    x0: float
    x1: float
    y0: float
    y1: float
    bold: bool = False
    ruby: list = field(default_factory=list)  # [(x0, text)]

    @property
    def xc(self):
        return (self.x0 + self.x1) / 2


@dataclass
class Row:
    chars: list[Ch]

    @property
    def y0(self):
        return min(c.y0 for c in self.chars)

    @property
    def y1(self):
        return max(c.y1 for c in self.chars)

    @property
    def x0(self):
        return min(c.x0 for c in self.chars)

    @property
    def text(self):
        return "".join(c.c for c in self.chars)


def page_rows(page: pymupdf.Page, skip_rects: list[pymupdf.Rect]) -> list[Row]:
    base: list[Ch] = []
    ruby_frags = []
    for b in page.get_text("rawdict")["blocks"]:
        for line in b.get("lines", []):
            for s in line["spans"]:
                txt = "".join(ch["c"] for ch in s["chars"])
                if not txt.strip():
                    continue
                if s["size"] < RUBY_MAX_SIZE and KANA_RE.match(txt):
                    ruby_frags.append((pymupdf.Rect(s["bbox"]), txt.replace("　", "").strip()))
                    continue
                bold = "Gothic" in s["font"] or "Heavy" in s["font"]
                small = s["size"] < RUBY_MAX_SIZE
                for ch in s["chars"]:
                    r = pymupdf.Rect(ch["bbox"])
                    if any(sr.contains(r) for sr in skip_rects):
                        continue
                    c = ch["c"]
                    c = _font_fix.get(s["font"], {}).get(c, c)
                    c = CHAR_FIXES.get(c, c)
                    if s["font"].startswith("KozMin"):
                        c = KOZMIN_FIXES.get(c, c)
                    if small and c.strip():
                        c = f"_{{{c}}}"  # chỉ số dưới (vd D60, Uc) — đánh dấu để sửa tay sang LaTeX
                    base.append(Ch(c, r.x0, r.x1, r.y0, r.y1, bold))

    # Gom thành hàng theo tâm dọc
    base.sort(key=lambda c: ((c.y0 + c.y1) / 2, c.x0))
    rows: list[Row] = []
    for c in base:
        yc = (c.y0 + c.y1) / 2
        for row in reversed(rows[-3:]):
            ryc = (row.y0 + row.y1) / 2
            if abs(ryc - yc) < 4.5:
                row.chars.append(c)
                break
        else:
            rows.append(Row([c]))
    for row in rows:
        row.chars.sort(key=lambda c: c.x0)
    rows.sort(key=lambda r: r.y0)

    # Gắn Furigana vào Kanji gần nhất của hàng ngay bên dưới
    for fr, text in ruby_frags:
        if not text:
            continue
        cands = [r for r in rows if 0 <= (r.y0 + r.y1) / 2 - fr.y1 <= 12]
        if not cands:
            continue
        row = min(cands, key=lambda r: (r.y0 + r.y1) / 2 - fr.y1)
        kanji = [c for c in row.chars if KANJI_RE.match(c.c)]
        if not kanji:
            continue
        fxc = (fr.x0 + fr.x1) / 2
        best = min(kanji, key=lambda c: abs(c.xc - fxc))
        if abs(best.xc - fxc) <= max(fr.width, 12):
            best.ruby.append((fr.x0, text, fr))
    return rows


def insert_blank_boxes(page: pymupdf.Page, rows: list[Row], skip_rects: list[pymupdf.Rect]):
    """Khung ô trống (vẽ) → ký tự giả ［　］/［イ］ chèn vào đúng vị trí trong hàng."""
    for d in page.get_drawings():
        r = pymupdf.Rect(d["rect"])
        # ô trống thật = khung chỉ có viền (không tô), nằm trong trang, ngoài vùng hình
        if d.get("type") != "s" or (d.get("width") or 0) < 0.8 or not page.rect.contains(r):
            continue
        if not ef.is_blank_box(r) or any(sr.intersects(r) for sr in skip_rects):
            continue
        for row in rows:
            if any(c.c.startswith("［") and abs(c.x0 - r.x0) < 3 for c in row.chars):
                break  # đã chèn (khung vẽ 2 lần)
            if row.y0 - 3 <= (r.y0 + r.y1) / 2 <= row.y1 + 3:
                inside = [c for c in row.chars if r.x0 - 1 <= c.xc <= r.x1 + 1]
                label = "".join(c.c for c in inside).strip("（）() 　")
                for c in inside:
                    row.chars.remove(c)
                row.chars.append(Ch(f"［{label or '　'}］", r.x0, r.x1, r.y0, r.y1, False))
                row.chars.sort(key=lambda c: c.x0)
                break


def render_chars(chars: list[Ch], missing: list[str]) -> str:
    """Ký tự → chuỗi có <ruby> (từng chữ; ghép nhóm khi 1 cụm Furigana phủ nhiều Kanji) và <strong>."""
    tokens: list[tuple[str, bool]] = []
    i = 0
    while i < len(chars):
        c = chars[i]
        if KANJI_RE.match(c.c):
            if c.ruby:
                reading = "".join(t for _, t, _ in sorted(c.ruby))
                tokens.append((f"<ruby>{c.c}<rt>{reading}</rt></ruby>", c.bold))
                i += 1
                continue
            # Kanji không có Furigana riêng: thử ghép với Kanji kề bên có cụm Furigana phủ tới
            j = i
            group = [c]
            while j + 1 < len(chars) and KANJI_RE.match(chars[j + 1].c) and not chars[j + 1].ruby:
                j += 1
                group.append(chars[j])
            nxt = chars[j + 1] if j + 1 < len(chars) and KANJI_RE.match(chars[j + 1].c) and chars[j + 1].ruby else None
            if nxt and any(fr.x0 - 2 <= group[0].xc for _, _, fr in nxt.ruby):
                group.append(nxt)
                reading = "".join(t for _, t, _ in sorted(nxt.ruby))
                tokens.append((f"<ruby>{''.join(g.c for g in group)}<rt>{reading}</rt></ruby>", c.bold))
                i = j + 2
                continue
            prev_tok = tokens[-1][0] if tokens else ""
            if prev_tok.startswith("<ruby>") and chars[i - 1].ruby and any(
                fr.x1 + 2 >= c.xc for _, _, fr in chars[i - 1].ruby
            ):
                # Furigana của chữ trước phủ sang chữ này → gộp thành ruby nhóm
                m = re.match(r"<ruby>(.+?)<rt>(.+?)</rt></ruby>", prev_tok)
                tokens[-1] = (f"<ruby>{m.group(1)}{c.c}<rt>{m.group(2)}</rt></ruby>", tokens[-1][1])
                i += 1
                continue
            missing.append(c.c)
            tokens.append((c.c, c.bold))
            i += 1
            continue
        tokens.append((c.c, c.bold and c.c.strip() != ""))
        i += 1

    # Dấu câu / khoảng trắng "trung tính": chỉ đậm khi kẹp giữa 2 chữ đậm
    NEUTRAL = set("，。、．,. 　\u2002（）()「」")
    flags = [b for _, b in tokens]
    for k, (t, b) in enumerate(tokens):
        if t in NEUTRAL or not t.strip():
            prev = next((flags[j] for j in range(k - 1, -1, -1) if tokens[j][0] not in NEUTRAL and tokens[j][0].strip()), False)
            nxt = next((flags[j] for j in range(k + 1, len(tokens)) if tokens[j][0] not in NEUTRAL and tokens[j][0].strip()), False)
            flags[k] = prev and nxt
    tokens = [(t, f) for (t, _), f in zip(tokens, flags)]

    out, in_b = [], False
    for t, b in tokens:
        if b and not in_b:
            out.append("<strong>")
            in_b = True
        elif not b and in_b:
            out.append("</strong>")
            in_b = False
        out.append(t)
    if in_b:
        out.append("</strong>")
    s = "".join(out)
    # bỏ khoảng trắng thừa giữa chữ Nhật
    s = s.replace(" ", " ").replace("　", "　")
    s = re.sub(r"(?<=[^\x00-\x7f]) +| +(?=[^\x00-\x7f])", "", s)
    s = re.sub(r"</strong>(\s*)<strong>", r"\1", s)
    s = s.replace("<strong></strong>", "")
    return s.strip()


def plain(s: str) -> str:
    return re.sub(r"<rt>.*?</rt>|<[^>]+>", "", s)


SECTION_RE = re.compile(r"種別[：:]\s*([^）)\s「」]+)")


def parse_answers(pdf: Path, kind: str = "土木") -> dict[int, list[int]]:
    """PDF 正答肢: các cột '問題番号' rồi '解答' xen kẽ nhau.

    Đề 後期 có nhiều bảng (種別：土木 / 鋼構造物塗装 / 薬液注入) trải trên nhiều trang → chỉ lấy chữ
    thuộc bảng `kind`: mỗi chữ thuộc tiêu đề 種別 gần nhất phía trên nó (theo thứ tự trang rồi toạ độ y).
    """
    doc = pymupdf.open(pdf)
    words = []
    section = None
    for p in doc:
        heads = []
        for b in p.get_text("blocks"):
            t = b[4].strip()
            m = SECTION_RE.search(t)
            if m and (t.startswith("●") or t.startswith("種別")):  # bỏ các ghi chú kiểu 「種別：土木」…
                heads.append((b[1], m.group(1)))
        heads.sort()
        for w in sorted(p.get_text("words"), key=lambda w: (round(w[1]), w[0])):
            cur = section
            for y, name in heads:
                if y <= w[1] + 1:
                    cur = name
            if cur is None or cur == kind:
                words.append((p.number, round(w[1]), w[0], w[4]))
        if heads:
            section = heads[-1][1]
    text = " ".join(w[3] for w in sorted(words))
    nums = [int(x) for x in re.findall(r"\d+", text)]
    answers: dict[int, list[int]] = {}
    # tìm các block: dãy số câu liên tiếp n..n+k rồi k+1 đáp án 1–4
    i = 0
    while i < len(nums):
        j = i
        while j + 1 < len(nums) and nums[j + 1] == nums[j] + 1:
            j += 1
        k = j - i + 1
        if k >= 5 and all(1 <= a <= 4 for a in nums[j + 1 : j + 1 + k]) and len(nums[j + 1 : j + 1 + k]) == k:
            for q, a in zip(nums[i : j + 1], nums[j + 1 : j + 1 + k]):
                answers.setdefault(q, []).append(a)
            i = j + 1 + k
        else:
            i += 1
    # Cách chính: ghép theo toạ độ x với hàng 解答 ngay bên dưới (đúng cả khi số câu nằm khối riêng
    # hoặc ô gộp nhiều đáp án); cách đọc theo chuỗi ở trên chỉ để bù.
    pos = _answers_by_position(doc, kind)
    for q, a in answers.items():
        pos.setdefault(q, a)
    return dict(sorted(pos.items()))


def _answers_by_position(doc, kind: str) -> dict[int, list[int]]:
    toks = []  # (trang, y, x giữa, số) — mỗi cụm chữ số liền nhau là 1 token
    section = None
    for p in doc:
        heads = sorted((b[1], m.group(1)) for b in p.get_text("blocks")
                       if (m := SECTION_RE.search(t := b[4].strip())) and (t.startswith("●") or t.startswith("種別")))
        for b in p.get_text("rawdict")["blocks"]:
            for l in b.get("lines", []):
                for sp in l["spans"]:
                    run = []
                    for ch in sp["chars"] + [None]:
                        c = unicodedata.normalize("NFKC", ch["c"]) if ch else ""
                        if c.isdigit() and (not run or ch["bbox"][0] - run[-1]["bbox"][2] < 2):
                            run.append(ch)
                            continue
                        if run:
                            y = run[0]["bbox"][1]
                            cur = section
                            for hy, name in heads:
                                if hy <= y + 1:
                                    cur = name
                            if cur is None or cur == kind:
                                v = int(unicodedata.normalize("NFKC", "".join(r["c"] for r in run)))
                                toks.append((p.number, y, (run[0]["bbox"][0] + run[-1]["bbox"][2]) / 2, v))
                        run = [ch] if ch and c.isdigit() else []
        if heads:
            section = heads[-1][1]
    rows: dict[tuple[int, int], list] = {}
    for pg, y, x, v in toks:
        key = next((k for k in rows if k[0] == pg and abs(k[1] - y) <= 4), (pg, round(y)))
        rows.setdefault(key, []).append((x, v))
    keys = sorted(rows)
    out: dict[int, list[int]] = {}
    for i, k in enumerate(keys):
        nums = sorted(rows[k])
        if sorted(v for _, v in nums) != [v for _, v in nums] or max(v for _, v in nums) < 5:
            continue  # không phải hàng 番号 (tăng dần)
        below = [k2 for k2 in keys[i + 1:] if k2[0] == k[0] and 0 < k2[1] - k[1] <= 30]
        if not below:
            continue
        ans = rows[below[0]]
        if not all(1 <= v <= 4 for _, v in ans):
            continue
        if not (len(ans) >= len(nums) and len(ans) <= len(nums) + 3):
            continue
        xs = [x for x, _ in nums]
        for i2, (x, q) in enumerate(nums):
            near = min(ans, key=lambda a: abs(a[0] - x))
            if abs(near[0] - x) <= 8:
                out.setdefault(q, [near[1]])
                continue
            # ô gộp: mọi đáp án nằm giữa hai số câu kề bên
            lo = xs[i2 - 1] if i2 else x - 30
            hi = xs[i2 + 1] if i2 + 1 < len(xs) else x + 30
            multi = sorted(v for ax, v in ans if lo + 8 < ax < hi - 8)
            if multi:
                out.setdefault(q, multi)
    return out


# Đề đã nạp trước khi có bước dọn rác: file lô của chúng viết theo bản nháp CHƯA dọn → giữ nguyên.
NO_CLEAN = {"R8-1", "R8-2", "R7-1", "R7-2"}
_clean = True


def parse(exam: str) -> dict[int, dict]:
    global _font_fix, _clean
    _font_fix = FONT_FIXES.get(exam, {})
    _clean = exam not in NO_CLEAN
    pdf = ef.PDF_DIR / ef.EXAM_PDFS[exam]
    with tempfile.TemporaryDirectory() as tmp:
        figs = ef.extract(pdf, Path(tmp))
    fig_rects: dict[int, list[pymupdf.Rect]] = {}
    for no, f in figs.items():
        fig_rects.setdefault(f["page"], []).append(pymupdf.Rect(f["clip"]))

    doc = pymupdf.open(pdf)
    # Toàn bộ hàng của đề theo thứ tự đọc, kèm số trang
    stream: list[tuple[int, Row]] = []
    for page in doc:
        if page.number == 0:
            continue
        skip = fig_rects.get(page.number + 1, [])
        rows = page_rows(page, skip)
        insert_blank_boxes(page, rows, skip)
        for r in rows:
            t = r.text
            if re.fullmatch(r"\s*[―－-]\s*\d+\s*[―－-]\s*", t) or t.lstrip().startswith("※"):
                continue
            if r.y0 < 70 and "問題" in t:  # dải thông báo đầu trang
                continue
            stream.append((page.number + 1, r))

    questions: dict[int, dict] = {}
    cur = None
    for pg, row in stream:
        m = re.match(r"\s*【\s*No\s*[.．]\s*(\d+)\s*】", row.text)
        if m:
            cur = {"no": int(m.group(1)), "page": pg, "rows": []}
            questions[cur["no"]] = cur
            # bỏ phần tiêu đề 【No. X】 khỏi hàng
            cut = row.text.index("】") + 1
            n = 0
            for idx, c in enumerate(row.chars):
                n += len(c.c)
                if n >= cut:
                    row = Row(row.chars[idx + 1 :])
                    break
        if cur is not None and row.chars:
            cur["rows"].append(row)

    answers = parse_answers(ROOT / "2KYU ĐỀ THI" / ANSWER_PDFS[exam])
    out = {}
    for no, q in sorted(questions.items()):
        missing: list[str] = []
        stem_parts: list[str] = []
        options: dict[int, list[str]] = {}
        col_x: list[float] | None = None
        cur_opt = None
        for row in q["rows"]:
            t = row.text.strip()
            first = t[:1]
            labels = re.findall(r"[（(]([イロハニ])[）)]", t)
            if cur_opt is None and len(labels) >= 3 and len(plain(t)) <= 24:
                # tiêu đề cột (イ)(ロ)(ハ)(ニ) của đáp án dạng tổ hợp
                col_x = []
                for lab in labels:
                    xs = [c.xc for c in row.chars if c.c == lab]
                    col_x.append(xs[0] if xs else 0)
                continue
            if first in OPT_MARK:
                cur_opt = OPT_MARK[first]
                body = row.chars[1:]
                options[cur_opt] = []
                options[cur_opt].append(render_option(body, col_x, missing))
                continue
            if cur_opt is not None:
                options[cur_opt].append(render_option(row.chars, col_x, missing))
                continue
            seg = render_chars(row.chars, missing)
            if stem_parts and (
                re.match(r"^(<strong>)?[・①②③④⑤⑥⑦⑧⑨⑩]", seg)
                or (seg.startswith("［") and stem_parts[-1].endswith("。"))  # tiêu đề cột bảng
            ):
                stem_parts.append("\n" + seg)
            else:
                stem_parts.append(seg)
        opts = []
        for k in range(1, 5):
            parts = options.get(k, [])
            if col_x:
                opts.append(merge_columns(parts))
            else:
                opts.append("".join(parts).strip())
        ans = answers.get(no, [])
        q_ja = re.sub(r"</strong>(\s*)<strong>", r"\1", "".join(stem_parts)).strip()
        auto: list[str] = []
        if _clean:
            q_ja, opts, _cols, auto = clean_question(q_ja, opts)
        out[no] = {
            "question_number": no,
            "page": q["page"],
            "category": category_of(no, max(questions)),
            "question_ja": q_ja,
            "options_ja": opts,
            "auto_fixes": auto,
            "answers": ans,
            "correct_answer": ans[0] - 1 if len(ans) == 1 else None,
            "missing_ruby": sorted(set(missing)),
            "has_figure": no in figs,
        }
    return out


LEADER_RE = re.compile(r"\s*[…‥]{2,}\s*|\s*・{3,}\s*")
UNIT_SUP_RE = re.compile(r"(?<![$\\{])(N/mm|kg/m|mm|cm|km|m)_\{([23])\}")
VAR_SUB_RE = re.compile(r"(?<![$A-Za-z_{])([A-Za-zαβγρσθμ])_\{([0-9A-Za-z]{1,3})\}(?!_\{)")


def clean_text(s: str) -> str:
    """Dọn rác parser có quy tắc chắc chắn (dùng cho câu hỏi và đáp án)."""
    s = LEADER_RE.sub("　…　", s)
    s = UNIT_SUP_RE.sub(lambda m: f"$\\mathrm{{{m.group(1)}^{m.group(2)}}}$", s)
    s = VAR_SUB_RE.sub(lambda m: f"${m.group(1)}_{{{m.group(2)}}}$", s)
    s = re.sub(r"JIS([A-Z])(\d{4})", r"JIS \1 \2", s)
    s = s.replace("′′", "″")  # R5-1: giây góc là 2 glyph phút
    return s


def clean_question(q_ja: str, opts: list[str]) -> tuple[str, list[str], str | None, list[str]]:
    """Trả về (câu hỏi, đáp án, cols, ghi chú). cols = nhãn cột nếu đã đổi đáp án sang dạng 'イ：…　ロ：…'."""
    notes: list[str] = []
    q = clean_text(q_ja)
    o = [re.sub(r"^[⑴⑵⑶⑷]\s*", "", clean_text(x)).strip("　 ") for x in opts]
    o = [re.sub(r"^(　…　)+|(　…　)+$", "", x) for x in o]
    # khôi phục ô trống mất ngoặc: "・ハの作業" → "・［ハ］の作業" (chỉ khi đề đã có ô ［イ］ và chữ đứng riêng)
    used = set(re.findall(r"［([イロハニ])］", q))
    if used:
        kata = r"[ァ-ヶーA-Za-z]"
        q2 = re.sub(rf"(?<!{kata})(?<![［（(])([イロハニ])(?![］）)])(?!{kata})", r"［\1］", q)
        if q2 != q:
            notes.append("thêm ngoặc ô trống ［］")
            q = q2
    cols = None
    m = re.search(r"(。)\s*((［?イ］?)(［?ロ］?)(［?ハ］?)?(［?ニ］?)?)\s*$", q)
    if m:
        labels = re.sub(r"[［］]", "", m.group(2))
        q = q[: m.start(2)].rstrip()
        notes.append(f"bỏ nhãn cột '{labels}' cuối câu")
        if all(x.count("　…　") == len(labels) - 1 and not x.startswith("イ：") for x in o if x):
            o = ["　".join(f"{labels[i]}：{part}" for i, part in enumerate(x.split("　…　"))) for x in o]
            cols = labels
            notes.append(f"đáp án → dạng {labels[0]}：…")
        else:
            notes.append(f"KHÔNG tự tách được cột {labels} — kiểm tra tay")
    if q != q_ja or o != list(opts):
        notes.append("đã dọn: dấu dẫn / ⑴ / chỉ số → KaTeX")
    return q, o, cols, notes


def render_option(chars: list[Ch], col_x, missing) -> str | list:
    if not col_x:
        parts, cur = [], []
        for c in chars:
            if cur and c.x0 - cur[-1].x1 > 18:
                parts.append(cur)
                cur = []
            cur.append(c)
        if cur:
            parts.append(cur)
        return "　…　".join(render_chars(p, missing) for p in parts)
    # đáp án tổ hợp: chia ký tự vào cột gần nhất
    cells: list[list[Ch]] = [[] for _ in col_x]
    for c in chars:
        # chọn cột có điểm bắt đầu gần nhất phía trái ký tự
        left = [i for i, x in enumerate(col_x) if x - 12 <= c.x0]
        k = max(left) if left else 0
        cells[k].append(c)
    return [render_chars(cell, missing).strip("…‥・ ") for cell in cells]


def merge_columns(parts: list) -> str:
    if not parts:
        return ""
    cols = ["" for _ in parts[0]]
    for p in parts:
        for i, cell in enumerate(p):
            cols[i] += cell
    return "　".join(f"{COL_LABELS[i]}：{c.strip()}" for i, c in enumerate(cols))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--exam", default="R8-1")
    ap.add_argument("--from", dest="start", type=int, default=1)
    ap.add_argument("--to", dest="end", type=int, default=999)
    ap.add_argument("--plain", action="store_true", help="in bản chữ thuần (không ruby) để đọc nhanh")
    ap.add_argument("--force", action="store_true", help="ghi đè draft.json dù đề đã có file lô")
    args = ap.parse_args()

    data = parse(args.exam)
    out_dir = ROOT / "scripts" / "output" / args.exam
    out_dir.mkdir(parents=True, exist_ok=True)
    has_batches = any((ROOT / "scripts" / "data" / args.exam).glob("batch_*.json"))
    if has_batches and not args.force:
        print(f"⚠ {args.exam} đã có file lô → KHÔNG ghi đè draft.json (replace trong lô viết theo bản nháp cũ). "
              "Chỉ in xem trước; dùng --force nếu thật sự muốn.")
    else:
        (out_dir / "draft.json").write_text(json.dumps(data, ensure_ascii=False, indent=1), encoding="utf-8")

    for no, q in data.items():
        if not (args.start <= no <= args.end):
            continue
        f = plain if args.plain else (lambda s: s)
        print(f"\n=== No.{no}  [{q['category']}]  p{q['page']}  đáp án={q['answers']}  hình={q['has_figure']}"
              f"  thiếu_ruby={q['missing_ruby']}" + (f"  tự_dọn={q['auto_fixes']}" if q.get("auto_fixes") else ""))
        print(f(q["question_ja"]))
        for i, o in enumerate(q["options_ja"], 1):
            print(f"  ({i}) {f(o)}")


if __name__ == "__main__":
    main()
