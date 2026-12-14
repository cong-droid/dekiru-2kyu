-- =====================================================================
-- Dekiru 2kyu — 令和7年度 前期 (Reiwa 7 - Kỳ trước) · R7-1 · No.1 ～ No.10
-- Nguồn: 2q-doboku-r7-zenki-mondai.pdf + 2q-doboku-r7-zenki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.1→2, No.2→4, No.3→1, No.4→1, No.5→2, No.6→3, No.7→4, No.8→4, No.9→3, No.10→2
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn. Không đụng đề khác.
-- INSERT: đề chỉ tạo nếu chưa có; câu chỉ thêm nếu (exam_id, question_number) chưa tồn tại.
-- Ảnh: No.1, No.2, No.3, No.4, No.5 → cần upload (extract_figures.py --exam R7-1 --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select '令和7年度 前期 (Reiwa 7 - Kỳ trước)', 'R7-1', '2kyu', '1次', 66, 130, true, 3
where not exists (select 1 from public.exams where year_label = 'R7-1');

-- No.1
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 1, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>土<rt>つち</rt></ruby>の<ruby>構<rt>こう</rt></ruby><ruby>成<rt>せい</rt></ruby>を<ruby>表<rt>あらわ</rt></ruby>した<ruby>模<rt>も</rt></ruby><ruby>式<rt>しき</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>号<rt>ごう</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いて，「<ruby>間<rt>かん</rt></ruby><ruby>隙<rt>げき</rt></ruby><ruby>比<rt>ひ</rt></ruby> $e$」を<ruby>求<rt>もと</rt></ruby>める<ruby>次<rt>つぎ</rt></ruby>の<ruby>式<rt>しき</rt></ruby>のうち，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  'Dùng các ký hiệu trong sơ đồ mô hình cấu tạo của đất ở hình dưới, công thức nào sau đây ĐÚNG để tính "hệ số rỗng $e$" (間隙比)?',
  '[{"ja": "$e = \\frac{V_w}{V_s}$", "vi": "$e = \\frac{V_w}{V_s}$ (thể tích nước / thể tích hạt đất)"}, {"ja": "$e = \\frac{V_v}{V_s}$", "vi": "$e = \\frac{V_v}{V_s}$ (thể tích lỗ rỗng / thể tích hạt đất)"}, {"ja": "$e = \\frac{V_w}{V_v}$", "vi": "$e = \\frac{V_w}{V_v}$ (thể tích nước / thể tích lỗ rỗng)"}, {"ja": "$e = \\frac{m_s}{V_s}$", "vi": "$e = \\frac{m_s}{V_s}$ (khối lượng hạt đất / thể tích hạt đất)"}]'::jsonb,
  1,
  'Đáp án (2) là công thức đúng.
(2) Đúng: hệ số rỗng (間隙比) là tỉ số giữa thể tích lỗ rỗng $V_v$ (= không khí $V_a$ + nước $V_w$) và thể tích hạt đất $V_s$: $e = \frac{V_v}{V_s}$ (không có đơn vị, không nhân 100).
(1) Sai: $\frac{V_w}{V_s}$ chỉ lấy phần thể tích nước, bỏ qua phần không khí trong lỗ rỗng.
(3) Sai: $\frac{V_w}{V_v} \times 100$ là độ bão hoà $S_r$ (飽和度), không phải hệ số rỗng.
(4) Sai: $\frac{m_s}{V_s}$ là khối lượng riêng của hạt đất $\rho_s$ (土粒子の密度), đơn vị g/cm³.
Ghi nhớ thêm: độ rỗng $n = \frac{V_v}{V} \times 100$ (%), độ ẩm $w = \frac{m_w}{m_s} \times 100$ (%).
Từ vựng:
• 間隙比 (かんげきひ): Hệ số rỗng
• 間隙 (かんげき): Lỗ rỗng
• 土粒子 (どりゅうし): Hạt đất
• 飽和度 (ほうわど): Độ bão hoà
• 体積 (たいせき): Thể tích',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R7-1/q01.png'
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 1);

-- No.2
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 2, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>各<rt>かく</rt></ruby>サウンディングの<ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ～ハの<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。
①<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>貫<rt>かん</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>は，ハンマを<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby>させ，サンプラーを30 cm <ruby>貫<rt>かん</rt></ruby><ruby>入<rt>にゅう</rt></ruby>させるのに<ruby>要<rt>よう</rt></ruby>する［イ］を<ruby>計<rt>はか</rt></ruby>る。
②オランダ<ruby>式<rt>しき</rt></ruby><ruby>二<rt>に</rt></ruby><ruby>重<rt>じゅう</rt></ruby><ruby>管<rt>かん</rt></ruby>コーン<ruby>貫<rt>かん</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>は，<ruby>貫<rt>かん</rt></ruby><ruby>入<rt>にゅう</rt></ruby>コーンを<ruby>押<rt>おし</rt></ruby><ruby>込<rt>こ</rt></ruby>み<ruby>速<rt>はや</rt></ruby>さ1 cm/s <ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby>で<ruby>挿<rt>そう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>し，<ruby>深<rt>ふか</rt></ruby>さ25 cmごとの［ロ］を<ruby>計<rt>はか</rt></ruby>る。
③スクリューウェイト<ruby>貫<rt>かん</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>（<ruby>旧<rt>きゅう</rt></ruby><ruby>名<rt>めい</rt></ruby><ruby>称<rt>しょう</rt></ruby>：スウェーデン<ruby>式<rt>しき</rt></ruby>サウンディング<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>）は，<ruby>質<rt>しつ</rt></ruby><ruby>量<rt>りょう</rt></ruby>が 5，15，25，50，75，100 kgとなるようにおもりを<ruby>段<rt>だん</rt></ruby><ruby>階<rt>かい</rt></ruby><ruby>的<rt>てき</rt></ruby>に<ruby>載<rt>さい</rt></ruby><ruby>荷<rt>か</rt></ruby>し，<ruby>各<rt>かく</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>ごとの［ハ］を<ruby>記<rt>き</rt></ruby><ruby>録<rt>ろく</rt></ruby>する。',
  'Tổ hợp từ ngữ điền vào các ô trống (イ)～(ハ) trong đoạn văn dưới đây về cách đo của các thí nghiệm xuyên (サウンディング) trong hình dưới, tổ hợp nào THÍCH HỢP?
