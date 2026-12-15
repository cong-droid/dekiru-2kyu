-- =====================================================================
-- Dekiru 2kyu — 令和6年度 後期 (Reiwa 6 - Kỳ sau) · R6-2 · No.1 ～ No.66
-- Nguồn: 2q-doboku-r6-koki-mondai.pdf + 2q-doboku-r6-koki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.1→1, No.2→3, No.3→3, No.4→4, No.5→1, No.6→3, No.7→2, No.8→3, No.9→1, No.10→2, No.11→2, No.12→4, No.13→2, No.14→4, No.15→4, No.16→1, No.17→4, No.18→4, No.19→3, No.20→1, No.21→3, No.22→2, No.23→4, No.24→2, No.25→3, No.26→1, No.27→2, No.28→2, No.29→3, No.30→2, No.31→3, No.32→2, No.33→2, No.34→4, No.35→1, No.36→4, No.37→1, No.38→2, No.39→2, No.40→1, No.41→3, No.42→4, No.43→2, No.44→3, No.45→1, No.46→2, No.47→4, No.48→3, No.49→3, No.50→1, No.51→1, No.52→2, No.53→4, No.54→3, No.55→4, No.56→1, No.57→2, No.58→1, No.59→1, No.60→3, No.61→3, No.62→4, No.63→1, No.64→4, No.65→4, No.66→3
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn. Không đụng đề khác.
-- INSERT: đề chỉ tạo nếu chưa có; câu chỉ thêm nếu (exam_id, question_number) chưa tồn tại.
-- Ảnh: No.1, No.2, No.3, No.4, No.5, No.22, No.30, No.48, No.50, No.62, No.65 → cần upload (extract_figures.py --exam R6-2 --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select '令和6年度 後期 (Reiwa 6 - Kỳ sau)', 'R6-2', '2kyu', '1次', 66, 130, true, 6
where not exists (select 1 from public.exams where year_label = 'R6-2');

-- No.1
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 1, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>土<rt>つち</rt></ruby>の<ruby>構<rt>こう</rt></ruby><ruby>成<rt>せい</rt></ruby>を<ruby>表<rt>あらわ</rt></ruby>した<ruby>模<rt>も</rt></ruby><ruby>式<rt>しき</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>号<rt>ごう</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いて，「<ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby> $w$」を<ruby>求<rt>もと</rt></ruby>める<ruby>次<rt>つぎ</rt></ruby>の<ruby>式<rt>しき</rt></ruby>のうち，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  'Dùng các ký hiệu trong sơ đồ mô hình cấu tạo của đất ở hình dưới, công thức nào sau đây ĐÚNG để tính "độ ẩm $w$" (含水比)?',
  '[{"ja": "$w = \\frac{m_w}{m_s} \\times 100$", "vi": "$w = \\frac{m_w}{m_s} \\times 100$ (khối lượng nước / khối lượng hạt đất)"}, {"ja": "$w = \\frac{m_w}{V_s} \\times 100$", "vi": "$w = \\frac{m_w}{V_s} \\times 100$ (khối lượng nước / thể tích hạt đất)"}, {"ja": "$w = \\frac{V_w}{V} \\times 100$", "vi": "$w = \\frac{V_w}{V} \\times 100$ (thể tích nước / thể tích tổng)"}, {"ja": "$w = \\frac{V_w}{V_s} \\times 100$", "vi": "$w = \\frac{V_w}{V_s} \\times 100$ (thể tích nước / thể tích hạt đất)"}]'::jsonb,
  0,
  'Đáp án (1) là công thức đúng.
(1) Đúng: độ ẩm (含水比) là tỉ số giữa khối lượng nước $m_w$ và khối lượng hạt đất khô $m_s$, tính theo %: $w = \frac{m_w}{m_s} \times 100$ (%). Mẫu số là khối lượng hạt đất chứ không phải khối lượng tổng $m$.
(2) Sai: chia khối lượng cho thể tích ($m_w / V_s$) cho ra một đại lượng có đơn vị g/cm³, không phải độ ẩm.
(3) Sai: $\frac{V_w}{V} \times 100$ là tỉ lệ thể tích nước so với tổng thể tích (体積含水率), không phải 含水比.
(4) Sai: độ ẩm được định nghĩa theo khối lượng, không theo thể tích. (Lưu ý: $\frac{V_v}{V_s}$ là hệ số rỗng $e$, $\frac{V_w}{V_v} \times 100$ là độ bão hoà $S_r$.)
Từ vựng:
• 含水比 (がんすいひ): Độ ẩm (tính theo khối lượng)
• 土粒子 (どりゅうし): Hạt đất
• 質量 (しつりょう): Khối lượng
• 体積 (たいせき): Thể tích
• 模式図 (もしきず): Sơ đồ mô hình',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R6-2/q01.png'
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 1);

-- No.2
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 2, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>土<rt>ど</rt></ruby><ruby>粒<rt>りゅう</rt></ruby><ruby>子<rt>し</rt></ruby>の<ruby>粒<rt>りゅう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>分<rt>ぶん</rt></ruby>イ〜ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Tổ hợp từ ngữ nào sau đây THÍCH HỢP để điền vào các ô (イ)～(ニ) trong bảng phân loại cỡ hạt đất ở hình dưới?',
  '[{"ja": "イ：<ruby>粘<rt>ねん</rt></ruby><ruby>土<rt>ど</rt></ruby>　ロ：シルト　ハ：<ruby>礫<rt>れき</rt></ruby>　ニ：<ruby>砂<rt>すな</rt></ruby>", "vi": "(イ) Sét　(ロ) Bụi (bột)　(ハ) Sỏi　(ニ) Cát"}, {"ja": "イ：シルト　ロ：<ruby>粘<rt>ねん</rt></ruby><ruby>土<rt>ど</rt></ruby>　ハ：<ruby>砂<rt>すな</rt></ruby>　ニ：<ruby>礫<rt>れき</rt></ruby>", "vi": "(イ) Bụi (bột)　(ロ) Sét　(ハ) Cát　(ニ) Sỏi"}, {"ja": "イ：<ruby>粘<rt>ねん</rt></ruby><ruby>土<rt>ど</rt></ruby>　ロ：シルト　ハ：<ruby>砂<rt>すな</rt></ruby>　ニ：<ruby>礫<rt>れき</rt></ruby>", "vi": "(イ) Sét　(ロ) Bụi (bột)　(ハ) Cát　(ニ) Sỏi"}, {"ja": "イ：シルト　ロ：<ruby>粘<rt>ねん</rt></ruby><ruby>土<rt>ど</rt></ruby>　ハ：<ruby>礫<rt>れき</rt></ruby>　ニ：<ruby>砂<rt>すな</rt></ruby>", "vi": "(イ) Bụi (bột)　(ロ) Sét　(ハ) Sỏi　(ニ) Cát"}]'::jsonb,
  2,
  'Đáp án (3) là tổ hợp đúng.
Phân loại cỡ hạt đất (土粒子の粒度区分) theo đường kính hạt, từ nhỏ đến lớn:
• (イ) dưới 0.005 mm: 粘土 (sét)
• (ロ) 0.005～0.075 mm: シルト (bụi)
• (ハ) 0.075～2 mm: 砂 (cát)
• (ニ) 2～75 mm: 礫 (sỏi)
• trên 75 mm: 石 (đá)
(1) Sai: đảo vị trí cát và sỏi — sỏi phải lớn hơn cát.
(2), (4) Sai: sét nhỏ hơn bụi nên sét phải ở ô (イ), bụi ở ô (ロ). Ghi nhớ: 0.075 mm là ranh giới giữa hạt mịn (sét, bụi) và hạt thô (cát, sỏi).
Từ vựng:
• 粒度区分 (りゅうどくぶん): Phân loại cỡ hạt
• 粒径 (りゅうけい): Đường kính hạt
• 粘土 (ねんど): Đất sét
• 礫 (れき): Sỏi
• 砂 (すな): Cát',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R6-2/q02.png'
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 2);

-- No.3
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 3, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>単<rt>たん</rt></ruby><ruby>純<rt>じゅん</rt></ruby><ruby>梁<rt>ばり</rt></ruby>に<ruby>集<rt>しゅう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby> $P$ が<ruby>作<rt>さ</rt></ruby><ruby>用<rt>よう</rt></ruby>した<ruby>時<rt>とき</rt></ruby>に<ruby>生<rt>しょう</rt></ruby>じる<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby>の<ruby>曲<rt>ま</rt></ruby>げモーメント<ruby>値<rt>ち</rt></ruby> $M$ を<ruby>求<rt>もと</rt></ruby>める<ruby>次<rt>つぎ</rt></ruby>の<ruby>式<rt>しき</rt></ruby>のうち，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。ただし，<ruby>梁<rt>はり</rt></ruby>の<ruby>自<rt>じ</rt></ruby><ruby>重<rt>じゅう</rt></ruby>は<ruby>考<rt>こう</rt></ruby><ruby>慮<rt>りょ</rt></ruby>しないものとする。',
  'Khi tải trọng tập trung $P$ tác dụng lên dầm đơn giản như hình dưới, công thức nào sau đây ĐÚNG để tính mô men uốn lớn nhất $M$ phát sinh trong dầm? Biết rằng không xét trọng lượng bản thân của dầm.',
  '[{"ja": "$M = PL$", "vi": "$M = PL$"}, {"ja": "$M = \\frac{PL}{2}$", "vi": "$M = \\frac{PL}{2}$"}, {"ja": "$M = \\frac{PL}{4}$", "vi": "$M = \\frac{PL}{4}$"}, {"ja": "$M = \\frac{PL}{8}$", "vi": "$M = \\frac{PL}{8}$"}]'::jsonb,
  2,
  'Đáp án (3) là công thức đúng.
(3) Đúng: tải $P$ đặt ở giữa nhịp nên hai phản lực gối bằng nhau: $R_A = R_B = \frac{P}{2}$. Mô men uốn lớn nhất ở ngay điểm đặt tải (giữa nhịp): $M = R_A \times \frac{L}{2} = \frac{P}{2} \times \frac{L}{2} = \frac{PL}{4}$.
(1) Sai: $PL$ là mô men ở ngàm của dầm công-xôn dài $L$ chịu tải $P$ ở đầu tự do.
(2) Sai: $\frac{PL}{2}$ gấp đôi giá trị đúng.
(4) Sai: $\frac{PL}{8}$ không phải kết quả của tải tập trung giữa nhịp (dầm đơn giản chịu tải phân bố đều $w$ có $M_{max} = \frac{wL^2}{8}$).
Từ vựng:
• 単純梁 (たんじゅんばり): Dầm đơn giản
• 集中荷重 (しゅうちゅうかじゅう): Tải trọng tập trung
• 曲げモーメント (まげモーメント): Mô men uốn
• 自重 (じじゅう): Trọng lượng bản thân
• 反力 (はんりょく): Phản lực',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R6-2/q03.png'
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 3);

-- No.4
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 4, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>逆<rt>ぎゃく</rt></ruby>T <ruby>型<rt>がた</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>図<rt>ず</rt></ruby><ruby>形<rt>けい</rt></ruby>の<ruby>図<rt>ず</rt></ruby><ruby>心<rt>しん</rt></ruby> $G$ について，X <ruby>軸<rt>じく</rt></ruby>からの<ruby>高<rt>たか</rt></ruby>さ $h$ を<ruby>求<rt>もと</rt></ruby>める<ruby>次<rt>つぎ</rt></ruby>の<ruby>式<rt>しき</rt></ruby>のうち，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。ただし，<ruby>図<rt>ず</rt></ruby><ruby>形<rt>けい</rt></ruby>の<ruby>密<rt>みつ</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>厚<rt>あつ</rt></ruby>さは<ruby>均<rt>きん</rt></ruby><ruby>一<rt>いつ</rt></ruby>なものとする。また，<ruby>図<rt>ず</rt></ruby><ruby>形<rt>けい</rt></ruby>はイメージである。',
  'Đối với trọng tâm $G$ của hình tiết diện chữ T ngược ở hình dưới, công thức nào sau đây ĐÚNG để tính chiều cao $h$ tính từ trục X? Biết rằng khối lượng riêng và độ dày của hình là đồng đều; hình vẽ chỉ mang tính minh hoạ.',
  '[{"ja": "$h = \\frac{3a}{2}$", "vi": "$h = \\frac{3a}{2}$"}, {"ja": "$h = 2a$", "vi": "$h = 2a$"}, {"ja": "$h = \\frac{5a}{2}$", "vi": "$h = \\frac{5a}{2}$"}, {"ja": "$h = 3a$", "vi": "$h = 3a$"}]'::jsonb,
  3,
  'Đáp án (4) là công thức đúng.
Chia hình thành 2 hình chữ nhật (đáy hình cách trục X một khoảng $a$):
• Phần dưới: rộng $4a$, cao $2a$ → diện tích $A_1 = 8a^2$, trọng tâm cách trục X: $y_1 = a + a = 2a$.
• Phần trên: rộng $a$, cao $4a$ → diện tích $A_2 = 4a^2$, trọng tâm cách trục X: $y_2 = a + 2a + 2a = 5a$.
(4) Đúng: $h = \frac{A_1 y_1 + A_2 y_2}{A_1 + A_2} = \frac{8a^2 \times 2a + 4a^2 \times 5a}{12a^2} = \frac{36a^3}{12a^2} = 3a$.
(1), (2), (3) Sai: các giá trị này hoặc quên khoảng cách $a$ từ trục X tới đáy hình, hoặc không lấy trung bình có trọng số theo diện tích (ví dụ $2a$ chỉ là trọng tâm của riêng phần dưới).
Từ vựng:
• 図心 (ずしん): Trọng tâm hình phẳng
• 断面 (だんめん): Tiết diện, mặt cắt
• 逆T型 (ぎゃくティーがた): Hình chữ T ngược
• 軸 (じく): Trục
• 均一 (きんいつ): Đồng đều',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R6-2/q04.png'
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 4);

-- No.5
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 5, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>完<rt>かん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>体<rt>たい</rt></ruby>におけるベルヌーイの<ruby>定<rt>てい</rt></ruby><ruby>理<rt>り</rt></ruby>において，<ruby>水<rt>すい</rt></ruby><ruby>頭<rt>とう</rt></ruby><ruby>名<rt>めい</rt></ruby>の<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。ただし，<ruby>水<rt>みず</rt></ruby>の<ruby>密<rt>みつ</rt></ruby><ruby>度<rt>ど</rt></ruby>は $\rho$，<ruby>重<rt>じゅう</rt></ruby><ruby>力<rt>りょく</rt></ruby>の<ruby>加<rt>か</rt></ruby><ruby>速<rt>そく</rt></ruby><ruby>度<rt>ど</rt></ruby>は $g$，<ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>①，②における<ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>速<rt>そく</rt></ruby>は$v_{1}$，$v_{2}$，<ruby>圧<rt>あつ</rt></ruby><ruby>力<rt>りょく</rt></ruby>の<ruby>強<rt>つよ</rt></ruby>さは$p_{1}$，$p_{2}$とし，<ruby>一<rt>ひと</rt></ruby>つの<ruby>水<rt>すい</rt></ruby><ruby>平<rt>へい</rt></ruby><ruby>面<rt>めん</rt></ruby>を<ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby>にとって<ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>①，②の<ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>面<rt>めん</rt></ruby>から<ruby>流<rt>なが</rt></ruby>れの<ruby>中<rt>ちゅう</rt></ruby><ruby>心<rt>しん</rt></ruby>までの<ruby>高<rt>たか</rt></ruby>さを$z_{1}$，$z_{2}$とする。',
  'Theo định lý Bernoulli cho chất lỏng lý tưởng ở hình dưới, tổ hợp tên cột nước nào sau đây THÍCH HỢP cho các ô (イ), (ロ), (ハ)? Cho khối lượng riêng của nước là $\rho$, gia tốc trọng trường là $g$, vận tốc trung bình tại mặt cắt ①, ② là $v_{1}$, $v_{2}$, áp suất là $p_{1}$, $p_{2}$; lấy một mặt phẳng nằm ngang làm mặt chuẩn, chiều cao từ mặt chuẩn đến tâm dòng chảy tại mặt cắt ①, ② là $z_{1}$, $z_{2}$.',
  '[{"ja": "イ：<ruby>速<rt>そく</rt></ruby><ruby>度<rt>ど</rt></ruby>　ロ：<ruby>圧<rt>あつ</rt></ruby><ruby>力<rt>りょく</rt></ruby>　ハ：<ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>", "vi": "(イ) Vận tốc　(ロ) Áp lực　(ハ) Vị trí"}, {"ja": "イ：<ruby>圧<rt>あつ</rt></ruby><ruby>力<rt>りょく</rt></ruby>　ロ：<ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>　ハ：<ruby>速<rt>そく</rt></ruby><ruby>度<rt>ど</rt></ruby>", "vi": "(イ) Áp lực　(ロ) Vị trí　(ハ) Vận tốc"}, {"ja": "イ：<ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>　ロ：<ruby>速<rt>そく</rt></ruby><ruby>度<rt>ど</rt></ruby>　ハ：<ruby>圧<rt>あつ</rt></ruby><ruby>力<rt>りょく</rt></ruby>", "vi": "(イ) Vị trí　(ロ) Vận tốc　(ハ) Áp lực"}, {"ja": "イ：<ruby>速<rt>そく</rt></ruby><ruby>度<rt>ど</rt></ruby>　ロ：<ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>　ハ：<ruby>圧<rt>あつ</rt></ruby><ruby>力<rt>りょく</rt></ruby>", "vi": "(イ) Vận tốc　(ロ) Vị trí　(ハ) Áp lực"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp đúng.
Định lý Bernoulli: $\frac{v^2}{2g} + \frac{p}{\rho g} + z = H_e$ (cột nước toàn phần 全水頭, không đổi dọc dòng chảy của chất lỏng lý tưởng).
• (イ) $\frac{v_1^2}{2g}$: 速度水頭 — cột nước vận tốc (động năng).
• (ロ) $\frac{p_1}{\rho g}$: 圧力水頭 — cột nước áp lực (mực nước dâng trong ống đo áp).
• (ハ) $z_1$: 位置水頭 — cột nước vị trí (độ cao so với mặt chuẩn).
(2), (3), (4) Sai: gán sai tên cho các số hạng. Mẹo nhớ: số hạng có $v$ là vận tốc, có $p$ là áp lực, $z$ là vị trí.
Từ vựng:
• 水頭 (すいとう): Cột nước
• 完全流体 (かんぜんりゅうたい): Chất lỏng lý tưởng
• 定理 (ていり): Định lý
• 基準面 (きじゅんめん): Mặt chuẩn
• 全水頭 (ぜんすいとう): Cột nước toàn phần',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R6-2/q05.png'
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 5);

-- No.6
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 6, '土木一般',
  '<ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の「<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>」と「<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>」に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。
［<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>］［<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>］',
  'Về tổ hợp giữa "loại công việc" và "máy sử dụng" trong công tác đất dưới đây, tổ hợp nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>し・<ruby>整<rt>せい</rt></ruby><ruby>地<rt>ち</rt></ruby>　…　モーターグレーダ", "vi": "San rải · san phẳng mặt bằng … Máy san tự hành (motor grader)"}, {"ja": "<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>・<ruby>積<rt>つみ</rt></ruby><ruby>込<rt>こ</rt></ruby>み　…　クラムシェル", "vi": "Đào · xúc lên xe … Gầu ngoạm (clamshell)"}, {"ja": "<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め　…　ドラグライン", "vi": "Đầm nén … Gầu dây (dragline)"}, {"ja": "<ruby>伐<rt>ばっ</rt></ruby><ruby>開<rt>かい</rt></ruby>・<ruby>除<rt>じょ</rt></ruby><ruby>根<rt>こん</rt></ruby>　…　レーキドーザ", "vi": "Phát quang · nhổ gốc … Máy ủi răng cào (rake dozer)"}]'::jsonb,
  2,
  'Đáp án (3) là tổ hợp không thích hợp.
(3) Sai: ドラグライン (gầu dây) là máy đào, dùng để đào đất ở vị trí thấp hơn chỗ máy đứng, đào lòng sông, đất yếu, khai thác cát sỏi — không dùng để đầm nén. Đầm nén dùng các loại lu: lu bánh thép (ロードローラ), lu bánh lốp (タイヤローラ), lu rung (振動ローラ), lu chân cừu (タンピングローラ)…
(1) Đúng: モーターグレーダ dùng san rải, san phẳng mặt bằng, sửa mái, bảo dưỡng đường.
(2) Đúng: クラムシェル dùng đào hố sâu, đào móng giếng, xúc đất lên xe.
(4) Đúng: レーキドーザ (máy ủi lắp lưỡi răng cào) dùng phát quang, nhổ gốc cây, dọn rễ.
Từ vựng:
• 敷均し (しきならし): San rải
• 締固め (しめかため): Đầm nén
• 伐開除根 (ばっかいじょこん): Phát quang, nhổ gốc
• 掘削 (くっさく): Đào
• 積込み (つみこみ): Xúc lên xe',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 6);

-- No.7
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 7, '土木一般',
  '<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>工<rt>こう</rt></ruby>の「<ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>」と「<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>」に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。
［<ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>］［<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>］',
  'Về tổ hợp giữa "loại công trình" và "mục đích" của công tác bảo vệ mái dốc dưới đây, tổ hợp nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>種<rt>しゅ</rt></ruby><ruby>子<rt>し</rt></ruby><ruby>吹<rt>ふき</rt></ruby><ruby>付<rt>つけ</rt></ruby><ruby>工<rt>こう</rt></ruby>　…　<ruby>雨<rt>う</rt></ruby><ruby>水<rt>すい</rt></ruby>による<ruby>浸<rt>しん</rt></ruby><ruby>食<rt>しょく</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Phun hạt giống … Chống xói mòn do nước mưa"}, {"ja": "<ruby>張<rt>はり</rt></ruby><ruby>芝<rt>しば</rt></ruby><ruby>工<rt>こう</rt></ruby>　…　すべり<ruby>土<rt>ど</rt></ruby><ruby>塊<rt>かい</rt></ruby>の<ruby>崩<rt>ほう</rt></ruby><ruby>壊<rt>かい</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Trải thảm cỏ … Chống sụp đổ khối đất trượt"}, {"ja": "モルタル<ruby>吹<rt>ふき</rt></ruby><ruby>付<rt>つけ</rt></ruby><ruby>工<rt>こう</rt></ruby>　…　<ruby>表<rt>ひょう</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>の<ruby>浸<rt>しん</rt></ruby><ruby>透<rt>とう</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Phun vữa … Chống nước mặt thấm vào"}, {"ja": "ブロック<ruby>積<rt>づみ</rt></ruby><ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby><ruby>工<rt>こう</rt></ruby>　…　<ruby>土<rt>ど</rt></ruby><ruby>圧<rt>あつ</rt></ruby>に<ruby>対<rt>たい</rt></ruby><ruby>抗<rt>こう</rt></ruby>して<ruby>崩<rt>ほう</rt></ruby><ruby>壊<rt>かい</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Tường chắn xếp khối … Chống lại áp lực đất, chống sụp đổ"}]'::jsonb,
  1,
  'Đáp án (2) là tổ hợp không thích hợp.
(2) Sai: 張芝工 (trải thảm cỏ) là công trình bảo vệ bằng thực vật, mục đích chống xói mòn mặt mái dốc do mưa, chống phong hoá, giảm sạt lở do đóng băng; nó không có sức chống lại khối đất trượt. Chống sụp đổ khối đất trượt phải dùng công trình kết cấu như neo đất (グラウンドアンカー工), cọc chống trượt (杭工), khung bê tông có neo…
(1) Đúng: 種子吹付工 phun hỗn hợp hạt giống, phân bón, chất giữ ẩm lên mái để phủ xanh, chống xói mòn do nước mưa.
(3) Đúng: モルタル吹付工 phủ kín mặt mái bằng vữa, ngăn nước mặt thấm vào và chống phong hoá ở mái đá dễ phong hoá.
(4) Đúng: ブロック積擁壁工 là tường chắn chịu áp lực đất, ngăn sụp đổ mái dốc.
Từ vựng:
• 法面保護工 (のりめんほごこう): Công trình bảo vệ mái dốc
• 張芝工 (はりしばこう): Trải thảm cỏ
• 浸食防止 (しんしょくぼうし): Chống xói mòn
• 表流水 (ひょうりゅうすい): Nước chảy trên mặt
• 土圧 (どあつ): Áp lực đất',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 7);

-- No.8
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 8, '土木一般',
  '<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>として<ruby>望<rt>のぞ</rt></ruby>ましい<ruby>条<rt>じょう</rt></ruby><ruby>件<rt>けん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Về các điều kiện mong muốn của vật liệu đắp nền (đất đắp) dưới đây, mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>粒<rt>りゅう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>配<rt>はい</rt></ruby><ruby>合<rt>ごう</rt></ruby>が<ruby>良<rt>よ</rt></ruby>く，<ruby>有<rt>ゆう</rt></ruby><ruby>害<rt>がい</rt></ruby>な<ruby>変<rt>へん</rt></ruby><ruby>形<rt>けい</rt></ruby>を<ruby>生<rt>しょう</rt></ruby>じさせないこと。", "vi": "Thành phần cấp phối hạt tốt, không gây ra biến dạng có hại."}, {"ja": "<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>しが<ruby>容<rt>よう</rt></ruby><ruby>易<rt>い</rt></ruby>で，<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>後<rt>ご</rt></ruby>のせん<ruby>断<rt>だん</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>が<ruby>高<rt>たか</rt></ruby>いこと。", "vi": "Dễ san rải, cường độ chống cắt sau khi đầm nén cao."}, {"ja": "<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>後<rt>ご</rt></ruby>の<ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きく，<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>保<rt>たも</rt></ruby>てること。", "vi": "Tính nén lún sau khi đầm nén lớn, giữ được ổn định của nền đắp."}, {"ja": "<ruby>雨<rt>う</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>浸<rt>しん</rt></ruby><ruby>食<rt>しょく</rt></ruby>に<ruby>強<rt>つよ</rt></ruby>く，<ruby>吸<rt>きゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>による<ruby>膨<rt>ぼう</rt></ruby><ruby>潤<rt>じゅん</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>低<rt>ひく</rt></ruby>いこと。", "vi": "Chịu được xói mòn do nước mưa…, tính trương nở do hút nước thấp."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả không thích hợp.
(3) Sai: vật liệu đắp tốt phải có tính nén lún (圧縮性) sau khi đầm NHỎ. Nếu tính nén lún lớn, nền đắp sẽ lún nhiều sau khi thi công, gây biến dạng mặt đường và mất ổn định.
(1) Đúng: đất có cấp phối tốt (hạt to nhỏ xen kẽ) dễ đầm chặt, ít biến dạng có hại.
(2) Đúng: dễ thi công (dễ san rải, đầm) và có cường độ chống cắt cao sau khi đầm là điều kiện cơ bản.
(4) Đúng: chống xói mòn tốt và ít trương nở khi hút nước giúp nền đắp bền và ổn định.
Từ vựng:
• 盛土材料 (もりどざいりょう): Vật liệu đắp nền
• 粒度配合 (りゅうどはいごう): Cấp phối hạt
• せん断強度 (せんだんきょうど): Cường độ chống cắt
• 圧縮性 (あっしゅくせい): Tính nén lún
• 膨潤性 (ぼうじゅんせい): Tính trương nở',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 8);

-- No.9
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 9, '土木一般',
  '<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>における<ruby>次<rt>つぎ</rt></ruby>の<ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>のうち，<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>するもの</strong>はどれか。',
  'Trong các biện pháp xử lý nền đất yếu dưới đây, biện pháp nào THUỘC nhóm phương pháp đầm chặt (締固め工法)?',
  '[{"ja": "バイブロフローテーション<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp rung nước (vibroflotation)"}, {"ja": "<ruby>石<rt>せっ</rt></ruby><ruby>灰<rt>かい</rt></ruby>パイル<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp cọc vôi"}, {"ja": "サンドドレーン<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp giếng cát (sand drain)"}, {"ja": "<ruby>押<rt>おさ</rt></ruby>え<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp đắp phản áp"}]'::jsonb,
  0,
  'Đáp án (1) là phương pháp đầm chặt.
(1) Đúng: バイブロフローテーション工法 đưa thiết bị rung kèm phun nước vào nền cát rời, vừa rung vừa bổ sung cát/sỏi để làm chặt nền — thuộc nhóm 締固め工法 (cùng nhóm với cọc cát đầm chặt サンドコンパクションパイル).
(2) Sai: 石灰パイル工法 dùng cọc vôi sống hút nước và phản ứng hoá học để gia cố đất — thuộc nhóm 固結工法 (gia cố/đông kết).
(3) Sai: サンドドレーン工法 tạo đường thoát nước thẳng đứng bằng cát để đẩy nhanh cố kết — thuộc nhóm 圧密・排水工法 (バーチカルドレーン).
(4) Sai: 押え盛土工法 đắp thêm khối đất ở chân nền đắp để tăng sức chống trượt — thuộc nhóm 押え盛土工法 (chống trượt), không phải đầm chặt.
Từ vựng:
• 軟弱地盤 (なんじゃくじばん): Nền đất yếu
• 対策工法 (たいさくこうほう): Biện pháp xử lý
• 締固め工法 (しめかためこうほう): Phương pháp đầm chặt
• 石灰 (せっかい): Vôi
• 押え盛土 (おさえもりど): Đắp phản áp',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 9);

