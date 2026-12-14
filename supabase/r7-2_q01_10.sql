-- =====================================================================
-- Dekiru 2kyu — 令和7年度 後期 (Reiwa 7 - Kỳ sau) · R7-2 · No.1 ～ No.10
-- Nguồn: 2q-doboku-r7-koki-mondai.pdf + 2q-doboku-r7-koki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.1→2, No.2→3, No.3→4, No.4→4, No.5→2, No.6→1, No.7→1, No.8→2, No.9→3, No.10→2
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn. Không đụng đề khác.
-- INSERT: đề chỉ tạo nếu chưa có; câu chỉ thêm nếu (exam_id, question_number) chưa tồn tại.
-- Ảnh: No.1, No.2, No.3, No.4, No.5 → cần upload (extract_figures.py --exam R7-2 --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select '令和7年度 後期 (Reiwa 7 - Kỳ sau)', 'R7-2', '2kyu', '1次', 66, 130, true, 4
where not exists (select 1 from public.exams where year_label = 'R7-2');

-- No.1
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 1, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>土<rt>つち</rt></ruby>の<ruby>構<rt>こう</rt></ruby><ruby>成<rt>せい</rt></ruby>を<ruby>表<rt>あらわ</rt></ruby>した<ruby>模<rt>も</rt></ruby><ruby>式<rt>しき</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>号<rt>ごう</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いて，「<ruby>土<rt>ど</rt></ruby><ruby>粒<rt>りゅう</rt></ruby><ruby>子<rt>し</rt></ruby>の<ruby>密<rt>みつ</rt></ruby><ruby>度<rt>ど</rt></ruby> $\rho_s$」を<ruby>求<rt>もと</rt></ruby>める<ruby>次<rt>つぎ</rt></ruby>の<ruby>式<rt>しき</rt></ruby>のうち，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  'Dùng các ký hiệu trong sơ đồ mô hình cấu tạo của đất ở hình dưới, công thức nào sau đây ĐÚNG để tính "khối lượng riêng của hạt đất $\rho_s$" (土粒子の密度)?',
  '[{"ja": "$\\rho_s = \\frac{m}{V}$", "vi": "$\\rho_s = \\frac{m}{V}$ (khối lượng tổng / thể tích tổng)"}, {"ja": "$\\rho_s = \\frac{m_s}{V_s}$", "vi": "$\\rho_s = \\frac{m_s}{V_s}$ (khối lượng hạt đất / thể tích hạt đất)"}, {"ja": "$\\rho_s = \\frac{V_v}{V_s}$", "vi": "$\\rho_s = \\frac{V_v}{V_s}$ (thể tích lỗ rỗng / thể tích hạt đất)"}, {"ja": "$\\rho_s = \\frac{V_w}{V_v}$", "vi": "$\\rho_s = \\frac{V_w}{V_v}$ (thể tích nước / thể tích lỗ rỗng)"}]'::jsonb,
  1,
  'Đáp án (2) là công thức đúng.
(2) Đúng: khối lượng riêng của hạt đất (土粒子の密度) là khối lượng của riêng phần hạt đất $m_s$ chia cho thể tích của riêng phần hạt đất $V_s$: $\rho_s = \frac{m_s}{V_s}$ (g/cm³, thường khoảng 2.6～2.7 g/cm³).
(1) Sai: $\frac{m}{V}$ là khối lượng thể tích ướt của đất $\rho_t$ (湿潤密度), tính cho cả khối đất gồm hạt, nước và khí.
(3) Sai: $\frac{V_v}{V_s}$ là hệ số rỗng $e$ (間隙比), không có đơn vị.
(4) Sai: $\frac{V_w}{V_v}$ (× 100) là độ bão hoà $S_r$ (飽和度).
Ghi nhớ thêm: độ ẩm $w = \frac{m_w}{m_s} \times 100$ (%), khối lượng thể tích khô $\rho_d = \frac{m_s}{V}$.
Từ vựng:
• 土粒子 (どりゅうし): Hạt đất
• 密度 (みつど): Khối lượng riêng
• 湿潤密度 (しつじゅんみつど): Khối lượng thể tích ướt
• 間隙比 (かんげきひ): Hệ số rỗng
• 模式図 (もしきず): Sơ đồ mô hình',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R7-2/q01.png'
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 1);

-- No.2
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 2, '土木一般',
  'ボーリングの<ruby>土<rt>ど</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>柱<rt>ちゅう</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>図<rt>ず</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ，ロ，ハに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>数<rt>すう</rt></ruby><ruby>値<rt>ち</rt></ruby>の<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。