① Thí nghiệm xuyên tiêu chuẩn (SPT): thả rơi búa và đo ［イ］ cần thiết để ống lấy mẫu xuyên vào đất 30 cm.
② Thí nghiệm xuyên côn ống đôi kiểu Hà Lan: ấn mũi côn xuyên vào với tốc độ khoảng 1 cm/s và đo ［ロ］ cứ mỗi 25 cm độ sâu.
③ Thí nghiệm xuyên trọng lượng xoắn (tên cũ: thí nghiệm xuyên kiểu Thụy Điển): chất quả nặng theo từng cấp để khối lượng là 5, 15, 25, 50, 75, 100 kg và ghi lại ［ハ］ ứng với từng cấp tải.',
  '[{"ja": "イ：<ruby>貫<rt>かん</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>抵<rt>てい</rt></ruby><ruby>抗<rt>こう</rt></ruby>　ロ：<ruby>打<rt>だ</rt></ruby><ruby>撃<rt>げき</rt></ruby><ruby>回<rt>かい</rt></ruby><ruby>数<rt>すう</rt></ruby>　ハ：<ruby>沈<rt>ちん</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>量<rt>りょう</rt></ruby>", "vi": "(イ) Sức kháng xuyên　(ロ) Số nhát búa　(ハ) Độ lún"}, {"ja": "イ：<ruby>打<rt>だ</rt></ruby><ruby>撃<rt>げき</rt></ruby><ruby>回<rt>かい</rt></ruby><ruby>数<rt>すう</rt></ruby>　ロ：<ruby>沈<rt>ちん</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>量<rt>りょう</rt></ruby>　ハ：<ruby>貫<rt>かん</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>抵<rt>てい</rt></ruby><ruby>抗<rt>こう</rt></ruby>", "vi": "(イ) Số nhát búa　(ロ) Độ lún　(ハ) Sức kháng xuyên"}, {"ja": "イ：<ruby>沈<rt>ちん</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>量<rt>りょう</rt></ruby>　ロ：<ruby>貫<rt>かん</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>抵<rt>てい</rt></ruby><ruby>抗<rt>こう</rt></ruby>　ハ：<ruby>打<rt>だ</rt></ruby><ruby>撃<rt>げき</rt></ruby><ruby>回<rt>かい</rt></ruby><ruby>数<rt>すう</rt></ruby>", "vi": "(イ) Độ lún　(ロ) Sức kháng xuyên　(ハ) Số nhát búa"}, {"ja": "イ：<ruby>打<rt>だ</rt></ruby><ruby>撃<rt>げき</rt></ruby><ruby>回<rt>かい</rt></ruby><ruby>数<rt>すう</rt></ruby>　ロ：<ruby>貫<rt>かん</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>抵<rt>てい</rt></ruby><ruby>抗<rt>こう</rt></ruby>　ハ：<ruby>沈<rt>ちん</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>量<rt>りょう</rt></ruby>", "vi": "(イ) Số nhát búa　(ロ) Sức kháng xuyên　(ハ) Độ lún"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp đúng.
(イ) 打撃回数: SPT thả búa 63.5 kg rơi tự do từ độ cao 76 cm, đếm số nhát búa để ống lấy mẫu xuyên 30 cm → đó là trị số N (N値).
(ロ) 貫入抵抗: thí nghiệm côn kiểu Hà Lan ấn côn bằng lực tĩnh (không đóng búa), đọc đồng hồ áp lực để có sức kháng xuyên mũi côn $q_c$ mỗi 25 cm.
(ハ) 沈下量: thí nghiệm xuyên trọng lượng xoắn (SWS) chất tải tăng dần 5→100 kg, ghi độ lún (lượng xuyên) của cần ở mỗi cấp tải; nếu 100 kg mà không lún thì quay tay cầm và đếm số vòng quay.
(1), (2), (3) Sai: đảo vị trí các đại lượng đo.
Từ vựng:
• 標準貫入試験 (ひょうじゅんかんにゅうしけん): Thí nghiệm xuyên tiêu chuẩn (SPT)
• 打撃回数 (だげきかいすう): Số nhát búa
• 貫入抵抗 (かんにゅうていこう): Sức kháng xuyên
• 沈下量 (ちんかりょう): Độ lún
• 載荷 (さいか): Chất tải',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R7-1/q02.png'
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 2);

