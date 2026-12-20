"""
Trích xuất hình vẽ / sơ đồ / bảng biểu của từng câu trong PDF đề thi, upload lên Supabase Storage
và cập nhật cột image_url của bảng questions.

Cách chạy (dùng venv của dự án):
    scripts/.venv/Scripts/python scripts/extract_figures.py --exam R8-1                 # chỉ crop
    scripts/.venv/Scripts/python scripts/extract_figures.py --exam R8-1 --upload        # crop + upload + cập nhật DB

Cài đặt lần đầu:
    python -m venv scripts/.venv && scripts/.venv/Scripts/python -m pip install pymupdf pillow

Nguyên tắc nhận diện (PDF đề là dạng vector: chữ thật + nét vẽ):
  - Mỗi câu bắt đầu bằng dòng 【No. X】, kết thúc ở câu kế tiếp hoặc cuối trang.
  - Vùng đề bài = từ tiêu đề tới dòng đáp án ⑴; vùng đáp án = từ ⑴ tới hết câu.
  - Hình = cụm nét vẽ đủ lớn trong vùng đề bài. Bỏ qua ô trống [　] trong câu điền từ
    và gạch phân số trong công thức. Sau đó nới vùng để lấy nhãn/chú thích nằm gọn trong bề ngang hình.
  - Nếu chính 4 đáp án là hình (vd. chọn biểu đồ mô-men) thì giữ cả vùng đáp án, vì thiếu thì không làm được câu.
"""

from __future__ import annotations

import argparse
import json
import re
import sys
import urllib.error
import urllib.request
from dataclasses import dataclass
from pathlib import Path

import pymupdf

ROOT = Path(__file__).resolve().parent.parent
PDF_DIR = ROOT / "2KYU ĐỀ THI"
BUCKET = "question-images"


def png_size(path: Path) -> tuple[int, int] | None:
    """Kích thước (rộng, cao) pixel của file PNG, đọc từ header IHDR. None nếu không có / không phải PNG."""
    try:
        head = path.read_bytes()[:24]
    except OSError:
        return None
    if len(head) < 24 or head[:8] != b"\x89PNG\r\n\x1a\n":
        return None
    return int.from_bytes(head[16:20], "big"), int.from_bytes(head[20:24], "big")


def figure_url(base: str, exam: str, no: int) -> str:
    """URL public hình câu `no` của đề, kèm ?w=..&h=.. (pixel của scripts/output/<đề>/qNN.png nếu có)
    để app dựng khung giữ chỗ đúng tỉ lệ trước khi ảnh tải xong (QuestionImage đọc 2 tham số này)."""
    name = f"q{no:02d}.png"
    url = f"{base.rstrip('/')}/storage/v1/object/public/{BUCKET}/{exam}/{name}"
    size = png_size(ROOT / "scripts" / "output" / exam / name)
    return f"{url}?w={size[0]}&h={size[1]}" if size else url

# year_label → file PDF đề (前期 = kỳ 1, 後期 = kỳ 2)
EXAM_PDFS = {
    "R8-1": "2q-doboku-r8-zenki-mondai.pdf",
    "R8-2": "2q-doboku-r8-koki-mondai.pdf",
    "R7-1": "2q-doboku-r7-zenki-mondai.pdf",
    "R7-2": "2q-doboku-r7-koki-mondai.pdf",
    "R6-1": "2q-doboku-r6-zenki-mondai.pdf",
    "R6-2": "2q-doboku-r6-koki-mondai.pdf",
    "R5-1": "2q-doboku-r5-zenki-mondai.pdf",
    "R5-2": "2q-doboku-r5-koki-mondai.pdf",
    "R4-2": "2q-doboku-r4-koki-mondai.pdf",
}  # thứ tự = exams.order_index (export_sql.py): mới → cũ, 前期 trước 後期

HEADER_RE = re.compile(r"【\s*No\.?\s*(\d+)\s*】")
OPTION1_RE = re.compile(r"^\s*(⑴|[\(（]\s*1\s*[\)）])")

DPI = 220
PAD = 6  # pt
MIN_FIG_H = 28  # pt — cụm nét thấp hơn coi như không phải hình
MIN_FIG_W = 50


@dataclass
class Row:
    rect: pymupdf.Rect
    text: str