-- No.10
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 10, '土木一般',
  'コンクリートに<ruby>用<rt>もち</rt></ruby>いられる<ruby>混<rt>こん</rt></ruby><ruby>和<rt>わ</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Về các loại phụ gia dùng cho bê tông dưới đây, mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>減<rt>げん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>剤<rt>ざい</rt></ruby>は，<ruby>単<rt>たん</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>量<rt>りょう</rt></ruby>を<ruby>増<rt>ふ</rt></ruby>やさずにコンクリートの<ruby>流<rt>りゅう</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>高<rt>たか</rt></ruby>める。", "vi": "Phụ gia giảm nước làm tăng tính lưu động của bê tông mà không cần tăng lượng nước đơn vị."}, {"ja": "<ruby>高<rt>こう</rt></ruby><ruby>炉<rt>ろ</rt></ruby>スラグ<ruby>微<rt>び</rt></ruby><ruby>粉<rt>ふん</rt></ruby><ruby>末<rt>まつ</rt></ruby>は，コンクリートの<ruby>収<rt>しゅう</rt></ruby><ruby>縮<rt>しゅく</rt></ruby>によるひび<ruby>割<rt>わ</rt></ruby>れの<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby>を<ruby>抑<rt>よく</rt></ruby><ruby>制<rt>せい</rt></ruby>できる。", "vi": "Bột xỉ lò cao mịn có thể hạn chế phát sinh vết nứt do co ngót của bê tông."}, {"ja": "フライアッシュを<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>したコンクリートは，コンクリートの<ruby>発<rt>はつ</rt></ruby><ruby>熱<rt>ねつ</rt></ruby>や<ruby>耐<rt>たい</rt></ruby><ruby>久<rt>きゅう</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>改<rt>かい</rt></ruby><ruby>善<rt>ぜん</rt></ruby>できる。", "vi": "Bê tông dùng tro bay có thể cải thiện sự toả nhiệt và độ bền lâu của bê tông."}, {"ja": "AE <ruby>剤<rt>ざい</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>したコンクリートは，コンクリートの<ruby>耐<rt>たい</rt></ruby><ruby>凍<rt>とう</rt></ruby><ruby>害<rt>がい</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>向<rt>こう</rt></ruby><ruby>上<rt>じょう</rt></ruby>する。", "vi": "Bê tông dùng phụ gia cuốn khí AE có khả năng chống phá hoại do đóng băng tốt hơn."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không thích hợp.
(2) Sai: 高炉スラグ微粉末 (bột xỉ lò cao) giúp tăng cường độ dài hạn, tăng tính chống thấm, chống ăn mòn hoá học và hạn chế phản ứng kiềm–cốt liệu; nhưng nó không hạn chế được nứt do co ngót — ngược lại, dùng tỉ lệ thay thế lớn thì co ngót tự sinh có xu hướng tăng. Vật liệu dùng để hạn chế nứt co ngót là phụ gia nở (膨張材).
(1) Đúng: 減水剤 phân tán hạt xi măng, nên cùng lượng nước đơn vị thì bê tông lưu động hơn (hoặc cùng độ sụt thì giảm được nước).
(3) Đúng: フライアッシュ (tro bay) làm giảm nhiệt thuỷ hoá, cải thiện tính công tác, cường độ dài hạn, tính chống thấm và độ bền lâu.
(4) Đúng: AE剤 tạo các bọt khí siêu nhỏ phân bố đều, làm giảm áp lực khi nước đóng băng nên tăng khả năng chống đóng băng – tan băng (耐凍害性).
Từ vựng:
• 混和材料 (こんわざいりょう): Phụ gia (vật liệu trộn thêm)
• 減水剤 (げんすいざい): Phụ gia giảm nước
• 高炉スラグ微粉末 (こうろスラグびふんまつ): Bột xỉ lò cao mịn
• 単位水量 (たんいすいりょう): Lượng nước đơn vị
• 耐凍害性 (たいとうがいせい): Khả năng chống phá hoại do đóng băng',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 10);

-- No.11
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 11, '土木一般',
  'コンクリートのスランプ<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Về thí nghiệm độ sụt (slump) của bê tông dưới đây, mô tả nào THÍCH HỢP?',
  '[{"ja": "スランプ<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>は，<ruby>高<rt>たか</rt></ruby>さ50 cmのスランプコーンを<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>して<ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby>する。", "vi": "Thí nghiệm độ sụt được đo bằng côn sụt cao 50 cm."}, {"ja": "スランプは，0.5 cm <ruby>単<rt>たん</rt></ruby><ruby>位<rt>い</rt></ruby>で<ruby>表<rt>ひょう</rt></ruby><ruby>示<rt>じ</rt></ruby>する。", "vi": "Độ sụt được biểu thị theo đơn vị 0.5 cm."}, {"ja": "スランプ<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>では，コンクリート<ruby>中<rt>ちゅう</rt></ruby><ruby>央<rt>おう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>の<ruby>平<rt>へい</rt></ruby><ruby>板<rt>ばん</rt></ruby>からの<ruby>高<rt>たか</rt></ruby>さを<ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby>する。", "vi": "Trong thí nghiệm độ sụt, đo chiều cao của phần giữa khối bê tông tính từ tấm đế."}, {"ja": "スランプは，コンクリートのブリーディング<ruby>量<rt>りょう</rt></ruby>を<ruby>示<rt>しめ</rt></ruby>す<ruby>指<rt>し</rt></ruby><ruby>標<rt>ひょう</rt></ruby>の<ruby>一<rt>ひと</rt></ruby>つである。", "vi": "Độ sụt là một trong những chỉ tiêu thể hiện lượng tách nước (bleeding) của bê tông."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả thích hợp.
(2) Đúng: theo JIS A 1101, độ sụt được đo và ghi theo đơn vị 0.5 cm.
(1) Sai: côn sụt (スランプコーン) cao 30 cm (đường kính đáy 20 cm, miệng 10 cm), không phải 50 cm.
(3) Sai: độ sụt là lượng hạ xuống (下がり) của đỉnh bê tông ở phần giữa so với chiều cao ban đầu 30 cm của côn, không phải chiều cao tính từ tấm đế.
(4) Sai: độ sụt là chỉ tiêu thể hiện độ sệt / tính công tác (コンシステンシー, ワーカビリティー) của bê tông tươi, không phải lượng tách nước. Lượng tách nước được đo bằng thí nghiệm bleeding riêng.
Từ vựng:
• スランプ試験 (スランプしけん): Thí nghiệm độ sụt
• スランプコーン: Côn sụt
• 平板 (へいばん): Tấm đế phẳng
• 単位 (たんい): Đơn vị
• 指標 (しひょう): Chỉ tiêu',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 11);

-- No.12
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 12, '土木一般',
  '<ruby>各<rt>かく</rt></ruby><ruby>種<rt>しゅ</rt></ruby>のコンクリートに<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Về các loại bê tông dưới đây, mô tả nào THÍCH HỢP?',
  '[{"ja": "<ruby>膨<rt>ぼう</rt></ruby><ruby>張<rt>ちょう</rt></ruby>コンクリートは，<ruby>減<rt>げん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>剤<rt>ざい</rt></ruby>を<ruby>練<rt>ね</rt></ruby>り<ruby>混<rt>ま</rt></ruby>ぜたコンクリートによりひび<ruby>割<rt>わ</rt></ruby>れの<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby>や<ruby>拡<rt>かく</rt></ruby><ruby>大<rt>だい</rt></ruby>を<ruby>防<rt>ふせ</rt></ruby>ぐ。", "vi": "Bê tông nở ngăn chặn sự phát sinh và mở rộng vết nứt nhờ bê tông có trộn phụ gia giảm nước."}, {"ja": "<ruby>寒<rt>かん</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>コンクリートとしての<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>日<rt>にち</rt></ruby><ruby>最<rt>さい</rt></ruby><ruby>低<rt>てい</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>温<rt>おん</rt></ruby>が4℃<ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>になると<ruby>想<rt>そう</rt></ruby><ruby>定<rt>てい</rt></ruby>されるときに<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Thi công theo chế độ bê tông mùa lạnh được thực hiện khi dự kiến nhiệt độ thấp nhất trong ngày từ 4℃ trở xuống."}, {"ja": "マスコンクリートでは，セメントのアルカリ<ruby>骨<rt>こつ</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>反<rt>はん</rt></ruby><ruby>応<rt>のう</rt></ruby>による<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>に<ruby>伴<rt>ともな</rt></ruby>うひび<ruby>割<rt>わ</rt></ruby>れに<ruby>対<rt>たい</rt></ruby>する<ruby>注<rt>ちゅう</rt></ruby><ruby>意<rt>い</rt></ruby>が<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>である。", "vi": "Với bê tông khối lớn, cần chú ý vết nứt do thay đổi nhiệt độ của kết cấu gây bởi phản ứng kiềm–cốt liệu của xi măng."}, {"ja": "<ruby>水<rt>すい</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>コンクリートの<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>みには，<ruby>静<rt>せい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>で<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>が<ruby>分<rt>ぶん</rt></ruby><ruby>離<rt>り</rt></ruby>しないよう，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>としてトレミー<ruby>管<rt>かん</rt></ruby><ruby>若<rt>も</rt></ruby>しくはコンクリートポンプを<ruby>用<rt>もち</rt></ruby>いる。", "vi": "Khi đổ bê tông dưới nước, để vật liệu không bị phân tầng trong nước tĩnh, về nguyên tắc dùng ống tremie hoặc bơm bê tông."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả thích hợp.
(4) Đúng: bê tông dưới nước phải đổ trong nước tĩnh, không cho bê tông rơi tự do qua nước; về nguyên tắc dùng ống tremie (トレミー管) hoặc bơm bê tông, giữ đầu ống luôn ngập trong bê tông đã đổ để tránh phân tầng.
(1) Sai: bê tông nở dùng phụ gia nở (膨張材), không phải phụ gia giảm nước, để bù co ngót và hạn chế nứt.
(2) Sai: bê tông mùa lạnh áp dụng khi nhiệt độ trung bình ngày (日平均気温) dự kiến từ 4℃ trở xuống, không phải nhiệt độ thấp nhất ngày.
(3) Sai: với bê tông khối lớn, cần chú ý vết nứt do ứng suất nhiệt sinh ra bởi nhiệt thuỷ hoá của xi măng (セメントの水和熱), không phải do phản ứng kiềm–cốt liệu.
Từ vựng:
• 膨張コンクリート (ぼうちょうコンクリート): Bê tông nở
• 寒中コンクリート (かんちゅうコンクリート): Bê tông mùa lạnh
• マスコンクリート: Bê tông khối lớn
• 水中コンクリート (すいちゅうコンクリート): Bê tông dưới nước
• 材料分離 (ざいりょうぶんり): Phân tầng vật liệu',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 12);

-- No.13
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 13, '土木一般',
  'コンクリートの<ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Về công tác bảo dưỡng bê tông dưới đây, mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>は，<ruby>予<rt>よ</rt></ruby><ruby>想<rt>そう</rt></ruby>される<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>有<rt>ゆう</rt></ruby><ruby>害<rt>がい</rt></ruby>な<ruby>作<rt>さ</rt></ruby><ruby>用<rt>よう</rt></ruby>からコンクリートを<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>する。", "vi": "Trong thời gian bảo dưỡng, bảo vệ bê tông khỏi các tác động có hại như rung động… có thể xảy ra."}, {"ja": "<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby>セメントの<ruby>湿<rt>しつ</rt></ruby><ruby>潤<rt>じゅん</rt></ruby><ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>は，<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>ポルトランドセメントよりも<ruby>短<rt>みじか</rt></ruby>くする。", "vi": "Thời gian bảo dưỡng ẩm của xi măng hỗn hợp được làm ngắn hơn so với xi măng poóc lăng thường."}, {"ja": "<ruby>外<rt>がい</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>温<rt>おん</rt></ruby>が<ruby>低<rt>ひく</rt></ruby>いほど，<ruby>湿<rt>しつ</rt></ruby><ruby>潤<rt>じゅん</rt></ruby><ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>長<rt>なが</rt></ruby>くする。", "vi": "Nhiệt độ không khí bên ngoài càng thấp thì thời gian bảo dưỡng ẩm càng dài."}, {"ja": "コンクリートを<ruby>湿<rt>しつ</rt></ruby><ruby>潤<rt>じゅん</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>態<rt>たい</rt></ruby>に<ruby>保<rt>たも</rt></ruby>つためには，<ruby>散<rt>さん</rt></ruby><ruby>水<rt>すい</rt></ruby>，<ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby>マット<ruby>等<rt>など</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Để giữ bê tông ở trạng thái ẩm, dùng biện pháp tưới nước, phủ thảm bảo dưỡng…"}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không thích hợp.
(2) Sai: xi măng hỗn hợp (như xi măng xỉ lò cao loại B) phát triển cường độ ban đầu chậm hơn, nên thời gian bảo dưỡng ẩm phải DÀI hơn xi măng poóc lăng thường. Ví dụ khi nhiệt độ trung bình ngày từ 15℃ trở lên: xi măng thường 5 ngày, xi măng hỗn hợp loại B 7 ngày, xi măng đông kết nhanh 3 ngày.
(1) Đúng: trong thời gian bảo dưỡng phải bảo vệ bê tông khỏi rung động, va đập, tải trọng quá mức.
(3) Đúng: nhiệt độ càng thấp thì thuỷ hoá càng chậm, nên phải kéo dài thời gian bảo dưỡng ẩm.
(4) Đúng: tưới nước, phủ thảm bảo dưỡng, bao tải ướt, màng bảo dưỡng… là các cách giữ ẩm thông dụng.
Từ vựng:
• 養生 (ようじょう): Bảo dưỡng
• 湿潤養生 (しつじゅんようじょう): Bảo dưỡng ẩm
• 混合セメント (こんごうセメント): Xi măng hỗn hợp
• 普通ポルトランドセメント (ふつうポルトランドセメント): Xi măng poóc lăng thường
• 散水 (さんすい): Tưới nước',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 13);

-- No.14
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 14, '土木一般',
  '<ruby>既<rt>き</rt></ruby><ruby>製<rt>せい</rt></ruby><ruby>杭<rt>ぐい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>の<ruby>杭<rt>くい</rt></ruby><ruby>打<rt>う</rt></ruby>ち<ruby>機<rt>き</rt></ruby>の<ruby>特<rt>とく</rt></ruby><ruby>徴<rt>ちょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Về đặc điểm của các loại búa đóng cọc trong thi công cọc chế tạo sẵn dưới đây, mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "バイブロハンマは，<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>と<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>杭<rt>くい</rt></ruby>の<ruby>重<rt>じゅう</rt></ruby><ruby>量<rt>りょう</rt></ruby>により<ruby>杭<rt>くい</rt></ruby>を<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>に<ruby>押<rt>お</rt></ruby>し<ruby>込<rt>こ</rt></ruby>む。", "vi": "Búa rung ép cọc vào đất nhờ rung động cùng trọng lượng của máy rung và cọc."}, {"ja": "ドロップハンマは，<ruby>適<rt>てき</rt></ruby><ruby>切<rt>せつ</rt></ruby>な<ruby>重<rt>じゅう</rt></ruby><ruby>量<rt>りょう</rt></ruby>のハンマを<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>して，ハンマを<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby>させて<ruby>打<rt>う</rt></ruby>ち<ruby>込<rt>こ</rt></ruby>む。", "vi": "Búa rơi dùng quả búa có trọng lượng thích hợp, thả rơi quả búa để đóng cọc."}, {"ja": "<ruby>油<rt>ゆ</rt></ruby><ruby>圧<rt>あつ</rt></ruby>ハンマは，<ruby>低<rt>てい</rt></ruby><ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>で<ruby>油<rt>あぶら</rt></ruby>の<ruby>飛<rt>ひ</rt></ruby><ruby>散<rt>さん</rt></ruby>はなく，<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>み<ruby>時<rt>じ</rt></ruby>の<ruby>打<rt>だ</rt></ruby><ruby>撃<rt>げき</rt></ruby><ruby>力<rt>りょく</rt></ruby>を<ruby>調<rt>ちょう</rt></ruby><ruby>整<rt>せい</rt></ruby>できる。", "vi": "Búa thuỷ lực ít ồn, không văng dầu, có thể điều chỉnh lực đóng khi đóng cọc."}, {"ja": "ディーゼルハンマは，<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>・<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>と<ruby>油<rt>あぶら</rt></ruby>の<ruby>飛<rt>ひ</rt></ruby><ruby>散<rt>さん</rt></ruby>はなく，<ruby>打<rt>だ</rt></ruby><ruby>撃<rt>げき</rt></ruby><ruby>力<rt>りょく</rt></ruby>は<ruby>大<rt>おお</rt></ruby>きい。", "vi": "Búa diesel không gây tiếng ồn, rung động và không văng dầu, lực đóng lớn."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả không thích hợp.
(4) Sai: ディーゼルハンマ (búa diesel) có lực đóng lớn, hiệu suất cao, nhưng gây tiếng ồn, rung động lớn và văng dầu, khói — nên hiện nay ít dùng ở khu đô thị.
(1) Đúng: バイブロハンマ (búa rung) truyền rung động vào cọc làm giảm ma sát của đất, ép cọc xuống nhờ trọng lượng bản thân của máy rung và cọc.
(2) Đúng: ドロップハンマ (búa rơi) kéo quả búa lên rồi thả rơi tự do để đóng; cần chọn trọng lượng búa phù hợp với cọc.
(3) Đúng: 油圧ハンマ (búa thuỷ lực) ít ồn, không văng dầu, điều chỉnh được chiều cao rơi nên điều chỉnh được lực đóng.
Từ vựng:
• 既製杭 (きせいぐい): Cọc chế tạo sẵn
• 杭打ち機 (くいうちき): Máy đóng cọc
• 打撃力 (だげきりょく): Lực đóng
• 騒音 (そうおん): Tiếng ồn
• 飛散 (ひさん): Văng, bắn tung toé',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 14);

-- No.15
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 15, '土木一般',
  '<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby><ruby>打<rt>う</rt></ruby>ちコンクリート<ruby>杭<rt>ぐい</rt></ruby>の「<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>名<rt>めい</rt></ruby>」と<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する「<ruby>主<rt>おも</rt></ruby>な<ruby>資<rt>し</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>材<rt>ざい</rt></ruby>」に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。
［<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>名<rt>めい</rt></ruby>］［<ruby>主<rt>おも</rt></ruby>な<ruby>資<rt>し</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>材<rt>ざい</rt></ruby>］',
  'Về tổ hợp giữa "tên phương pháp" thi công cọc bê tông đổ tại chỗ và "vật tư, thiết bị chính" sử dụng dưới đây, tổ hợp nào KHÔNG THÍCH HỢP?',
  '[{"ja": "リバースサーキュレーション<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　…　スタンドパイプ", "vi": "Phương pháp tuần hoàn ngược … Ống vách đầu cọc (stand pipe)"}, {"ja": "アースドリル<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　…　ケーシング", "vi": "Phương pháp khoan gầu (earth drill) … Ống vách"}, {"ja": "<ruby>深<rt>しん</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　…　<ruby>土<rt>ど</rt></ruby><ruby>留<rt>ど</rt></ruby>め<ruby>材<rt>ざい</rt></ruby>（ライナープレート）", "vi": "Phương pháp giếng móng sâu … Vật liệu chống vách (tấm liner plate)"}, {"ja": "オールケーシング<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　…　<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>液<rt>えき</rt></ruby>（ベントナイト<ruby>泥<rt>でい</rt></ruby><ruby>水<rt>すい</rt></ruby>）", "vi": "Phương pháp ống vách toàn phần (all casing) … Dung dịch ổn định (vữa bentonite)"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp không thích hợp.
(4) Sai: オールケーシング工法 ép ống vách (ケーシングチューブ) suốt chiều dài lỗ khoan để giữ thành, rồi đào đất bên trong bằng gầu ngoạm (ハンマーグラブ) — không dùng dung dịch bentonite. Dung dịch ổn định (安定液) là vật tư chính của phương pháp khoan gầu (アースドリル工法).
(1) Đúng: リバースサーキュレーション工法 đặt ống vách ngắn ở đầu lỗ (スタンドパイプ), giữ mực nước trong lỗ cao hơn mực nước ngầm khoảng 2 m trở lên để giữ thành bằng áp lực nước tĩnh.
(2) Đúng: アースドリル工法 dùng ống vách ngắn ở lớp đất mặt (表層ケーシング) kết hợp dung dịch ổn định.
(3) Đúng: 深礎工法 đào bằng tay hoặc máy, chống vách bằng tấm thép lượn sóng (ライナープレート).
Từ vựng:
• 場所打ち杭 (ばしょうちぐい): Cọc đổ tại chỗ
• 安定液 (あんていえき): Dung dịch ổn định (giữ thành)
• 深礎工法 (しんそこうほう): Phương pháp giếng móng sâu
• 土留め材 (どどめざい): Vật liệu chắn giữ đất
• 泥水 (でいすい): Dung dịch bùn',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 15);

-- No.16
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 16, '土木一般',
  '<ruby>土<rt>ど</rt></ruby><ruby>留<rt>ど</rt></ruby>めの<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Về thi công tường chắn đất tạm (土留め) dưới đây, mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>自<rt>じ</rt></ruby><ruby>立<rt>りつ</rt></ruby><ruby>式<rt>しき</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>留<rt>ど</rt></ruby>め<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いる<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp tường chắn tự đứng là phương pháp có dùng hệ chống đỡ (shoring)."}, {"ja": "アンカー<ruby>式<rt>しき</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>留<rt>ど</rt></ruby>め<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>引<rt>ひっ</rt></ruby><ruby>張<rt>ぱり</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いる<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp tường chắn kiểu neo là phương pháp dùng thanh chịu kéo."}, {"ja": "ヒービングとは，<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby>な<ruby>粘<rt>ねん</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>を<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>した<ruby>時<rt>とき</rt></ruby>に，<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>底<rt>てい</rt></ruby><ruby>面<rt>めん</rt></ruby>が<ruby>盛<rt>も</rt></ruby>り<ruby>上<rt>あ</rt></ruby>がる<ruby>現<rt>げん</rt></ruby><ruby>象<rt>しょう</rt></ruby>である。", "vi": "Đẩy trồi đáy (heaving) là hiện tượng đáy hố đào bị trồi lên khi đào trong nền đất sét yếu."}, {"ja": "ボイリングとは，<ruby>砂<rt>さ</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>で<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>を<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>した<ruby>時<rt>とき</rt></ruby>に，<ruby>砂<rt>すな</rt></ruby>が<ruby>吹<rt>ふ</rt></ruby>き<ruby>上<rt>あ</rt></ruby>がる<ruby>現<rt>げん</rt></ruby><ruby>象<rt>しょう</rt></ruby>である。", "vi": "Bùng nền cát (boiling) là hiện tượng cát bị phun lên khi đào dưới mực nước ngầm trong nền cát."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả không thích hợp.
(1) Sai: 自立式土留め工法 (tường chắn tự đứng) KHÔNG dùng hệ chống đỡ (支保工 như thanh chống, dầm văng), mà chống lại áp lực đất nhờ sức kháng của phần tường cắm sâu dưới đáy hố đào (根入れ). Loại có dùng thanh chống là 切梁式土留め工法.
(2) Đúng: アンカー式土留め工法 giữ tường bằng neo đất (thanh/cáp chịu kéo) neo vào lớp đất ổn định phía sau.
(3) Đúng: ヒービング xảy ra ở nền sét yếu, khi trọng lượng đất phía sau tường lớn hơn sức chịu tải của đất dưới đáy hố, đáy hố bị trồi lên.
(4) Đúng: ボイリング xảy ra ở nền cát dưới mực nước ngầm, do áp lực nước đẩy ngược lên làm cát sôi, phun lên cùng nước ở đáy hố đào.
Từ vựng:
• 土留め (どどめ): Tường chắn đất (tạm)
• 支保工 (しほこう): Hệ chống đỡ
• 引張材 (ひっぱりざい): Thanh chịu kéo
• 掘削底面 (くっさくていめん): Đáy hố đào
• 地下水位 (ちかすいい): Mực nước ngầm',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 16);

-- No.17
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 17, '専門土木',
  '<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Phát biểu nào sau đây về vật liệu thép là KHÔNG thích hợp?',
  '[{"ja": "<ruby>鋳<rt>ちゅう</rt></ruby><ruby>鋼<rt>こう</rt></ruby>や<ruby>鍛<rt>たん</rt></ruby><ruby>鋼<rt>こう</rt></ruby>は，<ruby>橋<rt>きょう</rt></ruby><ruby>梁<rt>りょう</rt></ruby>の<ruby>伸<rt>しん</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby><ruby>等<rt>など</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Thép đúc (鋳鋼) và thép rèn (鍛鋼) được dùng cho khe co giãn của cầu, v.v."}, {"ja": "<ruby>溶<rt>よう</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>鋼<rt>こう</rt></ruby><ruby>管<rt>かん</rt></ruby>は，<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>杭<rt>ぐい</rt></ruby>や<ruby>支<rt>し</rt></ruby><ruby>柱<rt>ちゅう</rt></ruby><ruby>等<rt>など</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Ống thép hàn được dùng làm cọc móng, cột chống, v.v."}, {"ja": "PC <ruby>鋼<rt>こう</rt></ruby><ruby>棒<rt>ぼう</rt></ruby>は，プレストレストコンクリートの<ruby>緊<rt>きん</rt></ruby><ruby>張<rt>ちょう</rt></ruby><ruby>材<rt>ざい</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Thanh thép PC được dùng làm vật liệu căng (cốt thép dự ứng lực) trong bê tông dự ứng lực."}, {"ja": "<ruby>硬<rt>こう</rt></ruby><ruby>鋼<rt>こう</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>束<rt>たば</rt></ruby>ねたワイヤーケーブルは，<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>たて</rt></ruby>や<ruby>蛇<rt>じゃ</rt></ruby>かごに<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Cáp thép bện từ dây thép cứng (硬鋼線材) được dùng để buộc lắp cốt thép và đan rọ đá (蛇かご)."}]'::jsonb,
  3,
  'Đáp án (4) là phát biểu KHÔNG thích hợp.
(4) Sai: cáp thép cường độ cao (từ 硬鋼線材) dùng cho cầu treo, cầu dây văng. Buộc cốt thép và đan rọ đá cần dây mềm, dễ uốn, làm từ thép mềm (軟鋼線材), ví dụ dây kẽm ủ (なまし鉄線) để buộc cốt thép.
(1) Đúng: thép đúc, thép rèn chế tạo được chi tiết hình dạng phức tạp, chịu lực tốt nên dùng cho khe co giãn, gối cầu.
(2) Đúng: ống thép hàn được dùng rộng rãi làm cọc ống thép, trụ đỡ.
(3) Đúng: thanh thép PC có cường độ cao, dùng để tạo ứng suất trước cho bê tông.
Từ vựng:
• 鋳鋼 (ちゅうこう): Thép đúc
• 鍛鋼 (たんこう): Thép rèn
• 溶接鋼管 (ようせつこうかん): Ống thép hàn
• 緊張材 (きんちょうざい): Vật liệu căng (dự ứng lực)
• 蛇かご (じゃかご): Rọ đá',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 17);

-- No.18
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 18, '専門土木',
  '<ruby>鋼<rt>こう</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>橋<rt>きょう</rt></ruby>の<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Phát biểu nào sau đây về biện pháp lắp dựng cầu đường bộ bằng thép là THÍCH HỢP?',
  '[{"ja": "ケーブルクレーンによる<ruby>直<rt>じか</rt></ruby><ruby>吊<rt>つ</rt></ruby>り<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>鉄<rt>てっ</rt></ruby><ruby>塔<rt>とう</rt></ruby>で<ruby>支<rt>ささ</rt></ruby>えられたケーブルクレーンで<ruby>橋<rt>はし</rt></ruby><ruby>桁<rt>げた</rt></ruby>を<ruby>吊<rt>つ</rt></ruby>り<ruby>込<rt>こ</rt></ruby>んで<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>で，<ruby>市<rt>し</rt></ruby><ruby>街<rt>がい</rt></ruby><ruby>地<rt>ち</rt></ruby>での<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby>に<ruby>適<rt>てき</rt></ruby>している。", "vi": "Phương pháp treo thẳng bằng cần trục cáp (直吊り工法): dùng cần trục cáp đỡ bởi các tháp thép để cẩu lắp dầm cầu, thích hợp cho việc lắp dựng ở khu đô thị."}, {"ja": "クレーン<ruby>車<rt>しゃ</rt></ruby>によるベント<ruby>式<rt>しき</rt></ruby><ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>では，<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>時<rt>じ</rt></ruby>にベントと<ruby>呼<rt>よ</rt></ruby>ばれる<ruby>鋼<rt>こう</rt></ruby><ruby>管<rt>かん</rt></ruby>や<ruby>形<rt>かた</rt></ruby><ruby>鋼<rt>こう</rt></ruby>で<ruby>組<rt>く</rt></ruby>まれた<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>を，<ruby>仮<rt>かり</rt></ruby>の<ruby>橋<rt>きょう</rt></ruby><ruby>脚<rt>きゃく</rt></ruby>として<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>で，<ruby>深<rt>ふか</rt></ruby>い<ruby>谷<rt>たに</rt></ruby><ruby>間<rt>ま</rt></ruby>での<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby>に<ruby>適<rt>てき</rt></ruby>している。", "vi": "Phương pháp trụ tạm (ベント式) dùng cần trục ô tô: đặt kết cấu tạm bằng ống thép hoặc thép hình (gọi là ベント) làm trụ tạm khi lắp dựng, thích hợp cho việc lắp ở thung lũng sâu."}, {"ja": "フローティングクレーンによる<ruby>一<rt>いっ</rt></ruby><ruby>括<rt>かつ</rt></ruby><ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>式<rt>しき</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>船<rt>ふね</rt></ruby>にクレーンを<ruby>組<rt>く</rt></ruby>み<ruby>込<rt>こ</rt></ruby>んだ<ruby>起<rt>き</rt></ruby><ruby>重<rt>じゅう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>船<rt>せん</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いる<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>で，<ruby>水<rt>すい</rt></ruby><ruby>深<rt>しん</rt></ruby>が<ruby>深<rt>ふか</rt></ruby>く，<ruby>流<rt>なが</rt></ruby>れの<ruby>強<rt>つよ</rt></ruby>い<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>の<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby>に<ruby>適<rt>てき</rt></ruby>している。", "vi": "Phương pháp lắp nguyên khối bằng cần cẩu nổi (フローティングクレーン): dùng tàu cần cẩu, thích hợp cho nơi nước sâu và dòng chảy mạnh."}, {"ja": "トラベラークレーンによる<ruby>片<rt>かた</rt></ruby><ruby>持<rt>も</rt></ruby>ち<ruby>式<rt>しき</rt></ruby><ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，クレーンで<ruby>部<rt>ぶ</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>吊<rt>つ</rt></ruby>りながら<ruby>片<rt>かた</rt></ruby><ruby>持<rt>も</rt></ruby>ち<ruby>式<rt>しき</rt></ruby>で<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby>していく<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>で，<ruby>桁<rt>けた</rt></ruby><ruby>下<rt>した</rt></ruby><ruby>空<rt>くう</rt></ruby><ruby>間<rt>かん</rt></ruby>が<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>できない<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>のトラス<ruby>橋<rt>きょう</rt></ruby>の<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby>に<ruby>適<rt>てき</rt></ruby>している。", "vi": "Phương pháp lắp hẫng bằng cần trục di động (トラベラークレーン): vừa cẩu cấu kiện vừa lắp vươn hẫng, thích hợp để lắp cầu giàn khi không sử dụng được khoảng không dưới dầm."}]'::jsonb,
  3,
  'Đáp án (4) là phát biểu thích hợp.