-- No.3
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 3, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>単<rt>たん</rt></ruby><ruby>純<rt>じゅん</rt></ruby><ruby>梁<rt>ばり</rt></ruby>に<ruby>集<rt>しゅう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby> $P$ が<ruby>作<rt>さ</rt></ruby><ruby>用<rt>よう</rt></ruby>した<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>の<ruby>曲<rt>ま</rt></ruby>げモーメント<ruby>図<rt>ず</rt></ruby>として，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>は<ruby>次<rt>つぎ</rt></ruby>の<ruby>図<rt>ず</rt></ruby>のうちどれか。
ただし，<ruby>梁<rt>はり</rt></ruby>の<ruby>自<rt>じ</rt></ruby><ruby>重<rt>じゅう</rt></ruby>は<ruby>考<rt>こう</rt></ruby><ruby>慮<rt>りょ</rt></ruby>しないものとする。',
  'Biểu đồ mô men uốn khi tải trọng tập trung $P$ tác dụng lên dầm đơn giản trong hình dưới (cách gối trái $\frac{L}{3}$), biểu đồ nào sau đây THÍCH HỢP?
Biết rằng không xét trọng lượng bản thân của dầm.',
  '[{"ja": "<ruby>図<rt>ず</rt></ruby>⑴", "vi": "Hình (1): tam giác dương, đỉnh lớn nhất tại vị trí đặt tải (cách gối trái L/3)"}, {"ja": "<ruby>図<rt>ず</rt></ruby>⑵", "vi": "Hình (2): dạng bậc thang hai hình chữ nhật, âm ở đoạn trái và dương ở đoạn phải"}, {"ja": "<ruby>図<rt>ず</rt></ruby>⑶", "vi": "Hình (3): đường thẳng chéo từ dương ở gối trái sang âm ở gối phải"}, {"ja": "<ruby>図<rt>ず</rt></ruby>⑷", "vi": "Hình (4): đường cong parabol dương"}]'::jsonb,
  0,
  'Đáp án (1) là biểu đồ đúng.
(1) Đúng: phản lực $R_A = \frac{2P}{3}$ (gối trái, gần tải hơn), $R_B = \frac{P}{3}$. Mô men tăng bậc nhất từ 0 tại A đến lớn nhất tại điểm đặt tải: $M_{max} = R_A \times \frac{L}{3} = \frac{2PL}{9}$, rồi giảm bậc nhất về 0 tại B → biểu đồ tam giác dương có đỉnh tại vị trí $\frac{L}{3}$.
(2) Sai: dạng bậc thang hình chữ nhật là dạng biểu đồ lực cắt khi chịu tải tập trung (ở bài này lực cắt là $+\frac{2P}{3}$ bên trái, $-\frac{P}{3}$ bên phải), không phải mô men.
(3) Sai: đường thẳng chéo đổi dấu là dạng biểu đồ lực cắt của dầm chịu tải phân bố đều.
(4) Sai: parabol là biểu đồ mô men của dầm chịu tải phân bố đều.
Từ vựng:
• 単純梁 (たんじゅんばり): Dầm đơn giản
• 集中荷重 (しゅうちゅうかじゅう): Tải trọng tập trung
• 曲げモーメント図 (まげモーメントず): Biểu đồ mô men uốn
• 反力 (はんりょく): Phản lực
• 自重 (じじゅう): Trọng lượng bản thân',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R7-1/q03.png'
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 3);

-- No.4
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 4, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>において，<ruby>点<rt>てん</rt></ruby>Ｏの<ruby>周<rt>まわ</rt></ruby>りに<ruby>矢<rt>や</rt></ruby><ruby>印<rt>じるし</rt></ruby>の<ruby>向<rt>む</rt></ruby>きで<ruby>力<rt>ちから</rt></ruby> $P_1$，$P_2$ が<ruby>作<rt>さ</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>において，<ruby>点<rt>てん</rt></ruby>Ｏに<ruby>対<rt>たい</rt></ruby>する<ruby>力<rt>ちから</rt></ruby>のモーメント（$M_o$）は<ruby>次<rt>つぎ</rt></ruby>の<ruby>値<rt>あたい</rt></ruby>のうち，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。
ただし，<ruby>各<rt>かく</rt></ruby><ruby>力<rt>ちから</rt></ruby>のモーメントの<ruby>符<rt>ふ</rt></ruby><ruby>号<rt>ごう</rt></ruby>は，<ruby>点<rt>てん</rt></ruby>Ｏを<ruby>中<rt>ちゅう</rt></ruby><ruby>心<rt>しん</rt></ruby>として<ruby>時<rt>と</rt></ruby><ruby>計<rt>けい</rt></ruby>まわりを<ruby>正<rt>せい</rt></ruby>，<ruby>反<rt>はん</rt></ruby><ruby>時<rt>と</rt></ruby><ruby>計<rt>けい</rt></ruby>まわりを<ruby>負<rt>ふ</rt></ruby>とする。',
  'Trong hình dưới, khi các lực $P_1$, $P_2$ tác dụng theo chiều mũi tên quanh điểm O, mô men của lực đối với điểm O ($M_o$) bằng giá trị nào sau đây?
