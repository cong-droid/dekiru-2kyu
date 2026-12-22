# Quy trình nạp một đề thi mới (vd. R6-2)

Mã đề: `R<năm>-1` = 前期, `R<năm>-2` = 後期 (PDF khai báo trong `EXAM_PDFS` của `extract_figures.py`).
Nguồn duy nhất cho mỗi đề là 2 file `2KYU ĐỀ THI/2q-doboku-r<năm>-<zenki|koki>-mondai.pdf` + `-seitou.pdf`.
Đáp án chỉ lấy bảng **種別：土木**. Mọi lệnh chạy từ thư mục gốc dự án, Python = `scripts/.venv/Scripts/python`.

## Tình trạng các đề

| Đề | Câu | Trạng thái / lưu ý PDF |
|---|---|---|
| R8-1, R8-2, R7-1, R7-2, R6-2 | 66 | Đã nạp + verify. Draft cũ giữ nguyên (`NO_CLEAN` trong `parse_exam.py`), **không** chạy lại parse_exam |
| R5-2 | 61 | Đã nạp + verify. Font lỗi: chữ số `K L T S Q M` = 1 2 3 4 5 8, nhãn イロハニ = `N O P W`, `U V` = ′ ″, 挨 = −, 葵 = ±. Đáp án No.12 = **[3, 4]** (ô gộp) → lô ghi `"answer": 3`, check_exam / verify_db chấp nhận. No.31 dựng tay bảng + `cols` |
| R5-1 | 61 | Đã nạp + verify. Font lỗi: chữ số `< @ S R I U`, nhãn イロハニ = `L N M T`, `Q` = ′ (giây ″ = 2 glyph ′, gộp trong `clean_text`). No.55 dựng tay công thức `\frac` |
| R4-2 | 61 | Font lỗi: nhãn イロハニ = `L N M X`, chữ số, 挨 |
| R6-1 | 66 | Đã nạp + verify. **PDF không có lớp chữ** (chữ là nét vẽ): `draft.json` gõ tay từ ảnh trang, hình cắt theo toạ độ đọc tay (`extract_figures.py` không thấy hình nào) → **không** chạy lại parse_exam / extract_figures (sẽ xoá ảnh, ghi đè figures.json). dựng lại bằng `scripts/manual/R6-1/build_draft.py` (từ `src.txt` gõ tay) và `scripts/manual/R6-1/crop_figures.py [--upload]` |

Chuyên đề (`category_of`): đề 66 câu 1–16 土木一般 · 17–36 専門土木 · 37–47 法規 · 48–66 施工管理;
đề 61 câu 1–11 · 12–31 · 32–42 · 43–61.

## 1. Chuẩn bị (phiên chính của đề)
1. Kiểm tra Supabase chưa có đề / câu của đề này (bảng `exams` theo `year_label`). Nếu đã có câu,
   nội dung có thể bị chép nhầm từ đề khác: so bằng `verify_db.py` rồi dùng `export_sql.py --update`.
2. **Giải mã font lỗi** (bắt buộc với đề có font lỗi — số sai trông vẫn hợp lý nên rất dễ lọt):
   `scripts/font_glyphs.py --exam <ĐỀ>` → xem `scripts/output/<ĐỀ>/glyphs.png` (nhãn = ký tự PDF báo, ảnh = chữ
   thật). Ghi các ký tự chắc chắn là chữ số / nhãn イロハニ / dấu vào `FONT_FIXES[<ĐỀ>]` trong `parse_exam.py`;
   chữ cái in nghiêng là tên biến (e, V, w, P…) thì để nguyên. Lặp tới khi chỉ còn ký tự không phải số / nhãn.
3. `scripts/parse_exam.py --exam <ĐỀ>` → `scripts/output/<ĐỀ>/draft.json`. Parser **tự dọn**: dấu dẫn `……` → `　…　`,
   tiền tố ⑴, chỉ số → KaTeX (`$v_{1}$`, `$\mathrm{N/mm^2}$`), `JIS A 5308`, nhãn イロハニ dính cuối câu (bỏ + đổi
   đáp án sang `イ：…　ロ：…`), ô trống mất ngoặc `ハ` → `［ハ］`. Dòng `tự_dọn=` cho biết câu nào đã dọn;
   "KHÔNG tự tách được cột" → phiên lô xử lý tay. Kiểm tra: đủ câu, mỗi câu 1 đáp án (trừ ô gộp như R5-2 No.12).
   Parser từ chối ghi đè draft.json khi đề đã có file lô (`--force` nếu thật sự cần — phải soát lại mọi `replace`).
4. `scripts/extract_figures.py --exam <ĐỀ>` cắt hình → `scripts/output/<ĐỀ>/qNN.png`; xem nhanh từng ảnh
   (cắt thiếu / lấn chữ). Upload (`--upload`, cần `SUPABASE_SERVICE_ROLE_KEY`) để sau khi người dùng chạy SQL.
5. Mở 4 phiên lô song song (mục 4), mỗi phiên một chuyên đề.

## 2. Lô theo chuyên đề (4 phiên song song)
| Lô | Đề 66 câu | Đề 61 câu |
|---|---|---|
| 土木一般 | 1–16 | 1–11 |
| 専門土木 | 17–36 | 12–31 |
| 法規 | 37–47 | 32–42 |
| 施工管理 | 48–66 | 43–61 |