(4) Đúng: lắp hẫng đưa cấu kiện ra dần từ phần cầu đã lắp, không cần trụ đỡ phía dưới nên dùng cho cầu giàn khi không sử dụng được khoảng không dưới dầm.
(1) Sai: cần trục cáp cần neo giữ và tháp lớn, dùng cho thung lũng sâu, nơi không đặt được trụ tạm; khu đô thị thường dùng cần trục ô tô kết hợp trụ tạm.
(2) Sai: phương pháp trụ tạm cần đặt trụ đỡ từ mặt đất nên thích hợp nơi địa hình bằng, sử dụng được không gian dưới dầm; thung lũng sâu thì trụ quá cao, không kinh tế.
(3) Sai: tàu cần cẩu cần mặt nước đủ sâu nhưng phải êm, dòng chảy yếu; dòng mạnh làm tàu khó giữ vị trí.
Từ vựng:
• 架設工法 (かせつこうほう): Biện pháp lắp dựng
• 橋桁 (はしげた): Dầm cầu
• 仮の橋脚 (かりのきょうきゃく): Trụ cầu tạm
• 起重機船 (きじゅうきせん): Tàu cần cẩu
• 片持ち式 (かたもちしき): Kiểu hẫng (công xôn)',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 18);

-- No.19
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 19, '専門土木',
  'コンクリートに<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>用<rt>よう</rt></ruby><ruby>語<rt>ご</rt></ruby>のうち，<ruby>劣<rt>れっ</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>構<rt>こう</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>しないもの</strong>はどれか。',
  'Trong các thuật ngữ về bê tông dưới đây, thuật ngữ nào KHÔNG thuộc cơ chế xuống cấp (劣化機構)?',
  '[{"ja": "アルカリシリカ<ruby>反<rt>はん</rt></ruby><ruby>応<rt>のう</rt></ruby>", "vi": "Phản ứng kiềm - silic (アルカリシリカ反応)"}, {"ja": "<ruby>凍<rt>とう</rt></ruby><ruby>害<rt>がい</rt></ruby>", "vi": "Hư hại do đóng băng - tan băng (凍害)"}, {"ja": "コールドジョイント", "vi": "Mạch ngừng lạnh (コールドジョイント)"}, {"ja": "<ruby>疲<rt>ひ</rt></ruby><ruby>労<rt>ろう</rt></ruby>", "vi": "Mỏi (疲労)"}]'::jsonb,
  2,
  'Đáp án (3) là thuật ngữ không phải cơ chế xuống cấp.
(3) Sai: (không phải cơ chế xuống cấp) mạch ngừng lạnh là khuyết tật thi công: lớp đổ trước đã bắt đầu đông cứng mới đổ lớp sau nên hai lớp không liền khối.
(1) Đúng: (là cơ chế xuống cấp) cốt liệu chứa silic hoạt tính phản ứng với kiềm trong xi măng, sinh gel trương nở làm nứt bê tông.
(2) Đúng: (là cơ chế xuống cấp) nước trong bê tông đóng băng và tan lặp đi lặp lại làm nứt, bong tróc.
(4) Đúng: (là cơ chế xuống cấp) tải trọng lặp lại nhiều lần làm vết nứt phát triển dần.
Từ vựng:
• 劣化機構 (れっかきこう): Cơ chế xuống cấp
• 凍害 (とうがい): Hư hại do băng giá
• 疲労 (ひろう): Mỏi
• 反応 (はんのう): Phản ứng
• 該当 (がいとう): Thuộc về, tương ứng',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 19);

-- No.20
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 20, '専門土木',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Phát biểu nào sau đây về sông là THÍCH HỢP?',
  '[{"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>において，<ruby>上<rt>じょう</rt></ruby><ruby>流<rt>りゅう</rt></ruby>から<ruby>下<rt>か</rt></ruby><ruby>流<rt>りゅう</rt></ruby>を<ruby>見<rt>み</rt></ruby>て<ruby>右<rt>みぎ</rt></ruby><ruby>側<rt>がわ</rt></ruby>を<ruby>右<rt>う</rt></ruby><ruby>岸<rt>がん</rt></ruby>，<ruby>左<rt>ひだり</rt></ruby><ruby>側<rt>がわ</rt></ruby>を<ruby>左<rt>さ</rt></ruby><ruby>岸<rt>がん</rt></ruby>という。", "vi": "Trên sông, nhìn từ thượng lưu về hạ lưu, bên phải gọi là bờ phải (右岸), bên trái gọi là bờ trái (左岸)."}, {"ja": "<ruby>背<rt>せ</rt></ruby><ruby>割<rt>わり</rt></ruby><ruby>堤<rt>てい</rt></ruby>は<ruby>下<rt>か</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>側<rt>がわ</rt></ruby>の<ruby>先<rt>せん</rt></ruby><ruby>端<rt>たん</rt></ruby>が<ruby>開<rt>かい</rt></ruby><ruby>放<rt>ほう</rt></ruby>され，<ruby>洪<rt>こう</rt></ruby><ruby>水<rt>ずい</rt></ruby><ruby>時<rt>じ</rt></ruby>には<ruby>流<rt>りゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>が<ruby>逆<rt>ぎゃく</rt></ruby><ruby>流<rt>りゅう</rt></ruby>するので<ruby>氾<rt>はん</rt></ruby><ruby>濫<rt>らん</rt></ruby>しないよう<ruby>地<rt>ち</rt></ruby><ruby>形<rt>けい</rt></ruby>に<ruby>合<rt>あ</rt></ruby>わせて<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>を<ruby>重<rt>ちょう</rt></ruby><ruby>複<rt>ふく</rt></ruby>させるものをいう。", "vi": "Đê phân lưu (背割堤) là đê có đầu phía hạ lưu để hở, khi lũ nước chảy ngược vào nên bố trí đê chồng lên nhau theo địa hình để không ngập tràn."}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>の<ruby>流<rt>りゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>がある<ruby>側<rt>がわ</rt></ruby>を<ruby>堤<rt>てい</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>地<rt>ち</rt></ruby>，<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>で<ruby>守<rt>まも</rt></ruby>られている<ruby>側<rt>がわ</rt></ruby>を<ruby>堤<rt>てい</rt></ruby><ruby>外<rt>がい</rt></ruby><ruby>地<rt>ち</rt></ruby>という。", "vi": "Phía có dòng nước sông gọi là 堤内地, phía được đê bảo vệ gọi là 堤外地."}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>は，<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>の<ruby>流<rt>りゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>がある<ruby>側<rt>がわ</rt></ruby>を<ruby>裏<rt>うら</rt></ruby><ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>といい，<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>で<ruby>守<rt>まも</rt></ruby>られている<ruby>側<rt>がわ</rt></ruby>を<ruby>表<rt>おもて</rt></ruby><ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>という。", "vi": "Mái đê sông phía có dòng nước gọi là mái sau (裏法面), phía được đê bảo vệ gọi là mái trước (表法面)."}]'::jsonb,
  0,
  'Đáp án (1) là phát biểu thích hợp.
(1) Đúng: quy ước: đứng nhìn theo chiều dòng chảy (về hạ lưu), tay phải là 右岸, tay trái là 左岸.
(2) Sai: đó là mô tả đê hở (霞堤). 背割堤 là đê đặt giữa hai dòng sông nơi hợp lưu để tách dòng, đưa điểm nhập dòng xuống hạ lưu.
(3) Sai: ngược lại: phía được đê bảo vệ (nơi người ở) là 堤内地, phía có dòng sông là 堤外地.
(4) Sai: ngược lại: mái phía sông là 表法面, mái phía được bảo vệ là 裏法面.
Từ vựng:
• 右岸 (うがん): Bờ phải
• 堤内地 (ていないち): Vùng được đê bảo vệ
• 堤外地 (ていがいち): Vùng phía sông
• 法面 (のりめん): Mái dốc
• 霞堤 (かすみてい): Đê hở',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 20);

-- No.21
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 21, '専門土木',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Phát biểu nào sau đây về công trình kè bờ sông (河川護岸) là KHÔNG thích hợp?',
  '[{"ja": "<ruby>根<rt>ね</rt></ruby><ruby>固<rt>がため</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>河<rt>か</rt></ruby><ruby>床<rt>しょう</rt></ruby><ruby>洗<rt>せん</rt></ruby><ruby>掘<rt>くつ</rt></ruby>を<ruby>防<rt>ふせ</rt></ruby>ぎ，<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>等<rt>など</rt></ruby>を<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>するために<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する。", "vi": "Công trình gia cố chân (根固工) được thi công để chống xói lòng sông và bảo vệ móng kè, v.v."}, {"ja": "<ruby>法<rt>のり</rt></ruby><ruby>覆<rt>おおい</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>法<rt>のり</rt></ruby><ruby>勾<rt>こう</rt></ruby><ruby>配<rt>ばい</rt></ruby>が<ruby>緩<rt>ゆる</rt></ruby>く<ruby>流<rt>りゅう</rt></ruby><ruby>速<rt>そく</rt></ruby>が<ruby>小<rt>ちい</rt></ruby>さな<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>では，<ruby>平<rt>へい</rt></ruby><ruby>板<rt>ばん</rt></ruby>ブロックで<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する。", "vi": "Lớp phủ mái (法覆工) ở nơi mái thoải và lưu tốc nhỏ được thi công bằng tấm bê tông phẳng (平板ブロック)."}, {"ja": "<ruby>高<rt>こう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>は，<ruby>単<rt>たん</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>において<ruby>高<rt>こう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>時<rt>じ</rt></ruby>に<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>を<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>するために<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する。", "vi": "Kè mực nước lũ (高水護岸) được thi công để bảo vệ mái dốc khi lũ ở sông có mặt cắt đơn."}, {"ja": "<ruby>低<rt>てい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>は，<ruby>低<rt>てい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>路<rt>ろ</rt></ruby>を<ruby>維<rt>い</rt></ruby><ruby>持<rt>じ</rt></ruby>し，<ruby>高<rt>こう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>敷<rt>じき</rt></ruby>の<ruby>洗<rt>せん</rt></ruby><ruby>掘<rt>くつ</rt></ruby><ruby>等<rt>など</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するために<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する。", "vi": "Kè mực nước thấp (低水護岸) được thi công để duy trì lòng dẫn mùa kiệt và chống xói bãi sông, v.v."}]'::jsonb,
  2,
  'Đáp án (3) là phát biểu KHÔNG thích hợp.
(3) Sai: 高水護岸 bảo vệ mái đê phía trên bãi sông của sông có mặt cắt kép (複断面). Sông mặt cắt đơn dùng kè 堤防護岸 liền một mái.
(1) Đúng: 根固工 đặt trước chân kè để giữ lòng sông, bảo vệ 基礎工.
(2) Đúng: mái thoải, dòng chảy chậm thì dùng được tấm phẳng; mái dốc, lưu tốc lớn cần khối xếp hoặc đá xây.
(4) Đúng: 低水護岸 giữ ổn định lòng dẫn chính và chống xói mép bãi sông (高水敷).
Từ vựng:
• 根固工 (ねがためこう): Gia cố chân kè
• 法覆工 (のりおおいこう): Lớp phủ mái
• 単断面 (たんだんめん): Mặt cắt đơn
• 高水敷 (こうすいじき): Bãi sông
• 洗掘 (せんくつ): Xói lở',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 21);

-- No.22
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 22, '専門土木',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>に<ruby>示<rt>しめ</rt></ruby>す<ruby>砂<rt>さ</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby>を<ruby>砂<rt>さ</rt></ruby><ruby>礫<rt>れき</rt></ruby>の<ruby>堆<rt>たい</rt></ruby><ruby>積<rt>せき</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>上<rt>じょう</rt></ruby>に<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>の<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>な<ruby>順<rt>じゅん</rt></ruby><ruby>序<rt>じょ</rt></ruby>として，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Khi thi công đập chắn bùn cát (砂防堰堤) trên lớp trầm tích cát sỏi như hình dưới, trình tự thi công thông thường nào sau đây là THÍCH HỢP?
(イ) Phần trên đập chính  (ロ) Phần móng đập chính  (ハ) Kè tường bên  (ニ) Đập phụ  (ホ) Sân tiêu năng',
  '[{"ja": "ニ → ロ → ハ・ホ → イ", "vi": "ニ (đập phụ) → ロ (móng đập chính) → ハ・ホ (kè bên, sân tiêu năng) → イ (phần trên đập chính)"}, {"ja": "ロ → ニ → ハ・ホ → イ", "vi": "ロ (móng đập chính) → ニ (đập phụ) → ハ・ホ (kè bên, sân tiêu năng) → イ (phần trên đập chính)"}, {"ja": "ニ → ロ → イ → ハ・ホ", "vi": "ニ (đập phụ) → ロ (móng đập chính) → イ (phần trên đập chính) → ハ・ホ (kè bên, sân tiêu năng)"}, {"ja": "ロ → イ → ハ・ホ → ニ", "vi": "ロ (móng đập chính) → イ (phần trên đập chính) → ハ・ホ (kè bên, sân tiêu năng) → ニ (đập phụ)"}]'::jsonb,
  1,
  'Đáp án (2) là trình tự thích hợp.
(2) Đúng: trên nền cát sỏi: móng đập chính → đập phụ → kè tường bên và sân tiêu năng → phần trên đập chính. Làm xong phần tiêu năng rồi mới nâng cao đập chính để tránh xói chân đập.
(1) Sai: đập phụ không làm trước; phải thi công phần móng đập chính trước.
(3) Sai: sai thứ tự ở hai bước đầu, và nâng phần trên đập chính khi chưa có sân tiêu năng, kè bên thì chân đập dễ bị xói.
(4) Sai: đập phụ để sau cùng và nâng phần trên đập chính quá sớm đều không an toàn.
Từ vựng:
• 砂防堰堤 (さぼうえんてい): Đập chắn bùn cát
• 本堰堤 (ほんえんてい): Đập chính
• 副堰堤 (ふくえんてい): Đập phụ
• 側壁護岸 (そくへきごがん): Kè tường bên
• 水叩き (みずたたき): Sân tiêu năng',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R6-2/q22.png'
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 22);

-- No.23
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 23, '専門土木',
  '<ruby>地<rt>じ</rt></ruby>すべり<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Phát biểu nào sau đây về công trình phòng chống trượt đất (地すべり防止工) là KHÔNG thích hợp?',
  '[{"ja": "<ruby>地<rt>じ</rt></ruby>すべり<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby>では，<ruby>抑<rt>よく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby>，<ruby>抑<rt>よく</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>順<rt>じゅん</rt></ruby>に<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>するのが<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>である。", "vi": "Trong phòng chống trượt đất, thông thường thi công công trình hạn chế (抑制工) trước, rồi đến công trình ngăn giữ (抑止工)."}, {"ja": "<ruby>抑<rt>よく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby>としては，<ruby>水<rt>すい</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>工<rt>こう</rt></ruby>や<ruby>排<rt>はい</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>等<rt>など</rt></ruby>が，<ruby>抑<rt>よく</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby>としては，<ruby>杭<rt>くい</rt></ruby><ruby>工<rt>こう</rt></ruby>，シャフト<ruby>工<rt>こう</rt></ruby><ruby>等<rt>など</rt></ruby>がある。", "vi": "Công trình hạn chế gồm rãnh thoát nước, đào bớt đất, v.v.; công trình ngăn giữ gồm cọc, giếng chèn (シャフト工), v.v."}, {"ja": "<ruby>横<rt>よこ</rt></ruby>ボーリング<ruby>工<rt>こう</rt></ruby>は，<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby>の<ruby>排<rt>はい</rt></ruby><ruby>除<rt>じょ</rt></ruby>を<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>とし，<ruby>抑<rt>よく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>区<rt>く</rt></ruby><ruby>分<rt>ぶん</rt></ruby>される。", "vi": "Khoan thoát nước ngang (横ボーリング工) nhằm tháo nước ngầm, được xếp vào công trình hạn chế."}, {"ja": "<ruby>集<rt>しゅう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>井<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>井<rt>い</rt></ruby><ruby>筒<rt>づつ</rt></ruby>（ケーソン）を<ruby>設<rt>もう</rt></ruby>け，<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby>を<ruby>排<rt>はい</rt></ruby><ruby>除<rt>じょ</rt></ruby>するもので，<ruby>抑<rt>よく</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>区<rt>く</rt></ruby><ruby>分<rt>ぶん</rt></ruby>される。", "vi": "Giếng thu nước (集水井工) đặt giếng chìm (ケーソン) để tháo nước ngầm, được xếp vào công trình ngăn giữ."}]'::jsonb,
  3,
  'Đáp án (4) là phát biểu KHÔNG thích hợp.
(4) Sai: giếng thu nước cũng chỉ nhằm tháo nước ngầm nên là 抑制工, không phải 抑止工.
(1) Đúng: 抑制工 làm giảm nguyên nhân trượt trước, khi khối trượt tạm ổn mới thi công 抑止工.
(2) Đúng: 抑制工 thay đổi điều kiện địa hình, nước ngầm; 抑止工 dùng kết cấu để trực tiếp giữ khối trượt.
(3) Đúng: khoan ngang hạ mực nước ngầm nên là 抑制工.
Từ vựng:
• 地すべり (じすべり): Trượt đất
• 抑制工 (よくせいこう): Công trình hạn chế
• 抑止工 (よくしこう): Công trình ngăn giữ
• 集水井工 (しゅうすいせいこう): Giếng thu nước
• 排土工 (はいどこう): Đào bớt đất',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 23);

-- No.24
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 24, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Phát biểu nào sau đây về thi công lớp móng (路盤) của mặt đường bê tông nhựa là THÍCH HỢP?',
  '[{"ja": "<ruby>石<rt>せっ</rt></ruby><ruby>灰<rt>かい</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めは，<ruby>最<rt>さい</rt></ruby><ruby>適<rt>てき</rt></ruby><ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>よりやや<ruby>乾<rt>かん</rt></ruby><ruby>燥<rt>そう</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>態<rt>たい</rt></ruby>で<ruby>行<rt>おこな</rt></ruby>うと<ruby>良<rt>よ</rt></ruby>い。", "vi": "Lu lèn móng gia cố vôi nên thực hiện ở trạng thái hơi khô hơn độ ẩm tối ưu."}, {"ja": "<ruby>下<rt>か</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>には，クラッシャーラン，スラグ<ruby>等<rt>など</rt></ruby>の<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>が<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Lớp móng dưới sử dụng các vật liệu như cấp phối đá nghiền (クラッシャーラン), xỉ, v.v."}, {"ja": "セメント<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めは，<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>が<ruby>十<rt>じゅう</rt></ruby><ruby>分<rt>ぶん</rt></ruby><ruby>硬<rt>こう</rt></ruby><ruby>化<rt>か</rt></ruby>した<ruby>後<rt>あと</rt></ruby>に<ruby>行<rt>おこな</rt></ruby>うことが<ruby>重<rt>じゅう</rt></ruby><ruby>要<rt>よう</rt></ruby>である。", "vi": "Với móng gia cố xi măng, điều quan trọng là lu lèn sau khi vật liệu đã đông cứng đầy đủ."}, {"ja": "<ruby>粒<rt>りゅう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>調<rt>ちょう</rt></ruby><ruby>整<rt>せい</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>は，<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>の<ruby>分<rt>ぶん</rt></ruby><ruby>離<rt>り</rt></ruby>に<ruby>留<rt>りゅう</rt></ruby><ruby>意<rt>い</rt></ruby>し，<ruby>瀝<rt>れき</rt></ruby><ruby>青<rt>せい</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>を<ruby>均<rt>きん</rt></ruby><ruby>一<rt>いつ</rt></ruby>に<ruby>敷<rt>し</rt></ruby>き<ruby>均<rt>なら</rt></ruby>し，<ruby>締<rt>し</rt></ruby>め<ruby>固<rt>かた</rt></ruby>めて<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げる。", "vi": "Móng cấp phối (粒度調整路盤): chú ý tránh phân tầng, rải đều vật liệu bitum rồi lu lèn hoàn thiện."}]'::jsonb,
  1,
  'Đáp án (2) là phát biểu thích hợp.
(2) Đúng: lớp móng dưới dùng vật liệu rẻ, sẵn tại địa phương như đá nghiền, xỉ, cát sỏi.
(1) Sai: gia cố vôi nên lu lèn ở trạng thái hơi ướt hơn độ ẩm tối ưu.
(3) Sai: phải lu lèn xong trước khi xi măng đông cứng.
(4) Sai: móng cấp phối dùng vật liệu hạt được phối cỡ, không rải vật liệu bitum.
Từ vựng:
• 路盤 (ろばん): Lớp móng đường
• 下層路盤 (かそうろばん): Lớp móng dưới
• 最適含水比 (さいてきがんすいひ): Độ ẩm tối ưu
• 粒度調整 (りゅうどちょうせい): Điều chỉnh cấp phối
• 締固め (しめかため): Đầm nén, lu lèn',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 24);

-- No.25
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 25, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>における<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めに<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Phát biểu nào sau đây về lu lèn mặt đường bê tông nhựa là THÍCH HỢP?',
  '[{"ja": "<ruby>初<rt>しょ</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>の<ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に70〜90℃とする。", "vi": "Nhiệt độ lu sơ bộ (初転圧) thông thường là 70～90℃."}, {"ja": "<ruby>二<rt>に</rt></ruby><ruby>次<rt>じ</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>の<ruby>終<rt>しゅう</rt></ruby><ruby>了<rt>りょう</rt></ruby><ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に110〜140℃とする。", "vi": "Nhiệt độ kết thúc lu lần hai (二次転圧) thông thường là 110～140℃."}, {"ja": "<ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby>が<ruby>高<rt>たか</rt></ruby><ruby>過<rt>す</rt></ruby>ぎると，ヘアクラックや<ruby>変<rt>へん</rt></ruby><ruby>形<rt>けい</rt></ruby>を<ruby>起<rt>お</rt></ruby>こすことがある。", "vi": "Nếu nhiệt độ lu quá cao có thể gây vết nứt tóc (ヘアクラック) hoặc biến dạng."}, {"ja": "<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>は，<ruby>初<rt>しょ</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>，<ruby>二<rt>に</rt></ruby><ruby>次<rt>じ</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>，<ruby>継<rt>つぎ</rt></ruby><ruby>目<rt>め</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>，<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げ<ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>の<ruby>順<rt>じゅん</rt></ruby>で<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Công tác lu lèn tiến hành theo thứ tự: lu sơ bộ, lu lần hai, lu mối nối, lu hoàn thiện."}]'::jsonb,
  2,
  'Đáp án (3) là phát biểu thích hợp.
(3) Đúng: hỗn hợp quá nóng còn mềm, dễ bị đẩy dồn, sinh nứt tóc và biến dạng.
(1) Sai: lu sơ bộ thường ở 110～140℃.
(2) Sai: lu lần hai thường kết thúc ở 70～90℃.
(4) Sai: thứ tự đúng: lu mối nối (継目転圧) → lu sơ bộ → lu lần hai → lu hoàn thiện.
Từ vựng:
• 初転圧 (しょてんあつ): Lu sơ bộ
• 二次転圧 (にじてんあつ): Lu lần hai
• 継目転圧 (つぎめてんあつ): Lu mối nối
• 仕上げ転圧 (しあげてんあつ): Lu hoàn thiện
• 変形 (へんけい): Biến dạng',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 25);

-- No.26
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 26, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>における<ruby>各<rt>かく</rt></ruby><ruby>種<rt>しゅ</rt></ruby><ruby>補<rt>ほ</rt></ruby><ruby>修<rt>しゅう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Phát biểu nào sau đây về các phương pháp sửa chữa mặt đường bê tông nhựa là THÍCH HỢP?',
  '[{"ja": "<ruby>切<rt>せっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>路<rt>ろ</rt></ruby><ruby>面<rt>めん</rt></ruby>に<ruby>生<rt>しょう</rt></ruby>じた<ruby>段<rt>だん</rt></ruby><ruby>差<rt>さ</rt></ruby>や<ruby>凹<rt>おう</rt></ruby><ruby>凸<rt>とつ</rt></ruby>を<ruby>解<rt>かい</rt></ruby><ruby>消<rt>しょう</rt></ruby>するため，<ruby>凸<rt>とつ</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>等<rt>など</rt></ruby>を<ruby>除<rt>じょ</rt></ruby><ruby>去<rt>きょ</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp cào bóc (切削工法): loại bỏ phần lồi, v.v. để xoá chênh cao và gồ ghề trên mặt đường."}, {"ja": "パッチング<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>路<rt>ろ</rt></ruby><ruby>面<rt>めん</rt></ruby>に<ruby>生<rt>しょう</rt></ruby>じたひび<ruby>割<rt>わ</rt></ruby>れにシール<ruby>材<rt>ざい</rt></ruby>を<ruby>充<rt>じゅう</rt></ruby><ruby>塡<rt>てん</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp vá (パッチング工法): bơm vật liệu trám vào các vết nứt trên mặt đường."}, {"ja": "オーバーレイ<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>不<rt>ふ</rt></ruby><ruby>良<rt>りょう</rt></ruby>な<ruby>一<rt>いち</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>分<rt>ぶん</rt></ruby>や<ruby>全<rt>すべ</rt></ruby>てを<ruby>取<rt>と</rt></ruby>り<ruby>除<rt>のぞ</rt></ruby>き，<ruby>新<rt>あたら</rt></ruby>しい<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp phủ lớp (オーバーレイ工法): đào bỏ một phần hoặc toàn bộ mặt đường hư hỏng và làm mặt đường mới."}, {"ja": "<ruby>打<rt>うち</rt></ruby><ruby>換<rt>か</rt></ruby>え<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>既<rt>き</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>上<rt>じょう</rt></ruby>にアスファルト<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>層<rt>そう</rt></ruby>を<ruby>重<rt>かさ</rt></ruby>ねる<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp thay mới (打換え工法): trải chồng thêm lớp hỗn hợp nhựa lên mặt đường hiện có."}]'::jsonb,
  0,
  'Đáp án (1) là phát biểu thích hợp.
(1) Đúng: 切削工法 dùng máy cào phần nhô cao để làm phẳng mặt đường.
(2) Sai: bơm chất trám vào vết nứt là シール材注入工法; パッチング là vá, lấp ổ gà, chỗ lõm cục bộ.
(3) Sai: đó là mô tả 打換え工法.
(4) Sai: đó là mô tả オーバーレイ工法.
Từ vựng:
• 切削 (せっさく): Cào bóc
• 段差 (だんさ): Chênh cao
• 打換え (うちかえ): Đào bỏ làm lại
• 既設舗装 (きせつほそう): Mặt đường hiện có
• ひび割れ (ひびわれ): Vết nứt',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 26);

-- No.27
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 27, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のコンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>における<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>留<rt>りゅう</rt></ruby><ruby>意<rt>い</rt></ruby><ruby>点<rt>てん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Phát biểu nào sau đây về những điểm cần lưu ý khi thi công mặt đường bê tông xi măng là KHÔNG thích hợp?',
  '[{"ja": "コンクリートの<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>みでは，<ruby>均<rt>きん</rt></ruby><ruby>一<rt>いつ</rt></ruby>に<ruby>隅<rt>すみ</rt></ruby><ruby>々<rt>ずみ</rt></ruby>まで<ruby>敷<rt>し</rt></ruby>き<ruby>広<rt>ひろ</rt></ruby>げ，フィニッシャあるいは<ruby>平<rt>へい</rt></ruby><ruby>板<rt>ばん</rt></ruby><ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>等<rt>など</rt></ruby>で<ruby>締<rt>し</rt></ruby>め<ruby>固<rt>かた</rt></ruby>める。", "vi": "Khi đổ bê tông, rải đều đến mọi góc rồi đầm chặt bằng máy rải hoàn thiện (フィニッシャ) hoặc đầm bàn rung, v.v."}, {"ja": "<ruby>打<rt>う</rt></ruby>ち<ruby>込<rt>こ</rt></ruby>んだコンクリートの<ruby>最<rt>さい</rt></ruby><ruby>終<rt>しゅう</rt></ruby><ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げでは，<ruby>表<rt>ひょう</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>水<rt>みず</rt></ruby><ruby>光<rt>びか</rt></ruby>りが<ruby>消<rt>き</rt></ruby>える<ruby>前<rt>まえ</rt></ruby>に，ほうきやブラシ<ruby>等<rt>など</rt></ruby>で<ruby>粗<rt>そ</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げをする。", "vi": "Khi hoàn thiện cuối cùng, tạo nhám bằng chổi hoặc bàn chải trước khi lớp nước bóng trên mặt biến mất."}, {"ja": "コンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>横<rt>よこ</rt></ruby><ruby>目<rt>め</rt></ruby><ruby>地<rt>じ</rt></ruby>には，<ruby>膨<rt>ぼう</rt></ruby><ruby>張<rt>ちょう</rt></ruby><ruby>目<rt>め</rt></ruby><ruby>地<rt>じ</rt></ruby>と<ruby>収<rt>しゅう</rt></ruby><ruby>縮<rt>しゅく</rt></ruby>に<ruby>対<rt>たい</rt></ruby><ruby>応<rt>おう</rt></ruby>するダミー<ruby>目<rt>め</rt></ruby><ruby>地<rt>じ</rt></ruby>を<ruby>設<rt>もう</rt></ruby>ける。", "vi": "Khe ngang của mặt đường bê tông gồm khe giãn và khe co giả (ダミー目地) để đáp ứng co ngót."}, {"ja": "<ruby>表<rt>ひょう</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げの<ruby>終<rt>お</rt></ruby>わった<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>版<rt>ばん</rt></ruby>は，<ruby>乾<rt>かん</rt></ruby><ruby>燥<rt>そう</rt></ruby>から<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>し，<ruby>所<rt>しょ</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>に<ruby>達<rt>たっ</rt></ruby>してから<ruby>交<rt>こう</rt></ruby><ruby>通<rt>つう</rt></ruby><ruby>開<rt>かい</rt></ruby><ruby>放<rt>ほう</rt></ruby>する。", "vi": "Tấm mặt đường đã hoàn thiện mặt được bảo vệ khỏi khô, chỉ thông xe sau khi đạt cường độ quy định."}]'::jsonb,
  1,
  'Đáp án (2) là phát biểu KHÔNG thích hợp.