Biết rằng dấu mô men của mỗi lực lấy chiều kim đồng hồ quanh điểm O là dương, ngược chiều kim đồng hồ là âm.',
  '[{"ja": "$M_o = 62$［kN・m］", "vi": "$M_o = 62$ [kN・m]"}, {"ja": "$M_o = 44$［kN・m］", "vi": "$M_o = 44$ [kN・m]"}, {"ja": "$M_o = 38$［kN・m］", "vi": "$M_o = 38$ [kN・m]"}, {"ja": "$M_o = 22$［kN・m］", "vi": "$M_o = 22$ [kN・m]"}]'::jsonb,
  0,
  'Đáp án (1) $M_o = 62$ kN・m là đúng.
Mô men = lực × khoảng cách vuông góc từ điểm O đến đường tác dụng của lực.
• $P_1 = 10$ kN hướng lên, nằm bên trái O cách 7 m → làm quay theo chiều kim đồng hồ (+): $+10 \times 7 = +70$ kN・m
• $P_2 = 4$ kN hướng lên, nằm bên phải O cách 2 m → làm quay ngược chiều kim đồng hồ (−): $-4 \times 2 = -8$ kN・m
$M_o = 70 - 8 = 62$ kN・m.
(2) 44, (3) 38, (4) 22 Sai: lấy sai dấu hoặc sai cánh tay đòn (vd. $10 \times 2 + 4 \times 7 = 48$, $70 - 4 \times 7 = 42$… đều không đúng).
Từ vựng:
• 力のモーメント (ちからのモーメント): Mô men của lực
• 時計まわり (とけいまわり): Chiều kim đồng hồ
• 反時計まわり (はんとけいまわり): Ngược chiều kim đồng hồ
• 符号 (ふごう): Dấu (+/−)
• 矢印 (やじるし): Mũi tên',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R7-1/q04.png'
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 4);

-- No.5
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 5, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>完<rt>かん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>体<rt>たい</rt></ruby>におけるベルヌーイの<ruby>定<rt>てい</rt></ruby><ruby>理<rt>り</rt></ruby>において，<ruby>図<rt>ず</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ～ハの<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。
ただし，<ruby>水<rt>みず</rt></ruby>の<ruby>密<rt>みつ</rt></ruby><ruby>度<rt>ど</rt></ruby>は $\rho$，<ruby>重<rt>じゅう</rt></ruby><ruby>力<rt>りょく</rt></ruby>の<ruby>加<rt>か</rt></ruby><ruby>速<rt>そく</rt></ruby><ruby>度<rt>ど</rt></ruby>は $g$，<ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>①，②における<ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>速<rt>そく</rt></ruby>は $v_1$，$v_2$，<ruby>圧<rt>あつ</rt></ruby><ruby>力<rt>りょく</rt></ruby>の<ruby>強<rt>つよ</rt></ruby>さは $p_1$，$p_2$ とし，1つの<ruby>水<rt>すい</rt></ruby><ruby>平<rt>へい</rt></ruby><ruby>面<rt>めん</rt></ruby>を<ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby>にとって<ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>①，②の<ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>面<rt>めん</rt></ruby>から<ruby>流<rt>なが</rt></ruby>れの<ruby>中<rt>ちゅう</rt></ruby><ruby>心<rt>しん</rt></ruby>までの<ruby>高<rt>たか</rt></ruby>さを $z_1$，$z_2$ とする。',
  'Trong định lý Bernoulli cho chất lỏng lý tưởng ở hình dưới, tổ hợp điền vào các ô trống (イ)～(ハ) trong hình, tổ hợp nào THÍCH HỢP?
Biết rằng khối lượng riêng của nước là $\rho$, gia tốc trọng trường là $g$, vận tốc trung bình tại mặt cắt ①, ② là $v_1$, $v_2$, áp suất là $p_1$, $p_2$; lấy một mặt phẳng nằm ngang làm mặt chuẩn, độ cao từ mặt chuẩn đến tâm dòng chảy tại mặt cắt ①, ② là $z_1$, $z_2$.',
  '[{"ja": "イ：$\\frac{v_1^2}{g}$　ロ：エネルギー　ハ：$\\frac{p_2}{2g}$", "vi": "(イ) $\\frac{v_1^2}{g}$　(ロ) Năng lượng　(ハ) $\\frac{p_2}{2g}$"}, {"ja": "イ：$\\frac{v_1^2}{2g}$　ロ：<ruby>動<rt>どう</rt></ruby><ruby>水<rt>すい</rt></ruby>　ハ：$\\frac{p_2}{\\rho g}$", "vi": "(イ) $\\frac{v_1^2}{2g}$　(ロ) Thủy lực (動水)　(ハ) $\\frac{p_2}{\\rho g}$"}, {"ja": "イ：$\\frac{v_1^2}{g}$　ロ：<ruby>動<rt>どう</rt></ruby><ruby>水<rt>すい</rt></ruby>　ハ：$\\frac{p_2}{\\rho g}$", "vi": "(イ) $\\frac{v_1^2}{g}$　(ロ) Thủy lực (動水)　(ハ) $\\frac{p_2}{\\rho g}$"}, {"ja": "イ：$\\frac{v_1^2}{2g}$　ロ：エネルギー　ハ：$\\frac{p_2}{2g}$", "vi": "(イ) $\\frac{v_1^2}{2g}$　(ロ) Năng lượng　(ハ) $\\frac{p_2}{2g}$"}]'::jsonb,
  1,
  'Đáp án (2) là tổ hợp đúng.