def text_rows(page: pymupdf.Page) -> list[Row]:
    """Gom các mảnh chữ cùng đường cơ sở thành một hàng (PDF tách chữ + Furigana thành nhiều mảnh)."""
    frags = []
    for b in page.get_text("dict")["blocks"]:
        for line in b.get("lines", []):
            t = "".join(s["text"] for s in line["spans"])
            if t.strip():
                frags.append((pymupdf.Rect(line["bbox"]), t))
    frags.sort(key=lambda f: ((f[0].y0 + f[0].y1) / 2, f[0].x0))
    rows: list[list[tuple[pymupdf.Rect, str]]] = []
    for r, t in frags:
        yc = (r.y0 + r.y1) / 2
        if rows:
            last = rows[-1]
            lyc = sum((x[0].y0 + x[0].y1) / 2 for x in last) / len(last)
            if abs(yc - lyc) < 3 and abs(r.height - last[0][0].height) < 4:
                last.append((r, t))
                continue
        rows.append([(r, t)])
    out = []
    for row in rows:
        row.sort(key=lambda f: f[0].x0)
        rect = pymupdf.Rect(row[0][0])
        for r, _ in row[1:]:
            rect |= r
        out.append(Row(rect, "".join(t for _, t in row)))
    return out


def is_blank_box(r: pymupdf.Rect) -> bool:
    """Ô trống [　] trong câu điền từ."""
    return 7 < r.height < 22 and 12 < r.width < 90


def is_tiny_line(r: pymupdf.Rect) -> bool:
    """Gạch phân số / gạch chân ngắn."""
    return r.height < 2 and r.width < 45


def cluster(rects: list[pymupdf.Rect], gap: float = 22) -> list[pymupdf.Rect]:
    groups: list[pymupdf.Rect] = []
    for r in sorted(rects, key=lambda r: r.y0):
        grown = pymupdf.Rect(r.x0 - gap, r.y0 - gap, r.x1 + gap, r.y1 + gap)
        hit = [g for g in groups if g.intersects(grown)]
        merged = pymupdf.Rect(r)
        for g in hit:
            merged |= g
            groups.remove(g)
        groups.append(merged)
    # gộp lặp cho tới khi ổn định
    changed = True
    while changed:
        changed = False
        for i in range(len(groups)):
            for j in range(i + 1, len(groups)):
                a, b = groups[i], groups[j]
                if pymupdf.Rect(a.x0 - gap, a.y0 - gap, a.x1 + gap, a.y1 + gap).intersects(b):
                    groups[i] = a | b
                    groups.pop(j)
                    changed = True
                    break
            if changed:
                break
    return groups


def figure_clusters(drawings: list[pymupdf.Rect], region: pymupdf.Rect) -> list[pymupdf.Rect]:
    inside = [d for d in drawings if region.contains(d) or (d & region).get_area() > 0.6 * max(d.get_area(), 1)]
    # nét tràn xuống dưới vùng là của hình câu sau (vd nét gạch chéo có khung bao lớn) → bỏ
    inside = [d for d in inside if d.y1 <= region.y1 + 2]
    core = [d for d in inside if not is_blank_box(d) and not is_tiny_line(d)]
    out = []
    for c in cluster(core):
        if c.height < MIN_FIG_H or c.width < MIN_FIG_W:
            continue
        # Hàng chấm dẫn "……" trong đáp án dạng bảng chỉ là các nét ngang → không phải hình
        if not any(d.height >= 6 for d in core if c.contains(d)):
            continue
        out.append(c)
    return out


def grow_with_context(box: pymupdf.Rect, drawings, rows: list[Row], region: pymupdf.Rect) -> pymupdf.Rect:
    """Nới vùng hình để lấy: mọi nét vẽ chạm vào hình + nhãn/chú thích nằm gọn trong bề ngang hình."""
    box = pymupdf.Rect(box)
    for _ in range(10):
        before = pymupdf.Rect(box)
        near = pymupdf.Rect(box.x0 - 10, box.y0 - 10, box.x1 + 10, box.y1 + 10)
        for d in drawings:
            if region.contains(d) and d.intersects(near):
                box |= d
        for row in rows:
            r = row.rect
            if not region.contains(r) or HEADER_RE.search(row.text):
                continue
            inside_x = r.x0 >= box.x0 - 25 and r.x1 <= box.x1 + 25
            v_gap = max(box.y0 - r.y1, r.y0 - box.y1, 0)
            if r.intersects(box) and inside_x:
                box |= r
            elif inside_x and v_gap <= 16:
                box |= r
        if box == before:
            break
    return box


