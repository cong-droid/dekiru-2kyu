-- =====================================================================
-- Dekiru 2kyu — 令和6年度 前期 (Reiwa 6 - Kỳ trước) · R6-1 · No.1 ～ No.66
-- Nguồn: 2q-doboku-r6-zenki-mondai.pdf + 2q-doboku-r6-zenki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.1→2, No.2→1, No.3→4, No.4→4, No.5→1, No.6→3, No.7→4, No.8→3, No.9→4, No.10→1, No.11→2, No.12→3, No.13→4, No.14→3, No.15→4, No.16→2, No.17→1, No.18→3, No.19→4, No.20→4, No.21→2, No.22→1, No.23→2, No.24→2, No.25→4, No.26→4, No.27→3, No.28→1, No.29→3, No.30→2, No.31→2, No.32→1, No.33→2, No.34→2, No.35→3, No.36→1, No.37→3, No.38→1, No.39→4, No.40→1, No.41→4, No.42→2, No.43→2, No.44→1, No.45→4, No.46→4, No.47→1, No.48→3, No.49→2, No.50→1, No.51→1, No.52→3, No.53→3, No.54→4, No.55→4, No.56→1, No.57→3, No.58→2, No.59→3, No.60→4, No.61→3, No.62→1, No.63→3, No.64→2, No.65→2, No.66→3
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn. Không đụng đề khác.
-- INSERT: đề chỉ tạo nếu chưa có; câu chỉ thêm nếu (exam_id, question_number) chưa tồn tại.
-- Ảnh: No.1, No.2, No.3, No.4, No.5, No.48, No.50, No.55, No.62, No.65 → cần upload (extract_figures.py --exam R6-1 --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select '令和6年度 前期 (Reiwa 6 - Kỳ trước)', 'R6-1', '2kyu', '1次', 66, 130, true, 5
where not exists (select 1 from public.exams where year_label = 'R6-1');

-- No.1
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 1, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>土<rt>つち</rt></ruby>の<ruby>構<rt>こう</rt></ruby><ruby>成<rt>せい</rt></ruby>を<ruby>表<rt>あらわ</rt></ruby>した<ruby>模<rt>も</rt></ruby><ruby>式<rt>しき</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>号<rt>ごう</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いて，「<ruby>土<rt>ど</rt></ruby><ruby>粒<rt>りゅう</rt></ruby><ruby>子<rt>し</rt></ruby>の<ruby>密<rt>みつ</rt></ruby><ruby>度<rt>ど</rt></ruby> $\rho_s$」を<ruby>求<rt>もと</rt></ruby>める<ruby>次<rt>つぎ</rt></ruby>の<ruby>式<rt>しき</rt></ruby>のうち，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  'Dùng các ký hiệu trong sơ đồ mô hình cấu tạo của đất ở hình dưới, công thức nào sau đây ĐÚNG để tính "khối lượng riêng của hạt đất $\rho_s$" (土粒子の密度)?',
  '[{"ja": "$\\rho_s = \\frac{m}{V}$", "vi": "$\\rho_s = \\frac{m}{V}$ (khối lượng tổng / thể tích tổng)"}, {"ja": "$\\rho_s = \\frac{m_s}{V_s}$", "vi": "$\\rho_s = \\frac{m_s}{V_s}$ (khối lượng hạt đất / thể tích hạt đất)"}, {"ja": "$\\rho_s = \\frac{V_v}{V_s}$", "vi": "$\\rho_s = \\frac{V_v}{V_s}$ (thể tích lỗ rỗng / thể tích hạt đất)"}, {"ja": "$\\rho_s = \\frac{V_w}{V_v}$", "vi": "$\\rho_s = \\frac{V_w}{V_v}$ (thể tích nước / thể tích lỗ rỗng)"}]'::jsonb,
  1,
  'Đáp án (2) là công thức đúng.
(2) Đúng: khối lượng riêng của hạt đất (土粒子の密度) là khối lượng của riêng phần hạt đất $m_s$ chia cho thể tích của riêng phần hạt đất $V_s$: $\rho_s = \frac{m_s}{V_s}$ (thường khoảng 2.6～2.7 g/cm³).
(1) Sai: $\frac{m}{V}$ là khối lượng thể tích ướt $\rho_t$ (湿潤密度) của cả khối đất gồm hạt, nước và khí (trong hình $m_a = 0$ nên $m = m_w + m_s$).
(3) Sai: $\frac{V_v}{V_s}$ là hệ số rỗng $e$ (間隙比), không có đơn vị.
(4) Sai: $\frac{V_w}{V_v}$ (× 100) là độ bão hoà $S_r$ (飽和度).
Ghi nhớ thêm: độ ẩm $w = \frac{m_w}{m_s} \times 100$ (%), khối lượng thể tích khô $\rho_d = \frac{m_s}{V}$.
Từ vựng:
• 土粒子 (どりゅうし): Hạt đất
• 密度 (みつど): Khối lượng riêng
• 模式図 (もしきず): Sơ đồ mô hình
• 間隙比 (かんげきひ): Hệ số rỗng
• 飽和度 (ほうわど): Độ bão hoà',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R6-1/q01.png'
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 1);

-- No.2
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 2, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>土<rt>つち</rt></ruby>の<ruby>粒<rt>りゅう</rt></ruby><ruby>径<rt>けい</rt></ruby><ruby>加<rt>か</rt></ruby><ruby>積<rt>せき</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ，ロに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
<ruby>粒<rt>りゅう</rt></ruby><ruby>径<rt>けい</rt></ruby><ruby>加<rt>か</rt></ruby><ruby>積<rt>せき</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>Ⓑの<ruby>土<rt>ど</rt></ruby><ruby>質<rt>しつ</rt></ruby>は，<ruby>粒<rt>りゅう</rt></ruby><ruby>径<rt>けい</rt></ruby><ruby>加<rt>か</rt></ruby><ruby>積<rt>せき</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>Ⓐの<ruby>土<rt>ど</rt></ruby><ruby>質<rt>しつ</rt></ruby>に<ruby>比<rt>くら</rt></ruby>べて
シルトの<ruby>割<rt>わり</rt></ruby><ruby>合<rt>あい</rt></ruby>は［イ］。
<ruby>礫<rt>れき</rt></ruby>の<ruby>割<rt>わり</rt></ruby><ruby>合<rt>あい</rt></ruby>は［ロ］。',
  'Tổ hợp từ điền vào các ô trống (イ), (ロ) trong đoạn văn dưới đây về đường cong cấp phối hạt của đất ở hình dưới, tổ hợp nào THÍCH HỢP?
So với đất của đường cong cấp phối Ⓐ, đất của đường cong cấp phối Ⓑ có
tỷ lệ bụi (シルト) ［イ］.
tỷ lệ sỏi (礫) ［ロ］.',
  '[{"ja": "イ：<ruby>多<rt>おお</rt></ruby>い　ロ：<ruby>多<rt>おお</rt></ruby>い", "vi": "(イ) Nhiều hơn　(ロ) Nhiều hơn"}, {"ja": "イ：<ruby>多<rt>おお</rt></ruby>い　ロ：<ruby>少<rt>すく</rt></ruby>ない", "vi": "(イ) Nhiều hơn　(ロ) Ít hơn"}, {"ja": "イ：<ruby>少<rt>すく</rt></ruby>ない　ロ：<ruby>多<rt>おお</rt></ruby>い", "vi": "(イ) Ít hơn　(ロ) Nhiều hơn"}, {"ja": "イ：<ruby>少<rt>すく</rt></ruby>ない　ロ：<ruby>少<rt>すく</rt></ruby>ない", "vi": "(イ) Ít hơn　(ロ) Ít hơn"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp đúng.
Cách đọc: trục đứng là phần trăm khối lượng lọt sàng (通過質量百分率), trục ngang là cỡ hạt (thang log). Phạm vi cỡ hạt: bụi (シルト) 0.005～0.075 mm, cát 0.075～2 mm, sỏi (礫) 2～75 mm.
(イ) Nhiều hơn: tại cỡ hạt khoảng 0.075～0.1 mm, đường Ⓑ đã lọt sàng khoảng 8～10 % (phần hạt mịn từ 0.005 mm trở lên chủ yếu là bụi), còn đường Ⓐ gần như 0 % → Ⓑ có nhiều bụi hơn.
(ロ) Nhiều hơn: tại 2 mm, đường Ⓐ đã lọt sàng 100 % (không có sỏi), còn đường Ⓑ chỉ khoảng 55 % → khoảng 45 % là sỏi → Ⓑ có nhiều sỏi hơn.
(2), (3), (4) Sai: đều có ít nhất một ô "ít hơn", trái với cách đọc đồ thị trên. Nhìn chung Ⓑ là đất cấp phối tốt (dải hạt rộng, đường thoải), Ⓐ là đất cát cấp phối kém (hạt đều, đường dốc đứng).
Từ vựng:
• 粒径加積曲線 (りゅうけいかせききょくせん): Đường cong cấp phối hạt
• 通過質量百分率 (つうかしつりょうひゃくぶんりつ): Phần trăm khối lượng lọt sàng
• 粒径 (りゅうけい): Cỡ hạt
• 礫 (れき): Sỏi
• 割合 (わりあい): Tỷ lệ',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R6-1/q02.png'
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 2);

-- No.3
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 3, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>単<rt>たん</rt></ruby><ruby>純<rt>じゅん</rt></ruby><ruby>梁<rt>ばり</rt></ruby>に<ruby>集<rt>しゅう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>Pが<ruby>作<rt>さ</rt></ruby><ruby>用<rt>よう</rt></ruby>した<ruby>時<rt>とき</rt></ruby>に<ruby>生<rt>しょう</rt></ruby>じる<ruby>曲<rt>ま</rt></ruby>げモーメントを<ruby>求<rt>もと</rt></ruby>める<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。
ただし，<ruby>梁<rt>はり</rt></ruby>の<ruby>自<rt>じ</rt></ruby><ruby>重<rt>じゅう</rt></ruby>は<ruby>考<rt>こう</rt></ruby><ruby>慮<rt>りょ</rt></ruby>しないものとする。',
  'Khi tính mô men uốn sinh ra trong dầm đơn giản ở hình dưới khi tải trọng tập trung P tác dụng, mô tả nào sau đây KHÔNG THÍCH HỢP?
Biết rằng không xét trọng lượng bản thân của dầm.',
  '[{"ja": "<ruby>最<rt>さい</rt></ruby><ruby>初<rt>しょ</rt></ruby>に<ruby>定<rt>てい</rt></ruby><ruby>義<rt>ぎ</rt></ruby>する<ruby>力<rt>ちから</rt></ruby>の<ruby>釣<rt>つり</rt></ruby><ruby>合<rt>あ</rt></ruby>い<ruby>条<rt>じょう</rt></ruby><ruby>件<rt>けん</rt></ruby>は，$\\Sigma M = 0$ である。", "vi": "Điều kiện cân bằng lực xác lập đầu tiên là $\\Sigma M = 0$."}, {"ja": "<ruby>両<rt>りょう</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>点<rt>てん</rt></ruby>の<ruby>反<rt>はん</rt></ruby><ruby>力<rt>りょく</rt></ruby>は<ruby>集<rt>しゅう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>Pに<ruby>対<rt>たい</rt></ruby>し，<ruby>支<rt>し</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>と<ruby>各<rt>かく</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>点<rt>てん</rt></ruby>までの<ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby>の<ruby>比<rt>ひ</rt></ruby><ruby>率<rt>りつ</rt></ruby>で<ruby>求<rt>もと</rt></ruby>める。", "vi": "Phản lực tại hai gối được tính theo tải trọng tập trung P và tỷ lệ giữa chiều dài nhịp với khoảng cách đến từng gối."}, {"ja": "<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>曲<rt>ま</rt></ruby>げモーメントは，<ruby>支<rt>し</rt></ruby><ruby>点<rt>てん</rt></ruby><ruby>反<rt>はん</rt></ruby><ruby>力<rt>りょく</rt></ruby>や<ruby>集<rt>しゅう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>Pを<ruby>用<rt>もち</rt></ruby>いて<ruby>点<rt>てん</rt></ruby>Cから<ruby>各<rt>かく</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>点<rt>てん</rt></ruby>までの<ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby>で<ruby>求<rt>もと</rt></ruby>める。", "vi": "Mô men uốn lớn nhất được tính bằng phản lực gối, tải trọng tập trung P và khoảng cách từ điểm C đến từng gối."}, {"ja": "この<ruby>梁<rt>はり</rt></ruby>の<ruby>曲<rt>ま</rt></ruby>げモーメント<ruby>図<rt>ず</rt></ruby>は<ruby>支<rt>し</rt></ruby><ruby>点<rt>てん</rt></ruby>ABを<ruby>底<rt>てい</rt></ruby><ruby>辺<rt>へん</rt></ruby>とした<ruby>上<rt>うわ</rt></ruby><ruby>側<rt>かわ</rt></ruby>の<ruby>長<rt>ちょう</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>形<rt>けい</rt></ruby>で<ruby>表<rt>あらわ</rt></ruby>す。", "vi": "Biểu đồ mô men uốn của dầm này là một hình chữ nhật nằm phía trên, có cạnh đáy là đoạn AB giữa hai gối."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả không thích hợp.
(4) Sai: với dầm đơn giản chịu tải tập trung P tại giữa nhịp C, mô men uốn bằng 0 tại hai gối A, B và tăng tuyến tính đến giá trị lớn nhất tại C → biểu đồ là hình TAM GIÁC (đỉnh tại C), không phải hình chữ nhật.
(1) Đúng: để tìm phản lực, trước hết lấy tổng mô men đối với một gối bằng 0 ($\Sigma M = 0$), kết hợp $\Sigma V = 0$.
(2) Đúng: $R_A = P \times \frac{b}{L}$, $R_B = P \times \frac{a}{L}$ (a, b là khoảng cách từ điểm đặt tải đến gối A, B). Ở đây tải đặt giữa nhịp nên $R_A = R_B = \frac{P}{2}$.
(3) Đúng: mô men lớn nhất tại C: $M_{max} = R_A \times \frac{L}{2} = \frac{P}{2} \times \frac{L}{2} = \frac{PL}{4}$.
Từ vựng:
• 単純梁 (たんじゅんばり): Dầm đơn giản
• 集中荷重 (しゅうちゅうかじゅう): Tải trọng tập trung
• 曲げモーメント (まげモーメント): Mô men uốn
• 反力 (はんりょく): Phản lực
• 支点 (してん): Gối tựa',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R6-1/q03.png'
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 3);

-- No.4
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 4, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>逆<rt>ぎゃく</rt></ruby>T<ruby>型<rt>がた</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>図<rt>ず</rt></ruby><ruby>形<rt>けい</rt></ruby>の<ruby>図<rt>ず</rt></ruby><ruby>心<rt>しん</rt></ruby>Gに<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。
ただし，<ruby>図<rt>ず</rt></ruby><ruby>形<rt>けい</rt></ruby>の<ruby>密<rt>みつ</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>厚<rt>あつ</rt></ruby>さは<ruby>均<rt>きん</rt></ruby><ruby>一<rt>いつ</rt></ruby>なものとする。',
  'Về trọng tâm hình học G của mặt cắt chữ T ngược ở hình dưới, mô tả nào sau đây KHÔNG THÍCH HỢP?
Biết rằng khối lượng riêng và chiều dày của hình là đồng đều.',
  '[{"ja": "<ruby>図<rt>ず</rt></ruby><ruby>心<rt>しん</rt></ruby>Gとは，その<ruby>図<rt>ず</rt></ruby><ruby>形<rt>けい</rt></ruby>の<ruby>重<rt>じゅう</rt></ruby><ruby>心<rt>しん</rt></ruby>である。", "vi": "Trọng tâm hình học G chính là trọng tâm của hình đó."}, {"ja": "<ruby>図<rt>ず</rt></ruby><ruby>心<rt>しん</rt></ruby>Gを<ruby>求<rt>もと</rt></ruby>めるときには，<ruby>図<rt>ず</rt></ruby><ruby>形<rt>けい</rt></ruby>を<ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>な<ruby>形<rt>けい</rt></ruby><ruby>状<rt>じょう</rt></ruby>の<ruby>図<rt>ず</rt></ruby><ruby>形<rt>けい</rt></ruby>に<ruby>分<rt>ぶん</rt></ruby><ruby>割<rt>かつ</rt></ruby>して<ruby>計<rt>けい</rt></ruby><ruby>算<rt>さん</rt></ruby>する。", "vi": "Khi tìm trọng tâm hình học G, chia hình thành các hình có dạng thích hợp (hình đơn giản) rồi tính toán."}, {"ja": "<ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>形<rt>けい</rt></ruby><ruby>状<rt>じょう</rt></ruby>が<ruby>長<rt>ちょう</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>形<rt>けい</rt></ruby>の<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は，<ruby>対<rt>たい</rt></ruby><ruby>角<rt>かく</rt></ruby><ruby>線<rt>せん</rt></ruby>の<ruby>交<rt>こう</rt></ruby><ruby>点<rt>てん</rt></ruby>が<ruby>図<rt>ず</rt></ruby><ruby>心<rt>しん</rt></ruby>である。", "vi": "Với mặt cắt hình chữ nhật, giao điểm của hai đường chéo là trọng tâm hình học."}, {"ja": "<ruby>図<rt>ず</rt></ruby><ruby>心<rt>しん</rt></ruby>Gは，x<ruby>軸<rt>じく</rt></ruby>，y<ruby>軸<rt>じく</rt></ruby>に<ruby>対<rt>たい</rt></ruby>する<ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>二<rt>に</rt></ruby><ruby>次<rt>じ</rt></ruby>モーメントが<ruby>共<rt>とも</rt></ruby>に0となる<ruby>直<rt>ちょっ</rt></ruby><ruby>交<rt>こう</rt></ruby><ruby>軸<rt>じく</rt></ruby>の<ruby>交<rt>こう</rt></ruby><ruby>点<rt>てん</rt></ruby>である。", "vi": "Trọng tâm hình học G là giao điểm của hai trục vuông góc mà mô men quán tính (mô men bậc hai) của mặt cắt đối với trục x, trục y đều bằng 0."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả không thích hợp.
(4) Sai: trọng tâm hình học G là giao điểm của hai trục vuông góc mà mô men TĨNH (断面一次モーメント, mô men bậc một) của mặt cắt đối với chúng bằng 0. Mô men quán tính (断面二次モーメント) là tổng $y^2 \, dA$ nên luôn dương, không bao giờ bằng 0.
(1) Đúng: khi khối lượng riêng và chiều dày đồng đều, trọng tâm hình học trùng với trọng tâm (重心).
(2) Đúng: chia chữ T ngược thành 2 hình chữ nhật, tính $y_G = \frac{\Sigma A_i y_i}{\Sigma A_i}$ (tương tự cho $x_G$).
(3) Đúng: trọng tâm của hình chữ nhật là giao điểm hai đường chéo.
Từ vựng:
• 図心 (ずしん): Trọng tâm hình học
• 重心 (じゅうしん): Trọng tâm
• 断面二次モーメント (だんめんにじモーメント): Mô men quán tính của mặt cắt
• 対角線 (たいかくせん): Đường chéo
• 分割 (ぶんかつ): Chia nhỏ',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R6-1/q04.png'
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 4);

-- No.5
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 5, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>のような<ruby>定<rt>てい</rt></ruby><ruby>常<rt>じょう</rt></ruby><ruby>流<rt>りゅう</rt></ruby>の<ruby>流<rt>なが</rt></ruby>れの<ruby>水<rt>すい</rt></ruby><ruby>路<rt>ろ</rt></ruby>において<ruby>水<rt>すい</rt></ruby><ruby>深<rt>しん</rt></ruby>H，<ruby>幅<rt>はば</rt></ruby>Bにおける<ruby>流<rt>りゅう</rt></ruby><ruby>量<rt>りょう</rt></ruby>Qを<ruby>求<rt>もと</rt></ruby>める<ruby>次<rt>つぎ</rt></ruby>の<ruby>式<rt>しき</rt></ruby>のうち，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。
ただし，<ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>速<rt>そく</rt></ruby> $v$ はマニングの<ruby>式<rt>しき</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いて<ruby>求<rt>もと</rt></ruby>めるものとし，nは<ruby>粗<rt>そ</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>係<rt>けい</rt></ruby><ruby>数<rt>すう</rt></ruby>，Iは<ruby>動<rt>どう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>勾<rt>こう</rt></ruby><ruby>配<rt>ばい</rt></ruby>を<ruby>表<rt>あらわ</rt></ruby>す。',
  'Trong kênh có dòng chảy ổn định như hình dưới, công thức nào sau đây ĐÚNG để tính lưu lượng Q ứng với chiều sâu nước H, bề rộng B?
Biết rằng vận tốc trung bình $v$ tính theo công thức Manning, n là hệ số nhám, I là độ dốc thuỷ lực.',
  '[{"ja": "$Q = \\frac{1}{n} \\times BH \\times \\left(\\frac{BH}{2H+B}\\right)^{\\frac{2}{3}} \\times I^{\\frac{1}{2}}$", "vi": "$Q = \\frac{1}{n} \\times BH \\times \\left(\\frac{BH}{2H+B}\\right)^{\\frac{2}{3}} \\times I^{\\frac{1}{2}}$"}, {"ja": "$Q = n \\times BH \\times \\left(\\frac{BH}{2H+B}\\right)^{\\frac{2}{3}} \\times I^{\\frac{1}{2}}$", "vi": "$Q = n \\times BH \\times \\left(\\frac{BH}{2H+B}\\right)^{\\frac{2}{3}} \\times I^{\\frac{1}{2}}$"}, {"ja": "$Q = \\frac{1}{n} \\times BH \\times \\left(\\frac{2H+B}{BH}\\right)^{\\frac{2}{3}} \\times I^{\\frac{1}{2}}$", "vi": "$Q = \\frac{1}{n} \\times BH \\times \\left(\\frac{2H+B}{BH}\\right)^{\\frac{2}{3}} \\times I^{\\frac{1}{2}}$"}, {"ja": "$Q = n \\times BH \\times \\left(\\frac{2H+B}{BH}\\right)^{\\frac{2}{3}} \\times I^{\\frac{1}{2}}$", "vi": "$Q = n \\times BH \\times \\left(\\frac{2H+B}{BH}\\right)^{\\frac{2}{3}} \\times I^{\\frac{1}{2}}$"}]'::jsonb,
  0,
  'Đáp án (1) là công thức đúng.
(1) Đúng: lưu lượng $Q = A \times v$. Diện tích mặt cắt ướt $A = BH$; chu vi ướt (潤辺) $S = 2H + B$ (hai thành bên và đáy); bán kính thuỷ lực $R = \frac{A}{S} = \frac{BH}{2H+B}$. Công thức Manning: $v = \frac{1}{n} R^{\frac{2}{3}} I^{\frac{1}{2}}$ → $Q = \frac{1}{n} \times BH \times \left(\frac{BH}{2H+B}\right)^{\frac{2}{3}} \times I^{\frac{1}{2}}$.
(2) Sai: hệ số nhám n nằm ở mẫu số ($\frac{1}{n}$), không nhân với n.
(3) Sai: bán kính thuỷ lực bị lật ngược ($\frac{S}{A}$ thay vì $\frac{A}{S}$).
(4) Sai: vừa nhân với n vừa lật ngược bán kính thuỷ lực.
Từ vựng:
• 流量 (りゅうりょう): Lưu lượng
• 平均流速 (へいきんりゅうそく): Vận tốc trung bình
• 粗度係数 (そどけいすう): Hệ số nhám
• 動水勾配 (どうすいこうばい): Độ dốc thuỷ lực
• 径深 (けいしん): Bán kính thuỷ lực',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R6-1/q05.png'
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 5);

-- No.6
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 6, '土木一般',
  '<ruby>土<rt>つち</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めに<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Về máy dùng để đầm nén đất, mô tả nào sau đây KHÔNG THÍCH HỢP?',
  '[{"ja": "タイヤローラは，タイヤの<ruby>接<rt>せっ</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>圧<rt>あつ</rt></ruby>を<ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>させることができる。", "vi": "Lu bánh lốp có thể thay đổi áp lực tiếp xúc của lốp với mặt đất."}, {"ja": "<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>ローラは，<ruby>自<rt>じ</rt></ruby><ruby>重<rt>じゅう</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>力<rt>りょく</rt></ruby>を<ruby>得<rt>え</rt></ruby>ることができる。", "vi": "Lu rung có thể tạo ra lực đầm lớn hơn trọng lượng bản thân."}, {"ja": "タンピングローラは，<ruby>狭<rt>せま</rt></ruby>い<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めに<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Lu chân cừu (tamping roller) được dùng để đầm nén ở những nơi chật hẹp."}, {"ja": "タンデムローラは，<ruby>主<rt>おも</rt></ruby>に<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げ<ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Lu hai bánh thép đồng trục (tandem roller) chủ yếu dùng để lu hoàn thiện."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả không thích hợp.
(3) Sai: lu chân cừu (タンピングローラ) có nhiều vấu nhô trên trống lu, là máy cỡ lớn dùng đầm nén đất dính, đất lẫn đá tảng trên diện rộng (đắp đập, đắp nền). Nơi chật hẹp dùng máy đầm cóc (ランマ), đầm bàn rung (振動コンパクタ, タンパ).
(1) Đúng: lu bánh lốp thay đổi được áp lực tiếp xúc bằng cách điều chỉnh áp suất hơi lốp và tải trọng dằn (バラスト).
(2) Đúng: lu rung dùng lực rung nên đạt lực đầm lớn hơn trọng lượng bản thân, hiệu quả với đất cát, sỏi.
(4) Đúng: lu tandem (2 bánh thép) chủ yếu dùng cho lu hoàn thiện mặt đường nhựa, nền đường.
Từ vựng:
• 締固め (しめかため): Đầm nén
• 接地圧 (せっちあつ): Áp lực tiếp xúc (lốp với mặt đất)
• 振動ローラ (しんどうローラ): Lu rung
• 転圧 (てんあつ): Lu lèn
• 仕上げ (しあげ): Hoàn thiện',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 6);

-- No.7
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 7, '土木一般',
  '<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>工<rt>こう</rt></ruby>の「<ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>」とその「<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>」の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<ruby>次<rt>つぎ</rt></ruby>のうち<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Về tổ hợp giữa "loại công tác" bảo vệ mái dốc và "mục đích" của nó, tổ hợp nào sau đây KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>種<rt>しゅ</rt></ruby><ruby>子<rt>し</rt></ruby><ruby>吹<rt>ふき</rt></ruby><ruby>付<rt>つけ</rt></ruby><ruby>工<rt>こう</rt></ruby>　…　<ruby>雨<rt>う</rt></ruby><ruby>水<rt>すい</rt></ruby>による<ruby>浸<rt>しん</rt></ruby><ruby>食<rt>しょく</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Phun hạt giống (種子吹付工)　…　Chống xói mòn do nước mưa"}, {"ja": "<ruby>筋<rt>すじ</rt></ruby><ruby>芝<rt>しば</rt></ruby><ruby>工<rt>こう</rt></ruby>　…　<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>浸<rt>しん</rt></ruby><ruby>食<rt>しょく</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Trồng cỏ theo dải (筋芝工)　…　Chống xói mòn mặt mái đất đắp"}, {"ja": "コンクリート<ruby>張<rt>ばり</rt></ruby><ruby>工<rt>こう</rt></ruby>　…　<ruby>岩<rt>がん</rt></ruby><ruby>盤<rt>ばん</rt></ruby>のはく<ruby>落<rt>らく</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Lát bê tông (コンクリート張工)　…　Chống bong tróc, rơi đá của nền đá"}, {"ja": "ブロック<ruby>積<rt>づみ</rt></ruby><ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby><ruby>工<rt>こう</rt></ruby>　…　<ruby>表<rt>ひょう</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>の<ruby>浸<rt>しん</rt></ruby><ruby>透<rt>とう</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Tường chắn xếp khối (ブロック積擁壁工)　…　Chống thấm của nước chảy tràn mặt"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp không thích hợp.
(4) Sai: tường chắn xếp khối là công trình kết cấu chịu áp lực đất, mục đích là chống sạt lở, giữ ổn định mái dốc (土圧に対抗して崩壊を防止). Chống thấm nước mặt chảy tràn là mục đích của các công tác như lát bê tông, phủ vữa/bê tông phun (モルタル・コンクリート吹付工), rãnh thoát nước mái.
(1) Đúng: phun hạt giống tạo lớp thực vật phủ toàn mặt, chống xói mòn do nước mưa, giảm phong hoá.
(2) Đúng: trồng cỏ theo dải (đặt các dải cỏ xen lớp đất đắp) dùng cho mái đất đắp, chống xói mòn mặt mái.
(3) Đúng: lát bê tông dùng cho mái nền đá có khe nứt, chống bong tróc, rơi đá và phong hoá.
Từ vựng:
• 法面保護工 (のりめんほごこう): Công tác bảo vệ mái dốc
• 浸食防止 (しんしょくぼうし): Chống xói mòn
• 擁壁 (ようへき): Tường chắn đất
• 表流水 (ひょうりゅうすい): Nước chảy tràn trên mặt
• 浸透防止 (しんとうぼうし): Chống thấm',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 7);

-- No.8
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 8, '土木一般',
  '<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Về thi công nền đắp, mô tả nào sau đây KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>は<ruby>不<rt>ふ</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>な<ruby>要<rt>よう</rt></ruby><ruby>素<rt>そ</rt></ruby>をもつ<ruby>土<rt>ど</rt></ruby><ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>であるが，<ruby>丁<rt>てい</rt></ruby><ruby>寧<rt>ねい</rt></ruby>な<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うことにより<ruby>均<rt>きん</rt></ruby><ruby>質<rt>しつ</rt></ruby>で<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>性<rt>せい</rt></ruby>の<ruby>優<rt>すぐ</rt></ruby>れた<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>として<ruby>構<rt>こう</rt></ruby><ruby>築<rt>ちく</rt></ruby>することもできる。", "vi": "Nền đắp là công trình đất có những yếu tố không ổn định, nhưng nếu thi công cẩn thận vẫn có thể xây dựng thành công trình đồng nhất và ổn định tốt."}, {"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>表<rt>ひょう</rt></ruby><ruby>土<rt>ど</rt></ruby>が<ruby>腐<rt>ふ</rt></ruby><ruby>植<rt>しょく</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>等<rt>など</rt></ruby>で<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>悪<rt>あく</rt></ruby><ruby>影<rt>えい</rt></ruby><ruby>響<rt>きょう</rt></ruby>を<ruby>及<rt>およ</rt></ruby>ぼすことが<ruby>懸<rt>け</rt></ruby><ruby>念<rt>ねん</rt></ruby>される<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>には，あらかじめ<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>な<ruby>深<rt>ふか</rt></ruby>さまではぎ<ruby>取<rt>と</rt></ruby>り，<ruby>良<rt>りょう</rt></ruby><ruby>質<rt>しつ</rt></ruby>な<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>で<ruby>置<rt>お</rt></ruby>き<ruby>換<rt>か</rt></ruby>える<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>がある。", "vi": "Khi lớp đất mặt của nền móng khối đắp là đất mùn… có thể gây ảnh hưởng xấu đến việc thi công khối đắp, cần bóc bỏ trước đến độ sâu cần thiết và thay bằng vật liệu tốt."}, {"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>の<ruby>自<rt>し</rt></ruby><ruby>然<rt>ぜん</rt></ruby><ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>が<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>の<ruby>範<rt>はん</rt></ruby><ruby>囲<rt>い</rt></ruby><ruby>内<rt>ない</rt></ruby>のときには，<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>し<ruby>時<rt>じ</rt></ruby>に<ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>量<rt>りょう</rt></ruby><ruby>調<rt>ちょう</rt></ruby><ruby>節<rt>せつ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>がある。", "vi": "Khi độ ẩm tự nhiên của vật liệu đắp nằm trong phạm vi độ ẩm thi công, cần điều chỉnh lượng nước khi san rải."}, {"ja": "<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>し<ruby>厚<rt>あつ</rt></ruby>さは，<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>，<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>，<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>と<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>要<rt>よう</rt></ruby><ruby>求<rt>きゅう</rt></ruby>される<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>度<rt>ど</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>条<rt>じょう</rt></ruby><ruby>件<rt>けん</rt></ruby>によって<ruby>左<rt>さ</rt></ruby><ruby>右<rt>ゆう</rt></ruby>される。", "vi": "Chiều dày lớp san rải phụ thuộc vào các điều kiện như mục đích khối đắp, vật liệu đắp, máy đầm và phương pháp thi công, độ chặt yêu cầu…"}]'::jsonb,
  2,
  'Đáp án (3) là mô tả không thích hợp.