Định lý Bernoulli cho chất lỏng lý tưởng: $\frac{v^2}{2g} + \frac{p}{\rho g} + z = H_e$ (hằng số) — cột nước vận tốc + cột nước áp lực + cột nước vị trí = tổng cột nước.
(イ) Cột nước vận tốc tại mặt cắt ① = $\frac{v_1^2}{2g}$ (không phải $\frac{v_1^2}{g}$).
(ロ) Đường nối mực nước trong các ống đo áp (piezometer) là đường đo áp / đường độ dốc thủy lực → 動水勾配 (độ dốc thủy lực). Đường nằm trên nó một đoạn bằng cột nước vận tốc mới là đường năng lượng (エネルギー線).
(ハ) Cột nước áp lực tại mặt cắt ② = $\frac{p_2}{\rho g}$ (áp suất chia trọng lượng riêng của nước).
(1), (3), (4) Sai: dùng sai $\frac{v_1^2}{g}$, $\frac{p_2}{2g}$ hoặc gọi nhầm đường đo áp là đường năng lượng.
Từ vựng:
• 速度水頭 (そくどすいとう): Cột nước vận tốc
• 圧力水頭 (あつりょくすいとう): Cột nước áp lực
• 位置水頭 (いちすいとう): Cột nước vị trí
• 動水勾配 (どうすいこうばい): Độ dốc thủy lực
• 全水頭 (ぜんすいとう): Tổng cột nước',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R7-1/q05.png'
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 5);

-- No.6
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 6, '土木一般',
  '<ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Về các máy xây dựng dùng trong công tác đất, mô tả nào sau đây là THÍCH HỢP?',
  '[{"ja": "バックホウは，<ruby>主<rt>おも</rt></ruby>に<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>よりも<ruby>高<rt>たか</rt></ruby>い<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>の<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Máy đào gầu nghịch (backhoe) chủ yếu dùng để đào ở chỗ cao hơn vị trí đặt máy."}, {"ja": "ブルドーザは，<ruby>主<rt>おも</rt></ruby>に<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>・<ruby>押<rt>おし</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>溝<rt>みぞ</rt></ruby><ruby>掘<rt>ぼ</rt></ruby>りの<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Máy ủi (bulldozer) chủ yếu dùng cho công việc đào, ủi đất và đào rãnh."}, {"ja": "クラムシェルは，<ruby>狭<rt>せま</rt></ruby>い<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>での<ruby>深<rt>ふか</rt></ruby>い<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Máy đào gầu ngoạm (clamshell) dùng để đào sâu ở nơi chật hẹp."}, {"ja": "トラクタショベルは，<ruby>積<rt>つみ</rt></ruby><ruby>込<rt>こ</rt></ruby>み・<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げの<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Máy xúc lật (tractor shovel) dùng cho công việc xúc chất tải, vận chuyển và hoàn thiện mái dốc."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả thích hợp.
(3) Đúng: clamshell thả gầu ngoạm treo bằng cáp theo phương thẳng đứng nên đào được hố sâu ở chỗ hẹp (hố móng, giếng chìm, đào trong tường chắn).
(1) Sai: backhoe chủ yếu đào ở chỗ THẤP hơn vị trí đặt máy (đào rãnh, hố móng). Đào chỗ cao hơn vị trí máy là máy xúc gầu thuận (ローディングショベル).
(2) Sai: bulldozer dùng để đào, ủi đất, san rải; đào rãnh (溝掘り) là việc của backhoe / trencher.
(4) Sai: tractor shovel dùng để xúc chất lên xe và vận chuyển cự ly ngắn; không dùng để hoàn thiện mái dốc (việc này dùng backhoe…).
Từ vựng:
• バックホウ: Máy đào gầu nghịch (backhoe)
• クラムシェル: Máy đào gầu ngoạm
• 押土 (おしど): Ủi đất
• 溝掘り (みぞぼり): Đào rãnh
• 法面仕上げ (のりめんしあげ): Hoàn thiện mái dốc',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 6);