def extract(pdf_path: Path, out_dir: Path) -> dict[int, dict]:
    doc = pymupdf.open(pdf_path)
    out_dir.mkdir(parents=True, exist_ok=True)
    for old in out_dir.glob("q*.png"):
        old.unlink()
    found: dict[int, dict] = {}

    for page in doc:
        rows = text_rows(page)
        headers = [(int(m.group(1)), row.rect) for row in rows if (m := HEADER_RE.search(row.text))]
        if not headers:
            continue
        # Nới mỗi nét 0.5pt: đường kẻ ngang/dọc (vd kẻ bảng) có cao/rộng = 0 bị PyMuPDF coi là rect rỗng
        drawings = [pymupdf.Rect(d["rect"]) + (-0.5, -0.5, 0.5, 0.5) for d in page.get_drawings()]
        footer_y = min((r.rect.y0 for r in rows if re.fullmatch(r"\s*[―－-]\s*\d+\s*[―－-]\s*", r.text)), default=page.rect.y1 - 40)

        for i, (no, hrect) in enumerate(headers):
            end_y = headers[i + 1][1].y0 - 4 if i + 1 < len(headers) else footer_y - 4
            span = pymupdf.Rect(page.rect.x0, hrect.y0 - 2, page.rect.x1, end_y)
            opt_rows = [r for r in rows if span.contains(r.rect) and OPTION1_RE.match(r.text)]
            opt_y = min((r.rect.y0 for r in opt_rows), default=end_y) - 2
            stem = pymupdf.Rect(span.x0, span.y0, span.x1, opt_y)
            options = pymupdf.Rect(span.x0, opt_y, span.x1, end_y)

            stem_figs = figure_clusters(drawings, stem)
            opt_figs = figure_clusters(drawings, options)
            if not stem_figs and not opt_figs:
                continue

            region = span if opt_figs else stem
            box = None
            for f in stem_figs + opt_figs:
                box = f if box is None else box | f
            box = grow_with_context(box, drawings, rows, region)
            # Dòng chữ đề phía trên hình bị kéo vào (qua Furigana của nó, vd R6-2 No.22, hay chuỗi dòng cùng
            # bề ngang, vd R7-1 No.5): dòng tràn ra ngoài bề ngang hình hoặc kết thúc bằng 。/， nằm ở phần
            # trên khung → cắt dưới nó. (Không dùng mép nét vẽ: khung bao pattern gạch chéo vượt lên cả chữ.)
            cut_y = None
            for r in ([] if opt_figs else rows):  # đáp án là hình: giữ nguyên
                rr = r.rect
                if not region.contains(rr) or rr.y1 <= box.y0 or rr.y1 > box.y0 + 0.4 * box.height:
                    continue
                if rr.x0 < box.x0 - 25 or rr.x1 > box.x1 + 25 or r.text.rstrip()[-1:] in "。，、":
                    cut_y = max(cut_y or 0, rr.y1 + 1)
            if opt_figs:
                # đáp án là hình: giữ trọn khu vực đáp án (kể cả nhãn ⑴～⑷)
                for r in rows:
                    if options.contains(r.rect):
                        box |= r.rect
            # không lấn vào dòng tiêu đề câu hỏi
            box.y0 = max(box.y0, hrect.y1 + 1)
            clip = pymupdf.Rect(box.x0 - PAD, box.y0 - PAD, box.x1 + PAD, box.y1 + PAD) & page.rect
            if cut_y is not None:
                clip.y0 = max(clip.y0, cut_y)
            # không lấn sang tiêu đề câu kế tiếp (nếu không, parse_exam bỏ mất câu đó)
            clip.y1 = min(clip.y1, end_y + 2)

            name = f"q{no:02d}.png"
            page.get_pixmap(clip=clip, dpi=DPI).save(out_dir / name)
            found[no] = {
                "file": name,
                "page": page.number + 1,
                "includes_options": bool(opt_figs),
                "size_pt": [round(clip.width), round(clip.height)],
                "clip": [round(v, 1) for v in clip],
            }
    return found


# ---------------- Supabase ----------------

def load_env() -> dict[str, str]:
    env = {}
    for line in (ROOT / ".env.local").read_text(encoding="utf-8").splitlines():
        line = line.strip()
        if line and not line.startswith("#") and "=" in line:
            k, v = line.split("=", 1)
            env[k.strip()] = v.strip().strip('"').strip("'")
    return env


def http(method: str, url: str, key: str, body: bytes | None = None, headers: dict | None = None):
    h = {"apikey": key, "Authorization": f"Bearer {key}"}
    h.update(headers or {})
    req = urllib.request.Request(url, data=body, method=method, headers=h)
    try:
        with urllib.request.urlopen(req, timeout=60) as res:
            raw = res.read()
            return res.status, (json.loads(raw) if raw and raw[:1] in b"[{" else raw)
    except urllib.error.HTTPError as e:
        return e.code, e.read().decode("utf-8", "replace")