Mỗi phiên chỉ ghi `scripts/data/<ĐỀ>/batch_AA_BB.json`. KHÔNG chạy `parse_exam.py` / `extract_figures.py`,
KHÔNG xuất SQL (phiên chính xuất một file cho cả đề). Câu 専門土木 / 施工管理 ít bẫy luật, có thể giao model rẻ hơn.

## 3. Kiểm tra + nạp (phiên chính + người dùng)
1. `scripts/check_exam.py --exam <ĐỀ>`: đủ câu, đáp án = 正答肢 đọc lại từ PDF, Furigana / thẻ HTML / KaTeX,
   ký tự rác, "Đáp án (n)" khớp, có "Từ vựng:", ảnh, số liệu so bản nháp (cảnh báo). Phải báo ✓.
2. `scripts/export_sql.py --exam <ĐỀ> --all` → **một file** `supabase/<đề>_all.sql` (từ chối nếu còn thiếu câu).
   Chạy lại `check_exam.py` để chắc file SQL khớp file lô.
3. Người dùng chạy `supabase/<đề>_all.sql` trong Supabase → SQL Editor.
4. `scripts/extract_figures.py --exam <ĐỀ> --upload` (khi người dùng đồng ý), rồi `scripts/verify_db.py --exam <ĐỀ>`
   phải báo ✓. Câu lệch → sửa file lô → `export_sql.py --exam <ĐỀ> --update <batch.json>` →
   `supabase/<đề>_fix_qAA_BB.sql` → chạy → verify lại.
5. Bản tiếng Anh: viết `scripts/data/<ĐỀ>/en_*.json` (từ vựng lấy theo `scripts/data/en_glossary.json`) →
   `scripts/export_en_sql.py --exam <ĐỀ>` → người dùng chạy `supabase/<đề>_en.sql`.
6. Commit nội dung đề (file lô + SQL) riêng với commit script. Không commit `lamweb.xlsx`, thư mục PDF.

## 4. Mẫu lời dặn cho phiên làm lô
Thay `<ĐỀ>` (vd R6-2), `<TÊN>` (vd 令和6年度 後期), `<PDF>` (vd r6-koki), `<AA>`–`<BB>`, `<CHUYÊN ĐỀ>`,
`<HÌNH>` (số câu có hình), `<GHI CHÚ>` (câu tự_dọn báo lỗi, câu nhiều đáp án…).

```
Soạn nội dung tiếng Việt cho câu No.<AA>–<BB> (<CHUYÊN ĐỀ>) của đề <ĐỀ> (<TÊN>, 種別：土木).

Nguồn DUY NHẤT: `2KYU ĐỀ THI/2q-doboku-<PDF>-mondai.pdf` và `-seitou.pdf`. Quy trình: `scripts/QUY_TRINH.md`.

1. Bản nháp tiếng Nhật có sẵn: `scripts/output/<ĐỀ>/draft.json` (ruby, `<strong>`, đáp án 0-based bảng 土木, đã tự
   dọn dấu dẫn / ⑴ / KaTeX / nhãn cột). KHÔNG chạy `parse_exam.py` / `extract_figures.py`.
   Render các trang PDF của các câu này ra PNG trong scratchpad (PyMuPDF, ~110 dpi) và đối chiếu. Chỉ sửa phần
   parser còn sai bằng `replace` (ưu tiên) / `question_ja` / `options_ja` / `cols` trong file lô: KaTeX còn sót
   (`$\bar{x}$`, `$\sin 30^\circ$`), thiếu Furigana (thêm `<ruby>` đúng cách đọc), ô ［ ］ / cột đáp án sai.
   Tự giải từng câu để xác nhận đáp án khớp 正答肢. Câu luật: giải thích theo đúng điều khoản luật Nhật.
2. Viết `scripts/data/<ĐỀ>/batch_<AA>_<BB>.json` đúng định dạng lô mẫu `scripts/data/R7-2/batch_01_10.json`:
   `question_vi`, `options_vi` (4), `explanation_vi` = "Đáp án (n) là …" + "(n) Đúng/Sai: lý do" cho cả 4 đáp án
   + "Từ vựng:" 4–5 mục `• 漢字 (かな): nghĩa`. Câu có hình (<HÌNH>): `question_vi` nhắc "hình dưới".
3. Tự kiểm: `scripts/.venv/Scripts/python scripts/check_exam.py --exam <ĐỀ>` — bỏ qua dòng THIẾU câu của lô khác,
   mọi lỗi ✗ của No.<AA>–<BB> phải hết; xem lại cảnh báo "số liệu khác bản nháp".
<GHI CHÚ>

Không sửa script, không xuất SQL, không ghi gì lên Supabase, không commit, không đổi nhánh. Chỉ chạm
`scripts/data/<ĐỀ>/batch_<AA>_<BB>.json`.

Báo cáo NGẮN (≤ 15 dòng): bảng đáp án một dòng (vd `17→2 18→4 …`), các câu đã sửa tay so với bản nháp
(số câu + 3–5 chữ lý do), cảnh báo còn lại của check_exam nếu có. Không chép lại nội dung câu.
```
