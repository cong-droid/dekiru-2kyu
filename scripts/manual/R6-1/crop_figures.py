"""Cắt hình R6-1 theo toạ độ đọc tay trên ảnh trang 150 dpi (PDF không có lớp chữ nên extract_figures không dò được).

Chạy: scripts/.venv/Scripts/python scripts/manual/R6-1/crop_figures.py [--upload]
Ghi scripts/output/R6-1/qNN.png (DPI như extract_figures) + figures.json cùng định dạng.
--upload: gọi extract_figures.upload_and_update (upload Storage + cập nhật image_url), không sửa script dự án.
"""
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "scripts"))
import extract_figures as ef  # noqa: E402
import pymupdf  # noqa: E402

# số câu → (trang, khung px trên ảnh 150 dpi: x0, y0, x1, y1)
BOXES = {
    1: (2, (455, 375, 875, 605)),
    2: (3, (380, 250, 965, 625)),
    3: (4, (390, 290, 870, 555)),
    4: (4, (490, 945, 775, 1170)),
    5: (5, (445, 335, 790, 430)),
    48: (18, (255, 375, 1090, 720)),
    50: (19, (365, 250, 965, 670)),
    55: (20, (348, 1030, 972, 1290)),
    62: (23, (378, 830, 865, 1070)),
    65: (26, (445, 230, 815, 565)),
}

doc = pymupdf.open(ef.PDF_DIR / ef.EXAM_PDFS["R6-1"])
out = ROOT / "scripts" / "output" / "R6-1"
found = {}
for no, (pg, box) in BOXES.items():
    clip = pymupdf.Rect(*(v * 72 / 150 for v in box))
    name = f"q{no:02d}.png"
    doc[pg - 1].get_pixmap(clip=clip, dpi=ef.DPI).save(out / name)
    found[no] = {"file": name, "page": pg, "includes_options": False,
                 "size_pt": [round(clip.width), round(clip.height)], "clip": [round(v, 1) for v in clip]}
    print(f"No.{no:<3} trang {pg:<3} {name} {found[no]['size_pt']}")
if "--upload" in sys.argv:
    ef.upload_and_update("R6-1", found, out)
(out / "figures.json").write_text(json.dumps(found, ensure_ascii=False, indent=2), encoding="utf-8")