(3) Sai: nếu độ ẩm tự nhiên ĐÃ nằm trong phạm vi độ ẩm thi công thì KHÔNG cần điều chỉnh. Chỉ khi nằm ngoài phạm vi mới điều chỉnh khi san rải: quá ướt thì phơi, xới cho khô (曝気乾燥), quá khô thì tưới thêm nước (散水).
(1) Đúng: khối đắp vốn kém ổn định nhưng thi công cẩn thận (san rải mỏng, đầm kỹ) sẽ tạo được công trình đồng nhất, ổn định.
(2) Đúng: đất mùn, đất hữu cơ ở bề mặt nền gây lún, trượt nên phải bóc bỏ và thay bằng vật liệu tốt.
(4) Đúng: chiều dày san rải được quyết định theo mục đích khối đắp, loại vật liệu, máy đầm, phương pháp thi công và độ chặt yêu cầu (nền đường thường ≤ 30 cm sau đầm).
Từ vựng:
• 盛土 (もりど): Đất đắp, nền đắp
• 腐植土 (ふしょくど): Đất mùn
• 自然含水比 (しぜんがんすいひ): Độ ẩm tự nhiên
• 施工含水比 (せこうがんすいひ): Độ ẩm thi công
• 敷均し (しきならし): San rải',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 8);

-- No.9
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 9, '土木一般',
  '<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>改<rt>かい</rt></ruby><ruby>良<rt>りょう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる<ruby>固<rt>こ</rt></ruby><ruby>結<rt>けつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Về phương pháp gia cố đông kết (cố kết bằng chất gia cố) dùng trong cải tạo nền đất, mô tả nào sau đây KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>薬<rt>やく</rt></ruby><ruby>液<rt>えき</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>注<rt>ちゅう</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>材<rt>ざい</rt></ruby>による<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>汚<rt>お</rt></ruby><ruby>染<rt>せん</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>のために<ruby>水<rt>すい</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>監<rt>かん</rt></ruby><ruby>視<rt>し</rt></ruby>が<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>である。", "vi": "Phương pháp phụt hoá chất cần quan trắc chất lượng nước để phòng ô nhiễm nước ngầm do vật liệu phụt."}, {"ja": "<ruby>薬<rt>やく</rt></ruby><ruby>液<rt>えき</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>透<rt>とう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>減<rt>げん</rt></ruby><ruby>少<rt>しょう</rt></ruby>させるために<ruby>薬<rt>やく</rt></ruby><ruby>液<rt>えき</rt></ruby>を<ruby>注<rt>ちゅう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>する<ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>である。", "vi": "Phương pháp phụt hoá chất là phương thức phụt dung dịch hoá chất để giảm tính thấm nước của nền đất."}, {"ja": "<ruby>深<rt>しん</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>には，<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>材<rt>ざい</rt></ruby>と<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby><ruby>土<rt>ど</rt></ruby>を<ruby>地<rt>ち</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>で<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby>する<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>攪<rt>かく</rt></ruby><ruby>拌<rt>はん</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>がある。", "vi": "Phương pháp trộn sâu có phương thức khuấy trộn cơ học, trộn chất ổn định với đất yếu ngay trong lòng đất."}, {"ja": "<ruby>深<rt>しん</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>沈<rt>ちん</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>量<rt>りょう</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きく，<ruby>大<rt>おお</rt></ruby>きな<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>が<ruby>短<rt>たん</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>で<ruby>得<rt>え</rt></ruby>られる。", "vi": "Phương pháp trộn sâu có độ lún lớn, và đạt được cường độ lớn trong thời gian ngắn."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả không thích hợp.
(4) Sai: phương pháp trộn sâu (深層混合処理工法) trộn xi măng/vôi với đất yếu tạo thành các cọc đất gia cố, nên độ lún NHỎ (hiệu quả hạn chế lún lớn) và đạt cường độ lớn trong thời gian ngắn. Ghi "độ lún lớn" là sai.
(1) Đúng: theo hướng dẫn tạm thời về thi công phụt hoá chất, phải quan trắc chất lượng nước ngầm (giếng quan trắc) trước, trong và sau thi công.
(2) Đúng: phụt hoá chất (vd. thuỷ tinh lỏng) vào khe rỗng của đất để giảm tính thấm (chống thấm) và tăng cường độ.
(3) Đúng: trộn sâu có phương thức khuấy trộn cơ học (機械攪拌方式) bằng cánh trộn và phương thức phun áp lực cao (高圧噴射攪拌方式).
Từ vựng:
• 固結工法 (こけつこうほう): Phương pháp gia cố đông kết
• 薬液注入工法 (やくえきちゅうにゅうこうほう): Phương pháp phụt hoá chất
• 深層混合処理工法 (しんそうこんごうしょりこうほう): Phương pháp trộn sâu
• 透水性 (とうすいせい): Tính thấm nước
• 沈下量 (ちんかりょう): Độ lún',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 9);

-- No.10
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 10, '土木一般',
  'コンクリートに<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>するセメントに<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Về xi măng dùng cho bê tông, mô tả nào sau đây KHÔNG THÍCH HỢP?',
  '[{"ja": "セメントは，<ruby>比<rt>ひ</rt></ruby><ruby>表<rt>ひょう</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>積<rt>せき</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きいほど<ruby>水<rt>すい</rt></ruby><ruby>和<rt>わ</rt></ruby><ruby>反<rt>はん</rt></ruby><ruby>応<rt>のう</rt></ruby>が<ruby>緩<rt>ゆる</rt></ruby>やかに<ruby>進<rt>すす</rt></ruby>む。", "vi": "Tỷ diện tích bề mặt của xi măng càng lớn thì phản ứng thuỷ hoá diễn ra càng chậm."}, {"ja": "セメントの<ruby>強<rt>つよ</rt></ruby>さは，コンクリートの<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>に<ruby>関<rt>かん</rt></ruby><ruby>係<rt>けい</rt></ruby>する。", "vi": "Cường độ của xi măng có liên quan đến cường độ của bê tông."}, {"ja": "<ruby>早<rt>そう</rt></ruby><ruby>強<rt>きょう</rt></ruby>ポルトランドセメントは，プレストレストコンクリート<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>に<ruby>適<rt>てき</rt></ruby>している。", "vi": "Xi măng Portland đông cứng nhanh thích hợp cho công trình bê tông dự ứng lực."}, {"ja": "<ruby>低<rt>てい</rt></ruby><ruby>熱<rt>ねつ</rt></ruby>ポルトランドセメントは，マスコンクリートの<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>に<ruby>適<rt>てき</rt></ruby>している。", "vi": "Xi măng Portland ít toả nhiệt thích hợp cho công trình bê tông khối lớn."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả không thích hợp.
(1) Sai: tỷ diện tích bề mặt (比表面積) lớn nghĩa là hạt xi măng mịn, diện tích tiếp xúc với nước lớn → phản ứng thuỷ hoá diễn ra NHANH, cường độ sớm cao (nhưng toả nhiệt nhiều, dễ co ngót).
(2) Đúng: cường độ xi măng (セメントの強さ) ảnh hưởng trực tiếp đến cường độ bê tông.
(3) Đúng: xi măng đông cứng nhanh (早強) cho cường độ sớm cao, rút ngắn thời gian bảo dưỡng, dùng cho bê tông dự ứng lực, thi công mùa lạnh, công trình gấp.
(4) Đúng: xi măng ít toả nhiệt (低熱) có nhiệt thuỷ hoá thấp, hạn chế nứt do nhiệt trong bê tông khối lớn.
Từ vựng:
• 比表面積 (ひひょうめんせき): Tỷ diện tích bề mặt
• 水和反応 (すいわはんのう): Phản ứng thuỷ hoá
• 早強ポルトランドセメント (そうきょうポルトランドセメント): Xi măng Portland đông cứng nhanh
• 低熱ポルトランドセメント (ていねつポルトランドセメント): Xi măng Portland ít toả nhiệt
• マスコンクリート: Bê tông khối lớn',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 10);

-- No.11
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 11, '土木一般',
  'コンクリートの<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めに<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Về đầm nén bê tông, mô tả nào sau đây KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>棒<rt>ぼう</rt></ruby><ruby>状<rt>じょう</rt></ruby>バイブレータの<ruby>挿<rt>そう</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>隔<rt>かく</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に50 cm<ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>にする。", "vi": "Khoảng cách giữa các vị trí cắm đầm dùi thông thường là 50 cm trở xuống."}, {"ja": "<ruby>棒<rt>ぼう</rt></ruby><ruby>状<rt>じょう</rt></ruby>バイブレータの<ruby>一<rt>いっ</rt></ruby><ruby>箇<rt>か</rt></ruby><ruby>所<rt>しょ</rt></ruby><ruby>当<rt>あ</rt></ruby>たりの<ruby>挿<rt>そう</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に30<ruby>秒<rt>びょう</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>にする。", "vi": "Thời gian cắm đầm dùi tại mỗi vị trí thông thường là 30 giây trở lên."}, {"ja": "コンクリートを<ruby>打<rt>う</rt></ruby>ち<ruby>重<rt>かさ</rt></ruby>ねる<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は，<ruby>上<rt>じょう</rt></ruby><ruby>層<rt>そう</rt></ruby>と<ruby>下<rt>か</rt></ruby><ruby>層<rt>そう</rt></ruby>が<ruby>一<rt>いっ</rt></ruby><ruby>体<rt>たい</rt></ruby>となるよう，<ruby>棒<rt>ぼう</rt></ruby><ruby>状<rt>じょう</rt></ruby>バイブレータを<ruby>下<rt>か</rt></ruby><ruby>層<rt>そう</rt></ruby>に10 cm<ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>挿<rt>そう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>する。", "vi": "Khi đổ bê tông chồng lớp, cắm đầm dùi xuống lớp dưới khoảng 10 cm để lớp trên và lớp dưới liền khối."}, {"ja": "<ruby>棒<rt>ぼう</rt></ruby><ruby>状<rt>じょう</rt></ruby>バイブレータ1<ruby>台<rt>だい</rt></ruby>で<ruby>締<rt>し</rt></ruby>め<ruby>固<rt>かた</rt></ruby>められるコンクリートの<ruby>容<rt>よう</rt></ruby><ruby>積<rt>せき</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>な<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>では1<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>当<rt>あ</rt></ruby>たり4～8 $\\mathrm{m^3}$ である。", "vi": "Thể tích bê tông một đầm dùi đầm được, với kết cấu thông thường là 4～8 $\\mathrm{m^3}$ mỗi giờ."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không thích hợp.
(2) Sai: thời gian đầm tại mỗi vị trí thông thường là 5～15 giây, đầm đến khi mặt bê tông nổi vữa và có ánh bóng là đủ. Đầm quá lâu gây phân tầng, tách nước (vật liệu thô chìm xuống).
(1) Đúng: khoảng cách cắm đầm thông thường ≤ 50 cm để vùng tác dụng chồng lên nhau.
(3) Đúng: cắm sâu vào lớp dưới khoảng 10 cm để hai lớp liền khối, tránh mạch ngừng lạnh (コールドジョイント).
(4) Đúng: một đầm dùi đầm được khoảng 4～8 $\mathrm{m^3}$/giờ với kết cấu thông thường → dùng để tính số đầm cần chuẩn bị.
Từ vựng:
• 棒状バイブレータ (ぼうじょうバイブレータ): Đầm dùi
• 挿入間隔 (そうにゅうかんかく): Khoảng cách cắm (đầm)
• 挿入時間 (そうにゅうじかん): Thời gian cắm (đầm)
• 打ち重ねる (うちかさねる): Đổ chồng lớp
• 下層 (かそう): Lớp dưới',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 11);

-- No.12
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 12, '土木一般',
  '<ruby>各<rt>かく</rt></ruby><ruby>種<rt>しゅ</rt></ruby>のコンクリートに<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Về các loại bê tông, mô tả nào sau đây KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>暑<rt>しょ</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>コンクリートとしての<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>日<rt>にち</rt></ruby><ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>温<rt>おん</rt></ruby>が25 ℃を<ruby>超<rt>こ</rt></ruby>えると<ruby>想<rt>そう</rt></ruby><ruby>定<rt>てい</rt></ruby>されるときに<ruby>行<rt>おこな</rt></ruby>うものである。", "vi": "Thi công theo bê tông mùa nóng được áp dụng khi dự kiến nhiệt độ trung bình ngày vượt quá 25 ℃."}, {"ja": "<ruby>膨<rt>ぼう</rt></ruby><ruby>張<rt>ちょう</rt></ruby>コンクリートは，<ruby>膨<rt>ぼう</rt></ruby><ruby>張<rt>ちょう</rt></ruby>の<ruby>効<rt>こう</rt></ruby><ruby>果<rt>か</rt></ruby>によって，<ruby>体<rt>たい</rt></ruby><ruby>積<rt>せき</rt></ruby><ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>によるひび<ruby>割<rt>わ</rt></ruby>れの<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby>や<ruby>拡<rt>かく</rt></ruby><ruby>大<rt>だい</rt></ruby>を<ruby>防<rt>ふせ</rt></ruby>ぐものである。", "vi": "Bê tông nở là bê tông nhờ hiệu ứng giãn nở mà ngăn ngừa sự phát sinh và phát triển vết nứt do thay đổi thể tích."}, {"ja": "<ruby>流<rt>りゅう</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>化<rt>か</rt></ruby>コンクリートは，あらかじめ<ruby>練<rt>ね</rt></ruby>り<ruby>混<rt>ま</rt></ruby>ぜられたフレッシュコンクリートに<ruby>減<rt>げん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>剤<rt>ざい</rt></ruby>を<ruby>添<rt>てん</rt></ruby><ruby>加<rt>か</rt></ruby>し，<ruby>流<rt>りゅう</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>増<rt>ぞう</rt></ruby><ruby>大<rt>だい</rt></ruby>させたものである。", "vi": "Bê tông siêu dẻo hoá là bê tông tươi đã trộn sẵn được thêm phụ gia giảm nước để tăng độ chảy."}, {"ja": "マスコンクリートでは，セメントの<ruby>水<rt>すい</rt></ruby><ruby>和<rt>わ</rt></ruby><ruby>熱<rt>ねつ</rt></ruby>による<ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby>に<ruby>伴<rt>ともな</rt></ruby>うひび<ruby>割<rt>わ</rt></ruby>れに<ruby>対<rt>たい</rt></ruby>する<ruby>注<rt>ちゅう</rt></ruby><ruby>意<rt>い</rt></ruby>が<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>である。", "vi": "Với bê tông khối lớn, cần chú ý đến vết nứt do ứng suất nhiệt sinh ra bởi nhiệt thuỷ hoá của xi măng."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả không thích hợp.
(3) Sai: bê tông siêu dẻo hoá (流動化コンクリート) là bê tông trộn sẵn (bê tông gốc) được thêm phụ gia SIÊU DẺO (流動化剤) rồi khuấy trộn để tăng độ chảy, không phải phụ gia giảm nước (減水剤 — loại này trộn cùng lúc khi sản xuất để giảm lượng nước).
(1) Đúng: theo tiêu chuẩn kỹ thuật bê tông, khi nhiệt độ trung bình ngày dự kiến vượt 25 ℃ thì thi công theo bê tông mùa nóng (暑中コンクリート).
(2) Đúng: bê tông nở dùng phụ gia nở (膨張材) để bù co ngót, giảm vết nứt do thay đổi thể tích.
(4) Đúng: bê tông khối lớn có nhiệt thuỷ hoá cao bên trong, chênh lệch nhiệt độ gây ứng suất nhiệt → nứt; cần dùng xi măng ít toả nhiệt, làm mát…
Từ vựng:
• 暑中コンクリート (しょちゅうコンクリート): Bê tông mùa nóng
• 膨張コンクリート (ぼうちょうコンクリート): Bê tông nở
• 流動化コンクリート (りゅうどうかコンクリート): Bê tông siêu dẻo hoá
• 減水剤 (げんすいざい): Phụ gia giảm nước
• 温度応力 (おんどおうりょく): Ứng suất nhiệt',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 12);

-- No.13
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 13, '土木一般',
  'コンクリートの<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>みに<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Về đổ bê tông, mô tả nào sau đây KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>打<rt>う</rt></ruby>ち<ruby>込<rt>こ</rt></ruby>んだコンクリートは，<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>内<rt>ない</rt></ruby>で<ruby>横<rt>よこ</rt></ruby><ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby>させてはならない。", "vi": "Không được di chuyển ngang bê tông đã đổ bên trong ván khuôn."}, {"ja": "<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>した<ruby>打<rt>うち</rt></ruby><ruby>継<rt>つぎ</rt></ruby><ruby>目<rt>め</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>外<rt>がい</rt></ruby>では，コンクリートの<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>みが<ruby>完<rt>かん</rt></ruby><ruby>了<rt>りょう</rt></ruby>するまで<ruby>連<rt>れん</rt></ruby><ruby>続<rt>ぞく</rt></ruby>して<ruby>打<rt>う</rt></ruby>ち<ruby>込<rt>こ</rt></ruby>まなければならない。", "vi": "Ngoài các mạch ngừng đã dự kiến, phải đổ bê tông liên tục cho đến khi hoàn thành việc đổ."}, {"ja": "コンクリート<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>み<ruby>前<rt>まえ</rt></ruby>には，<ruby>降<rt>こう</rt></ruby><ruby>雨<rt>う</rt></ruby>や<ruby>強<rt>きょう</rt></ruby><ruby>風<rt>ふう</rt></ruby><ruby>等<rt>など</rt></ruby>への<ruby>対<rt>たい</rt></ruby><ruby>応<rt>おう</rt></ruby><ruby>策<rt>さく</rt></ruby>を<ruby>準<rt>じゅん</rt></ruby><ruby>備<rt>び</rt></ruby>しておかなければならない。", "vi": "Trước khi đổ bê tông, phải chuẩn bị sẵn biện pháp đối phó với mưa, gió mạnh…"}, {"ja": "コンクリートと<ruby>接<rt>せっ</rt></ruby>した<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby>が<ruby>吸<rt>きゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>すると<ruby>水<rt>みず</rt></ruby>セメント<ruby>比<rt>ひ</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きくなるので，<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby>を<ruby>湿<rt>しめ</rt></ruby>らせてはならない。", "vi": "Ván khuôn tiếp xúc với bê tông mà hút nước thì tỷ lệ nước/xi măng sẽ tăng, vì vậy không được làm ẩm ván khuôn."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả không thích hợp.
(4) Sai: ván khuôn khô hút nước sẽ lấy mất nước của bê tông (bề mặt thiếu nước để thuỷ hoá, kém chất lượng). Vì vậy với ván khuôn có khả năng hút nước, phải LÀM ẨM trước khi đổ bê tông (型枠を湿らせておく).
(1) Đúng: di chuyển ngang bê tông bằng đầm dùi… gây phân tầng; phải đổ ngay tại vị trí cần đổ.
(2) Đúng: ngoài mạch ngừng theo kế hoạch, phải đổ liên tục để tránh mạch ngừng lạnh.
(3) Đúng: chuẩn bị trước bạt che, biện pháp chắn gió… phòng mưa, gió mạnh.
Từ vựng:
• 打込み (うちこみ): Đổ bê tông
• 型枠 (かたわく): Ván khuôn
• 打継目 (うちつぎめ): Mạch ngừng thi công
• 横移動 (よこいどう): Di chuyển ngang
• 水セメント比 (みずセメントひ): Tỷ lệ nước/xi măng',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 13);

-- No.14
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 14, '土木一般',
  '<ruby>既<rt>き</rt></ruby><ruby>製<rt>せい</rt></ruby><ruby>杭<rt>ぐい</rt></ruby>の<ruby>中<rt>なか</rt></ruby><ruby>掘<rt>ぼ</rt></ruby>り<ruby>杭<rt>ぐい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Về phương pháp cọc khoan lòng (中掘り杭工法) dùng cọc chế tạo sẵn, mô tả nào sau đây KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>先<rt>せん</rt></ruby><ruby>端<rt>たん</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>には，<ruby>最<rt>さい</rt></ruby><ruby>終<rt>しゅう</rt></ruby><ruby>打<rt>だ</rt></ruby><ruby>撃<rt>げき</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>とセメントミルク<ruby>噴<rt>ふん</rt></ruby><ruby>出<rt>しゅつ</rt></ruby><ruby>攪<rt>かく</rt></ruby><ruby>拌<rt>はん</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby><ruby>等<rt>など</rt></ruby>がある。", "vi": "Phương pháp xử lý mũi cọc có phương thức đóng búa lần cuối và phương thức phun trộn vữa xi măng…"}, {"ja": "<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>み<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>と<ruby>比<rt>くら</rt></ruby>べた<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>は<ruby>小<rt>ちい</rt></ruby>さい。", "vi": "So với phương pháp đóng cọc, tiếng ồn và rung động trong khi thi công thông thường nhỏ hơn."}, {"ja": "<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>は，<ruby>先<rt>せん</rt></ruby><ruby>端<rt>たん</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>緩<rt>ゆる</rt></ruby>みが<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>限<rt>げん</rt></ruby>になるように<ruby>先<rt>さき</rt></ruby><ruby>掘<rt>ぼ</rt></ruby>りを<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Trong khi đào, khoan đào trước (vượt mũi cọc) sao cho nền đất ở mũi cọc bị tơi xốp ở mức tối đa."}, {"ja": "<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に<ruby>既<rt>き</rt></ruby><ruby>製<rt>せい</rt></ruby><ruby>杭<rt>ぐい</rt></ruby>の<ruby>中<rt>なか</rt></ruby>をアースオーガで<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>する。", "vi": "Việc đào đất thông thường được thực hiện bằng khoan xoắn (earth auger) bên trong lòng cọc chế tạo sẵn."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả không thích hợp.
(3) Sai: khi đào, phải hạn chế khoan vượt mũi cọc (先掘り) để độ tơi xốp của nền đất ở mũi cọc ở mức TỐI THIỂU; nền mũi cọc bị xáo trộn sẽ làm giảm sức chịu tải mũi. Đặc biệt ở đất cát có nước ngầm phải tránh khoan vượt quá mức.
(1) Đúng: xử lý mũi cọc gồm phương thức đóng búa lần cuối (最終打撃方式), phun trộn vữa xi măng (セメントミルク噴出攪拌方式), đổ bê tông (コンクリート打設方式).
(2) Đúng: hạ cọc bằng khoan lòng nên ồn và rung nhỏ hơn đóng cọc.
(4) Đúng: đưa khoan xoắn vào lòng cọc rỗng, vừa đào vừa hạ cọc.
Từ vựng:
• 既製杭 (きせいぐい): Cọc chế tạo sẵn
• 中掘り杭工法 (なかぼりぐいこうほう): Phương pháp cọc khoan lòng
• 先端処理 (せんたんしょり): Xử lý mũi cọc
• 先掘り (さきぼり): Khoan đào trước (vượt mũi cọc)
• 騒音 (そうおん): Tiếng ồn',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 14);

-- No.15
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 15, '土木一般',
  '<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby><ruby>打<rt>う</rt></ruby>ち<ruby>杭<rt>ぐい</rt></ruby>の<ruby>各<rt>かく</rt></ruby><ruby>種<rt>しゅ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Về các phương pháp cọc khoan nhồi, mô tả nào sau đây THÍCH HỢP?',
  '[{"ja": "リバース<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，ライナープレート<ruby>等<rt>など</rt></ruby>で<ruby>土<rt>ど</rt></ruby><ruby>留<rt>ど</rt></ruby>めを<ruby>行<rt>おこな</rt></ruby>い，<ruby>人<rt>じん</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>で<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>する。", "vi": "Phương pháp tuần hoàn ngược (リバース) chống vách bằng tấm thép lót (liner plate)… rồi đào bằng sức người hoặc máy."}, {"ja": "<ruby>深<rt>しん</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>孔<rt>こう</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>にわたってケーシングチューブを<ruby>用<rt>もち</rt></ruby>いて<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>する。", "vi": "Phương pháp giếng chìm đào tay (深礎) đào bằng ống vách (casing tube) suốt toàn bộ chiều dài lỗ khoan."}, {"ja": "オールケーシング<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，スタンドパイプ<ruby>以<rt>い</rt></ruby><ruby>深<rt>しん</rt></ruby>の<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>位<rt>い</rt></ruby>を<ruby>高<rt>たか</rt></ruby>く<ruby>保<rt>たも</rt></ruby>ち<ruby>孔<rt>こう</rt></ruby><ruby>壁<rt>へき</rt></ruby>を<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>する。", "vi": "Phương pháp ống vách toàn phần (オールケーシング) giữ mực nước ngầm bên dưới ống đứng (stand pipe) ở mức cao để bảo vệ vách lỗ."}, {"ja": "アースドリル<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>表<rt>ひょう</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>のケーシングと<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>液<rt>えき</rt></ruby>により<ruby>孔<rt>こう</rt></ruby><ruby>壁<rt>へき</rt></ruby>を<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>する。", "vi": "Phương pháp khoan gầu (アースドリル) bảo vệ vách lỗ bằng ống vách ở phần lớp mặt và dung dịch ổn định."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả thích hợp.
(4) Đúng: khoan gầu (アースドリル工法) đặt ống vách ngắn ở lớp đất mặt, phần sâu hơn dùng dung dịch ổn định (bentonite, polymer) để giữ vách lỗ.
(1) Sai: chống vách bằng tấm thép lót và đào bằng sức người/máy là phương pháp giếng chìm đào tay (深礎工法). Phương pháp tuần hoàn ngược dùng áp lực nước tĩnh giữ vách.
(2) Sai: dùng ống vách suốt toàn bộ chiều dài lỗ là phương pháp ống vách toàn phần (オールケーシング工法).
(3) Sai: giữ mực nước trong lỗ cao hơn mực nước ngầm (khoảng 2 m trở lên) bên dưới ống đứng để bảo vệ vách bằng áp lực nước tĩnh là phương pháp tuần hoàn ngược (リバース工法).
Từ vựng:
• 場所打ち杭 (ばしょうちぐい): Cọc khoan nhồi
• 孔壁 (こうへき): Vách lỗ khoan
• 安定液 (あんていえき): Dung dịch ổn định (bentonite)
• 深礎工法 (しんそこうほう): Phương pháp giếng chìm đào tay
• 地下水位 (ちかすいい): Mực nước ngầm',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 15);

-- No.16
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 16, '土木一般',
  '<ruby>土<rt>ど</rt></ruby><ruby>留<rt>ど</rt></ruby>めの<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Về thi công tường chắn đất tạm (土留め), mô tả nào sau đây KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>自<rt>じ</rt></ruby><ruby>立<rt>りつ</rt></ruby><ruby>式<rt>しき</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>留<rt>ど</rt></ruby>め<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>を<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>としない<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Tường chắn đất kiểu tự đứng là phương pháp không cần hệ chống đỡ."}, {"ja": "<ruby>切<rt>きり</rt></ruby><ruby>梁<rt>ばり</rt></ruby><ruby>式<rt>しき</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>留<rt>ど</rt></ruby>め<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>切<rt>きり</rt></ruby><ruby>梁<rt>ばり</rt></ruby>やタイロッドを<ruby>用<rt>もち</rt></ruby>いる<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Tường chắn đất kiểu thanh chống là phương pháp dùng thanh chống ngang và thanh giằng neo (tie rod)."}, {"ja": "ヒービングとは，<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby>な<ruby>粘<rt>ねん</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>を<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>した<ruby>時<rt>とき</rt></ruby>に，<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>底<rt>てい</rt></ruby><ruby>面<rt>めん</rt></ruby>が<ruby>盛<rt>も</rt></ruby>り<ruby>上<rt>あ</rt></ruby>がる<ruby>現<rt>げん</rt></ruby><ruby>象<rt>しょう</rt></ruby>である。", "vi": "Hiện tượng trồi đáy (heaving) là hiện tượng đáy hố đào bị đẩy trồi lên khi đào trong nền đất sét yếu."}, {"ja": "ボイリングとは，<ruby>砂<rt>さ</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>で<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>を<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>した<ruby>時<rt>とき</rt></ruby>に，<ruby>砂<rt>すな</rt></ruby>が<ruby>吹<rt>ふ</rt></ruby>き<ruby>上<rt>あ</rt></ruby>がる<ruby>現<rt>げん</rt></ruby><ruby>象<rt>しょう</rt></ruby>である。", "vi": "Hiện tượng sôi cát (boiling) là hiện tượng cát bị phun trào lên khi đào xuống dưới mực nước ngầm trong nền đất cát."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không thích hợp.
(2) Sai: tường chắn kiểu thanh chống (切梁式) dùng thanh chống ngang (切梁) và dầm đai (腹起し) để đỡ tường. Thanh giằng neo (タイロッド) được dùng trong kiểu giằng neo (タイロッド式), neo tường về cọc neo phía sau.
(1) Đúng: kiểu tự đứng (自立式) chống áp lực đất chỉ bằng độ ngàm của tường vào đất, không cần thanh chống, dùng cho hố đào nông.
(3) Đúng: heaving xảy ra ở nền sét yếu, đất phía sau tường trượt vòng xuống làm đáy hố đào trồi lên.
(4) Đúng: boiling xảy ra ở nền cát có mực nước ngầm cao, dòng thấm hướng lên làm cát sôi, phun lên đáy hố đào.
Từ vựng:
• 土留め (どどめ): Tường chắn đất tạm
• 支保工 (しほこう): Hệ chống đỡ
• 切梁 (きりばり): Thanh chống ngang
• 掘削底面 (くっさくていめん): Đáy hố đào
• 砂質地盤 (さしつじばん): Nền đất cát',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 16);

-- No.17
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 17, '専門土木',
  '<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về vật liệu thép (鋼材), mô tả nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>は，<ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>度<rt>ど</rt></ruby>が<ruby>弾<rt>だん</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>界<rt>かい</rt></ruby>に<ruby>達<rt>たっ</rt></ruby>するまでは<ruby>塑<rt>そ</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>示<rt>しめ</rt></ruby>すが，それを<ruby>超<rt>こ</rt></ruby>えると<ruby>弾<rt>だん</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>示<rt>しめ</rt></ruby>す。", "vi": "Thép thể hiện tính dẻo cho đến khi ứng suất đạt giới hạn đàn hồi, vượt quá giới hạn đó thì thể hiện tính đàn hồi."}, {"ja": "<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>は，<ruby>炭<rt>たん</rt></ruby><ruby>素<rt>そ</rt></ruby>の<ruby>含<rt>がん</rt></ruby><ruby>有<rt>ゆう</rt></ruby><ruby>量<rt>りょう</rt></ruby>が<ruby>少<rt>すく</rt></ruby>ないものほど<ruby>延<rt>えん</rt></ruby><ruby>性<rt>せい</rt></ruby>や<ruby>展<rt>てん</rt></ruby><ruby>性<rt>せい</rt></ruby>は<ruby>向<rt>こう</rt></ruby><ruby>上<rt>じょう</rt></ruby>するが，<ruby>硬<rt>かた</rt></ruby>さや<ruby>強<rt>つよ</rt></ruby>さは<ruby>低<rt>てい</rt></ruby><ruby>下<rt>か</rt></ruby>する。", "vi": "Thép càng chứa ít carbon thì tính kéo dài và tính dát mỏng càng tăng, nhưng độ cứng và cường độ giảm."}, {"ja": "<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>は，<ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>度<rt>ど</rt></ruby>が<ruby>上<rt>かみ</rt></ruby><ruby>降<rt>こう</rt></ruby><ruby>伏<rt>ふく</rt></ruby><ruby>点<rt>てん</rt></ruby>に<ruby>達<rt>たっ</rt></ruby>すると，<ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>度<rt>ど</rt></ruby>は<ruby>増<rt>ふ</rt></ruby>えないのにひずみが<ruby>急<rt>きゅう</rt></ruby><ruby>激<rt>げき</rt></ruby>に<ruby>増<rt>ぞう</rt></ruby><ruby>加<rt>か</rt></ruby>し<ruby>始<rt>はじ</rt></ruby>める。", "vi": "Khi ứng suất của thép đạt điểm chảy trên, biến dạng bắt đầu tăng đột ngột dù ứng suất không tăng."}, {"ja": "<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>は，<ruby>強<rt>つよ</rt></ruby>さや<ruby>伸<rt>の</rt></ruby>びに<ruby>優<rt>すぐ</rt></ruby>れ，<ruby>加<rt>か</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>性<rt>せい</rt></ruby>もよく，<ruby>土<rt>ど</rt></ruby><ruby>木<rt>ぼく</rt></ruby><ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>に<ruby>欠<rt>か</rt></ruby>くことのできない<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>である。", "vi": "Thép có cường độ và độ giãn dài tốt, dễ gia công, là vật liệu không thể thiếu đối với công trình xây dựng."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG thích hợp.