$N$ <ruby>値<rt>ち</rt></ruby>の<ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby>は，ふつう<ruby>深<rt>ふか</rt></ruby>さ［イ］mごとに<ruby>行<rt>おこな</rt></ruby>われる。そのうち，はじめの<ruby>貫<rt>かん</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>量<rt>りょう</rt></ruby>［ロ］cmについて<ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby>し，この［ハ］が $N$ <ruby>値<rt>ち</rt></ruby>である。',
  'Tổ hợp từ ngữ và số liệu điền vào các ô trống (イ), (ロ), (ハ) trong đoạn văn dưới đây về hình trụ địa chất lỗ khoan (土質柱状図, xem hình dưới), tổ hợp nào THÍCH HỢP?
Việc đo trị số $N$ thông thường được thực hiện cứ mỗi ［イ］ m độ sâu. Trong đó, đo cho ［ロ］ cm lượng xuyên đầu tiên, và ［ハ］ này chính là trị số $N$.',
  '[{"ja": "イ：0.5　ロ：30　ハ：<ruby>打<rt>だ</rt></ruby><ruby>撃<rt>げき</rt></ruby><ruby>回<rt>かい</rt></ruby><ruby>数<rt>すう</rt></ruby>", "vi": "(イ) 0.5　(ロ) 30　(ハ) Số nhát búa"}, {"ja": "イ：0.5　ロ：10　ハ：<ruby>沈<rt>ちん</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>量<rt>りょう</rt></ruby>", "vi": "(イ) 0.5　(ロ) 10　(ハ) Độ lún"}, {"ja": "イ：1　ロ：30　ハ：<ruby>打<rt>だ</rt></ruby><ruby>撃<rt>げき</rt></ruby><ruby>回<rt>かい</rt></ruby><ruby>数<rt>すう</rt></ruby>", "vi": "(イ) 1　(ロ) 30　(ハ) Số nhát búa"}, {"ja": "イ：1　ロ：10　ハ：<ruby>沈<rt>ちん</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>量<rt>りょう</rt></ruby>", "vi": "(イ) 1　(ロ) 10　(ハ) Độ lún"}]'::jsonb,
  2,
  'Đáp án (3) là tổ hợp đúng.
(イ) 1 m: thí nghiệm xuyên tiêu chuẩn (標準貫入試験, SPT) thường làm cứ mỗi 1 m độ sâu — trong hình, cột độ sâu ghi 1.00, 2.00, 3.00 … m.
(ロ) 30 cm: sau khi đóng sơ bộ 15 cm, thả búa 63.5 kg rơi tự do từ độ cao 76 cm và đếm số nhát để ống lấy mẫu xuyên thêm 30 cm (trong hình ghi dạng 7/30, 17/30…; lớp sỏi cứng ghi 50/12 nghĩa là 50 nhát chỉ xuyên được 12 cm).
(ハ) 打撃回数: số nhát búa cần thiết để xuyên 30 cm chính là trị số $N$.
(1), (2), (4) Sai: khoảng cách đo 0.5 m, lượng xuyên 10 cm hay "độ lún" đều không đúng định nghĩa trị số $N$ (10 cm chỉ là khoảng ghi số nhát từng đoạn 10/20/30 cm).
Từ vựng:
• 土質柱状図 (どしつちゅうじょうず): Hình trụ địa chất lỗ khoan
• 標準貫入試験 (ひょうじゅんかんにゅうしけん): Thí nghiệm xuyên tiêu chuẩn (SPT)
• 打撃回数 (だげきかいすう): Số nhát búa
• 貫入量 (かんにゅうりょう): Lượng xuyên
• N値 (エヌち): Trị số N',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R7-2/q02.png'
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 2);

-- No.3
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 3, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>単<rt>たん</rt></ruby><ruby>純<rt>じゅん</rt></ruby><ruby>梁<rt>ばり</rt></ruby>に<ruby>集<rt>しゅう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby> $P$ が<ruby>作<rt>さ</rt></ruby><ruby>用<rt>よう</rt></ruby>した<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>の<ruby>曲<rt>ま</rt></ruby>げモーメント<ruby>図<rt>ず</rt></ruby>として，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>は<ruby>次<rt>つぎ</rt></ruby>の<ruby>図<rt>ず</rt></ruby>のうちどれか。
ただし，<ruby>梁<rt>はり</rt></ruby>の<ruby>自<rt>じ</rt></ruby><ruby>重<rt>じゅう</rt></ruby>は<ruby>考<rt>こう</rt></ruby><ruby>慮<rt>りょ</rt></ruby>しないものとする。',
  'Biểu đồ mô men uốn khi tải trọng tập trung $P$ tác dụng tại giữa nhịp của dầm đơn giản trong hình dưới, biểu đồ nào THÍCH HỢP?