(2) Sai: tạo nhám phải làm sau khi lớp nước bóng trên mặt đã biến mất; làm sớm thì vết nhám bị sụt, mặt đường yếu.
(1) Đúng: cần rải đều và đầm kỹ để không rỗ, phân tầng.
(3) Đúng: khe ngang gồm 膨張目地 và khe co dạng giả.
(4) Đúng: phải bảo dưỡng ẩm và chỉ thông xe khi đủ cường độ.
Từ vựng:
• 打込み (うちこみ): Đổ bê tông
• 水光り (みずびかり): Lớp nước bóng trên mặt
• 粗面仕上げ (そめんしあげ): Hoàn thiện tạo nhám
• 目地 (めじ): Khe nối
• 交通開放 (こうつうかいほう): Thông xe',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 27);

-- No.28
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 28, '専門土木',
  'ダムに<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Phát biểu nào sau đây về đập là THÍCH HỢP?',
  '[{"ja": "RCDコンクリートを<ruby>打<rt>だ</rt></ruby><ruby>設<rt>せつ</rt></ruby>するRCD <ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>では，<ruby>水<rt>すい</rt></ruby><ruby>和<rt>わ</rt></ruby><ruby>発<rt>はつ</rt></ruby><ruby>熱<rt>ねつ</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きく，パイプクーリングによる<ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby>が<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>である。", "vi": "Trong phương pháp RCD đổ bê tông RCD, nhiệt thuỷ hoá lớn nên thường bảo dưỡng bằng làm mát qua đường ống (パイプクーリング)."}, {"ja": "ダムの<ruby>転<rt>てん</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>比<rt>ひ</rt></ruby><ruby>較<rt>かく</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>川<rt>かわ</rt></ruby><ruby>幅<rt>はば</rt></ruby>が<ruby>狭<rt>せま</rt></ruby>く<ruby>流<rt>りゅう</rt></ruby><ruby>量<rt>りょう</rt></ruby>が<ruby>少<rt>すく</rt></ruby>ない<ruby>日<rt>に</rt></ruby><ruby>本<rt>ほん</rt></ruby>の<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>では，<ruby>仮<rt>かり</rt></ruby><ruby>排<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby>トンネル<ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>が<ruby>多<rt>おお</rt></ruby>く<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Công trình dẫn dòng (転流工) của đập, ở các sông Nhật Bản có lòng tương đối hẹp và lưu lượng nhỏ, thường dùng phương thức đường hầm thoát nước tạm."}, {"ja": "<ruby>重<rt>じゅう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>式<rt>しき</rt></ruby>コンクリートダムは，<ruby>水<rt>すい</rt></ruby><ruby>圧<rt>あつ</rt></ruby>の<ruby>大<rt>だい</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>分<rt>ぶん</rt></ruby>を<ruby>両<rt>りょう</rt></ruby><ruby>岸<rt>がん</rt></ruby>の<ruby>岩<rt>がん</rt></ruby><ruby>盤<rt>ばん</rt></ruby>に<ruby>伝<rt>つた</rt></ruby>えることにより<ruby>水<rt>すい</rt></ruby><ruby>圧<rt>あつ</rt></ruby>を<ruby>支<rt>ささ</rt></ruby>える<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>のダムである。", "vi": "Đập bê tông trọng lực chống áp lực nước bằng cách truyền phần lớn áp lực nước vào nền đá hai bên bờ."}, {"ja": "<ruby>中<rt>ちゅう</rt></ruby><ruby>央<rt>おう</rt></ruby>コア<ruby>型<rt>がた</rt></ruby>ロックフィルダムは，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>に<ruby>堤<rt>てい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>中<rt>ちゅう</rt></ruby><ruby>央<rt>おう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>のコア<ruby>材<rt>ざい</rt></ruby>に，<ruby>砂<rt>さ</rt></ruby><ruby>礫<rt>れき</rt></ruby>や<ruby>岩<rt>がん</rt></ruby><ruby>石<rt>せき</rt></ruby>など<ruby>半<rt>はん</rt></ruby><ruby>透<rt>とう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>性<rt>せい</rt></ruby>の<ruby>土<rt>ど</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いる。", "vi": "Đập đá đổ lõi giữa thường dùng vật liệu đất bán thấm như cát sỏi, đá cho phần lõi ở giữa thân đập."}]'::jsonb,
  1,
  'Đáp án (2) là phát biểu thích hợp.
(2) Đúng: sông hẹp, lưu lượng nhỏ thì đào đường hầm qua núi hai bên để dẫn dòng là phổ biến.
(1) Sai: bê tông RCD ít xi măng, nhiệt thuỷ hoá nhỏ, thường không cần làm mát bằng đường ống.
(3) Sai: truyền lực vào hai bờ là đập vòm (アーチ式); đập trọng lực chống lại bằng trọng lượng bản thân.
(4) Sai: lõi phải dùng vật liệu chống thấm (遮水性, đất sét); vật liệu bán thấm dùng cho tầng lọc.
Từ vựng:
• 転流工 (てんりゅうこう): Công trình dẫn dòng
• 仮排水トンネル (かりはいすいトンネル): Hầm thoát nước tạm
• 水和発熱 (すいわはつねつ): Toả nhiệt thuỷ hoá
• 重力式 (じゅうりょくしき): Kiểu trọng lực
• 堤体 (ていたい): Thân đập',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 28);

-- No.29
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 29, '専門土木',
  '<ruby>山<rt>さん</rt></ruby><ruby>岳<rt>がく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>によるトンネルの<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Phát biểu nào sau đây về đào hầm theo phương pháp hầm qua núi (山岳工法) là KHÔNG thích hợp?',
  '[{"ja": "<ruby>全<rt>ぜん</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，トンネルの<ruby>全<rt>ぜん</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>を<ruby>一<rt>いち</rt></ruby><ruby>度<rt>ど</rt></ruby>に<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp đào toàn tiết diện là đào toàn bộ mặt cắt hầm một lần."}, {"ja": "ベンチカット<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>にトンネル<ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>を<ruby>上<rt>うえ</rt></ruby><ruby>半<rt>はん</rt></ruby><ruby>分<rt>ぶん</rt></ruby>と<ruby>下<rt>した</rt></ruby><ruby>半<rt>はん</rt></ruby><ruby>分<rt>ぶん</rt></ruby>に<ruby>分<rt>わ</rt></ruby>けて<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp đào bậc thang (ベンチカット) thường chia mặt cắt hầm thành nửa trên và nửa dưới để đào."}, {"ja": "<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>は，<ruby>余<rt>よ</rt></ruby><ruby>掘<rt>ぼ</rt></ruby>りが<ruby>多<rt>おお</rt></ruby>いという<ruby>短<rt>たん</rt></ruby><ruby>所<rt>しょ</rt></ruby>がある。", "vi": "Đào bằng máy có nhược điểm là đào vượt (余掘り) nhiều."}, {"ja": "<ruby>発<rt>はっ</rt></ruby><ruby>破<rt>ぱ</rt></ruby><ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>は，<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>や<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きいという<ruby>短<rt>たん</rt></ruby><ruby>所<rt>しょ</rt></ruby>がある。", "vi": "Đào bằng nổ mìn có nhược điểm là tiếng ồn và chấn động lớn."}]'::jsonb,
  2,
  'Đáp án (3) là phát biểu KHÔNG thích hợp.
(3) Sai: đào bằng máy cho mặt đào gọn, ít đào vượt và ít làm xáo trộn địa tầng; đào vượt nhiều là nhược điểm của nổ mìn.
(1) Đúng: 全断面工法 áp dụng cho địa chất ổn định hoặc hầm nhỏ.
(2) Đúng: chia nửa trên, nửa dưới giúp giữ ổn định gương hầm.
(4) Đúng: nổ mìn gây ồn và rung mạnh.
Từ vựng:
• 山岳工法 (さんがくこうほう): Phương pháp hầm qua núi
• 全断面 (ぜんだんめん): Toàn tiết diện
• 余掘り (よぼり): Đào vượt
• 発破 (はっぱ): Nổ mìn
• 短所 (たんしょ): Nhược điểm',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 29);

-- No.30
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 30, '専門土木',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>は，<ruby>傾<rt>けい</rt></ruby><ruby>斜<rt>しゃ</rt></ruby><ruby>型<rt>がた</rt></ruby><ruby>海<rt>かい</rt></ruby><ruby>岸<rt>がん</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>を<ruby>示<rt>しめ</rt></ruby>したものである。<ruby>図<rt>ず</rt></ruby>のイ〜ハの<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>名<rt>めい</rt></ruby><ruby>称<rt>しょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Hình dưới thể hiện cấu tạo đê biển mái nghiêng. Tổ hợp tên bộ phận (イ)～(ハ) trong hình, tổ hợp nào THÍCH HỢP?',
  '[{"ja": "イ：<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby>　ロ：<ruby>根<rt>ね</rt></ruby><ruby>固<rt>がため</rt></ruby><ruby>工<rt>こう</rt></ruby>　ハ：<ruby>表<rt>おもて</rt></ruby><ruby>法<rt>のり</rt></ruby><ruby>被<rt>ひ</rt></ruby><ruby>覆<rt>ふく</rt></ruby><ruby>工<rt>こう</rt></ruby>", "vi": "(イ) Công trình móng　(ロ) Gia cố chân　(ハ) Lớp phủ mái trước"}, {"ja": "イ：<ruby>根<rt>ね</rt></ruby><ruby>固<rt>がため</rt></ruby><ruby>工<rt>こう</rt></ruby>　ロ：<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby>　ハ：<ruby>波<rt>なみ</rt></ruby><ruby>返<rt>がえ</rt></ruby>し<ruby>工<rt>こう</rt></ruby>", "vi": "(イ) Gia cố chân　(ロ) Công trình móng　(ハ) Tường hắt sóng"}, {"ja": "イ：<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby>　ロ：<ruby>根<rt>ね</rt></ruby><ruby>固<rt>がため</rt></ruby><ruby>工<rt>こう</rt></ruby>　ハ：<ruby>波<rt>なみ</rt></ruby><ruby>返<rt>がえ</rt></ruby>し<ruby>工<rt>こう</rt></ruby>", "vi": "(イ) Công trình móng　(ロ) Gia cố chân　(ハ) Tường hắt sóng"}, {"ja": "イ：<ruby>根<rt>ね</rt></ruby><ruby>固<rt>がため</rt></ruby><ruby>工<rt>こう</rt></ruby>　ロ：<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby>　ハ：<ruby>表<rt>おもて</rt></ruby><ruby>法<rt>のり</rt></ruby><ruby>被<rt>ひ</rt></ruby><ruby>覆<rt>ふく</rt></ruby><ruby>工<rt>こう</rt></ruby>", "vi": "(イ) Gia cố chân　(ロ) Công trình móng　(ハ) Lớp phủ mái trước"}]'::jsonb,
  1,
  'Đáp án (2) là tổ hợp thích hợp.
(2) Đúng: (イ) khối đá xếp trước chân đê là 根固工; (ロ) khối bê tông đỡ mái kèm cừ là 基礎工; (ハ) phần cong trên đỉnh là 波返し工.
(1) Sai: (イ) và (ロ) bị đảo, (ハ) ở đỉnh đê là tường hắt sóng chứ không phải lớp phủ mái.
(3) Sai: (イ) và (ロ) bị đảo.
(4) Sai: (ハ) không phải 表法被覆工; lớp phủ mái trước là mặt dốc phía biển.
Từ vựng:
• 海岸堤防 (かいがんていぼう): Đê biển
• 根固工 (ねがためこう): Gia cố chân
• 基礎工 (きそこう): Công trình móng
• 波返し工 (なみがえしこう): Tường hắt sóng
• 表法被覆工 (おもてのりひふくこう): Lớp phủ mái phía biển',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R6-2/q30.png'
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 30);

-- No.31
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 31, '専門土木',
  'ケーソン<ruby>式<rt>しき</rt></ruby><ruby>混<rt>こん</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>堤<rt>てい</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Phát biểu nào sau đây về thi công đê chắn sóng hỗn hợp kiểu thùng chìm (ケーソン式混成堤) là KHÔNG thích hợp?',
  '[{"ja": "ケーソンは，<ruby>海<rt>かい</rt></ruby><ruby>面<rt>めん</rt></ruby>が<ruby>常<rt>つね</rt></ruby>におだやかで，<ruby>大<rt>おお</rt></ruby><ruby>型<rt>がた</rt></ruby><ruby>起<rt>き</rt></ruby><ruby>重<rt>じゅう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>船<rt>せん</rt></ruby>が<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>できるなら，<ruby>進<rt>しん</rt></ruby><ruby>水<rt>すい</rt></ruby>したケーソンを<ruby>据<rt>すえ</rt></ruby><ruby>付<rt>つ</rt></ruby>け<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>までえい<ruby>航<rt>こう</rt></ruby>して<ruby>据<rt>す</rt></ruby>え<ruby>付<rt>つ</rt></ruby>けることができる。", "vi": "Nếu mặt biển luôn yên và dùng được tàu cần cẩu cỡ lớn, có thể lai dắt thùng chìm đã hạ thuỷ đến vị trí và lắp đặt."}, {"ja": "ケーソンの<ruby>底<rt>てい</rt></ruby><ruby>面<rt>めん</rt></ruby>が<ruby>据<rt>すえ</rt></ruby><ruby>付<rt>つ</rt></ruby>け<ruby>面<rt>めん</rt></ruby>に<ruby>近<rt>ちか</rt></ruby>づいたら，<ruby>注<rt>ちゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>を<ruby>一<rt>いち</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>止<rt>と</rt></ruby>め，<ruby>潜<rt>せん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>士<rt>し</rt></ruby>によって<ruby>正<rt>せい</rt></ruby><ruby>確<rt>かく</rt></ruby>な<ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>を<ruby>決<rt>き</rt></ruby>めたのち，<ruby>再<rt>ふたた</rt></ruby>び<ruby>注<rt>ちゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>して<ruby>正<rt>ただ</rt></ruby>しく<ruby>据<rt>す</rt></ruby>え<ruby>付<rt>つ</rt></ruby>ける。", "vi": "Khi đáy thùng chìm gần tới mặt đặt, tạm ngừng bơm nước vào, nhờ thợ lặn xác định vị trí chính xác rồi bơm nước tiếp để đặt đúng."}, {"ja": "<ruby>据<rt>す</rt></ruby>え<ruby>付<rt>つ</rt></ruby>けたケーソンは，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>に<ruby>起<rt>き</rt></ruby><ruby>重<rt>じゅう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>船<rt>せん</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>して，<ruby>内<rt>ない</rt></ruby><ruby>部<rt>ぶ</rt></ruby>に<ruby>中<rt>なか</rt></ruby><ruby>詰<rt>づ</rt></ruby>め<ruby>材<rt>ざい</rt></ruby>を<ruby>投<rt>とう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>し，ケーソンの<ruby>質<rt>しつ</rt></ruby><ruby>量<rt>りょう</rt></ruby>を<ruby>増<rt>ま</rt></ruby>し，<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>高<rt>たか</rt></ruby>める。", "vi": "Thùng chìm đã đặt thường được dùng tàu cần cẩu để đổ vật liệu chèn vào bên trong, tăng khối lượng và độ ổn định."}, {"ja": "ケーソンの<ruby>中<rt>なか</rt></ruby><ruby>詰<rt>づ</rt></ruby>め<ruby>後<rt>ご</rt></ruby>は，<ruby>波<rt>なみ</rt></ruby>により<ruby>中<rt>なか</rt></ruby><ruby>詰<rt>づ</rt></ruby>め<ruby>材<rt>ざい</rt></ruby>が<ruby>洗<rt>あら</rt></ruby>い<ruby>流<rt>なが</rt></ruby>されないように，ケーソンの<ruby>蓋<rt>ふた</rt></ruby>となるコンクリートを<ruby>打<rt>だ</rt></ruby><ruby>設<rt>せつ</rt></ruby>する。", "vi": "Sau khi chèn vật liệu vào thùng chìm, đổ bê tông nắp để sóng không cuốn trôi vật liệu chèn."}]'::jsonb,
  2,
  'Đáp án (3) là phát biểu KHÔNG thích hợp.
(3) Sai: vật liệu chèn (cát, đá) thường được đổ bằng tàu có gầu ngoạm (ガット船), không phải tàu cần cẩu; và phải chèn ngay sau khi đặt.
(1) Đúng: biển yên thì có thể lai dắt và lắp đặt ngay sau khi hạ thuỷ.
(2) Đúng: tạm ngừng bơm để chỉnh vị trí rồi mới hạ tiếp là đúng quy trình.
(4) Đúng: 蓋コンクリート giữ vật liệu chèn không bị sóng moi ra.
Từ vựng:
• 混成堤 (こんせいてい): Đê chắn sóng hỗn hợp
• 進水 (しんすい): Hạ thuỷ
• 据付け (すえつけ): Lắp đặt
• 中詰め材 (なかづめざい): Vật liệu chèn trong
• 潜水士 (せんすいし): Thợ lặn',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 31);

-- No.32
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 32, '専門土木',
  '<ruby>鉄<rt>てつ</rt></ruby><ruby>道<rt>どう</rt></ruby>の「<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby>の<ruby>用<rt>よう</rt></ruby><ruby>語<rt>ご</rt></ruby>」と「<ruby>説<rt>せつ</rt></ruby><ruby>明<rt>めい</rt></ruby>」に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。
［<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby>の<ruby>用<rt>よう</rt></ruby><ruby>語<rt>ご</rt></ruby>］［<ruby>説<rt>せつ</rt></ruby><ruby>明<rt>めい</rt></ruby>］',
  'Trong các tổ hợp "thuật ngữ đường ray" và "giải thích" dưới đây của đường sắt, tổ hợp nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>緩<rt>かん</rt></ruby><ruby>和<rt>わ</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>　…　<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>の<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby>を<ruby>円<rt>えん</rt></ruby><ruby>滑<rt>かつ</rt></ruby>にするため<ruby>直<rt>ちょく</rt></ruby><ruby>線<rt>せん</rt></ruby>と<ruby>円<rt>えん</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>，<ruby>又<rt>また</rt></ruby>は<ruby>二<rt>ふた</rt></ruby>つの<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>間<rt>かん</rt></ruby>をゆるやかにつなぐ<ruby>特<rt>とく</rt></ruby><ruby>殊<rt>しゅ</rt></ruby>な<ruby>線<rt>せん</rt></ruby><ruby>形<rt>けい</rt></ruby>のこと", "vi": "Đường cong hoà hoãn (緩和曲線) … đoạn tuyến đặc biệt nối êm giữa đường thẳng và đường cong tròn, hoặc giữa hai đường cong, để tàu chạy êm"}, {"ja": "カント　…　<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>が<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>を<ruby>通<rt>つう</rt></ruby><ruby>過<rt>か</rt></ruby>するときに<ruby>遠<rt>えん</rt></ruby><ruby>心<rt>しん</rt></ruby><ruby>力<rt>りょく</rt></ruby>により<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>が<ruby>外<rt>がい</rt></ruby><ruby>方<rt>ほう</rt></ruby>に<ruby>転<rt>てん</rt></ruby><ruby>倒<rt>とう</rt></ruby>することを<ruby>防<rt>ふせ</rt></ruby>ぐために<ruby>外<rt>そと</rt></ruby><ruby>側<rt>がわ</rt></ruby>のレールを<ruby>低<rt>ひく</rt></ruby>くすること", "vi": "Siêu cao (カント) … hạ thấp ray phía ngoài để tránh toa xe bị lật ra ngoài do lực ly tâm khi qua đường cong"}, {"ja": "バラスト<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby>　…　<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>上<rt>うえ</rt></ruby>にバラストを<ruby>敷<rt>し</rt></ruby>き，その<ruby>上<rt>うえ</rt></ruby>にマクラギに<ruby>固<rt>こ</rt></ruby><ruby>定<rt>てい</rt></ruby>したレールを<ruby>敷<rt>ふ</rt></ruby><ruby>設<rt>せつ</rt></ruby>した<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby>のこと", "vi": "Đường ray trên đá ba lát (バラスト軌道) … đường ray gồm ba lát rải trên nền, phía trên đặt ray đã cố định vào tà vẹt"}, {"ja": "スラック　…　<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>間<rt>かん</rt></ruby>において<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>が<ruby>円<rt>えん</rt></ruby><ruby>滑<rt>かつ</rt></ruby>に<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby>するために，<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>の<ruby>軌<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>内<rt>うち</rt></ruby><ruby>側<rt>がわ</rt></ruby>に<ruby>広<rt>ひろ</rt></ruby>げた<ruby>拡<rt>かく</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>量<rt>りょう</rt></ruby>のこと", "vi": "Mở rộng khổ (スラック) … lượng khổ đường được nới rộng về phía trong ở đoạn cong để toa xe chạy êm"}]'::jsonb,
  1,
  'Đáp án (2) là tổ hợp KHÔNG thích hợp.
(2) Sai: カント là nâng cao ray phía ngoài (không phải hạ thấp) để cân bằng lực ly tâm.
(1) Đúng: 緩和曲線 giúp bán kính và siêu cao thay đổi dần.
(3) Đúng: đây là kết cấu đường ray ba lát thông thường.
(4) Đúng: スラック nới khổ bằng cách dịch ray phía trong đường cong.
Từ vựng:
• 軌道 (きどう): Đường ray
• 緩和曲線 (かんわきょくせん): Đường cong hoà hoãn
• 遠心力 (えんしんりょく): Lực ly tâm
• 軌間 (きかん): Khổ đường sắt
• 敷設 (ふせつ): Lắp đặt, rải (đường ray)',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 32);

-- No.33
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 33, '専門土木',
  '<ruby>鉄<rt>てつ</rt></ruby><ruby>道<rt>どう</rt></ruby>の<ruby>営<rt>えい</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>及<rt>およ</rt></ruby>びこれに<ruby>近<rt>きん</rt></ruby><ruby>接<rt>せつ</rt></ruby>した<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Phát biểu nào sau đây về thi công trên tuyến đường sắt đang khai thác và gần đó là KHÔNG thích hợp?',
  '[{"ja": "<ruby>保<rt>ほ</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>指<rt>し</rt></ruby><ruby>揮<rt>き</rt></ruby><ruby>者<rt>しゃ</rt></ruby>と<ruby>相<rt>そう</rt></ruby><ruby>談<rt>だん</rt></ruby>し，<ruby>事<rt>じ</rt></ruby><ruby>故<rt>こ</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>責<rt>せき</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>を<ruby>指<rt>し</rt></ruby><ruby>導<rt>どう</rt></ruby>し，<ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>運<rt>うん</rt></ruby><ruby>行<rt>こう</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>する。", "vi": "Người quản lý bảo an (保安管理者) trao đổi với người chỉ huy công trường, chỉ đạo người chịu trách nhiệm phòng tai nạn để bảo đảm tàu chạy an toàn."}, {"ja": "<ruby>重<rt>じゅう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>による<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>は，<ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby>の<ruby>近<rt>きん</rt></ruby><ruby>接<rt>せつ</rt></ruby>から<ruby>通<rt>つう</rt></ruby><ruby>過<rt>か</rt></ruby>の<ruby>完<rt>かん</rt></ruby><ruby>了<rt>りょう</rt></ruby>まで<ruby>接<rt>せっ</rt></ruby><ruby>触<rt>しょく</rt></ruby>を<ruby>避<rt>さ</rt></ruby>けて<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Công việc bằng máy hạng nặng phải được tiến hành sao cho tránh va chạm, từ lúc tàu đến gần cho đến khi tàu qua hết."}, {"ja": "<ruby>信<rt>しん</rt></ruby><ruby>号<rt>ごう</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>間<rt>かん</rt></ruby>のときは，バール・スパナ・スチールテープ<ruby>等<rt>など</rt></ruby>の<ruby>金<rt>きん</rt></ruby><ruby>属<rt>ぞく</rt></ruby>によるショートを<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>する。", "vi": "Ở khu gian có tín hiệu, phải phòng chống chập mạch do đồ kim loại như xà beng, cờ lê, thước thép, v.v."}, {"ja": "<ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby><ruby>見<rt>み</rt></ruby><ruby>張<rt>はり</rt></ruby><ruby>員<rt>いん</rt></ruby>は，<ruby>信<rt>しん</rt></ruby><ruby>号<rt>ごう</rt></ruby><ruby>炎<rt>えん</rt></ruby><ruby>管<rt>かん</rt></ruby>・<ruby>合<rt>あい</rt></ruby><ruby>図<rt>ず</rt></ruby><ruby>灯<rt>とう</rt></ruby>・<ruby>呼<rt>よび</rt></ruby><ruby>笛<rt>こ</rt></ruby>・<ruby>時<rt>と</rt></ruby><ruby>計<rt>けい</rt></ruby>・<ruby>時<rt>じ</rt></ruby><ruby>刻<rt>こく</rt></ruby><ruby>表<rt>ひょう</rt></ruby>・<ruby>緊<rt>きん</rt></ruby><ruby>急<rt>きゅう</rt></ruby><ruby>連<rt>れん</rt></ruby><ruby>絡<rt>らく</rt></ruby><ruby>表<rt>ひょう</rt></ruby>を<ruby>携<rt>けい</rt></ruby><ruby>帯<rt>たい</rt></ruby>しなければならない。", "vi": "Người cảnh giới tàu (列車見張員) phải mang theo pháo hiệu, đèn hiệu, còi, đồng hồ, bảng giờ tàu và bảng liên lạc khẩn cấp."}]'::jsonb,
  1,
  'Đáp án (2) là phát biểu KHÔNG thích hợp.
(2) Sai: từ lúc tàu đến gần cho đến khi qua hết phải tạm dừng công việc bằng máy hạng nặng, không được vừa làm vừa tránh.
(1) Đúng: 保安管理者 phối hợp và chỉ đạo để giữ an toàn chạy tàu.
(3) Đúng: kim loại nối hai ray làm chập mạch ray, khiến tín hiệu hoạt động sai.
(4) Đúng: đây là các vật dụng người cảnh giới phải mang.
Từ vựng:
• 営業線 (えいぎょうせん): Tuyến đang khai thác
• 近接工事 (きんせつこうじ): Thi công lân cận
• 列車見張員 (れっしゃみはりいん): Người cảnh giới tàu
• 接触 (せっしょく): Va chạm
• 携帯 (けいたい): Mang theo',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 33);

-- No.34
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 34, '専門土木',
  'シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Phát biểu nào sau đây về phương pháp khiên đào (シールド工法) là KHÔNG thích hợp?',
  '[{"ja": "<ruby>土<rt>ど</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>式<rt>しき</rt></ruby>シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>切<rt>きり</rt></ruby><ruby>羽<rt>は</rt></ruby>の<ruby>土<rt>ど</rt></ruby><ruby>圧<rt>あつ</rt></ruby>と<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>が<ruby>平<rt>へい</rt></ruby><ruby>衡<rt>こう</rt></ruby>を<ruby>保<rt>たも</rt></ruby>ちながら<ruby>掘<rt>くっ</rt></ruby><ruby>進<rt>しん</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Khiên cân bằng áp lực đất (土圧式) vừa đào tiến vừa giữ cân bằng giữa áp lực đất tại gương và đất đã đào."}, {"ja": "<ruby>土<rt>ど</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>式<rt>しき</rt></ruby>シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，スクリューコンベアで<ruby>排<rt>はい</rt></ruby><ruby>土<rt>ど</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Khiên cân bằng áp lực đất thải đất bằng băng tải trục vít (スクリューコンベア)."}, {"ja": "<ruby>泥<rt>でい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>式<rt>しき</rt></ruby>シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>切<rt>きり</rt></ruby><ruby>羽<rt>は</rt></ruby>に<ruby>設<rt>もう</rt></ruby>けた<ruby>隔<rt>かく</rt></ruby><ruby>壁<rt>へき</rt></ruby><ruby>内<rt>ない</rt></ruby>に<ruby>泥<rt>でい</rt></ruby><ruby>水<rt>すい</rt></ruby>を<ruby>循<rt>じゅん</rt></ruby><ruby>環<rt>かん</rt></ruby>させ，<ruby>切<rt>きり</rt></ruby><ruby>羽<rt>は</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>を<ruby>保<rt>たも</rt></ruby>つ<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Khiên dung dịch (泥水式) tuần hoàn dung dịch bùn trong khoang sau vách ngăn ở gương để giữ ổn định gương hầm."}, {"ja": "<ruby>泥<rt>でい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>式<rt>しき</rt></ruby>シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>切<rt>せっ</rt></ruby><ruby>削<rt>さく</rt></ruby>された<ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>をベルトコンベアにより<ruby>坑<rt>こう</rt></ruby><ruby>外<rt>がい</rt></ruby>に<ruby>輸<rt>ゆ</rt></ruby><ruby>送<rt>そう</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Khiên dung dịch vận chuyển đất đá đã cắt ra ngoài hầm bằng băng tải."}]'::jsonb,
  3,
  'Đáp án (4) là phát biểu KHÔNG thích hợp.