(1) Sai: nói ngược. Cho đến giới hạn đàn hồi (弾性限界) thép thể hiện tính ĐÀN HỒI (bỏ tải thì trở về hình dạng cũ); vượt quá giới hạn này thì thể hiện tính DẺO (còn lại biến dạng dư).
(2) Đúng: hàm lượng carbon thấp thì thép mềm, dễ kéo dài và dát mỏng, nhưng độ cứng và cường độ thấp hơn.
(3) Đúng: tại điểm chảy trên (上降伏点), ứng suất không tăng mà biến dạng tăng nhanh (hiện tượng chảy).
(4) Đúng: thép bền, dẻo, dễ gia công nên được dùng rộng rãi trong công trình.
Từ vựng:
• 弾性限界 (だんせいげんかい): Giới hạn đàn hồi
• 塑性 (そせい): Tính dẻo
• 降伏点 (こうふくてん): Điểm chảy
• 延性 (えんせい): Tính kéo dài
• 含有量 (がんゆうりょう): Hàm lượng',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 17);

-- No.18
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 18, '専門土木',
  '<ruby>鋼<rt>こう</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>橋<rt>きょう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いる<ruby>高<rt>こう</rt></ruby><ruby>力<rt>りょく</rt></ruby>ボルトに<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả sau về bu lông cường độ cao (高力ボルト) dùng cho cầu đường bộ bằng thép, mô tả nào THÍCH HỢP?',
  '[{"ja": "<ruby>高<rt>こう</rt></ruby><ruby>力<rt>りょく</rt></ruby>ボルトの<ruby>軸<rt>じく</rt></ruby><ruby>力<rt>りょく</rt></ruby>の<ruby>導<rt>どう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>は，ボルトの<ruby>頭<rt>とう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>を<ruby>回<rt>まわ</rt></ruby>して<ruby>行<rt>おこな</rt></ruby>うことを<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>とする。", "vi": "Việc tạo lực dọc trục cho bu lông cường độ cao về nguyên tắc được thực hiện bằng cách xoay phần đầu bu lông."}, {"ja": "トルシア<ruby>形<rt>がた</rt></ruby><ruby>高<rt>こう</rt></ruby><ruby>力<rt>りょく</rt></ruby>ボルトの<ruby>締<rt>しめ</rt></ruby><ruby>付<rt>つ</rt></ruby>けは，<ruby>本<rt>ほん</rt></ruby><ruby>締<rt>じ</rt></ruby>めにインパクトレンチを<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Khi siết bu lông cường độ cao loại Torshear (トルシア形), dùng cờ lê xung lực (インパクトレンチ) để siết chính thức."}, {"ja": "<ruby>高<rt>こう</rt></ruby><ruby>力<rt>りょく</rt></ruby>ボルトの<ruby>摩<rt>ま</rt></ruby><ruby>擦<rt>さつ</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>合<rt>ごう</rt></ruby>は，ボルトの<ruby>締<rt>しめ</rt></ruby><ruby>付<rt>つ</rt></ruby>けで<ruby>生<rt>しょう</rt></ruby>じる<ruby>部<rt>ぶ</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>相<rt>そう</rt></ruby><ruby>互<rt>ご</rt></ruby>の<ruby>摩<rt>ま</rt></ruby><ruby>擦<rt>さつ</rt></ruby><ruby>力<rt>りょく</rt></ruby>で<ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby>を<ruby>伝<rt>でん</rt></ruby><ruby>達<rt>たつ</rt></ruby>する。", "vi": "Liên kết ma sát bằng bu lông cường độ cao truyền ứng suất nhờ lực ma sát giữa các cấu kiện sinh ra do siết bu lông."}, {"ja": "トルク<ruby>法<rt>ほう</rt></ruby>による<ruby>高<rt>こう</rt></ruby><ruby>力<rt>りょく</rt></ruby>ボルトの<ruby>締<rt>しめ</rt></ruby><ruby>付<rt>つ</rt></ruby>け<ruby>検<rt>けん</rt></ruby><ruby>査<rt>さ</rt></ruby>は，トルク<ruby>係<rt>けい</rt></ruby><ruby>数<rt>すう</rt></ruby><ruby>値<rt>ち</rt></ruby>が<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>する<ruby>数<rt>すう</rt></ruby><ruby>日<rt>じつ</rt></ruby><ruby>後<rt>ご</rt></ruby>に<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Việc kiểm tra siết bu lông cường độ cao theo phương pháp mô men xoắn được thực hiện sau vài ngày, khi hệ số mô men xoắn đã ổn định."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả thích hợp.
(3) Đúng: trong liên kết ma sát (摩擦接合), bu lông siết chặt ép các bản thép vào nhau, ứng suất được truyền bằng lực ma sát giữa các mặt tiếp xúc.
(1) Sai: về nguyên tắc phải xoay ĐAI ỐC (ナット) để tạo lực dọc trục; chỉ khi bất đắc dĩ mới xoay đầu bu lông.
(2) Sai: bu lông Torshear được siết chính thức bằng máy siết chuyên dụng (専用締付け機) cho đến khi phần đuôi (ピンテール) bị cắt đứt; cờ lê xung lực chỉ dùng khi siết sơ bộ.
(4) Sai: hệ số mô men xoắn thay đổi theo thời gian, nên phải kiểm tra sớm ngay sau khi siết.
Từ vựng:
• 高力ボルト (こうりょくボルト): Bu lông cường độ cao
• 軸力 (じくりょく): Lực dọc trục
• 摩擦接合 (まさつせつごう): Liên kết ma sát
• 本締め (ほんじめ): Siết chính thức
• 締付け検査 (しめつけけんさ): Kiểm tra siết',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 18);

-- No.19
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 19, '専門土木',
  'コンクリートの<ruby>劣<rt>れっ</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>構<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về cơ chế xuống cấp (劣化機構) của bê tông, mô tả nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>中<rt>ちゅう</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>化<rt>か</rt></ruby>は，コンクリートのアルカリ<ruby>性<rt>せい</rt></ruby>が<ruby>空<rt>くう</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の<ruby>炭<rt>たん</rt></ruby><ruby>酸<rt>さん</rt></ruby>ガスの<ruby>侵<rt>しん</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>等<rt>など</rt></ruby>により<ruby>失<rt>うしな</rt></ruby>われていく<ruby>現<rt>げん</rt></ruby><ruby>象<rt>しょう</rt></ruby>である。", "vi": "Cacbonat hoá (中性化) là hiện tượng tính kiềm của bê tông mất dần do khí CO₂ trong không khí xâm nhập."}, {"ja": "<ruby>塩<rt>えん</rt></ruby><ruby>害<rt>がい</rt></ruby>は，コンクリート<ruby>中<rt>ちゅう</rt></ruby>の<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>腐<rt>ふ</rt></ruby><ruby>食<rt>しょく</rt></ruby>が<ruby>塩<rt>えん</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>イオンにより<ruby>促<rt>そく</rt></ruby><ruby>進<rt>しん</rt></ruby>され，コンクリートのひび<ruby>割<rt>わ</rt></ruby>れや<ruby>剥<rt>はく</rt></ruby><ruby>離<rt>り</rt></ruby><ruby>等<rt>など</rt></ruby>を<ruby>引<rt>ひ</rt></ruby>き<ruby>起<rt>お</rt></ruby>こす<ruby>現<rt>げん</rt></ruby><ruby>象<rt>しょう</rt></ruby>である。", "vi": "Xâm thực muối (塩害) là hiện tượng ăn mòn cốt thép trong bê tông bị đẩy nhanh bởi ion clorua, gây nứt, bong tróc bê tông."}, {"ja": "<ruby>疲<rt>ひ</rt></ruby><ruby>労<rt>ろう</rt></ruby>は，<ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>が<ruby>繰<rt>くり</rt></ruby><ruby>返<rt>かえ</rt></ruby>し<ruby>作<rt>さ</rt></ruby><ruby>用<rt>よう</rt></ruby>することで，コンクリート<ruby>中<rt>ちゅう</rt></ruby>に<ruby>微<rt>び</rt></ruby><ruby>細<rt>さい</rt></ruby>なひび<ruby>割<rt>わ</rt></ruby>れが<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby>し，やがて<ruby>大<rt>おお</rt></ruby>きな<ruby>損<rt>そん</rt></ruby><ruby>傷<rt>しょう</rt></ruby>になる<ruby>現<rt>げん</rt></ruby><ruby>象<rt>しょう</rt></ruby>である。", "vi": "Mỏi (疲労) là hiện tượng tải trọng tác dụng lặp đi lặp lại làm phát sinh vết nứt nhỏ trong bê tông, rồi dần thành hư hỏng lớn."}, {"ja": "<ruby>化<rt>か</rt></ruby><ruby>学<rt>がく</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>侵<rt>しん</rt></ruby><ruby>食<rt>しょく</rt></ruby>は，<ruby>骨<rt>こつ</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>のシリカ<ruby>分<rt>ぶん</rt></ruby>がセメント<ruby>中<rt>ちゅう</rt></ruby>のアルカリ<ruby>分<rt>ぶん</rt></ruby>と<ruby>化<rt>か</rt></ruby><ruby>学<rt>がく</rt></ruby><ruby>反<rt>はん</rt></ruby><ruby>応<rt>のう</rt></ruby>を<ruby>生<rt>しょう</rt></ruby>じ，コンクリートのひび<ruby>割<rt>わ</rt></ruby>れや<ruby>崩<rt>ほう</rt></ruby><ruby>壊<rt>かい</rt></ruby>を<ruby>引<rt>ひ</rt></ruby>き<ruby>起<rt>お</rt></ruby>こす<ruby>現<rt>げん</rt></ruby><ruby>象<rt>しょう</rt></ruby>である。", "vi": "Xâm thực hoá học (化学的侵食) là hiện tượng silica trong cốt liệu phản ứng hoá học với kiềm trong xi măng, gây nứt và phá huỷ bê tông."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG thích hợp.
(4) Sai: mô tả này là phản ứng kiềm – silica (アルカリシリカ反応). Xâm thực hoá học là bê tông bị hoà tan hoặc trương nở do axit, muối sunfat… từ bên ngoài tác dụng với thành phần xi măng.
(1) Đúng: CO₂ xâm nhập làm bê tông mất tính kiềm, cốt thép dễ bị gỉ.
(2) Đúng: ion clorua thúc đẩy gỉ cốt thép, gỉ nở thể tích gây nứt và bong tách.
(3) Đúng: tải trọng lặp tạo vết nứt vi mô rồi phát triển thành hư hỏng.
Từ vựng:
• 中性化 (ちゅうせいか): Cacbonat hoá (trung tính hoá)
• 塩害 (えんがい): Xâm thực muối
• 化学的侵食 (かがくてきしんしょく): Xâm thực hoá học
• 疲労 (ひろう): Mỏi
• 剥離 (はくり): Bong tách',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 19);

-- No.20
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 20, '専門土木',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về thi công đê sông (河川堤防), mô tả nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>は，<ruby>可<rt>か</rt></ruby><ruby>能<rt>のう</rt></ruby>な<ruby>限<rt>かぎ</rt></ruby>り<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>して<ruby>十<rt>じゅう</rt></ruby><ruby>分<rt>ぶん</rt></ruby><ruby>締<rt>し</rt></ruby>め<ruby>固<rt>かた</rt></ruby>める。", "vi": "Mái đê được đầm chặt đầy đủ, dùng máy móc ở mức tối đa có thể."}, {"ja": "<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>腹<rt>はら</rt></ruby><ruby>付<rt>づ</rt></ruby>け<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>では，<ruby>旧<rt>きゅう</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>との<ruby>接<rt>せつ</rt></ruby><ruby>合<rt>ごう</rt></ruby>を<ruby>高<rt>たか</rt></ruby>めるため<ruby>階<rt>かい</rt></ruby><ruby>段<rt>だん</rt></ruby><ruby>状<rt>じょう</rt></ruby>に<ruby>段<rt>だん</rt></ruby><ruby>切<rt>ぎ</rt></ruby>りを<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Trong công tác đắp áp trúc mái đê (腹付け), đánh cấp dạng bậc thang để tăng liên kết với đê cũ."}, {"ja": "<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>した<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に<ruby>総<rt>そう</rt></ruby><ruby>芝<rt>しば</rt></ruby>や<ruby>筋<rt>すじ</rt></ruby><ruby>芝<rt>しば</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>芝<rt>しば</rt></ruby><ruby>付<rt>つ</rt></ruby>けを<ruby>行<rt>おこな</rt></ruby>って<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>する。", "vi": "Mái đê đã thi công thường được bảo vệ bằng cách trồng cỏ kín mặt (総芝) hoặc trồng cỏ theo dải (筋芝)."}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>を<ruby>拡<rt>かく</rt></ruby><ruby>幅<rt>ふく</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は，<ruby>新<rt>あたら</rt></ruby>しい<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>を<ruby>旧<rt>きゅう</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>堤<rt>てい</rt></ruby><ruby>外<rt>がい</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>側<rt>がわ</rt></ruby>に<ruby>構<rt>こう</rt></ruby><ruby>築<rt>ちく</rt></ruby>する。", "vi": "Khi mở rộng mặt cắt sông, đắp đê mới về phía ngoài đê (堤外地側, phía sông) của đê cũ."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG thích hợp.
(4) Sai: muốn mở rộng mặt cắt sông thì đê mới phải đắp về phía 堤内地 (phía đồng, khu dân cư được đê bảo vệ). Đắp về 堤外地 (phía sông) sẽ làm mặt cắt sông hẹp lại.
(1) Đúng: mái đê cần được đầm chặt bằng máy tối đa có thể để tránh thấm, sạt.
(2) Đúng: đánh cấp (段切り) giúp đất mới bám chặt vào đê cũ.
(3) Đúng: trồng cỏ chống xói mái đê.
Từ vựng:
• 堤防 (ていぼう): Đê
• 法面 (のりめん): Mái dốc
• 腹付け (はらづけ): Đắp áp trúc mái đê
• 段切り (だんぎり): Đánh cấp
• 堤外地 (ていがいち): Vùng ngoài đê (phía sông)',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 20);

-- No.21
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 21, '専門土木',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về kè bảo vệ bờ sông (河川護岸), mô tả nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>横<rt>よこ</rt></ruby><ruby>帯<rt>おび</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>流<rt>りゅう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>向<rt>こう</rt></ruby>の<ruby>一<rt>いっ</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>間<rt>かん</rt></ruby>ごとに<ruby>設<rt>もう</rt></ruby>け，<ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>の<ruby>破<rt>は</rt></ruby><ruby>壊<rt>かい</rt></ruby>が<ruby>他<rt>ほか</rt></ruby>に<ruby>波<rt>は</rt></ruby><ruby>及<rt>きゅう</rt></ruby>しないようにするものである。", "vi": "Giằng ngang (横帯工) được bố trí theo từng đoạn nhất định dọc hướng dòng chảy, để hư hỏng của kè không lan sang chỗ khác."}, {"ja": "<ruby>縦<rt>たて</rt></ruby><ruby>帯<rt>おび</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>の<ruby>法<rt>のり</rt></ruby><ruby>尻<rt>じり</rt></ruby><ruby>部<rt>ぶ</rt></ruby>に<ruby>設<rt>もう</rt></ruby>けられるもので，<ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>の<ruby>法<rt>のり</rt></ruby><ruby>尻<rt>じり</rt></ruby><ruby>部<rt>ぶ</rt></ruby>の<ruby>破<rt>は</rt></ruby><ruby>損<rt>そん</rt></ruby>を<ruby>防<rt>ふせ</rt></ruby>ぐものである。", "vi": "Giằng dọc (縦帯工) được bố trí ở chân mái kè, nhằm ngăn hư hỏng phần chân mái kè."}, {"ja": "<ruby>小<rt>こ</rt></ruby><ruby>口<rt>ぐち</rt></ruby><ruby>止<rt>ど</rt></ruby>め<ruby>工<rt>こう</rt></ruby>は，<ruby>法<rt>のり</rt></ruby><ruby>覆<rt>おおい</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>上<rt>じょう</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>端<rt>たん</rt></ruby>に<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>して<ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>を<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>するものである。", "vi": "Tường chặn đầu kè (小口止め工) được thi công ở đầu thượng lưu và hạ lưu của lớp phủ mái để bảo vệ kè."}, {"ja": "<ruby>根<rt>ね</rt></ruby><ruby>固<rt>がため</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>河<rt>か</rt></ruby><ruby>床<rt>しょう</rt></ruby><ruby>洗<rt>せん</rt></ruby><ruby>掘<rt>くつ</rt></ruby>を<ruby>防<rt>ふせ</rt></ruby>ぎ，<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby>や<ruby>法<rt>のり</rt></ruby><ruby>覆<rt>おおい</rt></ruby><ruby>工<rt>こう</rt></ruby>を<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>するものである。", "vi": "Công tác gia cố chân (根固工) ngăn xói lòng sông, bảo vệ móng kè và lớp phủ mái."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG thích hợp.
(2) Sai: giằng dọc (縦帯工) được bố trí ở ĐỈNH mái kè (法肩部) để ngăn hư hỏng phần đỉnh mái, không phải ở chân mái (法尻).
(1) Đúng: 横帯工 chia kè thành từng đoạn, ngăn hư hỏng lan rộng.
(3) Đúng: 小口止め工 bảo vệ hai đầu thượng – hạ lưu của kè.
(4) Đúng: 根固工 đặt trước móng kè để chống xói lòng sông.
Từ vựng:
• 護岸 (ごがん): Kè bảo vệ bờ
• 法覆工 (のりおおいこう): Lớp phủ mái
• 根固工 (ねがためこう): Công tác gia cố chân kè
• 法肩 (のりかた): Đỉnh mái dốc
• 洗掘 (せんくつ): Xói lở',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 21);

-- No.22
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 22, '専門土木',
  '<ruby>砂<rt>さ</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về đập ngăn bùn cát (砂防堰堤), mô tả nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>水<rt>みず</rt></ruby><ruby>通<rt>とお</rt></ruby>しは，<ruby>本<rt>ほん</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby>を<ruby>越<rt>えつ</rt></ruby><ruby>流<rt>りゅう</rt></ruby>する<ruby>流<rt>りゅう</rt></ruby><ruby>量<rt>りょう</rt></ruby>に<ruby>対<rt>たい</rt></ruby>して<ruby>十<rt>じゅう</rt></ruby><ruby>分<rt>ぶん</rt></ruby>な<ruby>大<rt>おお</rt></ruby>きさとし，その<ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>は<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>矩<rt>く</rt></ruby><ruby>形<rt>けい</rt></ruby>とする。", "vi": "Cửa tràn (水通し) có kích thước đủ lớn so với lưu lượng tràn qua đập chính, mặt cắt về nguyên tắc là hình chữ nhật."}, {"ja": "<ruby>水<rt>みず</rt></ruby><ruby>叩<rt>たた</rt></ruby>きは，<ruby>本<rt>ほん</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby>を<ruby>越<rt>えつ</rt></ruby><ruby>流<rt>りゅう</rt></ruby>した<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby>の<ruby>衝<rt>しょう</rt></ruby><ruby>撃<rt>げき</rt></ruby>を<ruby>緩<rt>かん</rt></ruby><ruby>和<rt>わ</rt></ruby>し，<ruby>洗<rt>せん</rt></ruby><ruby>掘<rt>くつ</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するために<ruby>設<rt>もう</rt></ruby>けられる。", "vi": "Sân tiêu năng (水叩き) được bố trí để giảm lực va đập của nước rơi sau khi tràn qua đập chính và chống xói."}, {"ja": "<ruby>本<rt>ほん</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby>の<ruby>袖<rt>そで</rt></ruby>は，<ruby>洪<rt>こう</rt></ruby><ruby>水<rt>ずい</rt></ruby>を<ruby>越<rt>えつ</rt></ruby><ruby>流<rt>りゅう</rt></ruby>させないために<ruby>設<rt>もう</rt></ruby>けられ，<ruby>両<rt>りょう</rt></ruby><ruby>岸<rt>がん</rt></ruby>に<ruby>向<rt>む</rt></ruby>かって<ruby>上<rt>のぼ</rt></ruby>り<ruby>勾<rt>こう</rt></ruby><ruby>配<rt>ばい</rt></ruby>とする。", "vi": "Vai đập (袖) của đập chính được bố trí để nước lũ không tràn qua, dốc lên dần về phía hai bờ."}, {"ja": "<ruby>水<rt>みず</rt></ruby><ruby>抜<rt>ぬ</rt></ruby>きは，<ruby>本<rt>ほん</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の<ruby>流<rt>りゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>の<ruby>切<rt>きり</rt></ruby><ruby>替<rt>か</rt></ruby>えや<ruby>堆<rt>たい</rt></ruby><ruby>砂<rt>さ</rt></ruby><ruby>後<rt>ご</rt></ruby>の<ruby>浸<rt>しん</rt></ruby><ruby>透<rt>とう</rt></ruby><ruby>水<rt>すい</rt></ruby>を<ruby>抜<rt>ぬ</rt></ruby>いて，<ruby>本<rt>ほん</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby>にかかる<ruby>水<rt>すい</rt></ruby><ruby>圧<rt>あつ</rt></ruby>を<ruby>軽<rt>けい</rt></ruby><ruby>減<rt>げん</rt></ruby>するために<ruby>設<rt>もう</rt></ruby>けられる。", "vi": "Lỗ thoát nước (水抜き) được bố trí để chuyển dòng khi thi công đập chính, thoát nước thấm sau khi bùn cát bồi đầy, giảm áp lực nước lên đập."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG thích hợp.
(1) Sai: mặt cắt cửa tràn về nguyên tắc là hình THANG NGƯỢC (逆台形), không phải hình chữ nhật (矩形).
(2) Đúng: 水叩き đỡ dòng nước rơi, chống xói chân đập.
(3) Đúng: vai đập không cho lũ tràn qua nên làm dốc lên về hai bờ.
(4) Đúng: 水抜き dùng dẫn dòng khi thi công và giảm áp lực nước về sau.
Từ vựng:
• 砂防堰堤 (さぼうえんてい): Đập ngăn bùn cát
• 水通し (みずとおし): Cửa tràn
• 水叩き (みずたたき): Sân tiêu năng
• 袖 (そで): Vai đập
• 矩形 (くけい): Hình chữ nhật',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 22);

-- No.23
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 23, '専門土木',
  '<ruby>地<rt>じ</rt></ruby>すべり<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về công trình phòng chống trượt đất (地すべり防止工), mô tả nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>杭<rt>くい</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>鋼<rt>こう</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>杭<rt>くい</rt></ruby>を<ruby>地<rt>じ</rt></ruby>すべり<ruby>斜<rt>しゃ</rt></ruby><ruby>面<rt>めん</rt></ruby>に<ruby>挿<rt>そう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>して，<ruby>斜<rt>しゃ</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>を<ruby>高<rt>たか</rt></ruby>める<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Công tác cọc (杭工) là phương pháp đưa cọc ống thép… vào mái dốc đang trượt để tăng ổn định mái dốc."}, {"ja": "<ruby>水<rt>すい</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>地<rt>ち</rt></ruby><ruby>表<rt>ひょう</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>水<rt>みず</rt></ruby>を<ruby>水<rt>すい</rt></ruby><ruby>路<rt>ろ</rt></ruby>に<ruby>集<rt>あつ</rt></ruby>め，<ruby>速<rt>すみ</rt></ruby>やかに<ruby>地<rt>じ</rt></ruby>すべり<ruby>地<rt>ち</rt></ruby><ruby>内<rt>ない</rt></ruby>に<ruby>浸<rt>しん</rt></ruby><ruby>透<rt>とう</rt></ruby>させる<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Công tác mương thoát nước (水路工) là phương pháp gom nước mặt vào mương rồi nhanh chóng cho thấm vào trong khu vực trượt."}, {"ja": "<ruby>集<rt>しゅう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>井<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>井<rt>い</rt></ruby><ruby>筒<rt>づつ</rt></ruby>（ケーソン）を<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>し，<ruby>集<rt>しゅう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>管<rt>かん</rt></ruby>により<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby>を<ruby>集<rt>しゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>し<ruby>排<rt>はい</rt></ruby><ruby>除<rt>じょ</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Giếng thu nước (集水井工) là phương pháp đặt giếng chìm (ケーソン), thu và thoát nước ngầm bằng ống thu nước."}, {"ja": "<ruby>横<rt>よこ</rt></ruby>ボーリング<ruby>工<rt>こう</rt></ruby>は，<ruby>帯<rt>たい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>層<rt>そう</rt></ruby>に<ruby>向<rt>む</rt></ruby>けてボーリングを<ruby>行<rt>おこな</rt></ruby>い，<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby>を<ruby>排<rt>はい</rt></ruby><ruby>除<rt>じょ</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Khoan ngang thoát nước (横ボーリング工) là phương pháp khoan về phía tầng chứa nước để thoát nước ngầm."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG thích hợp.
(2) Sai: nước mặt gom vào mương phải được nhanh chóng dẫn RA NGOÀI khu vực trượt, không cho thấm vào đất (nước thấm làm trượt đất nặng thêm).
(1) Đúng: cọc thuộc nhóm công trình ngăn giữ (抑止工), chống lại khối trượt.
(3) Đúng: 集水井 thu nước ngầm ở sâu qua các ống thu nước.
(4) Đúng: khoan ngang vào tầng chứa nước để hạ mực nước ngầm.
Từ vựng:
• 地すべり (じすべり): Trượt đất
• 浸透 (しんとう): Thấm
• 集水井 (しゅうすいせい): Giếng thu nước
• 帯水層 (たいすいそう): Tầng chứa nước
• 排除 (はいじょ): Thoát, loại bỏ',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 23);

-- No.24
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 24, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về nền đường (路床) của mặt đường asphalt, mô tả nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>置<rt>おき</rt></ruby><ruby>換<rt>か</rt></ruby>え<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby>な<ruby>現<rt>げん</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>一<rt>いち</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>全<rt>ぜん</rt></ruby><ruby>部<rt>ぶ</rt></ruby>を<ruby>良<rt>りょう</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>土<rt>ど</rt></ruby>で<ruby>置<rt>お</rt></ruby>き<ruby>換<rt>か</rt></ruby>える<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp thay đất (置換え工法) là thay một phần hoặc toàn bộ đất nền đường yếu hiện có bằng đất chất lượng tốt."}, {"ja": "<ruby>構<rt>こう</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>における<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>中<rt>ちゅう</rt></ruby><ruby>央<rt>おう</rt></ruby>プラントで<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Việc xử lý ổn định trong nền đường xây dựng (構築路床) về nguyên tắc được thực hiện tại trạm trộn trung tâm."}, {"ja": "<ruby>構<rt>こう</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>は，<ruby>交<rt>こう</rt></ruby><ruby>通<rt>つう</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>を<ruby>支<rt>し</rt></ruby><ruby>持<rt>じ</rt></ruby>する<ruby>層<rt>そう</rt></ruby>として<ruby>適<rt>てき</rt></ruby><ruby>切<rt>せつ</rt></ruby>な<ruby>支<rt>し</rt></ruby><ruby>持<rt>じ</rt></ruby><ruby>力<rt>りょく</rt></ruby>と<ruby>変<rt>へん</rt></ruby><ruby>形<rt>けい</rt></ruby><ruby>抵<rt>てい</rt></ruby><ruby>抗<rt>こう</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>求<rt>もと</rt></ruby>められる。", "vi": "Nền đường xây dựng, với vai trò là lớp đỡ tải trọng giao thông, cần có sức chịu tải và khả năng chống biến dạng phù hợp."}, {"ja": "<ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>の<ruby>最<rt>さい</rt></ruby><ruby>終<rt>しゅう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>では，トラック<ruby>等<rt>など</rt></ruby>を<ruby>低<rt>てい</rt></ruby><ruby>速<rt>そく</rt></ruby><ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby>させ，プルーフローリング<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>を<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>する。", "vi": "Ở công đoạn cuối của nền đường, cho xe tải… chạy chậm để thực hiện thí nghiệm lăn kiểm tra (プルーフローリング)."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG thích hợp.
(2) Sai: xử lý ổn định nền đường về nguyên tắc dùng phương pháp TRỘN TẠI CHỖ (路上混合方式), không phải trộn ở trạm trộn trung tâm.
(1) Đúng: thay đất là bỏ đất yếu, đắp đất tốt.
(3) Đúng: 構築路床 phải đủ sức chịu tải và chống biến dạng.
(4) Đúng: プルーフローリング kiểm tra độ đầm chặt và chỗ yếu của nền đường hoàn thiện.
Từ vựng:
• 路床 (ろしょう): Nền đường
• 置換え工法 (おきかえこうほう): Phương pháp thay đất
• 安定処理 (あんていしょり): Xử lý ổn định
• 支持力 (しじりょく): Sức chịu tải
• 低速走行 (ていそくそうこう): Chạy tốc độ chậm',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 24);

-- No.25
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 25, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về thi công mặt đường asphalt, mô tả nào KHÔNG thích hợp?',
  '[{"ja": "タックコートの<ruby>散<rt>さん</rt></ruby><ruby>布<rt>ぷ</rt></ruby><ruby>量<rt>りょう</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に0.3～0.6 $\\mathrm{\\ell/m^2}$ が<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby>である。", "vi": "Lượng tưới dính bám (タックコート) thông thường tiêu chuẩn là 0.3～0.6 ℓ/m²."}, {"ja": "<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>し<ruby>時<rt>じ</rt></ruby>の<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に110 ℃を<ruby>下<rt>した</rt></ruby><ruby>回<rt>まわ</rt></ruby>らないようにする。", "vi": "Nhiệt độ hỗn hợp khi rải thông thường không được thấp hơn 110 ℃."}, {"ja": "<ruby>初<rt>しょ</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に10～12 tのロードローラで<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Lu sơ bộ (初転圧) thông thường dùng lu bánh thép (ロードローラ) 10～12 t."}, {"ja": "<ruby>交<rt>こう</rt></ruby><ruby>通<rt>つう</rt></ruby><ruby>開<rt>かい</rt></ruby><ruby>放<rt>ほう</rt></ruby>の<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>表<rt>ひょう</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に70 ℃<ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>とする。", "vi": "Nhiệt độ bề mặt mặt đường khi thông xe thông thường là 70 ℃ trở xuống."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG thích hợp.