Biết rằng không xét trọng lượng bản thân của dầm.',
  '[{"ja": "<ruby>図<rt>ず</rt></ruby>⑴", "vi": "Hình (1): hai hình chữ nhật, dương nửa trái và âm nửa phải"}, {"ja": "<ruby>図<rt>ず</rt></ruby>⑵", "vi": "Hình (2): đường thẳng chéo từ dương ở gối trái xuống âm ở gối phải, bằng 0 ở giữa nhịp"}, {"ja": "<ruby>図<rt>ず</rt></ruby>⑶", "vi": "Hình (3): tam giác âm (vẽ phía trên), lớn nhất ở giữa nhịp"}, {"ja": "<ruby>図<rt>ず</rt></ruby>⑷", "vi": "Hình (4): tam giác dương (vẽ phía dưới), lớn nhất ở giữa nhịp"}]'::jsonb,
  3,
  'Đáp án (4) là biểu đồ đúng.
(4) Đúng: dầm đơn giản nhịp $L$, tải tập trung $P$ ở giữa nhịp → phản lực $R_A = R_B = \frac{P}{2}$. Mô men tại mặt cắt cách gối trái $x$ ($x \le \frac{L}{2}$): $M_x = \frac{P}{2}x$ → tăng tuyến tính từ 0 ở gối đến $M_{max} = \frac{PL}{4}$ ở giữa nhịp, rồi giảm đối xứng về 0. Dầm võng xuống, thớ dưới chịu kéo → mô men dương, vẽ phía dưới trục dầm → dạng tam giác ⊕.
(1) Sai: dạng bậc thang hai hình chữ nhật là biểu đồ lực cắt của chính dầm này ($+\frac{P}{2}$ / $-\frac{P}{2}$).
(2) Sai: đường thẳng chéo đi qua 0 ở giữa nhịp là biểu đồ lực cắt của dầm chịu tải phân bố đều.
(3) Sai: hình dạng tam giác đúng nhưng dấu âm — dầm đơn giản chịu tải hướng xuống không sinh mô men âm.
Từ vựng:
• 単純梁 (たんじゅんばり): Dầm đơn giản
• 集中荷重 (しゅうちゅうかじゅう): Tải trọng tập trung
• 曲げモーメント図 (まげモーメントず): Biểu đồ mô men uốn
• せん断力図 (せんだんりょくず): Biểu đồ lực cắt
• 自重 (じじゅう): Trọng lượng bản thân',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R7-2/q03.png'
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 3);

-- No.4
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 4, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>において，<ruby>点<rt>てん</rt></ruby>Oの<ruby>周<rt>まわ</rt></ruby>りに<ruby>矢<rt>や</rt></ruby><ruby>印<rt>じるし</rt></ruby>の<ruby>向<rt>む</rt></ruby>きで<ruby>力<rt>ちから</rt></ruby> $P_1$，$P_2$ が<ruby>作<rt>さ</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>において，<ruby>点<rt>てん</rt></ruby>Oに<ruby>対<rt>たい</rt></ruby>する<ruby>力<rt>ちから</rt></ruby>のモーメント（$M_o$）は<ruby>次<rt>つぎ</rt></ruby>の<ruby>値<rt>あたい</rt></ruby>のうち，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。
ただし，<ruby>各<rt>かく</rt></ruby><ruby>力<rt>ちから</rt></ruby>のモーメントの<ruby>符<rt>ふ</rt></ruby><ruby>号<rt>ごう</rt></ruby>は，<ruby>点<rt>てん</rt></ruby>Oを<ruby>中<rt>ちゅう</rt></ruby><ruby>心<rt>しん</rt></ruby>として<ruby>時<rt>と</rt></ruby><ruby>計<rt>けい</rt></ruby>まわりを<ruby>正<rt>せい</rt></ruby>，<ruby>反<rt>はん</rt></ruby><ruby>時<rt>と</rt></ruby><ruby>計<rt>けい</rt></ruby>まわりを<ruby>負<rt>ふ</rt></ruby>とする。',
  'Trong hình dưới, các lực $P_1$, $P_2$ tác dụng theo chiều mũi tên quanh điểm O. Mô men của các lực đối với điểm O ($M_o$) bằng giá trị nào sau đây là ĐÚNG?