-- No.7
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 7, '土木一般',
  '<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>工<rt>こう</rt></ruby>の「<ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>」とその「<ruby>主<rt>おも</rt></ruby>な<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>」の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<ruby>次<rt>つぎ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Tổ hợp giữa "loại công trình" bảo vệ mái dốc và "mục đích chính" của nó, tổ hợp nào sau đây KHÔNG THÍCH HỢP?',
  '[{"ja": "コンクリート<ruby>張<rt>ばり</rt></ruby><ruby>工<rt>こう</rt></ruby>：<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>表<rt>ひょう</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>の<ruby>崩<rt>ほう</rt></ruby><ruby>落<rt>らく</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Ốp bê tông mái dốc：chống sụt lở lớp bề mặt mái dốc"}, {"ja": "<ruby>種<rt>しゅ</rt></ruby><ruby>子<rt>し</rt></ruby><ruby>吹<rt>ふき</rt></ruby><ruby>付<rt>つけ</rt></ruby><ruby>工<rt>こう</rt></ruby>：<ruby>雨<rt>う</rt></ruby><ruby>水<rt>すい</rt></ruby>による<ruby>浸<rt>しん</rt></ruby><ruby>食<rt>しょく</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Phun hạt giống：chống xói mòn do nước mưa"}, {"ja": "ブロック<ruby>積<rt>づみ</rt></ruby><ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby><ruby>工<rt>こう</rt></ruby>：<ruby>土<rt>ど</rt></ruby><ruby>圧<rt>あつ</rt></ruby>に<ruby>対<rt>たい</rt></ruby><ruby>抗<rt>こう</rt></ruby>して<ruby>崩<rt>ほう</rt></ruby><ruby>壊<rt>かい</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Tường chắn xếp khối (block)：chống lại áp lực đất để ngăn sụt đổ"}, {"ja": "<ruby>張<rt>はり</rt></ruby><ruby>芝<rt>しば</rt></ruby><ruby>工<rt>こう</rt></ruby>：すべり<ruby>土<rt>ど</rt></ruby><ruby>塊<rt>かい</rt></ruby>の<ruby>崩<rt>ほう</rt></ruby><ruby>落<rt>らく</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Trồng cỏ tấm (lát vầng cỏ)：ngăn sụt trượt khối đất trượt"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp không thích hợp.
(4) Sai: 張芝工 (lát vầng cỏ) là công trình bảo vệ bằng thực vật, mục đích chống xói mòn bề mặt do mưa, chống phong hoá, tạo cảnh quan; nó không có khả năng chống trượt khối đất. Ngăn khối đất trượt phải dùng công trình kết cấu như tường chắn, neo đất (アンカー工), cọc (杭工)…
(1) Đúng: ốp bê tông dùng cho mái đá nứt nẻ, dễ sụt, nhằm chống sụt lở lớp bề mặt.
(2) Đúng: phun hạt giống (trồng cỏ) để chống xói mòn do nước mưa.
(3) Đúng: tường chắn xếp khối chịu áp lực đất để ngăn mái dốc sụt đổ.
Từ vựng:
• 法面保護工 (のりめんほごこう): Công trình bảo vệ mái dốc
• 種子吹付工 (しゅしふきつけこう): Phun hạt giống
• 張芝工 (はりしばこう): Lát vầng cỏ
• 浸食 (しんしょく): Xói mòn
• すべり土塊 (すべりどかい): Khối đất trượt',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 7);

-- No.8
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 8, '土木一般',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>における<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Về thi công nền đắp của đường bộ, mô tả nào sau đây là THÍCH HỢP?',
  '[{"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めの<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>は，<ruby>土<rt>つち</rt></ruby>の<ruby>間<rt>かん</rt></ruby><ruby>隙<rt>げき</rt></ruby>に<ruby>含<rt>ふく</rt></ruby>まれる<ruby>水<rt>すい</rt></ruby><ruby>分<rt>ぶん</rt></ruby><ruby>量<rt>りょう</rt></ruby>を<ruby>少<rt>すく</rt></ruby>なくすることにより，<ruby>透<rt>とう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>低<rt>てい</rt></ruby><ruby>下<rt>か</rt></ruby>させ，<ruby>土<rt>つち</rt></ruby>を<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>した<ruby>状<rt>じょう</rt></ruby><ruby>態<rt>たい</rt></ruby>にすることである。", "vi": "Mục đích đầm nén nền đắp là giảm lượng nước chứa trong lỗ rỗng của đất, qua đó làm giảm tính thấm nước và đưa đất về trạng thái ổn định."}, {"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>における<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby><ruby>縁<rt>えん</rt></ruby><ruby>部<rt>ぶ</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めは，ブルドーザ<ruby>等<rt>とう</rt></ruby>できるだけ<ruby>大<rt>おお</rt></ruby><ruby>型<rt>がた</rt></ruby>な<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>により<ruby>入<rt>にゅう</rt></ruby><ruby>念<rt>ねん</rt></ruby>に<ruby>締<rt>し</rt></ruby>め<ruby>固<rt>かた</rt></ruby>めるものとする。", "vi": "Đầm nén phần đất sát mép công trình trong nền đắp phải dùng máy đầm càng lớn càng tốt như bulldozer… để đầm kỹ."}, {"ja": "<ruby>浸<rt>しん</rt></ruby><ruby>水<rt>すい</rt></ruby>により<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>が<ruby>低<rt>てい</rt></ruby><ruby>下<rt>か</rt></ruby>するおそれがあることから，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>指<rt>し</rt></ruby><ruby>針<rt>しん</rt></ruby>では<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>として<ruby>最<rt>さい</rt></ruby><ruby>適<rt>てき</rt></ruby><ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>と<ruby>乾<rt>かん</rt></ruby><ruby>燥<rt>そう</rt></ruby><ruby>側<rt>がわ</rt></ruby>の<ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>の<ruby>範<rt>はん</rt></ruby><ruby>囲<rt>い</rt></ruby>で<ruby>締<rt>し</rt></ruby>め<ruby>固<rt>かた</rt></ruby>めるように<ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby>されている。", "vi": "Do cường độ có thể giảm khi ngập nước nên Chỉ dẫn công tác đất đường bộ – nền đắp quy định đầm nén với độ ẩm thi công trong phạm vi độ ẩm tối ưu và phía khô."}, {"ja": "<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby><ruby>裏<rt>うら</rt></ruby><ruby>込<rt>ご</rt></ruby>め<ruby>部<rt>ぶ</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>雨<rt>う</rt></ruby><ruby>水<rt>すい</rt></ruby>の<ruby>流<rt>りゅう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>をできるだけ<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>すると<ruby>共<rt>とも</rt></ruby>に，<ruby>浸<rt>しん</rt></ruby><ruby>透<rt>とう</rt></ruby><ruby>水<rt>すい</rt></ruby>に<ruby>対<rt>たい</rt></ruby>しては<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>排<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>溝<rt>こう</rt></ruby>を<ruby>設<rt>もう</rt></ruby>けて<ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby>することが<ruby>望<rt>のぞ</rt></ruby>ましい。", "vi": "Khi thi công phần đắp sau lưng công trình, nên hạn chế tối đa nước mưa chảy vào, đồng thời bố trí rãnh thoát nước ngầm để xử lý nước thấm."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả thích hợp.