(4) Sai: nhiệt độ bề mặt khi thông xe thông thường phải từ 50 ℃ TRỞ XUỐNG, không phải 70 ℃. Thông xe khi còn nóng dễ gây lún vệt bánh.
(1) Đúng: lượng tưới dính bám tiêu chuẩn 0.3～0.6 ℓ/m².
(2) Đúng: nhiệt độ rải không dưới 110 ℃.
(3) Đúng: lu sơ bộ thường dùng lu bánh thép 10～12 t.
Từ vựng:
• 散布量 (さんぷりょう): Lượng phun tưới
• 敷均し (しきならし): Rải san
• 初転圧 (しょてんあつ): Lu sơ bộ
• 交通開放 (こうつうかいほう): Thông xe
• 表面温度 (ひょうめんおんど): Nhiệt độ bề mặt',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 25);

-- No.26
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 26, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>における<ruby>破<rt>は</rt></ruby><ruby>損<rt>そん</rt></ruby>の<ruby>特<rt>とく</rt></ruby><ruby>徴<rt>ちょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về đặc điểm hư hỏng của mặt đường asphalt, mô tả nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>縦<rt>じゅう</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>向<rt>こう</rt></ruby>の<ruby>凹<rt>おう</rt></ruby><ruby>凸<rt>とつ</rt></ruby>は，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>の<ruby>延<rt>えん</rt></ruby><ruby>長<rt>ちょう</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>向<rt>こう</rt></ruby>に<ruby>比<rt>ひ</rt></ruby><ruby>較<rt>かく</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>長<rt>なが</rt></ruby>い<ruby>波<rt>は</rt></ruby><ruby>長<rt>ちょう</rt></ruby>で<ruby>生<rt>しょう</rt></ruby>じる<ruby>凹<rt>おう</rt></ruby><ruby>凸<rt>とつ</rt></ruby>である。", "vi": "Gồ ghề theo phương dọc (縦断方向の凹凸) là gồ ghề có bước sóng tương đối dài theo chiều dài đường."}, {"ja": "ヘアクラックは，<ruby>主<rt>おも</rt></ruby>に<ruby>表<rt>ひょう</rt></ruby><ruby>層<rt>そう</rt></ruby>に<ruby>生<rt>しょう</rt></ruby>じる<ruby>幅<rt>はば</rt></ruby>1 mm<ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby>の<ruby>比<rt>ひ</rt></ruby><ruby>較<rt>かく</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>短<rt>みじか</rt></ruby>いひび<ruby>割<rt>わ</rt></ruby>れである。", "vi": "Nứt chân chim (ヘアクラック) là vết nứt tương đối ngắn, rộng khoảng 1 mm, chủ yếu xuất hiện ở lớp mặt."}, {"ja": "わだち<ruby>掘<rt>ぼ</rt></ruby>れは，<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby><ruby>軌<rt>き</rt></ruby><ruby>跡<rt>せき</rt></ruby><ruby>部<rt>ぶ</rt></ruby>や<ruby>低<rt>てい</rt></ruby><ruby>速<rt>そく</rt></ruby>で<ruby>走<rt>はし</rt></ruby>るところに<ruby>生<rt>しょう</rt></ruby>じる<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>の<ruby>横<rt>おう</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>向<rt>こう</rt></ruby>の<ruby>凹<rt>おう</rt></ruby><ruby>凸<rt>とつ</rt></ruby>である。", "vi": "Lún vệt bánh xe (わだち掘れ) là gồ ghề theo phương ngang đường, xuất hiện ở vệt bánh xe và nơi xe chạy chậm."}, {"ja": "<ruby>線<rt>せん</rt></ruby><ruby>状<rt>じょう</rt></ruby>ひび<ruby>割<rt>わ</rt></ruby>れは，<ruby>縦<rt>たて</rt></ruby>・<ruby>横<rt>よこ</rt></ruby>に<ruby>幅<rt>はば</rt></ruby>5 mm<ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby>で<ruby>生<rt>しょう</rt></ruby>じる<ruby>亀<rt>かめ</rt></ruby>の<ruby>甲<rt>こう</rt></ruby><ruby>羅<rt>ら</rt></ruby>のようなひび<ruby>割<rt>わ</rt></ruby>れである。", "vi": "Nứt dạng đường (線状ひび割れ) là vết nứt như mai rùa, xuất hiện theo chiều dọc và ngang với bề rộng khoảng 5 mm."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG thích hợp.
(4) Sai: nứt dạng đường (線状ひび割れ) là vết nứt dài chạy thành đường theo chiều dọc hoặc ngang. Vết nứt giống mai rùa là nứt mai rùa (亀甲状ひび割れ), một dạng hư hỏng khác.
(1) Đúng: gồ ghề dọc có bước sóng tương đối dài.
(2) Đúng: ヘアクラック là các vết nứt nhỏ, ngắn ở lớp mặt.
(3) Đúng: わだち掘れ là lún theo vệt bánh xe, thấy rõ trên mặt cắt ngang.
Từ vựng:
• 破損 (はそん): Hư hỏng
• 凹凸 (おうとつ): Lồi lõm, gồ ghề
• わだち掘れ (わだちぼれ): Lún vệt bánh xe
• 線状ひび割れ (せんじょうひびわれ): Nứt dạng đường
• 甲羅 (こうら): Mai (rùa, cua)',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 26);

-- No.27
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 27, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のコンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>特<rt>とく</rt></ruby><ruby>徴<rt>ちょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về đặc điểm của mặt đường bê tông xi măng, mô tả nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>コンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>のコンクリート<ruby>版<rt>ばん</rt></ruby>は，<ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>に<ruby>対<rt>たい</rt></ruby><ruby>応<rt>おう</rt></ruby>できる<ruby>目<rt>め</rt></ruby><ruby>地<rt>じ</rt></ruby>を<ruby>設<rt>もう</rt></ruby>ける。", "vi": "Tấm bê tông của mặt đường bê tông thông thường có bố trí khe nối (目地) để thích ứng với thay đổi nhiệt độ."}, {"ja": "<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>コンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>のコンクリート<ruby>版<rt>ばん</rt></ruby>は，<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>支<rt>し</rt></ruby><ruby>持<rt>じ</rt></ruby><ruby>力<rt>りょく</rt></ruby>が<ruby>弱<rt>よわ</rt></ruby>い<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は<ruby>鉄<rt>てつ</rt></ruby><ruby>網<rt>もう</rt></ruby>を<ruby>入<rt>い</rt></ruby>れる。", "vi": "Tấm bê tông của mặt đường bê tông thông thường được đặt lưới thép khi sức chịu tải của nền yếu."}, {"ja": "コンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>は，コンクリートのたわみ<ruby>性<rt>せい</rt></ruby>で<ruby>交<rt>こう</rt></ruby><ruby>通<rt>つう</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>を<ruby>支<rt>ささ</rt></ruby>える。", "vi": "Mặt đường bê tông đỡ tải trọng giao thông nhờ tính mềm dẻo (たわみ性) của bê tông."}, {"ja": "コンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に<ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>が<ruby>長<rt>なが</rt></ruby>く<ruby>部<rt>ぶ</rt></ruby><ruby>分<rt>ぶん</rt></ruby><ruby>的<rt>てき</rt></ruby>な<ruby>補<rt>ほ</rt></ruby><ruby>修<rt>しゅう</rt></ruby>が<ruby>困<rt>こん</rt></ruby><ruby>難<rt>なん</rt></ruby>である。", "vi": "Mặt đường bê tông thông thường có thời gian bảo dưỡng dài và khó sửa chữa cục bộ."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả KHÔNG thích hợp.
(3) Sai: mặt đường bê tông là mặt đường CỨNG (剛性舗装), đỡ tải trọng bằng cường độ uốn và độ cứng của tấm bê tông. Mặt đường mềm (たわみ性舗装) là mặt đường asphalt.
(1) Đúng: khe nối cho phép tấm co giãn khi nhiệt độ thay đổi.
(2) Đúng: lưới thép (鉄網) giúp hạn chế vết nứt khi nền yếu.
(4) Đúng: phải chờ bê tông đủ cường độ, sửa chữa từng phần cũng khó.
Từ vựng:
• 版 (ばん): Tấm (bản) bê tông
• 目地 (めじ): Khe nối
• 鉄網 (てつもう): Lưới thép
• 養生 (ようじょう): Bảo dưỡng
• たわみ性 (たわみせい): Tính mềm dẻo',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 27);

-- No.28
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 28, '専門土木',
  'ダムの<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về thi công đập (ダム), mô tả nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>中<rt>ちゅう</rt></ruby><ruby>央<rt>おう</rt></ruby>コア<ruby>型<rt>がた</rt></ruby>ロックフィルダムは，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に<ruby>堤<rt>てい</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>中<rt>ちゅう</rt></ruby><ruby>央<rt>おう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>に<ruby>透<rt>とう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>性<rt>せい</rt></ruby>の<ruby>高<rt>たか</rt></ruby>い<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>を<ruby>用<rt>もち</rt></ruby>い，<ruby>上<rt>じょう</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>下<rt>か</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>にそれぞれ<ruby>遮<rt>しゃ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>性<rt>せい</rt></ruby>の<ruby>高<rt>たか</rt></ruby>い<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いて<ruby>盛<rt>も</rt></ruby>り<ruby>立<rt>た</rt></ruby>てる。", "vi": "Đập đá đổ lõi giữa (中央コア型ロックフィルダム) thường dùng vật liệu thấm nước cao ở phần giữa thân đập, còn phần thượng lưu và hạ lưu dùng vật liệu chống thấm cao để đắp."}, {"ja": "コンクリートダムの<ruby>堤<rt>てい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>工<rt>こう</rt></ruby>であるRCD<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>単<rt>たん</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>量<rt>りょう</rt></ruby>が<ruby>少<rt>すく</rt></ruby>なく，<ruby>超<rt>ちょう</rt></ruby><ruby>硬<rt>かた</rt></ruby><ruby>練<rt>ね</rt></ruby>りコンクリートを<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>ローラで<ruby>締<rt>し</rt></ruby>め<ruby>固<rt>かた</rt></ruby>める<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp RCD, dùng cho thân đập bê tông, là đầm chặt bê tông siêu khô (ít nước) bằng lu rung."}, {"ja": "ダム<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に<ruby>大<rt>だい</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>模<rt>ぼ</rt></ruby>で<ruby>長<rt>ちょう</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>にわたるため，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>に<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>な<ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby>，<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>を<ruby>十<rt>じゅう</rt></ruby><ruby>分<rt>ぶん</rt></ruby>に<ruby>把<rt>は</rt></ruby><ruby>握<rt>あく</rt></ruby>し，<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby>を<ruby>適<rt>てき</rt></ruby><ruby>切<rt>せつ</rt></ruby>に<ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>することが<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby>で<ruby>合<rt>ごう</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>的<rt>てき</rt></ruby>な<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>ううえで<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>である。", "vi": "Công trình đập thường quy mô lớn, kéo dài, nên việc nắm rõ thiết bị, máy móc cần thiết và bố trí thiết bị thi công hợp lý là cần thiết để thi công an toàn, hiệu quả."}, {"ja": "ダムの<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>工<rt>こう</rt></ruby>であるベンチカット<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，せん<ruby>孔<rt>こう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>で<ruby>穴<rt>あな</rt></ruby>をあけて<ruby>爆<rt>ばく</rt></ruby><ruby>破<rt>は</rt></ruby>し，<ruby>順<rt>じゅん</rt></ruby><ruby>次<rt>じ</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>方<rt>ほう</rt></ruby>から<ruby>下<rt>か</rt></ruby><ruby>方<rt>ほう</rt></ruby>に<ruby>切<rt>き</rt></ruby>り<ruby>下<rt>さ</rt></ruby>げ<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp đào theo bậc (ベンチカット), dùng đào móng đập, là khoan lỗ bằng máy khoan, nổ mìn rồi đào hạ dần từ trên xuống."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG thích hợp.
(1) Sai: nói ngược. Lõi giữa dùng vật liệu chống thấm cao (遮水性, đất sét), phần thượng lưu và hạ lưu dùng vật liệu thấm nước cao (透水性, đá) để giữ ổn định.
(2) Đúng: RCD dùng bê tông siêu khô, ít nước, đầm bằng lu rung.
(3) Đúng: lập kế hoạch thiết bị hợp lý giúp thi công an toàn và kinh tế.
(4) Đúng: ベンチカット đào theo từng bậc từ trên xuống.
Từ vựng:
• 堤体 (ていたい): Thân đập
• 遮水性 (しゃすいせい): Tính chống thấm
• 透水性 (とうすいせい): Tính thấm nước
• 超硬練り (ちょうかたねり): Trộn siêu khô
• 掘削 (くっさく): Đào',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 28);

-- No.29
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 29, '専門土木',
  'トンネルの<ruby>山<rt>さん</rt></ruby><ruby>岳<rt>がく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>における<ruby>覆<rt>ふっ</rt></ruby><ruby>工<rt>こう</rt></ruby>コンクリートの<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>留<rt>りゅう</rt></ruby><ruby>意<rt>い</rt></ruby><ruby>点<rt>てん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về lưu ý khi thi công bê tông vỏ hầm (覆工コンクリート) trong phương pháp đào hầm qua núi (山岳工法), mô tả nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>覆<rt>ふっ</rt></ruby><ruby>工<rt>こう</rt></ruby>コンクリートの<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby>は，<ruby>練<rt>ね</rt></ruby>り<ruby>混<rt>ま</rt></ruby>ぜ<ruby>後<rt>ご</rt></ruby>，<ruby>所<rt>しょ</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>内<rt>ない</rt></ruby>に<ruby>打<rt>う</rt></ruby>ち<ruby>込<rt>こ</rt></ruby>めるように<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby>する。", "vi": "Bê tông vỏ hầm được vận chuyển sao cho có thể đổ trong thời gian quy định sau khi trộn."}, {"ja": "<ruby>覆<rt>ふっ</rt></ruby><ruby>工<rt>こう</rt></ruby>コンクリートの<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>みは，<ruby>地<rt>じ</rt></ruby><ruby>山<rt>やま</rt></ruby>の<ruby>変<rt>へん</rt></ruby><ruby>位<rt>い</rt></ruby>が<ruby>収<rt>しゅう</rt></ruby><ruby>束<rt>そく</rt></ruby>した<ruby>後<rt>のち</rt></ruby>に<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Việc đổ bê tông vỏ hầm được thực hiện sau khi chuyển vị của địa tầng xung quanh đã ổn định."}, {"ja": "<ruby>覆<rt>ふっ</rt></ruby><ruby>工<rt>こう</rt></ruby>コンクリートの<ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby>は，<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>み<ruby>後<rt>ご</rt></ruby>，できるだけ<ruby>低<rt>てい</rt></ruby><ruby>温<rt>おん</rt></ruby>，<ruby>低<rt>てい</rt></ruby><ruby>湿<rt>しつ</rt></ruby><ruby>度<rt>ど</rt></ruby>を<ruby>保<rt>たも</rt></ruby>ち，<ruby>適<rt>てき</rt></ruby><ruby>切<rt>せつ</rt></ruby>な<ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>行<rt>おこな</rt></ruby>う。", "vi": "Bảo dưỡng bê tông vỏ hầm: sau khi đổ, giữ nhiệt độ và độ ẩm càng thấp càng tốt trong thời gian thích hợp."}, {"ja": "<ruby>覆<rt>ふっ</rt></ruby><ruby>工<rt>こう</rt></ruby>コンクリートの<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby>の<ruby>取<rt>とり</rt></ruby><ruby>外<rt>はず</rt></ruby>しは，<ruby>打<rt>う</rt></ruby>ち<ruby>込<rt>こ</rt></ruby>んだコンクリートが<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>な<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>に<ruby>達<rt>たっ</rt></ruby>した<ruby>後<rt>のち</rt></ruby>に<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Việc tháo ván khuôn bê tông vỏ hầm được thực hiện sau khi bê tông đã đổ đạt cường độ cần thiết."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả KHÔNG thích hợp.
(3) Sai: khi bảo dưỡng phải giữ nhiệt độ thích hợp và độ ẩm đầy đủ (giữ ẩm), không phải nhiệt độ thấp, độ ẩm thấp — bê tông bị khô sẽ nứt, không đạt cường độ.
(1) Đúng: phải đổ trong thời gian quy định tính từ lúc trộn.
(2) Đúng: về nguyên tắc đổ vỏ hầm khi địa tầng đã ngừng biến dạng.
(4) Đúng: chỉ tháo ván khuôn khi đủ cường độ.
Từ vựng:
• 覆工 (ふっこう): Vỏ hầm (lớp lót)
• 地山 (じやま): Địa tầng tự nhiên
• 変位 (へんい): Chuyển vị
• 収束 (しゅうそく): Ổn định, hội tụ
• 型枠 (かたわく): Ván khuôn',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 29);

-- No.30
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 30, '専門土木',
  '<ruby>海<rt>かい</rt></ruby><ruby>岸<rt>がん</rt></ruby>における<ruby>異<rt>い</rt></ruby><ruby>形<rt>けい</rt></ruby>コンクリートブロック（<ruby>消<rt>しょう</rt></ruby><ruby>波<rt>は</rt></ruby>ブロック）による<ruby>消<rt>しょう</rt></ruby><ruby>波<rt>は</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về công trình tiêu sóng (消波工) ở bờ biển bằng khối bê tông dị hình (khối tiêu sóng), mô tả nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>層<rt>そう</rt></ruby><ruby>積<rt>づ</rt></ruby>みは，<ruby>規<rt>き</rt></ruby><ruby>則<rt>そく</rt></ruby><ruby>正<rt>ただ</rt></ruby>しく<ruby>配<rt>はい</rt></ruby><ruby>列<rt>れつ</rt></ruby>する<ruby>積<rt>つ</rt></ruby>み<ruby>方<rt>かた</rt></ruby>で，<ruby>整<rt>せい</rt></ruby><ruby>然<rt>ぜん</rt></ruby>と<ruby>並<rt>なら</rt></ruby>び<ruby>外<rt>がい</rt></ruby><ruby>観<rt>かん</rt></ruby>が<ruby>美<rt>うつく</rt></ruby>しく，<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>良<rt>よ</rt></ruby>い。", "vi": "Xếp lớp (層積み) là cách xếp theo quy tắc, hàng lối ngay ngắn, hình thức đẹp và ổn định tốt."}, {"ja": "<ruby>層<rt>そう</rt></ruby><ruby>積<rt>づ</rt></ruby>みは，<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby>どおりの<ruby>据<rt>すえ</rt></ruby><ruby>付<rt>つ</rt></ruby>けができて，<ruby>海<rt>かい</rt></ruby><ruby>岸<rt>がん</rt></ruby><ruby>線<rt>せん</rt></ruby>の<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>は<ruby>容<rt>よう</rt></ruby><ruby>易<rt>い</rt></ruby>である。", "vi": "Xếp lớp có thể lắp đặt đúng theo thiết kế, thi công ở đoạn cong của đường bờ biển… cũng dễ dàng."}, {"ja": "<ruby>乱<rt>らん</rt></ruby><ruby>積<rt>づ</rt></ruby>みは，<ruby>不<rt>ふ</rt></ruby><ruby>整<rt>せい</rt></ruby><ruby>形<rt>けい</rt></ruby>に<ruby>積<rt>つ</rt></ruby>む<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>で<ruby>据<rt>すえ</rt></ruby><ruby>付<rt>つ</rt></ruby>けが<ruby>容<rt>よう</rt></ruby><ruby>易<rt>い</rt></ruby>であるが，<ruby>据<rt>す</rt></ruby>え<ruby>付<rt>つ</rt></ruby>け<ruby>時<rt>じ</rt></ruby>は<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>性<rt>せい</rt></ruby>に<ruby>劣<rt>おと</rt></ruby>る。", "vi": "Xếp rối (乱積み) là xếp không theo hình dạng quy tắc, lắp đặt dễ, nhưng lúc mới đặt thì kém ổn định."}, {"ja": "<ruby>乱<rt>らん</rt></ruby><ruby>積<rt>づ</rt></ruby>みは，<ruby>高<rt>たか</rt></ruby><ruby>波<rt>なみ</rt></ruby>を<ruby>受<rt>う</rt></ruby>けるたびに<ruby>沈<rt>ちん</rt></ruby><ruby>下<rt>か</rt></ruby>し，<ruby>徐<rt>じょ</rt></ruby><ruby>々<rt>じょ</rt></ruby>にブロックのかみ<ruby>合<rt>あ</rt></ruby>わせが<ruby>良<rt>よ</rt></ruby>くなり<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>する。", "vi": "Xếp rối: mỗi lần chịu sóng lớn các khối lại lún xuống, dần dần ăn khớp tốt hơn và ổn định."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG thích hợp.
(2) Sai: xếp lớp đòi hỏi đặt đúng vị trí theo quy tắc nên ở đoạn cong của đường bờ biển rất KHÓ thi công.
(1) Đúng: xếp lớp ngay ngắn, đẹp và ổn định ngay từ đầu.
(3) Đúng: xếp rối dễ đặt nhưng độ ổn định ban đầu kém.
(4) Đúng: qua các đợt sóng, các khối lún và cài chặt vào nhau.
Từ vựng:
• 消波ブロック (しょうはブロック): Khối tiêu sóng
• 層積み (そうづみ): Xếp lớp
• 乱積み (らんづみ): Xếp rối
• 据付け (すえつけ): Lắp đặt
• 沈下 (ちんか): Lún',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 30);

-- No.31
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 31, '専門土木',
  'グラブ<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby><ruby>船<rt>せん</rt></ruby>による<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về thi công bằng tàu nạo vét gầu ngoạm (グラブ浚渫船), mô tả nào KHÔNG thích hợp?',
  '[{"ja": "グラブ<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby><ruby>船<rt>せん</rt></ruby>は，<ruby>岸<rt>がん</rt></ruby><ruby>壁<rt>ぺき</rt></ruby>など<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby><ruby>前<rt>ぜん</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby>や<ruby>狭<rt>せま</rt></ruby>い<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>での<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby>もできる。", "vi": "Tàu gầu ngoạm có thể nạo vét cả trước các công trình như bến tàu hoặc ở nơi chật hẹp."}, {"ja": "グラブ<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby><ruby>船<rt>せん</rt></ruby>は，ポンプ<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby><ruby>船<rt>せん</rt></ruby>に<ruby>比<rt>くら</rt></ruby>べ，<ruby>底<rt>てい</rt></ruby><ruby>面<rt>めん</rt></ruby>を<ruby>平<rt>へい</rt></ruby><ruby>坦<rt>たん</rt></ruby>に<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げるのが<ruby>容<rt>よう</rt></ruby><ruby>易<rt>い</rt></ruby>である。", "vi": "So với tàu nạo vét kiểu bơm hút, tàu gầu ngoạm dễ hoàn thiện đáy bằng phẳng hơn."}, {"ja": "<ruby>出<rt>で</rt></ruby><ruby>来<rt>き</rt></ruby><ruby>形<rt>がた</rt></ruby>の<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby><ruby>測<rt>そく</rt></ruby><ruby>量<rt>りょう</rt></ruby>は，<ruby>音<rt>おん</rt></ruby><ruby>響<rt>きょう</rt></ruby><ruby>測<rt>そく</rt></ruby><ruby>深<rt>しん</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>等<rt>など</rt></ruby>により，グラブ<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby><ruby>船<rt>せん</rt></ruby>が<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>にいる<ruby>間<rt>あいだ</rt></ruby>に<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Đo đạc xác nhận khối lượng hoàn thành (出来形) được thực hiện bằng máy đo sâu hồi âm… trong khi tàu nạo vét còn ở công trường."}, {"ja": "グラブ<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby><ruby>船<rt>せん</rt></ruby>の<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>的<rt>てき</rt></ruby>な<ruby>船<rt>せん</rt></ruby><ruby>団<rt>だん</rt></ruby>は，グラブ<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby><ruby>船<rt>せん</rt></ruby>，<ruby>引<rt>ひき</rt></ruby><ruby>船<rt>ふね</rt></ruby>，<ruby>土<rt>ど</rt></ruby><ruby>運<rt>うん</rt></ruby><ruby>船<rt>せん</rt></ruby>，<ruby>揚<rt>よう</rt></ruby>びょう<ruby>船<rt>せん</rt></ruby>である。", "vi": "Đội tàu tiêu chuẩn của tàu gầu ngoạm gồm: tàu nạo vét, tàu kéo, sà lan chở đất và tàu thả neo."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG thích hợp.
(2) Sai: tàu gầu ngoạm múc từng gầu nên đáy lồi lõm, KHÓ hoàn thiện bằng phẳng hơn tàu bơm hút (ポンプ浚渫船).
(1) Đúng: gầu ngoạm làm được ở chỗ hẹp và sát công trình.
(3) Đúng: đo khi tàu còn tại chỗ để chỗ chưa đạt có thể nạo vét lại ngay.
(4) Đúng: đó là thành phần đội tàu tiêu chuẩn.
Từ vựng:
• 浚渫 (しゅんせつ): Nạo vét
• 岸壁 (がんぺき): Tường bến
• 出来形 (できがた): Hình khối hoàn thành
• 音響測深機 (おんきょうそくしんき): Máy đo sâu hồi âm
• 土運船 (どうんせん): Sà lan chở đất',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 31);

-- No.32
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 32, '専門土木',
  '<ruby>鉄<rt>てつ</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>における<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về thi công đường ray (軌道) trong công trình đường sắt, mô tả nào KHÔNG thích hợp?',
  '[{"ja": "バラスト<ruby>道<rt>どう</rt></ruby><ruby>床<rt>しょう</rt></ruby>の<ruby>砕<rt>さい</rt></ruby><ruby>石<rt>せき</rt></ruby>は，<ruby>吸<rt>きゅう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>率<rt>りつ</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きく，<ruby>強<rt>きょう</rt></ruby><ruby>固<rt>こ</rt></ruby>で<ruby>靭<rt>じん</rt></ruby><ruby>性<rt>せい</rt></ruby>に<ruby>富<rt>と</rt></ruby>み，<ruby>耐<rt>たい</rt></ruby><ruby>摩<rt>ま</rt></ruby><ruby>耗<rt>もう</rt></ruby><ruby>性<rt>せい</rt></ruby>に<ruby>優<rt>すぐ</rt></ruby>れたものを<ruby>選<rt>えら</rt></ruby>ぶ。", "vi": "Đá dăm làm lớp ba lát (バラスト道床) nên chọn loại có độ hút nước lớn, cứng chắc, dẻo dai và chịu mài mòn tốt."}, {"ja": "<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>は，<ruby>十<rt>じゅう</rt></ruby><ruby>分<rt>ぶん</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>固<rt>こ</rt></ruby>で<ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>な<ruby>弾<rt>だん</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>有<rt>ゆう</rt></ruby>し，<ruby>道<rt>どう</rt></ruby><ruby>床<rt>しょう</rt></ruby><ruby>内<rt>ない</rt></ruby>の<ruby>水<rt>みず</rt></ruby>を<ruby>速<rt>すみ</rt></ruby>やかに<ruby>排<rt>はい</rt></ruby><ruby>除<rt>じょ</rt></ruby>するよう<ruby>考<rt>こう</rt></ruby><ruby>慮<rt>りょ</rt></ruby>する。", "vi": "Nền đường sắt (路盤) cần đủ cứng chắc, có độ đàn hồi thích hợp và được tính toán để thoát nhanh nước trong lớp ba lát."}, {"ja": "マクラギは，レールを<ruby>強<rt>きょう</rt></ruby><ruby>固<rt>こ</rt></ruby>に<ruby>締<rt>てい</rt></ruby><ruby>結<rt>けつ</rt></ruby>し<ruby>十<rt>じゅう</rt></ruby><ruby>分<rt>ぶん</rt></ruby>な<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>を<ruby>有<rt>ゆう</rt></ruby>するほか，<ruby>耐<rt>たい</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>年<rt>ねん</rt></ruby><ruby>数<rt>すう</rt></ruby>が<ruby>長<rt>なが</rt></ruby>いものを<ruby>選<rt>せん</rt></ruby><ruby>択<rt>たく</rt></ruby>する。", "vi": "Tà vẹt (マクラギ) ngoài việc liên kết chắc ray và đủ cường độ, nên chọn loại có tuổi thọ dài."}, {"ja": "バラスト<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby>は，<ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>の<ruby>繰<rt>くり</rt></ruby><ruby>返<rt>かえ</rt></ruby>しにより<ruby>変<rt>へん</rt></ruby><ruby>位<rt>い</rt></ruby>が<ruby>生<rt>しょう</rt></ruby>じやすく，<ruby>日<rt>にち</rt></ruby><ruby>常<rt>じょう</rt></ruby><ruby>点<rt>てん</rt></ruby><ruby>検<rt>けん</rt></ruby>と<ruby>保<rt>ほ</rt></ruby><ruby>守<rt>しゅ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>が<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>である。", "vi": "Đường ray ba lát dễ bị xê dịch do tải trọng tàu lặp đi lặp lại, cần kiểm tra hằng ngày và bảo trì."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG thích hợp.
(1) Sai: đá ba lát phải có độ hút nước NHỎ. Đá hút nước nhiều thì cường độ thấp, dễ phong hoá và vỡ.
(2) Đúng: 路盤 cần cứng chắc, đàn hồi vừa phải và thoát nước tốt.
(3) Đúng: tà vẹt phải giữ chặt ray, đủ cường độ, bền lâu.
(4) Đúng: đường ba lát dễ biến dạng nên cần bảo trì thường xuyên.
Từ vựng:
• 道床 (どうしょう): Lớp ba lát
• 砕石 (さいせき): Đá dăm
• 吸水率 (きゅうすいりつ): Độ hút nước
• 締結 (ていけつ): Liên kết chặt
• 耐摩耗性 (たいまもうせい): Tính chịu mài mòn',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 32);

-- No.33
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 33, '専門土木',
  '<ruby>鉄<rt>てつ</rt></ruby><ruby>道<rt>どう</rt></ruby>（<ruby>在<rt>ざい</rt></ruby><ruby>来<rt>らい</rt></ruby><ruby>線<rt>せん</rt></ruby>）の<ruby>営<rt>えい</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>における<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về tổ chức bảo đảm an toàn cho công trình thi công trong phạm vi tuyến đường sắt đang khai thác (営業線内工事, đường sắt thường), mô tả nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby><ruby>見<rt>み</rt></ruby><ruby>張<rt>はり</rt></ruby><ruby>員<rt>いん</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>特<rt>とく</rt></ruby><ruby>殊<rt>しゅ</rt></ruby><ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby><ruby>見<rt>み</rt></ruby><ruby>張<rt>はり</rt></ruby><ruby>員<rt>いん</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>ごとに<ruby>専<rt>せん</rt></ruby><ruby>任<rt>にん</rt></ruby>の<ruby>者<rt>もの</rt></ruby>を<ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>しなければならない。", "vi": "Nhân viên cảnh giới tàu (列車見張員) và nhân viên cảnh giới tàu đặc biệt phải bố trí người chuyên trách cho từng công trường."}, {"ja": "<ruby>停<rt>てい</rt></ruby><ruby>電<rt>でん</rt></ruby><ruby>責<rt>せき</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>ごとに<ruby>専<rt>せん</rt></ruby><ruby>任<rt>にん</rt></ruby>の<ruby>者<rt>もの</rt></ruby>を<ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>しなければならない。", "vi": "Người phụ trách cắt điện (停電責任者) phải bố trí người chuyên trách cho từng công trường."}, {"ja": "<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>ごとに<ruby>専<rt>せん</rt></ruby><ruby>任<rt>にん</rt></ruby>の<ruby>者<rt>もの</rt></ruby>を<ruby>常<rt>じょう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>しなければならない。", "vi": "Người quản lý thi công đường ray (軌道工事管理者) phải luôn bố trí người chuyên trách cho từng công trường."}, {"ja": "<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>ごとに<ruby>専<rt>せん</rt></ruby><ruby>任<rt>にん</rt></ruby>の<ruby>者<rt>もの</rt></ruby>を<ruby>常<rt>じょう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>しなければならない。", "vi": "Người quản lý thi công (工事管理者) phải luôn bố trí người chuyên trách cho từng công trường."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG thích hợp.