Quy ước dấu: mô men quay theo chiều kim đồng hồ quanh O là dương, ngược chiều kim đồng hồ là âm.',
  '[{"ja": "$M_o$ ＝ 45［kN・m］", "vi": "$M_o$ = 45 [kN・m]"}, {"ja": "$M_o$ ＝ 25［kN・m］", "vi": "$M_o$ = 25 [kN・m]"}, {"ja": "$M_o$ ＝ 10［kN・m］", "vi": "$M_o$ = 10 [kN・m]"}, {"ja": "$M_o$ ＝ 5［kN・m］", "vi": "$M_o$ = 5 [kN・m]"}]'::jsonb,
  3,
  'Đáp án (4) $M_o = 5$ kN・m là đúng.
Mô men = lực × cánh tay đòn (khoảng cách vuông góc từ O đến đường tác dụng của lực).
• $P_1 = 5$ kN hướng lên, đặt cách O 5 m về bên trái → đẩy đầu trái đi lên, quay theo chiều kim đồng hồ: $+5 \times 5 = +25$ kN・m.
• $P_2 = 10$ kN hướng lên, đặt cách O 2 m về bên phải → đẩy đầu phải đi lên, quay ngược chiều kim đồng hồ: $-10 \times 2 = -20$ kN・m.
$M_o = 25 - 20 = 5$ kN・m (dương → quay theo chiều kim đồng hồ).
(1) Sai: 45 = 25 + 20, cộng cả hai mà không xét chiều quay.
(2) Sai: 25 chỉ tính riêng $P_1$.
(3) Sai: 10 = 5 × 2, ghép nhầm lực với cánh tay đòn.
Từ vựng:
• 力のモーメント (ちからのモーメント): Mô men lực
• 時計まわり (とけいまわり): Chiều kim đồng hồ
• 反時計まわり (はんとけいまわり): Ngược chiều kim đồng hồ
• 符号 (ふごう): Dấu (+/−)
• 矢印 (やじるし): Mũi tên',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R7-2/q04.png'
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 4);

-- No.5
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 5, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>定<rt>てい</rt></ruby><ruby>常<rt>じょう</rt></ruby><ruby>流<rt>りゅう</rt></ruby>の<ruby>流<rt>なが</rt></ruby>れの<ruby>管<rt>かん</rt></ruby>を<ruby>通<rt>つう</rt></ruby><ruby>過<rt>か</rt></ruby>する<ruby>水<rt>みず</rt></ruby>の<ruby>流<rt>りゅう</rt></ruby><ruby>速<rt>そく</rt></ruby> $v_1 = 2.0$ m/s であるとき，$v_2$ は<ruby>次<rt>つぎ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。
ただし，<ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>拡<rt>かく</rt></ruby><ruby>大<rt>だい</rt></ruby>に<ruby>伴<rt>ともな</rt></ruby>うエネルギーの<ruby>損<rt>そん</rt></ruby><ruby>失<rt>しつ</rt></ruby>は<ruby>考<rt>こう</rt></ruby><ruby>慮<rt>りょ</rt></ruby>しないものとする。',
  'Nước chảy ổn định qua đoạn ống trong hình dưới (đường kính 20 cm mở rộng thành 50 cm). Khi vận tốc $v_1 = 2.0$ m/s thì $v_2$ bằng giá trị nào sau đây là THÍCH HỢP?
Biết rằng không xét tổn thất năng lượng do mở rộng mặt cắt.',
  '[{"ja": "0.16 m/s", "vi": "0.16 m/s"}, {"ja": "0.32 m/s", "vi": "0.32 m/s"}, {"ja": "0.40 m/s", "vi": "0.40 m/s"}, {"ja": "0.80 m/s", "vi": "0.80 m/s"}]'::jsonb,
  1,
  'Đáp án (2) 0.32 m/s là đúng.
Dòng chảy ổn định → lưu lượng không đổi (phương trình liên tục): $Q = A_1 v_1 = A_2 v_2$.
Diện tích mặt cắt ống tròn $A = \frac{\pi D^2}{4}$ → $v_2 = v_1 \times \frac{A_1}{A_2} = v_1 \times \left(\frac{D_1}{D_2}\right)^2$.
$v_2 = 2.0 \times \left(\frac{20}{50}\right)^2 = 2.0 \times 0.16 = 0.32$ m/s.
(1) Sai: 0.16 chỉ là tỉ số diện tích $\left(\frac{20}{50}\right)^2$, quên nhân $v_1$.
(3) Sai: 0.40 là tỉ số đường kính $\frac{20}{50}$ (chưa bình phương).
(4) Sai: 0.80 = 2.0 × 0.40, lấy tỉ lệ theo đường kính thay vì theo diện tích.
Từ vựng:
• 定常流 (ていじょうりゅう): Dòng chảy ổn định
• 流速 (りゅうそく): Vận tốc dòng chảy
• 流量 (りゅうりょう): Lưu lượng
• 断面積 (だんめんせき): Diện tích mặt cắt
• 連続の式 (れんぞくのしき): Phương trình liên tục',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R7-2/q05.png'
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 5);

