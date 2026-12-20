"""
Xuất supabase/image_sizes.sql: gắn ?w=..&h=.. (pixel) vào questions.image_url của mọi hình đã crop
trong scripts/output/<đề>/qNN.png, để QuestionImage dựng khung giữ chỗ đúng tỉ lệ ngay từ đầu.

Chỉ đọc file local, không ghi lên Supabase. Câu UPDATE chỉ đụng dòng có image_url đang trỏ đúng file đó
(so phần trước dấu ?) → chạy lại nhiều lần vẫn an toàn; đề/câu không có ảnh trên DB không bị ảnh hưởng.

    scripts/.venv/Scripts/python scripts/image_sizes_sql.py
"""

from __future__ import annotations

import extract_figures as ef

OUT = ef.ROOT / "supabase" / "image_sizes.sql"


def main() -> None:
    base = ef.load_env()["NEXT_PUBLIC_SUPABASE_URL"].rstrip("/")
    lines = [
        "-- Gắn kích thước ảnh (?w=..&h=..) vào questions.image_url — sinh bởi scripts/image_sizes_sql.py",
        "-- Chạy trong Supabase SQL Editor. Chạy lại nhiều lần vẫn an toàn.",
        "begin;",
    ]
    count = 0
    for exam in ef.EXAM_PDFS:
        files = sorted((ef.ROOT / "scripts" / "output" / exam).glob("q[0-9][0-9].png"))
        if not files:
            continue
        lines.append(f"\n-- {exam}")
        for f in files:
            no = int(f.stem[1:])
            url = ef.figure_url(base, exam, no)
            plain = url.split("?", 1)[0]
            lines.append(f"update public.questions set image_url = '{url}' "
                         f"where split_part(image_url, '?', 1) = '{plain}';")
            count += 1
    lines += [
        "commit;",
        "",
        "-- Kiểm tra: mọi ảnh đều đã có w/h (kết quả mong đợi: 0 dòng)",
        "select question_number, image_url from public.questions",
        "where image_url like '%/question-images/%' and image_url not like '%?w=%&h=%';",
        "",
    ]
    OUT.write_text("\n".join(lines), encoding="utf-8", newline="\n")
    print(f"Đã ghi {OUT.relative_to(ef.ROOT)}: {count} ảnh.")


if __name__ == "__main__":
    main()
