# Quy trình nạp một đề thi mới (vd. R7-1)

Mã đề: `R<năm>-1` = 前期, `R<năm>-2` = 後期 (PDF khai báo trong `EXAM_PDFS` của `extract_figures.py`).
Nguồn duy nhất cho mỗi đề là 2 file `2KYU ĐỀ THI/2q-doboku-r<năm>-<zenki|koki>-mondai.pdf` + `-seitou.pdf`.
Đáp án chỉ lấy bảng **種別：土木**.

## 1. Chuẩn bị (phiên chính)
1. Kiểm tra Supabase chưa có đề / câu của đề này (bảng `exams` theo `year_label`). Nếu đã có câu,
   nội dung có thể bị chép nhầm từ đề khác: so bằng `verify_db.py` rồi dùng `export_sql.py --update`.
2. **Giải mã font lỗi** (bắt buộc — PDF R7-1, R7-2, R6-2, R5-2, R4-2 có font subset ghi sai mã chữ số / nhãn,
   vd R7-1 `8`=1 nhưng R7-2 `` ` ``=7; mỗi PDF một bảng khác nhau, số sai trông vẫn hợp lý nên rất dễ lọt):
   `scripts/.venv/Scripts/python scripts/font_glyphs.py --exam R7-1` → xem `scripts/output/<đề>/glyphs.png`
   (nhãn = ký tự PDF báo, ảnh = chữ thật). Ghi các ký tự chắc chắn là chữ số / nhãn (イロハニ) vào `FONT_FIXES`
   trong `parse_exam.py`; chữ cái in nghiêng là tên biến (e, V, w, P…) thì để nguyên. Chạy lại tới khi tool chỉ
   còn ký tự không phải chữ số / nhãn (ký tự ở trang bìa / khung hướng dẫn không ảnh hưởng).
3. `scripts/.venv/Scripts/python scripts/parse_exam.py --exam R7-1` → `scripts/output/R7-1/draft.json`
   (đủ câu, mỗi câu đúng 1 đáp án; ghi lại câu có hình và câu `thiếu_ruby`).
4. `scripts/.venv/Scripts/python scripts/extract_figures.py --exam R7-1 --upload` (cần `SUPABASE_SERVICE_ROLE_KEY`)
   để đưa ảnh lên `question-images/R7-1/`. Có thể làm sau khi đã chạy SQL.

## 2. Làm theo lô 10 câu (mỗi lô một phiên, chạy song song được)
Lô: 1–10, 11–20, 21–30, 31–40, 41–50, 51–60, 61–66. Mỗi phiên chỉ ghi `scripts/data/<đề>/batch_AA_BB.json`
và `supabase/<đề>_qAA_BB.sql`, KHÔNG chạy lại `parse_exam.py` / `extract_figures.py` (dùng chung draft.json).
Dùng mẫu lời dặn ở mục 4.

## 3. Nạp + kiểm tra (người dùng + phiên chính)
1. Phiên chính xuất lại từng lô vào thư mục tạm và so với file SQL (phát hiện sửa tay), kiểm tra đủ câu, không trùng.
2. Người dùng chạy các file `supabase/<đề>_q*.sql` trong Supabase → SQL Editor theo thứ tự.
3. `scripts/.venv/Scripts/python scripts/verify_db.py --exam R7-1` phải báo ✓. Câu lệch nội dung →
   `export_sql.py --exam R7-1 --update <batch.json>` → file `supabase/<đề>_fix_qAA_BB.sql` → chạy → verify lại.
4. Commit: 1 commit cho script (nếu có sửa), 1 commit cho nội dung đề. Không commit `lamweb.xlsx`, thư mục PDF.

## 4. Mẫu lời dặn cho phiên làm lô
Thay `<ĐỀ>` (vd R7-1), `<TÊN>` (vd 令和7年度 前期), `<PDF>` (vd r7-zenki), `<AA>`–`<BB>`, `<HÌNH>`, `<GHI CHÚ>`.

```
Soạn nội dung câu No.<AA>–<BB> của đề <ĐỀ> (<TÊN>, 種別：土木) và xuất file SQL.

Nguồn DUY NHẤT: `2KYU ĐỀ THI/2q-doboku-<PDF>-mondai.pdf` và `2KYU ĐỀ THI/2q-doboku-<PDF>-seitou.pdf`.

1. Bản nháp tiếng Nhật có sẵn trong `scripts/output/<ĐỀ>/draft.json` (đủ câu; ruby, `<strong>`, đáp án 0-based
   đã đúng bảng 土木). KHÔNG chạy lại `parse_exam.py` / `extract_figures.py` (các phiên khác dùng chung thư mục).
   Render các trang PDF tương ứng ra PNG trong scratchpad (PyMuPDF) và đối chiếu từng câu. Sửa rác của parser bằng
   `question_ja` / `options_ja` / `replace` / `cols` trong file lô: nhãn cột (イロハニ) dính cuối câu → bỏ + `cols`;
   ô trống mất ngoặc → `［ハ］`; tiền tố ⑴ trong đáp án; chỉ số/mũ → KaTeX (`$P_2$`, `$\mathrm{N/mm^2}$`,
   `$\bar{x}$`, `$\sin 30^\circ$`); thiếu dấu `…` giữa các cột; thiếu Furigana → thêm `<ruby>` đúng cách đọc.
   Tự giải từng câu để xác nhận đáp án khớp 正答肢. Câu luật: giải thích dựa trên đúng điều khoản luật Nhật.
2. Viết `scripts/data/<ĐỀ>/batch_<AA>_<BB>.json` theo đúng định dạng các lô mẫu đã duyệt trong
   `scripts/data/R8-2/` (vd `batch_01_06.json`, `batch_07_16.json`): `question_vi`, `options_vi` (4 đáp án),
   `explanation_vi` = "Đáp án (n) là …" + "(n) Đúng/Sai: lý do" cho cả 4 đáp án + "Từ vựng:" 4–5 mục
   `• 漢字 (かな): nghĩa`. Câu có hình (<HÌNH>) thì `question_vi` nhắc "hình dưới".
3. `scripts/.venv/Scripts/python scripts/export_sql.py --exam <ĐỀ> scripts/data/<ĐỀ>/batch_<AA>_<BB>.json`
   → `supabase/<đề thường>_q<AA>_<BB>.sql`. Có lỗi kiểm tra thì sửa file lô rồi chạy lại.
<GHI CHÚ>

Không sửa script nào, không ghi gì lên Supabase, không commit, không đổi nhánh. Chỉ chạm
`scripts/data/<ĐỀ>/batch_<AA>_<BB>.json` và file SQL của lô.

Xong khi: file SQL sinh ra không lỗi; báo lại bảng đáp án kèm ý chính từng câu và những chỗ đã sửa tay so với bản nháp.
```
