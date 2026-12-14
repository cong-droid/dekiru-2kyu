"""
Tìm ký tự có thể bị lỗi mã hoá font trong PDF đề (ToUnicode sai) và vẽ mỗi glyph ra một ô ảnh để đọc chữ thật.

    scripts/.venv/Scripts/python scripts/font_glyphs.py --exam R7-2
    → scripts/output/<đề>/glyphs.png  (nhãn = ký tự PDF đang báo, ảnh = chữ in thật)

Bỏ qua ký tự đã có trong FONT_FIXES của đề (chỉ hiện phần chưa giải mã). Xét: font subset trùng tên (PyMuPDF thêm dấu "." cuối tên) với ký tự ASCII; ký tự điều khiển / vùng riêng (PUA);
mọi ký tự của font ký hiệu (tên chứa "PI", vd dấu trừ hiện thành 挨).
Đọc ảnh rồi ghi bảng giải mã vào FONT_FIXES trong parse_exam.py (chỉ các ký tự chắc chắn là chữ số/nhãn,
bỏ qua chữ cái là tên biến in nghiêng như e, V, w…), rồi chạy lại parse_exam.py.
"""

from __future__ import annotations

import argparse
import collections

import pymupdf

import extract_figures as ef
from parse_exam import CHAR_FIXES, FONT_FIXES, KOZMIN_FIXES, ROOT


def suspicious(font: str, c: str, known: dict) -> bool:
    o = ord(c)
    if c in known.get(font, {}) or c in CHAR_FIXES or (font.startswith("KozMin") and c in KOZMIN_FIXES):
        return False
    if o < 32 or 0xE000 <= o <= 0xF8FF:
        return True
    if "PI" in font and c.strip():  # font ký hiệu (Pi font, vd ZZ-PIStd-819): dấu −, ± … hay ra chữ Hán bất kỳ
        return True
    return font.endswith(".") and 33 <= o < 127


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--exam", required=True)
    args = ap.parse_args()

    doc = pymupdf.open(ef.PDF_DIR / ef.EXAM_PDFS[args.exam])
    first: dict[tuple[str, str], tuple[int, pymupdf.Rect]] = {}
    count: collections.Counter = collections.Counter()
    for page in doc:
        for b in page.get_text("rawdict")["blocks"]:
            for line in b.get("lines", []):
                for s in line["spans"]:
                    for ch in s["chars"]:
                        key = (s["font"], ch["c"])
                        if suspicious(*key, FONT_FIXES.get(args.exam, {})):
                            count[key] += 1
                            first.setdefault(key, (page.number, pymupdf.Rect(ch["bbox"])))
    if not first:
        print(f"{args.exam}: không thấy ký tự nghi lỗi font.")
        return

    cols, cw, ch_ = 5, 180, 64
    keys = sorted(first)
    out = pymupdf.open()
    pg = out.new_page(width=cols * cw, height=ch_ * ((len(keys) + cols - 1) // cols) + 10)
    for i, key in enumerate(keys):
        pn, r = first[key]
        clip = pymupdf.Rect(r.x0 - 14, r.y0 - 5, r.x1 + 14, r.y1 + 5)
        x, y = (i % cols) * cw, (i // cols) * ch_ + 5
        pg.insert_text((x + 4, y + 18), f"{key[1]!r}", fontsize=11)
        pg.insert_text((x + 4, y + 34), f"x{count[key]} p{pn + 1}", fontsize=7)
        pg.insert_text((x + 4, y + 46), key[0][:16], fontsize=6)
        pg.insert_image(pymupdf.Rect(x + 70, y, x + cw - 6, y + ch_ - 8), pixmap=doc[pn].get_pixmap(clip=clip, dpi=300))
    dst = ROOT / "scripts" / "output" / args.exam / "glyphs.png"
    dst.parent.mkdir(parents=True, exist_ok=True)
    out[0].get_pixmap(dpi=110).save(dst)
    for key in keys:
        print(f"  {key[0]:<28} {key[1]!r:<10} x{count[key]}")
    print(f"→ {dst.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