(2) Sai: 停電責任者 không bắt buộc phải là người chuyên trách cho từng công trường; người này được bố trí khi có công việc cần cắt điện.
(1) Đúng: nhân viên cảnh giới tàu phải chuyên trách, không kiêm nhiệm việc khác.
(3) Đúng: 軌道工事管理者 phải chuyên trách và có mặt thường xuyên tại từng công trường.
(4) Đúng: 工事管理者 cũng phải chuyên trách và có mặt thường xuyên.
Từ vựng:
• 営業線 (えいぎょうせん): Tuyến đang khai thác
• 列車見張員 (れっしゃみはりいん): Nhân viên cảnh giới tàu
• 停電責任者 (ていでんせきにんしゃ): Người phụ trách cắt điện
• 専任 (せんにん): Chuyên trách
• 常時配置 (じょうじはいち): Bố trí thường trực',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 33);

-- No.34
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 34, '専門土木',
  'シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về thi công bằng phương pháp khiên đào (シールド工法), mô tả nào KHÔNG thích hợp?',
  '[{"ja": "シールド<ruby>推<rt>すい</rt></ruby><ruby>進<rt>しん</rt></ruby><ruby>後<rt>ご</rt></ruby>にセグメント<ruby>外<rt>がい</rt></ruby><ruby>周<rt>しゅう</rt></ruby>に<ruby>生<rt>しょう</rt></ruby>じる<ruby>空<rt>くう</rt></ruby><ruby>隙<rt>げき</rt></ruby>には，モルタル<ruby>等<rt>など</rt></ruby>を<ruby>注<rt>ちゅう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>する。", "vi": "Sau khi khiên tiến lên, khe hở phát sinh ở chu vi ngoài của vòng vỏ hầm (セグメント) được bơm vữa…"}, {"ja": "シールドのフード<ruby>部<rt>ぶ</rt></ruby>には，シールドを<ruby>推<rt>すい</rt></ruby><ruby>進<rt>しん</rt></ruby>させるジャッキを<ruby>備<rt>そな</rt></ruby>えている。", "vi": "Phần mũ khiên (フード部) có trang bị các kích để đẩy khiên tiến lên."}, {"ja": "シールドのテール<ruby>部<rt>ぶ</rt></ruby>には，<ruby>覆<rt>ふっ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>ができる<ruby>機<rt>き</rt></ruby><ruby>構<rt>こう</rt></ruby>を<ruby>備<rt>そな</rt></ruby>えている。", "vi": "Phần đuôi khiên (テール部) có cơ cấu để thực hiện công tác lắp vỏ hầm."}, {"ja": "<ruby>覆<rt>ふっ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いるセグメントの<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>は，コンクリート<ruby>製<rt>せい</rt></ruby>や<ruby>鋼<rt>こう</rt></ruby><ruby>製<rt>せい</rt></ruby>のものがある。", "vi": "Các loại segment dùng làm vỏ hầm có loại bằng bê tông và loại bằng thép."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG thích hợp.
(2) Sai: kích đẩy (シールドジャッキ) đặt ở phần giữa thân khiên (ガーダー部). Phần mũ (フード部) ở phía trước dùng để đào và giữ ổn định gương đào.
(1) Đúng: bơm vữa lấp khe hở sau vỏ (裏込め注入) để hạn chế lún mặt đất.
(3) Đúng: segment được lắp ráp trong phần đuôi khiên.
(4) Đúng: segment thường bằng bê tông hoặc bằng thép.
Từ vựng:
• 推進 (すいしん): Đẩy tiến
• 空隙 (くうげき): Khe hở
• 覆工 (ふっこう): Lắp vỏ hầm
• 注入 (ちゅうにゅう): Bơm phụt
• 外周 (がいしゅう): Chu vi ngoài',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 34);

-- No.35
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 35, '専門土木',
  '<ruby>上<rt>じょう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>道<rt>どう</rt></ruby>の<ruby>管<rt>かん</rt></ruby><ruby>布<rt>ふ</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về công tác đặt ống cấp nước (上水道の管布設工), mô tả nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>管<rt>かん</rt></ruby>の<ruby>布<rt>ふ</rt></ruby><ruby>設<rt>せつ</rt></ruby>にあたっての<ruby>新<rt>しん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>管<rt>かん</rt></ruby>と<ruby>既<rt>き</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>埋<rt>まい</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>管<rt>かん</rt></ruby>との<ruby>離<rt>はな</rt></ruby>れは，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として30 cm<ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>とする。", "vi": "Khi đặt ống, khoảng cách giữa ống mới và ống ngầm hiện có về nguyên tắc từ 30 cm trở lên."}, {"ja": "<ruby>土<rt>ど</rt></ruby><ruby>留<rt>どめ</rt></ruby><ruby>工<rt>こう</rt></ruby>における<ruby>切<rt>きり</rt></ruby><ruby>梁<rt>ばり</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>の<ruby>水<rt>すい</rt></ruby><ruby>平<rt>へい</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>隔<rt>かく</rt></ruby>は，2 m<ruby>以<rt>い</rt></ruby><ruby>内<rt>ない</rt></ruby>を<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby>とする。", "vi": "Trong công tác chống vách hố đào, khoảng cách ngang của vị trí thanh chống (切梁) tiêu chuẩn là trong vòng 2 m."}, {"ja": "<ruby>管<rt>かん</rt></ruby>の<ruby>布<rt>ふ</rt></ruby><ruby>設<rt>せつ</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>高<rt>こう</rt></ruby><ruby>所<rt>しょ</rt></ruby>から<ruby>低<rt>てい</rt></ruby><ruby>所<rt>しょ</rt></ruby>に<ruby>向<rt>む</rt></ruby>けて<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Việc đặt ống về nguyên tắc tiến hành từ nơi cao xuống nơi thấp."}, {"ja": "<ruby>鋼<rt>こう</rt></ruby><ruby>管<rt>かん</rt></ruby>の<ruby>据<rt>すえ</rt></ruby><ruby>付<rt>つ</rt></ruby>けは，<ruby>管<rt>かん</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>のため<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>に<ruby>良<rt>りょう</rt></ruby><ruby>質<rt>しつ</rt></ruby>な<ruby>砂<rt>すな</rt></ruby>を<ruby>敷<rt>し</rt></ruby>き<ruby>均<rt>なら</rt></ruby>して<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Lắp đặt ống thép: rải phẳng cát chất lượng tốt làm móng để bảo vệ thân ống."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả KHÔNG thích hợp.
(3) Sai: ống về nguyên tắc được đặt từ nơi THẤP lên nơi CAO, để nước trong hố đào chảy về phía dưới, không đọng ở chỗ đang thi công.
(1) Đúng: giữ khoảng cách tối thiểu 30 cm với công trình ngầm khác.
(2) Đúng: tiêu chuẩn khoảng cách thanh chống theo đề là trong vòng 2 m.
(4) Đúng: nền cát tốt giúp bảo vệ lớp phủ và thân ống.
Từ vựng:
• 布設 (ふせつ): Lắp đặt đường ống
• 埋設管 (まいせつかん): Ống chôn ngầm
• 土留工 (どどめこう): Công tác chống vách đất
• 切梁 (きりばり): Thanh chống ngang
• 据付け (すえつけ): Lắp đặt, đặt vào vị trí',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 35);

-- No.36
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 36, '専門土木',
  '<ruby>下<rt>げ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>渠<rt>きょ</rt></ruby>の<ruby>更<rt>こう</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の（イ），（ロ）の<ruby>説<rt>せつ</rt></ruby><ruby>明<rt>めい</rt></ruby>とその<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>名<rt>めい</rt></ruby>の<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。
（イ）<ruby>硬<rt>こう</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>樹<rt>じゅ</rt></ruby><ruby>脂<rt>し</rt></ruby>を<ruby>含<rt>がん</rt></ruby><ruby>浸<rt>しん</rt></ruby>させた<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>や<ruby>熱<rt>ねつ</rt></ruby><ruby>可<rt>か</rt></ruby><ruby>塑<rt>そ</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>樹<rt>じゅ</rt></ruby><ruby>脂<rt>し</rt></ruby>で<ruby>成<rt>せい</rt></ruby><ruby>形<rt>けい</rt></ruby>した<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>をマンホールから<ruby>引<rt>ひき</rt></ruby><ruby>込<rt>こ</rt></ruby>み，<ruby>加<rt>か</rt></ruby><ruby>圧<rt>あつ</rt></ruby>し，<ruby>拡<rt>かく</rt></ruby><ruby>張<rt>ちょう</rt></ruby>・<ruby>圧<rt>あっ</rt></ruby><ruby>着<rt>ちゃく</rt></ruby><ruby>後<rt>ご</rt></ruby>，<ruby>硬<rt>こう</rt></ruby><ruby>化<rt>か</rt></ruby>や<ruby>冷<rt>れい</rt></ruby><ruby>却<rt>きゃく</rt></ruby><ruby>固<rt>こ</rt></ruby><ruby>化<rt>か</rt></ruby>することで<ruby>更<rt>こう</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>渠<rt>きょ</rt></ruby>を<ruby>構<rt>こう</rt></ruby><ruby>築<rt>ちく</rt></ruby>する。
（ロ）<ruby>既<rt>き</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>渠<rt>きょ</rt></ruby>より<ruby>小<rt>ちい</rt></ruby>さな<ruby>管<rt>かん</rt></ruby><ruby>径<rt>けい</rt></ruby>で<ruby>工<rt>こう</rt></ruby><ruby>場<rt>じょう</rt></ruby><ruby>製<rt>せい</rt></ruby><ruby>作<rt>さく</rt></ruby>された<ruby>二<rt>に</rt></ruby><ruby>次<rt>じ</rt></ruby><ruby>製<rt>せい</rt></ruby><ruby>品<rt>ひん</rt></ruby>をけん<ruby>引<rt>いん</rt></ruby><ruby>挿<rt>そう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>し，<ruby>間<rt>かん</rt></ruby><ruby>隙<rt>げき</rt></ruby>にモルタル<ruby>等<rt>など</rt></ruby>の<ruby>充<rt>じゅう</rt></ruby><ruby>塡<rt>てん</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>注<rt>ちゅう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>することで<ruby>更<rt>こう</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>渠<rt>きょ</rt></ruby>を<ruby>構<rt>こう</rt></ruby><ruby>築<rt>ちく</rt></ruby>する。',
  'Về phương pháp phục hồi (更生工法) đường ống thoát nước thải, trong các tổ hợp giữa mô tả (イ), (ロ) dưới đây và tên phương pháp, tổ hợp nào THÍCH HỢP?
(イ) Kéo vật liệu tẩm nhựa đóng rắn hoặc vật liệu định hình bằng nhựa nhiệt dẻo vào từ hố ga, tăng áp, sau khi giãn nở và ép sát thì cho đóng rắn hoặc làm nguội đông cứng để tạo thành đường ống phục hồi.
(ロ) Kéo luồn vào ống cũ sản phẩm đúc sẵn chế tạo tại nhà máy có đường kính nhỏ hơn ống hiện có, rồi bơm vật liệu lấp đầy như vữa vào khe hở để tạo thành đường ống phục hồi.',
  '[{"ja": "イ：<ruby>形<rt>けい</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　ロ：さや<ruby>管<rt>かん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "(イ) Phương pháp tạo hình (形成工法)　(ロ) Phương pháp luồn ống (さや管工法)"}, {"ja": "イ：<ruby>製<rt>せい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　ロ：さや<ruby>管<rt>かん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "(イ) Phương pháp chế tạo ống tại chỗ (製管工法)　(ロ) Phương pháp luồn ống (さや管工法)"}, {"ja": "イ：<ruby>形<rt>けい</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　ロ：<ruby>製<rt>せい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "(イ) Phương pháp tạo hình (形成工法)　(ロ) Phương pháp chế tạo ống tại chỗ (製管工法)"}, {"ja": "イ：<ruby>製<rt>せい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　ロ：<ruby>形<rt>けい</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "(イ) Phương pháp chế tạo ống tại chỗ (製管工法)　(ロ) Phương pháp tạo hình (形成工法)"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp đúng.
(1) Đúng: (イ) kéo vật liệu mềm vào, tăng áp cho ép sát thành ống rồi làm cứng là 形成工法; (ロ) luồn ống đúc sẵn nhỏ hơn vào ống cũ rồi bơm vữa là さや管工法.
(2) Sai: 製管工法 là quấn/ghép các dải vật liệu (profile) thành ống ngay bên trong ống cũ rồi bơm vữa, không khớp (イ).
(3) Sai: (ロ) dùng ống đúc sẵn ở nhà máy nên không phải 製管工法.
(4) Sai: cả hai đều không khớp: (イ) không phải 製管工法, (ロ) không phải 形成工法.
Từ vựng:
• 管渠 (かんきょ): Đường ống, cống
• 更生工法 (こうせいこうほう): Phương pháp phục hồi
• 含浸 (がんしん): Tẩm thấm
• 熱可塑性樹脂 (ねつかそせいじゅし): Nhựa nhiệt dẻo
• 充塡材 (じゅうてんざい): Vật liệu lấp đầy',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 36);

-- No.37
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 37, '法規',
  '<ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby>の<ruby>支<rt>し</rt></ruby><ruby>払<rt>はら</rt></ruby>いに<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Về việc trả lương, trong các mô tả sau, mô tả nào SAI theo Luật Tiêu chuẩn Lao động (労働基準法)?',
  '[{"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>出<rt>しゅっ</rt></ruby><ruby>産<rt>さん</rt></ruby>，<ruby>疾<rt>しっ</rt></ruby><ruby>病<rt>ぺい</rt></ruby>，<ruby>災<rt>さい</rt></ruby><ruby>害<rt>がい</rt></ruby>など<ruby>非<rt>ひ</rt></ruby><ruby>常<rt>じょう</rt></ruby>の<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>の<ruby>費<rt>ひ</rt></ruby><ruby>用<rt>よう</rt></ruby>に<ruby>充<rt>あ</rt></ruby>てるために<ruby>請<rt>せい</rt></ruby><ruby>求<rt>きゅう</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>には，<ruby>支<rt>し</rt></ruby><ruby>払<rt>はらい</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>日<rt>じつ</rt></ruby><ruby>前<rt>まえ</rt></ruby>であっても，<ruby>既<rt>き</rt></ruby><ruby>往<rt>おう</rt></ruby>の<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby>に<ruby>対<rt>たい</rt></ruby>する<ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby>を<ruby>支<rt>し</rt></ruby><ruby>払<rt>はら</rt></ruby>わなければならない。", "vi": "Khi người lao động yêu cầu để trang trải chi phí cho trường hợp khẩn cấp như sinh con, bệnh tật, thiên tai…, người sử dụng lao động phải trả tiền lương cho phần lao động đã làm, kể cả khi chưa đến ngày trả lương."}, {"ja": "<ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として，<ruby>通<rt>つう</rt></ruby><ruby>貨<rt>か</rt></ruby>で，<ruby>直<rt>ちょく</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に，<ruby>毎<rt>まい</rt></ruby><ruby>月<rt>つき</rt></ruby>1<ruby>回<rt>かい</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>一<rt>いっ</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>期<rt>き</rt></ruby><ruby>日<rt>じつ</rt></ruby>を<ruby>定<rt>さだ</rt></ruby>めて<ruby>支<rt>し</rt></ruby><ruby>払<rt>はら</rt></ruby>わなければならない。", "vi": "Về nguyên tắc, tiền lương phải được trả bằng tiền tệ, trực tiếp cho người lao động, ít nhất mỗi tháng 1 lần, vào một ngày cố định."}, {"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>責<rt>せめ</rt></ruby>に<ruby>帰<rt>き</rt></ruby>すべき<ruby>事<rt>じ</rt></ruby><ruby>由<rt>ゆう</rt></ruby>による<ruby>休<rt>きゅう</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>には，<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>休<rt>きゅう</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>中<rt>ちゅう</rt></ruby><ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に，その<ruby>最<rt>さい</rt></ruby><ruby>低<rt>てい</rt></ruby><ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby>の100<ruby>分<rt>ぶん</rt></ruby>の60<ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>手<rt>て</rt></ruby><ruby>当<rt>あて</rt></ruby>を<ruby>支<rt>し</rt></ruby><ruby>払<rt>はら</rt></ruby>わなければならない。", "vi": "Trường hợp cho nghỉ việc do lỗi của người sử dụng lao động, trong thời gian nghỉ người sử dụng lao động phải trả cho người lao động đó khoản trợ cấp từ 60/100 trở lên của tiền lương tối thiểu."}, {"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>延<rt>えん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>して<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby>させた<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>には，その<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>の<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby>については，<ruby>割<rt>わり</rt></ruby><ruby>増<rt>まし</rt></ruby><ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby>を<ruby>支<rt>し</rt></ruby><ruby>払<rt>はら</rt></ruby>わなければならない。", "vi": "Khi người sử dụng lao động kéo dài thời gian làm việc (làm thêm giờ), phải trả lương tăng thêm (割増賃金) cho phần thời gian làm thêm đó."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả SAI.
(3) Sai: theo Điều 26 Luật Tiêu chuẩn Lao động, khi cho nghỉ việc do lỗi của người sử dụng lao động, phải trả trợ cấp nghỉ việc (休業手当) từ 60/100 trở lên của tiền lương BÌNH QUÂN (平均賃金), không phải "tiền lương tối thiểu" (最低賃金).
(1) Đúng: Điều 25 (trả lương trong trường hợp khẩn cấp – 非常時払): khi người lao động yêu cầu để chi cho sinh con, bệnh tật, thiên tai…, phải trả lương cho phần đã làm ngay cả trước ngày trả lương.
(2) Đúng: Điều 24 – 5 nguyên tắc trả lương: bằng tiền tệ, trực tiếp, trả toàn bộ, mỗi tháng ít nhất 1 lần, vào ngày cố định.
(4) Đúng: Điều 37 – khi kéo dài giờ làm, làm ngày nghỉ hoặc làm đêm phải trả lương tăng thêm (割増賃金).
Từ vựng:
• 休業手当 (きゅうぎょうてあて): Trợ cấp nghỉ việc (do lỗi chủ sử dụng)
• 平均賃金 (へいきんちんぎん): Tiền lương bình quân
• 最低賃金 (さいていちんぎん): Tiền lương tối thiểu
• 割増賃金 (わりましちんぎん): Lương tăng thêm (làm thêm giờ)
• 既往の労働 (きおうのろうどう): Phần lao động đã thực hiện',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 37);

-- No.38
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 38, '法規',
  '<ruby>常<rt>じょう</rt></ruby><ruby>時<rt>じ</rt></ruby>10<ruby>人<rt>にん</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が，<ruby>就<rt>しゅう</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>則<rt>そく</rt></ruby>に<ruby>必<rt>かなら</rt></ruby>ず<ruby>記<rt>き</rt></ruby><ruby>載<rt>さい</rt></ruby>しなければならない<ruby>次<rt>つぎ</rt></ruby>の<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  'Người sử dụng lao động thường xuyên sử dụng từ 10 lao động trở lên phải ghi BẮT BUỘC một số hạng mục vào nội quy lao động (就業規則). Trong các hạng mục sau, hạng mục nào ĐÚNG (là hạng mục bắt buộc) theo Luật Tiêu chuẩn Lao động?',
  '[{"ja": "<ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby>（<ruby>臨<rt>りん</rt></ruby><ruby>時<rt>じ</rt></ruby>の<ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>除<rt>のぞ</rt></ruby>く。）の<ruby>決<rt>けっ</rt></ruby><ruby>定<rt>てい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>", "vi": "Hạng mục về việc quyết định tiền lương (trừ tiền lương tạm thời…)"}, {"ja": "<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>", "vi": "Hạng mục về an toàn và vệ sinh"}, {"ja": "<ruby>職<rt>しょく</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>訓<rt>くん</rt></ruby><ruby>練<rt>れん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>", "vi": "Hạng mục về đào tạo nghề"}, {"ja": "<ruby>災<rt>さい</rt></ruby><ruby>害<rt>がい</rt></ruby><ruby>補<rt>ほ</rt></ruby><ruby>償<rt>しょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>", "vi": "Hạng mục về bồi thường tai nạn"}]'::jsonb,
  0,
  'Đáp án (1) là hạng mục bắt buộc.
(1) Đúng: theo Điều 89 Luật Tiêu chuẩn Lao động, các hạng mục ghi BẮT BUỘC (絶対的必要記載事項) gồm: ① giờ bắt đầu/kết thúc làm việc, giờ nghỉ giải lao, ngày nghỉ, kỳ nghỉ, chế độ ca kíp; ② quyết định, cách tính, cách trả, ngày chốt và ngày trả tiền lương (trừ tiền lương tạm thời…), tăng lương; ③ nghỉ việc (kể cả lý do sa thải).
(2) Sai: an toàn và vệ sinh là hạng mục ghi TƯƠNG ĐỐI (相対的必要記載事項) – chỉ phải ghi khi doanh nghiệp có quy định về việc đó.
(3) Sai: đào tạo nghề cũng là hạng mục ghi tương đối.
(4) Sai: bồi thường tai nạn và trợ cấp thương bệnh ngoài công việc cũng là hạng mục ghi tương đối.
Từ vựng:
• 就業規則 (しゅうぎょうきそく): Nội quy lao động
• 記載 (きさい): Ghi, ghi chép
• 臨時の賃金 (りんじのちんぎん): Tiền lương tạm thời (thưởng…)
• 職業訓練 (しょくぎょうくんれん): Đào tạo nghề
• 災害補償 (さいがいほしょう): Bồi thường tai nạn lao động',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 38);

-- No.39
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 39, '法規',
  '<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>対<rt>たい</rt></ruby>して<ruby>特<rt>とく</rt></ruby><ruby>別<rt>べつ</rt></ruby>の<ruby>教<rt>きょう</rt></ruby><ruby>育<rt>いく</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>しないもの</strong>はどれか。',
  'Trong các mô tả sau về những công việc mà người sử dụng lao động phải tổ chức giáo dục đặc biệt (特別の教育) cho người lao động, mô tả nào KHÔNG THUỘC diện đó theo Luật An toàn Vệ sinh Lao động (労働安全衛生法)?',
  '[{"ja": "つり<ruby>上<rt>あ</rt></ruby>げ<ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>が5 t<ruby>未<rt>み</rt></ruby><ruby>満<rt>まん</rt></ruby>のクレーンの<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby>の<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby>", "vi": "Công việc vận hành cần trục (クレーン) có tải trọng nâng dưới 5 t"}, {"ja": "アーク<ruby>溶<rt>よう</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby>", "vi": "Công việc hàn hồ quang (アーク溶接)"}, {"ja": "つり<ruby>上<rt>あ</rt></ruby>げ<ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>が1 t<ruby>未<rt>み</rt></ruby><ruby>満<rt>まん</rt></ruby>の<ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby>クレーンの<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby>の<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby>", "vi": "Công việc vận hành cần trục di động (移動式クレーン) có tải trọng nâng dưới 1 t"}, {"ja": "ボーリングマシンの<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>たて</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby>", "vi": "Công việc lắp ráp máy khoan (ボーリングマシン)"}]'::jsonb,
  3,
  'Đáp án (4) là công việc KHÔNG thuộc diện giáo dục đặc biệt.
(4) Sai (không thuộc diện): Điều 36 Quy tắc An toàn Vệ sinh Lao động (安衛則) quy định giáo dục đặc biệt cho công việc VẬN HÀNH máy khoan (ボーリングマシンの運転), không phải công việc lắp ráp (組立).
(1) Đúng (thuộc diện): vận hành cần trục có tải trọng nâng dưới 5 t cần giáo dục đặc biệt (từ 5 t trở lên cần giấy phép).
(2) Đúng (thuộc diện): công việc hàn hồ quang cần giáo dục đặc biệt.
(3) Đúng (thuộc diện): vận hành cần trục di động dưới 1 t cần giáo dục đặc biệt (từ 1 t đến dưới 5 t cần khoá kỹ năng 技能講習, từ 5 t trở lên cần giấy phép).
Từ vựng:
• 特別の教育 (とくべつのきょういく): Giáo dục (đào tạo) đặc biệt
• つり上げ荷重 (つりあげかじゅう): Tải trọng nâng
• 移動式クレーン (いどうしきクレーン): Cần trục di động
• 溶接 (ようせつ): Hàn
• 組立 (くみたて): Lắp ráp',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 39);

-- No.40
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 40, '法規',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả sau về Luật Xây dựng (建設業法), mô tả nào SAI?',
  '[{"ja": "<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>から<ruby>直<rt>ちょく</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>を<ruby>請<rt>う</rt></ruby>け<ruby>負<rt>お</rt></ruby>った<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，その<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby>の<ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>代<rt>だい</rt></ruby><ruby>金<rt>きん</rt></ruby>の<ruby>額<rt>がく</rt></ruby>が<ruby>政<rt>せい</rt></ruby><ruby>令<rt>れい</rt></ruby>で<ruby>定<rt>さだ</rt></ruby>める<ruby>金<rt>きん</rt></ruby><ruby>額<rt>がく</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>になる<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby>を<ruby>置<rt>お</rt></ruby>かなければならない。", "vi": "Nhà thầu xây dựng đặc định (特定建設業者) nhận thầu công trình trực tiếp từ chủ đầu tư, khi tổng giá trị hợp đồng thầu phụ từ mức do Chính lệnh quy định trở lên, phải bố trí kỹ sư chủ nhiệm (主任技術者)."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby>を<ruby>締<rt>てい</rt></ruby><ruby>結<rt>けつ</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は，<ruby>必<rt>かなら</rt></ruby>ず<ruby>書<rt>しょ</rt></ruby><ruby>面<rt>めん</rt></ruby>をもって<ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby><ruby>書<rt>しょ</rt></ruby>を<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>しなければならない。", "vi": "Khi ký kết hợp đồng nhận thầu công trình xây dựng, nhất định phải lập hợp đồng nhận thầu bằng văn bản."}, {"ja": "<ruby>元<rt>もと</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>は，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>定<rt>さだ</rt></ruby>めるときは，あらかじめ，<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>の<ruby>意<rt>い</rt></ruby><ruby>見<rt>けん</rt></ruby>を<ruby>聞<rt>き</rt></ruby>かなければならない。", "vi": "Khi xác định phương pháp thi công…, nhà thầu chính phải hỏi ý kiến nhà thầu phụ trước."}, {"ja": "<ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>に<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>代<rt>だい</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>人<rt>にん</rt></ruby>を<ruby>置<rt>お</rt></ruby>く<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>代<rt>だい</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>人<rt>にん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>を<ruby>書<rt>しょ</rt></ruby><ruby>面<rt>めん</rt></ruby>により<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>通<rt>つう</rt></ruby><ruby>知<rt>ち</rt></ruby>しなければならない。", "vi": "Khi bố trí đại diện công trường (現場代理人) tại công trường, nhà thầu phải thông báo bằng văn bản cho chủ đầu tư các hạng mục liên quan đến đại diện công trường đó."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả SAI.
(1) Sai: theo Điều 26 Luật Xây dựng, nhà thầu xây dựng đặc định nhận thầu trực tiếp từ chủ đầu tư, nếu tổng giá trị hợp đồng thầu phụ từ mức Chính lệnh quy định trở lên (hiện là 5.000 vạn yên; công trình xây dựng nhà tổng hợp là 8.000 vạn yên) thì phải bố trí kỹ sư GIÁM SÁT (監理技術者), không phải kỹ sư chủ nhiệm (主任技術者).
(2) Đúng: Điều 19 – hợp đồng nhận thầu phải được lập bằng văn bản ghi rõ nội dung công trình, giá thầu, thời gian thi công…, ký tên đóng dấu và trao cho nhau (được thay bằng phương thức điện tử nếu bên kia đồng ý).
(3) Đúng: Điều 24-2 – khi định ra quy trình chi tiết, phương pháp thi công… cần thiết cho phần việc thầu phụ, nhà thầu chính phải hỏi ý kiến nhà thầu phụ trước.
(4) Đúng: Điều 19-2 – nhà thầu bố trí đại diện công trường phải thông báo bằng văn bản cho bên đặt hàng về quyền hạn của đại diện và cách bên đặt hàng nêu ý kiến.
Từ vựng:
• 特定建設業者 (とくていけんせつぎょうしゃ): Nhà thầu xây dựng đặc định
• 監理技術者 (かんりぎじゅつしゃ): Kỹ sư giám sát
• 主任技術者 (しゅにんぎじゅつしゃ): Kỹ sư chủ nhiệm
• 下請契約 (したうけけいやく): Hợp đồng thầu phụ
• 現場代理人 (げんばだいりにん): Đại diện công trường',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 40);

-- No.41
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 41, '法規',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả sau về Luật Xây dựng (建設業法), mô tả nào SAI?',
  '[{"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>法<rt>ほう</rt></ruby>には，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>，<ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby>，<ruby>元<rt>もと</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>の<ruby>義<rt>ぎ</rt></ruby><ruby>務<rt>む</rt></ruby>，<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby>の<ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>等<rt>とう</rt></ruby>が<ruby>定<rt>さだ</rt></ruby>められている。", "vi": "Luật Xây dựng quy định về giấy phép kinh doanh xây dựng, hợp đồng nhận thầu, nghĩa vụ của nhà thầu chính, bảo đảm kỹ thuật thi công…"}, {"ja": "<ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>監<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>の<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>，<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>，<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>その<ruby>他<rt>た</rt></ruby>の<ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>誠<rt>せい</rt></ruby><ruby>実<rt>じつ</rt></ruby>に<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Kỹ sư chủ nhiệm và kỹ sư giám sát phải thực hiện một cách trung thực việc lập kế hoạch thi công, quản lý tiến độ, quản lý chất lượng và các công việc quản lý kỹ thuật khác của công trình xây dựng."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>従<rt>じゅう</rt></ruby><ruby>事<rt>じ</rt></ruby>する<ruby>者<rt>もの</rt></ruby>は，<ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>監<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby>がその<ruby>職<rt>しょく</rt></ruby><ruby>務<rt>む</rt></ruby>として<ruby>行<rt>おこな</rt></ruby>う<ruby>指<rt>し</rt></ruby><ruby>導<rt>どう</rt></ruby>に<ruby>従<rt>したが</rt></ruby>わなければならない。", "vi": "Người tham gia thi công công trình xây dựng phải tuân theo sự chỉ đạo mà kỹ sư chủ nhiệm hoặc kỹ sư giám sát đưa ra trong phạm vi chức trách của họ."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby>を<ruby>締<rt>てい</rt></ruby><ruby>結<rt>けつ</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>について，<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby><ruby>費<rt>ひ</rt></ruby>，<ruby>労<rt>ろう</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>費<rt>ひ</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>内<rt>うち</rt></ruby><ruby>訳<rt>わけ</rt></ruby>により<ruby>主<rt>おも</rt></ruby>な<ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>の<ruby>見<rt>み</rt></ruby><ruby>積<rt>つも</rt></ruby>りを<ruby>行<rt>おこな</rt></ruby>うよう<ruby>努<rt>つと</rt></ruby>めなければならない。", "vi": "Khi ký kết hợp đồng nhận thầu, nhà thầu xây dựng phải cố gắng lập dự toán cho các hạng mục công việc CHÍNH theo phân tích chi phí vật liệu, chi phí nhân công…"}]'::jsonb,
  3,
  'Đáp án (4) là mô tả SAI.