-- No.6
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 6, '土木一般',
  '<ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về máy xây dựng dùng cho công tác đất, mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "モータグレーダは，<ruby>土<rt>つち</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>しや<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Máy san (motor grader) được dùng cho công việc rải san và đầm nén đất."}, {"ja": "スクレーパは，<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>・<ruby>積<rt>つみ</rt></ruby><ruby>込<rt>こ</rt></ruby>み，<ruby>中<rt>ちゅう</rt></ruby><ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby><ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby>，<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>しの<ruby>一<rt>いち</rt></ruby><ruby>連<rt>れん</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Máy cạp (scraper) được dùng cho chuỗi công việc liên tục: đào – xúc, vận chuyển cự ly trung bình, rải san."}, {"ja": "バックホウは，<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>の<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>や<ruby>溝<rt>みぞ</rt></ruby><ruby>掘<rt>ぼ</rt></ruby>り，<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げに<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Máy đào gầu nghịch (backhoe) được dùng để đào móng, đào rãnh, hoàn thiện mái dốc."}, {"ja": "ブルドーザは，<ruby>伐<rt>ばっ</rt></ruby><ruby>開<rt>かい</rt></ruby><ruby>除<rt>じょ</rt></ruby><ruby>根<rt>こん</rt></ruby>，<ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>の<ruby>短<rt>たん</rt></ruby><ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby>の<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Máy ủi (bulldozer) được dùng để phát quang – nhổ gốc cây và vận chuyển đất cát cự ly ngắn."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả không thích hợp.
(1) Sai: máy san (モータグレーダ) có lưỡi san dài đặt giữa hai trục bánh, dùng để rải san (敷均し), tạo hình mặt nền (整形), tạo mặt đường cấp phối, tạo rãnh bên… KHÔNG phải máy đầm nén. Đầm nén dùng lu bánh lốp, lu rung, lu bánh thép…
(2) Đúng: máy cạp (スクレーパ) tự đào – xúc đất vào thùng, chở đi cự ly trung bình rồi tự rải ra thành lớp — một máy làm trọn chuỗi đào, xúc, chở, rải.
(3) Đúng: gầu nghịch (バックホウ) đào phía dưới mặt bằng đứng của máy → hợp cho đào móng, đào rãnh, sửa mái dốc.
(4) Đúng: máy ủi (ブルドーザ) dùng để phát quang nhổ gốc (伐開除根), đẩy – vận chuyển đất cự ly ngắn (khoảng dưới 60 m), rải san.
Từ vựng:
• 敷均し (しきならし): Rải san (san đều)
• 締固め (しめかため): Đầm nén
• 伐開除根 (ばっかいじょこん): Phát quang, nhổ gốc cây
• 溝掘り (みぞぼり): Đào rãnh
• 運搬 (うんぱん): Vận chuyển',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 6);

-- No.7
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 7, '土木一般',
  '<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>工<rt>こう</rt></ruby>の「<ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>」とその「<ruby>主<rt>おも</rt></ruby>な<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>」の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<ruby>次<rt>つぎ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。
［<ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>］［<ruby>主<rt>おも</rt></ruby>な<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>］',
  'Tổ hợp giữa "loại công trình" bảo vệ mái dốc và "mục đích chính" của nó, tổ hợp nào sau đây KHÔNG THÍCH HỢP?
[Loại công trình] [Mục đích chính]',
  '[{"ja": "モルタル<ruby>吹<rt>ふき</rt></ruby><ruby>付<rt>つけ</rt></ruby><ruby>工<rt>こう</rt></ruby>：すべり<ruby>土<rt>ど</rt></ruby><ruby>塊<rt>かい</rt></ruby>の<ruby>崩<rt>ほう</rt></ruby><ruby>壊<rt>かい</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Phun vữa (モルタル吹付工) … Ngăn khối đất trượt bị sụp đổ"}, {"ja": "ブロック<ruby>積<rt>づみ</rt></ruby><ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby><ruby>工<rt>こう</rt></ruby>：<ruby>土<rt>ど</rt></ruby><ruby>圧<rt>あつ</rt></ruby>に<ruby>対<rt>たい</rt></ruby><ruby>抗<rt>こう</rt></ruby>して<ruby>崩<rt>ほう</rt></ruby><ruby>壊<rt>かい</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Tường chắn xếp khối bê tông (ブロック積擁壁工) … Chống lại áp lực đất để ngăn sụp đổ"}, {"ja": "<ruby>筋<rt>すじ</rt></ruby><ruby>芝<rt>しば</rt></ruby><ruby>工<rt>こう</rt></ruby>：<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>浸<rt>しん</rt></ruby><ruby>食<rt>しょく</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Trồng cỏ theo dải (筋芝工) … Ngăn xói mòn bề mặt nền đắp"}, {"ja": "<ruby>種<rt>しゅ</rt></ruby><ruby>子<rt>し</rt></ruby><ruby>吹<rt>ふき</rt></ruby><ruby>付<rt>つけ</rt></ruby><ruby>工<rt>こう</rt></ruby>：<ruby>雨<rt>う</rt></ruby><ruby>水<rt>すい</rt></ruby>による<ruby>浸<rt>しん</rt></ruby><ruby>食<rt>しょく</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Phun hạt giống (種子吹付工) … Ngăn xói mòn do nước mưa"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp không thích hợp.