(4) Đúng: phần đắp sau lưng công trình (mố cầu, cống hộp…) dễ lún lệch do nước; cần ngăn nước mưa chảy vào và làm rãnh thoát nước ngầm cho nước thấm.
(1) Sai: mục đích đầm nén là giảm lỗ rỗng KHÍ (空気間隙) trong đất để giảm tính thấm, tăng cường độ và ổn định; không phải giảm lượng nước.
(2) Sai: chỗ sát công trình máy lớn không vào được và dễ làm hỏng công trình, nên dùng máy đầm nhỏ (đầm cóc, đầm bàn, lu rung loại nhỏ…) để đầm kỹ.
(3) Sai: đất đầm ở phía khô dễ lún sụp và giảm cường độ mạnh khi ngập nước, nên chỉ dẫn quy định đầm trong phạm vi độ ẩm tối ưu và phía ƯỚT (湿潤側), không phải phía khô.
Từ vựng:
• 盛土 (もりど): Nền đắp
• 締固め (しめかため): Đầm nén
• 最適含水比 (さいてきがんすいひ): Độ ẩm tối ưu
• 裏込め (うらごめ): Phần đắp sau lưng công trình
• 地下排水溝 (ちかはいすいこう): Rãnh thoát nước ngầm',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 8);

-- No.9
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 9, '土木一般',
  '<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>における<ruby>改<rt>かい</rt></ruby><ruby>良<rt>りょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Về các phương pháp cải tạo nền đất yếu, mô tả nào sau đây KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>薬<rt>やく</rt></ruby><ruby>液<rt>えき</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>に<ruby>薬<rt>やく</rt></ruby><ruby>液<rt>えき</rt></ruby>を<ruby>注<rt>ちゅう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>して，<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>を<ruby>増<rt>ぞう</rt></ruby><ruby>加<rt>か</rt></ruby>させる<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp phụt hoá chất là phương pháp bơm dung dịch hoá chất vào nền đất để tăng cường độ của nền."}, {"ja": "ウェルポイント<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>位<rt>い</rt></ruby>を<ruby>低<rt>てい</rt></ruby><ruby>下<rt>か</rt></ruby>させ，<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>の<ruby>増<rt>ぞう</rt></ruby><ruby>加<rt>か</rt></ruby>を<ruby>図<rt>はか</rt></ruby>る<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp giếng kim (wellpoint) là phương pháp hạ mực nước ngầm để tăng cường độ của nền đất."}, {"ja": "<ruby>深<rt>しん</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>全<rt>ぜん</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>一<rt>いち</rt></ruby><ruby>部<rt>ぶ</rt></ruby>を<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>して，<ruby>良<rt>りょう</rt></ruby><ruby>質<rt>しつ</rt></ruby>な<ruby>土<rt>つち</rt></ruby>と<ruby>入<rt>い</rt></ruby>れ<ruby>替<rt>か</rt></ruby>える<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp trộn sâu là phương pháp đào toàn bộ hoặc một phần nền đất yếu rồi thay bằng đất tốt."}, {"ja": "サンドマット<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>表<rt>ひょう</rt></ruby><ruby>面<rt>めん</rt></ruby>に<ruby>砂<rt>すな</rt></ruby>を<ruby>敷<rt>ふ</rt></ruby><ruby>設<rt>せつ</rt></ruby>し，<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>密<rt>みつ</rt></ruby>のための<ruby>上<rt>じょう</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>排<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby>を<ruby>促<rt>そく</rt></ruby><ruby>進<rt>しん</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp đệm cát là phương pháp rải cát trên bề mặt để thúc đẩy thoát nước phía trên cho quá trình cố kết lớp đất yếu."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả không thích hợp.