(4) Sai: theo Điều 20 Luật Xây dựng, khi ký hợp đồng nhận thầu, nhà thầu phải cố gắng lập dự toán ghi rõ phân tích chi phí vật liệu, nhân công và các chi phí khác cho TỪNG LOẠI CÔNG VIỆC (工事の種別ごと), cùng số ngày cần thiết cho từng công đoạn – không chỉ cho "các hạng mục chính" (主な工種).
(1) Đúng: Luật Xây dựng quy định giấy phép kinh doanh xây dựng, hợp đồng nhận thầu, nghĩa vụ của nhà thầu chính, bảo đảm kỹ thuật thi công…
(2) Đúng: Điều 26-4 khoản 1 – nghĩa vụ của kỹ sư chủ nhiệm, kỹ sư giám sát.
(3) Đúng: Điều 26-4 khoản 2 – người tham gia thi công phải tuân theo chỉ đạo của kỹ sư chủ nhiệm, kỹ sư giám sát.
Từ vựng:
• 見積り (みつもり): Dự toán, báo giá
• 内訳 (うちわけ): Bảng phân tích chi tiết
• 工種 (こうしゅ): Loại hạng mục công việc
• 労務費 (ろうむひ): Chi phí nhân công
• 誠実 (せいじつ): Trung thực, tận tâm',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 41);

-- No.42
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 42, '法規',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  'Trong các mô tả sau về Luật Sông ngòi (河川法), mô tả nào ĐÚNG?',
  '[{"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby>の<ruby>整<rt>せい</rt></ruby><ruby>備<rt>び</rt></ruby>と<ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby>は<ruby>含<rt>ふく</rt></ruby>まず，<ruby>洪<rt>こう</rt></ruby><ruby>水<rt>ずい</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>御<rt>ぎょ</rt></ruby>と<ruby>水<rt>みず</rt></ruby><ruby>利<rt>り</rt></ruby><ruby>用<rt>よう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>することを<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>とした<ruby>法<rt>ほう</rt></ruby><ruby>律<rt>りつ</rt></ruby>である。", "vi": "Luật Sông ngòi là luật nhằm mục đích phòng chống lũ và sử dụng nước, không bao gồm việc cải thiện và bảo tồn môi trường sông."}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>の<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として，<ruby>一<rt>いっ</rt></ruby><ruby>級<rt>きゅう</rt></ruby><ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>を<ruby>国<rt>こく</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>交<rt>こう</rt></ruby><ruby>通<rt>つう</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>臣<rt>じん</rt></ruby>，<ruby>二<rt>に</rt></ruby><ruby>級<rt>きゅう</rt></ruby><ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>を<ruby>都<rt>と</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>府<rt>ふ</rt></ruby><ruby>県<rt>けん</rt></ruby><ruby>知<rt>ち</rt></ruby><ruby>事<rt>じ</rt></ruby>が<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Về nguyên tắc, việc quản lý sông do Bộ trưởng Bộ Đất đai, Hạ tầng, Giao thông và Du lịch thực hiện đối với sông cấp 1, và Thống đốc tỉnh (都道府県知事) thực hiện đối với sông cấp 2."}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby>は，<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>に<ruby>挟<rt>はさ</rt></ruby>まれ<ruby>流<rt>りゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>が<ruby>継<rt>けい</rt></ruby><ruby>続<rt>ぞく</rt></ruby>して<ruby>存<rt>そん</rt></ruby><ruby>在<rt>ざい</rt></ruby>する<ruby>土<rt>と</rt></ruby><ruby>地<rt>ち</rt></ruby>の<ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby>に，<ruby>堤<rt>てい</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>側<rt>がわ</rt></ruby>の<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby>を<ruby>含<rt>ふく</rt></ruby>めた<ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby>である。", "vi": "Khu vực sông (河川区域) là khu vực đất có dòng chảy tồn tại liên tục, nằm giữa các đê, cộng thêm khu vực bảo vệ sông (河川保全区域) phía trong đê."}, {"ja": "<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>又<rt>また</rt></ruby>はダム<ruby>貯<rt>ちょ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>池<rt>ち</rt></ruby>に<ruby>沿<rt>そ</rt></ruby>って<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>された<ruby>樹<rt>じゅ</rt></ruby><ruby>林<rt>りん</rt></ruby><ruby>帯<rt>たい</rt></ruby>は，<ruby>全<rt>すべ</rt></ruby>て<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby>である。", "vi": "Dải cây rừng (樹林帯) được trồng dọc theo đê hoặc hồ chứa của đập đều là công trình quản lý sông."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả đúng.
(2) Đúng: theo Điều 9 và Điều 10 Luật Sông ngòi, sông cấp 1 (一級河川) do Bộ trưởng Bộ Đất đai, Hạ tầng, Giao thông và Du lịch quản lý (một phần ở 指定区間 có thể giao cho Thống đốc tỉnh), sông cấp 2 (二級河川) do Thống đốc tỉnh quản lý.
(1) Sai: Điều 1 (mục đích) của Luật Sông ngòi gồm phòng chống thiên tai do lũ, sử dụng sông hợp lý, duy trì chức năng dòng chảy VÀ cải thiện, bảo tồn môi trường sông (bổ sung từ lần sửa luật năm 1997).
(3) Sai: khu vực bảo vệ sông (河川保全区域) là khu vực nằm NGOÀI khu vực sông (thường trong phạm vi 50 m tính từ ranh giới khu vực sông), không thuộc khu vực sông.
(4) Sai: dải cây rừng chỉ là công trình quản lý sông khi là dải cây theo quy định của Bộ, có tác dụng duy trì/tăng chức năng trị thuỷ của đê hoặc chức năng của hồ chứa; dải cây do người khác lập chỉ thành công trình quản lý sông khi có sự đồng ý của cơ quan quản lý sông, nên nói "tất cả" là sai.
Từ vựng:
• 一級河川 (いっきゅうかせん): Sông cấp 1
• 河川区域 (かせんくいき): Khu vực sông
• 河川保全区域 (かせんほぜんくいき): Khu vực bảo vệ sông
• 河川管理施設 (かせんかんりしせつ): Công trình quản lý sông
• 堤内地 (ていないち): Vùng đất phía trong đê (phía khu dân cư)',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 42);

-- No.43
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 43, '法規',
  '<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>主<rt>しゅ</rt></ruby><ruby>要<rt>よう</rt></ruby><ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>しないもの</strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Theo Luật Tiêu chuẩn Xây dựng (建築基準法), cấu kiện nào sau đây KHÔNG THUỘC bộ phận kết cấu chính (主要構造部)?',
  '[{"ja": "<ruby>壁<rt>かべ</rt></ruby>", "vi": "Tường"}, {"ja": "<ruby>間<rt>ま</rt></ruby><ruby>柱<rt>ばしら</rt></ruby>", "vi": "Cột phụ (間柱 – cột nhỏ đỡ tấm tường)"}, {"ja": "はり", "vi": "Dầm"}, {"ja": "<ruby>屋<rt>や</rt></ruby><ruby>根<rt>ね</rt></ruby>", "vi": "Mái"}]'::jsonb,
  1,
  'Đáp án (2) là cấu kiện không thuộc bộ phận kết cấu chính.
(2) Đúng (không thuộc): theo Điều 2 khoản 5 Luật Tiêu chuẩn Xây dựng, bộ phận kết cấu chính gồm tường, cột, sàn, dầm, mái và cầu thang; nhưng loại trừ các bộ phận không quan trọng về kết cấu như tường ngăn không chịu lực, cột phụ (間柱), cột ốp (付け柱), sàn tầng thấp nhất, dầm phụ (小ばり), mái hiên (ひさし), cầu thang nhỏ cục bộ, cầu thang ngoài nhà…
(1) Sai (thuộc): tường là bộ phận kết cấu chính.
(3) Sai (thuộc): dầm (はり) là bộ phận kết cấu chính.
(4) Sai (thuộc): mái là bộ phận kết cấu chính.
Từ vựng:
• 主要構造部 (しゅようこうぞうぶ): Bộ phận kết cấu chính
• 間柱 (まばしら): Cột phụ (giữa các cột chính)
• はり (梁): Dầm
• 屋根 (やね): Mái
• 階段 (かいだん): Cầu thang',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 43);

-- No.44
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 44, '法規',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>に<ruby>工<rt>こう</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby>を<ruby>設<rt>もう</rt></ruby>け，<ruby>継<rt>けい</rt></ruby><ruby>続<rt>ぞく</rt></ruby>して<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>行<rt>こう</rt></ruby><ruby>為<rt>い</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>令<rt>れい</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>占<rt>せん</rt></ruby><ruby>用<rt>よう</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>を<strong><ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>としないもの</strong>はどれか。',
  'Trong các mô tả sau về hành vi lắp đặt công trình hoặc thiết bị trên đường và sử dụng đường liên tục, trường hợp nào KHÔNG CẦN giấy phép chiếm dụng đường (占用の許可) theo Luật Đường bộ và các văn bản liên quan (道路法令)?',
  '[{"ja": "<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>標<rt>ひょう</rt></ruby><ruby>識<rt>しき</rt></ruby>，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>元<rt>げん</rt></ruby><ruby>標<rt>ぴょう</rt></ruby>，<ruby>里<rt>り</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>標<rt>ひょう</rt></ruby>その<ruby>他<rt>た</rt></ruby>の<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>の<ruby>附<rt>ふ</rt></ruby><ruby>属<rt>ぞく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>を<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>", "vi": "Trường hợp lắp đặt biển báo đường, mốc gốc đường (道路元標), cột cây số và các công trình phụ trợ khác của đường"}, {"ja": "<ruby>水<rt>すい</rt></ruby><ruby>管<rt>かん</rt></ruby>，<ruby>下<rt>げ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>管<rt>かん</rt></ruby>，ガス<ruby>管<rt>かん</rt></ruby>，<ruby>電<rt>でん</rt></ruby><ruby>柱<rt>ちゅう</rt></ruby>，<ruby>電<rt>でん</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>広<rt>こう</rt></ruby><ruby>告<rt>こく</rt></ruby><ruby>塔<rt>とう</rt></ruby>を<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>", "vi": "Trường hợp lắp đặt ống cấp nước, ống thoát nước, ống gas, cột điện, dây điện và tháp quảng cáo"}, {"ja": "<ruby>看<rt>かん</rt></ruby><ruby>板<rt>ばん</rt></ruby>，<ruby>旗<rt>はた</rt></ruby>ざお，パーキング・メーター，<ruby>幕<rt>まく</rt></ruby><ruby>及<rt>およ</rt></ruby>びアーチを<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>", "vi": "Trường hợp lắp đặt biển hiệu, cột cờ, đồng hồ đỗ xe (パーキング・メーター), băng rôn và cổng chào"}, {"ja": "<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>板<rt>いた</rt></ruby><ruby>囲<rt>がこい</rt></ruby>，<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>，<ruby>詰<rt>つめ</rt></ruby><ruby>所<rt>しょ</rt></ruby>その<ruby>他<rt>た</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby>を<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>", "vi": "Trường hợp lắp đặt hàng rào tạm thi công, giàn giáo, lán trực và các thiết bị phục vụ thi công khác"}]'::jsonb,
  0,
  'Đáp án (1) là trường hợp không cần giấy phép chiếm dụng.
(1) Đúng (không cần): biển báo đường, mốc gốc đường, cột cây số… là công trình phụ trợ của đường (道路の附属物, Điều 2 khoản 2 Luật Đường bộ). Chúng do cơ quan quản lý đường lắp đặt như một phần của đường, nên không phải là "chiếm dụng" và không cần giấy phép chiếm dụng.
(2) Sai (cần): ống nước, ống thoát nước, ống gas, cột điện, dây điện, tháp quảng cáo là đối tượng chiếm dụng theo Điều 32 khoản 1 Luật Đường bộ.
(3) Sai (cần): biển hiệu, cột cờ, đồng hồ đỗ xe, băng rôn, cổng chào là đối tượng chiếm dụng theo Điều 7 Lệnh thi hành Luật Đường bộ.
(4) Sai (cần): hàng rào tạm, giàn giáo, lán trực và thiết bị thi công khác cũng là đối tượng chiếm dụng theo Điều 7 Lệnh thi hành.
Từ vựng:
• 占用 (せんよう): Chiếm dụng (đường)
• 道路の附属物 (どうろのふぞくぶつ): Công trình phụ trợ của đường
• 道路標識 (どうろひょうしき): Biển báo đường
• 里程標 (りていひょう): Cột cây số
• 板囲 (いたがこい): Hàng rào tạm (bằng tấm)',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 44);

-- No.45
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 45, '法規',
  '<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>における<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>規<rt>き</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  'Trong các mô tả sau về tiêu chuẩn quy định đối với công việc xây dựng đặc định (特定建設作業) trong khu vực được chỉ định theo Luật Kiểm soát Tiếng ồn (騒音規制法), mô tả nào ĐÚNG?',
  '[{"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>地<rt>ち</rt></ruby>の<ruby>境<rt>きょう</rt></ruby><ruby>界<rt>かい</rt></ruby><ruby>線<rt>せん</rt></ruby>において<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>の<ruby>大<rt>おお</rt></ruby>きさは，75デシベルを<ruby>超<rt>こ</rt></ruby>えてはならない。", "vi": "Độ lớn tiếng ồn tại đường ranh giới khu đất thi công công việc xây dựng đặc định không được vượt quá 75 dB."}, {"ja": "<ruby>夜<rt>や</rt></ruby><ruby>間<rt>かん</rt></ruby>・<ruby>深<rt>しん</rt></ruby><ruby>夜<rt>や</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>禁<rt>きん</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>帯<rt>たい</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>午<rt>ご</rt></ruby><ruby>後<rt>ご</rt></ruby>10<ruby>時<rt>じ</rt></ruby>から<ruby>翌<rt>よく</rt></ruby><ruby>日<rt>じつ</rt></ruby>の<ruby>午<rt>ご</rt></ruby><ruby>前<rt>ぜん</rt></ruby>7<ruby>時<rt>じ</rt></ruby>である。", "vi": "Khung giờ cấm làm việc ban đêm, đêm khuya về nguyên tắc là từ 10 giờ tối đến 7 giờ sáng hôm sau."}, {"ja": "1<ruby>日<rt>にち</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として8<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>超<rt>こ</rt></ruby>えてはならない。", "vi": "Thời gian làm việc trong 1 ngày về nguyên tắc không được vượt quá 8 giờ."}, {"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>同<rt>どう</rt></ruby><ruby>一<rt>いつ</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>においては<ruby>連<rt>れん</rt></ruby><ruby>続<rt>ぞく</rt></ruby>6<ruby>日<rt>にち</rt></ruby>を<ruby>超<rt>こ</rt></ruby>えてはならない。", "vi": "Về nguyên tắc, công việc xây dựng đặc định tại cùng một địa điểm không được kéo dài liên tục quá 6 ngày."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả đúng.
(4) Đúng: theo tiêu chuẩn của Luật Kiểm soát Tiếng ồn, công việc xây dựng đặc định tại cùng một địa điểm không được thực hiện liên tục quá 6 ngày (ngoài ra không được làm vào Chủ nhật, ngày lễ).
(1) Sai: giới hạn tiếng ồn tại ranh giới khu đất là 85 dB, không phải 75 dB.
(2) Sai: khu vực số 1 (1号区域) cấm làm từ 7 giờ tối đến 7 giờ sáng hôm sau; khu vực số 2 (2号区域) cấm từ 10 giờ tối đến 6 giờ sáng hôm sau.
(3) Sai: thời gian làm việc trong 1 ngày không vượt quá 10 giờ ở khu vực số 1 và 14 giờ ở khu vực số 2, không phải 8 giờ.
Từ vựng:
• 騒音規制法 (そうおんきせいほう): Luật Kiểm soát Tiếng ồn
• 特定建設作業 (とくていけんせつさぎょう): Công việc xây dựng đặc định
• 指定地域 (していちいき): Khu vực được chỉ định
• 敷地の境界線 (しきちのきょうかいせん): Đường ranh giới khu đất
• 連続 (れんぞく): Liên tục',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 45);

-- No.46
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 46, '法規',
  '<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>定<rt>さだ</rt></ruby>められている<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<strong><ruby>対<rt>たい</rt></ruby><ruby>象<rt>しょう</rt></ruby>となる<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby></strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
ただし，<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>がその<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby>した<ruby>日<rt>ひ</rt></ruby>に<ruby>終<rt>お</rt></ruby>わるものを<ruby>除<rt>のぞ</rt></ruby>き，1<ruby>日<rt>にち</rt></ruby>における<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>係<rt>かか</rt></ruby>る2<ruby>地<rt>ち</rt></ruby><ruby>点<rt>てん</rt></ruby><ruby>間<rt>かん</rt></ruby>の<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby>が50 mを<ruby>超<rt>こ</rt></ruby>えない<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>とする。',
  'Máy xây dựng nào sau đây là ĐỐI TƯỢNG của công việc xây dựng đặc định (特定建設作業) được quy định trong Luật Kiểm soát Rung động (振動規制法)?
Tuy nhiên, trừ công việc kết thúc ngay trong ngày bắt đầu, và là công việc có khoảng cách di chuyển tối đa giữa 2 điểm trong 1 ngày không vượt quá 50 m.',
  '[{"ja": "<ruby>手<rt>て</rt></ruby><ruby>持<rt>も</rt></ruby>ち<ruby>式<rt>しき</rt></ruby>ブレーカ", "vi": "Máy phá cầm tay (手持ち式ブレーカ)"}, {"ja": "<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>ローラ", "vi": "Xe lu rung (振動ローラ)"}, {"ja": "ブルドーザ", "vi": "Máy ủi (ブルドーザ)"}, {"ja": "<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>版<rt>ばん</rt></ruby><ruby>破<rt>は</rt></ruby><ruby>砕<rt>さい</rt></ruby><ruby>機<rt>き</rt></ruby>", "vi": "Máy phá mặt đường (舗装版破砕機)"}]'::jsonb,
  3,
  'Đáp án (4) là máy thuộc đối tượng.
(4) Đúng: theo Lệnh thi hành Luật Kiểm soát Rung động (Bảng phụ lục 2), công việc xây dựng đặc định gồm: ① dùng búa đóng cọc, máy nhổ cọc (trừ loại もんけん, loại ép tĩnh, loại dùng khí nén cho cọc nhổ); ② phá công trình bằng quả cầu thép; ③ dùng máy phá mặt đường (舗装版破砕機) với khoảng cách di chuyển trong 1 ngày không quá 50 m; ④ dùng máy phá (ブレーカー, trừ loại cầm tay) với khoảng cách di chuyển trong 1 ngày không quá 50 m.
(1) Sai: máy phá loại cầm tay được loại trừ khỏi đối tượng.
(2) Sai: xe lu rung không có trong danh sách công việc xây dựng đặc định của Luật Kiểm soát Rung động.
(3) Sai: máy ủi không có trong danh sách của Luật Kiểm soát Rung động (máy ủi là đối tượng của Luật Kiểm soát Tiếng ồn).
Từ vựng:
• 振動規制法 (しんどうきせいほう): Luật Kiểm soát Rung động
• 舗装版破砕機 (ほそうばんはさいき): Máy phá mặt đường
• 手持ち式 (てもちしき): Loại cầm tay
• 振動ローラ (しんどうローラ): Xe lu rung
• 移動距離 (いどうきょり): Khoảng cách di chuyển',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 46);

-- No.47
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 47, '法規',
  '<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby>における<ruby>港<rt>こう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>届<rt>とど</rt></ruby>け<ruby>出<rt>で</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>港<rt>こう</rt></ruby><ruby>則<rt>そく</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  'Trong các mô tả sau về việc xin phép hoặc khai báo với Trưởng cảng (港長) tại cảng đặc định (特定港), mô tả nào ĐÚNG theo Luật Quy tắc Cảng (港則法)?',
  '[{"ja": "<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby>において<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>積<rt>つみ</rt></ruby><ruby>込<rt>こみ</rt></ruby>，<ruby>積<rt>つみ</rt></ruby><ruby>替<rt>かえ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>荷<rt>に</rt></ruby><ruby>卸<rt>おろし</rt></ruby>をするには，<ruby>港<rt>こう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>を<ruby>受<rt>う</rt></ruby>けなければならない。", "vi": "Tàu thuyền muốn xếp, chuyển tải hoặc dỡ hàng nguy hiểm tại cảng đặc định phải được Trưởng cảng cấp phép."}, {"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby>の<ruby>境<rt>きょう</rt></ruby><ruby>界<rt>かい</rt></ruby><ruby>附<rt>ふ</rt></ruby><ruby>近<rt>きん</rt></ruby>で<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>をしようとする<ruby>者<rt>もの</rt></ruby>は，<ruby>港<rt>こう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>に<ruby>届<rt>とど</rt></ruby>け<ruby>出<rt>で</rt></ruby>なければならない。", "vi": "Người muốn thi công hoặc làm việc trong cảng đặc định hoặc gần ranh giới cảng đặc định phải khai báo với Trưởng cảng."}, {"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby><ruby>内<rt>ない</rt></ruby>において<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>すべき<ruby>私<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>信<rt>しん</rt></ruby><ruby>号<rt>ごう</rt></ruby>を<ruby>定<rt>さだ</rt></ruby>めようとする<ruby>者<rt>もの</rt></ruby>は，<ruby>港<rt>こう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>に<ruby>届<rt>とど</rt></ruby>け<ruby>出<rt>で</rt></ruby>なければならない。", "vi": "Người muốn quy định tín hiệu riêng (私設信号) dùng trong cảng đặc định phải khai báo với Trưởng cảng."}, {"ja": "<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby>に<ruby>入<rt>にゅう</rt></ruby><ruby>港<rt>こう</rt></ruby>したとき<ruby>又<rt>また</rt></ruby>は<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby>を<ruby>出<rt>しゅっ</rt></ruby><ruby>港<rt>こう</rt></ruby>しようとするときは，<ruby>港<rt>こう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>を<ruby>受<rt>う</rt></ruby>けなければならない。", "vi": "Tàu thuyền khi đã vào cảng đặc định hoặc khi sắp rời cảng đặc định phải được Trưởng cảng cấp phép."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả đúng.
(1) Đúng: theo Điều 23 Luật Quy tắc Cảng, tàu thuyền muốn xếp, chuyển tải hoặc dỡ hàng nguy hiểm tại cảng đặc định phải được Trưởng cảng CẤP PHÉP (許可).
(2) Sai: thi công hoặc làm việc trong cảng đặc định hoặc gần ranh giới cảng phải được Trưởng cảng CẤP PHÉP (Điều 31), không phải chỉ khai báo.
(3) Sai: quy định tín hiệu riêng dùng trong cảng đặc định cũng phải được Trưởng cảng CẤP PHÉP (Điều 29).
(4) Sai: khi vào hoặc rời cảng đặc định, tàu thuyền chỉ cần KHAI BÁO (届出) với Trưởng cảng (Điều 4), không cần giấy phép.
Từ vựng:
• 港則法 (こうそくほう): Luật Quy tắc Cảng
• 港長 (こうちょう): Trưởng cảng
• 特定港 (とくていこう): Cảng đặc định
• 危険物 (きけんぶつ): Hàng nguy hiểm
• 届け出 (とどけで): Khai báo',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 47);

-- No.48
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 48, '施工管理',
  '<ruby>閉<rt>へい</rt></ruby><ruby>合<rt>ごう</rt></ruby>トラバース<ruby>測<rt>そく</rt></ruby><ruby>量<rt>りょう</rt></ruby>による<ruby>下<rt>か</rt></ruby><ruby>表<rt>ひょう</rt></ruby>の<ruby>観<rt>かん</rt></ruby><ruby>測<rt>そく</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>において，<ruby>測<rt>そく</rt></ruby><ruby>線<rt>せん</rt></ruby>ABの<ruby>方<rt>ほう</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>角<rt>かく</rt></ruby>が182° 49′ 30″のとき，<ruby>測<rt>そく</rt></ruby><ruby>線<rt>せん</rt></ruby>BCの<ruby>方<rt>ほう</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>角<rt>かく</rt></ruby>として，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Theo kết quả quan trắc của lưới đường chuyền khép kín trong bảng dưới (kèm hình), khi góc phương vị của cạnh AB là 182° 49′ 30″ thì góc phương vị của cạnh BC là giá trị nào phù hợp?',
  '[{"ja": "102° 53′ 5″", "vi": "102° 53′ 5″"}, {"ja": "102° 53′ 7″", "vi": "102° 53′ 7″"}, {"ja": "102° 55′ 4″", "vi": "102° 55′ 4″"}, {"ja": "102° 55′ 13″", "vi": "102° 55′ 13″"}]'::jsonb,
  2,
  'Đáp án (3) là 102° 55′ 4″.
Kiểm tra khép góc: tổng 5 góc đo = 540° 0′ 0″ = (5 − 2) × 180°, không có sai số khép nên dùng luôn góc đo.
Góc phương vị của BA (ngược chiều AB) = 182° 49′ 30″ − 180° = 2° 49′ 30″.
Tại B, từ BA quay theo chiều kim đồng hồ một góc 100° 5′ 34″ thì được BC:
Góc phương vị BC = 2° 49′ 30″ + 100° 5′ 34″ = 102° 55′ 4″.
(3) Đúng: khớp kết quả tính.
(1) Sai: 102° 53′ 5″ lệch gần 2′, do cộng phút – giây sai.
(2) Sai: 102° 53′ 7″ cũng không khớp phép cộng trên.
(4) Sai: 102° 55′ 13″ đúng độ, phút nhưng thừa 9″.
Từ vựng:
• 閉合トラバース (へいごうトラバース): Đường chuyền khép kín
• 方位角 (ほういかく): Góc phương vị
• 測線 (そくせん): Cạnh đo
• 観測角 (かんそくかく): Góc đo
• 磁北 (じほく): Bắc từ',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R6-1/q48.png'
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 48);

-- No.49
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 49, '施工管理',
  '<ruby>公<rt>こう</rt></ruby><ruby>共<rt>きょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby><ruby>約<rt>やっ</rt></ruby><ruby>款<rt>かん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  'Trong các mô tả về Điều khoản hợp đồng nhận thầu tiêu chuẩn cho công trình công (公共工事標準請負契約約款) dưới đây, mô tả nào ĐÚNG?',
  '[{"ja": "<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>完<rt>かん</rt></ruby><ruby>成<rt>せい</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>するため，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>を<ruby>最<rt>さい</rt></ruby><ruby>小<rt>しょう</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>破<rt>は</rt></ruby><ruby>壊<rt>かい</rt></ruby>して<ruby>検<rt>けん</rt></ruby><ruby>査<rt>さ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>検<rt>けん</rt></ruby><ruby>査<rt>さ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>復<rt>ふっ</rt></ruby><ruby>旧<rt>きゅう</rt></ruby>に<ruby>直<rt>ちょく</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>要<rt>よう</rt></ruby>する<ruby>費<rt>ひ</rt></ruby><ruby>用<rt>よう</rt></ruby>は，<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>負<rt>ふ</rt></ruby><ruby>担<rt>たん</rt></ruby>する。", "vi": "Khi bên giao thầu phá dỡ ở mức tối thiểu công trình để kiểm tra, xác nhận việc hoàn thành, chi phí trực tiếp cho việc kiểm tra hoặc khôi phục do bên giao thầu chịu."}, {"ja": "<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>代<rt>だい</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>人<rt>にん</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>における<ruby>運<rt>うん</rt></ruby><ruby>営<rt>えい</rt></ruby><ruby>等<rt>とう</rt></ruby>に<ruby>支<rt>し</rt></ruby><ruby>障<rt>しょう</rt></ruby>がなく，かつ，<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>との<ruby>連<rt>れん</rt></ruby><ruby>絡<rt>らく</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby>が<ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>される<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>には，<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>代<rt>だい</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>人<rt>にん</rt></ruby>について<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>に<ruby>常<rt>じょう</rt></ruby><ruby>駐<rt>ちゅう</rt></ruby>を<ruby>要<rt>よう</rt></ruby>しないこととすることができる。", "vi": "Khi việc người đại diện hiện trường (現場代理人) không thường trú không gây trở ngại cho điều hành công trường và vẫn bảo đảm được liên lạc với bên giao thầu, bên giao thầu có thể cho phép người đại diện không cần thường trú tại công trường."}, {"ja": "<ruby>受<rt>じゅ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>完<rt>かん</rt></ruby><ruby>成<rt>せい</rt></ruby>，<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>と</rt></ruby><ruby>書<rt>しょ</rt></ruby>の<ruby>変<rt>へん</rt></ruby><ruby>更<rt>こう</rt></ruby><ruby>等<rt>とう</rt></ruby>によって<ruby>不<rt>ふ</rt></ruby><ruby>用<rt>よう</rt></ruby>となった<ruby>支<rt>し</rt></ruby><ruby>給<rt>きゅう</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>は，<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>返<rt>へん</rt></ruby><ruby>還<rt>かん</rt></ruby>を<ruby>要<rt>よう</rt></ruby>しない。", "vi": "Bên nhận thầu không cần hoàn trả cho bên giao thầu vật liệu cấp phát không còn dùng đến do công trình hoàn thành, thay đổi hồ sơ thiết kế…"}, {"ja": "<ruby>受<rt>じゅ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>全<rt>ぜん</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>若<rt>も</rt></ruby>しくはその<ruby>主<rt>しゅ</rt></ruby>たる<ruby>部<rt>ぶ</rt></ruby><ruby>分<rt>ぶん</rt></ruby>を<ruby>一<rt>いっ</rt></ruby><ruby>括<rt>かつ</rt></ruby>して<ruby>第<rt>だい</rt></ruby><ruby>三<rt>さん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>請<rt>う</rt></ruby>け<ruby>負<rt>お</rt></ruby>わせることができる。", "vi": "Bên nhận thầu được giao khoán lại toàn bộ hoặc phần chính của công trình cho bên thứ ba."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả ĐÚNG.
(2) Đúng: bên giao thầu có thể miễn yêu cầu thường trú của người đại diện hiện trường nếu không ảnh hưởng đến việc điều hành và giữ được liên lạc.
(1) Sai: chi phí kiểm tra phá dỡ tối thiểu và khôi phục do bên NHẬN thầu (受注者) chịu.
(3) Sai: vật liệu cấp phát không còn dùng phải được hoàn trả cho bên giao thầu.
(4) Sai: cấm khoán trắng (一括下請負) toàn bộ hoặc phần chính của công trình cho bên thứ ba.
Từ vựng:
• 約款 (やっかん): Điều khoản hợp đồng
• 現場代理人 (げんばだいりにん): Người đại diện hiện trường
• 常駐 (じょうちゅう): Thường trú
• 支給材料 (しきゅうざいりょう): Vật liệu cấp phát
• 一括 (いっかつ): Gộp toàn bộ',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 49);

-- No.50
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 50, '施工管理',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>は<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>的<rt>てき</rt></ruby>なブロック<ruby>積<rt>づみ</rt></ruby><ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby>の<ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>図<rt>ず</rt></ruby>であるが，ブロック<ruby>積<rt>づみ</rt></ruby><ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby><ruby>各<rt>かく</rt></ruby><ruby>部<rt>ぶ</rt></ruby>の<ruby>名<rt>めい</rt></ruby><ruby>称<rt>しょう</rt></ruby>と<ruby>記<rt>き</rt></ruby><ruby>号<rt>ごう</rt></ruby>の<ruby>表<rt>ひょう</rt></ruby><ruby>記<rt>き</rt></ruby>として2つとも<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Hình dưới là mặt cắt tiêu chuẩn của tường chắn xếp khối (ブロック積擁壁). Cách ghi tên bộ phận và ký hiệu nào đúng CẢ HAI?',
  '[{"ja": "<ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby>の<ruby>直<rt>ちょく</rt></ruby><ruby>高<rt>だか</rt></ruby>　L1，<ruby>裏<rt>うら</rt></ruby><ruby>込<rt>ご</rt></ruby>めコンクリート　N2", "vi": "Chiều cao thẳng đứng của tường: L1; bê tông chèn lưng (裏込めコンクリート): N2"}, {"ja": "<ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby>の<ruby>直<rt>ちょく</rt></ruby><ruby>高<rt>だか</rt></ruby>　L1，<ruby>裏<rt>うら</rt></ruby><ruby>込<rt>ご</rt></ruby>めコンクリート　N1", "vi": "Chiều cao thẳng đứng của tường: L1; bê tông chèn lưng: N1"}, {"ja": "<ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby>の<ruby>直<rt>ちょく</rt></ruby><ruby>高<rt>だか</rt></ruby>　L2，<ruby>裏<rt>うら</rt></ruby><ruby>込<rt>ご</rt></ruby>め<ruby>材<rt>ざい</rt></ruby>　N2", "vi": "Chiều cao thẳng đứng của tường: L2; vật liệu đắp chèn lưng (裏込め材): N2"}, {"ja": "<ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby>の<ruby>直<rt>ちょく</rt></ruby><ruby>高<rt>だか</rt></ruby>　L2，<ruby>裏<rt>うら</rt></ruby><ruby>込<rt>ご</rt></ruby>め<ruby>材<rt>ざい</rt></ruby>　N1", "vi": "Chiều cao thẳng đứng của tường: L2; vật liệu đắp chèn lưng: N1"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp đúng cả hai.