(1) Sai: phun vữa (モルタル吹付工) là công trình che phủ bề mặt mái dốc đá dễ phong hoá / nứt nẻ, mục đích là ngăn phong hoá, xói mòn và đá rơi trên bề mặt (風化・侵食防止). Nó không có khả năng chịu lực để giữ khối đất trượt; muốn ngăn sụp đổ khối đất trượt phải dùng neo đất (グラウンドアンカー工), khung bê tông đổ tại chỗ, tường chắn…
(2) Đúng: tường chắn xếp khối (ブロック積擁壁工) là kết cấu chống lại áp lực đất (土圧) để ngăn mái dốc sụp đổ.
(3) Đúng: trồng cỏ theo dải (筋芝工) đặt các dải cỏ theo phương ngang trong lúc đắp, ngăn xói mòn mặt nền đắp.
(4) Đúng: phun hạt giống (種子吹付工) phun hỗn hợp hạt giống, phân bón, chất giữ ẩm để phủ xanh, ngăn xói mòn do nước mưa.
Từ vựng:
• 法面保護工 (のりめんほごこう): Công trình bảo vệ mái dốc
• 吹付工 (ふきつけこう): Công tác phun
• 擁壁 (ようへき): Tường chắn đất
• 浸食防止 (しんしょくぼうし): Chống xói mòn
• 崩壊防止 (ほうかいぼうし): Chống sụp đổ',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 7);

-- No.8
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 8, '土木一般',
  '<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về thi công nền đắp, mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>を<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，まず，その<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>が<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>完<rt>かん</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>後<rt>ご</rt></ruby>に<ruby>不<rt>ふ</rt></ruby><ruby>同<rt>どう</rt></ruby><ruby>沈<rt>ちん</rt></ruby><ruby>下<rt>か</rt></ruby>や<ruby>破<rt>は</rt></ruby><ruby>壊<rt>かい</rt></ruby>を<ruby>生<rt>しょう</rt></ruby>じるおそれがないか<ruby>検<rt>けん</rt></ruby><ruby>討<rt>とう</rt></ruby>する。", "vi": "Khi thi công nền đắp, trước hết phải kiểm tra xem nền móng (nền đất bên dưới) có nguy cơ lún không đều hoặc bị phá hoại sau khi đắp xong hay không."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>のトラフィカビリティーが<ruby>得<rt>え</rt></ruby>られない<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>で<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>を<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>凍<rt>とう</rt></ruby><ruby>結<rt>けつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>による<ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>を<ruby>講<rt>こう</rt></ruby>じてから<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Khi thi công nền đắp trên nền đất yếu mà máy xây dựng không đi lại được (không có trafficability), phải xử lý bằng phương pháp đóng băng (凍結工法) rồi mới thi công."}, {"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>し<ruby>厚<rt>あつ</rt></ruby>さは，<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>，<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>や<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>，<ruby>要<rt>よう</rt></ruby><ruby>求<rt>きゅう</rt></ruby>される<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>度<rt>ど</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>条<rt>じょう</rt></ruby><ruby>件<rt>けん</rt></ruby>によって<ruby>左<rt>さ</rt></ruby><ruby>右<rt>ゆう</rt></ruby>される。", "vi": "Chiều dày rải san của nền đắp phụ thuộc vào các điều kiện như mục đích của nền đắp, máy đầm và phương pháp thi công, độ chặt yêu cầu…"}, {"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>端<rt>たん</rt></ruby><ruby>部<rt>ぶ</rt></ruby>や<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>近<rt>ちか</rt></ruby>くの<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めは，<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めが<ruby>不<rt>ふ</rt></ruby><ruby>十<rt>じゅう</rt></ruby><ruby>分<rt>ぶん</rt></ruby>になりがちであることから，<ruby>注<rt>ちゅう</rt></ruby><ruby>意<rt>い</rt></ruby>して<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>しなければならない。", "vi": "Việc đầm nén ở mép nền đắp và gần mái dốc thường dễ bị đầm không đủ chặt, vì vậy phải thi công cẩn thận."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không thích hợp.