(4) Sai: 泥水式 vận chuyển đất hoà trong dung dịch bằng đường ống (bơm thuỷ lực, 流体輸送), không dùng băng tải.
(1) Đúng: 土圧式 dùng đất đào chứa đầy buồng để chống áp lực gương.
(2) Đúng: trục vít vừa thải đất vừa điều chỉnh áp lực buồng.
(3) Đúng: dung dịch có áp giữ gương không sụt.
Từ vựng:
• 切羽 (きりは): Gương hầm
• 掘進 (くっしん): Đào tiến
• 隔壁 (かくへき): Vách ngăn
• 泥水 (でいすい): Dung dịch bùn
• 坑外 (こうがい): Ngoài hầm',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 34);

-- No.35
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 35, '専門土木',
  '<ruby>上<rt>じょう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>道<rt>どう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いる<ruby>配<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>管<rt>かん</rt></ruby>と<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>の<ruby>特<rt>とく</rt></ruby><ruby>徴<rt>ちょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Phát biểu nào sau đây về đặc điểm ống phân phối và mối nối dùng cho cấp nước là KHÔNG thích hợp?',
  '[{"ja": "ダクタイル<ruby>鋳<rt>ちゅう</rt></ruby><ruby>鉄<rt>てつ</rt></ruby><ruby>管<rt>かん</rt></ruby>は，<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>に<ruby>関<rt>かか</rt></ruby>わらず<ruby>異<rt>い</rt></ruby><ruby>形<rt>けい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>護<rt>ご</rt></ruby>を<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>としない。", "vi": "Ống gang dẻo (ダクタイル鋳鉄管) không cần biện pháp neo giữ phụ kiện ống (異形管防護), bất kể loại mối nối."}, {"ja": "<ruby>鋼<rt>こう</rt></ruby><ruby>管<rt>かん</rt></ruby>は，<ruby>溶<rt>よう</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>によって<ruby>管<rt>かん</rt></ruby>を<ruby>一<rt>いっ</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>化<rt>か</rt></ruby>するため，<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>変<rt>へん</rt></ruby><ruby>動<rt>どう</rt></ruby>に<ruby>対<rt>たい</rt></ruby><ruby>応<rt>おう</rt></ruby>できる。", "vi": "Ống thép được liền khối bằng mối nối hàn nên thích ứng được với biến động của nền đất."}, {"ja": "<ruby>硬<rt>こう</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>塩<rt>えん</rt></ruby><ruby>化<rt>か</rt></ruby>ビニル<ruby>管<rt>かん</rt></ruby>は，<ruby>接<rt>せっ</rt></ruby><ruby>着<rt>ちゃく</rt></ruby>した<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>の<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>や<ruby>水<rt>すい</rt></ruby><ruby>密<rt>みつ</rt></ruby><ruby>性<rt>せい</rt></ruby>に<ruby>注<rt>ちゅう</rt></ruby><ruby>意<rt>い</rt></ruby>する。", "vi": "Ống PVC cứng cần chú ý cường độ và độ kín nước của mối nối dán keo."}, {"ja": "ポリエチレン<ruby>管<rt>かん</rt></ruby>は，<ruby>雨<rt>う</rt></ruby><ruby>天<rt>てん</rt></ruby><ruby>時<rt>じ</rt></ruby>や<ruby>湧<rt>ゆう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>における<ruby>融<rt>ゆう</rt></ruby><ruby>着<rt>ちゃく</rt></ruby><ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>が<ruby>難<rt>むずか</rt></ruby>しい。", "vi": "Ống polyethylene khó thi công mối nối hàn nhiệt khi trời mưa hoặc nền có nước ngầm chảy ra."}]'::jsonb,
  0,
  'Đáp án (1) là phát biểu KHÔNG thích hợp.
(1) Sai: trừ mối nối chống tuột (離脱防止継手), ống gang dẻo phải làm 異形管防護 (khối bê tông đỡ) tại cút, tê… để chống tuột do lực không cân bằng.
(2) Đúng: mối hàn làm tuyến ống liền khối, chịu được biến dạng nền nhờ độ dẻo.
(3) Đúng: mối dán phụ thuộc chất lượng thi công nên phải chú ý.
(4) Đúng: hàn nhiệt cần bề mặt khô ráo nên khó làm khi mưa, có nước.
Từ vựng:
• 配水管 (はいすいかん): Ống phân phối nước
• 継手 (つぎて): Mối nối
• 異形管 (いけいかん): Phụ kiện ống (cút, tê)
• 融着 (ゆうちゃく): Hàn nhiệt
• 水密性 (すいみつせい): Độ kín nước',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 35);

-- No.36
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 36, '専門土木',
  '<ruby>下<rt>げ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>渠<rt>きょ</rt></ruby>の<ruby>剛<rt>ごう</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>管<rt>かん</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>における「<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>分<rt>ぶん</rt></ruby>（<ruby>代<rt>だい</rt></ruby><ruby>表<rt>ひょう</rt></ruby><ruby>的<rt>てき</rt></ruby>な<ruby>土<rt>ど</rt></ruby><ruby>質<rt>しつ</rt></ruby>）」と「<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>」に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。
［<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>分<rt>ぶん</rt></ruby>（<ruby>代<rt>だい</rt></ruby><ruby>表<rt>ひょう</rt></ruby><ruby>的<rt>てき</rt></ruby>な<ruby>土<rt>ど</rt></ruby><ruby>質<rt>しつ</rt></ruby>）］［<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>］',
  'Trong thi công ống cứng (剛性管) của cống thoát nước thải, tổ hợp "phân loại nền (loại đất điển hình)" và "loại móng ống" nào sau đây KHÔNG thích hợp?',
  '[{"ja": "<ruby>硬<rt>こう</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>土<rt>ど</rt></ruby>（<ruby>硬<rt>こう</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>粘<rt>ねん</rt></ruby><ruby>土<rt>ど</rt></ruby>，<ruby>礫<rt>れき</rt></ruby><ruby>混<rt>ま</rt></ruby>じり<ruby>土<rt>ど</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>礫<rt>れき</rt></ruby><ruby>混<rt>ま</rt></ruby>じり<ruby>砂<rt>すな</rt></ruby>）　…　<ruby>砕<rt>さい</rt></ruby><ruby>石<rt>せき</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>", "vi": "Đất cứng (sét cứng, đất lẫn sỏi và cát lẫn sỏi) … móng đá dăm"}, {"ja": "<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby><ruby>土<rt>ど</rt></ruby>（<ruby>砂<rt>すな</rt></ruby>，ローム<ruby>及<rt>およ</rt></ruby>び<ruby>砂<rt>さ</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>粘<rt>ねん</rt></ruby><ruby>土<rt>ど</rt></ruby>）　…　まくら<ruby>木<rt>ぎ</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>", "vi": "Đất thường (cát, đất loam và sét pha cát) … móng gối gỗ (まくら木基礎)"}, {"ja": "<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby><ruby>土<rt>ど</rt></ruby>（シルト<ruby>及<rt>およ</rt></ruby>び<ruby>有<rt>ゆう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>土<rt>ど</rt></ruby>）　…　コンクリート<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>", "vi": "Đất yếu (bùn và đất hữu cơ) … móng bê tông"}, {"ja": "<ruby>極<rt>ごく</rt></ruby><ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby><ruby>土<rt>ど</rt></ruby>（<ruby>非<rt>ひ</rt></ruby><ruby>常<rt>じょう</rt></ruby>に<ruby>緩<rt>ゆる</rt></ruby>いシルト<ruby>及<rt>およ</rt></ruby>び<ruby>有<rt>ゆう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>土<rt>ど</rt></ruby>）　…　<ruby>砂<rt>すな</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>", "vi": "Đất rất yếu (bùn và đất hữu cơ rất rời) … móng cát"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp KHÔNG thích hợp.
(4) Sai: đất rất yếu cần móng có độ cứng như はしご胴木, móng khung (鳥居基礎) hoặc bê tông cốt thép; móng cát không đủ đỡ.
(1) Đúng: nền cứng dùng được móng đá dăm hoặc móng cát.
(2) Đúng: nền thường dùng được móng gối gỗ, móng cát, đá dăm.
(3) Đúng: nền yếu cần móng bê tông hoặc móng thang gỗ (はしご胴木).
Từ vựng:
• 管渠 (かんきょ): Đường cống
• 剛性管 (ごうせいかん): Ống cứng
• 地盤 (じばん): Nền đất
• 砕石基礎 (さいせききそ): Móng đá dăm
• 極軟弱土 (ごくなんじゃくど): Đất rất yếu',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 36);

-- No.37
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 37, '法規',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>，<ruby>休<rt>きゅう</rt></ruby><ruby>日<rt>じつ</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Về thời giờ làm việc và ngày nghỉ, theo Luật Tiêu chuẩn Lao động (労働基準法), mô tả nào sau đây là SAI?',
  '[{"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>休<rt>きゅう</rt></ruby><ruby>憩<rt>けい</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>除<rt>のぞ</rt></ruby>き1 <ruby>週<rt>しゅう</rt></ruby><ruby>間<rt>かん</rt></ruby>について48 <ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>超<rt>こ</rt></ruby>えて，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby>させてはならない。", "vi": "Về nguyên tắc, người sử dụng lao động không được cho người lao động làm việc quá 48 giờ mỗi tuần, không kể thời gian nghỉ giải lao."}, {"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>対<rt>たい</rt></ruby>して，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として，<ruby>毎<rt>まい</rt></ruby><ruby>週<rt>しゅう</rt></ruby><ruby>少<rt>すく</rt></ruby>なくとも1<ruby>回<rt>かい</rt></ruby>の<ruby>休<rt>きゅう</rt></ruby><ruby>日<rt>じつ</rt></ruby>を<ruby>与<rt>あた</rt></ruby>えなければならない。", "vi": "Về nguyên tắc, người sử dụng lao động phải cho người lao động nghỉ ít nhất 1 ngày mỗi tuần."}, {"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として1 <ruby>週<rt>しゅう</rt></ruby><ruby>間<rt>かん</rt></ruby>の<ruby>各<rt>かく</rt></ruby><ruby>日<rt>じつ</rt></ruby>については，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に，<ruby>休<rt>きゅう</rt></ruby><ruby>憩<rt>けい</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>除<rt>のぞ</rt></ruby>き1<ruby>日<rt>にち</rt></ruby>について8<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>超<rt>こ</rt></ruby>えて，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby>させてはならない。", "vi": "Về nguyên tắc, với mỗi ngày trong tuần, người sử dụng lao động không được cho người lao động làm việc quá 8 giờ mỗi ngày, không kể thời gian nghỉ giải lao."}, {"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あい</rt></ruby>と<ruby>協<rt>きょう</rt></ruby><ruby>定<rt>てい</rt></ruby>した<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>でも，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として，1<ruby>箇<rt>か</rt></ruby><ruby>月<rt>げつ</rt></ruby>について45 <ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>超<rt>こ</rt></ruby>えて<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>延<rt>えん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>してはならない。", "vi": "Kể cả khi đã ký thoả thuận với công đoàn, về nguyên tắc người sử dụng lao động không được kéo dài thời giờ làm việc quá 45 giờ mỗi tháng."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả SAI.
(1) Sai: theo Điều 32 Luật Tiêu chuẩn Lao động, giới hạn thời giờ làm việc theo luật định (法定労働時間) là 40 giờ/tuần (không kể giờ nghỉ), không phải 48 giờ.
(2) Đúng: Điều 35 quy định phải cho nghỉ ít nhất 1 ngày mỗi tuần (hoặc 4 ngày trong 4 tuần).
(3) Đúng: Điều 32 khoản 2 — mỗi ngày không quá 8 giờ, không kể giờ nghỉ.
(4) Đúng: làm thêm giờ theo thoả thuận Điều 36 (36協定) về nguyên tắc có mức trần 45 giờ/tháng và 360 giờ/năm.
Từ vựng:
• 休憩時間 (きゅうけいじかん): Thời gian nghỉ giải lao
• 休日 (きゅうじつ): Ngày nghỉ
• 労働組合 (ろうどうくみあい): Công đoàn
• 協定 (きょうてい): Thoả thuận
• 延長 (えんちょう): Kéo dài',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 37);

-- No.38
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 38, '法規',
  '<ruby>年<rt>ねん</rt></ruby><ruby>少<rt>しょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>就<rt>しゅう</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Về việc sử dụng lao động là người chưa thành niên, theo Luật Tiêu chuẩn Lao động, mô tả nào sau đây là SAI?',
  '[{"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>満<rt>まん</rt></ruby>18 <ruby>歳<rt>さい</rt></ruby>に<ruby>満<rt>み</rt></ruby>たない<ruby>者<rt>もの</rt></ruby>について，その<ruby>年<rt>ねん</rt></ruby><ruby>齢<rt>れい</rt></ruby>を<ruby>証<rt>しょう</rt></ruby><ruby>明<rt>めい</rt></ruby>する<ruby>戸<rt>こ</rt></ruby><ruby>籍<rt>せき</rt></ruby><ruby>証<rt>しょう</rt></ruby><ruby>明<rt>めい</rt></ruby><ruby>書<rt>しょ</rt></ruby>を<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>場<rt>じょう</rt></ruby>に<ruby>備<rt>そな</rt></ruby>え<ruby>付<rt>つ</rt></ruby>けなければならない。", "vi": "Với người chưa đủ 18 tuổi, người sử dụng lao động phải lưu tại nơi làm việc giấy chứng nhận hộ tịch chứng minh tuổi của người đó."}, {"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として，<ruby>児<rt>じ</rt></ruby><ruby>童<rt>どう</rt></ruby>が<ruby>満<rt>まん</rt></ruby>15 <ruby>歳<rt>さい</rt></ruby>に<ruby>達<rt>たっ</rt></ruby>する<ruby>日<rt>ひ</rt></ruby>まで，<ruby>児<rt>じ</rt></ruby><ruby>童<rt>どう</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>してはならない。", "vi": "Về nguyên tắc, người sử dụng lao động không được sử dụng trẻ em cho đến ngày trẻ đủ 15 tuổi."}, {"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>満<rt>まん</rt></ruby>18 <ruby>歳<rt>さい</rt></ruby>に<ruby>満<rt>み</rt></ruby>たない<ruby>者<rt>もの</rt></ruby>を，<ruby>所<rt>しょ</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>重<rt>じゅう</rt></ruby><ruby>量<rt>りょう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>を<ruby>取<rt>と</rt></ruby>り<ruby>扱<rt>あつか</rt></ruby>う<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby>に<ruby>就<rt>つ</rt></ruby>かせてはならない。", "vi": "Người sử dụng lao động không được giao cho người chưa đủ 18 tuổi các công việc mang vác vật nặng theo quy định."}, {"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として，<ruby>満<rt>まん</rt></ruby>18 <ruby>歳<rt>さい</rt></ruby>に<ruby>満<rt>み</rt></ruby>たない<ruby>者<rt>もの</rt></ruby>を<ruby>午<rt>ご</rt></ruby><ruby>後<rt>ご</rt></ruby>10 <ruby>時<rt>じ</rt></ruby>から<ruby>午<rt>ご</rt></ruby><ruby>前<rt>ぜん</rt></ruby>5<ruby>時<rt>じ</rt></ruby>までの<ruby>間<rt>あいだ</rt></ruby>において<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>してはならない。", "vi": "Về nguyên tắc, người sử dụng lao động không được sử dụng người chưa đủ 18 tuổi trong khoảng từ 10 giờ tối đến 5 giờ sáng."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả SAI.
(2) Sai: theo Điều 56, không được sử dụng trẻ em cho đến ngày 31 tháng 3 đầu tiên sau ngày trẻ đủ 15 tuổi (tức là đến khi học xong trung học cơ sở), chứ không chỉ "đến ngày đủ 15 tuổi".
(1) Đúng: Điều 57 — phải để sẵn giấy chứng nhận hộ tịch chứng minh tuổi của người dưới 18 tuổi tại nơi làm việc.
(3) Đúng: Điều 62 — cấm giao cho người dưới 18 tuổi công việc nguy hiểm như mang vác vật nặng vượt mức quy định.
(4) Đúng: Điều 61 — về nguyên tắc cấm làm đêm (22:00～5:00) với người dưới 18 tuổi.
Từ vựng:
• 年少者 (ねんしょうしゃ): Người chưa thành niên (dưới 18 tuổi)
• 児童 (じどう): Trẻ em
• 戸籍証明書 (こせきしょうめいしょ): Giấy chứng nhận hộ tịch
• 重量物 (じゅうりょうぶつ): Vật nặng
• 満〜歳 (まん〜さい): Đủ … tuổi',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 38);

-- No.39
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 39, '法規',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>選<rt>せん</rt></ruby><ruby>任<rt>にん</rt></ruby>を<strong><ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>としない<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby></strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Theo Luật An toàn và Vệ sinh Lao động (労働安全衛生法), công việc nào sau đây KHÔNG cần bổ nhiệm người phụ trách công việc (作業主任者)?',
  '[{"ja": "<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>高<rt>たか</rt></ruby>さ2m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>地<rt>じ</rt></ruby><ruby>山<rt>やま</rt></ruby>の<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc đào đất tự nhiên với chiều cao mặt đào từ 2 m trở lên"}, {"ja": "<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のコンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>舗<rt>ほ</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc rải bê tông mặt đường"}, {"ja": "<ruby>土<rt>ど</rt></ruby><ruby>止<rt>ど</rt></ruby>め<ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>切<rt>きり</rt></ruby><ruby>梁<rt>ばり</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>腹<rt>はら</rt></ruby><ruby>起<rt>おこ</rt></ruby>しの<ruby>取<rt>とり</rt></ruby><ruby>付<rt>つ</rt></ruby>け<ruby>又<rt>また</rt></ruby>は<ruby>取<rt>とり</rt></ruby><ruby>外<rt>はず</rt></ruby>しの<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc lắp đặt hoặc tháo dỡ thanh chống ngang (切梁) hoặc dầm biên (腹起し) của hệ chống đỡ vách đất"}, {"ja": "<ruby>高<rt>たか</rt></ruby>さが5m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>のコンクリート<ruby>造<rt>ぞう</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>破<rt>は</rt></ruby><ruby>壊<rt>かい</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc phá dỡ hoặc phá huỷ công trình bê tông cao từ 5 m trở lên"}]'::jsonb,
  1,
  'Đáp án (2) là công việc không cần 作業主任者.
(2) Đúng (không cần): rải bê tông mặt đường không thuộc danh sách công việc phải bổ nhiệm người phụ trách theo Điều 14 Luật và Điều 6 Lệnh thi hành.
(1) Sai (cần): đào đất tự nhiên cao từ 2 m trở lên phải có 地山の掘削作業主任者.
(3) Sai (cần): lắp/tháo 切梁・腹起し của hệ chống vách đất phải có 土止め支保工作業主任者.
(4) Sai (cần): phá dỡ công trình bê tông cao từ 5 m trở lên phải có コンクリート造の工作物の解体等作業主任者.
Từ vựng:
• 作業主任者 (さぎょうしゅにんしゃ): Người phụ trách công việc
• 選任 (せんにん): Bổ nhiệm
• 地山 (じやま): Đất tự nhiên (chưa xáo trộn)
• 土止め支保工 (どどめしほこう): Hệ chống đỡ vách đất
• 解体 (かいたい): Phá dỡ',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 39);

-- No.40
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 40, '法規',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Về Luật Kinh doanh Xây dựng (建設業法), mô tả nào sau đây là SAI?',
  '[{"ja": "<ruby>軽<rt>けい</rt></ruby><ruby>微<rt>び</rt></ruby>な<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>のみを<ruby>請<rt>う</rt></ruby>け<ruby>負<rt>お</rt></ruby>うことを<ruby>営<rt>えい</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>とする<ruby>者<rt>もの</rt></ruby>を<ruby>除<rt>のぞ</rt></ruby>き，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>営<rt>いとな</rt></ruby>もうとする<ruby>者<rt>もの</rt></ruby>は，<ruby>全<rt>すべ</rt></ruby>て<ruby>国<rt>こく</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>交<rt>こう</rt></ruby><ruby>通<rt>つう</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>臣<rt>じん</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>を<ruby>受<rt>う</rt></ruby>けなければならない。", "vi": "Trừ người chỉ kinh doanh nhận thầu các công trình xây dựng nhỏ, mọi người muốn kinh doanh xây dựng đều phải được Bộ trưởng Bộ Đất đai, Hạ tầng và Giao thông cấp phép."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>とは，<ruby>元<rt>もと</rt></ruby><ruby>請<rt>うけ</rt></ruby>，<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby>その<ruby>他<rt>た</rt></ruby>いかなる<ruby>名<rt>めい</rt></ruby><ruby>義<rt>ぎ</rt></ruby>をもってするかを<ruby>問<rt>と</rt></ruby>わず，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>完<rt>かん</rt></ruby><ruby>成<rt>せい</rt></ruby>を<ruby>請<rt>う</rt></ruby>け<ruby>負<rt>お</rt></ruby>う<ruby>営<rt>えい</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>をいう。", "vi": "Kinh doanh xây dựng là việc kinh doanh nhận thầu hoàn thành công trình xây dựng, bất kể dưới danh nghĩa thầu chính, thầu phụ hay bất kỳ danh nghĩa nào khác."}, {"ja": "<ruby>元<rt>もと</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>は，その<ruby>請<rt>う</rt></ruby>け<ruby>負<rt>お</rt></ruby>った<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>を<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>するために，<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>な<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>定<rt>さだ</rt></ruby>めるときには，あらかじめ，<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>の<ruby>意<rt>い</rt></ruby><ruby>見<rt>けん</rt></ruby>を<ruby>聞<rt>き</rt></ruby>かなければならない。", "vi": "Khi xác định phương pháp thi công cần thiết để thi công công trình đã nhận thầu, nhà thầu chính phải hỏi ý kiến nhà thầu phụ từ trước."}, {"ja": "<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby>は，<ruby>各<rt>かく</rt></ruby><ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>分<rt>ぶん</rt></ruby><ruby>担<rt>たん</rt></ruby><ruby>関<rt>かん</rt></ruby><ruby>係<rt>けい</rt></ruby>を<ruby>表<rt>ひょう</rt></ruby><ruby>示<rt>じ</rt></ruby>したものであり，<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>後<rt>ご</rt></ruby>は<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>見<rt>み</rt></ruby>やすい<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>に<ruby>掲<rt>かか</rt></ruby>げなければならない。", "vi": "Sơ đồ hệ thống thi công thể hiện quan hệ phân công thi công giữa các nhà thầu phụ, sau khi lập phải được treo ở nơi dễ thấy tại công trường đó."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả SAI.
(1) Sai: theo Điều 3, nếu đặt văn phòng kinh doanh ở từ 2 tỉnh trở lên thì xin phép Bộ trưởng Bộ Đất đai, Hạ tầng và Giao thông; nếu chỉ ở 1 tỉnh thì xin phép Thống đốc tỉnh (都道府県知事). Không phải "tất cả" đều do Bộ trưởng cấp phép.
(2) Đúng: định nghĩa kinh doanh xây dựng ở Điều 2.
(3) Đúng: Điều 24-2 — nhà thầu chính phải hỏi ý kiến nhà thầu phụ trước khi định ra phương pháp thi công…
(4) Đúng: Điều 24-8 — sơ đồ hệ thống thi công (施工体系図) phải treo ở nơi dễ thấy tại công trường.
Từ vựng:
• 許可 (きょか): Giấy phép
• 国土交通大臣 (こくどこうつうだいじん): Bộ trưởng Bộ Đất đai, Hạ tầng và Giao thông
• 元請負人 (もとうけおいにん): Nhà thầu chính
• 下請負人 (したうけおいにん): Nhà thầu phụ
• 施工体系図 (せこうたいけいず): Sơ đồ hệ thống thi công',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 40);

-- No.41
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 41, '法規',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>定<rt>さだ</rt></ruby>められている，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>における<ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>監<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>職<rt>しょく</rt></ruby><ruby>務<rt>む</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Về nhiệm vụ của kỹ thuật viên chủ nhiệm (主任技術者) và kỹ thuật viên giám sát (監理技術者) tại công trường được quy định trong Luật Kinh doanh Xây dựng, mô tả nào sau đây là SAI?',
  '[{"ja": "<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>の<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Phải lập kế hoạch thi công."}, {"ja": "<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>や<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Phải quản lý tiến độ và quản lý chất lượng."}, {"ja": "<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby><ruby>書<rt>しょ</rt></ruby>の<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Phải soạn thảo hợp đồng thầu phụ."}, {"ja": "<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>従<rt>じゅう</rt></ruby><ruby>事<rt>じ</rt></ruby>する<ruby>者<rt>もの</rt></ruby>の<ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>指<rt>し</rt></ruby><ruby>導<rt>どう</rt></ruby><ruby>監<rt>かん</rt></ruby><ruby>督<rt>とく</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Phải chỉ đạo, giám sát về mặt kỹ thuật đối với những người tham gia thi công."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả SAI.
(3) Sai: soạn thảo hợp đồng thầu phụ là việc ký kết hợp đồng của doanh nghiệp (người nhận thầu), không thuộc nhiệm vụ kỹ thuật của 主任技術者・監理技術者.
(1)(2)(4) Đúng: theo Điều 26-4, 主任技術者 và 監理技術者 phải lập kế hoạch thi công, quản lý tiến độ, quản lý chất lượng và các công việc quản lý kỹ thuật khác, đồng thời chỉ đạo giám sát kỹ thuật đối với người tham gia thi công, nhằm bảo đảm thi công đúng.
Từ vựng:
• 主任技術者 (しゅにんぎじゅつしゃ): Kỹ thuật viên chủ nhiệm
• 監理技術者 (かんりぎじゅつしゃ): Kỹ thuật viên giám sát
• 職務 (しょくむ): Nhiệm vụ, chức trách
• 下請契約書 (したうけけいやくしょ): Hợp đồng thầu phụ
• 指導監督 (しどうかんとく): Chỉ đạo, giám sát',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 41);

-- No.42
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 42, '法規',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>を<strong><ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>としないもの</strong>はどれか。',
  'Về Luật Sông ngòi (河川法), trường hợp nào sau đây KHÔNG cần giấy phép của cơ quan quản lý sông?',
  '[{"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>の<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby>を<ruby>横<rt>おう</rt></ruby><ruby>断<rt>だん</rt></ruby>するトンネルの<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>", "vi": "Xây dựng đường hầm cắt ngang dưới lòng đất trong khu vực sông"}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>の<ruby>民<rt>みん</rt></ruby><ruby>有<rt>ゆう</rt></ruby><ruby>地<rt>ち</rt></ruby>における<ruby>竹<rt>ちく</rt></ruby><ruby>木<rt>ぼく</rt></ruby>の<ruby>伐<rt>ばっ</rt></ruby><ruby>採<rt>さい</rt></ruby>", "vi": "Chặt tre, cây trên đất tư nhân trong khu vực sông"}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>での<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>橋<rt>きょう</rt></ruby><ruby>新<rt>しん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>に<ruby>伴<rt>ともな</rt></ruby>う<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>の<ruby>仮<rt>かり</rt></ruby><ruby>置<rt>おき</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>", "vi": "Đặt bãi tập kết tạm đất đào phát sinh từ công trình xây mới cầu đường bộ trong khu vực sông"}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>に<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>されている<ruby>下<rt>げ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby>の<ruby>排<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>口<rt>こう</rt></ruby><ruby>付<rt>ふ</rt></ruby><ruby>近<rt>きん</rt></ruby>の<ruby>堆<rt>たい</rt></ruby><ruby>積<rt>せき</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>の<ruby>排<rt>はい</rt></ruby><ruby>除<rt>じょ</rt></ruby>", "vi": "Dọn đất cát bồi lắng gần miệng xả của công trình xử lý nước thải đã được đặt trong khu vực sông"}]'::jsonb,
  3,
  'Đáp án (4) là trường hợp không cần giấy phép.
(4) Đúng (không cần): dọn đất cát bồi lắng gần miệng xả của công trình đã được cấp phép là việc bảo trì thông thường, không thuộc diện phải xin phép đào xới hay chiếm dụng.
(1) Sai (cần): Điều 24 (chiếm dụng đất) và Điều 26 (xây dựng công trình) áp dụng cả trên không và dưới lòng đất của khu vực sông.
(2) Sai (cần): Điều 27 — chặt tre, cây trong khu vực sông phải xin phép, kể cả trên đất tư nhân.
(3) Sai (cần): bãi tập kết đất tạm là chiếm dụng đất / thay đổi hình dạng đất (Điều 24, 27), phải xin phép.
Từ vựng:
• 河川管理者 (かせんかんりしゃ): Cơ quan quản lý sông
• 河川区域 (かせんくいき): Khu vực sông
• 竹木 (ちくぼく): Tre và cây
• 仮置場 (かりおきば): Bãi tập kết tạm
• 堆積土砂 (たいせきどしゃ): Đất cát bồi lắng',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 42);

-- No.43
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 43, '法規',
  '<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Về Luật Tiêu chuẩn Xây dựng (建築基準法), mô tả nào sau đây là SAI?',
  '[{"ja": "<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby>とは，<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>を<ruby>新<rt>しん</rt></ruby><ruby>築<rt>ちく</rt></ruby>し，<ruby>増<rt>ぞう</rt></ruby><ruby>築<rt>ちく</rt></ruby>し，<ruby>改<rt>かい</rt></ruby><ruby>築<rt>ちく</rt></ruby>し，<ruby>又<rt>また</rt></ruby>は<ruby>移<rt>い</rt></ruby><ruby>転<rt>てん</rt></ruby>することをいう。", "vi": "\"Xây dựng\" (建築) là việc xây mới, mở rộng, cải tạo hoặc di dời công trình kiến trúc."}, {"ja": "<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>とは，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として，<ruby>幅<rt>ふく</rt></ruby><ruby>員<rt>いん</rt></ruby>3m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>のものをいう。", "vi": "\"Đường\" về nguyên tắc là đường có bề rộng từ 3 m trở lên."}, {"ja": "<ruby>建<rt>けん</rt></ruby>ぺい<ruby>率<rt>りつ</rt></ruby>は，<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>積<rt>せき</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>積<rt>せき</rt></ruby>に<ruby>対<rt>たい</rt></ruby>する<ruby>割<rt>わり</rt></ruby><ruby>合<rt>あい</rt></ruby>である。", "vi": "Tỷ lệ xây dựng (建ぺい率) là tỷ lệ giữa diện tích xây dựng của công trình và diện tích khu đất."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>地<rt>ち</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>に2m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>接<rt>せっ</rt></ruby>しなければならない。", "vi": "Về nguyên tắc, khu đất xây dựng công trình phải tiếp giáp đường từ 2 m trở lên."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả SAI.