• 直高 là L1: chiều cao thẳng đứng tính từ mặt trên móng đến đỉnh tường, gồm cả phần chôn dưới đất. L2 chỉ là chiều cao phần lộ trên mặt đất.
• N2 là lớp nằm sát sau các khối xây: bê tông chèn lưng.
• N1 là lớp đá dăm/sỏi phía sau bê tông: vật liệu đắp chèn lưng để thoát nước.
(1) Đúng: L1 và bê tông chèn lưng N2 đều đúng.
(2) Sai: N1 là vật liệu chèn lưng, không phải bê tông chèn lưng.
(3) Sai: L2 không phải 直高, N2 cũng không phải vật liệu chèn lưng.
(4) Sai: N1 đúng là vật liệu chèn lưng nhưng 直高 phải là L1.
Từ vựng:
• 擁壁 (ようへき): Tường chắn
• 直高 (ちょくだか): Chiều cao thẳng đứng
• 裏込め (うらごめ): Chèn lưng tường
• 断面図 (だんめんず): Bản vẽ mặt cắt',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R6-1/q50.png'
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 50);

-- No.51
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 51, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về máy xây dựng dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "ローディングショベルは，<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>力<rt>りょく</rt></ruby>が<ruby>強<rt>つよ</rt></ruby>く，<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>よりも<ruby>低<rt>ひく</rt></ruby>い<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>の<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>に<ruby>適<rt>てき</rt></ruby>する。", "vi": "Máy xúc gầu ngửa (loading shovel) có lực đào mạnh, thích hợp đào nơi thấp hơn vị trí đứng của máy."}, {"ja": "トンネルボーリングマシンは，<ruby>回<rt>かい</rt></ruby><ruby>転<rt>てん</rt></ruby>カッターでトンネルの<ruby>全<rt>ぜん</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>を<ruby>同<rt>どう</rt></ruby><ruby>時<rt>じ</rt></ruby>に<ruby>切<rt>き</rt></ruby>り<ruby>崩<rt>くず</rt></ruby>すものである。", "vi": "Máy đào hầm toàn tiết diện (TBM) dùng đĩa cắt quay để phá đồng thời toàn bộ mặt cắt hầm."}, {"ja": "クラムシェルは，シールド<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>立<rt>たて</rt></ruby><ruby>坑<rt>こう</rt></ruby><ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>等<rt>など</rt></ruby>，<ruby>狭<rt>せま</rt></ruby>い<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>での<ruby>深<rt>ふか</rt></ruby>い<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>に<ruby>適<rt>てき</rt></ruby>する。", "vi": "Gầu ngoạm (clamshell) thích hợp đào sâu ở nơi chật hẹp, như đào giếng đứng của công trình khiên đào."}, {"ja": "トラックアジテータは，レディーミクストコンクリートの<ruby>工<rt>こう</rt></ruby><ruby>場<rt>じょう</rt></ruby>から<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>までの<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby>に<ruby>使<rt>つか</rt></ruby>う。", "vi": "Xe trộn bê tông (truck agitator) dùng để vận chuyển bê tông trộn sẵn từ nhà máy đến công trường."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG phù hợp.
(1) Sai: loading shovel gầu hướng lên, thích hợp đào đất Ở CAO HƠN mặt đứng của máy; đào thấp hơn máy thì dùng backhoe (máy đào gầu nghịch).
(2) Đúng: TBM dùng cutter quay đào toàn tiết diện hầm.
(3) Đúng: clamshell treo gầu bằng cáp nên đào sâu được trong phạm vi hẹp.
(4) Đúng: truck agitator vừa chở vừa khuấy bê tông trộn sẵn.
Từ vựng:
• 掘削力 (くっさくりょく): Lực đào
• 全断面 (ぜんだんめん): Toàn tiết diện
• 立坑 (たてこう): Giếng đứng
• 運搬 (うんぱん): Vận chuyển',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 51);

-- No.52
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 52, '施工管理',
  '<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>のための<ruby>事<rt>じ</rt></ruby><ruby>前<rt>ぜん</rt></ruby><ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về khảo sát trước (事前調査) để lập kế hoạch thi công dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>近<rt>きん</rt></ruby><ruby>隣<rt>りん</rt></ruby><ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby>の<ruby>把<rt>は</rt></ruby><ruby>握<rt>あく</rt></ruby>のため，<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>周<rt>しゅう</rt></ruby><ruby>辺<rt>へん</rt></ruby>の<ruby>状<rt>じょう</rt></ruby><ruby>況<rt>きょう</rt></ruby>，<ruby>近<rt>きん</rt></ruby><ruby>隣<rt>りん</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby>，<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>埋<rt>まい</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>物<rt>ぶつ</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để nắm môi trường lân cận, khảo sát tình trạng xung quanh công trường, công trình lân cận, vật ngầm dưới đất…"}, {"ja": "<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>数<rt>すう</rt></ruby><ruby>量<rt>りょう</rt></ruby>の<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>のため，<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>仕<rt>し</rt></ruby><ruby>様<rt>よう</rt></ruby><ruby>書<rt>しょ</rt></ruby>の<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>と<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>との<ruby>整<rt>せい</rt></ruby><ruby>合<rt>ごう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để xác nhận khối lượng công trình, khảo sát sự khớp nhau giữa bản vẽ thiết kế, chỉ dẫn kỹ thuật và hiện trường."}, {"ja": "<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>自<rt>し</rt></ruby><ruby>然<rt>ぜん</rt></ruby><ruby>条<rt>じょう</rt></ruby><ruby>件<rt>けん</rt></ruby>の<ruby>把<rt>は</rt></ruby><ruby>握<rt>あく</rt></ruby>のため，<ruby>地<rt>ち</rt></ruby><ruby>質<rt>しつ</rt></ruby>，<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby>，<ruby>湧<rt>ゆう</rt></ruby><ruby>水<rt>すい</rt></ruby>，<ruby>交<rt>こう</rt></ruby><ruby>通<rt>つう</rt></ruby><ruby>量<rt>りょう</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để nắm điều kiện tự nhiên của công trường, khảo sát địa chất, nước ngầm, nước xuất lộ, lưu lượng giao thông…"}, {"ja": "<ruby>労<rt>ろう</rt></ruby><ruby>務<rt>む</rt></ruby>，<ruby>資<rt>し</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>のため，<ruby>労<rt>ろう</rt></ruby><ruby>務<rt>む</rt></ruby>の<ruby>供<rt>きょう</rt></ruby><ruby>給<rt>きゅう</rt></ruby>，<ruby>資<rt>し</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>調<rt>ちょう</rt></ruby><ruby>達<rt>たつ</rt></ruby><ruby>先<rt>さき</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để xác nhận nhân công, thiết bị và vật liệu, khảo sát nguồn cung nhân công, nơi cung ứng máy móc vật tư…"}]'::jsonb,
  2,
  'Đáp án (3) là mô tả KHÔNG phù hợp.
(3) Sai: lưu lượng giao thông (交通量) không phải điều kiện tự nhiên; nó thuộc điều kiện môi trường xã hội/lân cận.
(1) Đúng: khảo sát môi trường xung quanh gồm công trình lân cận, vật chôn ngầm.
(2) Đúng: đối chiếu bản vẽ, chỉ dẫn kỹ thuật với hiện trường để xác nhận khối lượng.
(4) Đúng: khảo sát khả năng cung ứng nhân lực, máy, vật liệu.
Từ vựng:
• 事前調査 (じぜんちょうさ): Khảo sát trước
• 地下埋設物 (ちかまいせつぶつ): Vật chôn ngầm
• 湧水 (ゆうすい): Nước xuất lộ
• 調達先 (ちょうたつさき): Nơi cung ứng',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 52);

-- No.53
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 53, '施工管理',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するための<ruby>措<rt>そ</rt></ruby><ruby>置<rt>ち</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả về biện pháp phòng ngừa nguy hiểm cho người lao động dưới đây, theo Luật An toàn vệ sinh lao động, mô tả nào SAI?',
  '[{"ja": "<ruby>明<rt>あか</rt></ruby>り<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，<ruby>物<rt>ぶっ</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>飛<rt>ひ</rt></ruby><ruby>来<rt>らい</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby>による<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するため，<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>帽<rt>ぼう</rt></ruby>を<ruby>着<rt>ちゃく</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Khi đào lộ thiên (明り掘削), đội mũ bảo hộ để phòng nguy hiểm do vật bay đến hoặc rơi xuống."}, {"ja": "<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>積<rt>せき</rt></ruby><ruby>載<rt>さい</rt></ruby><ruby>量<rt>りょう</rt></ruby>が5 tの<ruby>貨<rt>か</rt></ruby><ruby>物<rt>もつ</rt></ruby><ruby>自<rt>じ</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>車<rt>しゃ</rt></ruby>の<ruby>荷<rt>に</rt></ruby>の<ruby>積<rt>つ</rt></ruby>み<ruby>卸<rt>お</rt></ruby>ろしの<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>帽<rt>ぼう</rt></ruby>を<ruby>着<rt>ちゃく</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Khi xếp dỡ hàng trên xe tải có tải trọng tối đa 5 t, đội mũ bảo hộ."}, {"ja": "<ruby>高<rt>たか</rt></ruby>さ1 mの<ruby>箇<rt>か</rt></ruby><ruby>所<rt>しょ</rt></ruby>で<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，<ruby>防<rt>ぼう</rt></ruby><ruby>網<rt>もう</rt></ruby>を<ruby>張<rt>は</rt></ruby>り，<ruby>要<rt>よう</rt></ruby><ruby>求<rt>きゅう</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>墜<rt>つい</rt></ruby><ruby>落<rt>らく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>器<rt>き</rt></ruby><ruby>具<rt>ぐ</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Khi làm việc ở chỗ cao 1 m, giăng lưới chống rơi và sử dụng thiết bị chống rơi ngã."}, {"ja": "つり<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>，<ruby>張<rt>はり</rt></ruby><ruby>出<rt>だ</rt></ruby>し<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>た</rt></ruby>て，<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>では，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>要<rt>よう</rt></ruby><ruby>求<rt>きゅう</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>墜<rt>つい</rt></ruby><ruby>落<rt>らく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>器<rt>き</rt></ruby><ruby>具<rt>ぐ</rt></ruby>を<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby>に<ruby>取<rt>と</rt></ruby>り<ruby>付<rt>つ</rt></ruby>けるための<ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>設<rt>もう</rt></ruby>け，かつ，<ruby>要<rt>よう</rt></ruby><ruby>求<rt>きゅう</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>墜<rt>つい</rt></ruby><ruby>落<rt>らく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>器<rt>き</rt></ruby><ruby>具<rt>ぐ</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Khi lắp dựng, tháo dỡ giàn giáo treo, giàn giáo công-xôn…, về nguyên tắc phải bố trí thiết bị để móc an toàn dây chống rơi ngã và phải sử dụng dây đó."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả SAI.
(3) Sai: quy định chống rơi ngã (sàn thao tác, lưới, thiết bị chống rơi) áp dụng cho chỗ làm việc cao TỪ 2 m trở lên, không phải 1 m.
(1) Đúng: đào lộ thiên có nguy cơ vật rơi, vật bay nên phải đội mũ bảo hộ.
(2) Đúng: xếp dỡ hàng trên xe tải từ 5 t trở lên phải đội mũ bảo hộ.
(4) Đúng: lắp dựng, tháo dỡ giàn giáo treo, công-xôn phải có điểm móc dây và sử dụng dây an toàn.
Từ vựng:
• 明り掘削 (あかりくっさく): Đào lộ thiên
• 保護帽 (ほごぼう): Mũ bảo hộ
• 防網 (ぼうもう): Lưới chống rơi
• 要求性能墜落制止用器具 (ようきゅうせいのうついらくせいしようきぐ): Thiết bị chống rơi ngã đạt yêu cầu
• つり足場 (つりあしば): Giàn giáo treo',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 53);

-- No.54
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 54, '施工管理',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>高<rt>たか</rt></ruby>さ5 m<ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>のコンクリート<ruby>造<rt>ぞう</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>伴<rt>ともな</rt></ruby>う<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するために<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>行<rt>おこな</rt></ruby>うべき<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Theo Luật An toàn vệ sinh lao động, trong các việc người sử dụng lao động phải làm để phòng nguy hiểm khi phá dỡ công trình bê tông cao từ 5 m trở lên dưới đây, mô tả nào SAI?',
  '[{"ja": "<ruby>器<rt>き</rt></ruby><ruby>具<rt>ぐ</rt></ruby>，<ruby>工<rt>こう</rt></ruby><ruby>具<rt>ぐ</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>上<rt>あ</rt></ruby>げ，<ruby>又<rt>また</rt></ruby>は<ruby>下<rt>お</rt></ruby>ろすときは，つり<ruby>綱<rt>づな</rt></ruby>，つり<ruby>袋<rt>ふくろ</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>させる。", "vi": "Khi đưa dụng cụ, đồ nghề… lên hoặc xuống, cho người lao động dùng dây treo, túi treo…"}, {"ja": "<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>には，<ruby>関<rt>かん</rt></ruby><ruby>係<rt>けい</rt></ruby><ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>外<rt>がい</rt></ruby>の<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>立<rt>たち</rt></ruby><ruby>入<rt>い</rt></ruby>りを<ruby>禁<rt>きん</rt></ruby><ruby>止<rt>し</rt></ruby>する。", "vi": "Cấm người lao động không liên quan vào trong khu vực phá dỡ."}, {"ja": "<ruby>強<rt>きょう</rt></ruby><ruby>風<rt>ふう</rt></ruby>，<ruby>大<rt>おお</rt></ruby><ruby>雨<rt>あめ</rt></ruby><ruby>等<rt>とう</rt></ruby><ruby>悪<rt>あく</rt></ruby><ruby>天<rt>てん</rt></ruby><ruby>候<rt>こう</rt></ruby>のため，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>について<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>が<ruby>予<rt>よ</rt></ruby><ruby>想<rt>そう</rt></ruby>されるときは，<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>中<rt>ちゅう</rt></ruby><ruby>止<rt>し</rt></ruby>する。", "vi": "Khi dự báo có nguy hiểm do thời tiết xấu như gió mạnh, mưa lớn thì dừng công việc đó."}, {"ja": "<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>を<ruby>決<rt>けっ</rt></ruby><ruby>定<rt>てい</rt></ruby>し，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>直<rt>ちょく</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>指<rt>し</rt></ruby><ruby>揮<rt>き</rt></ruby>する。", "vi": "Quyết định phương pháp làm việc, bố trí người lao động và trực tiếp chỉ huy công việc."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả SAI.
(4) Sai: quyết định phương pháp làm việc, bố trí người và trực tiếp chỉ huy là nhiệm vụ của CHỦ NHIỆM THAO TÁC (作業主任者) do người sử dụng lao động chỉ định, không phải việc của chính người sử dụng lao động (事業者).
(1) Đúng: nâng hạ dụng cụ phải dùng dây treo, túi treo để tránh rơi.
(2) Đúng: cấm người không liên quan vào khu vực phá dỡ.
(3) Đúng: thời tiết xấu có nguy hiểm thì phải dừng công việc.
Từ vựng:
• 解体 (かいたい): Phá dỡ
• 事業者 (じぎょうしゃ): Người sử dụng lao động
• 悪天候 (あくてんこう): Thời tiết xấu
• 指揮 (しき): Chỉ huy
• 立入り禁止 (たちいりきんし): Cấm vào',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 54);

-- No.55
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 55, '施工管理',
  '$\bar{x}$-R<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>にあたり，<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>のデータシートA～D<ruby>組<rt>くみ</rt></ruby>の $\bar{x}$ とRの<ruby>値<rt>あたい</rt></ruby>について，<strong><ruby>両<rt>りょう</rt></ruby><ruby>方<rt>ほう</rt></ruby>とも<ruby>正<rt>ただ</rt></ruby>しい<ruby>組<rt>くみ</rt></ruby></strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Khi lập biểu đồ kiểm soát $\bar{x}$-R, xét giá trị $\bar{x}$ và R của các nhóm A–D trong bảng dữ liệu dưới đây, nhóm nào có CẢ HAI giá trị đều đúng?',
  '[{"ja": "A", "vi": "A"}, {"ja": "B", "vi": "B"}, {"ja": "C", "vi": "C"}, {"ja": "D", "vi": "D"}]'::jsonb,
  3,
  'Đáp án (4) là nhóm D.
$\bar{x}$ = tổng các giá trị đo ÷ số giá trị; R = giá trị lớn nhất − giá trị nhỏ nhất.
(4) Đúng: D: $\bar{x}$ = (22 + 22 + 25) ÷ 3 = 23; R = 25 − 22 = 3. Cả hai khớp bảng.
(1) Sai: A: $\bar{x}$ = (20 + 17 + 17) ÷ 3 = 18 (đúng) nhưng R = 20 − 17 = 3, bảng ghi 4.
(2) Sai: B: $\bar{x}$ = (18 + 21 + 24) ÷ 3 = 21 (bảng ghi 24); R = 24 − 18 = 6 (bảng ghi 3).
(3) Sai: C: $\bar{x}$ = (18 + 20 + 19) ÷ 3 = 19 (bảng ghi 18); R = 20 − 18 = 2 (bảng ghi 1).
Từ vựng:
• 管理図 (かんりず): Biểu đồ kiểm soát
• 測定値 (そくていち): Giá trị đo
• 平均値 (へいきんち): Giá trị trung bình
• 範囲 (はんい): Khoảng biến thiên (R)',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R6-1/q55.png'
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 55);

-- No.56
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 56, '施工管理',
  'レディーミクストコンクリート（JIS A 5308）の<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về quản lý chất lượng bê tông trộn sẵn (JIS A 5308) dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>の<ruby>項<rt>こう</rt></ruby><ruby>目<rt>もく</rt></ruby>は，<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>，スランプ<ruby>又<rt>また</rt></ruby>はスランプフロー，<ruby>空<rt>くう</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>量<rt>りょう</rt></ruby>の3つである。", "vi": "Hạng mục quản lý chất lượng gồm 3 mục: cường độ, độ sụt hoặc độ chảy loang, lượng khí."}, {"ja": "<ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に<ruby>材<rt>ざい</rt></ruby><ruby>齢<rt>れい</rt></ruby>28<ruby>日<rt>にち</rt></ruby>で<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Thí nghiệm cường độ nén thường thực hiện ở tuổi 28 ngày."}, {"ja": "3<ruby>回<rt>かい</rt></ruby>の<ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>の<ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>値<rt>ち</rt></ruby>は，<ruby>購<rt>こう</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby>した<ruby>呼<rt>よ</rt></ruby>び<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>の<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>値<rt>ち</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>でなければならない。", "vi": "Giá trị trung bình của 3 lần thí nghiệm cường độ nén phải không nhỏ hơn giá trị cường độ danh định do bên mua chỉ định."}, {"ja": "1<ruby>回<rt>かい</rt></ruby>の<ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>は，<ruby>購<rt>こう</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby>した<ruby>呼<rt>よ</rt></ruby>び<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>の<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>値<rt>ち</rt></ruby>の85 %<ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>でなければならない。", "vi": "Kết quả mỗi lần thí nghiệm cường độ nén phải từ 85% trở lên so với giá trị cường độ danh định do bên mua chỉ định."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG phù hợp.
(1) Sai: phải có 4 hạng mục: cường độ, độ sụt hoặc độ chảy loang, lượng khí và hàm lượng clorua (塩化物含有量).
(2) Đúng: tuổi chuẩn để thí nghiệm cường độ nén thường là 28 ngày.
(3) Đúng: trung bình 3 lần phải ≥ cường độ danh định.
(4) Đúng: mỗi lần riêng lẻ phải ≥ 85% cường độ danh định.
Từ vựng:
• 呼び強度 (よびきょうど): Cường độ danh định
• 材齢 (ざいれい): Tuổi bê tông
• 空気量 (くうきりょう): Lượng khí
• 塩化物含有量 (えんかぶつがんゆうりょう): Hàm lượng clorua',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 56);

-- No.57
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 57, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>における<ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về biện pháp bảo vệ môi trường trong công trình xây dựng dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>周<rt>しゅう</rt></ruby><ruby>辺<rt>へん</rt></ruby>の<ruby>家<rt>か</rt></ruby><ruby>屋<rt>おく</rt></ruby>，<ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>有<rt>う</rt></ruby><ruby>無<rt>む</rt></ruby>や，<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>源<rt>げん</rt></ruby>との<ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby><ruby>等<rt>など</rt></ruby>を<ruby>事<rt>じ</rt></ruby><ruby>前<rt>ぜん</rt></ruby>に<ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby>する。", "vi": "Khảo sát trước việc có nhà cửa, công trình xung quanh công trường hay không, khoảng cách đến nguồn ồn hoặc rung…"}, {"ja": "<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>にあたっては，<ruby>井<rt>い</rt></ruby><ruby>戸<rt>ど</rt></ruby>がれ，<ruby>自<rt>し</rt></ruby><ruby>然<rt>ぜん</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>等<rt>など</rt></ruby>，<ruby>近<rt>きん</rt></ruby><ruby>隣<rt>りん</rt></ruby><ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby>への<ruby>影<rt>えい</rt></ruby><ruby>響<rt>きょう</rt></ruby>を<ruby>考<rt>こう</rt></ruby><ruby>慮<rt>りょ</rt></ruby>する。", "vi": "Khi thi công, cân nhắc ảnh hưởng đến môi trường lân cận như cạn giếng, bảo vệ sinh vật tự nhiên…"}, {"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>箇<rt>か</rt></ruby><ruby>所<rt>しょ</rt></ruby>の<ruby>風<rt>かぜ</rt></ruby>による<ruby>塵<rt>じん</rt></ruby><ruby>埃<rt>あい</rt></ruby>の<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>にあたっては，<ruby>仮<rt>かり</rt></ruby><ruby>囲<rt>がこ</rt></ruby>いの<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>を<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>とする。", "vi": "Để chống bụi do gió ở khu vực đắp đất, về nguyên tắc phải lắp hàng rào tạm."}, {"ja": "<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>，<ruby>積<rt>つみ</rt></ruby><ruby>込<rt>こ</rt></ruby>み<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>にあたっては，<ruby>低<rt>てい</rt></ruby><ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby><ruby>型<rt>がた</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>を<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>とする。", "vi": "Khi đào và xúc đất, về nguyên tắc sử dụng máy xây dựng loại ít ồn."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả KHÔNG phù hợp.
(3) Sai: biện pháp cơ bản chống bụi ở khu đắp đất là tưới nước (散水), phủ bạt, trồng cỏ…; hàng rào tạm không phải là biện pháp nguyên tắc cho việc này.
(1) Đúng: khảo sát trước nhà cửa, công trình và khoảng cách đến nguồn ồn, rung.
(2) Đúng: cần xét ảnh hưởng như cạn nước giếng, tác động đến sinh vật.
(4) Đúng: đào, xúc đất về nguyên tắc dùng máy loại ít ồn.
Từ vựng:
• 塵埃 (じんあい): Bụi
• 仮囲い (かりがこい): Hàng rào tạm
• 井戸がれ (いどがれ): Cạn giếng
• 低騒音型 (ていそうおんがた): Loại ít ồn',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 57);

-- No.58
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 58, '施工管理',
  '「<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>に<ruby>係<rt>かか</rt></ruby>る<ruby>資<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>再<rt>さい</rt></ruby><ruby>資<rt>し</rt></ruby><ruby>源<rt>げん</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>等<rt>とう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>法<rt>ほう</rt></ruby><ruby>律<rt>りつ</rt></ruby>」（<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby>リサイクル<ruby>法<rt>ほう</rt></ruby>）に<ruby>定<rt>さだ</rt></ruby>められている<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>資<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>するもの</strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Theo Luật tái chế vật liệu xây dựng (建設リサイクル法), vật liệu nào dưới đây thuộc vật liệu xây dựng đặc định (特定建設資材)?',
  '[{"ja": "ガラスくず", "vi": "Mảnh kính vụn"}, {"ja": "<ruby>木<rt>もく</rt></ruby><ruby>材<rt>ざい</rt></ruby>", "vi": "Gỗ"}, {"ja": "ゴムくず", "vi": "Cao su phế thải"}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>土<rt>ど</rt></ruby>", "vi": "Đất phát sinh từ xây dựng"}]'::jsonb,
  1,
  'Đáp án (2) là gỗ (木材).
4 loại vật liệu xây dựng đặc định: bê tông; vật liệu gồm bê tông và sắt; gỗ; bê tông nhựa (asphalt concrete).
(2) Đúng: gỗ thuộc 4 loại trên.
(1) Sai: kính vụn không thuộc danh mục.
(3) Sai: cao su phế thải không thuộc danh mục.
(4) Sai: đất phát sinh từ xây dựng không phải vật liệu xây dựng đặc định.
Từ vựng:
• 特定建設資材 (とくていけんせつしざい): Vật liệu xây dựng đặc định
• 再資源化 (さいしげんか): Tái chế thành tài nguyên
• 木材 (もくざい): Gỗ
• 建設発生土 (けんせつはっせいど): Đất phát sinh từ xây dựng',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 58);

-- No.59
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 59, '施工管理',
  '<ruby>仮<rt>かり</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby>・<ruby>仮<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①～④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なものの<ruby>数<rt>かず</rt></ruby></strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
① <ruby>仮<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>には<ruby>直<rt>ちょく</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>仮<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>と<ruby>間<rt>かん</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>仮<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>があり，<ruby>快<rt>かい</rt></ruby><ruby>適<rt>てき</rt></ruby>な<ruby>職<rt>しょく</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby>をつくるための<ruby>事<rt>じ</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>所<rt>しょ</rt></ruby>や<ruby>宿<rt>しゅく</rt></ruby><ruby>舎<rt>しゃ</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>は<ruby>直<rt>ちょく</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>仮<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>である。
② <ruby>仮<rt>かり</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby>は<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>や<ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>に<ruby>応<rt>おう</rt></ruby>じて<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>算<rt>さん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>い，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>則<rt>そく</rt></ruby>の<ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby>に<ruby>合<rt>がっ</rt></ruby><ruby>致<rt>ち</rt></ruby>するか，それ<ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>としなければならない。
③ <ruby>仮<rt>かり</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby>は<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>とする<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>を<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby>するために<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>な<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby>で，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>完<rt>かん</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>時<rt>じ</rt></ruby>に<ruby>取<rt>と</rt></ruby>り<ruby>除<rt>のぞ</rt></ruby>かれるものである。
④ <ruby>仮<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>には<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>仮<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby>と<ruby>任<rt>にん</rt></ruby><ruby>意<rt>い</rt></ruby><ruby>仮<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby>があり，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に，<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>仮<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby>は<ruby>変<rt>へん</rt></ruby><ruby>更<rt>こう</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby>の<ruby>対<rt>たい</rt></ruby><ruby>象<rt>しょう</rt></ruby>になるが，<ruby>任<rt>にん</rt></ruby><ruby>意<rt>い</rt></ruby><ruby>仮<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby>は<ruby>変<rt>へん</rt></ruby><ruby>更<rt>こう</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby>の<ruby>対<rt>たい</rt></ruby><ruby>象<rt>しょう</rt></ruby>にならない。',
  'Trong 4 mô tả ①–④ dưới đây về thiết bị tạm và công trình tạm (仮設備・仮設工事), số mô tả phù hợp là bao nhiêu?
① Công trình tạm gồm công trình tạm trực tiếp và gián tiếp; việc làm văn phòng, khu nhà ở… để tạo môi trường làm việc thoải mái là công trình tạm trực tiếp.
② Thiết bị tạm phải được tính toán kết cấu theo mục đích và thời gian sử dụng, lập kế hoạch đạt hoặc cao hơn tiêu chuẩn của Quy tắc an toàn vệ sinh lao động.
③ Thiết bị tạm là các công trình phục vụ thi công cần thiết để xây dựng kết cấu chính, về nguyên tắc được tháo dỡ khi công trình hoàn thành.
④ Công trình tạm gồm công trình tạm chỉ định và tùy chọn; thông thường loại chỉ định là đối tượng điều chỉnh hợp đồng, loại tùy chọn thì không.',
  '[{"ja": "1つ", "vi": "1 mô tả"}, {"ja": "2つ", "vi": "2 mô tả"}, {"ja": "3つ", "vi": "3 mô tả"}, {"ja": "4つ", "vi": "4 mô tả"}]'::jsonb,
  2,
  'Đáp án (3) là có 3 mô tả phù hợp (②, ③, ④).
① Sai: văn phòng, khu nhà ở… không trực tiếp phục vụ việc thi công kết cấu chính nên là công trình tạm GIÁN TIẾP.
② Đúng: phải tính kết cấu và đáp ứng tiêu chuẩn an toàn vệ sinh lao động.
③ Đúng: thiết bị tạm thường được tháo dỡ khi hoàn thành công trình.
④ Đúng: 指定仮設 được điều chỉnh hợp đồng khi thay đổi, 任意仮設 về nguyên tắc thì không.
(3) Đúng: ②③④ là 3 mô tả.
(1) Sai: nhiều hơn 1 mô tả đúng.
(2) Sai: có 3 chứ không phải 2 mô tả đúng.
(4) Sai: ① sai nên không thể cả 4.
Từ vựng:
• 仮設備 (かりせつび): Thiết bị tạm
• 間接仮設工事 (かんせつかせつこうじ): Công trình tạm gián tiếp
• 指定仮設 (していかせつ): Công trình tạm chỉ định
• 任意仮設 (にんいかせつ): Công trình tạm tùy chọn
• 変更契約 (へんこうけいやく): Hợp đồng điều chỉnh',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 59);

-- No.60
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 60, '施工管理',
  '<ruby>公<rt>こう</rt></ruby><ruby>共<rt>きょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>における<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>台<rt>だい</rt></ruby><ruby>帳<rt>ちょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ～ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
・<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>台<rt>だい</rt></ruby><ruby>帳<rt>ちょう</rt></ruby>は，<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>を<ruby>含<rt>ふく</rt></ruby>め<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>，［イ］<ruby>等<rt>など</rt></ruby>について<ruby>記<rt>き</rt></ruby><ruby>載<rt>さい</rt></ruby>する。
・<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>台<rt>だい</rt></ruby><ruby>帳<rt>ちょう</rt></ruby>は，その<ruby>写<rt>うつ</rt></ruby>しを［ロ］に<ruby>提<rt>てい</rt></ruby><ruby>出<rt>しゅつ</rt></ruby>しなければならない。
・<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby>は，［ハ］<ruby>及<rt>およ</rt></ruby>び<ruby>公<rt>こう</rt></ruby><ruby>衆<rt>しゅう</rt></ruby>が<ruby>見<rt>み</rt></ruby>やすい<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>に<ruby>掲<rt>けい</rt></ruby><ruby>示<rt>じ</rt></ruby>しなければならない。
・<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>台<rt>だい</rt></ruby><ruby>帳<rt>ちょう</rt></ruby>には<ruby>要<rt>よう</rt></ruby><ruby>約<rt>やく</rt></ruby><ruby>版<rt>ばん</rt></ruby>ともいえるものとして［ニ］がある。',
  'Về sổ tổ chức thi công (施工体制台帳) trong công trình công, tổ hợp từ nào điền vào các ô ［イ］～［ニ］ trong đoạn văn dưới đây là phù hợp?