(2) Sai: khi nền đất yếu không đảm bảo khả năng đi lại của máy (トラフィカビリティー), biện pháp thông thường là xử lý lớp mặt (表層処理工法): rải lớp cát đệm (サンドマット), trải vải địa kỹ thuật, trộn vôi / xi măng cải tạo lớp mặt, hoặc dùng máy bánh xích áp lực tiếp đất thấp. Phương pháp đóng băng (凍結工法) đông cứng nước trong đất bằng chất làm lạnh để tạm thời ngăn nước / gia cố khi đào hầm, đào hố sâu — rất tốn kém và không dùng để đảm bảo cho máy đi lại khi đắp nền.
(1) Đúng: trước khi đắp phải khảo sát, kiểm tra nền móng có nguy cơ lún không đều, trượt phá hoại hay không.
(3) Đúng: chiều dày rải mỗi lớp được quyết định theo mục đích nền đắp, loại máy đầm, phương pháp thi công và độ chặt yêu cầu (với nền đường: thân nền 路体 rải mỗi lớp khoảng 35～45 cm để sau đầm còn ≤ 30 cm, lớp nền 路床 khoảng 25～30 cm để sau đầm còn ≤ 20 cm).
(4) Đúng: mép nền đắp và gần mái dốc máy đầm khó tiếp cận nên dễ đầm thiếu → cần đắp rộng thêm rồi gọt, hoặc dùng máy đầm nhỏ, đầm kỹ.
Từ vựng:
• 盛土 (もりど): Nền đắp
• 不同沈下 (ふどうちんか): Lún không đều
• 軟弱地盤 (なんじゃくじばん): Nền đất yếu
• 凍結工法 (とうけつこうほう): Phương pháp đóng băng (đông kết đất)
• 敷均し厚さ (しきならしあつさ): Chiều dày rải san',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 8);

-- No.9
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 9, '土木一般',
  '<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>における<ruby>次<rt>つぎ</rt></ruby>の<ruby>改<rt>かい</rt></ruby><ruby>良<rt>りょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>のうち，<ruby>載<rt>さい</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>するもの</strong>はどれか。',
  'Trong các phương pháp cải tạo nền đất yếu sau, phương pháp nào THUỘC nhóm phương pháp gia tải (載荷工法)?',
  '[{"ja": "バイブロフローテーション<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp vibroflotation (rung – phun nước nén chặt)"}, {"ja": "ディープウェル<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp giếng sâu (deep well)"}, {"ja": "プレローディング<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp gia tải trước (preloading)"}, {"ja": "ウェルポイント<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp giếng kim (wellpoint)"}]'::jsonb,
  2,
  'Đáp án (3) là phương pháp gia tải.
(3) Đúng: gia tải trước (プレローディング工法) đắp tải trọng (thường là đất đắp) lên nền yếu từ trước để cho cố kết và lún xảy ra sớm, tăng cường độ nền, sau đó dỡ tải rồi mới xây công trình. Cùng nhóm 載荷工法 còn có đắp gia tải vượt (サーチャージ工法).
(1) Sai: バイブロフローテーション工法 dùng thiết bị rung kèm phun nước đưa vào nền cát rời, vừa rung vừa chèn đá dăm/cát → thuộc nhóm nén chặt (締固め工法).
(2) Sai: ディープウェル工法 khoan giếng sâu bơm hút nước ngầm → thuộc nhóm hạ mực nước ngầm (地下水位低下工法).
(4) Sai: ウェルポイント工法 cắm nhiều ống giếng kim hút chân không để hạ mực nước ngầm → cũng thuộc nhóm hạ mực nước ngầm.
Từ vựng:
• 軟弱地盤 (なんじゃくじばん): Nền đất yếu
• 改良工法 (かいりょうこうほう): Phương pháp cải tạo
• 載荷工法 (さいかこうほう): Phương pháp gia tải
• 圧密 (あつみつ): Cố kết
• 地下水位低下工法 (ちかすいいていかこうほう): Phương pháp hạ mực nước ngầm',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 9);