(2) Sai: theo Điều 42, "đường" về nguyên tắc là đường có bề rộng từ 4 m trở lên (một số khu vực được chỉ định là 6 m), không phải 3 m.
(1) Đúng: định nghĩa "建築" ở Điều 2 khoản 13.
(3) Đúng: Điều 53 — 建ぺい率 = diện tích xây dựng / diện tích khu đất.
(4) Đúng: Điều 43 (nghĩa vụ tiếp giáp đường) — khu đất phải tiếp giáp đường từ 2 m trở lên.
Từ vựng:
• 建築物 (けんちくぶつ): Công trình kiến trúc
• 幅員 (ふくいん): Bề rộng (đường)
• 建ぺい率 (けんぺいりつ): Tỷ lệ xây dựng (mật độ xây dựng)
• 敷地 (しきち): Khu đất
• 移転 (いてん): Di dời',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 43);

-- No.44
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 44, '法規',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>占<rt>せん</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>を<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>に，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>用<rt>もち</rt></ruby>いてはならない<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby></strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Theo Luật Đường bộ (道路法), khi người chiếm dụng đường đào đường, phương pháp nào sau đây KHÔNG được sử dụng?',
  '[{"ja": "つぼ<ruby>掘<rt>ほり</rt></ruby>", "vi": "Đào hố (つぼ掘)"}, {"ja": "<ruby>溝<rt>みぞ</rt></ruby><ruby>掘<rt>ほり</rt></ruby>", "vi": "Đào rãnh (溝掘)"}, {"ja": "えぐり<ruby>掘<rt>ほり</rt></ruby>", "vi": "Đào khoét (えぐり掘)"}, {"ja": "<ruby>推<rt>すい</rt></ruby><ruby>進<rt>しん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp kích đẩy ống (推進工法)"}]'::jsonb,
  2,
  'Đáp án (3) là phương pháp không được dùng.
(3) Đúng (cấm dùng): theo Điều 13 Lệnh thi hành Luật Đường bộ, khi đào đường phải đào hố, đào rãnh hoặc phương pháp tương tự; không được dùng "đào khoét" (えぐり掘) — đào khoét ngang vào phía dưới làm mặt đường phía trên dễ sụt lún.
(1) Sai: つぼ掘 là phương pháp được cho phép.
(2) Sai: 溝掘 là phương pháp được cho phép.
(4) Sai: 推進工法 (kích đẩy ống, không đào hở) cũng được sử dụng.
Từ vựng:
• 道路占用者 (どうろせんようしゃ): Người chiếm dụng đường
• 掘削 (くっさく): Đào
• つぼ掘 (つぼほり): Đào hố
• 溝掘 (みぞほり): Đào rãnh
• 推進工法 (すいしんこうほう): Phương pháp kích đẩy ống',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 44);

-- No.45
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 45, '法規',
  '<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<strong><ruby>対<rt>たい</rt></ruby><ruby>象<rt>しょう</rt></ruby>とならない<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby></strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。ただし，<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>がその<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby>した<ruby>日<rt>ひ</rt></ruby>に<ruby>終<rt>お</rt></ruby>わるものを<ruby>除<rt>のぞ</rt></ruby>く。',
  'Theo Luật Kiểm soát Tiếng ồn (騒音規制法), máy xây dựng nào sau đây KHÔNG thuộc đối tượng công việc xây dựng đặc định (特定建設作業)? Trừ các công việc kết thúc ngay trong ngày bắt đầu.',
  '[{"ja": "<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>版<rt>ばん</rt></ruby><ruby>破<rt>は</rt></ruby><ruby>砕<rt>さい</rt></ruby><ruby>機<rt>き</rt></ruby>", "vi": "Máy phá tấm mặt đường (舗装版破砕機)"}, {"ja": "ディーゼルハンマ", "vi": "Búa đóng cọc diesel (ディーゼルハンマ)"}, {"ja": "バックホゥ", "vi": "Máy đào gầu nghịch (バックホゥ)"}, {"ja": "さく<ruby>岩<rt>がん</rt></ruby><ruby>機<rt>き</rt></ruby>", "vi": "Máy khoan đá (さく岩機)"}]'::jsonb,
  0,
  'Đáp án (1) là máy không thuộc đối tượng.
(1) Đúng (không thuộc): 舗装版破砕機 là đối tượng của Luật Kiểm soát Rung (振動規制法), không có trong danh sách 特定建設作業 của Luật Kiểm soát Tiếng ồn.
(2) Sai (thuộc): búa diesel là máy đóng cọc (くい打機) — đối tượng của Luật Tiếng ồn.
(3) Sai (thuộc): バックホゥ (công suất từ 80 kW trở lên, trừ loại được chỉ định là ít ồn) là đối tượng.
(4) Sai (thuộc): công việc dùng さく岩機 là đối tượng.
Từ vựng:
• 騒音規制法 (そうおんきせいほう): Luật Kiểm soát Tiếng ồn
• 特定建設作業 (とくていけんせつさぎょう): Công việc xây dựng đặc định
• 舗装版破砕機 (ほそうばんはさいき): Máy phá tấm mặt đường
• さく岩機 (さくがんき): Máy khoan đá
• 建設機械 (けんせつきかい): Máy xây dựng',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 45);

-- No.46
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 46, '法規',
  '<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>において<ruby>行<rt>おこな</rt></ruby>う<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>するもの</strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。ただし，<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>がその<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby>した<ruby>日<rt>ひ</rt></ruby>に<ruby>終<rt>お</rt></ruby>わるものを<ruby>除<rt>のぞ</rt></ruby>き，1<ruby>日<rt>にち</rt></ruby>の2<ruby>地<rt>ち</rt></ruby><ruby>点<rt>てん</rt></ruby><ruby>間<rt>かん</rt></ruby>の<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby>が50 mを<ruby>超<rt>こ</rt></ruby>えない<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>とする。',
  'Theo Luật Kiểm soát Rung (振動規制法), công việc nào sau đây thuộc diện công việc xây dựng đặc định thực hiện trong khu vực được chỉ định? Trừ các công việc kết thúc ngay trong ngày bắt đầu, và là công việc có khoảng di chuyển tối đa giữa 2 điểm trong 1 ngày không vượt quá 50 m.',
  '[{"ja": "<ruby>油<rt>ゆ</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>式<rt>しき</rt></ruby><ruby>杭<rt>くい</rt></ruby><ruby>抜<rt>ぬき</rt></ruby><ruby>機<rt>き</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc sử dụng máy nhổ cọc kiểu thuỷ lực"}, {"ja": "ジャイアントブレーカを<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc sử dụng búa phá lớn (giant breaker)"}, {"ja": "ブルドーザを<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc sử dụng máy ủi"}, {"ja": "<ruby>路<rt>ろ</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>切<rt>せっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>機<rt>き</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc sử dụng máy cào bóc mặt đường"}]'::jsonb,
  1,
  'Đáp án (2) là công việc thuộc diện đặc định.
(2) Đúng: công việc dùng máy phá (ブレーカー, trừ loại cầm tay) là 特定建設作業 theo Luật Kiểm soát Rung; ジャイアントブレーカ là búa phá lắp trên máy đào nên thuộc diện này.
(1) Sai: máy nhổ cọc (くい抜機) là đối tượng nhưng loại thuỷ lực (油圧式) được loại trừ.
(3) Sai: máy ủi không có trong danh sách của Luật Kiểm soát Rung (chỉ có trong Luật Tiếng ồn).
(4) Sai: máy cào bóc mặt đường không thuộc danh sách.
Ghi nhớ: 4 nhóm của Luật Rung — máy đóng/nhổ cọc (trừ もんけん, kiểu ép, nhổ thuỷ lực), phá bằng quả cầu thép, máy phá tấm mặt đường, máy phá ブレーカー (trừ cầm tay).
Từ vựng:
• 振動規制法 (しんどうきせいほう): Luật Kiểm soát Rung
• 指定地域 (していちいき): Khu vực được chỉ định
• 油圧式杭抜機 (ゆあつしきくいぬきき): Máy nhổ cọc thuỷ lực
• 路面切削機 (ろめんせっさくき): Máy cào bóc mặt đường
• 最大移動距離 (さいだいいどうきょり): Khoảng di chuyển tối đa',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 46);

-- No.47
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 47, '法規',
  '<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>航<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>港<rt>こう</rt></ruby><ruby>則<rt>そく</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Về luồng tàu và quy tắc hành hải, theo Luật Quy tắc Cảng (港則法), mô tả nào sau đây là SAI?',
  '[{"ja": "<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>内<rt>ない</rt></ruby>において，<ruby>他<rt>た</rt></ruby>の<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>と<ruby>行<rt>い</rt></ruby>き<ruby>会<rt>あ</rt></ruby>うときは，<ruby>右<rt>みぎ</rt></ruby><ruby>側<rt>がわ</rt></ruby>を<ruby>航<rt>こう</rt></ruby><ruby>行<rt>こう</rt></ruby>しなければならない。", "vi": "Khi gặp tàu khác đi ngược chiều trong luồng, tàu phải đi về phía bên phải."}, {"ja": "<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>外<rt>がい</rt></ruby>から<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby>に<ruby>入<rt>はい</rt></ruby>り，<ruby>又<rt>また</rt></ruby>は<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby>から<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>外<rt>がい</rt></ruby>に<ruby>出<rt>で</rt></ruby>ようとするときは，<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby>を<ruby>航<rt>こう</rt></ruby><ruby>行<rt>こう</rt></ruby>する<ruby>他<rt>た</rt></ruby>の<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>の<ruby>進<rt>しん</rt></ruby><ruby>路<rt>ろ</rt></ruby>を<ruby>避<rt>さ</rt></ruby>けなければならない。", "vi": "Khi từ ngoài luồng đi vào luồng, hoặc từ trong luồng đi ra ngoài, tàu phải tránh đường cho tàu khác đang chạy trong luồng."}, {"ja": "<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として，<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>内<rt>ない</rt></ruby>において，<ruby>投<rt>とう</rt></ruby>びょうし，<ruby>又<rt>また</rt></ruby>はえい<ruby>航<rt>こう</rt></ruby>している<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>を<ruby>放<rt>はな</rt></ruby>してはならない。", "vi": "Về nguyên tắc, tàu không được thả neo, hoặc thả tàu đang lai dắt trong luồng."}, {"ja": "<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>港<rt>こう</rt></ruby><ruby>内<rt>ない</rt></ruby>においては，<ruby>防<rt>ぼう</rt></ruby><ruby>波<rt>は</rt></ruby><ruby>堤<rt>てい</rt></ruby>，ふとうその<ruby>他<rt>た</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>突<rt>とっ</rt></ruby><ruby>端<rt>たん</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>停<rt>てい</rt></ruby><ruby>泊<rt>はく</rt></ruby><ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>を<ruby>右<rt>う</rt></ruby>げんに<ruby>見<rt>み</rt></ruby>て<ruby>航<rt>こう</rt></ruby><ruby>行<rt>こう</rt></ruby>するときは，できるだけこれに<ruby>遠<rt>とお</rt></ruby>ざかって<ruby>航<rt>こう</rt></ruby><ruby>行<rt>こう</rt></ruby>しなければならない。", "vi": "Trong cảng, khi đi mà thấy đầu đê chắn sóng, cầu tàu hay công trình khác hoặc tàu đang neo đậu ở mạn phải, tàu phải đi xa chúng nhất có thể."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả SAI.
(4) Sai: theo Điều 17, khi thấy đầu đê chắn sóng, cầu tàu… hoặc tàu neo đậu ở mạn phải thì phải đi SÁT vào (できるだけこれに近寄って航行); còn khi thấy ở mạn trái thì mới đi xa ra (遠ざかって).
(1) Đúng: Điều 13 — gặp tàu ngược chiều trong luồng thì đi bên phải.
(2) Đúng: Điều 13 — tàu vào/ra luồng phải tránh tàu đang chạy trong luồng.
(3) Đúng: Điều 12 — về nguyên tắc cấm thả neo hoặc thả tàu lai dắt trong luồng.
Từ vựng:
• 航路 (こうろ): Luồng tàu
• 船舶 (せんぱく): Tàu thuyền
• 投びょう (とうびょう): Thả neo
• えい航 (えいこう): Lai dắt
• 右げん (うげん): Mạn phải',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 47);

-- No.48
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 48, '施工管理',
  'トラバース<ruby>測<rt>そく</rt></ruby><ruby>量<rt>りょう</rt></ruby>において<ruby>下<rt>か</rt></ruby><ruby>表<rt>ひょう</rt></ruby>の<ruby>観<rt>かん</rt></ruby><ruby>測<rt>そく</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>を<ruby>得<rt>え</rt></ruby>た。<ruby>閉<rt>へい</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>誤<rt>ご</rt></ruby><ruby>差<rt>さ</rt></ruby>は0.008 mである。<strong><ruby>閉<rt>へい</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>比<rt>ひ</rt></ruby></strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。ただし，<ruby>閉<rt>へい</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>比<rt>ひ</rt></ruby>は<ruby>有<rt>ゆう</rt></ruby><ruby>効<rt>こう</rt></ruby><ruby>数<rt>すう</rt></ruby><ruby>字<rt>じ</rt></ruby>4<ruby>桁<rt>けた</rt></ruby><ruby>目<rt>め</rt></ruby>を<ruby>切<rt>き</rt></ruby>り<ruby>捨<rt>す</rt></ruby>て，3<ruby>桁<rt>けた</rt></ruby>に<ruby>丸<rt>まる</rt></ruby>める。',
  'Khi đo đường chuyền (トラバース測量), thu được kết quả quan trắc như hình dưới (bảng số liệu). Sai số khép (閉合誤差) là 0.008 m. TỶ SỐ KHÉP (閉合比) là giá trị nào sau đây? (Tỷ số khép được bỏ chữ số có nghĩa thứ 4 trở đi, làm còn 3 chữ số có nghĩa.)',
  '[{"ja": "1／28100", "vi": "1/28100"}, {"ja": "1／28300", "vi": "1/28300"}, {"ja": "1／29500", "vi": "1/29500"}, {"ja": "1／29700", "vi": "1/29700"}]'::jsonb,
  2,
  'Đáp án (3) là 1/29500.
Công thức: tỷ số khép = sai số khép / tổng chiều dài các cạnh $= \frac{0.008}{236.770} = \frac{1}{29596}$. Bỏ chữ số có nghĩa thứ 4 trở đi của 29596 ta được 29500, tức 1/29500.
(1) Sai: 1/28100 không khớp với phép chia 236.770 / 0.008 = 29596.
(2) Sai: 1/28300 không khớp; đề đã cho sẵn sai số khép 0.008 m nên chỉ cần lấy tổng chiều dài 236.770 m chia cho 0.008.
(3) Đúng: 236.770 / 0.008 = 29596.25, bỏ chữ số thứ 4 trở đi còn 29500.
(4) Sai: 1/29700 không phải kết quả cắt bỏ của 29596 (cắt bỏ thì không được tăng lên 29700).
Từ vựng:
• 閉合誤差 (へいごうごさ): Sai số khép
• 閉合比 (へいごうひ): Tỷ số khép
• 緯距 (いきょ): Số gia tung độ (vĩ cự)
• 経距 (けいきょ): Số gia hoành độ (kinh cự)
• 方位角 (ほういかく): Góc phương vị',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R6-2/q48.png'
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 48);

-- No.49
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 49, '施工管理',
  '<ruby>公<rt>こう</rt></ruby><ruby>共<rt>きょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>で<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>示<rt>しめ</rt></ruby>す<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>と</rt></ruby><ruby>書<rt>しょ</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>しないもの</strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Trong công trình công cộng, tài liệu nào sau đây KHÔNG thuộc hồ sơ thiết kế (設計図書) do chủ đầu tư đưa ra?',
  '[{"ja": "<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby><ruby>面<rt>めん</rt></ruby>", "vi": "Bản vẽ thiết kế"}, {"ja": "<ruby>数<rt>すう</rt></ruby><ruby>量<rt>りょう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>算<rt>さん</rt></ruby><ruby>書<rt>しょ</rt></ruby>", "vi": "Bảng tính khối lượng"}, {"ja": "<ruby>実<rt>じっ</rt></ruby><ruby>行<rt>こう</rt></ruby><ruby>予<rt>よ</rt></ruby><ruby>算<rt>さん</rt></ruby><ruby>書<rt>しょ</rt></ruby>", "vi": "Bản ngân sách thi công (dự toán thực hiện)"}, {"ja": "<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>説<rt>せつ</rt></ruby><ruby>明<rt>めい</rt></ruby><ruby>書<rt>しょ</rt></ruby>", "vi": "Bản thuyết minh hiện trường"}]'::jsonb,
  2,
  'Đáp án (3) là tài liệu không thuộc hồ sơ thiết kế.
(1) Sai: bản vẽ thiết kế (設計図面) là thành phần cơ bản của 設計図書.
(2) Sai: đề coi bảng tính khối lượng (数量計算書) là tài liệu do chủ đầu tư đưa ra cùng hồ sơ thiết kế.
(3) Đúng: ngân sách thi công (実行予算書) là tài liệu nội bộ do NHÀ THẦU tự lập để quản lý chi phí, không phải tài liệu chủ đầu tư đưa ra.
(4) Sai: bản thuyết minh hiện trường (現場説明書) do chủ đầu tư phát hành là một phần của 設計図書.
Từ vựng:
• 設計図書 (せっけいとしょ): Hồ sơ thiết kế
• 発注者 (はっちゅうしゃ): Chủ đầu tư, bên đặt hàng
• 実行予算 (じっこうよさん): Ngân sách thi công
• 現場説明書 (げんばせつめいしょ): Bản thuyết minh hiện trường',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 49);

-- No.50
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 50, '施工管理',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>は<ruby>橋<rt>はし</rt></ruby>の<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>な<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>を<ruby>示<rt>しめ</rt></ruby>したものであるが，イ〜ニの<ruby>橋<rt>はし</rt></ruby>の<ruby>長<rt>なが</rt></ruby>さを<ruby>表<rt>あらわ</rt></ruby>す<ruby>名<rt>めい</rt></ruby><ruby>称<rt>しょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Hình dưới thể hiện cấu tạo thông thường của một cây cầu. Tổ hợp tên gọi các chiều dài (イ)～(ニ) nào sau đây THÍCH HỢP?',
  '[{"ja": "イ：<ruby>橋<rt>きょう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ロ：<ruby>桁<rt>けた</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ハ：<ruby>支<rt>し</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ニ：<ruby>径<rt>けい</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>", "vi": "(イ) Chiều dài cầu　(ロ) Chiều dài dầm　(ハ) Chiều dài nhịp tính toán　(ニ) Chiều dài nhịp thông thuỷ"}, {"ja": "イ：<ruby>桁<rt>けた</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ロ：<ruby>橋<rt>きょう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ハ：<ruby>支<rt>し</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ニ：<ruby>径<rt>けい</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>", "vi": "(イ) Chiều dài dầm　(ロ) Chiều dài cầu　(ハ) Chiều dài nhịp tính toán　(ニ) Chiều dài nhịp thông thuỷ"}, {"ja": "イ：<ruby>桁<rt>けた</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ロ：<ruby>橋<rt>きょう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ハ：<ruby>径<rt>けい</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ニ：<ruby>支<rt>し</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>", "vi": "(イ) Chiều dài dầm　(ロ) Chiều dài cầu　(ハ) Chiều dài nhịp thông thuỷ　(ニ) Chiều dài nhịp tính toán"}, {"ja": "イ：<ruby>橋<rt>きょう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ロ：<ruby>桁<rt>けた</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ハ：<ruby>径<rt>けい</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ニ：<ruby>支<rt>し</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>", "vi": "(イ) Chiều dài cầu　(ロ) Chiều dài dầm　(ハ) Chiều dài nhịp thông thuỷ　(ニ) Chiều dài nhịp tính toán"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp đúng.
(1) Đúng: (イ) 橋長 là chiều dài toàn cầu, đo giữa mặt trước tường đỉnh (パラペット) của hai mố; (ロ) 桁長 là chiều dài một đoạn dầm; (ハ) 支間長 là khoảng cách giữa hai tâm gối; (ニ) 径間長 là khoảng cách thông thuỷ giữa hai mặt trước của mố/trụ.
(2) Sai: đảo ngược 橋長 và 桁長 ((イ) phải là 橋長).
(3) Sai: đảo ngược cả (イ)–(ロ) lẫn (ハ)–(ニ).
(4) Sai: (ハ) đo từ tâm gối đến tâm gối nên là 支間長, còn (ニ) là 径間長.
Từ vựng:
• 橋長 (きょうちょう): Chiều dài cầu
• 桁長 (けたちょう): Chiều dài dầm
• 支間長 (しかんちょう): Chiều dài nhịp tính toán (tâm gối - tâm gối)
• 径間長 (けいかんちょう): Chiều dài nhịp thông thuỷ
• 支承 (ししょう): Gối cầu',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R6-2/q50.png'
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 50);

-- No.51
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 51, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về máy xây dựng, mô tả nào KHÔNG thích hợp?',
  '[{"ja": "タイヤローラは，タイヤの<ruby>空<rt>くう</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>圧<rt>あつ</rt></ruby>を<ruby>調<rt>ちょう</rt></ruby><ruby>整<rt>せい</rt></ruby>して<ruby>接<rt>せっ</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>圧<rt>あつ</rt></ruby>を<ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>させることができ，<ruby>砕<rt>さい</rt></ruby><ruby>石<rt>せき</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めには<ruby>空<rt>くう</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>圧<rt>あつ</rt></ruby>を<ruby>減<rt>げん</rt></ruby><ruby>少<rt>しょう</rt></ruby>させて<ruby>締<rt>し</rt></ruby>め<ruby>固<rt>かた</rt></ruby>める。", "vi": "Lu bánh lốp có thể điều chỉnh áp suất hơi trong lốp để thay đổi áp lực tiếp đất; khi đầm đá dăm thì GIẢM áp suất hơi để đầm."}, {"ja": "スクレーパは，<ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>の<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>・<ruby>積<rt>つみ</rt></ruby><ruby>込<rt>こ</rt></ruby>み，<ruby>中<rt>ちゅう</rt></ruby><ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby><ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby>，<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>しの<ruby>一<rt>いち</rt></ruby><ruby>連<rt>れん</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>ができる。", "vi": "Máy cạp (scraper) làm được một chuỗi công việc: đào, xúc đất cát, vận chuyển cự ly trung bình và san rải."}, {"ja": "ドリルジャンボは，<ruby>削<rt>さく</rt></ruby><ruby>岩<rt>がん</rt></ruby><ruby>機<rt>き</rt></ruby>を<ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby><ruby>台<rt>だい</rt></ruby><ruby>車<rt>しゃ</rt></ruby>に<ruby>搭<rt>とう</rt></ruby><ruby>載<rt>さい</rt></ruby>したもので，せん<ruby>孔<rt>こう</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Xe khoan jumbo là máy khoan đá gắn trên xe di chuyển, dùng cho công việc khoan lỗ."}, {"ja": "スクレープドーザは，ブルドーザとスクレーパの<ruby>両<rt>りょう</rt></ruby><ruby>方<rt>ほう</rt></ruby>の<ruby>機<rt>き</rt></ruby><ruby>能<rt>のう</rt></ruby>を<ruby>備<rt>そな</rt></ruby>え，<ruby>狭<rt>せま</rt></ruby>い<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>や<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>での<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Máy ủi cạp (scrape dozer) có chức năng của cả máy ủi và máy cạp, dùng thi công ở chỗ hẹp hoặc nền đất yếu."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả không thích hợp.
(1) Sai: với vật liệu như đá dăm cần áp lực tiếp đất lớn nên phải TĂNG áp suất hơi; giảm áp suất (áp lực tiếp đất nhỏ) dùng cho đất dính, đất mềm.
(2) Đúng: máy cạp thực hiện được đào – xúc – vận chuyển trung bình – rải đất trong một chu trình.
(3) Đúng: drill jumbo dùng khoan lỗ mìn, khoan neo, chủ yếu trong thi công hầm.
(4) Đúng: scrape dozer làm được ở công trường hẹp, đất yếu, nơi máy cạp thông thường khó vào.
Từ vựng:
• 締固め (しめかため): Đầm chặt
• 接地圧 (せっちあつ): Áp lực tiếp đất
• 砕石 (さいせき): Đá dăm
• 削岩機 (さくがんき): Máy khoan đá
• 軟弱地盤 (なんじゃくじばん): Nền đất yếu',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 51);

-- No.52
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 52, '施工管理',
  '<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về việc lập kế hoạch thi công, mô tả nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>は，<ruby>公<rt>こう</rt></ruby><ruby>害<rt>がい</rt></ruby><ruby>問<rt>もん</rt></ruby><ruby>題<rt>だい</rt></ruby>，<ruby>交<rt>こう</rt></ruby><ruby>通<rt>つう</rt></ruby><ruby>問<rt>もん</rt></ruby><ruby>題<rt>だい</rt></ruby>への<ruby>影<rt>えい</rt></ruby><ruby>響<rt>きょう</rt></ruby><ruby>等<rt>など</rt></ruby>に<ruby>対<rt>たい</rt></ruby>し，<ruby>十<rt>じゅう</rt></ruby><ruby>分<rt>ぶん</rt></ruby>な<ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>を<ruby>立<rt>た</rt></ruby>てることが<ruby>主<rt>おも</rt></ruby>な<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>である。", "vi": "Kế hoạch bảo vệ môi trường có nội dung chính là đề ra đầy đủ đối sách với vấn đề ô nhiễm, ảnh hưởng đến giao thông v.v."}, {"ja": "<ruby>調<rt>ちょう</rt></ruby><ruby>達<rt>たつ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>は，<ruby>労<rt>ろう</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>，<ruby>資<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>，<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>い，それらに<ruby>基<rt>もと</rt></ruby>づき<ruby>実<rt>じっ</rt></ruby><ruby>行<rt>こう</rt></ruby><ruby>予<rt>よ</rt></ruby><ruby>算<rt>さん</rt></ruby>を<ruby>立<rt>た</rt></ruby>てることが<ruby>主<rt>おも</rt></ruby>な<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>である。", "vi": "Kế hoạch cung ứng có nội dung chính là lập kế hoạch nhân lực, vật tư, máy móc rồi dựa vào đó lập ngân sách thi công."}, {"ja": "<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>は，<ruby>要<rt>よう</rt></ruby><ruby>求<rt>きゅう</rt></ruby>する<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby>を<ruby>満<rt>まん</rt></ruby><ruby>足<rt>ぞく</rt></ruby>させるために<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>と</rt></ruby><ruby>書<rt>しょ</rt></ruby>に<ruby>基<rt>もと</rt></ruby>づき，<ruby>規<rt>き</rt></ruby><ruby>格<rt>かく</rt></ruby><ruby>値<rt>ち</rt></ruby><ruby>内<rt>ない</rt></ruby>に<ruby>収<rt>おさ</rt></ruby>まるよう<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>することが<ruby>主<rt>おも</rt></ruby>な<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>である。", "vi": "Kế hoạch quản lý chất lượng có nội dung chính là lập kế hoạch dựa trên hồ sơ thiết kế sao cho nằm trong giá trị tiêu chuẩn cho phép, nhằm đáp ứng chất lượng yêu cầu."}, {"ja": "<ruby>仮<rt>かり</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>は，<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>や<ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>に<ruby>応<rt>おう</rt></ruby>じて<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>算<rt>さん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>い，<ruby>仮<rt>かり</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby>の<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>，<ruby>維<rt>い</rt></ruby><ruby>持<rt>じ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>，<ruby>撤<rt>てっ</rt></ruby><ruby>去<rt>きょ</rt></ruby>，<ruby>後<rt>あと</rt></ruby><ruby>片<rt>かた</rt></ruby><ruby>付<rt>づ</rt></ruby>け<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>まで<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>することが<ruby>主<rt>おも</rt></ruby>な<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>である。", "vi": "Kế hoạch công trình tạm có nội dung chính là tính toán kết cấu theo mục đích và thời gian sử dụng, lập kế hoạch đến cả lắp đặt, duy tu, tháo dỡ và dọn dẹp."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không thích hợp.
(1) Đúng: kế hoạch bảo vệ môi trường đề ra biện pháp chống ô nhiễm, tiếng ồn, ảnh hưởng giao thông.
(2) Sai: kế hoạch cung ứng (調達計画) gồm kế hoạch nhân lực, vật tư, máy móc (và thầu phụ, vận chuyển); việc lập ngân sách thi công (実行予算) thuộc kế hoạch quản lý, không phải kế hoạch cung ứng.
(3) Đúng: kế hoạch quản lý chất lượng nhằm giữ kết quả trong giá trị quy cách theo 設計図書.
(4) Đúng: kế hoạch công trình tạm phải tính kết cấu và bao gồm cả tháo dỡ, hoàn trả mặt bằng.
Từ vựng:
• 施工計画 (せこうけいかく): Kế hoạch thi công
• 調達計画 (ちょうたつけいかく): Kế hoạch cung ứng
• 労務計画 (ろうむけいかく): Kế hoạch nhân lực
• 規格値 (きかくち): Giá trị tiêu chuẩn cho phép
• 仮設備 (かりせつび): Công trình tạm, thiết bị tạm',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 52);