• Sổ tổ chức thi công ghi nội dung công trình, ［イ］… kể cả các hạng mục về nhà thầu phụ.
• Bản sao sổ phải nộp cho ［ロ］.
• Sơ đồ hệ thống thi công phải niêm yết ở nơi ［ハ］ và công chúng dễ nhìn thấy.
• ［ニ］ có thể coi là bản tóm lược của sổ tổ chức thi công.',
  '[{"ja": "イ：<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　ロ：<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ハ：<ruby>所<rt>しょ</rt></ruby><ruby>轄<rt>かつ</rt></ruby><ruby>警<rt>けい</rt></ruby><ruby>察<rt>さつ</rt></ruby><ruby>署<rt>しょ</rt></ruby>　ニ：<ruby>緊<rt>きん</rt></ruby><ruby>急<rt>きゅう</rt></ruby><ruby>連<rt>れん</rt></ruby><ruby>絡<rt>らく</rt></ruby><ruby>表<rt>ひょう</rt></ruby>", "vi": "イ: Phương pháp thi công　ロ: Bên giao thầu　ハ: Đồn cảnh sát quản hạt　ニ: Bảng liên lạc khẩn cấp"}, {"ja": "イ：<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　ロ：<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>監<rt>かん</rt></ruby><ruby>督<rt>とく</rt></ruby><ruby>署<rt>しょ</rt></ruby>　ハ：<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>関<rt>かん</rt></ruby><ruby>係<rt>けい</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ニ：<ruby>緊<rt>きん</rt></ruby><ruby>急<rt>きゅう</rt></ruby><ruby>連<rt>れん</rt></ruby><ruby>絡<rt>らく</rt></ruby><ruby>表<rt>ひょう</rt></ruby>", "vi": "イ: Phương pháp thi công　ロ: Phòng Giám sát tiêu chuẩn lao động　ハ: Người liên quan đến công trình　ニ: Bảng liên lạc khẩn cấp"}, {"ja": "イ：<ruby>工<rt>こう</rt></ruby><ruby>期<rt>き</rt></ruby>　ロ：<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>監<rt>かん</rt></ruby><ruby>督<rt>とく</rt></ruby><ruby>署<rt>しょ</rt></ruby>　ハ：<ruby>所<rt>しょ</rt></ruby><ruby>轄<rt>かつ</rt></ruby><ruby>警<rt>けい</rt></ruby><ruby>察<rt>さつ</rt></ruby><ruby>署<rt>しょ</rt></ruby>　ニ：<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby>", "vi": "イ: Thời hạn thi công　ロ: Phòng Giám sát tiêu chuẩn lao động　ハ: Đồn cảnh sát quản hạt　ニ: Sơ đồ hệ thống thi công"}, {"ja": "イ：<ruby>工<rt>こう</rt></ruby><ruby>期<rt>き</rt></ruby>　ロ：<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ハ：<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>関<rt>かん</rt></ruby><ruby>係<rt>けい</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ニ：<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby>", "vi": "イ: Thời hạn thi công　ロ: Bên giao thầu　ハ: Người liên quan đến công trình　ニ: Sơ đồ hệ thống thi công"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp đúng.
• イ = 工期: sổ ghi nội dung công trình, thời hạn thi công… của nhà thầu phụ.
• ロ = 発注者: công trình công phải nộp bản sao sổ cho bên giao thầu.
• ハ = 工事関係者: sơ đồ treo nơi người liên quan công trình và công chúng dễ thấy.
• ニ = 施工体系図: sơ đồ tóm lược quan hệ phân chia thi công.
(4) Đúng: cả bốn từ đều khớp.
(1) Sai: 工法, 所轄警察署, 緊急連絡表 không đúng.
(2) Sai: bản sao không nộp cho 労働基準監督署; イ và ニ cũng sai.
(3) Sai: ロ và ハ không đúng.
Từ vựng:
• 施工体制台帳 (せこうたいせいだいちょう): Sổ tổ chức thi công
• 施工体系図 (せこうたいけいず): Sơ đồ hệ thống thi công
• 下請負人 (したうけおいにん): Nhà thầu phụ
• 掲示 (けいじ): Niêm yết
• 工期 (こうき): Thời hạn thi công',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 60);

-- No.61
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 61, '施工管理',
  '<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>（バナナ<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>）に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①～④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもののみを<ruby>全<rt>すべ</rt></ruby>てあげている<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せ</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
① <ruby>出<rt>で</rt></ruby><ruby>来<rt>き</rt></ruby><ruby>高<rt>だか</rt></ruby><ruby>累<rt>るい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>にS<ruby>字<rt>じ</rt></ruby><ruby>型<rt>がた</rt></ruby>となり，<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>によって<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>する。
② <ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>の<ruby>縦<rt>たて</rt></ruby><ruby>軸<rt>じく</rt></ruby>は<ruby>出<rt>で</rt></ruby><ruby>来<rt>き</rt></ruby><ruby>高<rt>だか</rt></ruby><ruby>比<rt>ひ</rt></ruby><ruby>率<rt>りつ</rt></ruby>で，<ruby>横<rt>よこ</rt></ruby><ruby>軸<rt>じく</rt></ruby>は<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>経<rt>けい</rt></ruby><ruby>過<rt>か</rt></ruby><ruby>比<rt>ひ</rt></ruby><ruby>率<rt>りつ</rt></ruby>である。
③ <ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>が<ruby>上<rt>じょう</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>界<rt>かい</rt></ruby>を<ruby>下<rt>した</rt></ruby><ruby>回<rt>まわ</rt></ruby>り，<ruby>下<rt>か</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>界<rt>かい</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>であれば<ruby>許<rt>きょ</rt></ruby><ruby>容<rt>よう</rt></ruby><ruby>範<rt>はん</rt></ruby><ruby>囲<rt>い</rt></ruby><ruby>内<rt>ない</rt></ruby>である。
④ <ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>が<ruby>下<rt>か</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>界<rt>かい</rt></ruby>を<ruby>下<rt>した</rt></ruby><ruby>回<rt>まわ</rt></ruby>るときは，<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>が<ruby>進<rt>すす</rt></ruby>み<ruby>過<rt>す</rt></ruby>ぎている。',
  'Trong 4 mô tả ①–④ về đường cong quản lý tiến độ (đường cong chuối) dưới đây, tổ hợp nào liệt kê ĐỦ và CHỈ các mô tả phù hợp?
① Đường cong khối lượng hoàn thành lũy kế thường có dạng chữ S, được quản lý bằng đường cong quản lý tiến độ.
② Trục tung của đường cong quản lý tiến độ là tỷ lệ khối lượng hoàn thành, trục hoành là tỷ lệ thời gian đã trôi qua.
③ Nếu đường tiến độ thực tế thấp hơn giới hạn trên và không thấp hơn giới hạn dưới thì nằm trong phạm vi cho phép.
④ Khi đường tiến độ thực tế thấp hơn giới hạn dưới thì tiến độ đang vượt quá nhanh.',
  '[{"ja": "①②", "vi": "①②"}, {"ja": "③④", "vi": "③④"}, {"ja": "①②③", "vi": "①②③"}, {"ja": "①③④", "vi": "①③④"}]'::jsonb,
  2,
  'Đáp án (3) là ①②③.
① Đúng: khối lượng lũy kế tạo đường chữ S, so với đường cong chuối để quản lý.
② Đúng: tung độ = tỷ lệ hoàn thành, hoành độ = tỷ lệ thời gian.
③ Đúng: giữa giới hạn trên và dưới là phạm vi cho phép.
④ Sai: thấp hơn giới hạn dưới nghĩa là CHẬM tiến độ, phải có biện pháp đẩy nhanh.
(3) Đúng: gồm đủ ①②③.
(1) Sai: thiếu ③.
(2) Sai: thiếu ①②, lại có ④.
(4) Sai: thiếu ②, lại có ④.
Từ vựng:
• 工程管理曲線 (こうていかんりきょくせん): Đường cong quản lý tiến độ
• 出来高 (できだか): Khối lượng hoàn thành
• 上方限界 (じょうほうげんかい): Giới hạn trên
• 下方限界 (かほうげんかい): Giới hạn dưới',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 61);

-- No.62
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 62, '施工管理',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>のネットワーク<ruby>式<rt>しき</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>について<ruby>記<rt>き</rt></ruby><ruby>載<rt>さい</rt></ruby>している<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ～ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
ただし，<ruby>図<rt>ず</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>のイベント<ruby>間<rt>かん</rt></ruby>のA～Hは<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>，<ruby>数<rt>すう</rt></ruby><ruby>字<rt>じ</rt></ruby>は<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>日<rt>にっ</rt></ruby><ruby>数<rt>すう</rt></ruby>を<ruby>表<rt>あらわ</rt></ruby>す。
・［イ］<ruby>及<rt>およ</rt></ruby>び［ロ］は，クリティカルパス<ruby>上<rt>じょう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>である。
・<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Hの<ruby>最<rt>さい</rt></ruby><ruby>早<rt>そう</rt></ruby><ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>刻<rt>こく</rt></ruby>は，［ハ］である。
・この<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>期<rt>き</rt></ruby>は，［ニ］である。',
  'Về sơ đồ mạng tiến độ trong hình dưới (A–H giữa các sự kiện là công việc, con số là số ngày thực hiện), tổ hợp từ nào điền vào các ô ［イ］～［ニ］ là ĐÚNG?
• ［イ］ và ［ロ］ là các công việc nằm trên đường găng.
• Thời điểm bắt đầu sớm nhất của công việc H là ［ハ］.
• Thời gian thi công của toàn bộ tiến độ là ［ニ］.',
  '[{"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>B　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>F　ハ：17<ruby>日<rt>にち</rt></ruby>　ニ：20<ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "イ: Công việc B　ロ: Công việc F　ハ: ngày 17　ニ: 20 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>D　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>G　ハ：15<ruby>日<rt>にち</rt></ruby>　ニ：19<ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "イ: Công việc D　ロ: Công việc G　ハ: ngày 15　ニ: 19 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>D　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>G　ハ：17<ruby>日<rt>にち</rt></ruby>　ニ：19<ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "イ: Công việc D　ロ: Công việc G　ハ: ngày 17　ニ: 19 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>B　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>F　ハ：15<ruby>日<rt>にち</rt></ruby>　ニ：20<ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "イ: Công việc B　ロ: Công việc F　ハ: ngày 15　ニ: 20 ngày"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp đúng.
Tính các đường (đường nét đứt ③→④ là công việc ảo, 0 ngày):
• A-B-E-H = 5 + 5 + 5 + 3 = 18 ngày
• A-B-(ảo)-F-H = 5 + 5 + 0 + 7 + 3 = 20 ngày
• A-C-F-H = 5 + 4 + 7 + 3 = 19 ngày
• A-D-G = 5 + 3 + 11 = 19 ngày
Đường găng là A-B-F-H (dài nhất, 20 ngày), nên B và F nằm trên đường găng. H bắt đầu sớm nhất sau 5 + 5 + 7 = 17 ngày.
(1) Đúng: B, F, 17 ngày, 20 ngày.
(2) Sai: D, G không nằm trên đường găng; 15 và 19 đều sai.
(3) Sai: D, G không găng và thời gian là 20 ngày.
(4) Sai: H bắt đầu sớm nhất là 17, không phải 15.
Từ vựng:
• ネットワーク式工程表 (ネットワークしきこうていひょう): Sơ đồ mạng tiến độ
• クリティカルパス: Đường găng
• 最早開始時刻 (さいそうかいしじこく): Thời điểm bắt đầu sớm nhất
• 工期 (こうき): Thời gian thi công',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R6-1/q62.png'
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 62);

-- No.63
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 63, '施工管理',
  '<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ～ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
・<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>を<ruby>組<rt>く</rt></ruby>み<ruby>立<rt>た</rt></ruby>てるときは，［イ］を<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>し，かつ，この［イ］により<ruby>組<rt>く</rt></ruby>み<ruby>立<rt>た</rt></ruby>てなければならない。
・<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，コンクリートの<ruby>打<rt>だ</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>するときは，［ロ］に，<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>を<ruby>点<rt>てん</rt></ruby><ruby>検<rt>けん</rt></ruby>しなければならない。
・<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>た</rt></ruby>て<ruby>等<rt>とう</rt></ruby>［ハ］は，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>，<ruby>要<rt>よう</rt></ruby><ruby>求<rt>きゅう</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>墜<rt>つい</rt></ruby><ruby>落<rt>らく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>器<rt>き</rt></ruby><ruby>具<rt>ぐ</rt></ruby>や<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>帽<rt>ぼう</rt></ruby>の<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>況<rt>きょう</rt></ruby>について<ruby>監<rt>かん</rt></ruby><ruby>視<rt>し</rt></ruby>しなければならない。
・<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>た</rt></ruby>て<ruby>等<rt>とう</rt></ruby>［ハ］は，<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>の<ruby>欠<rt>けっ</rt></ruby><ruby>点<rt>てん</rt></ruby>の<ruby>有<rt>う</rt></ruby><ruby>無<rt>む</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>するとともに，<ruby>器<rt>き</rt></ruby><ruby>具<rt>ぐ</rt></ruby>・<ruby>工<rt>こう</rt></ruby><ruby>具<rt>ぐ</rt></ruby>を<ruby>点<rt>てん</rt></ruby><ruby>検<rt>けん</rt></ruby>し［ニ］を<ruby>取<rt>と</rt></ruby>り<ruby>除<rt>のぞ</rt></ruby>かなければならない。',
  'Về quản lý an toàn hệ chống đỡ ván khuôn, theo Luật An toàn vệ sinh lao động, tổ hợp từ nào điền vào các ô ［イ］～［ニ］ trong đoạn văn dưới đây là phù hợp?
• Khi lắp dựng hệ chống đỡ ván khuôn, người sử dụng lao động phải lập ［イ］ và lắp dựng theo ［イ］ đó.
• Khi đổ bê tông, người sử dụng lao động phải kiểm tra hệ chống đỡ ván khuôn ［ロ］.
• ［ハ］ của công việc lắp dựng… hệ chống đỡ ván khuôn phải giám sát tình trạng sử dụng thiết bị chống rơi ngã và mũ bảo hộ trong khi làm việc.
• ［ハ］ phải xác nhận vật liệu có khuyết tật hay không, kiểm tra dụng cụ, đồ nghề và loại bỏ ［ニ］.',
  '[{"ja": "イ：<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>たて</rt></ruby><ruby>図<rt>ず</rt></ruby>　ロ：その<ruby>日<rt>ひ</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby>する<ruby>前<rt>まえ</rt></ruby>　ハ：<ruby>監<rt>かん</rt></ruby><ruby>視<rt>し</rt></ruby><ruby>員<rt>いん</rt></ruby>　ニ：<ruby>不<rt>ふ</rt></ruby><ruby>良<rt>りょう</rt></ruby><ruby>品<rt>ひん</rt></ruby>", "vi": "イ: Bản vẽ lắp dựng　ロ: trước khi bắt đầu công việc trong ngày đó　ハ: Người giám sát　ニ: hàng lỗi"}, {"ja": "イ：<ruby>仕<rt>し</rt></ruby><ruby>様<rt>よう</rt></ruby><ruby>書<rt>しょ</rt></ruby>　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>前<rt>ぜん</rt></ruby><ruby>日<rt>じつ</rt></ruby>まで　ハ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ニ：<ruby>浮<rt>う</rt></ruby>き<ruby>錆<rt>さび</rt></ruby>", "vi": "イ: Chỉ dẫn kỹ thuật　ロ: chậm nhất là ngày hôm trước　ハ: Chủ nhiệm thao tác　ニ: gỉ bong"}, {"ja": "イ：<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>たて</rt></ruby><ruby>図<rt>ず</rt></ruby>　ロ：その<ruby>日<rt>ひ</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby>する<ruby>前<rt>まえ</rt></ruby>　ハ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ニ：<ruby>不<rt>ふ</rt></ruby><ruby>良<rt>りょう</rt></ruby><ruby>品<rt>ひん</rt></ruby>", "vi": "イ: Bản vẽ lắp dựng　ロ: trước khi bắt đầu công việc trong ngày đó　ハ: Chủ nhiệm thao tác　ニ: hàng lỗi"}, {"ja": "イ：<ruby>仕<rt>し</rt></ruby><ruby>様<rt>よう</rt></ruby><ruby>書<rt>しょ</rt></ruby>　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>前<rt>ぜん</rt></ruby><ruby>日<rt>じつ</rt></ruby>まで　ハ：<ruby>監<rt>かん</rt></ruby><ruby>視<rt>し</rt></ruby><ruby>員<rt>いん</rt></ruby>　ニ：<ruby>浮<rt>う</rt></ruby>き<ruby>錆<rt>さび</rt></ruby>", "vi": "イ: Chỉ dẫn kỹ thuật　ロ: chậm nhất là ngày hôm trước　ハ: Người giám sát　ニ: gỉ bong"}]'::jsonb,
  2,
  'Đáp án (3) là tổ hợp đúng.
• イ = 組立図: phải lập bản vẽ lắp dựng và lắp theo bản vẽ đó.
• ロ = その日の作業を開始する前: kiểm tra trước khi bắt đầu công việc trong ngày đổ bê tông.
• ハ = 作業主任者: giám sát việc dùng đồ bảo hộ, kiểm tra vật liệu và dụng cụ là nhiệm vụ của chủ nhiệm thao tác.
• ニ = 不良品: loại bỏ hàng lỗi.
(3) Đúng: cả bốn từ đều khớp.
(1) Sai: ハ phải là 作業主任者, không phải 監視員.
(2) Sai: イ, ロ, ニ không đúng.
(4) Sai: cả イ, ロ, ハ, ニ đều không đúng.
Từ vựng:
• 型枠支保工 (かたわくしほこう): Hệ chống đỡ ván khuôn
• 組立図 (くみたてず): Bản vẽ lắp dựng
• 作業主任者 (さぎょうしゅにんしゃ): Chủ nhiệm thao tác
• 打設 (だせつ): Đổ bê tông
• 不良品 (ふりょうひん): Hàng lỗi',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 63);

-- No.64
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 64, '施工管理',
  '<ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby>クレーンを<ruby>用<rt>もち</rt></ruby>いた<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>において，<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>行<rt>おこな</rt></ruby>うべき<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ～ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，クレーン<ruby>等<rt>とう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>則<rt>そく</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
・<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>や<ruby>玉<rt>たま</rt></ruby><ruby>掛<rt>が</rt></ruby>け<ruby>者<rt>しゃ</rt></ruby>が，［イ］を<ruby>常<rt>じょう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>知<rt>し</rt></ruby>ることができるよう，<ruby>表<rt>ひょう</rt></ruby><ruby>示<rt>じ</rt></ruby>その<ruby>他<rt>た</rt></ruby>の<ruby>措<rt>そ</rt></ruby><ruby>置<rt>ち</rt></ruby>を<ruby>講<rt>こう</rt></ruby>じなければならない。
・<ruby>強<rt>きょう</rt></ruby><ruby>風<rt>ふう</rt></ruby>のため，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>について<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>が<ruby>予<rt>よ</rt></ruby><ruby>想<rt>そう</rt></ruby>されるときは，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を［ロ］しなければならない。
・<ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby>クレーンの<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，<ruby>一<rt>いっ</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>合<rt>あい</rt></ruby><ruby>図<rt>ず</rt></ruby>を<ruby>定<rt>さだ</rt></ruby>め，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>，［ハ］を<ruby>指<rt>し</rt></ruby><ruby>名<rt>めい</rt></ruby>しなければならない。
・<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>，<ruby>転<rt>てん</rt></ruby><ruby>倒<rt>とう</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するための<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>係<rt>かか</rt></ruby>る<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>指<rt>し</rt></ruby><ruby>揮<rt>き</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>統<rt>とう</rt></ruby>を<ruby>定<rt>さだ</rt></ruby>め，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby><ruby>前<rt>まえ</rt></ruby>に，［ニ］なければならない。',
  'Về công việc sử dụng cần trục di động, theo Quy tắc an toàn cần trục, tổ hợp từ nào điền vào các ô ［イ］～［ニ］ trong đoạn văn dưới đây là ĐÚNG?
• Phải treo biển chỉ dẫn hoặc có biện pháp khác để người lái và người móc cáp luôn biết được ［イ］.
• Khi dự báo có nguy hiểm do gió mạnh thì phải ［ロ］ công việc.
• Khi làm việc với cần trục di động phải quy định tín hiệu thống nhất và, về nguyên tắc, chỉ định ［ハ］.
• Phải quy định phương pháp làm việc, cách chống lật, bố trí người lao động và hệ thống chỉ huy, và trước khi bắt đầu phải ［ニ］.',
  '[{"ja": "イ：<ruby>定<rt>てい</rt></ruby><ruby>格<rt>かく</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>　ロ：<ruby>注<rt>ちゅう</rt></ruby><ruby>意<rt>い</rt></ruby>して<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>　ハ：<ruby>合<rt>あい</rt></ruby><ruby>図<rt>ず</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ニ：<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>届<rt>とど</rt></ruby>け", "vi": "イ: Tải trọng định mức　ロ: chú ý khi thực hiện　ハ: Người ra tín hiệu　ニ: nộp báo cho bên giao thầu"}, {"ja": "イ：<ruby>定<rt>てい</rt></ruby><ruby>格<rt>かく</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>　ロ：<ruby>中<rt>ちゅう</rt></ruby><ruby>止<rt>し</rt></ruby>　ハ：<ruby>合<rt>あい</rt></ruby><ruby>図<rt>ず</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ニ：<ruby>関<rt>かん</rt></ruby><ruby>係<rt>けい</rt></ruby><ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>周<rt>しゅう</rt></ruby><ruby>知<rt>ち</rt></ruby>させ", "vi": "イ: Tải trọng định mức　ロ: dừng　ハ: Người ra tín hiệu　ニ: phổ biến cho người lao động liên quan"}, {"ja": "イ：つり<ruby>荷<rt>に</rt></ruby>の<ruby>重<rt>じゅう</rt></ruby><ruby>心<rt>しん</rt></ruby>　ロ：<ruby>中<rt>ちゅう</rt></ruby><ruby>止<rt>し</rt></ruby>　ハ：<ruby>監<rt>かん</rt></ruby><ruby>視<rt>し</rt></ruby><ruby>員<rt>いん</rt></ruby>　ニ：<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>届<rt>とど</rt></ruby>け", "vi": "イ: Trọng tâm của vật nâng　ロ: dừng　ハ: Người giám sát　ニ: nộp báo cho bên giao thầu"}, {"ja": "イ：つり<ruby>荷<rt>に</rt></ruby>の<ruby>重<rt>じゅう</rt></ruby><ruby>心<rt>しん</rt></ruby>　ロ：<ruby>注<rt>ちゅう</rt></ruby><ruby>意<rt>い</rt></ruby>して<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>　ハ：<ruby>監<rt>かん</rt></ruby><ruby>視<rt>し</rt></ruby><ruby>員<rt>いん</rt></ruby>　ニ：<ruby>関<rt>かん</rt></ruby><ruby>係<rt>けい</rt></ruby><ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>周<rt>しゅう</rt></ruby><ruby>知<rt>ち</rt></ruby>させ", "vi": "イ: Trọng tâm của vật nâng　ロ: chú ý khi thực hiện　ハ: Người giám sát　ニ: phổ biến cho người lao động liên quan"}]'::jsonb,
  1,
  'Đáp án (2) là tổ hợp đúng.
• イ = 定格荷重: phải cho người lái và người móc cáp biết tải trọng định mức.
• ロ = 中止: gió mạnh có nguy hiểm thì dừng công việc.
• ハ = 合図者: chỉ định người ra tín hiệu.
• ニ = 関係労働者に周知させ: phổ biến cho người lao động liên quan.
(2) Đúng: cả bốn từ đều khớp.
(1) Sai: gió mạnh phải dừng, không phải vừa chú ý vừa làm; không phải nộp cho bên giao thầu.
(3) Sai: イ, ハ, ニ không đúng.
(4) Sai: イ, ロ, ハ không đúng.
Từ vựng:
• 移動式クレーン (いどうしきクレーン): Cần trục di động
• 定格荷重 (ていかくかじゅう): Tải trọng định mức
• 玉掛け (たまがけ): Móc cáp
• 合図者 (あいずしゃ): Người ra tín hiệu
• 周知 (しゅうち): Phổ biến cho mọi người biết',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 64);

-- No.65
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 65, '施工管理',
  '<ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby>データ（<ruby>整<rt>せい</rt></ruby><ruby>数<rt>すう</rt></ruby>）を<ruby>整<rt>せい</rt></ruby><ruby>理<rt>り</rt></ruby>した<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>のヒストグラムから<ruby>読<rt>よ</rt></ruby>み<ruby>取<rt>と</rt></ruby>れる<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①～④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもののみを<ruby>全<rt>すべ</rt></ruby>てあげている<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せ</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
① <ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby>されたデータの<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>値<rt>ち</rt></ruby>は，10である。
② <ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby>されたデータの<ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>値<rt>ち</rt></ruby>は，6である。
③ <ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby>されたデータの<ruby>範<rt>はん</rt></ruby><ruby>囲<rt>い</rt></ruby>は，6である。
④ <ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby>されたデータの<ruby>総<rt>そう</rt></ruby><ruby>数<rt>すう</rt></ruby>は，30である。',
  'Trong 4 mô tả ①–④ về những gì đọc được từ biểu đồ tần suất (histogram) trong hình dưới, lập từ số liệu đo (số nguyên), tổ hợp nào liệt kê ĐỦ và CHỈ các mô tả phù hợp?
① Giá trị lớn nhất của số liệu đo là 10.
② Giá trị trung bình của số liệu đo là 6.
③ Khoảng biến thiên của số liệu đo là 6.
④ Tổng số số liệu đo là 30.',
  '[{"ja": "①③", "vi": "①③"}, {"ja": "②④", "vi": "②④"}, {"ja": "①②③", "vi": "①②③"}, {"ja": "②③④", "vi": "②③④"}]'::jsonb,
  1,
  'Đáp án (2) là ②④.
Đọc biểu đồ: giá trị 4 có tần số 4; 5 có 6; 6 có 10; 7 có 6; 8 có 4.
① Sai: giá trị lớn nhất là 8; 10 là tần số cao nhất, không phải giá trị đo.
② Đúng: biểu đồ đối xứng quanh 6, trung bình = (4×4 + 5×6 + 6×10 + 7×6 + 8×4) ÷ 30 = 180 ÷ 30 = 6.
③ Sai: khoảng biến thiên = 8 − 4 = 4.
④ Đúng: 4 + 6 + 10 + 6 + 4 = 30.
(2) Đúng: gồm đúng ②④.
(1) Sai: ① và ③ đều sai.
(3) Sai: chứa ①, ③ và thiếu ④.
(4) Sai: chứa ③.
Từ vựng:
• ヒストグラム: Biểu đồ tần suất
• 度数 (どすう): Tần số
• 範囲 (はんい): Khoảng biến thiên
• 総数 (そうすう): Tổng số',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R6-1/q65.png'
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 65);

-- No.66
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 66, '施工管理',
  '<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めの<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①～④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもののみを<ruby>全<rt>すべ</rt></ruby>てあげている<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せ</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
① <ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>では，<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>に<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>な<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby>を<ruby>仕<rt>し</rt></ruby><ruby>様<rt>よう</rt></ruby><ruby>書<rt>しょ</rt></ruby>に<ruby>明<rt>めい</rt></ruby><ruby>示<rt>じ</rt></ruby>し，<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めの<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>任<rt>まか</rt></ruby>せる。
② <ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>では，<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>機<rt>き</rt></ruby><ruby>種<rt>しゅ</rt></ruby>や<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>回<rt>かい</rt></ruby><ruby>数<rt>すう</rt></ruby>，<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>し<ruby>厚<rt>あつ</rt></ruby>さ<ruby>等<rt>など</rt></ruby>を<ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby>する。
③ <ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めは，<ruby>土<rt>つち</rt></ruby>の<ruby>空<rt>くう</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>隙<rt>げき</rt></ruby>を<ruby>少<rt>すく</rt></ruby>なくすることにより<ruby>透<rt>とう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>上<rt>じょう</rt></ruby><ruby>昇<rt>しょう</rt></ruby>させるように<ruby>行<rt>おこな</rt></ruby>う。
④ ICT<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>での<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>生<rt>せい</rt></ruby><ruby>産<rt>さん</rt></ruby><ruby>性<rt>せい</rt></ruby>の<ruby>向<rt>こう</rt></ruby><ruby>上<rt>じょう</rt></ruby>や<ruby>働<rt>はたら</rt></ruby>き<ruby>方<rt>かた</rt></ruby><ruby>改<rt>かい</rt></ruby><ruby>革<rt>かく</rt></ruby>への<ruby>対<rt>たい</rt></ruby><ruby>応<rt>おう</rt></ruby>と<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>への<ruby>活<rt>かつ</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>等<rt>など</rt></ruby>が<ruby>期<rt>き</rt></ruby><ruby>待<rt>たい</rt></ruby>されている。',
  'Trong 4 mô tả ①–④ về quản lý chất lượng đầm nén đất đắp dưới đây, tổ hợp nào liệt kê ĐỦ và CHỈ các mô tả phù hợp?
① Trong phương thức quy định chất lượng, chất lượng cần có của đất đắp được ghi rõ trong chỉ dẫn kỹ thuật, còn phương pháp đầm nén giao cho nhà thầu.
② Trong phương thức quy định phương pháp thi công, quy định loại máy đầm, số lượt đầm, chiều dày rải vật liệu đắp…
③ Đầm nén đất đắp được thực hiện sao cho giảm lỗ rỗng khí trong đất để làm TĂNG tính thấm nước.
④ Thi công bằng máy xây dựng ICT được kỳ vọng nâng cao năng suất, đáp ứng cải cách cách làm việc và ứng dụng vào quản lý chất lượng.',
  '[{"ja": "①②", "vi": "①②"}, {"ja": "①③", "vi": "①③"}, {"ja": "①②④", "vi": "①②④"}, {"ja": "②③④", "vi": "②③④"}]'::jsonb,
  2,
  'Đáp án (3) là ①②④.
① Đúng: 品質規定方式 quy định chất lượng đạt được, nhà thầu chọn phương pháp.
② Đúng: 工法規定方式 quy định máy đầm, số lượt, chiều dày rải.
③ Sai: đầm nén giảm lỗ rỗng khí để làm GIẢM tính thấm, tăng cường độ và ổn định.
④ Đúng: thi công ICT giúp tăng năng suất và quản lý chất lượng.
(3) Đúng: gồm đủ ①②④.
(1) Sai: thiếu ④.
(2) Sai: chứa ③, thiếu ②④.
(4) Sai: chứa ③, thiếu ①.
Từ vựng:
• 締固め (しめかため): Đầm nén
• 盛土 (もりど): Đất đắp
• 敷均し厚さ (しきならしあつさ): Chiều dày rải
• 透水性 (とうすいせい): Tính thấm nước
• 空気間隙 (くうきかんげき): Lỗ rỗng khí',
  NULL
from public.exams e
where e.year_label = 'R6-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 66);

-- Chuẩn hoá xuống dòng CRLF → LF cho đề R6-1
update public.questions q set
  question_ja = replace(q.question_ja, chr(13), ''),
  question_vi = replace(q.question_vi, chr(13), ''),
  explanation_vi = replace(q.explanation_vi, chr(13), ''),
  options = (select jsonb_agg(jsonb_build_object('ja', replace(o->>'ja', chr(13), ''),
                                                 'vi', replace(o->>'vi', chr(13), '')) order by i)
             from jsonb_array_elements(q.options) with ordinality t(o, i))
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and jsonb_typeof(q.options) = 'array';

commit;

-- Kiểm tra:
-- select question_number, category, correct_answer, image_url from public.questions
--  where exam_id = (select id from public.exams where year_label = 'R6-1') order by question_number;