def upload_and_update(exam_label: str, found: dict[int, dict], out_dir: Path) -> None:
    env = load_env()
    base = env["NEXT_PUBLIC_SUPABASE_URL"].rstrip("/")
    key = env.get("SUPABASE_SERVICE_ROLE_KEY")
    if not key:
        sys.exit("Thiếu SUPABASE_SERVICE_ROLE_KEY trong .env.local")

    # Bucket: tạo (public) nếu chưa có
    st, info = http("GET", f"{base}/storage/v1/bucket/{BUCKET}", key)
    if st != 200:
        st, res = http("POST", f"{base}/storage/v1/bucket", key,
                       json.dumps({"id": BUCKET, "name": BUCKET, "public": True}).encode(),
                       {"Content-Type": "application/json"})
        print(f"Tạo bucket {BUCKET}: HTTP {st}")
        if st >= 300:
            sys.exit(f"Không tạo được bucket: {res}")
    elif not info.get("public"):
        print(f"⚠ Bucket {BUCKET} đang PRIVATE — app sẽ không tải được ảnh qua public URL.")

    # 1) Upload ảnh (ghi đè nếu đã có)
    uploaded = []
    for no in sorted(found):
        name = found[no]["file"]
        path = f"{exam_label}/{name}"
        st, res = http("POST", f"{base}/storage/v1/object/{BUCKET}/{path}", key,
                       (out_dir / name).read_bytes(),
                       {"Content-Type": "image/png", "x-upsert": "true", "Cache-Control": "max-age=3600"})
        if st >= 300:
            print(f"  ✗ upload {path}: HTTP {st} {res}")
            continue
        found[no]["url"] = figure_url(base, exam_label, no)
        uploaded.append(no)
    print(f"\nĐã upload {len(uploaded)} ảnh vào {BUCKET}/{exam_label}/")

    # 2) Cập nhật image_url trong bảng questions
    grant_hint = (
        "\n⚠ service_role chưa có quyền trên bảng. Chạy trong Supabase SQL Editor rồi chạy lại script:\n"
        "    grant select on public.exams to service_role;\n"
        "    grant select, update on public.questions to service_role;"
    )
    st, exams = http("GET", f"{base}/rest/v1/exams?select=id,title&year_label=eq.{exam_label}", key)
    if st == 403 or (st >= 400 and "42501" in str(exams)):
        sys.exit(grant_hint)
    if st != 200 or not exams:
        sys.exit(f"Không tìm thấy đề có year_label = {exam_label}: {exams}")
    exam_id = exams[0]["id"]
    st, qs = http("GET", f"{base}/rest/v1/questions?select=id,question_number&exam_id=eq.{exam_id}", key)
    if st >= 300:
        sys.exit(grant_hint if "42501" in str(qs) else f"Không đọc được questions: {qs}")
    in_db = {q["question_number"] for q in qs}

    updated, not_in_db = [], []
    for no in uploaded:
        if no not in in_db:
            not_in_db.append(no)
            continue
        st, res = http("PATCH", f"{base}/rest/v1/questions?exam_id=eq.{exam_id}&question_number=eq.{no}", key,
                       json.dumps({"image_url": found[no]["url"]}).encode(),
                       {"Content-Type": "application/json", "Prefer": "return=minimal"})
        if st >= 300:
            if "42501" in str(res):
                sys.exit(grant_hint)
            print(f"  ✗ cập nhật DB câu {no}: HTTP {st} {res}")
        else:
            updated.append(no)

    print(f"Đã cập nhật image_url cho {len(updated)} câu trong DB: {', '.join(f'No.{n}' for n in updated) or '—'}")
    if not_in_db:
        print(f"Có ảnh nhưng câu chưa có trong bảng questions (chưa cập nhật): {', '.join(f'No.{n}' for n in not_in_db)}")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--exam", default="R8-1", help="year_label của đề, vd R8-1")
    ap.add_argument("--pdf", help="đường dẫn PDF (mặc định theo bảng EXAM_PDFS)")
    ap.add_argument("--upload", action="store_true", help="upload Storage + cập nhật image_url")
    args = ap.parse_args()

    pdf = Path(args.pdf) if args.pdf else PDF_DIR / EXAM_PDFS[args.exam]
    out_dir = ROOT / "scripts" / "output" / args.exam
    found = extract(pdf, out_dir)

    print(f"Đề {args.exam} — {pdf.name}")
    print(f"Các câu có hình ({len(found)}):")
    for no in sorted(found):
        f = found[no]
        note = "  (gồm cả hình đáp án)" if f["includes_options"] else ""
        print(f"  No.{no:<3} trang {f['page']:<3} {f['file']}  {f['size_pt'][0]}×{f['size_pt'][1]}pt{note}")

    if args.upload:
        upload_and_update(args.exam, found, out_dir)
    (out_dir / "figures.json").write_text(json.dumps(found, ensure_ascii=False, indent=2), encoding="utf-8")


if __name__ == "__main__":
    main()