-- No.53
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 53, '施工管理',
  '<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>帽<rt>ぼう</rt></ruby>の<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về việc sử dụng mũ bảo hộ, mô tả nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>帽<rt>ぼう</rt></ruby>は，ヘッドバンドを<ruby>正<rt>ただ</rt></ruby>しく<ruby>調<rt>ちょう</rt></ruby><ruby>整<rt>せい</rt></ruby>して<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>すると<ruby>共<rt>とも</rt></ruby>に，あごひもはきちんと<ruby>締<rt>し</rt></ruby>める。", "vi": "Khi dùng mũ bảo hộ phải điều chỉnh đúng đai đầu và cài chặt quai cằm."}, {"ja": "<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>帽<rt>ぼう</rt></ruby>は，<ruby>見<rt>み</rt></ruby>やすい<ruby>箇<rt>か</rt></ruby><ruby>所<rt>しょ</rt></ruby>に<ruby>製<rt>せい</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>名<rt>めい</rt></ruby>，<ruby>製<rt>せい</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>年<rt>ねん</rt></ruby><ruby>月<rt>げつ</rt></ruby><ruby>等<rt>など</rt></ruby>が<ruby>表<rt>ひょう</rt></ruby><ruby>示<rt>じ</rt></ruby>されているものを<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Dùng mũ bảo hộ có ghi tên nhà sản xuất, năm tháng sản xuất v.v. ở chỗ dễ thấy."}, {"ja": "<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>帽<rt>ぼう</rt></ruby>は，<ruby>勝<rt>かっ</rt></ruby><ruby>手<rt>て</rt></ruby>に<ruby>改<rt>かい</rt></ruby><ruby>造<rt>ぞう</rt></ruby>あるいは<ruby>加<rt>か</rt></ruby><ruby>工<rt>こう</rt></ruby>したり，<ruby>部<rt>ぶ</rt></ruby><ruby>品<rt>ひん</rt></ruby>を<ruby>取<rt>と</rt></ruby>り<ruby>除<rt>のぞ</rt></ruby>いてはならない。", "vi": "Không được tự ý cải tạo, gia công mũ bảo hộ hay tháo bỏ bộ phận."}, {"ja": "<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>帽<rt>ぼう</rt></ruby>は，<ruby>大<rt>おお</rt></ruby>きな<ruby>衝<rt>しょう</rt></ruby><ruby>撃<rt>げき</rt></ruby>を<ruby>受<rt>う</rt></ruby>けた<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>でも，<ruby>外<rt>がい</rt></ruby><ruby>観<rt>かん</rt></ruby>に<ruby>異<rt>い</rt></ruby><ruby>常<rt>じょう</rt></ruby>がなければ<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>できる。", "vi": "Mũ bảo hộ dù đã chịu va đập mạnh, nếu bên ngoài không có bất thường thì vẫn dùng được."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả không thích hợp.
(1) Đúng: đai đầu phải vừa cỡ, quai cằm cài chặt để mũ không tuột khi ngã hoặc va đập.
(2) Đúng: mũ phải đạt quy cách và có ghi nhà sản xuất, năm tháng sản xuất, loại mũ.
(3) Đúng: khoét lỗ, sơn, thay đổi bộ phận làm giảm tính năng bảo vệ.
(4) Sai: mũ đã chịu va đập mạnh thì KHÔNG được dùng tiếp dù nhìn bên ngoài không hỏng, vì tính năng hấp thụ xung kích đã giảm.
Từ vựng:
• 保護帽 (ほごぼう): Mũ bảo hộ
• 衝撃 (しょうげき): Va đập
• 改造 (かいぞう): Cải tạo, sửa đổi
• 外観 (がいかん): Bề ngoài',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 53);

-- No.54
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 54, '施工管理',
  '<ruby>高<rt>たか</rt></ruby>さ5m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>のコンクリート<ruby>造<rt>ぞう</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>伴<rt>ともな</rt></ruby>う<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するために<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>行<rt>おこな</rt></ruby>うべき<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả sau về những việc người sử dụng lao động phải làm để phòng ngừa nguy hiểm khi phá dỡ công trình bằng bê tông cao từ 5 m trở lên, theo Luật An toàn vệ sinh lao động, mô tả nào SAI?',
  '[{"ja": "<ruby>外<rt>がい</rt></ruby><ruby>壁<rt>へき</rt></ruby>，<ruby>柱<rt>はしら</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>引<rt>ひき</rt></ruby><ruby>倒<rt>たお</rt></ruby>し<ruby>等<rt>とう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，<ruby>引<rt>ひき</rt></ruby><ruby>倒<rt>たお</rt></ruby>し<ruby>等<rt>とう</rt></ruby>について<ruby>一<rt>いっ</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>合<rt>あい</rt></ruby><ruby>図<rt>ず</rt></ruby>を<ruby>定<rt>さだ</rt></ruby>め，<ruby>関<rt>かん</rt></ruby><ruby>係<rt>けい</rt></ruby><ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>周<rt>しゅう</rt></ruby><ruby>知<rt>ち</rt></ruby>させなければならない。", "vi": "Khi thực hiện công việc kéo đổ tường ngoài, cột v.v., phải quy định tín hiệu thống nhất cho việc kéo đổ và phổ biến cho người lao động liên quan."}, {"ja": "<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いて<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，<ruby>物<rt>ぶっ</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>飛<rt>ひ</rt></ruby><ruby>来<rt>らい</rt></ruby><ruby>等<rt>とう</rt></ruby>により<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>が<ruby>生<rt>しょう</rt></ruby>ずるおそれのある<ruby>箇<rt>か</rt></ruby><ruby>所<rt>しょ</rt></ruby>に<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>外<rt>がい</rt></ruby>の<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>を<ruby>立<rt>た</rt></ruby>ち<ruby>入<rt>い</rt></ruby>らせてはならない。", "vi": "Khi làm việc bằng máy phá dỡ, không được cho người lao động ngoài người vận hành vào nơi có nguy cơ bị vật văng, bay trúng."}, {"ja": "<ruby>強<rt>きょう</rt></ruby><ruby>風<rt>ふう</rt></ruby>，<ruby>大<rt>おお</rt></ruby><ruby>雨<rt>あめ</rt></ruby><ruby>等<rt>とう</rt></ruby><ruby>悪<rt>あく</rt></ruby><ruby>天<rt>てん</rt></ruby><ruby>候<rt>こう</rt></ruby>のため，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>について<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>が<ruby>予<rt>よ</rt></ruby><ruby>想<rt>そう</rt></ruby>されるときは，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>の<ruby>再<rt>さい</rt></ruby><ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うと<ruby>共<rt>とも</rt></ruby>に<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>指<rt>し</rt></ruby><ruby>揮<rt>き</rt></ruby>に<ruby>基<rt>もと</rt></ruby>づき<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わせなければならない。", "vi": "Khi dự báo có nguy hiểm do thời tiết xấu như gió mạnh, mưa lớn, phải xác nhận lại kế hoạch thi công và cho làm việc dưới sự chỉ huy của chỉ huy tổ công việc."}, {"ja": "<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>には，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>順<rt>じゅん</rt></ruby><ruby>序<rt>じょ</rt></ruby>，<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>能<rt>のう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>等<rt>とう</rt></ruby>が<ruby>記<rt>き</rt></ruby><ruby>載<rt>さい</rt></ruby>されていなければならない。", "vi": "Kế hoạch thi công phải ghi phương pháp và trình tự công việc, chủng loại và năng lực máy móc sử dụng v.v."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả sai.
(1) Đúng: điều 517-16 Quy tắc ATVSLĐ (労働安全衛生規則) quy định phải định tín hiệu kéo đổ và phổ biến cho công nhân.
(2) Đúng: điều 171-6 quy định không cho người ngoài người vận hành vào nơi có nguy cơ vật bay, văng.
(3) Sai: điều 517-15 khoản 2 quy định khi thời tiết xấu (gió mạnh, mưa lớn, tuyết lớn) gây nguy hiểm thì phải DỪNG công việc, không phải tiếp tục dưới sự chỉ huy của 作業主任者.
(4) Đúng: điều 517-14 quy định kế hoạch gồm phương pháp, trình tự, máy móc (loại, năng lực) và biện pháp chống đổ, rơi (khu vực cấm vào, giằng giữ).
Từ vựng:
• 解体作業 (かいたいさぎょう): Công việc phá dỡ
• 工作物 (こうさくぶつ): Công trình, vật kết cấu
• 引倒し (ひきたおし): Kéo đổ
• 合図 (あいず): Tín hiệu
• 作業主任者 (さぎょうしゅにんしゃ): Chỉ huy tổ công việc',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 54);

-- No.55
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 55, '施工管理',
  'アスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>特<rt>とく</rt></ruby><ruby>性<rt>せい</rt></ruby>と<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về đặc tính chất lượng và phương pháp thí nghiệm của mặt đường nhựa, mô tả nào KHÔNG thích hợp?',
  '[{"ja": "アスファルトの<ruby>硬<rt>かた</rt></ruby>さを<ruby>調<rt>しら</rt></ruby>べるためには，<ruby>針<rt>しん</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để kiểm tra độ cứng của nhựa đường, tiến hành thí nghiệm độ kim lún."}, {"ja": "<ruby>平<rt>へい</rt></ruby><ruby>坦<rt>たん</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>するためには，<ruby>平<rt>へい</rt></ruby><ruby>坦<rt>たん</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để kiểm tra độ bằng phẳng, tiến hành thí nghiệm độ bằng phẳng."}, {"ja": "アスファルトの<ruby>延<rt>えん</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>調<rt>しら</rt></ruby>べるためには，<ruby>伸<rt>しん</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để kiểm tra tính kéo dài của nhựa đường, tiến hành thí nghiệm độ giãn dài."}, {"ja": "<ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>の<ruby>強<rt>つよ</rt></ruby>さを<ruby>判<rt>はん</rt></ruby><ruby>定<rt>てい</rt></ruby>するためには，<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>貫<rt>かん</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để đánh giá cường độ của nền đường (路床), tiến hành thí nghiệm xuyên tiêu chuẩn."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả không thích hợp.
(1) Đúng: 針入度試験 đo độ cứng của nhựa đường (kim lún càng sâu thì nhựa càng mềm).
(2) Đúng: độ bằng phẳng được đo bằng 平坦性試験 (ví dụ máy đo 3 m).
(3) Đúng: 伸度試験 đo độ giãn dài (tính dẻo) của nhựa đường.
(4) Sai: cường độ nền đường dùng cho thiết kế mặt đường được đánh giá bằng thí nghiệm CBR; 標準貫入試験 (SPT) dùng để khảo sát địa chất dưới sâu (trị số N).
Từ vựng:
• 針入度 (しんにゅうど): Độ kim lún
• 伸度 (しんど): Độ giãn dài
• 平坦性 (へいたんせい): Độ bằng phẳng
• 路床 (ろしょう): Nền đường (lớp đáy áo đường)
• 舗装 (ほそう): Mặt đường, áo đường',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 55);

-- No.56
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 56, '施工管理',
  '<ruby>呼<rt>よ</rt></ruby>び<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>24，スランプ12 cmと<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby>したJIS A 5308レディーミクストコンクリートの<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>について，<ruby>各<rt>かく</rt></ruby><ruby>項<rt>こう</rt></ruby><ruby>目<rt>もく</rt></ruby>の<ruby>判<rt>はん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby>を<strong><ruby>満<rt>まん</rt></ruby><ruby>足<rt>ぞく</rt></ruby>しないもの</strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Bê tông trộn sẵn theo JIS A 5308 được chỉ định cường độ danh nghĩa 24, độ sụt 12 cm. Trong các kết quả thí nghiệm sau, kết quả nào KHÔNG đạt tiêu chuẩn đánh giá?',
  '[{"ja": "<ruby>塩<rt>えん</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>イオン<ruby>含<rt>がん</rt></ruby><ruby>有<rt>ゆう</rt></ruby><ruby>量<rt>りょう</rt></ruby>が，0.8 $\\mathrm{kg/m^3}$であった。", "vi": "Hàm lượng ion clorua là 0.8 $\\mathrm{kg/m^3}$."}, {"ja": "スランプ<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>の<ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>が，13.0 cmであった。", "vi": "Kết quả thí nghiệm độ sụt là 13.0 cm."}, {"ja": "<ruby>空<rt>くう</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>量<rt>りょう</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>の<ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>が，4.5％であった。", "vi": "Kết quả thí nghiệm hàm lượng khí là 4.5%."}, {"ja": "3<ruby>回<rt>かい</rt></ruby>の<ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>の<ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>値<rt>ち</rt></ruby>が，25.0 $\\mathrm{N/mm^2}$であった。", "vi": "Trị trung bình của 3 lần thí nghiệm cường độ chịu nén là 25.0 $\\mathrm{N/mm^2}$."}]'::jsonb,
  0,
  'Đáp án (1) là kết quả không đạt.
(1) Sai (không đạt): hàm lượng ion clorua phải ≤ 0.30 $\mathrm{kg/m^3}$, nên 0.8 $\mathrm{kg/m^3}$ vượt giới hạn.
(2) Đúng (đạt): độ sụt chỉ định 12 cm cho sai số ±2.5 cm, tức 9.5～14.5 cm; 13.0 cm đạt.
(3) Đúng (đạt): hàm lượng khí của bê tông thường là 4.5±1.5%.
(4) Đúng (đạt): trung bình 3 lần phải ≥ cường độ danh nghĩa 24 $\mathrm{N/mm^2}$ (và mỗi lần ≥ 85% = 20.4 $\mathrm{N/mm^2}$); 25.0 đạt.
Từ vựng:
• 呼び強度 (よびきょうど): Cường độ danh nghĩa
• 塩化物イオン含有量 (えんかぶつイオンがんゆうりょう): Hàm lượng ion clorua
• 空気量 (くうきりょう): Hàm lượng khí
• 判定基準 (はんていきじゅん): Tiêu chuẩn đánh giá',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 56);

-- No.57
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 57, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>における，<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>，<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về biện pháp chống ồn, rung trong công trình xây dựng, mô tả nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>，<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>の<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>として，<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>，<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>の<ruby>大<rt>おお</rt></ruby>きさを<ruby>下<rt>さ</rt></ruby>げるほか<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>の<ruby>短<rt>たん</rt></ruby><ruby>縮<rt>しゅく</rt></ruby>を<ruby>検<rt>けん</rt></ruby><ruby>討<rt>とう</rt></ruby>する。", "vi": "Để phòng chống ồn, rung, ngoài việc giảm độ lớn còn xem xét rút ngắn thời gian phát sinh."}, {"ja": "<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>土<rt>ど</rt></ruby>をバックホゥ<ruby>等<rt>など</rt></ruby>でダンプトラックに<ruby>積<rt>つ</rt></ruby>み<ruby>込<rt>こ</rt></ruby>む<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>高<rt>だか</rt></ruby>を<ruby>高<rt>たか</rt></ruby>くして<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>放<rt>ほう</rt></ruby><ruby>出<rt>しゅつ</rt></ruby>をスムーズに<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Khi dùng máy đào gầu nghịch v.v. xúc đất đào lên xe ben, nâng cao chiều cao rơi để đổ đất cho trơn tru."}, {"ja": "<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>待<rt>ま</rt></ruby>ち<ruby>時<rt>じ</rt></ruby>は，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>等<rt>など</rt></ruby>のエンジンをできる<ruby>限<rt>かぎ</rt></ruby>り<ruby>止<rt>と</rt></ruby>めるなど<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>，<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>を<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby>させないようにする。", "vi": "Khi chờ việc, cố gắng tắt động cơ máy xây dựng để không phát sinh ồn, rung."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>は，<ruby>整<rt>せい</rt></ruby><ruby>備<rt>び</rt></ruby><ruby>不<rt>ふ</rt></ruby><ruby>良<rt>りょう</rt></ruby>による<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>，<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>が<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby>しないように<ruby>点<rt>てん</rt></ruby><ruby>検<rt>けん</rt></ruby>，<ruby>整<rt>せい</rt></ruby><ruby>備<rt>び</rt></ruby>を<ruby>十<rt>じゅう</rt></ruby><ruby>分<rt>ぶん</rt></ruby>に<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Kiểm tra, bảo dưỡng đầy đủ máy xây dựng để không phát sinh ồn, rung do bảo dưỡng kém."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không thích hợp.
(1) Đúng: giảm cả cường độ lẫn thời gian phát sinh ồn, rung đều là đối sách.
(2) Sai: chiều cao rơi càng lớn thì tiếng va đập, rung càng lớn (và bụi nhiều); phải HẠ THẤP chiều cao đổ đất.
(3) Đúng: tắt động cơ khi không làm việc (アイドリングストップ).
(4) Đúng: máy được bảo dưỡng tốt sẽ ít ồn, rung.
Từ vựng:
• 騒音 (そうおん): Tiếng ồn
• 振動 (しんどう): Rung động
• 落下高 (らっかだか): Chiều cao rơi
• 整備不良 (せいびふりょう): Bảo dưỡng kém',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 57);

-- No.58
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 58, '施工管理',
  '「<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>に<ruby>係<rt>かか</rt></ruby>る<ruby>資<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>再<rt>さい</rt></ruby><ruby>資<rt>し</rt></ruby><ruby>源<rt>げん</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>等<rt>とう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>法<rt>ほう</rt></ruby><ruby>律<rt>りつ</rt></ruby>」（<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby>リサイクル<ruby>法<rt>ほう</rt></ruby>）に<ruby>定<rt>さだ</rt></ruby>められている<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>資<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>しないもの</strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Vật liệu nào sau đây KHÔNG thuộc "vật liệu xây dựng chỉ định" (特定建設資材) theo Luật Tái chế vật liệu xây dựng (建設リサイクル法)?',
  '[{"ja": "<ruby>廃<rt>はい</rt></ruby>プラスチック<ruby>類<rt>るい</rt></ruby>", "vi": "Nhựa phế thải"}, {"ja": "<ruby>木<rt>もく</rt></ruby><ruby>材<rt>ざい</rt></ruby>", "vi": "Gỗ"}, {"ja": "コンクリート<ruby>及<rt>およ</rt></ruby>び<ruby>鉄<rt>てつ</rt></ruby>から<ruby>成<rt>な</rt></ruby>る<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>資<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby>", "vi": "Vật liệu xây dựng làm từ bê tông và sắt"}, {"ja": "アスファルト・コンクリート", "vi": "Bê tông nhựa (asphalt concrete)"}]'::jsonb,
  0,
  'Đáp án (1) là vật liệu không thuộc loại chỉ định.
4 loại 特定建設資材 theo Lệnh thi hành Luật: bê tông; vật liệu làm từ bê tông và sắt; gỗ; bê tông nhựa.
(1) Đúng (không thuộc): 廃プラスチック類 không nằm trong 4 loại chỉ định.
(2) Sai: gỗ (木材) là 特定建設資材.
(3) Sai: vật liệu từ bê tông và sắt là 特定建設資材.
(4) Sai: bê tông nhựa (アスファルト・コンクリート) là 特定建設資材.
Từ vựng:
• 特定建設資材 (とくていけんせつしざい): Vật liệu xây dựng chỉ định
• 再資源化 (さいしげんか): Tái chế thành tài nguyên
• 廃プラスチック類 (はいプラスチックるい): Nhựa phế thải
• 該当 (がいとう): Thuộc, tương ứng',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 58);

-- No.59
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 59, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby>に<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>なコーン<ruby>指<rt>し</rt></ruby><ruby>数<rt>すう</rt></ruby>の<ruby>値<rt>あたい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］の［イ］〜［ニ］に<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
・<ruby>被<rt>ひ</rt></ruby>けん<ruby>引<rt>いん</rt></ruby><ruby>式<rt>しき</rt></ruby>スクレーパ（<ruby>小<rt>こ</rt></ruby><ruby>型<rt>がた</rt></ruby>）よりダンプトラックの<ruby>方<rt>ほう</rt></ruby>がコーン<ruby>指<rt>し</rt></ruby><ruby>数<rt>すう</rt></ruby>は［イ］。
・スクレープドーザより［ロ］の<ruby>方<rt>ほう</rt></ruby>がコーン<ruby>指<rt>し</rt></ruby><ruby>数<rt>すう</rt></ruby>は<ruby>小<rt>ちい</rt></ruby>さい。
・<ruby>自<rt>じ</rt></ruby><ruby>走<rt>そう</rt></ruby><ruby>式<rt>しき</rt></ruby>スクレーパ（<ruby>小<rt>こ</rt></ruby><ruby>型<rt>がた</rt></ruby>）より<ruby>超<rt>ちょう</rt></ruby><ruby>湿<rt>しっ</rt></ruby><ruby>地<rt>ち</rt></ruby>ブルドーザの<ruby>方<rt>ほう</rt></ruby>がコーン<ruby>指<rt>し</rt></ruby><ruby>数<rt>すう</rt></ruby>は［ハ］。
・<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>ブルドーザ（21 t <ruby>級<rt>きゅう</rt></ruby>）より［ニ］の<ruby>方<rt>ほう</rt></ruby>がコーン<ruby>指<rt>し</rt></ruby><ruby>数<rt>すう</rt></ruby>は<ruby>大<rt>おお</rt></ruby>きい。',
  'Tổ hợp từ ngữ điền vào các ô trống (イ)～(ニ) trong đoạn văn dưới đây về chỉ số côn (コーン指数) cần thiết để máy xây dựng di chuyển, tổ hợp nào THÍCH HỢP?
・So với máy cạp kéo theo (loại nhỏ), xe ben cần chỉ số côn ［イ］.
・［ロ］ cần chỉ số côn nhỏ hơn máy ủi cạp.
・So với máy cạp tự hành (loại nhỏ), máy ủi đầm lầy siêu yếu cần chỉ số côn ［ハ］.
・［ニ］ cần chỉ số côn lớn hơn máy ủi thường (cấp 21 t).',
  '[{"ja": "イ：<ruby>大<rt>おお</rt></ruby>きい　ロ：<ruby>超<rt>ちょう</rt></ruby><ruby>湿<rt>しっ</rt></ruby><ruby>地<rt>ち</rt></ruby>ブルドーザ　ハ：<ruby>小<rt>ちい</rt></ruby>さい　ニ：ダンプトラック", "vi": "(イ) lớn hơn　(ロ) Máy ủi đầm lầy siêu yếu　(ハ) nhỏ hơn　(ニ) Xe ben"}, {"ja": "イ：<ruby>小<rt>ちい</rt></ruby>さい　ロ：<ruby>自<rt>じ</rt></ruby><ruby>走<rt>そう</rt></ruby><ruby>式<rt>しき</rt></ruby>スクレーパ（<ruby>小<rt>こ</rt></ruby><ruby>型<rt>がた</rt></ruby>）　ハ：<ruby>大<rt>おお</rt></ruby>きい　ニ：ダンプトラック", "vi": "(イ) nhỏ hơn　(ロ) Máy cạp tự hành (loại nhỏ)　(ハ) lớn hơn　(ニ) Xe ben"}, {"ja": "イ：<ruby>大<rt>おお</rt></ruby>きい　ロ：<ruby>自<rt>じ</rt></ruby><ruby>走<rt>そう</rt></ruby><ruby>式<rt>しき</rt></ruby>スクレーパ（<ruby>小<rt>こ</rt></ruby><ruby>型<rt>がた</rt></ruby>）　ハ：<ruby>小<rt>ちい</rt></ruby>さい　ニ：<ruby>湿<rt>しっ</rt></ruby><ruby>地<rt>ち</rt></ruby>ブルドーザ", "vi": "(イ) lớn hơn　(ロ) Máy cạp tự hành (loại nhỏ)　(ハ) nhỏ hơn　(ニ) Máy ủi đầm lầy"}, {"ja": "イ：<ruby>小<rt>ちい</rt></ruby>さい　ロ：<ruby>超<rt>ちょう</rt></ruby><ruby>湿<rt>しっ</rt></ruby><ruby>地<rt>ち</rt></ruby>ブルドーザ　ハ：<ruby>大<rt>おお</rt></ruby>きい　ニ：<ruby>湿<rt>しっ</rt></ruby><ruby>地<rt>ち</rt></ruby>ブルドーザ", "vi": "(イ) nhỏ hơn　(ロ) Máy ủi đầm lầy siêu yếu　(ハ) lớn hơn　(ニ) Máy ủi đầm lầy"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp đúng.
Chỉ số côn tối thiểu tham khảo ($\mathrm{kN/m^2}$): máy ủi đầm lầy siêu yếu 200; máy ủi đầm lầy 300; máy ủi cạp 600; máy ủi thường cấp 21 t 700; máy cạp kéo theo loại nhỏ 700; máy cạp tự hành loại nhỏ 1000; xe ben 1200.
(1) Đúng: xe ben (1200) lớn hơn máy cạp kéo theo (700); máy ủi đầm lầy siêu yếu (200) nhỏ hơn máy ủi cạp (600) và máy cạp tự hành (1000); xe ben lớn hơn máy ủi 21 t.
(2) Sai: (イ) xe ben cần lớn hơn; (ロ) máy cạp tự hành cần lớn hơn máy ủi cạp; (ハ) phải là nhỏ hơn.
(3) Sai: (ロ) máy cạp tự hành không nhỏ hơn máy ủi cạp; (ニ) máy ủi đầm lầy (300) nhỏ hơn máy ủi 21 t.
(4) Sai: (イ), (ハ) ngược; (ニ) máy ủi đầm lầy nhỏ hơn máy ủi 21 t.
Từ vựng:
• コーン指数 (コーンしすう): Chỉ số côn
• 走行 (そうこう): Di chuyển, chạy
• 被けん引式 (ひけんいんしき): Kiểu được kéo
• 自走式 (じそうしき): Kiểu tự hành
• 超湿地 (ちょうしっち): Đất đầm lầy siêu yếu',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 59);

-- No.60
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 60, '施工管理',
  '<ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いる<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>力<rt>りょく</rt></ruby>・<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>効<rt>こう</rt></ruby><ruby>率<rt>りつ</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］の［イ］〜［ニ］に<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
・<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>力<rt>りょく</rt></ruby>は，<ruby>単<rt>たん</rt></ruby><ruby>独<rt>どく</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>組<rt>く</rt></ruby>み<ruby>合<rt>あ</rt></ruby>わされた<ruby>一<rt>いち</rt></ruby><ruby>群<rt>ぐん</rt></ruby>の<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の［イ］の<ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>量<rt>りょう</rt></ruby>で<ruby>表<rt>あらわ</rt></ruby>される。
・ブルドーザの<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>効<rt>こう</rt></ruby><ruby>率<rt>りつ</rt></ruby>は，<ruby>岩<rt>がん</rt></ruby><ruby>塊<rt>かい</rt></ruby>・<ruby>玉<rt>たま</rt></ruby><ruby>石<rt>いし</rt></ruby>より<ruby>砂<rt>すな</rt></ruby>の<ruby>方<rt>ほう</rt></ruby>が［ロ］なる。
・<ruby>組<rt>く</rt></ruby>み<ruby>合<rt>あ</rt></ruby>わせた<ruby>一<rt>いち</rt></ruby><ruby>連<rt>れん</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>力<rt>りょく</rt></ruby>は，<ruby>組<rt>く</rt></ruby>み<ruby>合<rt>あ</rt></ruby>わせた<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>中<rt>なか</rt></ruby>で［ハ］の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>力<rt>りょく</rt></ruby>によって<ruby>決<rt>けっ</rt></ruby><ruby>定<rt>てい</rt></ruby>される。
・<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>効<rt>こう</rt></ruby><ruby>率<rt>りつ</rt></ruby>は，<ruby>気<rt>き</rt></ruby><ruby>象<rt>しょう</rt></ruby><ruby>条<rt>じょう</rt></ruby><ruby>件<rt>けん</rt></ruby>，<ruby>地<rt>ち</rt></ruby><ruby>形<rt>けい</rt></ruby>，［ニ］<ruby>等<rt>など</rt></ruby>によって<ruby>影<rt>えい</rt></ruby><ruby>響<rt>きょう</rt></ruby>を<ruby>受<rt>う</rt></ruby>ける。',
  'Tổ hợp từ ngữ điền vào các ô trống (イ)～(ニ) trong đoạn văn dưới đây về năng lực làm việc và hiệu suất làm việc của máy làm đất, tổ hợp nào THÍCH HỢP?
・Năng lực làm việc của máy xây dựng được biểu thị bằng khối lượng công việc trung bình ［イ］ của một máy đơn hoặc một nhóm máy phối hợp.
・Hiệu suất làm việc của máy ủi đối với cát ［ロ］ hơn so với đá tảng, đá cuội.
・Năng lực của một chuỗi công việc phối hợp được quyết định bởi năng lực ［ハ］ trong các máy phối hợp.
・Hiệu suất làm việc của máy chịu ảnh hưởng bởi điều kiện thời tiết, địa hình, ［ニ］ v.v.',
  '[{"ja": "イ：<ruby>面<rt>めん</rt></ruby><ruby>積<rt>せき</rt></ruby><ruby>当<rt>あ</rt></ruby>たり　ロ：<ruby>大<rt>おお</rt></ruby>きく　ハ：<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby>　ニ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>員<rt>いん</rt></ruby>の<ruby>人<rt>にん</rt></ruby><ruby>数<rt>ずう</rt></ruby>", "vi": "(イ) trên một đơn vị diện tích　(ロ) lớn　(ハ) lớn nhất　(ニ) số công nhân"}, {"ja": "イ：<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>当<rt>あ</rt></ruby>たり　ロ：<ruby>小<rt>ちい</rt></ruby>さく　ハ：<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby>　ニ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>広<rt>ひろ</rt></ruby>さ", "vi": "(イ) trên một đơn vị thời gian　(ロ) nhỏ　(ハ) lớn nhất　(ニ) độ rộng của mặt bằng thi công"}, {"ja": "イ：<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>当<rt>あ</rt></ruby>たり　ロ：<ruby>大<rt>おお</rt></ruby>きく　ハ：<ruby>最<rt>さい</rt></ruby><ruby>小<rt>しょう</rt></ruby>　ニ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>広<rt>ひろ</rt></ruby>さ", "vi": "(イ) trên một đơn vị thời gian　(ロ) lớn　(ハ) nhỏ nhất　(ニ) độ rộng của mặt bằng thi công"}, {"ja": "イ：<ruby>面<rt>めん</rt></ruby><ruby>積<rt>せき</rt></ruby><ruby>当<rt>あ</rt></ruby>たり　ロ：<ruby>小<rt>ちい</rt></ruby>さく　ハ：<ruby>最<rt>さい</rt></ruby><ruby>小<rt>しょう</rt></ruby>　ニ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>員<rt>いん</rt></ruby>の<ruby>人<rt>にん</rt></ruby><ruby>数<rt>ずう</rt></ruby>", "vi": "(イ) trên một đơn vị diện tích　(ロ) nhỏ　(ハ) nhỏ nhất　(ニ) số công nhân"}]'::jsonb,
  2,
  'Đáp án (3) là tổ hợp đúng.