(3) Sai: đào bỏ đất yếu rồi thay bằng đất tốt là phương pháp thay đất (置換工法). Phương pháp trộn sâu (深層混合処理工法) là trộn chất gia cố như xi măng, vôi với đất yếu ngay tại chỗ đến độ sâu lớn, tạo thành các cột/khối đất gia cố để tăng cường độ, giảm lún.
(1) Đúng: phụt hoá chất làm đông cứng đất, tăng cường độ và giảm tính thấm.
(2) Đúng: wellpoint hút nước làm hạ mực nước ngầm, tăng ứng suất hữu hiệu nên tăng cường độ nền.
(4) Đúng: lớp đệm cát làm lớp thoát nước phía trên cho quá trình cố kết, đồng thời giúp xe máy thi công đi lại được.
Từ vựng:
• 軟弱地盤 (なんじゃくじばん): Nền đất yếu
• 深層混合処理工法 (しんそうこんごうしょりこうほう): Phương pháp trộn sâu
• 置換工法 (ちかんこうほう): Phương pháp thay đất
• 薬液注入工法 (やくえきちゅうにゅうこうほう): Phương pháp phụt hoá chất
• 圧密 (あつみつ): Cố kết',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 9);

-- No.10
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 10, '土木一般',
  'コンクリートに<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>するセメントに<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Về xi măng dùng cho bê tông, mô tả nào sau đây KHÔNG THÍCH HỢP?',
  '[{"ja": "セメントは，<ruby>風<rt>ふう</rt></ruby><ruby>化<rt>か</rt></ruby>すると<ruby>密<rt>みつ</rt></ruby><ruby>度<rt>ど</rt></ruby>が<ruby>小<rt>ちい</rt></ruby>さくなる。", "vi": "Xi măng khi bị phong hoá thì khối lượng riêng (mật độ) giảm đi."}, {"ja": "セメントは，<ruby>水<rt>みず</rt></ruby>と<ruby>接<rt>せっ</rt></ruby>すると<ruby>気<rt>き</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>熱<rt>ねつ</rt></ruby>を<ruby>発<rt>はっ</rt></ruby>しながら<ruby>徐<rt>じょ</rt></ruby><ruby>々<rt>じょ</rt></ruby>に<ruby>硬<rt>こう</rt></ruby><ruby>化<rt>か</rt></ruby>していく。", "vi": "Xi măng khi tiếp xúc với nước sẽ toả ra nhiệt bay hơi và đông cứng dần."}, {"ja": "セメント<ruby>粒<rt>りゅう</rt></ruby><ruby>子<rt>し</rt></ruby>の<ruby>細<rt>こま</rt></ruby>かさを<ruby>粉<rt>ふん</rt></ruby><ruby>末<rt>まつ</rt></ruby><ruby>度<rt>ど</rt></ruby>といい，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に<ruby>比<rt>ひ</rt></ruby><ruby>表<rt>ひょう</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>積<rt>せき</rt></ruby>で<ruby>表<rt>あらわ</rt></ruby>す。", "vi": "Độ mịn của hạt xi măng gọi là độ nghiền mịn (粉末度), thường được biểu thị bằng diện tích bề mặt riêng."}, {"ja": "<ruby>早<rt>そう</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>令<rt>れい</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>は，<ruby>高<rt>こう</rt></ruby><ruby>炉<rt>ろ</rt></ruby>セメントＢ<ruby>種<rt>しゅ</rt></ruby>よりも<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>ポルトランドセメントの<ruby>方<rt>ほう</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きい。", "vi": "Cường độ ở tuổi sớm của xi măng Portland thường lớn hơn xi măng lò cao loại B."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không thích hợp.
(2) Sai: xi măng khi tiếp xúc với nước xảy ra phản ứng thủy hoá, toả ra NHIỆT THỦY HOÁ (水和熱) và đông cứng dần; "nhiệt bay hơi" (気化熱) là nhiệt bị hấp thụ khi chất lỏng bay hơi, không liên quan.
(1) Đúng: xi măng hút hơi ẩm và CO₂ trong không khí (phong hoá) sẽ giảm khối lượng riêng, tăng lượng mất khi nung và giảm cường độ.
(3) Đúng: độ mịn biểu thị bằng diện tích bề mặt riêng (cm²/g, phương pháp Blaine); càng mịn thì phát triển cường độ sớm càng nhanh.
(4) Đúng: xi măng lò cao loại B có cường độ tuổi sớm nhỏ hơn nhưng cường độ dài hạn tốt; xi măng Portland thường phát triển cường độ sớm nhanh hơn.
Từ vựng:
• 水和熱 (すいわねつ): Nhiệt thủy hoá
• 風化 (ふうか): Phong hoá
• 粉末度 (ふんまつど): Độ mịn
• 比表面積 (ひひょうめんせき): Diện tích bề mặt riêng
• 高炉セメント (こうろセメント): Xi măng lò cao',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 10);

-- Chuẩn hoá xuống dòng CRLF → LF cho đề R7-1
update public.questions q set
  question_ja = replace(q.question_ja, chr(13), ''),
  question_vi = replace(q.question_vi, chr(13), ''),
  explanation_vi = replace(q.explanation_vi, chr(13), ''),
  options = (select jsonb_agg(jsonb_build_object('ja', replace(o->>'ja', chr(13), ''),
                                                 'vi', replace(o->>'vi', chr(13), '')) order by i)
             from jsonb_array_elements(q.options) with ordinality t(o, i))
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and jsonb_typeof(q.options) = 'array';

commit;

-- Kiểm tra:
-- select question_number, category, correct_answer, image_url from public.questions
--  where exam_id = (select id from public.exams where year_label = 'R7-1') order by question_number;