-- No.10
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 10, '土木一般',
  'コンクリートで<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>される<ruby>骨<rt>こつ</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>性<rt>せい</rt></ruby><ruby>質<rt>しつ</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về tính chất của cốt liệu dùng trong bê tông, mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>骨<rt>こつ</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>粒<rt>りゅう</rt></ruby><ruby>形<rt>けい</rt></ruby>は，<ruby>偏<rt>へん</rt></ruby><ruby>平<rt>ぺい</rt></ruby>や<ruby>細<rt>ほそ</rt></ruby><ruby>長<rt>なが</rt></ruby>よりも<ruby>球<rt>きゅう</rt></ruby><ruby>形<rt>けい</rt></ruby>がよい。", "vi": "Về hình dạng hạt, cốt liệu dạng gần cầu tốt hơn dạng dẹt hay dạng dài mảnh."}, {"ja": "すり<ruby>減<rt>へ</rt></ruby>り<ruby>減<rt>げん</rt></ruby><ruby>量<rt>りょう</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きい<ruby>骨<rt>こつ</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いると，コンクリートのすり<ruby>減<rt>へ</rt></ruby>り<ruby>抵<rt>てい</rt></ruby><ruby>抗<rt>こう</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>向<rt>こう</rt></ruby><ruby>上<rt>じょう</rt></ruby>する。", "vi": "Dùng cốt liệu có lượng hao mòn (do mài mòn) lớn thì khả năng chống mài mòn của bê tông được nâng cao."}, {"ja": "<ruby>吸<rt>きゅう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>率<rt>りつ</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きい<ruby>骨<rt>こつ</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いたコンクリートは，<ruby>耐<rt>たい</rt></ruby><ruby>凍<rt>とう</rt></ruby><ruby>害<rt>がい</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>低<rt>てい</rt></ruby><ruby>下<rt>か</rt></ruby>する。", "vi": "Bê tông dùng cốt liệu có độ hút nước lớn thì khả năng chống phá hoại do đóng băng giảm xuống."}, {"ja": "<ruby>粒<rt>りゅう</rt></ruby><ruby>度<rt>ど</rt></ruby>とは，<ruby>骨<rt>こつ</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>大<rt>だい</rt></ruby><ruby>小<rt>しょう</rt></ruby><ruby>粒<rt>つぶ</rt></ruby>が<ruby>混<rt>ま</rt></ruby>ざっている<ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby>のことである。", "vi": "Cấp phối hạt (粒度) là mức độ trộn lẫn giữa các hạt lớn và hạt nhỏ của cốt liệu."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không thích hợp.
(2) Sai: lượng hao mòn (すり減り減量, thí nghiệm Los Angeles) lớn nghĩa là cốt liệu mềm, dễ bị mài mòn → bê tông dùng nó có khả năng chống mài mòn GIẢM. Muốn tăng khả năng chống mài mòn (mặt đường, đập tràn, kênh) phải dùng cốt liệu có lượng hao mòn nhỏ.
(1) Đúng: hạt gần cầu (hoặc khối lập phương) giúp bê tông dễ thi công, cần ít nước và vữa hơn; hạt dẹt, dài mảnh làm giảm tính công tác và cường độ.
(3) Đúng: cốt liệu hút nhiều nước thường xốp, nước trong lỗ rỗng đóng băng nở thể tích → bê tông dễ bị hư hỏng do đóng băng – tan băng (凍害).
(4) Đúng: cấp phối hạt (粒度) biểu thị mức độ phân bố kích cỡ lớn – nhỏ của cốt liệu, đánh giá bằng thí nghiệm sàng (đường cấp phối, mô đun độ lớn).
Từ vựng:
• 骨材 (こつざい): Cốt liệu
• 粒形 (りゅうけい): Hình dạng hạt
• すり減り減量 (すりへりげんりょう): Lượng hao mòn do mài
• 吸水率 (きゅうすいりつ): Độ hút nước
• 耐凍害性 (たいとうがいせい): Khả năng chống phá hoại do đóng băng',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 10);

-- Chuẩn hoá xuống dòng CRLF → LF cho đề R7-2
update public.questions q set
  question_ja = replace(q.question_ja, chr(13), ''),
  question_vi = replace(q.question_vi, chr(13), ''),
  explanation_vi = replace(q.explanation_vi, chr(13), ''),
  options = (select jsonb_agg(jsonb_build_object('ja', replace(o->>'ja', chr(13), ''),
                                                 'vi', replace(o->>'vi', chr(13), '')) order by i)
             from jsonb_array_elements(q.options) with ordinality t(o, i))
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and jsonb_typeof(q.options) = 'array';

commit;

-- Kiểm tra:
-- select question_number, category, correct_answer, image_url from public.questions
--  where exam_id = (select id from public.exams where year_label = 'R7-2') order by question_number;