(1) Sai: (イ) phải là theo thời gian; (ハ) phải là nhỏ nhất; (ニ) phải là độ rộng mặt bằng.
(2) Sai: (ロ) cát dễ ủi nên hiệu suất lớn hơn; (ハ) năng lực chuỗi bị quyết định bởi máy có năng lực nhỏ nhất.
(3) Đúng: năng lực = khối lượng trung bình mỗi giờ; ủi cát hiệu suất cao hơn đá tảng; máy yếu nhất là "nút cổ chai"; mặt bằng rộng hẹp ảnh hưởng hiệu suất.
(4) Sai: (イ) phải là theo thời gian; (ロ) phải là lớn; (ニ) phải là độ rộng mặt bằng.
Từ vựng:
• 作業能力 (さぎょうのうりょく): Năng lực làm việc
• 作業効率 (さぎょうこうりつ): Hiệu suất làm việc
• 岩塊 (がんかい): Đá tảng
• 玉石 (たまいし): Đá cuội
• 時間当たり (じかんあたり): Trên mỗi đơn vị thời gian',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 60);

-- No.61
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 61, '施工管理',
  '<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>と<ruby>特<rt>とく</rt></ruby><ruby>徴<rt>ちょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①〜④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもののみを<ruby>全<rt>すべ</rt></ruby>てあげている<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せ</strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
①ガントチャートは，<ruby>縦<rt>たて</rt></ruby><ruby>軸<rt>じく</rt></ruby>に<ruby>部<rt>ぶ</rt></ruby><ruby>分<rt>ぶん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>をとり，<ruby>横<rt>よこ</rt></ruby><ruby>軸<rt>じく</rt></ruby>にその<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>に<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>な<ruby>日<rt>にっ</rt></ruby><ruby>数<rt>すう</rt></ruby>を<ruby>棒<rt>ぼう</rt></ruby><ruby>線<rt>せん</rt></ruby>で<ruby>記<rt>き</rt></ruby><ruby>入<rt>にゅう</rt></ruby>した<ruby>図<rt>ず</rt></ruby><ruby>表<rt>ひょう</rt></ruby>である。
②<ruby>出<rt>で</rt></ruby><ruby>来<rt>き</rt></ruby><ruby>高<rt>だか</rt></ruby><ruby>累<rt>るい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>出<rt>で</rt></ruby><ruby>来<rt>き</rt></ruby><ruby>高<rt>だか</rt></ruby><ruby>比<rt>ひ</rt></ruby><ruby>率<rt>りつ</rt></ruby>の<ruby>累<rt>るい</rt></ruby><ruby>計<rt>けい</rt></ruby>を<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>で<ruby>表<rt>あらわ</rt></ruby>した<ruby>図<rt>ず</rt></ruby><ruby>表<rt>ひょう</rt></ruby>である。
③グラフ<ruby>式<rt>しき</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>ごとの<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>を<ruby>斜<rt>しゃ</rt></ruby><ruby>線<rt>せん</rt></ruby>で<ruby>表<rt>あらわ</rt></ruby>した<ruby>図<rt>ず</rt></ruby><ruby>表<rt>ひょう</rt></ruby>である。
④バーチャートは，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>を<ruby>系<rt>けい</rt></ruby><ruby>統<rt>とう</rt></ruby>だてて<ruby>明<rt>めい</rt></ruby><ruby>確<rt>かく</rt></ruby>にし，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>相<rt>そう</rt></ruby><ruby>互<rt>ご</rt></ruby>の<ruby>関<rt>かん</rt></ruby><ruby>連<rt>れん</rt></ruby>や<ruby>順<rt>じゅん</rt></ruby><ruby>序<rt>じょ</rt></ruby>，<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>期<rt>き</rt></ruby>を<ruby>表<rt>あらわ</rt></ruby>した<ruby>図<rt>ず</rt></ruby><ruby>表<rt>ひょう</rt></ruby>である。',
  'Trong 4 mô tả ①～④ dưới đây về các loại biểu đồ tiến độ và đặc điểm của chúng, tổ hợp nào gồm TẤT CẢ và chỉ những mô tả THÍCH HỢP?
① Biểu đồ Gantt: trục dọc là công việc bộ phận, trục ngang ghi số ngày cần thiết bằng thanh ngang.
② Đường cong luỹ kế khối lượng hoàn thành: biểu thị bằng đường cong tỷ lệ khối lượng hoàn thành luỹ kế của toàn công trình.
③ Biểu đồ tiến độ dạng đồ thị: biểu thị tiến độ từng loại công việc bằng đường xiên.
④ Biểu đồ thanh (bar chart): làm rõ nội dung công trình một cách hệ thống, thể hiện quan hệ, trình tự giữa các công việc và thời gian thi công.',
  '[{"ja": "①②", "vi": "①②"}, {"ja": "①④", "vi": "①④"}, {"ja": "②③", "vi": "②③"}, {"ja": "③④", "vi": "③④"}]'::jsonb,
  2,
  'Đáp án (3) là ②③.
① Sai: biểu đồ Gantt có trục ngang là tỷ lệ hoàn thành (%), còn biểu thị số ngày là bar chart.
② Đúng: đường cong 出来高累計曲線 thể hiện % khối lượng luỹ kế theo thời gian.
③ Đúng: グラフ式工程表 vẽ tiến độ từng công việc bằng đường xiên.
④ Sai: mô tả quan hệ và trình tự giữa các công việc là đặc điểm của sơ đồ mạng (ネットワーク式工程表).
(1) Sai: có ① (sai).
(2) Sai: ①④ đều sai.
(3) Đúng: ② và ③ đều thích hợp.
(4) Sai: có ④ (sai).
Từ vựng:
• 工程表 (こうていひょう): Biểu đồ tiến độ
• ガントチャート: Biểu đồ Gantt (theo % hoàn thành)
• 出来高 (できだか): Khối lượng hoàn thành
• 棒線 (ぼうせん): Đường thanh
• 斜線 (しゃせん): Đường xiên',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 61);

-- No.62
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 62, '施工管理',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>のネットワーク<ruby>式<rt>しき</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>について<ruby>記<rt>き</rt></ruby><ruby>載<rt>さい</rt></ruby>している<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］の［イ］〜［ニ］に<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。ただし，<ruby>図<rt>ず</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>のイベント<ruby>間<rt>かん</rt></ruby>のA〜Hは<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>，<ruby>数<rt>すう</rt></ruby><ruby>字<rt>じ</rt></ruby>は<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>日<rt>にっ</rt></ruby><ruby>数<rt>すう</rt></ruby>を<ruby>表<rt>あらわ</rt></ruby>す。
・［イ］<ruby>及<rt>およ</rt></ruby>び［ロ］は，クリティカルパス<ruby>上<rt>じょう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>である。
・<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Hの<ruby>最<rt>さい</rt></ruby><ruby>早<rt>そう</rt></ruby><ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>刻<rt>こく</rt></ruby>は，［ハ］である。
・この<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>期<rt>き</rt></ruby>は，［ニ］である。',
  'Với sơ đồ mạng tiến độ ở hình dưới (A～H là công việc, con số là số ngày), tổ hợp từ ngữ điền vào (イ)～(ニ) nào ĐÚNG?
・［イ］ và ［ロ］ là công việc nằm trên đường găng.
・Thời điểm bắt đầu sớm nhất của công việc H là ［ハ］.
・Tổng thời gian thi công là ［ニ］.',
  '[{"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>C　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>F　ハ：18 <ruby>日<rt>にち</rt></ruby>　ニ：22 <ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "(イ) Công việc C　(ロ) Công việc F　(ハ) Ngày 18　(ニ) 22 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>C　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>F　ハ：20 <ruby>日<rt>にち</rt></ruby>　ニ：22 <ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "(イ) Công việc C　(ロ) Công việc F　(ハ) Ngày 20　(ニ) 22 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>B　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>E　ハ：18 <ruby>日<rt>にち</rt></ruby>　ニ：23 <ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "(イ) Công việc B　(ロ) Công việc E　(ハ) Ngày 18　(ニ) 23 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>B　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>E　ハ：20 <ruby>日<rt>にち</rt></ruby>　ニ：23 <ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "(イ) Công việc B　(ロ) Công việc E　(ハ) Ngày 20　(ニ) 23 ngày"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp đúng.
Tính thời điểm sớm nhất: sự kiện ① = 5; ③ = 5+7 = 12; ② = 5+4 = 9; ④ = max(5+6 = 11, 12 theo đường giả) = 12; ⑤ = max(12+8 = 20, 12+7 = 19) = 20; ⑥ = max(20+3 = 23, 9+12 = 21) = 23.
Đường găng: A → B → E → H (5+7+8+3 = 23 ngày).
(1) Sai: C, F không nằm trên đường găng; H bắt đầu sớm nhất là ngày 20, tổng 23 ngày.
(2) Sai: C, F không găng; tổng không phải 22 ngày.
(3) Sai: H không thể bắt đầu ở ngày 18 vì E kết thúc sớm nhất ngày 20.
(4) Đúng: B, E găng, H bắt đầu sớm nhất ngày 20, tổng 23 ngày.
Từ vựng:
• ネットワーク式工程表 (ネットワークしきこうていひょう): Sơ đồ mạng tiến độ
• クリティカルパス: Đường găng
• 最早開始時刻 (さいそうかいしじこく): Thời điểm bắt đầu sớm nhất
• 工期 (こうき): Thời gian thi công',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R6-2/q62.png'
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 62);

-- No.63
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 63, '施工管理',
  '<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>床<rt>ゆか</rt></ruby>の<ruby>端<rt>はし</rt></ruby>，<ruby>開<rt>かい</rt></ruby><ruby>口<rt>こう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>における<ruby>墜<rt>つい</rt></ruby><ruby>落<rt>らく</rt></ruby>・<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］の［イ］〜［ニ］に<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>則<rt>そく</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
・<ruby>高<rt>たか</rt></ruby>さが2m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>床<rt>ゆか</rt></ruby>の<ruby>端<rt>はし</rt></ruby>，<ruby>開<rt>かい</rt></ruby><ruby>口<rt>こう</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>等<rt>とう</rt></ruby>で<ruby>墜<rt>つい</rt></ruby><ruby>落<rt>らく</rt></ruby>により<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>を<ruby>及<rt>およ</rt></ruby>ぼすおそれがある<ruby>箇<rt>か</rt></ruby><ruby>所<rt>しょ</rt></ruby>には，［イ］，［ロ］，<ruby>覆<rt>おお</rt></ruby>い<ruby>等<rt>とう</rt></ruby>を<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>する。
・［イ］<ruby>等<rt>とう</rt></ruby>の<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>が<ruby>著<rt>いちじる</rt></ruby>しく<ruby>困<rt>こん</rt></ruby><ruby>難<rt>なん</rt></ruby>なときは，<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>のため［ハ］，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に［ニ］を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>させる。
・［ニ］<ruby>等<rt>とう</rt></ruby><ruby>及<rt>およ</rt></ruby>びその<ruby>取<rt>とり</rt></ruby><ruby>付<rt>つ</rt></ruby>け<ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>異<rt>い</rt></ruby><ruby>常<rt>じょう</rt></ruby>の<ruby>有<rt>う</rt></ruby><ruby>無<rt>む</rt></ruby>については<ruby>随<rt>ずい</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>点<rt>てん</rt></ruby><ruby>検<rt>けん</rt></ruby>する。',
  'Theo Quy tắc an toàn vệ sinh lao động, tổ hợp từ ngữ điền vào (イ)～(ニ) trong đoạn văn về phòng chống rơi ngã tại mép sàn thao tác, lỗ mở, tổ hợp nào THÍCH HỢP?
・Ở mép sàn thao tác, lỗ mở cao từ 2 m trở lên có nguy cơ gây nguy hiểm do rơi ngã, phải lắp ［イ］, ［ロ］, nắp che v.v.
・Khi việc lắp ［イ］ v.v. rất khó khăn, để bảo đảm an toàn phải ［ハ］ và cho người lao động dùng ［ニ］.
・Phải kiểm tra bất cứ lúc nào xem ［ニ］ v.v. và thiết bị neo giữ có bất thường không.',
  '[{"ja": "イ：<ruby>囲<rt>かこ</rt></ruby>い　ロ：<ruby>手<rt>て</rt></ruby>すり　ハ：<ruby>防<rt>ぼう</rt></ruby><ruby>網<rt>もう</rt></ruby>を<ruby>張<rt>は</rt></ruby>り　ニ：<ruby>要<rt>よう</rt></ruby><ruby>求<rt>きゅう</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>墜<rt>つい</rt></ruby><ruby>落<rt>らく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>器<rt>き</rt></ruby><ruby>具<rt>ぐ</rt></ruby>", "vi": "(イ) Rào chắn　(ロ) Tay vịn　(ハ) Căng lưới phòng hộ　(ニ) Dụng cụ chống rơi ngã đạt tính năng yêu cầu"}, {"ja": "イ：<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>　ロ：<ruby>中<rt>なか</rt></ruby>さん　ハ：<ruby>昇<rt>しょう</rt></ruby><ruby>降<rt>こう</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby>を<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>し　ニ：<ruby>梯<rt>はし</rt></ruby><ruby>子<rt>ご</rt></ruby>", "vi": "(イ) Giàn giáo　(ロ) Thanh chắn giữa　(ハ) Lắp thiết bị lên xuống　(ニ) Thang"}, {"ja": "イ：<ruby>囲<rt>かこ</rt></ruby>い　ロ：<ruby>手<rt>て</rt></ruby>すり　ハ：<ruby>昇<rt>しょう</rt></ruby><ruby>降<rt>こう</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby>を<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>し　ニ：<ruby>要<rt>よう</rt></ruby><ruby>求<rt>きゅう</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>墜<rt>つい</rt></ruby><ruby>落<rt>らく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>器<rt>き</rt></ruby><ruby>具<rt>ぐ</rt></ruby>", "vi": "(イ) Rào chắn　(ロ) Tay vịn　(ハ) Lắp thiết bị lên xuống　(ニ) Dụng cụ chống rơi ngã đạt tính năng yêu cầu"}, {"ja": "イ：<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>　ロ：<ruby>中<rt>なか</rt></ruby>さん　ハ：<ruby>防<rt>ぼう</rt></ruby><ruby>網<rt>もう</rt></ruby>を<ruby>張<rt>は</rt></ruby>り　ニ：<ruby>梯<rt>はし</rt></ruby><ruby>子<rt>ご</rt></ruby>", "vi": "(イ) Giàn giáo　(ロ) Thanh chắn giữa　(ハ) Căng lưới phòng hộ　(ニ) Thang"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp đúng.
(1) Đúng: điều 519 quy định khoản 1 phải lắp 囲い, 手すり, 覆い v.v.; khoản 2 khi khó lắp thì phải 防網を張り và cho dùng 要求性能墜落制止用器具; điều 521 khoản 2 yêu cầu kiểm tra thường xuyên dụng cụ và thiết bị neo.
(2) Sai: điều 519 không yêu cầu lắp giàn giáo, thanh giữa; thiết bị lên xuống và thang không phải biện pháp chống rơi tại mép sàn.
(3) Sai: (ハ) phải là căng lưới phòng hộ, không phải lắp thiết bị lên xuống.
(4) Sai: (イ), (ロ) phải là rào chắn, tay vịn; (ニ) không phải thang.
Từ vựng:
• 墜落 (ついらく): Rơi ngã
• 開口部 (かいこうぶ): Lỗ mở
• 囲い (かこい): Rào chắn, tường bao
• 防網 (ぼうもう): Lưới phòng hộ
• 要求性能墜落制止用器具 (ようきゅうせいのうついらくせいしようきぐ): Dụng cụ chống rơi ngã đạt tính năng yêu cầu',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 63);

-- No.64
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 64, '施工管理',
  '<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いた<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>において，<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>行<rt>おこな</rt></ruby>うべき<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①〜④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>則<rt>そく</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>正<rt>ただ</rt></ruby>しいものの<ruby>数<rt>かず</rt></ruby></strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
①<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>から<ruby>離<rt>はな</rt></ruby>れるときは，バケット<ruby>等<rt>とう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>置<rt>ち</rt></ruby>を<ruby>地<rt>ち</rt></ruby><ruby>上<rt>じょう</rt></ruby>に<ruby>下<rt>お</rt></ruby>ろし，<ruby>原<rt>げん</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>機<rt>き</rt></ruby>を<ruby>止<rt>と</rt></ruby>め，かつ，<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby>ブレーキをかけさせなければならない。
②<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby>について<ruby>誘<rt>ゆう</rt></ruby><ruby>導<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>を<ruby>置<rt>お</rt></ruby>くときは，<ruby>一<rt>いっ</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>合<rt>あい</rt></ruby><ruby>図<rt>ず</rt></ruby>を<ruby>定<rt>さだ</rt></ruby>めて<ruby>合<rt>あい</rt></ruby><ruby>図<rt>ず</rt></ruby>させ，<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>はその<ruby>合<rt>あい</rt></ruby><ruby>図<rt>ず</rt></ruby>に<ruby>従<rt>したが</rt></ruby>わなければならない。
③<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いて<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，その<ruby>日<rt>ひ</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby>する<ruby>前<rt>まえ</rt></ruby>に，ブレーキ<ruby>及<rt>およ</rt></ruby>びクラッチの<ruby>機<rt>き</rt></ruby><ruby>能<rt>のう</rt></ruby>について<ruby>点<rt>てん</rt></ruby><ruby>検<rt>けん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。
④<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いて<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，<ruby>乗<rt>じょう</rt></ruby><ruby>車<rt>しゃ</rt></ruby><ruby>席<rt>せき</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>外<rt>がい</rt></ruby>の<ruby>箇<rt>か</rt></ruby><ruby>所<rt>しょ</rt></ruby>に<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>を<ruby>乗<rt>の</rt></ruby>せてはならない。',
  'Trong công việc dùng máy xây dựng loại xe (車両系建設機械), với 4 mô tả ①～④ dưới đây về việc người sử dụng lao động phải làm, theo Quy tắc ATVSLĐ, SỐ mô tả ĐÚNG là bao nhiêu?
① Khi người vận hành rời vị trí lái, phải yêu cầu hạ gầu và thiết bị công tác xuống đất, tắt động cơ và kéo phanh di chuyển.
② Khi bố trí người hướng dẫn, phải quy định tín hiệu thống nhất để ra hiệu; người vận hành phải làm theo tín hiệu đó.
③ Trước khi bắt đầu công việc trong ngày, phải kiểm tra chức năng phanh và ly hợp.
④ Không được cho người lao động ngồi ở vị trí ngoài ghế ngồi.',
  '[{"ja": "1つ", "vi": "1 mô tả"}, {"ja": "2つ", "vi": "2 mô tả"}, {"ja": "3つ", "vi": "3 mô tả"}, {"ja": "4つ", "vi": "4 mô tả"}]'::jsonb,
  3,
  'Đáp án (4) là 4 mô tả đúng.
① Đúng: điều 160 Quy tắc ATVSLĐ (hạ thiết bị công tác, dừng động cơ, kéo phanh chống trôi).
② Đúng: điều 159 (quy định tín hiệu, người vận hành phải tuân theo).
③ Đúng: điều 170 (kiểm tra phanh, ly hợp trước khi bắt đầu công việc trong ngày).
④ Đúng: điều 162 (cấm chở người ngoài ghế ngồi).
(1) Sai: số mô tả đúng không phải 1.
(2) Sai: số mô tả đúng không phải 2.
(3) Sai: số mô tả đúng không phải 3.
(4) Đúng: cả ①②③④ đều đúng.
Từ vựng:
• 車両系建設機械 (しゃりょうけいけんせつきかい): Máy xây dựng loại xe
• 誘導者 (ゆうどうしゃ): Người hướng dẫn, xi-nhan
• 原動機 (げんどうき): Động cơ
• 点検 (てんけん): Kiểm tra
• 乗車席 (じょうしゃせき): Ghế ngồi trên xe',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 64);

-- No.65
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 65, '施工管理',
  '$\bar{x}$−R <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①〜④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもののみを<ruby>全<rt>すべ</rt></ruby>てあげている<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せ</strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
①<ruby>各<rt>かく</rt></ruby><ruby>組<rt>くみ</rt></ruby>の<ruby>試<rt>し</rt></ruby><ruby>料<rt>りょう</rt></ruby>の<ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>値<rt>ち</rt></ruby> $\bar{x}$ を<ruby>計<rt>けい</rt></ruby><ruby>算<rt>さん</rt></ruby>し，<ruby>各<rt>かく</rt></ruby><ruby>組<rt>くみ</rt></ruby>の<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>値<rt>ち</rt></ruby>と<ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>値<rt>ち</rt></ruby>の<ruby>差<rt>さ</rt></ruby>Rを<ruby>計<rt>けい</rt></ruby><ruby>算<rt>さん</rt></ruby>する。
②$\bar{x}$ <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>とR <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>中<rt>ちゅう</rt></ruby><ruby>心<rt>しん</rt></ruby><ruby>線<rt>せん</rt></ruby>の<ruby>値<rt>あたい</rt></ruby>は，$\bar{x}$ と Rのそれぞれの<ruby>中<rt>ちゅう</rt></ruby><ruby>央<rt>おう</rt></ruby><ruby>値<rt>ち</rt></ruby>となる。
③$\bar{x}$ <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>，R <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>上<rt>じょう</rt></ruby><ruby>方<rt>ほう</rt></ruby>，<ruby>下<rt>か</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>界<rt>かい</rt></ruby><ruby>線<rt>せん</rt></ruby>をそれぞれの<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>界<rt>かい</rt></ruby><ruby>公<rt>こう</rt></ruby><ruby>式<rt>しき</rt></ruby>で<ruby>計<rt>けい</rt></ruby><ruby>算<rt>さん</rt></ruby>する。
④<ruby>中<rt>ちゅう</rt></ruby><ruby>心<rt>しん</rt></ruby><ruby>線<rt>せん</rt></ruby>，<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>界<rt>かい</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>求<rt>もと</rt></ruby>められた$\bar{x}$ と Rをそれぞれ<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>紙<rt>し</rt></ruby>に<ruby>記<rt>き</rt></ruby><ruby>入<rt>にゅう</rt></ruby>する。',
  'Trong 4 mô tả ①～④ dưới đây về cách lập biểu đồ kiểm soát $\bar{x}$−R (xem hình dưới), tổ hợp nào gồm TẤT CẢ và chỉ những mô tả THÍCH HỢP?
① Tính trị trung bình $\bar{x}$ của mẫu từng nhóm, rồi tính R là hiệu giữa giá trị đo lớn nhất và trị trung bình của từng nhóm.
② Giá trị đường tâm của biểu đồ $\bar{x}$ và biểu đồ R là trung vị của $\bar{x}$ và của R.
③ Tính đường giới hạn kiểm soát trên, dưới của biểu đồ $\bar{x}$ và biểu đồ R bằng công thức giới hạn kiểm soát tương ứng.
④ Ghi đường tâm, đường giới hạn kiểm soát và các giá trị $\bar{x}$, R đã tính lên giấy vẽ biểu đồ kiểm soát.',
  '[{"ja": "①②", "vi": "①②"}, {"ja": "①③", "vi": "①③"}, {"ja": "②④", "vi": "②④"}, {"ja": "③④", "vi": "③④"}]'::jsonb,
  3,
  'Đáp án (4) là ③④.
① Sai: R là phạm vi = giá trị lớn nhất − giá trị NHỎ NHẤT trong nhóm.
② Sai: đường tâm là trị TRUNG BÌNH của các $\bar{x}$ (tức $\bar{\bar{x}}$) và của các R (tức $\bar{R}$), không phải trung vị.
③ Đúng: UCL, LCL tính theo công thức, ví dụ $\bar{\bar{x}} \pm A_2\bar{R}$ cho biểu đồ $\bar{x}$; $D_4\bar{R}$, $D_3\bar{R}$ cho biểu đồ R.
④ Đúng: vẽ đường tâm, đường giới hạn rồi chấm các điểm $\bar{x}$, R lên biểu đồ.
(1) Sai: ①② đều sai.
(2) Sai: có ① (sai).
(3) Sai: có ② (sai).
(4) Đúng: ③ và ④ đều thích hợp.
Từ vựng:
• 管理図 (かんりず): Biểu đồ kiểm soát
• 平均値 (へいきんち): Trị trung bình
• 中心線 (ちゅうしんせん): Đường tâm (CL)
• 管理限界線 (かんりげんかいせん): Đường giới hạn kiểm soát
• 中央値 (ちゅうおうち): Trung vị',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R6-2/q65.png'
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 65);

-- No.66
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 66, '施工管理',
  '<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めの<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①〜④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもののみを<ruby>全<rt>すべ</rt></ruby>てあげている<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せ</strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
①ICT <ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>での<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>生<rt>せい</rt></ruby><ruby>産<rt>さん</rt></ruby><ruby>性<rt>せい</rt></ruby>の<ruby>向<rt>こう</rt></ruby><ruby>上<rt>じょう</rt></ruby>や<ruby>働<rt>はたら</rt></ruby>き<ruby>方<rt>かた</rt></ruby><ruby>改<rt>かい</rt></ruby><ruby>革<rt>かく</rt></ruby>への<ruby>対<rt>たい</rt></ruby><ruby>応<rt>おう</rt></ruby>と<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>への<ruby>活<rt>かつ</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>等<rt>など</rt></ruby>が<ruby>期<rt>き</rt></ruby><ruby>待<rt>たい</rt></ruby>されている。
②<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めは，<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>や<ruby>土<rt>つち</rt></ruby>の<ruby>支<rt>し</rt></ruby><ruby>持<rt>じ</rt></ruby><ruby>力<rt>りょく</rt></ruby>の<ruby>増<rt>ぞう</rt></ruby><ruby>加<rt>か</rt></ruby><ruby>等<rt>など</rt></ruby>，<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>な<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>特<rt>とく</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>得<rt>え</rt></ruby>られるように<ruby>行<rt>おこな</rt></ruby>う。
③<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>では，<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>機<rt>き</rt></ruby><ruby>種<rt>しゅ</rt></ruby>や<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>回<rt>かい</rt></ruby><ruby>数<rt>すう</rt></ruby>，<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>し<ruby>厚<rt>あつ</rt></ruby>さ<ruby>等<rt>など</rt></ruby>を<ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby>する。
④<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>では，<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めの<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>を<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>決<rt>けっ</rt></ruby><ruby>定<rt>てい</rt></ruby>して，<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>指<rt>し</rt></ruby><ruby>示<rt>じ</rt></ruby>する。',
  'Trong 4 mô tả ①～④ dưới đây về quản lý chất lượng đầm chặt đất đắp, tổ hợp nào gồm TẤT CẢ và chỉ những mô tả THÍCH HỢP?
① Thi công bằng máy xây dựng ICT được kỳ vọng giúp nâng cao năng suất, đáp ứng cải cách cách làm việc và tận dụng cho quản lý chất lượng.
② Đầm đất đắp được thực hiện để đạt đặc tính cường độ cần thiết như ổn định mái dốc, tăng sức chịu tải của đất.
③ Phương thức quy định công nghệ: quy định loại máy đầm, số lượt đầm, chiều dày rải vật liệu đắp v.v.
④ Phương thức quy định chất lượng: chủ đầu tư quyết định phương pháp đầm và chỉ thị cho nhà thầu.',
  '[{"ja": "①②", "vi": "①②"}, {"ja": "③④", "vi": "③④"}, {"ja": "①②③", "vi": "①②③"}, {"ja": "②③④", "vi": "②③④"}]'::jsonb,
  2,
  'Đáp án (3) là ①②③.
① Đúng: thi công ICT giúp tăng năng suất, giảm nhân công và hỗ trợ quản lý chất lượng.
② Đúng: mục đích đầm chặt là đảm bảo ổn định mái dốc, sức chịu tải, giảm lún.
③ Đúng: 工法規定方式 quy định máy đầm, số lượt, chiều dày lớp rải.
④ Sai: trong 品質規定方式, hồ sơ quy định CHẤT LƯỢNG cần đạt (độ chặt, v.v.) còn phương pháp thi công do nhà thầu chọn.
(1) Sai: thiếu ③ (cũng đúng).
(2) Sai: có ④ (sai) và thiếu ①②.
(3) Đúng: ①②③ đều thích hợp.
(4) Sai: có ④ (sai) và thiếu ①.
Từ vựng:
• 盛土 (もりど): Đất đắp
• 締固め (しめかため): Đầm chặt
• 工法規定方式 (こうほうきていほうしき): Phương thức quy định công nghệ
• 品質規定方式 (ひんしつきていほうしき): Phương thức quy định chất lượng
• 敷均し厚さ (しきならしあつさ): Chiều dày lớp rải',
  NULL
from public.exams e
where e.year_label = 'R6-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 66);

-- Chuẩn hoá xuống dòng CRLF → LF cho đề R6-2
update public.questions q set
  question_ja = replace(q.question_ja, chr(13), ''),
  question_vi = replace(q.question_vi, chr(13), ''),
  explanation_vi = replace(q.explanation_vi, chr(13), ''),
  options = (select jsonb_agg(jsonb_build_object('ja', replace(o->>'ja', chr(13), ''),
                                                 'vi', replace(o->>'vi', chr(13), '')) order by i)
             from jsonb_array_elements(q.options) with ordinality t(o, i))
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and jsonb_typeof(q.options) = 'array';

commit;

-- Kiểm tra:
-- select question_number, category, correct_answer, image_url from public.questions
--  where exam_id = (select id from public.exams where year_label = 'R6-2') order by question_number;
