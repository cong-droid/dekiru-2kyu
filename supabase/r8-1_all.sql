-- =====================================================================
-- Dekiru 2kyu — 令和8年度 前期 (Reiwa 8 - Kỳ trước) · R8-1 · No.1 ～ No.66
-- Nguồn: 2q-doboku-r8-zenki-mondai.pdf + 2q-doboku-r8-zenki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.1→1, No.2→1, No.3→4, No.4→2, No.5→4, No.6→3, No.7→2, No.8→3, No.9→1, No.10→3, No.11→2, No.12→1, No.13→2, No.14→3, No.15→2, No.16→1, No.17→1, No.18→3, No.19→2, No.20→2, No.21→1, No.22→4, No.23→3, No.24→4, No.25→4, No.26→4, No.27→2, No.28→4, No.29→3, No.30→1, No.31→4, No.32→2, No.33→1, No.34→4, No.35→2, No.36→4, No.37→1, No.38→3, No.39→2, No.40→2, No.41→3, No.42→1, No.43→1, No.44→4, No.45→1, No.46→4, No.47→1, No.48→2, No.49→3, No.50→1, No.51→4, No.52→3, No.53→2, No.54→2, No.55→4, No.56→1, No.57→2, No.58→3, No.59→3, No.60→3, No.61→3, No.62→3, No.63→1, No.64→4, No.65→3, No.66→2
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn. Không đụng đề khác.
-- INSERT: đề chỉ tạo nếu chưa có; câu chỉ thêm nếu (exam_id, question_number) chưa tồn tại.
-- Ảnh: No.1, No.2, No.3, No.4, No.5, No.48, No.50, No.62 → cần upload (extract_figures.py --exam R8-1 --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select '令和8年度 前期 (Reiwa 8 - Kỳ trước)', 'R8-1', '2kyu', '1次', 66, 130, true, 1
where not exists (select 1 from public.exams where year_label = 'R8-1');

-- No.1
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 1, '土木一般',
  '<ruby>土<rt>つち</rt></ruby>の<ruby>構<rt>こう</rt></ruby><ruby>成<rt>せい</rt></ruby>を<ruby>表<rt>あらわ</rt></ruby>した<ruby>模<rt>も</rt></ruby><ruby>式<rt>しき</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>号<rt>ごう</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いて，「<ruby>飽<rt>ほう</rt></ruby><ruby>和<rt>わ</rt></ruby><ruby>度<rt>ど</rt></ruby> $S_r$」を<ruby>求<rt>もと</rt></ruby>める<ruby>式<rt>しき</rt></ruby>として，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  'Sử dụng các ký hiệu trong sơ đồ mô phỏng cấu tạo của đất, công thức nào sau đây là đúng để tính "độ bão hòa $S_r$"?',
  '[{"ja": "$S_r = \\frac{V_w}{V_v} \\times 100$", "vi": "$S_r = \\frac{V_w}{V_v} \\times 100$ (thể tích nước / thể tích lỗ rỗng)"}, {"ja": "$S_r = \\frac{m_w}{m_s} \\times 100$", "vi": "$S_r = \\frac{m_w}{m_s} \\times 100$ (khối lượng nước / khối lượng hạt đất)"}, {"ja": "$S_r = \\frac{V_v}{V} \\times 100$", "vi": "$S_r = \\frac{V_v}{V} \\times 100$ (thể tích lỗ rỗng / thể tích tổng)"}, {"ja": "$S_r = \\frac{m_s}{V_s} \\times 100$", "vi": "$S_r = \\frac{m_s}{V_s} \\times 100$ (khối lượng hạt đất / thể tích hạt đất)"}]'::jsonb,
  0,
  'Đáp án đúng: (1).\nĐộ bão hòa $S_r$ cho biết bao nhiêu phần trăm thể tích lỗ rỗng $V_v$ (= $V_a + V_w$) bị nước lấp đầy: $S_r = \\frac{V_w}{V_v} \\times 100$ (%). $S_r = 100\\%$: đất bão hòa hoàn toàn; $S_r = 0\\%$: đất khô hoàn toàn.\n(2) Sai: $\\frac{m_w}{m_s} \\times 100$ là độ ẩm $w$ (含水比), tính theo khối lượng, không phải độ bão hòa.\n(3) Sai: $\\frac{V_v}{V} \\times 100$ là độ rỗng $n$ (間隙率).\n(4) Sai: $\\frac{m_s}{V_s}$ là khối lượng riêng của hạt đất $\\rho_s$ (土粒子の密度), đơn vị $\\text{g/cm}^3$, không nhân 100.\nTừ vựng:\n• 飽和度 (ほうわど): Độ bão hòa\n• 間隙 (かんげき): Lỗ rỗng\n• 含水比 (がんすいひ): Độ ẩm\n• 間隙率 (かんげきりつ): Độ rỗng\n• 土粒子 (どりゅうし): Hạt đất',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R8-1/q01.png?w=824&h=547'
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 1);

-- No.2
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 2, '土木一般',
  '<ruby>土<rt>つち</rt></ruby>の<ruby>粒<rt>りゅう</rt></ruby><ruby>径<rt>けい</rt></ruby><ruby>加<rt>か</rt></ruby><ruby>積<rt>せき</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ～ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。\n・<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>①のような<ruby>土<rt>つち</rt></ruby>は，<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>の<ruby>傾<rt>かたむ</rt></ruby>きが<ruby>緩<rt>ゆる</rt></ruby>やかであれば，<ruby>広<rt>こう</rt></ruby><ruby>範<rt>はん</rt></ruby><ruby>囲<rt>い</rt></ruby>の<ruby>粒<rt>りゅう</rt></ruby><ruby>径<rt>けい</rt></ruby>の<ruby>土<rt>ど</rt></ruby><ruby>粒<rt>りゅう</rt></ruby><ruby>子<rt>し</rt></ruby>を<ruby>含<rt>ふく</rt></ruby>む<ruby>土<rt>つち</rt></ruby>で，<ruby>土<rt>ど</rt></ruby><ruby>粒<rt>りゅう</rt></ruby><ruby>子<rt>し</rt></ruby>がつくる<ruby>間<rt>かん</rt></ruby><ruby>隙<rt>げき</rt></ruby>をより<ruby>小<rt>ちい</rt></ruby>さな<ruby>土<rt>ど</rt></ruby><ruby>粒<rt>りゅう</rt></ruby><ruby>子<rt>し</rt></ruby>が<ruby>埋<rt>う</rt></ruby>めていき，<ruby>大<rt>おお</rt></ruby>きな<ruby>密<rt>みつ</rt></ruby><ruby>度<rt>ど</rt></ruby>を<ruby>得<rt>え</rt></ruby>ることができるので，<ruby>粒<rt>りゅう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>分<rt>ぶん</rt></ruby><ruby>布<rt>ぷ</rt></ruby>が［イ］<ruby>土<rt>つち</rt></ruby>である。\n・<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>②のような<ruby>土<rt>つち</rt></ruby>は，<ruby>狭<rt>せま</rt></ruby>い<ruby>粒<rt>りゅう</rt></ruby><ruby>径<rt>けい</rt></ruby>の<ruby>中<rt>なか</rt></ruby>で，<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>が<ruby>立<rt>た</rt></ruby>っているような<ruby>土<rt>つち</rt></ruby>で，<ruby>粒<rt>りゅう</rt></ruby><ruby>径<rt>けい</rt></ruby>がそろっていて，<ruby>間<rt>かん</rt></ruby><ruby>隙<rt>げき</rt></ruby>が<ruby>詰<rt>つ</rt></ruby>まりにくいので，<ruby>粒<rt>りゅう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>分<rt>ぶん</rt></ruby><ruby>布<rt>ぷ</rt></ruby>が［ロ］<ruby>土<rt>つち</rt></ruby>である。\n・<ruby>均<rt>きん</rt></ruby><ruby>等<rt>とう</rt></ruby><ruby>係<rt>けい</rt></ruby><ruby>数<rt>すう</rt></ruby> $U_c$ は<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>の<ruby>傾<rt>かたむ</rt></ruby>きを<ruby>示<rt>しめ</rt></ruby>し，$U_c = \\frac{D_{60}}{D_{10}}$ で<ruby>求<rt>もと</rt></ruby>める。この<ruby>値<rt>あたい</rt></ruby>が［ハ］ほど<ruby>広<rt>こう</rt></ruby><ruby>範<rt>はん</rt></ruby><ruby>囲<rt>い</rt></ruby>の<ruby>粒<rt>りゅう</rt></ruby><ruby>径<rt>けい</rt></ruby>の<ruby>粒<rt>りゅう</rt></ruby><ruby>子<rt>し</rt></ruby>を<ruby>含<rt>ふく</rt></ruby>み，［ニ］ほど<ruby>粒<rt>りゅう</rt></ruby><ruby>径<rt>けい</rt></ruby>がそろっていることを<ruby>示<rt>しめ</rt></ruby>す。',
  'Tổ hợp từ ngữ nào sau đây là phù hợp để điền vào các ô trống (イ)～(ニ) trong đoạn văn về đường cong cấp phối hạt của đất?\n・Đất như đường cong ①: nếu độ dốc đường cong thoải thì là đất chứa hạt có cỡ hạt trải rộng; các hạt nhỏ hơn lấp đầy lỗ rỗng do các hạt lớn tạo ra nên đạt được khối lượng riêng lớn, vì vậy là đất có cấp phối [イ].\n・Đất như đường cong ②: đường cong dựng đứng trong phạm vi cỡ hạt hẹp, cỡ hạt đồng đều, lỗ rỗng khó được lấp kín, nên là đất có cấp phối [ロ].\n・Hệ số đồng nhất $U_c$ biểu thị độ dốc của đường cong, tính bằng $U_c = \\frac{D_{60}}{D_{10}}$. Giá trị này càng [ハ] thì đất càng chứa hạt có cỡ hạt trải rộng, càng [ニ] thì cỡ hạt càng đồng đều.',
  '[{"ja": "イ：よい　ロ：<ruby>悪<rt>わる</rt></ruby>い　ハ：<ruby>大<rt>おお</rt></ruby>きい　ニ：<ruby>小<rt>ちい</rt></ruby>さい", "vi": "イ: tốt　ロ: xấu　ハ: lớn　ニ: nhỏ"}, {"ja": "イ：<ruby>悪<rt>わる</rt></ruby>い　ロ：よい　ハ：<ruby>小<rt>ちい</rt></ruby>さい　ニ：<ruby>大<rt>おお</rt></ruby>きい", "vi": "イ: xấu　ロ: tốt　ハ: nhỏ　ニ: lớn"}, {"ja": "イ：<ruby>悪<rt>わる</rt></ruby>い　ロ：よい　ハ：<ruby>大<rt>おお</rt></ruby>きい　ニ：<ruby>小<rt>ちい</rt></ruby>さい", "vi": "イ: xấu　ロ: tốt　ハ: lớn　ニ: nhỏ"}, {"ja": "イ：よい　ロ：<ruby>悪<rt>わる</rt></ruby>い　ハ：<ruby>小<rt>ちい</rt></ruby>さい　ニ：<ruby>大<rt>おお</rt></ruby>きい", "vi": "イ: tốt　ロ: xấu　ハ: nhỏ　ニ: lớn"}]'::jsonb,
  0,
  'Đáp án đúng: (1).\n・(イ) Đường cong ① thoải: cỡ hạt trải rộng, hạt nhỏ chèn vào lỗ rỗng giữa hạt lớn → dễ đầm chặt, khối lượng riêng lớn → cấp phối TỐT (よい).\n・(ロ) Đường cong ② dựng đứng: cỡ hạt đồng đều, lỗ rỗng khó lấp kín → cấp phối XẤU (悪い).\n・(ハ)(ニ) $U_c = \\frac{D_{60}}{D_{10}}$ ($D_{60}$, $D_{10}$: cỡ hạt ứng với 60% và 10% lượng lọt sàng). $U_c$ càng LỚN thì cỡ hạt càng trải rộng (大きい), càng NHỎ thì cỡ hạt càng đồng đều (小さい). Thông thường $U_c \\geq 10$ được coi là cấp phối tốt.\n(2), (3) Sai vì đảo ngược đánh giá tốt/xấu của đường cong ① và ②; (2), (4) Sai vì đảo ngược ý nghĩa lớn/nhỏ của $U_c$.\nTừ vựng:\n• 粒径加積曲線 (りゅうけいかせききょくせん): Đường cong cấp phối hạt\n• 粒度分布 (りゅうどぶんぷ): Phân bố cỡ hạt, cấp phối\n• 均等係数 (きんとうけいすう): Hệ số đồng nhất\n• 間隙 (かんげき): Lỗ rỗng\n• 締固め (しめかため): Đầm nén',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R8-1/q02.png?w=1131&h=736'
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 2);

-- No.3
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 3, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>単<rt>たん</rt></ruby><ruby>純<rt>じゅん</rt></ruby><ruby>梁<rt>ばり</rt></ruby>に<ruby>等<rt>とう</rt></ruby><ruby>分<rt>ぶん</rt></ruby><ruby>布<rt>ぷ</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby> $w$ が<ruby>作<rt>さ</rt></ruby><ruby>用<rt>よう</rt></ruby>した<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>の<ruby>曲<rt>ま</rt></ruby>げモーメント<ruby>図<rt>ず</rt></ruby>として，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。\nただし，<ruby>梁<rt>はり</rt></ruby>の<ruby>自<rt>じ</rt></ruby><ruby>重<rt>じゅう</rt></ruby>は<ruby>考<rt>こう</rt></ruby><ruby>慮<rt>りょ</rt></ruby>しないものとする。',
  'Biểu đồ mô men uốn nào sau đây là phù hợp khi tải trọng phân bố đều $w$ tác dụng lên dầm đơn giản như hình dưới?\nTrong đó, không xét đến trọng lượng bản thân của dầm.',
  '[{"ja": "<ruby>図<rt>ず</rt></ruby>⑴", "vi": "Hình (1): biểu đồ đường thẳng, đầu A dương (+), đầu B âm (−)"}, {"ja": "<ruby>図<rt>ず</rt></ruby>⑵", "vi": "Hình (2): biểu đồ gấp khúc, hai đầu âm (−), giữa nhịp dương (+)"}, {"ja": "<ruby>図<rt>ず</rt></ruby>⑶", "vi": "Hình (3): biểu đồ hình thang, dương (+), bằng 0 tại hai gối"}, {"ja": "<ruby>図<rt>ず</rt></ruby>⑷", "vi": "Hình (4): biểu đồ đường cong parabol, dương (+), lớn nhất tại giữa nhịp"}]'::jsonb,
  3,
  'Đáp án đúng: (4).\nDầm đơn giản nhịp $L$ chịu tải phân bố đều $w$: phản lực gối $R_A = R_B = \\frac{wL}{2}$. Mô men tại mặt cắt cách A một đoạn $x$: $M(x) = \\frac{wL}{2}x - \\frac{w x^2}{2}$ → hàm bậc 2 (parabol), $M = 0$ tại hai gối, lớn nhất tại giữa nhịp $M_{max} = \\frac{wL^2}{8}$, mang dấu dương (thớ dưới chịu kéo).\n(1) Sai: mô men tại gối A, B khác 0 và đổi dấu — trái với gối khớp/gối di động của dầm đơn giản (M = 0).\n(2) Sai: có mô men âm tại hai đầu, đây là dạng của dầm hai đầu ngàm, không phải dầm đơn giản; hơn nữa đường thẳng gấp khúc không phải parabol.\n(3) Sai: biểu đồ hình thang (đường thẳng) là của dầm chịu 2 tải trọng tập trung đối xứng; tải phân bố đều cho đường cong.\nTừ vựng:\n• 単純梁 (たんじゅんばり): Dầm đơn giản\n• 等分布荷重 (とうぶんぷかじゅう): Tải trọng phân bố đều\n• 曲げモーメント図 (まげモーメントず): Biểu đồ mô men uốn\n• 反力 (はんりょく): Phản lực\n• 放物線 (ほうぶつせん): Đường parabol',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R8-1/q03.png?w=1069&h=1304'
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 3);

-- No.4
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 4, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>においてシーソーが<ruby>釣<rt>つ</rt></ruby>り<ruby>合<rt>あ</rt></ruby>うとき，<ruby>作<rt>さ</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>点<rt>てん</rt></ruby>の<ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby> $P_1$ として，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  'Trong hình dưới, khi bập bênh ở trạng thái cân bằng, tải trọng $P_1$ tại điểm tác dụng là giá trị nào?',
  '[{"ja": "$P_1 = 15$ kN", "vi": "$P_1 = 15$ kN"}, {"ja": "$P_1 = 20$ kN", "vi": "$P_1 = 20$ kN"}, {"ja": "$P_1 = 25$ kN", "vi": "$P_1 = 25$ kN"}, {"ja": "$P_1 = 30$ kN", "vi": "$P_1 = 30$ kN"}]'::jsonb,
  1,
  'Đáp án đúng: (2).\nBước 1: Đọc hình. $P_1$ cách điểm tựa (支点) 2 m về bên trái; $P_2 = 10$ kN cách điểm tựa 2 m về bên phải; $P_3 = 5$ kN cách điểm tựa 2 + 2 = 4 m về bên phải.\nBước 2: Điều kiện cân bằng mô men quanh điểm tựa: mô men quay ngược chiều kim đồng hồ = mô men quay cùng chiều kim đồng hồ.\n$P_1 \\times 2 = P_2 \\times 2 + P_3 \\times 4$\nBước 3: Thay số: $P_1 \\times 2 = 10 \\times 2 + 5 \\times 4 = 20 + 20 = 40$ (kN·m) → $P_1 = \\frac{40}{2} = 20$ kN.\n(1) 15 kN: mô men 30 kN·m < 40 kN·m, bên phải sẽ đi xuống. (3) 25 kN và (4) 30 kN: mô men 50, 60 kN·m > 40 kN·m, bên trái sẽ đi xuống → không cân bằng.\nTừ vựng:\n• 釣り合い (つりあい): Cân bằng\n• 支点 (してん): Điểm tựa\n• 作用点 (さようてん): Điểm tác dụng\n• 力点 (りきてん): Điểm đặt lực\n• モーメント: Mô men',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R8-1/q04.png?w=1085&h=480'
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 4);

-- No.5
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 5, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>定<rt>てい</rt></ruby><ruby>常<rt>じょう</rt></ruby><ruby>流<rt>りゅう</rt></ruby>の<ruby>流<rt>なが</rt></ruby>れの<ruby>管<rt>かん</rt></ruby>を<ruby>通<rt>つう</rt></ruby><ruby>過<rt>か</rt></ruby>する<ruby>水<rt>みず</rt></ruby>の<ruby>流<rt>りゅう</rt></ruby><ruby>速<rt>そく</rt></ruby> $v_1 = 3.0$ m/s であるとき，$v_2$ として，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。\nただし，<ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>拡<rt>かく</rt></ruby><ruby>大<rt>だい</rt></ruby>に<ruby>伴<rt>ともな</rt></ruby>うエネルギーの<ruby>損<rt>そん</rt></ruby><ruby>失<rt>しつ</rt></ruby>は<ruby>考<rt>こう</rt></ruby><ruby>慮<rt>りょ</rt></ruby>しないものとする。',
  'Nước chảy ổn định qua đường ống như hình dưới. Khi vận tốc dòng chảy $v_1 = 3.0$ m/s thì $v_2$ bằng bao nhiêu?\nTrong đó, không xét đến tổn thất năng lượng do mở rộng tiết diện.',
  '[{"ja": "$v_2 = 0.16$ m/s", "vi": "$v_2 = 0.16$ m/s"}, {"ja": "$v_2 = 0.32$ m/s", "vi": "$v_2 = 0.32$ m/s"}, {"ja": "$v_2 = 0.60$ m/s", "vi": "$v_2 = 0.60$ m/s"}, {"ja": "$v_2 = 0.75$ m/s", "vi": "$v_2 = 0.75$ m/s"}]'::jsonb,
  3,
  'Đáp án đúng: (4).\nBước 1: Dòng chảy ổn định → lưu lượng không đổi (phương trình liên tục): $Q = A_1 v_1 = A_2 v_2$.\nBước 2: Tiết diện tròn $A = \\frac{\\pi D^2}{4}$ nên $\\frac{A_1}{A_2} = \\left(\\frac{D_1}{D_2}\\right)^2 = \\left(\\frac{10}{20}\\right)^2 = \\frac{1}{4}$.\nBước 3: $v_2 = v_1 \\times \\frac{A_1}{A_2} = 3.0 \\times \\frac{1}{4} = 0.75$ m/s.\n(3) 0.60 m/s, (2) 0.32 m/s, (1) 0.16 m/s đều sai: không khớp kết quả tính; lỗi thường gặp là lấy tỷ lệ đường kính $\\frac{10}{20}$ (→ 1.5 m/s) thay vì tỷ lệ diện tích (bình phương đường kính).\nTừ vựng:\n• 定常流 (ていじょうりゅう): Dòng chảy ổn định\n• 流速 (りゅうそく): Vận tốc dòng chảy\n• 流量 (りゅうりょう): Lưu lượng\n• 断面積 (だんめんせき): Diện tích tiết diện\n• 連続の式 (れんぞくのしき): Phương trình liên tục',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R8-1/q05.png?w=769&h=211'
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 5);

-- No.6
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 6, '土木一般',
  '<ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về máy xây dựng dùng cho công tác đất, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "バックホウは，<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>より<ruby>低<rt>ひく</rt></ruby>い<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>の<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>に<ruby>適<rt>てき</rt></ruby>している。", "vi": "Máy đào gầu nghịch (backhoe) thích hợp đào ở vị trí thấp hơn vị trí đứng của máy."}, {"ja": "ローディングショベルは，<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>より<ruby>高<rt>たか</rt></ruby>い<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>の<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>に<ruby>適<rt>てき</rt></ruby>している。", "vi": "Máy xúc gầu thuận (loading shovel) thích hợp đào ở vị trí cao hơn vị trí đứng của máy."}, {"ja": "ロードローラは，タイヤの<ruby>接<rt>せっ</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>圧<rt>あつ</rt></ruby>を<ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>させることができる。", "vi": "Xe lu bánh thép (road roller) có thể thay đổi áp lực tiếp đất của lốp."}, {"ja": "<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>ローラは，<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>構<rt>こう</rt></ruby>で<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby>する<ruby>起<rt>き</rt></ruby><ruby>振<rt>しん</rt></ruby><ruby>力<rt>りょく</rt></ruby>によって<ruby>自<rt>じ</rt></ruby><ruby>重<rt>じゅう</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>ができる。", "vi": "Xe lu rung có thể lu lèn với hiệu quả vượt trọng lượng bản thân nhờ lực kích rung do cơ cấu rung tạo ra."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả KHÔNG phù hợp.\n(3) Sai: máy có thể thay đổi áp lực tiếp đất bằng cách điều chỉnh áp suất hơi lốp và tải trọng dằn (バラスト) là xe lu bánh lốp (タイヤローラ). Xe lu bánh thép (ロードローラ: loại Macadam, loại Tandem) dùng bánh thép, không có lốp.\n(1) Đúng: backhoe có gầu hướng về phía máy, đào kéo về → hợp đào thấp hơn mặt đứng máy (đào móng, đào rãnh).\n(2) Đúng: loading shovel có gầu hướng ra phía trước, đào đẩy lên → hợp đào ở vị trí cao hơn mặt đứng máy (đào mái, khai thác).\n(4) Đúng: xe lu rung dùng lực kích rung nên đầm được mạnh hơn so với trọng lượng bản thân, hiệu quả với đất cát, cấp phối đá dăm.\nTừ vựng:\n• 掘削 (くっさく): Đào\n• 転圧 (てんあつ): Lu lèn\n• 接地圧 (せっちあつ): Áp lực tiếp đất\n• 起振力 (きしんりょく): Lực kích rung\n• 自重 (じじゅう): Trọng lượng bản thân',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 6);

-- No.7
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 7, '土木一般',
  '<ruby>土<rt>ど</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>における「<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>名<rt>めい</rt></ruby>」とその「<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>の<ruby>利<rt>り</rt></ruby><ruby>用<rt>よう</rt></ruby>」の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。
［<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>名<rt>めい</rt></ruby>］［<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>の<ruby>利<rt>り</rt></ruby><ruby>用<rt>よう</rt></ruby>］',
  'Trong các tổ hợp giữa "tên thí nghiệm" và "ứng dụng của kết quả thí nghiệm" trong thí nghiệm đất, tổ hợp nào KHÔNG phù hợp?
[Tên thí nghiệm] [Ứng dụng của kết quả]',
  '[{"ja": "CBR <ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>　…　アスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby>", "vi": "Thí nghiệm CBR … Thiết kế mặt đường bê tông nhựa (asphalt)"}, {"ja": "<ruby>土<rt>つち</rt></ruby>の<ruby>透<rt>とう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>　…　<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>液<rt>えき</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>化<rt>か</rt></ruby>の<ruby>判<rt>はん</rt></ruby><ruby>定<rt>てい</rt></ruby>", "vi": "Thí nghiệm thấm của đất … Đánh giá khả năng hoá lỏng của nền"}, {"ja": "<ruby>土<rt>つち</rt></ruby>の<ruby>圧<rt>あつ</rt></ruby><ruby>密<rt>みつ</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>　…　<ruby>粘<rt>ねん</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>沈<rt>ちん</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>量<rt>りょう</rt></ruby>の<ruby>推<rt>すい</rt></ruby><ruby>定<rt>てい</rt></ruby>", "vi": "Thí nghiệm cố kết của đất … Dự tính độ lún của nền đất dính"}, {"ja": "<ruby>突<rt>つき</rt></ruby><ruby>固<rt>かた</rt></ruby>めによる<ruby>土<rt>つち</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>　…　<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>", "vi": "Thí nghiệm đầm nén đất bằng chày … Quản lý đầm nén nền đắp"}]'::jsonb,
  1,
  'Đáp án (2) là tổ hợp KHÔNG phù hợp.
(2) Sai: thí nghiệm thấm (透水試験) cho ra hệ số thấm $k$, dùng để đánh giá tính thấm của đất, tính lượng nước chảy vào hố đào, thiết kế hạ mực nước ngầm. Đánh giá hoá lỏng (液状化の判定) dùng kết quả thí nghiệm thành phần hạt (粒度試験) và giá trị N của thí nghiệm xuyên tiêu chuẩn (標準貫入試験).
(1) Đúng: giá trị CBR của nền đường (設計CBR) dùng để xác định chiều dày các lớp mặt đường bê tông nhựa.
(3) Đúng: thí nghiệm cố kết cho hệ số nén, hệ số cố kết → dự tính độ lún và thời gian lún của nền đất dính (sét).
(4) Đúng: thí nghiệm đầm nén cho khối lượng thể tích khô lớn nhất và độ ẩm tối ưu → làm chuẩn quản lý độ chặt khi thi công nền đắp.
Từ vựng:
• 透水試験 (とうすいしけん): Thí nghiệm thấm
• 液状化 (えきじょうか): Hoá lỏng
• 圧密試験 (あつみつしけん): Thí nghiệm cố kết
• 沈下量 (ちんかりょう): Độ lún
• 締固め (しめかため): Đầm nén',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 7);

-- No.8
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 8, '土木一般',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>における<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về thi công nền đắp của đường bộ, mô tả nào phù hợp?',
  '[{"ja": "<ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>では，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>に1 <ruby>層<rt>そう</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>後<rt>ご</rt></ruby>の<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あが</rt></ruby>り<ruby>厚<rt>あつ</rt></ruby>さを30 cm <ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>とする。", "vi": "Ở lớp nền đường (路床), thông thường chiều dày hoàn thiện mỗi lớp sau khi đầm là 30 cm trở xuống."}, {"ja": "<ruby>路<rt>ろ</rt></ruby><ruby>体<rt>たい</rt></ruby>では，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>に1 <ruby>層<rt>そう</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>後<rt>ご</rt></ruby>の<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あが</rt></ruby>り<ruby>厚<rt>あつ</rt></ruby>さを50 cm <ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>とする。", "vi": "Ở thân nền đắp (路体), thông thường chiều dày hoàn thiện mỗi lớp sau khi đầm là 50 cm trở xuống."}, {"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>を<ruby>水<rt>すい</rt></ruby><ruby>平<rt>へい</rt></ruby>に<ruby>敷<rt>し</rt></ruby>き<ruby>均<rt>なら</rt></ruby>し，<ruby>均<rt>きん</rt></ruby><ruby>等<rt>とう</rt></ruby>に<ruby>締<rt>し</rt></ruby>め<ruby>固<rt>かた</rt></ruby>める。", "vi": "Thi công nền đắp: rải vật liệu đắp thành lớp nằm ngang và đầm nén đều."}, {"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>の<ruby>自<rt>し</rt></ruby><ruby>然<rt>ぜん</rt></ruby><ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>が<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>の<ruby>範<rt>はん</rt></ruby><ruby>囲<rt>い</rt></ruby><ruby>内<rt>ない</rt></ruby>にないときには，<ruby>粒<rt>りゅう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>調<rt>ちょう</rt></ruby><ruby>整<rt>せい</rt></ruby>が<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>である。", "vi": "Khi độ ẩm tự nhiên của vật liệu đắp nằm ngoài phạm vi độ ẩm thi công thì cần điều chỉnh cấp phối hạt."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả phù hợp.
(3) Đúng: vật liệu đắp phải được san rải thành từng lớp nằm ngang, chiều dày đều và đầm nén đồng đều để nền đắp chặt đều, tránh lún lệch.
(1) Sai: với lớp nền đường (路床), chiều dày hoàn thiện mỗi lớp sau đầm thông thường là 20 cm trở xuống (không phải 30 cm).
(2) Sai: với thân nền đắp (路体), chiều dày hoàn thiện mỗi lớp sau đầm thông thường là 30 cm trở xuống (không phải 50 cm).
(4) Sai: khi độ ẩm tự nhiên nằm ngoài phạm vi độ ẩm thi công thì phải điều chỉnh độ ẩm (含水比調整): phơi khô, xới đất cho bay hơi (ばっ気乾燥) khi quá ướt, hoặc tưới nước (散水) khi quá khô — không phải điều chỉnh cấp phối hạt.
Từ vựng:
• 盛土 (もりど): Nền đắp
• 路床 (ろしょう): Lớp nền đường (lớp đất ngay dưới kết cấu mặt đường, dày khoảng 1 m)
• 路体 (ろたい): Thân nền đắp (phần nằm dưới lớp nền đường)
• 敷き均し (しきならし): San rải
• 含水比 (がんすいひ): Độ ẩm',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 8);

-- No.9
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 9, '土木一般',
  '<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>における<ruby>改<rt>かい</rt></ruby><ruby>良<rt>りょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về các phương pháp cải tạo nền đất yếu, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>表<rt>ひょう</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>には，<ruby>表<rt>ひょう</rt></ruby><ruby>層<rt>そう</rt></ruby>に<ruby>石<rt>せっ</rt></ruby><ruby>灰<rt>かい</rt></ruby>やセメントを<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby>するサンドマット<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>がある。", "vi": "Trong nhóm phương pháp xử lý lớp mặt có phương pháp đệm cát (sand mat) là trộn vôi hoặc xi măng vào lớp đất mặt."}, {"ja": "<ruby>置<rt>ち</rt></ruby><ruby>換<rt>かん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>には，<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>を<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>して<ruby>良<rt>りょう</rt></ruby><ruby>質<rt>しつ</rt></ruby>な<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>と<ruby>置<rt>お</rt></ruby>き<ruby>換<rt>か</rt></ruby>える<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>置<rt>ち</rt></ruby><ruby>換<rt>かん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>がある。", "vi": "Trong nhóm phương pháp thay thế có phương pháp đào thay thế: đào bỏ đất yếu rồi thay bằng vật liệu tốt."}, {"ja": "<ruby>脱<rt>だっ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>には，<ruby>水<rt>すい</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>ポンプ<ruby>等<rt>とう</rt></ruby>で<ruby>排<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby>するディープウェル<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>がある。", "vi": "Trong nhóm phương pháp thoát nước có phương pháp giếng sâu (deep well): bơm hút nước bằng bơm chìm…"}, {"ja": "<ruby>固<rt>こ</rt></ruby><ruby>結<rt>けつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>には，<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>材<rt>ざい</rt></ruby>と<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby><ruby>土<rt>ど</rt></ruby>を<ruby>地<rt>ち</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>で<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby>する<ruby>深<rt>しん</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>がある。", "vi": "Trong nhóm phương pháp gia cố (đông kết) có phương pháp trộn sâu: trộn chất ổn định với đất yếu ngay trong lòng đất."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG phù hợp.
(1) Sai: phương pháp đệm cát (サンドマット工法) là rải một lớp cát dày khoảng 0,5–1,2 m lên mặt nền yếu để làm lớp thoát nước phía trên và đảm bảo cho máy thi công di chuyển. Còn trộn vôi hoặc xi măng vào lớp đất mặt là phương pháp trộn gia cố lớp mặt (表層混合処理工法).
(2) Đúng: đào thay thế (掘削置換工法) là đào bỏ lớp đất yếu và thay bằng vật liệu có chất lượng tốt.
(3) Đúng: giếng sâu (ディープウェル工法) dùng bơm chìm hút nước trong giếng để hạ mực nước ngầm, làm tăng ứng suất hữu hiệu, giúp nền cố kết.
(4) Đúng: phương pháp trộn sâu (深層混合処理工法) trộn chất ổn định (xi măng, vôi) với đất yếu trong lòng đất để tạo cọc/khối đất gia cố.
Từ vựng:
• 軟弱地盤 (なんじゃくじばん): Nền đất yếu
• 表層処理工法 (ひょうそうしょりこうほう): Phương pháp xử lý lớp mặt
• 置換工法 (ちかんこうほう): Phương pháp thay thế
• 脱水工法 (だっすいこうほう): Phương pháp thoát nước
• 固結工法 (こけつこうほう): Phương pháp gia cố (đông kết)',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 9);

-- No.10
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 10, '土木一般',
  'コンクリートに<ruby>用<rt>もち</rt></ruby>いられる<ruby>混<rt>こん</rt></ruby><ruby>和<rt>わ</rt></ruby><ruby>剤<rt>ざい</rt></ruby>のうち，コンクリート<ruby>中<rt>ちゅう</rt></ruby>に<ruby>多<rt>た</rt></ruby><ruby>数<rt>すう</rt></ruby>の<ruby>微<rt>び</rt></ruby><ruby>細<rt>さい</rt></ruby>な<ruby>独<rt>どく</rt></ruby><ruby>立<rt>りつ</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>泡<rt>ほう</rt></ruby>を<ruby>均<rt>きん</rt></ruby><ruby>等<rt>とう</rt></ruby>に<ruby>生<rt>しょう</rt></ruby>じさせる<ruby>混<rt>こん</rt></ruby><ruby>和<rt>わ</rt></ruby><ruby>剤<rt>ざい</rt></ruby>として，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các phụ gia dùng cho bê tông, phụ gia nào tạo ra đồng đều một lượng lớn bọt khí nhỏ, độc lập trong bê tông?',
  '[{"ja": "<ruby>減<rt>げん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>剤<rt>ざい</rt></ruby>", "vi": "Phụ gia giảm nước"}, {"ja": "<ruby>収<rt>しゅう</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>低<rt>てい</rt></ruby><ruby>減<rt>げん</rt></ruby><ruby>剤<rt>ざい</rt></ruby>", "vi": "Phụ gia giảm co ngót"}, {"ja": "AE <ruby>剤<rt>ざい</rt></ruby>", "vi": "Phụ gia cuốn khí (AE)"}, {"ja": "<ruby>流<rt>りゅう</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>剤<rt>ざい</rt></ruby>", "vi": "Phụ gia siêu dẻo hoá lỏng (phụ gia tăng độ chảy)"}]'::jsonb,
  2,
  'Đáp án (3) là phù hợp.
(3) Đúng: phụ gia cuốn khí (AE剤) tạo ra đồng đều vô số bọt khí nhỏ, độc lập (エントレインドエア). Các bọt khí này như những viên bi nhỏ giúp tăng tính công tác (ワーカビリティー) và tăng mạnh khả năng chống đóng băng – tan băng (凍結融解抵抗性).
(1) Sai: phụ gia giảm nước (減水剤) làm phân tán hạt xi măng nên giảm được lượng nước trộn với cùng độ sụt; nó không phải là chất tạo bọt khí.
(2) Sai: phụ gia giảm co ngót (収縮低減剤) giảm sức căng bề mặt của nước trong lỗ rỗng để giảm co ngót khô, hạn chế nứt.
(4) Sai: phụ gia tăng độ chảy (流動化剤) được thêm vào bê tông đã trộn để tăng độ chảy (tăng độ sụt) tạm thời.
Từ vựng:
• 混和剤 (こんわざい): Phụ gia (hoá học)
• 気泡 (きほう): Bọt khí
• 減水剤 (げんすいざい): Phụ gia giảm nước
• 収縮 (しゅうしゅく): Co ngót
• 流動化剤 (りゅうどうかざい): Phụ gia tăng độ chảy',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 10);

-- No.11
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 11, '土木一般',
  'コンクリートの<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>みに<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về công tác đổ bê tông, mô tả nào phù hợp?',
  '[{"ja": "<ruby>打<rt>う</rt></ruby>ち<ruby>込<rt>こ</rt></ruby>んだコンクリートは<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>内<rt>ない</rt></ruby>で<ruby>横<rt>よこ</rt></ruby><ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby>させる。", "vi": "Bê tông đã đổ vào được dịch chuyển ngang bên trong ván khuôn."}, {"ja": "<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>み<ruby>前<rt>まえ</rt></ruby>には，<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>や<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby>の<ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>，<ruby>清<rt>せい</rt></ruby><ruby>掃<rt>そう</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>態<rt>たい</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>する。", "vi": "Trước khi đổ, kiểm tra việc bố trí cốt thép, ván khuôn và tình trạng vệ sinh…"}, {"ja": "<ruby>圧<rt>あっ</rt></ruby><ruby>送<rt>そう</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>吐<rt>と</rt></ruby><ruby>出<rt>しゅつ</rt></ruby><ruby>口<rt>こう</rt></ruby>とコンクリートの<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>み<ruby>面<rt>めん</rt></ruby>までの<ruby>高<rt>たか</rt></ruby>さは2.0 m <ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>とする。", "vi": "Chiều cao từ miệng xả của ống bơm… đến bề mặt đổ bê tông là 2,0 m trở xuống."}, {"ja": "2 <ruby>層<rt>そう</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>に<ruby>分<rt>わ</rt></ruby>けて<ruby>打<rt>う</rt></ruby>ち<ruby>込<rt>こ</rt></ruby>む<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，1 <ruby>層<rt>そう</rt></ruby>あたりの<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>み<ruby>高<rt>たか</rt></ruby>さは1.0 m <ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>とする。", "vi": "Khi đổ chia thành 2 lớp trở lên, chiều cao đổ mỗi lớp là 1,0 m trở xuống."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả phù hợp.
(2) Đúng: trước khi đổ phải kiểm tra vị trí, khoảng cách cốt thép, ván khuôn có đúng bản vẽ không và trong ván khuôn có sạch (không có rác, nước đọng…) không.
(1) Sai: không được dùng đầm dùi… để dịch chuyển ngang bê tông trong ván khuôn vì sẽ gây phân tầng (材料分離). Phải đổ gần vị trí cuối cùng.
(3) Sai: chiều cao rơi từ miệng xả của ống bơm, máng, phễu đến bề mặt đổ tiêu chuẩn là 1,5 m trở xuống để tránh phân tầng.
(4) Sai: khi đổ theo lớp, chiều dày mỗi lớp tiêu chuẩn là 40–50 cm trở xuống (để đầm dùi đầm kỹ được), không phải 1,0 m.
Từ vựng:
• 打込み (うちこみ): Đổ bê tông
• 型枠 (かたわく): Ván khuôn
• 鉄筋 (てっきん): Cốt thép
• 吐出口 (はきだしぐち): Miệng xả
• 材料分離 (ざいりょうぶんり): Phân tầng vật liệu',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 11);

-- No.12
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 12, '土木一般',
  '<ruby>各<rt>かく</rt></ruby><ruby>種<rt>しゅ</rt></ruby>のコンクリートに<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về các loại bê tông, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "マスコンクリートでは，セメントの<ruby>水<rt>すい</rt></ruby><ruby>和<rt>わ</rt></ruby><ruby>熱<rt>ねつ</rt></ruby>による<ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby>に<ruby>伴<rt>ともな</rt></ruby>うひび<ruby>割<rt>わ</rt></ruby>れに<ruby>対<rt>たい</rt></ruby>する<ruby>注<rt>ちゅう</rt></ruby><ruby>意<rt>い</rt></ruby>が<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>である。", "vi": "Với bê tông khối lớn, cần chú ý vết nứt do ứng suất nén sinh ra bởi nhiệt thuỷ hoá của xi măng."}, {"ja": "<ruby>膨<rt>ぼう</rt></ruby><ruby>張<rt>ちょう</rt></ruby>コンクリートは，<ruby>膨<rt>ぼう</rt></ruby><ruby>張<rt>ちょう</rt></ruby>の<ruby>効<rt>こう</rt></ruby><ruby>果<rt>か</rt></ruby>によって<ruby>体<rt>たい</rt></ruby><ruby>積<rt>せき</rt></ruby><ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>によるひび<ruby>割<rt>わ</rt></ruby>れの<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby>や<ruby>拡<rt>かく</rt></ruby><ruby>大<rt>だい</rt></ruby>を<ruby>防<rt>ふせ</rt></ruby>ぐものである。", "vi": "Bê tông nở là loại nhờ hiệu quả giãn nở để ngăn phát sinh và mở rộng vết nứt do thay đổi thể tích."}, {"ja": "<ruby>寒<rt>かん</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>コンクリートとしての<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>日<rt>にち</rt></ruby><ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>温<rt>おん</rt></ruby>が4℃<ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>になると<ruby>想<rt>そう</rt></ruby><ruby>定<rt>てい</rt></ruby>されるときに<ruby>行<rt>おこな</rt></ruby>うものである。", "vi": "Thi công bê tông mùa lạnh được áp dụng khi dự kiến nhiệt độ không khí trung bình ngày từ 4℃ trở xuống."}, {"ja": "<ruby>流<rt>りゅう</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>化<rt>か</rt></ruby>コンクリートは，あらかじめ<ruby>練<rt>ね</rt></ruby>り<ruby>混<rt>ま</rt></ruby>ぜられたフレッシュコンクリートに<ruby>流<rt>りゅう</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>剤<rt>ざい</rt></ruby>を<ruby>添<rt>てん</rt></ruby><ruby>加<rt>か</rt></ruby>し，<ruby>流<rt>りゅう</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>増<rt>ぞう</rt></ruby><ruby>大<rt>だい</rt></ruby>させたものであり，そのスランプは<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として18 cm <ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>とする。", "vi": "Bê tông tăng độ chảy là bê tông tươi đã trộn sẵn được thêm phụ gia tăng độ chảy để tăng tính chảy; độ sụt về nguyên tắc từ 18 cm trở xuống."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG phù hợp.
(1) Sai: ở bê tông khối lớn (マスコンクリート), nhiệt thuỷ hoá làm phần trong nóng hơn bề mặt; chênh lệch nhiệt độ và sự co lại khi nguội bị kiềm chế sinh ra ứng suất KÉO (引張応力) — đây là nguyên nhân gây nứt nhiệt (温度ひび割れ). Bê tông chịu nén tốt nên ứng suất nén không gây nứt.
(2) Đúng: bê tông nở dùng chất nở (膨張材) để bù co ngót, ngăn nứt do thay đổi thể tích.
(3) Đúng: khi nhiệt độ trung bình ngày dự kiến từ 4℃ trở xuống thì phải thi công theo chế độ bê tông mùa lạnh (寒中コンクリート) để tránh bê tông bị đóng băng sớm.
(4) Đúng: bê tông tăng độ chảy (流動化コンクリート) có độ sụt sau khi tăng độ chảy về nguyên tắc từ 18 cm trở xuống.
Từ vựng:
• マスコンクリート: Bê tông khối lớn
• 水和熱 (すいわねつ): Nhiệt thuỷ hoá
• 圧縮応力 (あっしゅくおうりょく): Ứng suất nén
• 膨張 (ぼうちょう): Giãn nở
• 寒中コンクリート (かんちゅう): Bê tông mùa lạnh',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 12);

-- No.13
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 13, '土木一般',
  'コンクリートの<ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về bảo dưỡng bê tông, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>は，<ruby>有<rt>ゆう</rt></ruby><ruby>害<rt>がい</rt></ruby>な<ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby>や<ruby>変<rt>へん</rt></ruby><ruby>形<rt>けい</rt></ruby>を<ruby>加<rt>くわ</rt></ruby>えないようコンクリートを<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>する。", "vi": "Trong thời gian bảo dưỡng, bảo vệ bê tông để không chịu ứng suất hay biến dạng có hại."}, {"ja": "<ruby>湿<rt>しつ</rt></ruby><ruby>潤<rt>じゅん</rt></ruby><ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby>の<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>日<rt>にっ</rt></ruby><ruby>数<rt>すう</rt></ruby>は，<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby>セメントに<ruby>比<rt>くら</rt></ruby>べて<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>ポルトランドセメントの<ruby>方<rt>ほう</rt></ruby>が<ruby>長<rt>なが</rt></ruby>い。", "vi": "Số ngày tiêu chuẩn bảo dưỡng ẩm của xi măng Portland thường dài hơn so với xi măng hỗn hợp."}, {"ja": "コンクリートの<ruby>水<rt>すい</rt></ruby><ruby>和<rt>わ</rt></ruby><ruby>反<rt>はん</rt></ruby><ruby>応<rt>のう</rt></ruby>を<ruby>十<rt>じゅう</rt></ruby><ruby>分<rt>ぶん</rt></ruby>に<ruby>進<rt>しん</rt></ruby><ruby>行<rt>こう</rt></ruby>させるよう，<ruby>湿<rt>しつ</rt></ruby><ruby>潤<rt>じゅん</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>態<rt>たい</rt></ruby>に<ruby>保<rt>たも</rt></ruby>つ。", "vi": "Giữ bê tông ở trạng thái ẩm để phản ứng thuỷ hoá diễn ra đầy đủ."}, {"ja": "コンクリートを<ruby>湿<rt>しつ</rt></ruby><ruby>潤<rt>じゅん</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>態<rt>たい</rt></ruby>に<ruby>保<rt>たも</rt></ruby>つためには，<ruby>散<rt>さん</rt></ruby><ruby>水<rt>すい</rt></ruby>や<ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby>マット<ruby>等<rt>とう</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Để giữ bê tông ở trạng thái ẩm, dùng biện pháp tưới nước, phủ thảm bảo dưỡng…"}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: xi măng hỗn hợp (混合セメント: xi măng xỉ lò cao, xi măng tro bay loại B) phát triển cường độ chậm hơn nên cần bảo dưỡng ẩm LÂU HƠN. Thời gian tiêu chuẩn (nhiệt độ trung bình ngày từ 15℃): xi măng Portland thường 5 ngày, xi măng hỗn hợp loại B 7 ngày, xi măng đông kết nhanh 3 ngày. Mô tả đã nói ngược.
(1) Đúng: trong thời gian bảo dưỡng phải tránh rung động, va đập, chất tải… gây ứng suất, biến dạng có hại.
(3) Đúng: bảo dưỡng ẩm giữ nước cho phản ứng thuỷ hoá của xi măng diễn ra đầy đủ, bê tông đạt cường độ và độ bền.
(4) Đúng: các biện pháp giữ ẩm gồm tưới nước, phủ thảm bảo dưỡng, bao tải ướt, ngâm nước, phun hợp chất bảo dưỡng.
Từ vựng:
• 養生 (ようじょう): Bảo dưỡng
• 湿潤養生 (しつじゅんようじょう): Bảo dưỡng ẩm
• 混合セメント: Xi măng hỗn hợp
• 普通ポルトランドセメント: Xi măng Portland thường
• 散水 (さんすい): Tưới nước',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 13);

-- No.14
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 14, '土木一般',
  '<ruby>既<rt>き</rt></ruby><ruby>製<rt>せい</rt></ruby><ruby>杭<rt>ぐい</rt></ruby>の<ruby>中<rt>なか</rt></ruby><ruby>掘<rt>ぼ</rt></ruby>り<ruby>杭<rt>ぐい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về phương pháp thi công cọc đúc sẵn bằng cách khoan trong lòng cọc (中掘り杭工法), mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>既<rt>き</rt></ruby><ruby>製<rt>せい</rt></ruby><ruby>杭<rt>ぐい</rt></ruby>の<ruby>中<rt>なか</rt></ruby>をアースオーガで<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>しながら<ruby>杭<rt>くい</rt></ruby>を<ruby>貫<rt>かん</rt></ruby><ruby>入<rt>にゅう</rt></ruby>する。", "vi": "Vừa dùng mũi khoan xoắn (earth auger) khoan đất bên trong lòng cọc đúc sẵn vừa hạ cọc xuống."}, {"ja": "<ruby>先<rt>せん</rt></ruby><ruby>端<rt>たん</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>には，<ruby>最<rt>さい</rt></ruby><ruby>終<rt>しゅう</rt></ruby><ruby>打<rt>だ</rt></ruby><ruby>撃<rt>げき</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>とセメントミルク<ruby>噴<rt>ふん</rt></ruby><ruby>出<rt>しゅつ</rt></ruby><ruby>攪<rt>かく</rt></ruby><ruby>拌<rt>はん</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>がある。", "vi": "Phương pháp xử lý mũi cọc có: phương thức đóng lần cuối và phương thức phun trộn vữa xi măng."}, {"ja": "<ruby>打<rt>だ</rt></ruby><ruby>撃<rt>げき</rt></ruby>・<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>による<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>比<rt>くら</rt></ruby>べると，<ruby>大<rt>おお</rt></ruby>きな<ruby>支<rt>し</rt></ruby><ruby>持<rt>じ</rt></ruby><ruby>力<rt>りょく</rt></ruby>が<ruby>得<rt>え</rt></ruby>られる。", "vi": "So với phương pháp đóng, rung thì đạt được sức chịu tải lớn hơn."}, {"ja": "<ruby>打<rt>だ</rt></ruby><ruby>撃<rt>げき</rt></ruby>・<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>による<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>比<rt>くら</rt></ruby>べると，<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>時<rt>じ</rt></ruby>の<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>や<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>が<ruby>小<rt>ちい</rt></ruby>さい。", "vi": "So với phương pháp đóng, rung thì tiếng ồn và rung động khi thi công nhỏ hơn."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả KHÔNG phù hợp.
(3) Sai: khi khoan trong lòng cọc, đất xung quanh và dưới mũi cọc bị xáo trộn, lỏng ra nên sức chịu tải thường NHỎ HƠN so với cọc đóng (đóng búa, rung) vốn nén chặt đất xung quanh. Vì vậy cần xử lý mũi cọc để đảm bảo sức chịu tải.
(1) Đúng: đây chính là nguyên lý của phương pháp 中掘り — khoan đất trong lòng cọc rỗng (cọc ống thép, cọc bê tông ly tâm) bằng mũi khoan xoắn, vừa lấy đất ra vừa hạ cọc.
(2) Đúng: xử lý mũi cọc gồm: đóng búa lần cuối (最終打撃方式), phun trộn vữa xi măng (セメントミルク噴出攪拌方式), đổ bê tông mũi cọc.
(4) Đúng: vì không đóng búa nên tiếng ồn và rung động nhỏ, phù hợp khu đô thị.
Từ vựng:
• 既製杭 (きせいぐい): Cọc đúc sẵn
• 中掘り (なかぼり): Khoan trong lòng cọc
• 貫入 (かんにゅう): Xuyên, hạ cọc
• 支持力 (しじりょく): Sức chịu tải
• 騒音 (そうおん)・振動 (しんどう): Tiếng ồn, rung động',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 14);

-- No.15
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 15, '土木一般',
  '<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby><ruby>打<rt>う</rt></ruby>ち<ruby>杭<rt>ぐい</rt></ruby>の「<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>名<rt>めい</rt></ruby>」と「<ruby>孔<rt>こう</rt></ruby><ruby>壁<rt>へき</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>の<ruby>主<rt>おも</rt></ruby>な<ruby>資<rt>し</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>材<rt>ざい</rt></ruby>」に<ruby>関<rt>かん</rt></ruby>する<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。
［<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>名<rt>めい</rt></ruby>］［<ruby>孔<rt>こう</rt></ruby><ruby>壁<rt>へき</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>の<ruby>主<rt>おも</rt></ruby>な<ruby>資<rt>し</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>材<rt>ざい</rt></ruby>］',
  'Trong các tổ hợp giữa "tên phương pháp" và "vật tư/thiết bị chính bảo vệ thành hố" của cọc khoan nhồi, tổ hợp nào phù hợp?
[Tên phương pháp] [Vật tư bảo vệ thành hố chính]',
  '[{"ja": "アースドリル<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　…　スタンドパイプ", "vi": "Phương pháp khoan gầu (earth drill) … Ống đứng (stand pipe)"}, {"ja": "<ruby>深<rt>しん</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　…　<ruby>土<rt>ど</rt></ruby><ruby>留<rt>ど</rt></ruby>め<ruby>材<rt>ざい</rt></ruby>（ライナープレート）", "vi": "Phương pháp đào giếng sâu thủ công (深礎) … Vật liệu chắn đất (tấm liner plate)"}, {"ja": "オールケーシング<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　…　<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>液<rt>えき</rt></ruby>（ベントナイト<ruby>水<rt>すい</rt></ruby>）", "vi": "Phương pháp ống vách toàn phần (all casing) … Dung dịch ổn định (nước bentonite)"}, {"ja": "リバースサーキュレーション<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　…　ケーシングチューブ", "vi": "Phương pháp tuần hoàn ngược (reverse circulation) … Ống vách (casing tube)"}]'::jsonb,
  1,
  'Đáp án (2) là tổ hợp phù hợp.
(2) Đúng: phương pháp 深礎 đào bằng thủ công/máy nhỏ, vừa đào vừa lắp tấm thép lượn sóng hình vòng (ライナープレート) để giữ thành hố.
(1) Sai: khoan gầu (アースドリル工法) giữ thành hố bằng ống vách ngắn ở miệng hố (表層ケーシング) và dung dịch ổn định (bentonite).
(3) Sai: ống vách toàn phần (オールケーシング工法) giữ thành hố bằng ống vách (ケーシングチューブ) suốt chiều sâu hố.
(4) Sai: tuần hoàn ngược (リバースサーキュレーション工法) giữ thành hố bằng ống đứng (スタンドパイプ) ở miệng hố và áp lực nước tĩnh (cột nước trong hố cao hơn mực nước ngầm ≥ 2 m).
Từ vựng:
• 場所打ち杭 (ばしょうちぐい): Cọc khoan nhồi
• 孔壁 (こうへき): Thành hố khoan
• 安定液 (あんていえき): Dung dịch ổn định (bentonite)
• 土留め (どどめ): Chắn đất
• ケーシング: Ống vách',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 15);

-- No.16
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 16, '土木一般',
  '<ruby>土<rt>ど</rt></ruby><ruby>留<rt>ど</rt></ruby>め<ruby>壁<rt>へき</rt></ruby>の「<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>」と「<ruby>特<rt>とく</rt></ruby><ruby>徴<rt>ちょう</rt></ruby>」に<ruby>関<rt>かん</rt></ruby>する<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。
［<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>］［<ruby>特<rt>とく</rt></ruby><ruby>徴<rt>ちょう</rt></ruby>］',
  'Trong các tổ hợp giữa "loại" và "đặc điểm" của tường chắn đất (hố đào), tổ hợp nào phù hợp?
[Loại] [Đặc điểm]',
  '[{"ja": "<ruby>柱<rt>ちゅう</rt></ruby><ruby>列<rt>れつ</rt></ruby><ruby>杭<rt>ぐい</rt></ruby>　…　<ruby>剛<rt>ごう</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きく，<ruby>深<rt>ふか</rt></ruby>い<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>に<ruby>適<rt>てき</rt></ruby>する。", "vi": "Tường cọc hàng (cọc xi măng đất liên tiếp) … Độ cứng lớn, thích hợp cho hố đào sâu."}, {"ja": "<ruby>連<rt>れん</rt></ruby><ruby>続<rt>ぞく</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>中<rt>ちゅう</rt></ruby><ruby>壁<rt>へき</rt></ruby>　…　あらゆる<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>に<ruby>適<rt>てき</rt></ruby><ruby>用<rt>よう</rt></ruby>でき，<ruby>他<rt>た</rt></ruby>に<ruby>比<rt>くら</rt></ruby>べ<ruby>経<rt>けい</rt></ruby><ruby>済<rt>ざい</rt></ruby><ruby>的<rt>てき</rt></ruby>である。", "vi": "Tường trong đất liên tục (tường barrette) … Áp dụng được cho mọi loại nền, kinh tế hơn các loại khác."}, {"ja": "<ruby>鋼<rt>こう</rt></ruby><ruby>矢<rt>や</rt></ruby><ruby>板<rt>いた</rt></ruby>　…　<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>時<rt>じ</rt></ruby>のたわみ<ruby>性<rt>せい</rt></ruby>が<ruby>小<rt>ちい</rt></ruby>さく，<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>が<ruby>容<rt>よう</rt></ruby><ruby>易<rt>い</rt></ruby>である。", "vi": "Cừ thép (cừ Larsen) … Độ võng khi đào nhỏ, thi công dễ."}, {"ja": "<ruby>親<rt>おや</rt></ruby><ruby>杭<rt>ぐい</rt></ruby>・<ruby>横<rt>よこ</rt></ruby><ruby>矢<rt>や</rt></ruby><ruby>板<rt>いた</rt></ruby>　…　<ruby>遮<rt>しゃ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>高<rt>たか</rt></ruby>く，<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>位<rt>い</rt></ruby>の<ruby>高<rt>たか</rt></ruby>い<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>に<ruby>適<rt>てき</rt></ruby>する。", "vi": "Cọc chống và ván ngang (H-beam + ván gỗ) … Tính ngăn nước cao, thích hợp cho nền có mực nước ngầm cao."}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp phù hợp.
(1) Đúng: tường cọc hàng (柱列杭, vd. tường cọc xi măng đất trộn tại chỗ có lõi thép H) có độ cứng lớn, ngăn nước tốt, dùng được cho hố đào sâu.
(2) Sai: tường trong đất liên tục (連続地中壁) có độ cứng và tính ngăn nước rất cao, áp dụng cho nhiều loại nền và hố rất sâu, nhưng chi phí CAO — không kinh tế hơn các loại khác.
(3) Sai: cừ thép (鋼矢板) có tính ngăn nước tốt, thi công tương đối dễ nhưng độ cứng nhỏ nên độ võng khi đào LỚN.
(4) Sai: cọc chống + ván ngang (親杭・横矢板) có khe hở giữa các tấm ván nên KHÔNG có tính ngăn nước, không thích hợp cho nền có mực nước ngầm cao (dễ trôi đất, cát).
Từ vựng:
• 土留め壁 (どどめかべ): Tường chắn đất
• 剛性 (ごうせい): Độ cứng
• 鋼矢板 (こうやいた): Cừ thép
• たわみ: Độ võng
• 遮水性 (しゃすいせい): Tính ngăn nước',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 16);

-- No.17
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 17, '専門土木',
  '<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về vật liệu thép, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>度<rt>ど</rt></ruby>が<ruby>弾<rt>だん</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>度<rt>ど</rt></ruby>に<ruby>達<rt>たっ</rt></ruby>するまでは<ruby>塑<rt>そ</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>示<rt>しめ</rt></ruby>し，それを<ruby>超<rt>こ</rt></ruby>えると<ruby>弾<rt>だん</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>示<rt>しめ</rt></ruby>す。", "vi": "Cho đến khi ứng suất đạt giới hạn đàn hồi thì thép thể hiện tính dẻo, vượt quá giới hạn đó thì thể hiện tính đàn hồi."}, {"ja": "<ruby>塑<rt>そ</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>領<rt>りょう</rt></ruby><ruby>域<rt>いき</rt></ruby>で<ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>度<rt>ど</rt></ruby>をゼロに<ruby>戻<rt>もど</rt></ruby>しても，ひずみはゼロとはならない<ruby>永<rt>えい</rt></ruby><ruby>久<rt>きゅう</rt></ruby>ひずみが<ruby>残<rt>のこ</rt></ruby>る。", "vi": "Trong vùng dẻo, dù đưa ứng suất về 0 thì biến dạng cũng không về 0 mà còn lại biến dạng dư (vĩnh cửu)."}, {"ja": "<ruby>強<rt>つよ</rt></ruby>さや<ruby>靭<rt>じん</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>長<rt>ちょう</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>にわたり<ruby>維<rt>い</rt></ruby><ruby>持<rt>じ</rt></ruby>するための<ruby>耐<rt>たい</rt></ruby><ruby>久<rt>きゅう</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>求<rt>もと</rt></ruby>められる。", "vi": "Thép cần có độ bền lâu để duy trì cường độ, độ dai… trong thời gian dài."}, {"ja": "<ruby>疲<rt>ひ</rt></ruby><ruby>労<rt>ろう</rt></ruby>の<ruby>激<rt>はげ</rt></ruby>しい<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>では，<ruby>急<rt>きゅう</rt></ruby><ruby>激<rt>げき</rt></ruby>な<ruby>破<rt>は</rt></ruby><ruby>壊<rt>かい</rt></ruby>が<ruby>生<rt>しょう</rt></ruby>じることがある。", "vi": "Thép bị mỏi nặng có thể bị phá hoại đột ngột."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG phù hợp.
(1) Sai: nói ngược. Khi ứng suất còn dưới giới hạn đàn hồi (弾性限度), thép thể hiện tính ĐÀN HỒI (bỏ tải thì trở về hình dạng ban đầu, ứng suất tỉ lệ với biến dạng theo định luật Hooke). Khi vượt quá giới hạn đó thì thép thể hiện tính DẺO (塑性).
(2) Đúng: trong vùng dẻo, khi dỡ tải về 0 vẫn còn lại biến dạng dư (永久ひずみ).
(3) Đúng: thép kết cấu cần độ bền lâu (chống gỉ, chống mỏi…) để giữ cường độ và độ dai (靭性) trong suốt tuổi thọ công trình.
(4) Đúng: dưới tải trọng lặp, thép có thể nứt mỏi (疲労亀裂) và bị phá hoại đột ngột dù ứng suất nhỏ hơn cường độ chảy.
Từ vựng:
• 鋼材 (こうざい): Vật liệu thép
• 応力度 (おうりょくど): Ứng suất
• 弾性 (だんせい): Tính đàn hồi
• 塑性 (そせい): Tính dẻo
• ひずみ: Biến dạng
• 疲労 (ひろう): Mỏi',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 17);

-- No.18
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 18, '専門土木',
  '<ruby>鋼<rt>こう</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>橋<rt>きょう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いる<ruby>高<rt>こう</rt></ruby><ruby>力<rt>りょく</rt></ruby>ボルトに<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về bu lông cường độ cao dùng cho cầu thép đường bộ, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>高<rt>こう</rt></ruby><ruby>力<rt>りょく</rt></ruby>ボルトの<ruby>長<rt>なが</rt></ruby>さは，<ruby>部<rt>ぶ</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>十<rt>じゅう</rt></ruby><ruby>分<rt>ぶん</rt></ruby>に<ruby>締<rt>し</rt></ruby>め<ruby>付<rt>つ</rt></ruby>けられるものとしなければならない。", "vi": "Chiều dài bu lông cường độ cao phải đủ để siết chặt được các cấu kiện."}, {"ja": "<ruby>高<rt>こう</rt></ruby><ruby>力<rt>りょく</rt></ruby>ボルトの<ruby>締<rt>しめ</rt></ruby><ruby>付<rt>つ</rt></ruby>けは，<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby>ボルト<ruby>軸<rt>じく</rt></ruby><ruby>力<rt>りょく</rt></ruby>が<ruby>得<rt>え</rt></ruby>られるように<ruby>締<rt>し</rt></ruby>め<ruby>付<rt>つ</rt></ruby>けなければならない。", "vi": "Phải siết bu lông cường độ cao sao cho đạt được lực dọc trục bu lông thiết kế."}, {"ja": "トルク<ruby>法<rt>ほう</rt></ruby>による<ruby>高<rt>こう</rt></ruby><ruby>力<rt>りょく</rt></ruby>ボルトの<ruby>締<rt>しめ</rt></ruby><ruby>付<rt>つ</rt></ruby>け<ruby>検<rt>けん</rt></ruby><ruby>査<rt>さ</rt></ruby>は，トルク<ruby>係<rt>けい</rt></ruby><ruby>数<rt>すう</rt></ruby><ruby>値<rt>ち</rt></ruby>が<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>する<ruby>数<rt>すう</rt></ruby><ruby>日<rt>じつ</rt></ruby><ruby>後<rt>ご</rt></ruby>に<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Kiểm tra siết bu lông theo phương pháp mô men xoắn được thực hiện sau vài ngày, khi giá trị hệ số mô men xoắn đã ổn định."}, {"ja": "<ruby>回<rt>かい</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>法<rt>ほう</rt></ruby>による<ruby>締<rt>しめ</rt></ruby><ruby>付<rt>つ</rt></ruby>け<ruby>検<rt>けん</rt></ruby><ruby>査<rt>さ</rt></ruby>は，マーキングの<ruby>回<rt>かい</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>角<rt>かく</rt></ruby>が<ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>範<rt>はん</rt></ruby><ruby>囲<rt>い</rt></ruby><ruby>内<rt>ない</rt></ruby>であることを<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>する。", "vi": "Kiểm tra siết theo phương pháp góc xoay: xác nhận góc xoay của vạch đánh dấu nằm trong phạm vi quy định."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả KHÔNG phù hợp.
(3) Sai: hệ số mô men xoắn (トルク係数値) thay đổi theo thời gian (dầu bôi trơn khô, gỉ…), nên kiểm tra theo phương pháp mô men xoắn (トルク法) phải thực hiện NGAY sau khi siết (締付け後速やかに), không để vài ngày.
(1) Đúng: bu lông phải đủ dài để sau khi siết đai ốc, phần ren nhô ra ngoài đai ốc đủ quy định.
(2) Đúng: siết để đạt lực dọc trục thiết kế (thường siết với lực lớn hơn khoảng 10%) thì mối nối ma sát mới làm việc đúng.
(4) Đúng: phương pháp góc xoay (回転法) kiểm tra bằng mắt góc xoay của vạch đánh dấu (マーキング) trên bu lông, đai ốc, bản nối.
Từ vựng:
• 高力ボルト (こうりょくボルト): Bu lông cường độ cao
• 軸力 (じくりょく): Lực dọc trục
• トルク法: Phương pháp mô men xoắn
• 回転法 (かいてんほう): Phương pháp góc xoay
• 締付け (しめつけ): Siết chặt',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 18);

-- No.19
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 19, '専門土木',
  'コンクリート<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>耐<rt>たい</rt></ruby><ruby>久<rt>きゅう</rt></ruby><ruby>性<rt>せい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về độ bền lâu của kết cấu bê tông, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "コンクリートの<ruby>凍<rt>とう</rt></ruby><ruby>害<rt>がい</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>として，AE <ruby>剤<rt>ざい</rt></ruby><ruby>若<rt>も</rt></ruby>しくはAE <ruby>減<rt>げん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>剤<rt>ざい</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Biện pháp chống hư hại do đóng băng: dùng phụ gia cuốn khí AE hoặc phụ gia giảm nước cuốn khí AE."}, {"ja": "アルカリシリカ<ruby>反<rt>はん</rt></ruby><ruby>応<rt>のう</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>として，<ruby>通<rt>つう</rt></ruby><ruby>常<rt>じょう</rt></ruby>の<ruby>早<rt>そう</rt></ruby><ruby>強<rt>きょう</rt></ruby>ポルトランドセメントを<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Biện pháp chống phản ứng kiềm – silic: dùng xi măng Portland đông kết nhanh thông thường."}, {"ja": "コンクリートの<ruby>中<rt>ちゅう</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>化<rt>か</rt></ruby>が<ruby>進<rt>しん</rt></ruby><ruby>行<rt>こう</rt></ruby>すると，<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>が<ruby>腐<rt>ふ</rt></ruby><ruby>食<rt>しょく</rt></ruby>しやすくなる。", "vi": "Khi bê tông bị cacbonat hoá (trung tính hoá), cốt thép dễ bị ăn mòn."}, {"ja": "<ruby>化<rt>か</rt></ruby><ruby>学<rt>がく</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>侵<rt>しん</rt></ruby><ruby>食<rt>しょく</rt></ruby>は，<ruby>温<rt>おん</rt></ruby><ruby>泉<rt>せん</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>域<rt>いき</rt></ruby>や<ruby>下<rt>げ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>等<rt>とう</rt></ruby>で<ruby>起<rt>お</rt></ruby>こりやすい。", "vi": "Xâm thực hoá học dễ xảy ra ở vùng suối nước nóng, trong cống thoát nước thải…"}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: biện pháp chống phản ứng kiềm – silic (アルカリシリカ反応, ASR) gồm: dùng cốt liệu không phản ứng (無害), dùng xi măng hỗn hợp có tác dụng ức chế (xi măng xỉ lò cao loại B, C; xi măng tro bay loại B, C), hoặc khống chế tổng lượng kiềm trong bê tông ≤ 3,0 kg/m³. Xi măng Portland đông kết nhanh thông thường không phải là biện pháp chống ASR.
(1) Đúng: bọt khí do AE剤 tạo ra hấp thụ áp lực khi nước đóng băng → chống hư hại do đóng băng (凍害).
(3) Đúng: CO₂ làm bê tông mất tính kiềm (trung tính hoá, 中性化), lớp màng thụ động bảo vệ cốt thép bị phá → cốt thép dễ gỉ.
(4) Đúng: axit, sunfat ở vùng suối nước nóng, khí H₂S trong cống thoát nước thải gây xâm thực hoá học (化学的侵食).
Từ vựng:
• 耐久性 (たいきゅうせい): Độ bền lâu
• 凍害 (とうがい): Hư hại do đóng băng
• アルカリシリカ反応: Phản ứng kiềm – silic
• 中性化 (ちゅうせいか): Cacbonat hoá
• 腐食 (ふしょく): Ăn mòn',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 19);

-- No.20
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 20, '専門土木',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いる<ruby>土<rt>ど</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về vật liệu đất dùng cho đê sông, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>水<rt>みず</rt></ruby>で<ruby>飽<rt>ほう</rt></ruby><ruby>和<rt>わ</rt></ruby>したとき，<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>のすべりが<ruby>起<rt>お</rt></ruby>きにくい<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>がよい。", "vi": "Nên dùng vật liệu khó xảy ra trượt mái dốc khi bão hoà nước."}, {"ja": "<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めを<ruby>満<rt>まん</rt></ruby><ruby>足<rt>ぞく</rt></ruby>する<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>のためには<ruby>単<rt>たん</rt></ruby><ruby>一<rt>いつ</rt></ruby>な<ruby>粒<rt>りゅう</rt></ruby><ruby>径<rt>けい</rt></ruby>の<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>がよい。", "vi": "Để thi công đạt yêu cầu đầm nén thì nên dùng vật liệu có cỡ hạt đồng nhất (một cỡ)."}, {"ja": "<ruby>堤<rt>てい</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>に<ruby>支<rt>し</rt></ruby><ruby>障<rt>しょう</rt></ruby>を<ruby>及<rt>およ</rt></ruby>ぼすような<ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>変<rt>へん</rt></ruby><ruby>形<rt>けい</rt></ruby>や<ruby>膨<rt>ぼう</rt></ruby><ruby>張<rt>ちょう</rt></ruby><ruby>性<rt>せい</rt></ruby>がない<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>がよい。", "vi": "Nên dùng vật liệu không bị biến dạng nén hay trương nở gây ảnh hưởng đến ổn định thân đê."}, {"ja": "<ruby>浸<rt>しん</rt></ruby><ruby>水<rt>すい</rt></ruby>，<ruby>乾<rt>かん</rt></ruby><ruby>燥<rt>そう</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby><ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>に<ruby>対<rt>たい</rt></ruby>して，<ruby>法<rt>のり</rt></ruby>すべりやクラック<ruby>等<rt>とう</rt></ruby>が<ruby>生<rt>しょう</rt></ruby>じにくい<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>がよい。", "vi": "Nên dùng vật liệu khó bị trượt mái, nứt… trước thay đổi môi trường như ngập nước, khô hạn."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: vật liệu một cỡ hạt (粒径が単一) rất khó đầm chặt vì không có hạt nhỏ lấp lỗ rỗng. Vật liệu đắp đê tốt là đất có cấp phối tốt (粒度分布のよい), lẫn nhiều cỡ hạt, dễ đầm chặt, ít thấm.
(1) Đúng: khi nước lũ thấm làm đê bão hoà, vật liệu phải đủ cường độ để mái đê không bị trượt.
(3) Đúng: tránh vật liệu có tính nén lún lớn hoặc trương nở (đất hữu cơ, đất sét trương nở…) vì làm đê lún, biến dạng.
(4) Đúng: đê lặp lại ngập nước – khô hạn, nên vật liệu phải khó bị trượt mái (法すべり) và nứt nẻ.
Từ vựng:
• 河川堤防 (かせんていぼう): Đê sông
• 飽和 (ほうわ): Bão hoà
• 法面 (のりめん): Mái dốc
• 粒径 (りゅうけい): Cỡ hạt
• 膨張性 (ぼうちょうせい): Tính trương nở',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 20);

-- No.21
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 21, '専門土木',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>の<ruby>法<rt>のり</rt></ruby><ruby>覆<rt>おおい</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về lớp phủ mái (法覆工) của kè bảo vệ bờ sông, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>間<rt>けん</rt></ruby><ruby>地<rt>ち</rt></ruby>ブロック<ruby>積<rt>づみ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に，<ruby>法<rt>のり</rt></ruby><ruby>勾<rt>こう</rt></ruby><ruby>配<rt>ばい</rt></ruby>が<ruby>緩<rt>ゆる</rt></ruby>く，<ruby>流<rt>りゅう</rt></ruby><ruby>速<rt>そく</rt></ruby>が<ruby>小<rt>ちい</rt></ruby>さい<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>で<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Kè xây khối bê tông (間知ブロック) là phương pháp thường thi công ở nơi mái dốc thoải và vận tốc dòng chảy nhỏ."}, {"ja": "コンクリート<ruby>法<rt>のり</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>法<rt>のり</rt></ruby><ruby>勾<rt>こう</rt></ruby><ruby>配<rt>ばい</rt></ruby>の<ruby>急<rt>きゅう</rt></ruby>な<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>では<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>が<ruby>難<rt>むずか</rt></ruby>しい<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Khung dầm bê tông trên mái (法枠工) là phương pháp khó thi công ở nơi mái dốc lớn."}, {"ja": "<ruby>横<rt>よこ</rt></ruby><ruby>帯<rt>おび</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>の<ruby>流<rt>りゅう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>向<rt>こう</rt></ruby>の<ruby>一<rt>いっ</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>間<rt>かん</rt></ruby>ごとに<ruby>設<rt>もう</rt></ruby>け，<ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>の<ruby>変<rt>へん</rt></ruby><ruby>位<rt>い</rt></ruby>や<ruby>破<rt>は</rt></ruby><ruby>損<rt>そん</rt></ruby>が<ruby>他<rt>た</rt></ruby>に<ruby>波<rt>は</rt></ruby><ruby>及<rt>きゅう</rt></ruby>しないように<ruby>絶<rt>ぜつ</rt></ruby><ruby>縁<rt>えん</rt></ruby>するものである。", "vi": "Dầm ngang (横帯工) được đặt theo từng đoạn nhất định dọc theo hướng dòng chảy, ngăn cách để chuyển vị, hư hỏng của kè không lan sang đoạn khác."}, {"ja": "<ruby>縦<rt>たて</rt></ruby><ruby>帯<rt>おび</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>の<ruby>法<rt>のり</rt></ruby><ruby>肩<rt>かた</rt></ruby><ruby>部<rt>ぶ</rt></ruby>に<ruby>設<rt>もう</rt></ruby>けられるもので，<ruby>法<rt>のり</rt></ruby><ruby>肩<rt>かた</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>を<ruby>容<rt>よう</rt></ruby><ruby>易<rt>い</rt></ruby>にすると<ruby>共<rt>とも</rt></ruby>に，<ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>の<ruby>法<rt>のり</rt></ruby><ruby>肩<rt>かた</rt></ruby><ruby>部<rt>ぶ</rt></ruby>の<ruby>破<rt>は</rt></ruby><ruby>壊<rt>かい</rt></ruby>を<ruby>防<rt>ふせ</rt></ruby>ぐものである。", "vi": "Dầm dọc (縦帯工) được đặt ở vai mái kè, giúp thi công vai mái dễ dàng và ngăn phá hoại phần vai mái kè."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG phù hợp.
(1) Sai: kè xây khối bê tông (間知ブロック積工) là loại kè xây (積工) dùng cho mái DỐC (độ dốc lớn hơn 1:1) và nơi có vận tốc dòng chảy LỚN. Nơi mái thoải, dòng chảy nhỏ thường dùng kè lát khối (ブロック張工) hoặc tấm bê tông.
(2) Đúng: khung dầm bê tông đổ tại chỗ trên mái khó thi công khi mái dốc lớn (khó đổ, giữ bê tông), nên dùng cho mái thoải.
(3) Đúng: dầm ngang (横帯工) chia kè thành từng đoạn theo chiều dòng chảy để hư hỏng ở một đoạn không lan rộng.
(4) Đúng: dầm dọc (縦帯工) đặt ở vai mái (法肩), giúp thi công gọn và chống phá hoại vai kè.
Từ vựng:
• 護岸 (ごがん): Kè bảo vệ bờ
• 法覆工 (のりおおいこう): Lớp phủ mái
• 法勾配 (のりこうばい): Độ dốc mái
• 流速 (りゅうそく): Vận tốc dòng chảy
• 法肩 (のりかた): Vai mái',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 21);

-- No.22
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 22, '専門土木',
  '<ruby>砂<rt>さ</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby>の<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về cấu tạo đập ngăn cát (砂防堰堤), mô tả nào phù hợp?',
  '[{"ja": "<ruby>砂<rt>さ</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby>は，<ruby>渓<rt>けい</rt></ruby><ruby>流<rt>りゅう</rt></ruby>から<ruby>流<rt>りゅう</rt></ruby><ruby>出<rt>しゅつ</rt></ruby>する<ruby>砂<rt>さ</rt></ruby><ruby>礫<rt>れき</rt></ruby>を<ruby>速<rt>すみ</rt></ruby>やかに<ruby>流<rt>りゅう</rt></ruby><ruby>下<rt>か</rt></ruby>させるための<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>である。", "vi": "Đập ngăn cát là công trình để cho sỏi cát chảy ra từ khe suối trôi xuống nhanh chóng."}, {"ja": "<ruby>堤<rt>てい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>の<ruby>根<rt>ね</rt></ruby><ruby>入<rt>い</rt></ruby>れは，<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>が<ruby>岩<rt>がん</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>砂<rt>さ</rt></ruby><ruby>礫<rt>れき</rt></ruby>の<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>よりも<ruby>深<rt>ふか</rt></ruby>くするのが<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>である。", "vi": "Chiều sâu chôn móng thân đập: khi nền móng là đá gốc thường sâu hơn so với khi là sỏi cát."}, {"ja": "<ruby>副<rt>ふく</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby>は，<ruby>本<rt>ほん</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby>への<ruby>土<rt>ど</rt></ruby><ruby>石<rt>せき</rt></ruby><ruby>流<rt>りゅう</rt></ruby>の<ruby>直<rt>ちょく</rt></ruby><ruby>撃<rt>げき</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するために<ruby>設<rt>もう</rt></ruby>ける。", "vi": "Đập phụ được đặt để ngăn dòng lũ bùn đá đập trực tiếp vào đập chính."}, {"ja": "<ruby>水<rt>みず</rt></ruby><ruby>叩<rt>たた</rt></ruby>きは，<ruby>本<rt>ほん</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby>からの<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby>の<ruby>衝<rt>しょう</rt></ruby><ruby>撃<rt>げき</rt></ruby>を<ruby>緩<rt>かん</rt></ruby><ruby>和<rt>わ</rt></ruby>し，<ruby>洗<rt>せん</rt></ruby><ruby>掘<rt>くつ</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するために<ruby>設<rt>もう</rt></ruby>ける。", "vi": "Sân tiêu năng (水叩き) được đặt để giảm va đập của dòng nước rơi từ đập chính và chống xói lở."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả phù hợp.
(4) Đúng: sân tiêu năng (水叩き) là bản bê tông ở hạ lưu đập chính, chịu va đập của nước tràn rơi xuống, chống xói (洗掘) chân đập.
(1) Sai: đập ngăn cát có chức năng giữ lại, điều tiết lượng bùn cát (土砂の貯留・調節), ổn định lòng khe, chứ không phải cho sỏi cát trôi xuống nhanh.
(2) Sai: chiều sâu chôn móng tiêu chuẩn: nền đá từ 1 m trở lên, nền sỏi cát từ 2 m trở lên → nền đá NÔNG hơn.
(3) Sai: đập phụ (副堰堤) đặt ở hạ lưu đập chính, cùng với sân tiêu năng chống xói móng đập chính do nước tràn rơi xuống; không phải để ngăn lũ bùn đá đập vào đập chính.
Từ vựng:
• 砂防堰堤 (さぼうえんてい): Đập ngăn cát
• 渓流 (けいりゅう): Khe suối
• 根入れ (ねいれ): Chiều sâu chôn móng
• 土石流 (どせきりゅう): Lũ bùn đá
• 洗掘 (せんくつ): Xói lở',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 22);

-- No.23
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 23, '専門土木',
  '<ruby>地<rt>じ</rt></ruby>すべり<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về công trình phòng chống trượt lở đất, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>地<rt>じ</rt></ruby>すべり<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby>には，<ruby>大<rt>たい</rt></ruby><ruby>別<rt>べつ</rt></ruby>して<ruby>抑<rt>よく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby>と<ruby>抑<rt>よく</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby>があり，<ruby>抑<rt>よく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby>としては<ruby>水<rt>すい</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>工<rt>こう</rt></ruby>，<ruby>排<rt>はい</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>等<rt>とう</rt></ruby>が，<ruby>抑<rt>よく</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby>としては<ruby>杭<rt>くい</rt></ruby><ruby>工<rt>こう</rt></ruby>，シャフト<ruby>工<rt>こう</rt></ruby><ruby>等<rt>とう</rt></ruby>がある。", "vi": "Công trình chống trượt lở chia thành nhóm hạn chế (抑制工) và nhóm ngăn chặn (抑止工); nhóm hạn chế có mương dẫn nước, đào bỏ đất…, nhóm ngăn chặn có cọc, giếng trục (shaft)…"}, {"ja": "<ruby>横<rt>よこ</rt></ruby>ボーリング<ruby>工<rt>こう</rt></ruby>は，<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>をもとに，<ruby>帯<rt>たい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>層<rt>そう</rt></ruby>に<ruby>向<rt>む</rt></ruby>けてボーリングを<ruby>行<rt>おこな</rt></ruby>い，<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby>を<ruby>排<rt>はい</rt></ruby><ruby>除<rt>じょ</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Khoan ngang là phương pháp khoan về phía tầng chứa nước dựa trên kết quả khảo sát nước ngầm… để thoát nước ngầm."}, {"ja": "<ruby>杭<rt>くい</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>鋼<rt>こう</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>杭<rt>くい</rt></ruby>によって<ruby>斜<rt>しゃ</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>を<ruby>高<rt>たか</rt></ruby>める<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>で，<ruby>杭<rt>くい</rt></ruby>を<ruby>建<rt>た</rt></ruby>て<ruby>込<rt>こ</rt></ruby>む<ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>は，<ruby>地<rt>じ</rt></ruby>すべり<ruby>部<rt>ぶ</rt></ruby><ruby>分<rt>ぶん</rt></ruby>の<ruby>下<rt>か</rt></ruby><ruby>部<rt>ぶ</rt></ruby>のすべり<ruby>面<rt>めん</rt></ruby>の<ruby>勾<rt>こう</rt></ruby><ruby>配<rt>ばい</rt></ruby>が<ruby>急<rt>きゅう</rt></ruby>な<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>とする。", "vi": "Cọc là phương pháp tăng ổn định mái dốc bằng cọc ống thép…; vị trí đóng cọc là nơi mặt trượt ở phần dưới khối trượt có độ dốc lớn."}, {"ja": "<ruby>排<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby>トンネル<ruby>工<rt>こう</rt></ruby>は，トンネルから<ruby>帯<rt>たい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>層<rt>そう</rt></ruby>へボーリングを<ruby>行<rt>おこな</rt></ruby>い，トンネルを<ruby>使<rt>つか</rt></ruby>って<ruby>排<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>で，<ruby>地<rt>じ</rt></ruby>すべり<ruby>規<rt>き</rt></ruby><ruby>模<rt>ぼ</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きい<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby><ruby>等<rt>とう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Đường hầm thoát nước là phương pháp khoan từ đường hầm vào tầng chứa nước rồi thoát nước qua đường hầm, dùng khi quy mô trượt lớn…"}]'::jsonb,
  2,
  'Đáp án (3) là mô tả KHÔNG phù hợp.
(3) Sai: cọc chống trượt (杭工) phải đặt ở phần dưới (chân) của khối trượt, nơi mặt trượt có độ dốc THOẢI (緩やか) và lớp đá nền dưới mặt trượt đủ chắc để ngàm cọc. Đặt ở nơi mặt trượt dốc thì lực đẩy lớn, cọc dễ bị phá hoại.
(1) Đúng: 抑制工 làm thay đổi điều kiện tự nhiên (nước, địa hình) để giảm chuyển động: mương thoát nước, khoan ngang, đào bỏ đất đầu khối trượt…; 抑止工 dùng kết cấu chống lại lực trượt: cọc, giếng trục, neo.
(2) Đúng: khoan ngang (横ボーリング工) khoan lỗ gần nằm ngang vào tầng chứa nước, đặt ống đục lỗ để tháo nước ngầm.
(4) Đúng: đường hầm thoát nước (排水トンネル工) dùng khi khối trượt lớn, tầng chứa nước sâu, khoan ngang từ mặt đất không hiệu quả.
Từ vựng:
• 地すべり (じすべり): Trượt lở đất
• 抑制工 (よくせいこう): Công trình hạn chế
• 抑止工 (よくしこう): Công trình ngăn chặn
• 帯水層 (たいすいそう): Tầng chứa nước
• すべり面 (すべりめん): Mặt trượt',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 23);

-- No.24
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 24, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>における<ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công lớp nền đường (路床) của mặt đường bê tông nhựa, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>構<rt>こう</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>は，<ruby>交<rt>こう</rt></ruby><ruby>通<rt>つう</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>を<ruby>支<rt>し</rt></ruby><ruby>持<rt>じ</rt></ruby>する<ruby>層<rt>そう</rt></ruby>として，<ruby>適<rt>てき</rt></ruby><ruby>切<rt>せつ</rt></ruby>な<ruby>支<rt>し</rt></ruby><ruby>持<rt>じ</rt></ruby><ruby>力<rt>りょく</rt></ruby>と<ruby>変<rt>へん</rt></ruby><ruby>形<rt>けい</rt></ruby><ruby>抵<rt>てい</rt></ruby><ruby>抗<rt>こう</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>求<rt>もと</rt></ruby>められる。", "vi": "Lớp nền đường cải tạo (構築路床) là lớp chịu tải trọng giao thông nên cần có sức chịu tải và khả năng chống biến dạng thích hợp."}, {"ja": "<ruby>構<rt>こう</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>終<rt>しゅう</rt></ruby><ruby>了<rt>りょう</rt></ruby><ruby>後<rt>ご</rt></ruby>から<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>までに<ruby>相<rt>そう</rt></ruby><ruby>当<rt>とう</rt></ruby>の<ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>がある<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は，<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げ<ruby>面<rt>めん</rt></ruby>の<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Khi từ lúc thi công xong lớp nền đường cải tạo đến lúc thi công mặt đường có khoảng thời gian khá dài thì phải bảo vệ bề mặt hoàn thiện."}, {"ja": "<ruby>置<rt>おき</rt></ruby><ruby>換<rt>か</rt></ruby>え<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby>な<ruby>現<rt>げん</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>一<rt>いち</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>全<rt>ぜん</rt></ruby><ruby>部<rt>ぶ</rt></ruby>を<ruby>良<rt>りょう</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>土<rt>ど</rt></ruby>で<ruby>置<rt>お</rt></ruby>き<ruby>換<rt>か</rt></ruby>える<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp thay thế là thay một phần hoặc toàn bộ đất nền đường hiện trạng yếu bằng đất tốt."}, {"ja": "<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>現<rt>げん</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby><ruby>土<rt>ど</rt></ruby>と<ruby>砕<rt>さい</rt></ruby><ruby>石<rt>せき</rt></ruby>やぐり<ruby>石<rt>いし</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>粒<rt>りゅう</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>を<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp xử lý ổn định là trộn đất nền đường hiện trạng với vật liệu hạt như đá dăm, đá hộc…"}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: phương pháp xử lý ổn định (安定処理工法) là trộn đất nền đường hiện trạng với CHẤT ỔN ĐỊNH như xi măng, vôi (セメント・石灰) để tăng cường độ và giảm tính nhạy với nước. Trộn đá dăm, đá hộc không phải là xử lý ổn định.
(1) Đúng: lớp nền đường cải tạo đỡ toàn bộ kết cấu mặt đường và tải trọng giao thông nên phải đủ sức chịu tải (CBR) và chống biến dạng.
(2) Đúng: nếu để lâu, mưa và xe cộ làm hỏng bề mặt nên phải bảo vệ (phủ bạt, rải lớp bảo vệ, tạo dốc thoát nước…).
(3) Đúng: phương pháp thay thế (置換え工法) đào bỏ đất nền yếu và thay bằng đất tốt.
Từ vựng:
• 構築路床 (こうちくろしょう): Lớp nền đường cải tạo
• 支持力 (しじりょく): Sức chịu tải
• 置換え (おきかえ): Thay thế
• 安定処理 (あんていしょり): Xử lý ổn định
• 砕石 (さいせき): Đá dăm',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 24);

-- No.25
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 25, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công mặt đường bê tông nhựa, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "タックコートの<ruby>散<rt>さん</rt></ruby><ruby>布<rt>ぷ</rt></ruby><ruby>量<rt>りょう</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に$0.3 \\sim 0.6\\ \\ell/\\mathrm{m}^2$が<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby>である。", "vi": "Lượng phun lớp dính bám (tack coat) tiêu chuẩn thường là $0.3 \\sim 0.6\\ \\ell/\\mathrm{m}^2$."}, {"ja": "<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>し<ruby>時<rt>じ</rt></ruby>の<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に110℃を<ruby>下<rt>した</rt></ruby><ruby>回<rt>まわ</rt></ruby>らないようにする。", "vi": "Nhiệt độ hỗn hợp khi rải thường không được thấp hơn 110℃."}, {"ja": "<ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby>が<ruby>高<rt>たか</rt></ruby>すぎると，ヘアクラックや<ruby>変<rt>へん</rt></ruby><ruby>形<rt>けい</rt></ruby>を<ruby>起<rt>お</rt></ruby>こすことがある。", "vi": "Nếu nhiệt độ lu lèn quá cao có thể gây nứt chân chim hoặc biến dạng."}, {"ja": "<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>は，<ruby>初<rt>しょ</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>，<ruby>二<rt>に</rt></ruby><ruby>次<rt>じ</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>，<ruby>継<rt>つぎ</rt></ruby><ruby>目<rt>め</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>，<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げ<ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>の<ruby>順<rt>じゅん</rt></ruby>で<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Công tác đầm nén được thực hiện theo thứ tự: lu sơ bộ, lu lần hai, lu mối nối, lu hoàn thiện."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: thứ tự đúng là: lu mối nối (継目転圧) → lu sơ bộ (初転圧) → lu lần hai (二次転圧) → lu hoàn thiện (仕上げ転圧). Mối nối được lu trước để mối nối kín, bằng phẳng.
(1) Đúng: lớp dính bám (タックコート) dùng nhũ tương nhựa, lượng phun tiêu chuẩn $0.3 \sim 0.6\ \ell/\mathrm{m}^2$.
(2) Đúng: nhiệt độ hỗn hợp khi rải thường không dưới 110℃ (nhiệt độ lu sơ bộ 110～140℃, kết thúc lu lần hai 70～90℃).
(3) Đúng: lu khi hỗn hợp còn quá nóng thì hỗn hợp bị đẩy trồi, sinh nứt chân chim (ヘアクラック) và biến dạng.
Từ vựng:
• タックコート: Lớp dính bám
• 散布量 (さんぷりょう): Lượng phun
• 敷均し (しきならし): Rải
• 転圧 (てんあつ): Lu lèn
• 継目 (つぎめ): Mối nối',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 25);

-- No.26
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 26, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>維<rt>い</rt></ruby><ruby>持<rt>じ</rt></ruby><ruby>修<rt>しゅう</rt></ruby><ruby>繕<rt>ぜん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về duy tu, sửa chữa mặt đường bê tông nhựa, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>表<rt>ひょう</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>既<rt>き</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>上<rt>うえ</rt></ruby>に<ruby>厚<rt>あつ</rt></ruby>さ3 cm <ruby>未<rt>み</rt></ruby><ruby>満<rt>まん</rt></ruby>の<ruby>封<rt>ふう</rt></ruby>かん<ruby>層<rt>そう</rt></ruby>を<ruby>設<rt>もう</rt></ruby>ける。", "vi": "Phương pháp xử lý bề mặt là làm lớp láng kín dày dưới 3 cm trên mặt đường hiện có."}, {"ja": "<ruby>薄<rt>はく</rt></ruby><ruby>層<rt>そう</rt></ruby>オーバーレイ<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>既<rt>き</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>上<rt>うえ</rt></ruby>に<ruby>厚<rt>あつ</rt></ruby>さ3 cm <ruby>未<rt>み</rt></ruby><ruby>満<rt>まん</rt></ruby>の<ruby>加<rt>か</rt></ruby><ruby>熱<rt>ねつ</rt></ruby>アスファルト<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>を<ruby>舗<rt>ほ</rt></ruby><ruby>設<rt>せつ</rt></ruby>する。", "vi": "Phương pháp phủ lớp mỏng (thin overlay) là rải hỗn hợp bê tông nhựa nóng dày dưới 3 cm lên mặt đường hiện có."}, {"ja": "<ruby>切<rt>せっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>路<rt>ろ</rt></ruby><ruby>面<rt>めん</rt></ruby>に<ruby>生<rt>しょう</rt></ruby>じている<ruby>段<rt>だん</rt></ruby><ruby>差<rt>さ</rt></ruby>や<ruby>凹<rt>おう</rt></ruby><ruby>凸<rt>とつ</rt></ruby>を<ruby>解<rt>かい</rt></ruby><ruby>消<rt>しょう</rt></ruby>するため，<ruby>路<rt>ろ</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>凸<rt>とつ</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>切<rt>せっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>除<rt>じょ</rt></ruby><ruby>去<rt>きょ</rt></ruby>する。", "vi": "Phương pháp cào bóc là cào bỏ các chỗ lồi… trên mặt đường để xoá bỏ chênh cao, lồi lõm."}, {"ja": "パッチング<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>局<rt>きょく</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>的<rt>てき</rt></ruby>なくぼみや<ruby>段<rt>だん</rt></ruby><ruby>差<rt>さ</rt></ruby><ruby>等<rt>とう</rt></ruby>に，シール<ruby>材<rt>ざい</rt></ruby>で<ruby>応<rt>おう</rt></ruby><ruby>急<rt>きゅう</rt></ruby><ruby>的<rt>てき</rt></ruby>に<ruby>充<rt>じゅう</rt></ruby><ruby>塡<rt>てん</rt></ruby>する。", "vi": "Phương pháp vá ổ gà (patching) là trám tạm thời các chỗ lõm, chênh cao cục bộ bằng vật liệu trám khe (sealant)."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: phương pháp vá (パッチング工法) là lấp các ổ gà, chỗ lõm, chênh cao cục bộ bằng HỖN HỢP BÊ TÔNG NHỰA (nóng hoặc nguội) như một biện pháp khẩn cấp. Trám bằng vật liệu trám khe (シール材) là phương pháp trám vết nứt (シール材注入工法).
(1) Đúng: xử lý bề mặt (表面処理工法) tạo lớp láng kín (封かん層) dày dưới 3 cm như láng nhựa, láng vữa nhũ tương.
(2) Đúng: phủ lớp mỏng (薄層オーバーレイ工法) rải bê tông nhựa nóng dày dưới 3 cm.
(3) Đúng: cào bóc (切削工法) cào bỏ chỗ lồi, vệt hằn lún để mặt đường bằng phẳng.
Từ vựng:
• 維持修繕 (いじしゅうぜん): Duy tu sửa chữa
• 封かん層 (ふうかんそう): Lớp láng kín
• 切削 (せっさく): Cào bóc
• 凹凸 (おうとつ): Lồi lõm
• 充塡 (じゅうてん): Trám, lấp đầy',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 26);

-- No.27
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 27, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>の<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>コンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công mặt đường bê tông xi măng thông thường, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "コンクリートの<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>しは，<ruby>全<rt>ぜん</rt></ruby><ruby>体<rt>たい</rt></ruby>ができるだけ<ruby>均<rt>きん</rt></ruby><ruby>等<rt>とう</rt></ruby>な<ruby>密<rt>みつ</rt></ruby><ruby>度<rt>ど</rt></ruby>になるように<ruby>適<rt>てき</rt></ruby><ruby>切<rt>せつ</rt></ruby>な<ruby>余<rt>よ</rt></ruby><ruby>盛<rt>もり</rt></ruby>をつけて<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Rải bê tông với lượng đắp dư (gia tải) thích hợp để toàn bộ tấm có khối lượng thể tích đồng đều nhất có thể."}, {"ja": "<ruby>表<rt>ひょう</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げ<ruby>後<rt>ご</rt></ruby>のコンクリート<ruby>版<rt>ばん</rt></ruby>は，<ruby>所<rt>しょ</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>になるまで<ruby>乾<rt>かん</rt></ruby><ruby>燥<rt>そう</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>態<rt>たい</rt></ruby>を<ruby>保<rt>たも</rt></ruby>つ。", "vi": "Tấm bê tông sau khi hoàn thiện bề mặt được giữ ở trạng thái khô cho đến khi đạt cường độ quy định."}, {"ja": "<ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>によりコンクリート<ruby>版<rt>ばん</rt></ruby>が<ruby>膨<rt>ぼう</rt></ruby><ruby>張<rt>ちょう</rt></ruby>・<ruby>収<rt>しゅう</rt></ruby><ruby>縮<rt>しゅく</rt></ruby>できるよう，<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>上<rt>じょう</rt></ruby>に<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>紙<rt>し</rt></ruby>を<ruby>敷<rt>し</rt></ruby>いたりする。", "vi": "Rải giấy lót móng… trên lớp móng để tấm bê tông có thể giãn nở – co ngót theo thay đổi nhiệt độ."}, {"ja": "カッタによる<ruby>目<rt>め</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>溝<rt>みぞ</rt></ruby>は，<ruby>所<rt>しょ</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>に<ruby>所<rt>しょ</rt></ruby><ruby>要<rt>よう</rt></ruby>の<ruby>幅<rt>はば</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>深<rt>ふか</rt></ruby>さまで<ruby>垂<rt>すい</rt></ruby><ruby>直<rt>ちょく</rt></ruby>に<ruby>切<rt>き</rt></ruby>り<ruby>込<rt>こ</rt></ruby>んで<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>する。", "vi": "Rãnh khe nối cắt bằng máy cắt được cắt thẳng đứng tại đúng vị trí, đủ bề rộng và chiều sâu yêu cầu."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: sau khi hoàn thiện bề mặt, tấm bê tông phải được bảo dưỡng ẨM (湿潤養生: phủ màng, thảm ướt, tưới nước…) cho đến khi đạt cường độ quy định. Để khô sẽ gây nứt co ngót dẻo, co ngót khô và giảm cường độ.
(1) Đúng: rải với độ đắp dư (余盛) thích hợp để sau khi đầm, bê tông chặt đều và đạt cao độ thiết kế.
(3) Đúng: giấy lót móng (路盤紙) hoặc màng mỏng giảm ma sát giữa tấm và lớp móng, giúp tấm co giãn tự do, đồng thời ngăn lớp móng hút nước của bê tông.
(4) Đúng: khe cắt (カッタ目地) phải cắt thẳng đứng đúng vị trí, đủ rộng và sâu để vết nứt xảy ra đúng tại khe.
Từ vựng:
• コンクリート舗装 (ほそう): Mặt đường bê tông xi măng
• 余盛 (よもり): Đắp dư
• 乾燥 (かんそう): Khô
• 路盤紙 (ろばんし): Giấy lót móng
• 目地 (めじ): Khe nối',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 27);

-- No.28
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 28, '専門土木',
  'フィルダムの<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công đập đất đá (fill dam), mô tả nào KHÔNG phù hợp?',
  '[{"ja": "フィルダムは，<ruby>中<rt>ちゅう</rt></ruby><ruby>央<rt>おう</rt></ruby>コア<ruby>型<rt>がた</rt></ruby>ロックフィルダムの<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>に<ruby>堤<rt>てい</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>中<rt>ちゅう</rt></ruby><ruby>央<rt>おう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>に<ruby>遮<rt>しゃ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>用<rt>よう</rt></ruby>の<ruby>土<rt>ど</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いる。", "vi": "Với đập đá đổ lõi giữa, thông thường dùng vật liệu đất chống thấm ở phần giữa thân đập."}, {"ja": "フィルダムは，ダム<ruby>近<rt>きん</rt></ruby><ruby>傍<rt>ぼう</rt></ruby>でも<ruby>盛<rt>もり</rt></ruby><ruby>立<rt>たて</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>を<ruby>得<rt>え</rt></ruby>やすいため，<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby><ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby>が<ruby>短<rt>みじか</rt></ruby>く<ruby>経<rt>けい</rt></ruby><ruby>済<rt>ざい</rt></ruby><ruby>的<rt>てき</rt></ruby>に<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby><ruby>調<rt>ちょう</rt></ruby><ruby>達<rt>たつ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うことができる。", "vi": "Vật liệu đắp đập dễ kiếm ngay gần đập nên cự ly vận chuyển ngắn, cung ứng vật liệu kinh tế."}, {"ja": "フィルダムは，<ruby>重<rt>じゅう</rt></ruby><ruby>機<rt>き</rt></ruby>による<ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby>が<ruby>中<rt>ちゅう</rt></ruby><ruby>心<rt>しん</rt></ruby>であるため，コンクリートダムに<ruby>比<rt>くら</rt></ruby>べてコンクリートプラント<ruby>等<rt>とう</rt></ruby>の<ruby>仮<rt>かり</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby><ruby>費<rt>ひ</rt></ruby>を<ruby>少<rt>すく</rt></ruby>なくできる。", "vi": "Vì chủ yếu là công tác đất bằng máy lớn nên chi phí thiết bị tạm như trạm trộn bê tông ít hơn so với đập bê tông."}, {"ja": "フィルダムは，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>にコンクリートダムに<ruby>比<rt>くら</rt></ruby>べて<ruby>堤<rt>てい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>積<rt>せき</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きく，また<ruby>大<rt>おお</rt></ruby>きな<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>岩<rt>がん</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>を<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>とする。", "vi": "Thông thường, so với đập bê tông, đập đất đá có thể tích thân đập lớn hơn và đòi hỏi cường độ nền đá móng lớn hơn."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: đập đất đá có thể tích thân đập lớn hơn (đúng) nhưng mái thoải, tải trọng phân bố trên diện rộng nên YÊU CẦU cường độ nền móng THẤP HƠN đập bê tông; có thể xây trên nền tương đối yếu. Đập bê tông (nhất là đập trọng lực) mới cần nền đá cứng.
(1) Đúng: đập đá đổ lõi giữa (中央コア型) có lõi đất sét chống thấm ở giữa, hai bên là lớp lọc và đá đổ.
(2) Đúng: vật liệu đất, đá lấy được ở gần tuyến đập nên chi phí vận chuyển thấp.
(3) Đúng: thi công chủ yếu bằng máy đào, xe tải, xe lu nên ít cần trạm trộn bê tông lớn.
Từ vựng:
• フィルダム: Đập đất đá
• 遮水 (しゃすい): Chống thấm
• 盛立 (もりたて): Đắp
• 堤体積 (ていたいせき): Thể tích thân đập
• 基礎岩盤 (きそがんばん): Nền đá móng',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 28);

-- No.29
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 29, '専門土木',
  'トンネルの<ruby>山<rt>さん</rt></ruby><ruby>岳<rt>がく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>における<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về đào hầm theo phương pháp đào hầm trong núi (NATM), mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>発<rt>はっ</rt></ruby><ruby>破<rt>ぱ</rt></ruby><ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>は，<ruby>地<rt>ち</rt></ruby><ruby>質<rt>しつ</rt></ruby>が<ruby>硬<rt>こう</rt></ruby><ruby>岩<rt>がん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Đào bằng nổ mìn được dùng khi địa chất là đá cứng…"}, {"ja": "<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>は，<ruby>余<rt>よ</rt></ruby><ruby>掘<rt>ぼ</rt></ruby>りが<ruby>少<rt>すく</rt></ruby>ない<ruby>等<rt>とう</rt></ruby>の<ruby>利<rt>り</rt></ruby><ruby>点<rt>てん</rt></ruby>がある。", "vi": "Đào bằng máy có ưu điểm như lượng đào lẹm (vượt biên) ít…"}, {"ja": "<ruby>導<rt>どう</rt></ruby><ruby>坑<rt>こう</rt></ruby><ruby>先<rt>せん</rt></ruby><ruby>進<rt>しん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，トンネルの<ruby>全<rt>ぜん</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>を<ruby>一<rt>いち</rt></ruby><ruby>度<rt>ど</rt></ruby>に<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp đào hầm dẫn trước là phương pháp đào toàn bộ mặt cắt hầm một lần."}, {"ja": "ベンチカット<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>にトンネル<ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>を<ruby>上<rt>うえ</rt></ruby><ruby>半<rt>はん</rt></ruby><ruby>分<rt>ぶん</rt></ruby>と<ruby>下<rt>した</rt></ruby><ruby>半<rt>はん</rt></ruby><ruby>分<rt>ぶん</rt></ruby>に<ruby>分<rt>わ</rt></ruby>けて<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp đào bậc thang (bench cut) thường chia mặt cắt hầm thành nửa trên và nửa dưới để đào."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả KHÔNG phù hợp.
(3) Sai: phương pháp đào hầm dẫn trước (導坑先進工法) là đào trước một hầm nhỏ (hầm dẫn, 導坑) để khảo sát địa chất, thoát nước…, sau đó mới mở rộng ra toàn mặt cắt. Đào toàn bộ mặt cắt một lần là phương pháp đào toàn mặt cắt (全断面工法).
(1) Đúng: nổ mìn hiệu quả với đá cứng, đá trung bình.
(2) Đúng: đào bằng máy (máy đào đầu cắt, búa phá…) ít làm xáo động đá xung quanh, ít đào lẹm, ít rung và tiếng ồn.
(4) Đúng: đào bậc thang (ベンチカット工法) chia mặt cắt thành phần trên và phần dưới (hoặc nhiều bậc), dùng phổ biến khi đất đá khó tự đứng ổn định với toàn mặt cắt.
Từ vựng:
• 山岳工法 (さんがくこうほう): Phương pháp đào hầm trong núi
• 発破 (はっぱ): Nổ mìn
• 余掘り (よぼり): Đào lẹm, đào vượt
• 導坑 (どうこう): Hầm dẫn
• 全断面 (ぜんだんめん): Toàn mặt cắt',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 29);

-- No.30
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 30, '専門土木',
  '<ruby>海<rt>かい</rt></ruby><ruby>岸<rt>がん</rt></ruby>における<ruby>異<rt>い</rt></ruby><ruby>形<rt>けい</rt></ruby>コンクリートブロック（<ruby>消<rt>しょう</rt></ruby><ruby>波<rt>は</rt></ruby>ブロック）による<ruby>消<rt>しょう</rt></ruby><ruby>波<rt>は</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về công trình tiêu sóng bằng khối bê tông dị hình (khối tiêu sóng) ở bờ biển, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>乱<rt>らん</rt></ruby><ruby>積<rt>づ</rt></ruby>みは，<ruby>層<rt>そう</rt></ruby><ruby>積<rt>づ</rt></ruby>みに<ruby>比<rt>くら</rt></ruby>べて<ruby>据<rt>すえ</rt></ruby><ruby>付<rt>つ</rt></ruby>けが<ruby>容<rt>よう</rt></ruby><ruby>易<rt>い</rt></ruby>であり，<ruby>据<rt>すえ</rt></ruby><ruby>付<rt>つ</rt></ruby>け<ruby>時<rt>じ</rt></ruby>は<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>性<rt>せい</rt></ruby>がよい。", "vi": "Xếp ngẫu nhiên lắp đặt dễ hơn xếp theo lớp, và khi lắp đặt có độ ổn định tốt."}, {"ja": "<ruby>乱<rt>らん</rt></ruby><ruby>積<rt>づ</rt></ruby>みは，<ruby>高<rt>たか</rt></ruby><ruby>波<rt>なみ</rt></ruby>を<ruby>受<rt>う</rt></ruby>けるたびに<ruby>沈<rt>ちん</rt></ruby><ruby>下<rt>か</rt></ruby>し，<ruby>徐<rt>じょ</rt></ruby><ruby>々<rt>じょ</rt></ruby>にブロックのかみ<ruby>合<rt>あ</rt></ruby>わせがよくなり<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>する。", "vi": "Xếp ngẫu nhiên bị lún mỗi lần chịu sóng lớn, các khối dần cài vào nhau tốt hơn và ổn định."}, {"ja": "<ruby>層<rt>そう</rt></ruby><ruby>積<rt>づ</rt></ruby>みは，<ruby>乱<rt>らん</rt></ruby><ruby>積<rt>づ</rt></ruby>みに<ruby>比<rt>くら</rt></ruby>べて<ruby>据<rt>すえ</rt></ruby><ruby>付<rt>つ</rt></ruby>けに<ruby>手<rt>て</rt></ruby><ruby>間<rt>ま</rt></ruby>がかかり，<ruby>海<rt>かい</rt></ruby><ruby>岸<rt>がん</rt></ruby><ruby>線<rt>せん</rt></ruby>の<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>等<rt>とう</rt></ruby>では<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>が<ruby>難<rt>むずか</rt></ruby>しい。", "vi": "Xếp theo lớp tốn công lắp đặt hơn xếp ngẫu nhiên, khó thi công ở các đoạn bờ cong…"}, {"ja": "<ruby>層<rt>そう</rt></ruby><ruby>積<rt>づ</rt></ruby>みは，<ruby>規<rt>き</rt></ruby><ruby>則<rt>そく</rt></ruby><ruby>正<rt>ただ</rt></ruby>しく<ruby>配<rt>はい</rt></ruby><ruby>列<rt>れつ</rt></ruby>する<ruby>積<rt>つ</rt></ruby>み<ruby>方<rt>かた</rt></ruby>で，<ruby>整<rt>せい</rt></ruby><ruby>然<rt>ぜん</rt></ruby>と<ruby>並<rt>なら</rt></ruby>び<ruby>外<rt>がい</rt></ruby><ruby>観<rt>かん</rt></ruby>が<ruby>美<rt>うつく</rt></ruby>しく<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>性<rt>せい</rt></ruby>がよい。", "vi": "Xếp theo lớp là cách xếp có quy luật, các khối thẳng hàng ngay ngắn, đẹp và ổn định tốt."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG phù hợp.
(1) Sai: xếp ngẫu nhiên (乱積み) dễ lắp đặt (đúng) nhưng NGAY KHI LẮP ĐẶT các khối chưa cài chặt vào nhau nên độ ổn định KÉM; chỉ sau khi chịu sóng, lún xuống thì mới ổn định dần (như ý (2)).
(2) Đúng: đây là đặc điểm của xếp ngẫu nhiên — lún dần và cài khớp tốt hơn sau nhiều lần chịu sóng lớn.
(3) Đúng: xếp theo lớp (層積み) phải đặt từng khối theo quy luật nên tốn công, khó làm ở đoạn bờ cong.
(4) Đúng: xếp theo lớp ngay ngắn, đẹp, ổn định tốt ngay từ đầu.
Từ vựng:
• 消波ブロック (しょうは): Khối tiêu sóng
• 乱積み (らんづみ): Xếp ngẫu nhiên
• 層積み (そうづみ): Xếp theo lớp
• 据付け (すえつけ): Lắp đặt
• かみ合わせ: Cài khớp',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 30);

-- No.31
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 31, '専門土木',
  'グラブ<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby><ruby>船<rt>せん</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công bằng tàu nạo vét gầu ngoạm (grab), mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>余<rt>よ</rt></ruby><ruby>掘<rt>ぼり</rt></ruby>は，<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>深<rt>しん</rt></ruby>より<ruby>浅<rt>あさ</rt></ruby>い<ruby>箇<rt>か</rt></ruby><ruby>所<rt>しょ</rt></ruby>を<ruby>残<rt>のこ</rt></ruby>さないために<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Nạo vét dư (đào sâu thêm) được thực hiện để không để sót chỗ nông hơn độ sâu nước thiết kế."}, {"ja": "<ruby>出<rt>で</rt></ruby><ruby>来<rt>き</rt></ruby><ruby>形<rt>がた</rt></ruby><ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby><ruby>測<rt>そく</rt></ruby><ruby>量<rt>りょう</rt></ruby>は，<ruby>音<rt>おん</rt></ruby><ruby>響<rt>きょう</rt></ruby><ruby>測<rt>そく</rt></ruby><ruby>深<rt>しん</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>等<rt>とう</rt></ruby>により，グラブ<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby><ruby>船<rt>せん</rt></ruby>が<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>にいる<ruby>間<rt>あいだ</rt></ruby>に<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Đo kiểm tra hình dạng hoàn thành được thực hiện bằng máy đo sâu hồi âm… trong khi tàu nạo vét gầu ngoạm còn ở công trường."}, {"ja": "グラブ<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby><ruby>船<rt>せん</rt></ruby>の<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>的<rt>てき</rt></ruby>な<ruby>船<rt>せん</rt></ruby><ruby>団<rt>だん</rt></ruby>は，グラブ<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby><ruby>船<rt>せん</rt></ruby>，<ruby>引<rt>ひき</rt></ruby><ruby>船<rt>ふね</rt></ruby>，<ruby>土<rt>ど</rt></ruby><ruby>運<rt>うん</rt></ruby><ruby>船<rt>せん</rt></ruby>，<ruby>揚<rt>よう</rt></ruby>びょう<ruby>船<rt>せん</rt></ruby>である。", "vi": "Đoàn tàu tiêu chuẩn của tàu nạo vét gầu ngoạm gồm: tàu nạo vét gầu ngoạm, tàu kéo, sà lan chở đất, tàu nhổ neo."}, {"ja": "グラブ<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby><ruby>船<rt>せん</rt></ruby>は，<ruby>岸<rt>がん</rt></ruby><ruby>壁<rt>ぺき</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby><ruby>前<rt>ぜん</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby>や<ruby>狭<rt>せま</rt></ruby>い<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>での<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby>には<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>できない。", "vi": "Tàu nạo vét gầu ngoạm không thể dùng để nạo vét trước mặt các công trình như tường bến, hoặc nạo vét ở nơi chật hẹp."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: tàu gầu ngoạm (グラブ浚渫船) thả gầu thẳng đứng nên nạo vét chính xác được ngay sát trước tường bến, kè… và ở nơi chật hẹp — đây là ưu điểm của nó.
(1) Đúng: nạo vét dư (余掘) để đảm bảo không còn chỗ nào nông hơn độ sâu thiết kế, vì đáy nạo vét không thể bằng phẳng tuyệt đối.
(2) Đúng: đo kiểm tra hoàn thành khi tàu còn ở hiện trường để nếu còn chỗ nông thì nạo vét bổ sung ngay.
(3) Đúng: tàu gầu ngoạm không tự hành nên đoàn tàu gồm tàu nạo vét, tàu kéo (引船), sà lan chở đất (土運船), tàu nhổ neo (揚びょう船).
Từ vựng:
• 浚渫 (しゅんせつ): Nạo vét
• 余掘 (よぼり): Nạo vét dư
• 出来形 (できがた): Hình dạng hoàn thành
• 音響測深機 (おんきょうそくしんき): Máy đo sâu hồi âm
• 岸壁 (がんぺき): Tường bến',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 31);

-- No.32
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 32, '専門土木',
  '<ruby>鉄<rt>てつ</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>における<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công đường ray trong công trình đường sắt, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "マクラギは，<ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>を<ruby>支<rt>し</rt></ruby><ruby>持<rt>じ</rt></ruby>するのに<ruby>十<rt>じゅう</rt></ruby><ruby>分<rt>ぶん</rt></ruby>な<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>を<ruby>有<rt>ゆう</rt></ruby>し，<ruby>耐<rt>たい</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>年<rt>ねん</rt></ruby><ruby>数<rt>すう</rt></ruby>が<ruby>長<rt>なが</rt></ruby>いものを<ruby>選<rt>せん</rt></ruby><ruby>定<rt>てい</rt></ruby>する。", "vi": "Tà vẹt được chọn loại đủ cường độ để đỡ tải trọng tàu và có tuổi thọ dài."}, {"ja": "<ruby>道<rt>どう</rt></ruby><ruby>床<rt>しょう</rt></ruby><ruby>内<rt>ない</rt></ruby>の<ruby>水<rt>みず</rt></ruby>を<ruby>速<rt>すみ</rt></ruby>やかに<ruby>排<rt>はい</rt></ruby><ruby>除<rt>じょ</rt></ruby>するために，<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>面<rt>めん</rt></ruby>を<ruby>水<rt>すい</rt></ruby><ruby>平<rt>へい</rt></ruby>に<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げる。", "vi": "Để nhanh chóng thoát nước trong lớp đá ba lát, mặt nền đường được hoàn thiện nằm ngang."}, {"ja": "<ruby>道<rt>どう</rt></ruby><ruby>床<rt>しょう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いる<ruby>砕<rt>さい</rt></ruby><ruby>石<rt>せき</rt></ruby>は，<ruby>強<rt>きょう</rt></ruby><ruby>固<rt>こ</rt></ruby>で<ruby>耐<rt>たい</rt></ruby><ruby>摩<rt>ま</rt></ruby><ruby>耗<rt>もう</rt></ruby><ruby>性<rt>せい</rt></ruby>に<ruby>優<rt>すぐ</rt></ruby>れたものを<ruby>選<rt>えら</rt></ruby>び，<ruby>念<rt>ねん</rt></ruby><ruby>入<rt>い</rt></ruby>りな<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めを<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Đá dăm dùng cho lớp ba lát phải chọn loại cứng, chống mài mòn tốt và được đầm nén kỹ."}, {"ja": "レール<ruby>継<rt>つぎ</rt></ruby><ruby>目<rt>め</rt></ruby><ruby>部<rt>ぶ</rt></ruby>の<ruby>遊<rt>ゆう</rt></ruby><ruby>間<rt>かん</rt></ruby>の<ruby>整<rt>せい</rt></ruby><ruby>正<rt>せい</rt></ruby>は，レール<ruby>伸<rt>しん</rt></ruby><ruby>縮<rt>しゅく</rt></ruby>が<ruby>著<rt>いちじる</rt></ruby>しい<ruby>夏<rt>か</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>冬<rt>とう</rt></ruby><ruby>期<rt>き</rt></ruby>に<ruby>先<rt>さき</rt></ruby><ruby>立<rt>だ</rt></ruby>ち<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>する。", "vi": "Việc điều chỉnh khe hở tại mối nối ray được thực hiện trước mùa hè và mùa đông là lúc ray co giãn mạnh."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: để thoát nhanh nước thấm xuống từ lớp ba lát (道床), mặt nền đường (路盤面) phải được hoàn thiện có độ dốc ngang (khoảng 3%) về hai bên, không làm nằm ngang.
(1) Đúng: tà vẹt (マクラギ) phải đủ cường độ đỡ tải trọng tàu truyền từ ray và có độ bền lâu.
(3) Đúng: đá ba lát phải cứng, chịu mài mòn để không bị vỡ vụn, và được đầm chặt để đường ray ổn định.
(4) Đúng: khe hở mối nối (遊間) được chỉnh trước mùa hè (ray giãn — tránh xô ray) và mùa đông (ray co — tránh khe quá rộng, gãy bu lông).
Từ vựng:
• 軌道 (きどう): Đường ray (kết cấu tầng trên)
• マクラギ: Tà vẹt
• 道床 (どうしょう): Lớp đá ba lát
• 路盤 (ろばん): Nền đường
• 遊間 (ゆうかん): Khe hở mối nối ray',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 32);

-- No.33
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 33, '専門土木',
  '<ruby>鉄<rt>てつ</rt></ruby><ruby>道<rt>どう</rt></ruby>（<ruby>在<rt>ざい</rt></ruby><ruby>来<rt>らい</rt></ruby><ruby>線<rt>せん</rt></ruby>）の<ruby>営<rt>えい</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>営<rt>えい</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>近<rt>きん</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>保<rt>ほ</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về biện pháp an toàn khi thi công trong phạm vi và gần tuyến đường sắt đang khai thác (tuyến thường), mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>重<rt>じゅう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby>の<ruby>近<rt>きん</rt></ruby><ruby>接<rt>せつ</rt></ruby>から<ruby>通<rt>つう</rt></ruby><ruby>過<rt>か</rt></ruby>の<ruby>完<rt>かん</rt></ruby><ruby>了<rt>りょう</rt></ruby>まで，<ruby>慎<rt>しん</rt></ruby><ruby>重<rt>ちょう</rt></ruby>に<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>する。", "vi": "Khi dùng máy móc hạng nặng, từ lúc tàu đến gần cho tới khi tàu đi qua hết thì làm việc thận trọng."}, {"ja": "<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>ごとに<ruby>専<rt>せん</rt></ruby><ruby>任<rt>にん</rt></ruby>の<ruby>者<rt>もの</rt></ruby>を<ruby>常<rt>じょう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>し，<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>により<ruby>複<rt>ふく</rt></ruby><ruby>数<rt>すう</rt></ruby><ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>する。", "vi": "Người quản lý thi công được bố trí chuyên trách, thường trực ở mỗi công trường; khi cần thì bố trí nhiều người."}, {"ja": "<ruby>見<rt>み</rt></ruby><ruby>通<rt>とお</rt></ruby>し<ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>できない<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は，<ruby>見<rt>み</rt></ruby><ruby>通<rt>とお</rt></ruby>し<ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>できる<ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>に<ruby>中<rt>ちゅう</rt></ruby><ruby>継<rt>けい</rt></ruby><ruby>見<rt>み</rt></ruby><ruby>張<rt>はり</rt></ruby><ruby>員<rt>いん</rt></ruby>を<ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>する。", "vi": "Khi không đảm bảo được tầm nhìn, bố trí người canh gác trung chuyển ở vị trí đảm bảo được tầm nhìn."}, {"ja": "<ruby>事<rt>じ</rt></ruby><ruby>故<rt>こ</rt></ruby><ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>等<rt>とう</rt></ruby>により<ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby><ruby>運<rt>うん</rt></ruby><ruby>行<rt>こう</rt></ruby>に<ruby>支<rt>し</rt></ruby><ruby>障<rt>しょう</rt></ruby>するおそれのある<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>直<rt>ただ</rt></ruby>ちに<ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>手<rt>て</rt></ruby><ruby>配<rt>はい</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Khi có nguy cơ cản trở chạy tàu do sự cố…, phải lập tức thực hiện biện pháp phòng vệ tàu."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG phù hợp.
(1) Sai: khi dùng máy móc hạng nặng, từ lúc tàu đến gần cho tới khi tàu đi qua hết phải TẠM DỪNG thi công (作業を一時中止), không phải "làm việc thận trọng". Máy có thể lấn vào giới hạn kiến trúc, gây tai nạn nghiêm trọng.
(2) Đúng: người quản lý thi công (工事管理者) phải chuyên trách, có mặt thường xuyên ở từng công trường.
(3) Đúng: khi người canh gác (見張員) không nhìn xa đủ, phải bố trí thêm người canh gác trung chuyển (中継見張員) để báo tin tàu đến kịp thời.
(4) Đúng: khi có sự cố có thể cản trở chạy tàu phải lập tức phòng vệ tàu (列車防護: báo hiệu dừng tàu…).
Từ vựng:
• 営業線 (えいぎょうせん): Tuyến đang khai thác
• 近接 (きんせつ): Gần kề
• 工事管理者 (こうじかんりしゃ): Người quản lý thi công
• 見張員 (みはりいん): Người canh gác
• 列車防護 (れっしゃぼうご): Phòng vệ tàu',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 33);

-- No.34
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 34, '専門土木',
  'シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về phương pháp khiên đào (shield), mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>土<rt>ど</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>式<rt>しき</rt></ruby>や<ruby>泥<rt>でい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>式<rt>しき</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>密<rt>みっ</rt></ruby><ruby>閉<rt>ぺい</rt></ruby><ruby>型<rt>がた</rt></ruby>シールドは，フード<ruby>部<rt>ぶ</rt></ruby>とガーダー<ruby>部<rt>ぶ</rt></ruby>が<ruby>隔<rt>かく</rt></ruby><ruby>壁<rt>へき</rt></ruby>で<ruby>仕<rt>し</rt></ruby><ruby>切<rt>き</rt></ruby>られている。", "vi": "Khiên kín như loại cân bằng áp lực đất, loại vữa sét… có phần chụp đầu và phần dầm được ngăn cách bằng vách ngăn."}, {"ja": "<ruby>泥<rt>でい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>式<rt>しき</rt></ruby>シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，ずりが<ruby>流<rt>りゅう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>輸<rt>ゆ</rt></ruby><ruby>送<rt>そう</rt></ruby>となるため，<ruby>泥<rt>でい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby>が<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>になる。", "vi": "Khiên vữa sét vận chuyển đất đào dạng dòng chảy nên cần thiết bị xử lý vữa sét."}, {"ja": "シールド<ruby>掘<rt>くっ</rt></ruby><ruby>進<rt>しん</rt></ruby><ruby>時<rt>じ</rt></ruby>は，<ruby>土<rt>ど</rt></ruby><ruby>質<rt>しつ</rt></ruby>や<ruby>土<rt>ど</rt></ruby><ruby>被<rt>かぶ</rt></ruby>り<ruby>等<rt>とう</rt></ruby>の<ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>に<ruby>留<rt>りゅう</rt></ruby><ruby>意<rt>い</rt></ruby>し，<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>を<ruby>取<rt>と</rt></ruby>り<ruby>込<rt>こ</rt></ruby>み<ruby>過<rt>す</rt></ruby>ぎないように<ruby>切<rt>きり</rt></ruby><ruby>羽<rt>は</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>を<ruby>図<rt>はか</rt></ruby>る。", "vi": "Khi đào khiên, chú ý thay đổi địa chất, chiều dày lớp phủ… và giữ ổn định gương đào để không lấy quá nhiều đất đào."}, {"ja": "シールド<ruby>掘<rt>くっ</rt></ruby><ruby>進<rt>しん</rt></ruby><ruby>後<rt>ご</rt></ruby>は，セグメント<ruby>外<rt>がい</rt></ruby><ruby>周<rt>しゅう</rt></ruby>に<ruby>空<rt>くう</rt></ruby><ruby>隙<rt>げき</rt></ruby>が<ruby>生<rt>しょう</rt></ruby>じるため，<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>後<rt>ご</rt></ruby>にモルタルを<ruby>注<rt>ちゅう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>する。", "vi": "Sau khi đào khiên, do sinh ra khe rỗng ở chu vi ngoài của tấm vỏ hầm (segment) nên bơm vữa sau khi nền đã ổn định."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: khe rỗng ở ngoài vỏ hầm (テールボイド) phải được bơm vữa lấp sau lưng (裏込め注入) ĐỒNG THỜI hoặc NGAY SAU khi khiên tiến lên, để không cho đất xung quanh sụt vào gây lún mặt đất. Chờ nền ổn định mới bơm là quá muộn.
(1) Đúng: khiên kín có vách ngăn (隔壁) giữa buồng đào phía trước (フード部) và phần dầm (ガーダー部), giữ áp lực ở buồng đào để ổn định gương.
(2) Đúng: khiên vữa sét (泥水式) bơm đất đào ra ngoài dạng bùn qua ống nên cần trạm xử lý tách bùn.
(3) Đúng: lấy quá nhiều đất sẽ làm mất ổn định gương đào và gây lún mặt đất, nên phải quản lý lượng đất đào.
Từ vựng:
• シールド工法: Phương pháp khiên đào
• 泥水 (でいすい): Vữa sét (bùn)
• 切羽 (きりは): Gương đào
• セグメント: Tấm vỏ hầm
• 空隙 (くうげき): Khe rỗng',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 34);

-- No.35
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 35, '専門土木',
  '<ruby>上<rt>じょう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>道<rt>どう</rt></ruby>の<ruby>管<rt>かん</rt></ruby><ruby>布<rt>ふ</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về lắp đặt đường ống cấp nước, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>管<rt>かん</rt></ruby>の<ruby>布<rt>ふ</rt></ruby><ruby>設<rt>せつ</rt></ruby>にあたっては，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>低<rt>てい</rt></ruby><ruby>所<rt>しょ</rt></ruby>から<ruby>高<rt>こう</rt></ruby><ruby>所<rt>しょ</rt></ruby>に<ruby>向<rt>む</rt></ruby>けて<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Khi lắp đặt ống, về nguyên tắc thực hiện từ chỗ thấp lên chỗ cao."}, {"ja": "<ruby>鋼<rt>こう</rt></ruby><ruby>管<rt>かん</rt></ruby>の<ruby>据<rt>すえ</rt></ruby><ruby>付<rt>つ</rt></ruby>けは，<ruby>管<rt>かん</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>のため<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>に<ruby>良<rt>りょう</rt></ruby><ruby>質<rt>しつ</rt></ruby>な<ruby>砕<rt>さい</rt></ruby><ruby>石<rt>せき</rt></ruby>を<ruby>敷<rt>し</rt></ruby>き<ruby>均<rt>なら</rt></ruby>して<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Lắp đặt ống thép: để bảo vệ thân ống, rải đá dăm tốt làm lớp móng."}, {"ja": "<ruby>埋<rt>うめ</rt></ruby><ruby>戻<rt>もど</rt></ruby>しは<ruby>片<rt>かた</rt></ruby><ruby>埋<rt>う</rt></ruby>めに<ruby>注<rt>ちゅう</rt></ruby><ruby>意<rt>い</rt></ruby>しながら，<ruby>現<rt>げん</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>と<ruby>同<rt>どう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>密<rt>みつ</rt></ruby><ruby>度<rt>ど</rt></ruby>になるように<ruby>締<rt>し</rt></ruby>め<ruby>固<rt>かた</rt></ruby>める。", "vi": "Lấp đất: chú ý tránh lấp lệch một bên, đầm để đạt độ chặt bằng hoặc cao hơn nền tự nhiên."}, {"ja": "<ruby>塩<rt>えん</rt></ruby><ruby>化<rt>か</rt></ruby>ビニル<ruby>管<rt>かん</rt></ruby>を<ruby>横<rt>よこ</rt></ruby><ruby>積<rt>づ</rt></ruby>みで<ruby>保<rt>ほ</rt></ruby><ruby>管<rt>かん</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は，<ruby>平<rt>ひら</rt></ruby><ruby>地<rt>ち</rt></ruby>に<ruby>積<rt>つ</rt></ruby>み<ruby>上<rt>あ</rt></ruby>げ<ruby>崩<rt>くず</rt></ruby>れないように<ruby>注<rt>ちゅう</rt></ruby><ruby>意<rt>い</rt></ruby>する。", "vi": "Khi bảo quản ống PVC xếp nằm ngang, xếp trên nền phẳng và chú ý để không bị đổ."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: móng đặt ống thép phải dùng CÁT tốt (良質な砂) rải phẳng. Đá dăm có cạnh sắc sẽ làm hỏng lớp sơn, lớp bọc chống ăn mòn của ống thép.
(1) Đúng: lắp từ chỗ thấp lên chỗ cao (đầu nối thường hướng lên dốc) để thuận lợi thoát nước, xả khí và ống ổn định.
(3) Đúng: lấp đều hai bên ống (tránh lấp lệch làm ống xê dịch) và đầm chặt từng lớp.
(4) Đúng: ống PVC nhẹ, dễ lăn và dễ biến dạng nên phải xếp trên nền phẳng, có chèn chống lăn, không xếp quá cao.
Từ vựng:
• 上水道 (じょうすいどう): Cấp nước
• 布設 (ふせつ): Lắp đặt (đường ống)
• 鋼管 (こうかん): Ống thép
• 埋戻し (うめもどし): Lấp đất
• 片埋め (かたうめ): Lấp lệch một bên',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 35);

-- No.36
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 36, '専門土木',
  '<ruby>下<rt>げ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>渠<rt>きょ</rt></ruby>の<ruby>更<rt>こう</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>するイ，ロの<ruby>説<rt>せつ</rt></ruby><ruby>明<rt>めい</rt></ruby>とその<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>名<rt>めい</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。
イ　<ruby>既<rt>き</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>渠<rt>きょ</rt></ruby>より<ruby>小<rt>ちい</rt></ruby>さな<ruby>管<rt>かん</rt></ruby><ruby>径<rt>けい</rt></ruby>で<ruby>工<rt>こう</rt></ruby><ruby>場<rt>じょう</rt></ruby><ruby>製<rt>せい</rt></ruby><ruby>作<rt>さく</rt></ruby>された<ruby>二<rt>に</rt></ruby><ruby>次<rt>じ</rt></ruby><ruby>製<rt>せい</rt></ruby><ruby>品<rt>ひん</rt></ruby>をけん<ruby>引<rt>いん</rt></ruby><ruby>挿<rt>そう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>し，<ruby>間<rt>かん</rt></ruby><ruby>隙<rt>げき</rt></ruby>にモルタル<ruby>等<rt>とう</rt></ruby>の<ruby>充<rt>じゅう</rt></ruby><ruby>塡<rt>てん</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>注<rt>ちゅう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>することで<ruby>更<rt>こう</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>渠<rt>きょ</rt></ruby>を<ruby>構<rt>こう</rt></ruby><ruby>築<rt>ちく</rt></ruby>する。
ロ　<ruby>硬<rt>こう</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>樹<rt>じゅ</rt></ruby><ruby>脂<rt>し</rt></ruby>を<ruby>含<rt>がん</rt></ruby><ruby>浸<rt>しん</rt></ruby>させた<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>や<ruby>熱<rt>ねつ</rt></ruby><ruby>可<rt>か</rt></ruby><ruby>塑<rt>そ</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>樹<rt>じゅ</rt></ruby><ruby>脂<rt>し</rt></ruby>で<ruby>成<rt>せい</rt></ruby><ruby>形<rt>けい</rt></ruby>した<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>をマンホールから<ruby>引<rt>ひ</rt></ruby>き<ruby>込<rt>こ</rt></ruby>み，<ruby>加<rt>か</rt></ruby><ruby>圧<rt>あつ</rt></ruby>し，<ruby>拡<rt>かく</rt></ruby><ruby>張<rt>ちょう</rt></ruby>・<ruby>圧<rt>あっ</rt></ruby><ruby>着<rt>ちゃく</rt></ruby><ruby>後<rt>ご</rt></ruby>，<ruby>硬<rt>こう</rt></ruby><ruby>化<rt>か</rt></ruby>や<ruby>冷<rt>れい</rt></ruby><ruby>却<rt>きゃく</rt></ruby><ruby>固<rt>こ</rt></ruby><ruby>化<rt>か</rt></ruby>することで<ruby>更<rt>こう</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>渠<rt>きょ</rt></ruby>を<ruby>構<rt>こう</rt></ruby><ruby>築<rt>ちく</rt></ruby>する。',
  'Tổ hợp nào giữa mô tả イ, ロ về phương pháp cải tạo (phục hồi) cống thoát nước và tên phương pháp là phù hợp?
イ: Kéo luồn vào cống hiện hữu một ống thành phẩm chế tạo sẵn tại nhà máy có đường kính nhỏ hơn, rồi bơm vữa… vào khe hở để tạo ống cống phục hồi.
ロ: Kéo vật liệu ngấm nhựa đóng rắn hoặc vật liệu tạo hình từ nhựa nhiệt dẻo từ hố ga vào, tạo áp lực để giãn nở – ép sát, sau đó đóng rắn hoặc làm nguội đông cứng để tạo ống cống phục hồi.',
  '[{"ja": "イ：さや<ruby>管<rt>かん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　ロ：<ruby>製<rt>せい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "イ: Phương pháp ống lồng　ロ: Phương pháp chế tạo ống tại chỗ"}, {"ja": "イ：<ruby>形<rt>けい</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　ロ：<ruby>製<rt>せい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "イ: Phương pháp tạo hình　ロ: Phương pháp chế tạo ống tại chỗ"}, {"ja": "イ：<ruby>製<rt>せい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　ロ：<ruby>形<rt>けい</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "イ: Phương pháp chế tạo ống tại chỗ　ロ: Phương pháp tạo hình"}, {"ja": "イ：さや<ruby>管<rt>かん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　ロ：<ruby>形<rt>けい</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "イ: Phương pháp ống lồng　ロ: Phương pháp tạo hình"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp phù hợp.
イ = Phương pháp ống lồng (さや管工法): luồn ống thành phẩm (ống nhựa, ống composite…) có đường kính nhỏ hơn vào trong cống cũ, rồi bơm vữa lấp khe hở giữa hai ống.
ロ = Phương pháp tạo hình (形成工法): kéo ống mềm ngấm nhựa đóng rắn (hoặc ống nhựa nhiệt dẻo) vào cống cũ, dùng áp lực khí/nước làm phồng ép sát vào thành cống, rồi đóng rắn bằng nhiệt, tia UV hoặc làm nguội.
Phương pháp chế tạo ống tại chỗ (製管工法): quấn dải nhựa có gân thành ống xoắn ngay trong cống cũ, rồi bơm vữa vào khe hở — không khớp với mô tả イ (ống thành phẩm nhà máy) hay ロ.
→ (1), (2), (3) đều có ít nhất một vế dùng 製管工法 hoặc đảo vị trí nên sai.
Từ vựng:
• 管渠 (かんきょ): Cống thoát nước
• 更生工法 (こうせいこうほう): Phương pháp phục hồi (cải tạo) ống
• さや管 (さやかん): Ống lồng
• 含浸 (がんしん): Ngấm
• 熱可塑性樹脂 (ねつかそせいじゅし): Nhựa nhiệt dẻo',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 36);

-- No.37
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 37, '法規',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>，<ruby>休<rt>きゅう</rt></ruby><ruby>憩<rt>けい</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>休<rt>きゅう</rt></ruby><ruby>暇<rt>か</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Theo Luật Tiêu chuẩn Lao động, trong các mô tả về thời gian làm việc, nghỉ giải lao và nghỉ phép, mô tả nào SAI?',
  '[{"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として，<ruby>休<rt>きゅう</rt></ruby><ruby>憩<rt>けい</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>の<ruby>途<rt>と</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>に<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>ごとに<ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>刻<rt>こく</rt></ruby>を<ruby>変<rt>か</rt></ruby>えて<ruby>与<rt>あた</rt></ruby>えることができる。", "vi": "Về nguyên tắc, người sử dụng lao động có thể cho nghỉ giải lao giữa giờ làm việc với thời điểm bắt đầu khác nhau cho từng người lao động."}, {"ja": "<ruby>雇<rt>やとい</rt></ruby><ruby>入<rt>い</rt></ruby>れの<ruby>日<rt>ひ</rt></ruby>から6 <ruby>箇<rt>か</rt></ruby><ruby>月<rt>げつ</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>継<rt>けい</rt></ruby><ruby>続<rt>ぞく</rt></ruby><ruby>勤<rt>きん</rt></ruby><ruby>務<rt>む</rt></ruby>し<ruby>全<rt>ぜん</rt></ruby><ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>日<rt>び</rt></ruby>の8 <ruby>割<rt>わり</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>出<rt>しゅっ</rt></ruby><ruby>勤<rt>きん</rt></ruby>した<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>対<rt>たい</rt></ruby>して，<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，10 <ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>日<rt>び</rt></ruby>の<ruby>有<rt>ゆう</rt></ruby><ruby>給<rt>きゅう</rt></ruby><ruby>休<rt>きゅう</rt></ruby><ruby>暇<rt>か</rt></ruby>を<ruby>与<rt>あた</rt></ruby>えなければならない。", "vi": "Với người lao động làm việc liên tục 6 tháng kể từ ngày tuyển dụng và đi làm từ 80% tổng số ngày làm việc trở lên, người sử dụng lao động phải cho 10 ngày nghỉ phép có lương."}, {"ja": "<ruby>災<rt>さい</rt></ruby><ruby>害<rt>がい</rt></ruby>その<ruby>他<rt>た</rt></ruby><ruby>避<rt>さ</rt></ruby>けることのできない<ruby>事<rt>じ</rt></ruby><ruby>由<rt>ゆう</rt></ruby>によって，<ruby>臨<rt>りん</rt></ruby><ruby>時<rt>じ</rt></ruby>の<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>がある<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>行<rt>ぎょう</rt></ruby><ruby>政<rt>せい</rt></ruby><ruby>官<rt>かん</rt></ruby><ruby>庁<rt>ちょう</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>を<ruby>受<rt>う</rt></ruby>けて，<ruby>法<rt>ほう</rt></ruby><ruby>令<rt>れい</rt></ruby>で<ruby>定<rt>さだ</rt></ruby>められた<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>延<rt>えん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>することができる。", "vi": "Khi có nhu cầu tạm thời do thiên tai hoặc lý do bất khả kháng khác, người sử dụng lao động có thể kéo dài thời gian làm việc quy định theo luật sau khi được cơ quan hành chính cho phép."}, {"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>休<rt>きゅう</rt></ruby><ruby>憩<rt>けい</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>除<rt>のぞ</rt></ruby>き1<ruby>週<rt>しゅう</rt></ruby><ruby>間<rt>かん</rt></ruby>について40 <ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>超<rt>こ</rt></ruby>えて，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby>させてはならない。", "vi": "Về nguyên tắc, người sử dụng lao động không được bắt người lao động làm việc quá 40 giờ một tuần, không tính thời gian nghỉ giải lao."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả SAI.
(1) Sai: về nguyên tắc, thời gian nghỉ giải lao phải được cho ĐỒNG LOẠT (一斉に) cho tất cả người lao động (Điều 34 Luật Tiêu chuẩn Lao động). Chỉ khi có thoả thuận bằng văn bản với công đoàn/đại diện người lao động thì mới được cho nghỉ lệch giờ.
(2) Đúng: điều kiện phát sinh nghỉ phép năm có lương: làm liên tục 6 tháng + đi làm ≥ 80% → 10 ngày (Điều 39).
(3) Đúng: trường hợp thiên tai… có thể kéo dài giờ làm, làm ngày nghỉ khi được cơ quan hành chính cho phép (nếu quá gấp thì báo cáo sau) (Điều 33).
(4) Đúng: giờ làm việc theo luật: không quá 40 giờ/tuần, 8 giờ/ngày (Điều 32).
Từ vựng:
• 労働基準法 (ろうどうきじゅんほう): Luật Tiêu chuẩn Lao động
• 使用者 (しようしゃ): Người sử dụng lao động
• 休憩時間 (きゅうけいじかん): Thời gian nghỉ giải lao
• 有給休暇 (ゆうきゅうきゅうか): Nghỉ phép có lương
• 行政官庁 (ぎょうせいかんちょう): Cơ quan hành chính',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 37);

-- No.38
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 38, '法規',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>災<rt>さい</rt></ruby><ruby>害<rt>がい</rt></ruby><ruby>補<rt>ほ</rt></ruby><ruby>償<rt>しょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  'Theo Luật Tiêu chuẩn Lao động, trong các mô tả về bồi thường tai nạn lao động, mô tả nào ĐÚNG?',
  '[{"ja": "<ruby>療<rt>りょう</rt></ruby><ruby>養<rt>よう</rt></ruby><ruby>補<rt>ほ</rt></ruby><ruby>償<rt>しょう</rt></ruby>を<ruby>受<rt>う</rt></ruby>ける<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が，<ruby>療<rt>りょう</rt></ruby><ruby>養<rt>よう</rt></ruby><ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby><ruby>後<rt>ご</rt></ruby>，<ruby>所<rt>しょ</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>年<rt>ねん</rt></ruby><ruby>数<rt>すう</rt></ruby>を<ruby>経<rt>けい</rt></ruby><ruby>過<rt>か</rt></ruby>しても<ruby>疾<rt>しっ</rt></ruby><ruby>病<rt>ぺい</rt></ruby>がなおらない<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>には，<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，その<ruby>後<rt>ご</rt></ruby>の<ruby>一<rt>いっ</rt></ruby><ruby>切<rt>さい</rt></ruby>の<ruby>補<rt>ほ</rt></ruby><ruby>償<rt>しょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなくてもよい。", "vi": "Nếu người lao động đang nhận bồi thường điều trị mà sau một số năm quy định kể từ khi bắt đầu điều trị vẫn chưa khỏi bệnh, người sử dụng lao động có thể không phải bồi thường gì sau đó nữa."}, {"ja": "<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>負<rt>ふ</rt></ruby><ruby>傷<rt>しょう</rt></ruby>し<ruby>治<rt>なお</rt></ruby>った<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>に，その<ruby>身<rt>しん</rt></ruby><ruby>体<rt>たい</rt></ruby>に<ruby>障<rt>しょう</rt></ruby><ruby>害<rt>がい</rt></ruby>が<ruby>存<rt>そん</rt></ruby>するときは，<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，その<ruby>障<rt>しょう</rt></ruby><ruby>害<rt>がい</rt></ruby>が<ruby>重<rt>じゅう</rt></ruby><ruby>度<rt>ど</rt></ruby>な<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>に<ruby>限<rt>かぎ</rt></ruby>り，<ruby>障<rt>しょう</rt></ruby><ruby>害<rt>がい</rt></ruby><ruby>補<rt>ほ</rt></ruby><ruby>償<rt>しょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Khi người lao động bị thương do công việc đã khỏi nhưng còn khuyết tật trên cơ thể, người sử dụng lao động chỉ phải bồi thường khuyết tật khi khuyết tật đó nặng."}, {"ja": "<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>負<rt>ふ</rt></ruby><ruby>傷<rt>しょう</rt></ruby>し，<ruby>又<rt>また</rt></ruby>は<ruby>疾<rt>しっ</rt></ruby><ruby>病<rt>ぺい</rt></ruby>にかかった<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>の<ruby>補<rt>ほ</rt></ruby><ruby>償<rt>しょう</rt></ruby>を<ruby>受<rt>う</rt></ruby>ける<ruby>権<rt>けん</rt></ruby><ruby>利<rt>り</rt></ruby>は，これを<ruby>譲<rt>じょう</rt></ruby><ruby>渡<rt>と</rt></ruby>し，<ruby>又<rt>また</rt></ruby>は<ruby>差<rt>さ</rt></ruby>し<ruby>押<rt>おさ</rt></ruby>えてはならない。", "vi": "Quyền được nhận bồi thường khi người lao động bị thương hoặc mắc bệnh do công việc không được chuyển nhượng hoặc bị kê biên."}, {"ja": "<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>重<rt>じゅう</rt></ruby><ruby>大<rt>だい</rt></ruby>な<ruby>過<rt>か</rt></ruby><ruby>失<rt>しつ</rt></ruby>によって<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>負<rt>ふ</rt></ruby><ruby>傷<rt>しょう</rt></ruby>し，かつ<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>がその<ruby>過<rt>か</rt></ruby><ruby>失<rt>しつ</rt></ruby>について<ruby>行<rt>ぎょう</rt></ruby><ruby>政<rt>せい</rt></ruby><ruby>官<rt>かん</rt></ruby><ruby>庁<rt>ちょう</rt></ruby>に<ruby>届<rt>とどけ</rt></ruby><ruby>出<rt>で</rt></ruby>た<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>には，<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は<ruby>障<rt>しょう</rt></ruby><ruby>害<rt>がい</rt></ruby><ruby>補<rt>ほ</rt></ruby><ruby>償<rt>しょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなくてもよい。", "vi": "Nếu người lao động bị thương do công việc vì lỗi nặng của mình và người sử dụng lao động đã báo cáo lỗi đó với cơ quan hành chính thì người sử dụng lao động có thể không phải bồi thường khuyết tật."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả ĐÚNG.
(3) Đúng: quyền nhận bồi thường không được chuyển nhượng hay kê biên, và cũng không thay đổi khi người lao động nghỉ việc (Điều 83).
(1) Sai: nếu sau 3 năm kể từ khi bắt đầu điều trị mà chưa khỏi, người sử dụng lao động có thể trả bồi thường một lần (打切補償, 1.200 ngày lương bình quân) thì sau đó không phải bồi thường nữa. Không phải tự nhiên được miễn mọi bồi thường (Điều 81).
(2) Sai: bồi thường khuyết tật (障害補償) được trả theo mức độ khuyết tật quy định trong bảng phân cấp, không chỉ khi khuyết tật nặng (Điều 77).
(4) Sai: khi người lao động có lỗi nặng và người sử dụng lao động được cơ quan hành chính CÔNG NHẬN (認定) lỗi đó thì có thể không phải bồi thường nghỉ việc (休業補償) hoặc bồi thường khuyết tật. Chỉ "báo cáo" (届出) thì không đủ (Điều 78).
Từ vựng:
• 災害補償 (さいがいほしょう): Bồi thường tai nạn lao động
• 療養補償 (りょうようほしょう): Bồi thường điều trị
• 障害補償 (しょうがいほしょう): Bồi thường khuyết tật
• 譲渡 (じょうと): Chuyển nhượng
• 差し押え (さしおさえ): Kê biên',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 38);

-- No.39
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 39, '法規',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>選<rt>せん</rt></ruby><ruby>任<rt>にん</rt></ruby>を<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>とする<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  'Theo Luật An toàn và Vệ sinh Lao động, trong các mô tả về công việc cần phải chỉ định người chỉ huy công việc (作業主任者), mô tả nào ĐÚNG?',
  '[{"ja": "<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>高<rt>たか</rt></ruby>さが1 m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>地<rt>じ</rt></ruby><ruby>山<rt>やま</rt></ruby>の<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc đào đất tự nhiên có chiều cao mặt đào từ 1 m trở lên"}, {"ja": "<ruby>土<rt>ど</rt></ruby><ruby>止<rt>ど</rt></ruby>め<ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>切<rt>き</rt></ruby>りばり<ruby>又<rt>また</rt></ruby>は<ruby>腹<rt>はら</rt></ruby><ruby>起<rt>おこ</rt></ruby>しの<ruby>取<rt>とり</rt></ruby><ruby>付<rt>つ</rt></ruby>け<ruby>又<rt>また</rt></ruby>は<ruby>取<rt>と</rt></ruby>り<ruby>外<rt>はず</rt></ruby>しの<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc lắp đặt hoặc tháo dỡ thanh chống ngang hoặc dầm vành (waling) của hệ chống đỡ chắn đất"}, {"ja": "<ruby>橋<rt>きょう</rt></ruby><ruby>梁<rt>りょう</rt></ruby>の<ruby>下<rt>か</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>であって，<ruby>金<rt>きん</rt></ruby><ruby>属<rt>ぞく</rt></ruby><ruby>製<rt>せい</rt></ruby>の<ruby>部<rt>ぶ</rt></ruby><ruby>材<rt>ざい</rt></ruby>で<ruby>構<rt>こう</rt></ruby><ruby>成<rt>せい</rt></ruby>されるものの<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby>，<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>変<rt>へん</rt></ruby><ruby>更<rt>こう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc lắp dựng, phá dỡ hoặc thay đổi kết cấu phần dưới của cầu được cấu tạo bằng cấu kiện kim loại"}, {"ja": "<ruby>既<rt>き</rt></ruby><ruby>製<rt>せい</rt></ruby>コンクリート<ruby>杭<rt>ぐい</rt></ruby>の<ruby>杭<rt>くい</rt></ruby><ruby>打<rt>う</rt></ruby>ちの<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc đóng cọc bê tông đúc sẵn"}]'::jsonb,
  1,
  'Đáp án (2) là mô tả ĐÚNG.
(2) Đúng: lắp đặt/tháo dỡ thanh chống (切りばり) hoặc dầm vành (腹起し) của hệ chống đỡ chắn đất phải chỉ định 「土止め支保工作業主任者」.
(1) Sai: phải chỉ định người chỉ huy đào đất (地山の掘削作業主任者) khi chiều cao mặt đào từ 2 m trở lên, không phải 1 m.
(3) Sai: lắp dựng… cầu thép cần người chỉ huy khi là kết cấu PHẦN TRÊN (上部構造) của cầu bằng kim loại, có chiều cao từ 5 m trở lên hoặc nhịp cầu từ 30 m trở lên.
(4) Sai: đóng cọc bê tông đúc sẵn không phải là công việc bắt buộc chỉ định người chỉ huy công việc.
Từ vựng:
• 労働安全衛生法 (ろうどうあんぜんえいせいほう): Luật An toàn và Vệ sinh Lao động
• 作業主任者 (さぎょうしゅにんしゃ): Người chỉ huy công việc
• 地山 (じやま): Đất tự nhiên
• 切りばり (きりばり): Thanh chống ngang
• 腹起し (はらおこし): Dầm vành (waling)',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 39);

-- No.40
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 40, '法規',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>元<rt>もと</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>の<ruby>義<rt>ぎ</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby>の<ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Theo Luật Xây dựng (建設業法), trong các mô tả về nghĩa vụ của nhà thầu chính và đảm bảo kỹ thuật thi công, mô tả nào SAI?',
  '[{"ja": "<ruby>元<rt>もと</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>は，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>を<ruby>定<rt>さだ</rt></ruby>めるときは，あらかじめ<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>の<ruby>意<rt>い</rt></ruby><ruby>見<rt>けん</rt></ruby>を<ruby>聞<rt>き</rt></ruby>かなければならない。", "vi": "Khi quyết định phương pháp thi công, nhà thầu chính phải hỏi ý kiến nhà thầu phụ trước."}, {"ja": "<ruby>元<rt>もと</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>は，<ruby>公<rt>こう</rt></ruby><ruby>共<rt>きょう</rt></ruby><ruby>性<rt>せい</rt></ruby>のある<ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>重<rt>じゅう</rt></ruby><ruby>要<rt>よう</rt></ruby>な<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>である<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>代<rt>だい</rt></ruby><ruby>金<rt>きん</rt></ruby>の<ruby>額<rt>がく</rt></ruby>にかかわらず，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>ごとに<ruby>専<rt>せん</rt></ruby><ruby>任<rt>にん</rt></ruby>の<ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>監<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby>を<ruby>置<rt>お</rt></ruby>かなければならない。", "vi": "Với công trình quan trọng liên quan đến công trình công cộng, bất kể giá trị hợp đồng, nhà thầu chính phải bố trí kỹ sư chủ nhiệm hoặc kỹ sư giám sát chuyên trách tại mỗi công trường."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>従<rt>じゅう</rt></ruby><ruby>事<rt>じ</rt></ruby>する<ruby>者<rt>しゃ</rt></ruby>は，<ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>監<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby>がその<ruby>職<rt>しょく</rt></ruby><ruby>務<rt>む</rt></ruby>として<ruby>行<rt>おこな</rt></ruby>う<ruby>指<rt>し</rt></ruby><ruby>導<rt>どう</rt></ruby>に<ruby>従<rt>したが</rt></ruby>わなければならない。", "vi": "Người tham gia thi công công trình xây dựng phải tuân theo chỉ đạo do kỹ sư chủ nhiệm hoặc kỹ sư giám sát thực hiện trong phạm vi nhiệm vụ của họ."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>担<rt>にな</rt></ruby>い<ruby>手<rt>て</rt></ruby>の<ruby>育<rt>いく</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>その<ruby>他<rt>た</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby>の<ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>に<ruby>努<rt>つと</rt></ruby>めなければならない。", "vi": "Doanh nghiệp xây dựng phải nỗ lực đào tạo, đảm bảo nguồn nhân lực xây dựng và đảm bảo kỹ thuật thi công khác."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả SAI.
(2) Sai: với công trình quan trọng liên quan đến công trình công cộng, kỹ sư chủ nhiệm (主任技術者) hoặc kỹ sư giám sát (監理技術者) chỉ phải CHUYÊN TRÁCH (専任) khi giá trị hợp đồng từ 45 triệu yên trở lên (công trình nhà ở trọn gói từ 90 triệu yên) — không phải "bất kể giá trị hợp đồng".
(1) Đúng: nhà thầu chính phải hỏi ý kiến nhà thầu phụ trước khi quyết định các việc cần thiết cho thi công như quy trình, phương pháp thi công (Điều 24-2).
(3) Đúng: người tham gia thi công phải tuân theo chỉ đạo của kỹ sư chủ nhiệm/giám sát (Điều 26-4).
(4) Đúng: doanh nghiệp xây dựng phải nỗ lực đào tạo, đảm bảo nhân lực và kỹ thuật thi công (Điều 25-27).
Từ vựng:
• 建設業法 (けんせつぎょうほう): Luật Xây dựng (Luật kinh doanh xây dựng)
• 元請負人 (もとうけおいにん): Nhà thầu chính
• 下請負人 (したうけおいにん): Nhà thầu phụ
• 主任技術者 (しゅにんぎじゅつしゃ): Kỹ sư chủ nhiệm
• 監理技術者 (かんりぎじゅつしゃ): Kỹ sư giám sát
• 専任 (せんにん): Chuyên trách',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 40);

-- No.41
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 41, '法規',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>における<ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>監<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>職<rt>しょく</rt></ruby><ruby>務<rt>む</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Theo Luật Xây dựng, trong các mô tả về nhiệm vụ của kỹ sư chủ nhiệm và kỹ sư giám sát tại công trường, mô tả nào SAI?',
  '[{"ja": "<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>従<rt>じゅう</rt></ruby><ruby>事<rt>じ</rt></ruby>する<ruby>者<rt>しゃ</rt></ruby>の<ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>指<rt>し</rt></ruby><ruby>導<rt>どう</rt></ruby><ruby>監<rt>かん</rt></ruby><ruby>督<rt>とく</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Phải chỉ đạo, giám sát về mặt kỹ thuật đối với người tham gia thi công công trình đó."}, {"ja": "<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Phải quản lý tiến độ của công trình đó."}, {"ja": "<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby><ruby>書<rt>しょ</rt></ruby>の<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Phải lập văn bản hợp đồng thầu phụ của công trình đó."}, {"ja": "<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Phải quản lý chất lượng của công trình đó."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả SAI.
(3) Sai: lập hợp đồng thầu phụ (下請契約書) là công việc của doanh nghiệp (bộ phận hợp đồng, người đại diện), không phải nhiệm vụ của kỹ sư chủ nhiệm/giám sát theo luật.
Theo Điều 26-4 Luật Xây dựng, nhiệm vụ của kỹ sư chủ nhiệm và kỹ sư giám sát gồm: lập kế hoạch thi công, quản lý tiến độ (工程管理), quản lý chất lượng (品質管理) và các quản lý kỹ thuật khác, cùng với chỉ đạo, giám sát kỹ thuật (技術上の指導監督) cho người tham gia thi công.
→ (1), (2), (4) Đúng.
Từ vựng:
• 職務 (しょくむ): Nhiệm vụ
• 指導監督 (しどうかんとく): Chỉ đạo, giám sát
• 工程管理 (こうていかんり): Quản lý tiến độ
• 品質管理 (ひんしつかんり): Quản lý chất lượng
• 下請契約 (したうけけいやく): Hợp đồng thầu phụ',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 41);

-- No.42
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 42, '法規',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>において，<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>を<strong><ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>としないもの</strong>はどれか。',
  'Theo Luật Sông ngòi, trong khu vực sông, việc nào KHÔNG cần giấy phép của cơ quan quản lý sông?',
  '[{"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>の<ruby>農<rt>のう</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby>において，<ruby>機<rt>き</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>維<rt>い</rt></ruby><ruby>持<rt>じ</rt></ruby>のために<ruby>取<rt>しゅ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>口<rt>こう</rt></ruby><ruby>付<rt>ふ</rt></ruby><ruby>近<rt>きん</rt></ruby>の<ruby>堆<rt>たい</rt></ruby><ruby>積<rt>せき</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>を<ruby>排<rt>はい</rt></ruby><ruby>除<rt>じょ</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>", "vi": "Loại bỏ đất cát bồi lắng gần cửa lấy nước tại công trình nông nghiệp trong khu vực sông để duy trì chức năng"}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>の<ruby>民<rt>みん</rt></ruby><ruby>有<rt>ゆう</rt></ruby><ruby>地<rt>ち</rt></ruby>において，<ruby>堆<rt>たい</rt></ruby><ruby>積<rt>せき</rt></ruby>した<ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>を<ruby>採<rt>さい</rt></ruby><ruby>取<rt>しゅ</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>", "vi": "Khai thác đất cát bồi lắng trên đất tư nhân trong khu vực sông"}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>の<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby>において，<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>を<ruby>横<rt>おう</rt></ruby><ruby>断<rt>だん</rt></ruby>する<ruby>下<rt>げ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>管<rt>かん</rt></ruby>を<ruby>推<rt>すい</rt></ruby><ruby>進<rt>しん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>にて<ruby>新<rt>しん</rt></ruby><ruby>設<rt>せつ</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>", "vi": "Xây mới ống thoát nước thải băng qua sông dưới lòng đất khu vực sông bằng phương pháp kích đẩy ống"}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>の<ruby>上<rt>じょう</rt></ruby><ruby>空<rt>くう</rt></ruby>において，<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>を<ruby>横<rt>おう</rt></ruby><ruby>断<rt>だん</rt></ruby>する<ruby>送<rt>そう</rt></ruby><ruby>電<rt>でん</rt></ruby><ruby>線<rt>せん</rt></ruby>を<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>", "vi": "Kéo dây tải điện băng qua sông trên không phận khu vực sông"}]'::jsonb,
  0,
  'Đáp án (1) là việc KHÔNG cần giấy phép.
(1) Đúng (không cần phép): việc loại bỏ đất cát bồi lắng ở cửa lấy nước để duy trì chức năng của công trình đã được cấp phép được xem là công việc bảo trì thông thường, không cần xin phép khai thác đất cát.
(2) Cần phép: khai thác đất cát trong khu vực sông (kể cả trên đất tư nhân) cần giấy phép khai thác đất cát… (Điều 25).
(3) Cần phép: chiếm dụng đất (dưới lòng đất) và xây mới công trình trong khu vực sông cần giấy phép chiếm dụng đất (Điều 24) và giấy phép xây dựng công trình (Điều 26).
(4) Cần phép: không phận phía trên khu vực sông cũng thuộc phạm vi quản lý; dây điện băng qua sông cần giấy phép chiếm dụng đất và xây dựng công trình.
Từ vựng:
• 河川法 (かせんほう): Luật Sông ngòi
• 河川区域 (かせんくいき): Khu vực sông
• 河川管理者 (かせんかんりしゃ): Cơ quan quản lý sông
• 堆積土砂 (たいせきどしゃ): Đất cát bồi lắng
• 推進工法 (すいしんこうほう): Phương pháp kích đẩy ống',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 42);

-- No.43
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 43, '法規',
  '<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby>の<ruby>用<rt>よう</rt></ruby><ruby>語<rt>ご</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả về thuật ngữ của Luật Tiêu chuẩn Xây dựng (建築基準法), mô tả nào SAI?',
  '[{"ja": "<ruby>容<rt>よう</rt></ruby><ruby>積<rt>せき</rt></ruby><ruby>率<rt>りつ</rt></ruby>とは，<ruby>敷<rt>しき</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>積<rt>せき</rt></ruby>の<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>延<rt>の</rt></ruby>べ<ruby>面<rt>めん</rt></ruby><ruby>積<rt>せき</rt></ruby>に<ruby>対<rt>たい</rt></ruby>する<ruby>割<rt>わり</rt></ruby><ruby>合<rt>あい</rt></ruby>をいう。", "vi": "Hệ số sử dụng đất (容積率) là tỉ lệ của diện tích khu đất so với tổng diện tích sàn của công trình."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>とは，<ruby>土<rt>と</rt></ruby><ruby>地<rt>ち</rt></ruby>に<ruby>定<rt>てい</rt></ruby><ruby>着<rt>ちゃく</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>のうち，<ruby>屋<rt>や</rt></ruby><ruby>根<rt>ね</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>柱<rt>はしら</rt></ruby><ruby>若<rt>も</rt></ruby>しくは<ruby>壁<rt>かべ</rt></ruby>を<ruby>有<rt>ゆう</rt></ruby>するもの，これに<ruby>附<rt>ふ</rt></ruby><ruby>属<rt>ぞく</rt></ruby>する<ruby>門<rt>もん</rt></ruby><ruby>若<rt>も</rt></ruby>しくは<ruby>塀<rt>へい</rt></ruby><ruby>等<rt>とう</rt></ruby>をいう。", "vi": "Công trình kiến trúc là công trình gắn liền với đất, có mái và cột hoặc tường, cùng cổng hoặc hàng rào đi kèm…"}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby>とは，<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>に<ruby>設<rt>もう</rt></ruby>ける<ruby>電<rt>でん</rt></ruby><ruby>気<rt>き</rt></ruby>，ガス，<ruby>給<rt>きゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>，<ruby>排<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby>，<ruby>換<rt>かん</rt></ruby><ruby>気<rt>き</rt></ruby>，<ruby>暖<rt>だん</rt></ruby><ruby>房<rt>ぼう</rt></ruby>，<ruby>冷<rt>れい</rt></ruby><ruby>房<rt>ぼう</rt></ruby>，<ruby>消<rt>しょう</rt></ruby><ruby>火<rt>か</rt></ruby>，<ruby>排<rt>はい</rt></ruby><ruby>煙<rt>えん</rt></ruby><ruby>若<rt>も</rt></ruby>しくは<ruby>汚<rt>お</rt></ruby><ruby>物<rt>ぶつ</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby>の<ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>煙<rt>えん</rt></ruby><ruby>突<rt>とつ</rt></ruby>，<ruby>昇<rt>しょう</rt></ruby><ruby>降<rt>こう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>若<rt>も</rt></ruby>しくは<ruby>避<rt>ひ</rt></ruby><ruby>雷<rt>らい</rt></ruby><ruby>針<rt>しん</rt></ruby>をいう。", "vi": "Thiết bị công trình là các thiết bị điện, gas, cấp nước, thoát nước, thông gió, sưởi, làm lạnh, chữa cháy, hút khói, xử lý chất thải hoặc ống khói, thang máy, cột thu lôi lắp trong công trình."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby>とは，<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>を<ruby>新<rt>しん</rt></ruby><ruby>築<rt>ちく</rt></ruby>し，<ruby>増<rt>ぞう</rt></ruby><ruby>築<rt>ちく</rt></ruby>し，<ruby>改<rt>かい</rt></ruby><ruby>築<rt>ちく</rt></ruby>し，<ruby>又<rt>また</rt></ruby>は<ruby>移<rt>い</rt></ruby><ruby>転<rt>てん</rt></ruby>することをいう。", "vi": "Xây dựng là việc xây mới, mở rộng, cải tạo hoặc di dời công trình kiến trúc."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả SAI.
(1) Sai: nói ngược. Hệ số sử dụng đất (容積率) là tỉ lệ TỔNG DIỆN TÍCH SÀN (延べ面積) của công trình so với DIỆN TÍCH KHU ĐẤT (敷地面積): 容積率 = 延べ面積 ÷ 敷地面積.
(2) Đúng: định nghĩa 建築物 (Điều 2, khoản 1).
(3) Đúng: định nghĩa 建築設備 (Điều 2, khoản 3).
(4) Đúng: định nghĩa 建築 gồm 4 hành vi: 新築, 増築, 改築, 移転 (Điều 2, khoản 13).
Từ vựng:
• 建築基準法 (けんちくきじゅんほう): Luật Tiêu chuẩn Xây dựng
• 容積率 (ようせきりつ): Hệ số sử dụng đất (FAR)
• 敷地面積 (しきちめんせき): Diện tích khu đất
• 延べ面積 (のべめんせき): Tổng diện tích sàn
• 建築設備 (けんちくせつび): Thiết bị công trình',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 43);

-- No.44
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 44, '法規',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>の<ruby>占<rt>せん</rt></ruby><ruby>用<rt>よう</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>に<ruby>関<rt>かん</rt></ruby>し，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>提<rt>てい</rt></ruby><ruby>出<rt>しゅつ</rt></ruby>すべき<ruby>申<rt>しん</rt></ruby><ruby>請<rt>せい</rt></ruby><ruby>書<rt>しょ</rt></ruby>に<ruby>記<rt>き</rt></ruby><ruby>載<rt>さい</rt></ruby>する<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>しないもの</strong>はどれか。',
  'Theo Luật Đường bộ, liên quan đến giấy phép chiếm dụng đường, nội dung nào KHÔNG thuộc các mục phải ghi trong đơn xin phép nộp cho cơ quan quản lý đường?',
  '[{"ja": "<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>の<ruby>占<rt>せん</rt></ruby><ruby>用<rt>よう</rt></ruby>の<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>", "vi": "Mục đích chiếm dụng đường"}, {"ja": "<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>の<ruby>占<rt>せん</rt></ruby><ruby>用<rt>よう</rt></ruby>の<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>", "vi": "Vị trí chiếm dụng đường"}, {"ja": "<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>の<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp thi công"}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby><ruby>番<rt>ばん</rt></ruby><ruby>号<rt>ごう</rt></ruby>", "vi": "Số giấy phép kinh doanh xây dựng"}]'::jsonb,
  3,
  'Đáp án (4) là nội dung KHÔNG phải ghi.
(4) Không cần: số giấy phép kinh doanh xây dựng (建設業の許可番号) không phải mục ghi trong đơn xin chiếm dụng đường.
Theo Điều 32 Luật Đường bộ, đơn xin chiếm dụng đường ghi: ① mục đích chiếm dụng, ② thời hạn chiếm dụng, ③ vị trí chiếm dụng, ④ cấu tạo của công trình, vật thể, ⑤ phương pháp thi công (工事実施の方法), ⑥ thời kỳ thi công, ⑦ phương pháp khôi phục mặt đường.
→ (1), (2), (3) đều là mục phải ghi.
Từ vựng:
• 道路法 (どうろほう): Luật Đường bộ
• 占用 (せんよう): Chiếm dụng
• 道路管理者 (どうろかんりしゃ): Cơ quan quản lý đường
• 申請書 (しんせいしょ): Đơn xin
• 許可番号 (きょかばんごう): Số giấy phép',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 44);

-- No.45
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 45, '法規',
  '<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>における<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>規<rt>き</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Theo Luật Kiểm soát Tiếng ồn, trong các mô tả về tiêu chuẩn quy định đối với công việc xây dựng đặc định trong khu vực chỉ định, mô tả nào SAI?',
  '[{"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>地<rt>ち</rt></ruby>の<ruby>境<rt>きょう</rt></ruby><ruby>界<rt>かい</rt></ruby><ruby>線<rt>せん</rt></ruby>において<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>の<ruby>大<rt>おお</rt></ruby>きさは，75 dBを<ruby>超<rt>こ</rt></ruby>えてはならない。", "vi": "Độ lớn tiếng ồn tại ranh giới khu đất thi công công việc xây dựng đặc định không được vượt quá 75 dB."}, {"ja": "<ruby>夜<rt>や</rt></ruby><ruby>間<rt>かん</rt></ruby>・<ruby>深<rt>しん</rt></ruby><ruby>夜<rt>や</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>禁<rt>きん</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>帯<rt>たい</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>午<rt>ご</rt></ruby><ruby>後<rt>ご</rt></ruby>7 <ruby>時<rt>じ</rt></ruby>から<ruby>翌<rt>よく</rt></ruby><ruby>日<rt>じつ</rt></ruby>の<ruby>午<rt>ご</rt></ruby><ruby>前<rt>ぜん</rt></ruby>7 <ruby>時<rt>じ</rt></ruby>までである。", "vi": "Khung giờ cấm làm việc ban đêm, khuya về nguyên tắc là từ 7 giờ tối đến 7 giờ sáng hôm sau."}, {"ja": "1 <ruby>日<rt>にち</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として10 <ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>超<rt>こ</rt></ruby>えてはならない。", "vi": "Thời gian làm việc một ngày về nguyên tắc không được vượt quá 10 giờ."}, {"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>同<rt>どう</rt></ruby><ruby>一<rt>いつ</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>においては<ruby>連<rt>れん</rt></ruby><ruby>続<rt>ぞく</rt></ruby>6 <ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>超<rt>こ</rt></ruby>えてはならない。", "vi": "Công việc xây dựng đặc định về nguyên tắc không được vượt quá 6 ngày liên tục tại cùng một địa điểm."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả SAI.
(1) Sai: tiêu chuẩn tiếng ồn tại ranh giới khu đất là không vượt quá 85 dB (không phải 75 dB). (Chú ý: 75 dB là tiêu chuẩn của Luật Kiểm soát Rung động.)
(2) Đúng: khu vực số 1: cấm từ 19:00 đến 7:00 hôm sau (khu vực số 2: 22:00 – 6:00).
(3) Đúng: khu vực số 1: không quá 10 giờ/ngày (khu vực số 2: 14 giờ/ngày).
(4) Đúng: không quá 6 ngày liên tục tại cùng địa điểm; ngoài ra không làm vào Chủ nhật, ngày lễ.
Từ vựng:
• 騒音規制法 (そうおんきせいほう): Luật Kiểm soát Tiếng ồn
• 特定建設作業 (とくていけんせつさぎょう): Công việc xây dựng đặc định
• 指定地域 (していちいき): Khu vực chỉ định
• 敷地の境界線 (しきちのきょうかいせん): Ranh giới khu đất
• 規制基準 (きせいきじゅん): Tiêu chuẩn quy định',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 45);

-- No.46
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 46, '法規',
  '<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<strong><ruby>対<rt>たい</rt></ruby><ruby>象<rt>しょう</rt></ruby>となる<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby></strong>はどれか。ただし，<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>がその<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby>した<ruby>日<rt>ひ</rt></ruby>に<ruby>終<rt>お</rt></ruby>わるものを<ruby>除<rt>のぞ</rt></ruby>き，1 <ruby>日<rt>にち</rt></ruby>における<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>係<rt>かか</rt></ruby>る2 <ruby>地<rt>ち</rt></ruby><ruby>点<rt>てん</rt></ruby><ruby>間<rt>かん</rt></ruby>の<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby>が50 mを<ruby>超<rt>こ</rt></ruby>えない<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>とする。',
  'Theo Luật Kiểm soát Rung động, máy xây dựng nào là đối tượng của công việc xây dựng đặc định? Trong đó, loại trừ công việc kết thúc ngay trong ngày bắt đầu, và là công việc có khoảng cách di chuyển lớn nhất giữa 2 điểm trong một ngày không vượt quá 50 m.',
  '[{"ja": "ブルドーザ", "vi": "Máy ủi"}, {"ja": "<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>ローラ", "vi": "Lu rung"}, {"ja": "バックホウ", "vi": "Máy đào gầu nghịch (backhoe)"}, {"ja": "ジャイアントブレーカ", "vi": "Búa phá đá cỡ lớn (giant breaker)"}]'::jsonb,
  3,
  'Đáp án (4) là máy thuộc đối tượng.
(4) Đúng: công việc dùng búa phá (ブレーカー, loại không phải cầm tay) là công việc xây dựng đặc định theo Luật Kiểm soát Rung động (với điều kiện khoảng cách di chuyển tối đa giữa 2 điểm trong ngày ≤ 50 m).
Công việc xây dựng đặc định theo Luật Kiểm soát Rung động gồm 4 loại: ① máy đóng cọc, nhổ cọc (trừ búa thả rơi, búa hơi…); ② phá dỡ bằng bi sắt (鋼球); ③ hoạt động đầm phá mặt đường (舗装版破砕機); ④ dùng búa phá (ブレーカー, trừ loại cầm tay).
(1), (2), (3) Sai: máy ủi, lu rung, máy đào gầu nghịch không thuộc đối tượng của Luật Kiểm soát Rung động. (Máy ủi, máy đào gầu nghịch thuộc đối tượng của Luật Kiểm soát Tiếng ồn khi có công suất từ mức quy định trở lên.)
Từ vựng:
• 振動規制法 (しんどうきせいほう): Luật Kiểm soát Rung động
• 建設機械 (けんせつきかい): Máy xây dựng
• ブルドーザ: Máy ủi
• 振動ローラ: Lu rung
• ブレーカ: Búa phá',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 46);

-- No.47
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 47, '法規',
  '<ruby>港<rt>こう</rt></ruby><ruby>則<rt>そく</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby><ruby>申<rt>しん</rt></ruby><ruby>請<rt>せい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Theo Luật Quy tắc Cảng (港則法), trong các mô tả về xin cấp phép, mô tả nào SAI?',
  '[{"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby>の<ruby>境<rt>きょう</rt></ruby><ruby>界<rt>かい</rt></ruby><ruby>附<rt>ふ</rt></ruby><ruby>近<rt>きん</rt></ruby>で<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>をしようとする<ruby>者<rt>しゃ</rt></ruby>は，<ruby>港<rt>こう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>に<ruby>届<rt>とど</rt></ruby>け<ruby>出<rt>で</rt></ruby>なければならない。", "vi": "Người định thi công hoặc làm việc trong cảng đặc định hoặc gần ranh giới cảng đặc định phải báo cáo (khai báo) với Giám đốc cảng."}, {"ja": "<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby>において<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>積<rt>つみ</rt></ruby><ruby>込<rt>こみ</rt></ruby>，<ruby>積<rt>つみ</rt></ruby><ruby>替<rt>かえ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>荷<rt>に</rt></ruby><ruby>卸<rt>おろし</rt></ruby>をするには，<ruby>港<rt>こう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>を<ruby>受<rt>う</rt></ruby>けなければならない。", "vi": "Tàu thuyền muốn xếp, chuyển tải hoặc dỡ hàng nguy hiểm trong cảng đặc định phải được Giám đốc cảng cho phép."}, {"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby><ruby>内<rt>ない</rt></ruby>において<ruby>竹<rt>ちく</rt></ruby><ruby>木<rt>ぼく</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>から<ruby>水<rt>すい</rt></ruby><ruby>上<rt>じょう</rt></ruby>に<ruby>卸<rt>おろ</rt></ruby>そうとする<ruby>者<rt>しゃ</rt></ruby>は，<ruby>港<rt>こう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>を<ruby>受<rt>う</rt></ruby>けなければならない。", "vi": "Người định dỡ tre, gỗ từ tàu xuống mặt nước trong cảng đặc định phải được Giám đốc cảng cho phép."}, {"ja": "<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby>に<ruby>入<rt>にゅう</rt></ruby><ruby>港<rt>こう</rt></ruby>したとき<ruby>又<rt>また</rt></ruby>は<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby>を<ruby>出<rt>しゅっ</rt></ruby><ruby>港<rt>こう</rt></ruby>しようとするときは，<ruby>港<rt>こう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>に<ruby>届<rt>とど</rt></ruby>け<ruby>出<rt>で</rt></ruby>なければならない。", "vi": "Tàu thuyền khi vào cảng đặc định hoặc khi định rời cảng đặc định phải báo cáo với Giám đốc cảng."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả SAI.
(1) Sai: thi công hoặc làm việc trong cảng đặc định hoặc gần ranh giới cảng đặc định phải được Giám đốc cảng CHO PHÉP (許可), không chỉ là khai báo (届出) (Điều 31 Luật Quy tắc Cảng).
(2) Đúng: xếp, chuyển tải, dỡ hàng nguy hiểm trong cảng đặc định cần giấy phép của Giám đốc cảng (Điều 22).
(3) Đúng: dỡ tre, gỗ từ tàu xuống mặt nước cần giấy phép của Giám đốc cảng (Điều 33).
(4) Đúng: vào cảng, rời cảng đặc định chỉ cần khai báo (届出) với Giám đốc cảng (Điều 4).
Mẹo nhớ: "vào/rời cảng" → 届出; "thi công, hàng nguy hiểm, thả tre gỗ" → 許可.
Từ vựng:
• 港則法 (こうそくほう): Luật Quy tắc Cảng
• 特定港 (とくていこう): Cảng đặc định
• 港長 (こうちょう): Giám đốc cảng
• 届け出 (とどけで): Khai báo, báo cáo
• 危険物 (きけんぶつ): Hàng nguy hiểm',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 47);

-- No.48
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 48, '施工管理',
  '<ruby>新<rt>しん</rt></ruby><ruby>点<rt>てん</rt></ruby>Ｂの<ruby>標<rt>ひょう</rt></ruby><ruby>高<rt>こう</rt></ruby>を<ruby>求<rt>もと</rt></ruby>めるため，<ruby>新<rt>しん</rt></ruby><ruby>点<rt>てん</rt></ruby>ＢからTS（トータルステーション）で<ruby>既<rt>き</rt></ruby><ruby>知<rt>ち</rt></ruby><ruby>点<rt>てん</rt></ruby>Ａに<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>した<ruby>反<rt>はん</rt></ruby><ruby>射<rt>しゃ</rt></ruby><ruby>鏡<rt>きょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby><ruby>心<rt>しん</rt></ruby>の<ruby>鉛<rt>えん</rt></ruby><ruby>直<rt>ちょく</rt></ruby><ruby>角<rt>かく</rt></ruby><ruby>観<rt>かん</rt></ruby><ruby>測<rt>そく</rt></ruby>と<ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby><ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>って，<ruby>下<rt>か</rt></ruby><ruby>表<rt>ひょう</rt></ruby>の<ruby>観<rt>かん</rt></ruby><ruby>測<rt>そく</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>を<ruby>得<rt>え</rt></ruby>た。<ruby>新<rt>しん</rt></ruby><ruby>点<rt>てん</rt></ruby>Ｂの<ruby>標<rt>ひょう</rt></ruby><ruby>高<rt>こう</rt></ruby>として，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。ただし，<ruby>既<rt>き</rt></ruby><ruby>知<rt>ち</rt></ruby><ruby>点<rt>てん</rt></ruby>Ａの<ruby>標<rt>ひょう</rt></ruby><ruby>高<rt>こう</rt></ruby>は50.00 mとし，AB <ruby>両<rt>りょう</rt></ruby><ruby>点<rt>てん</rt></ruby>ともに<ruby>偏<rt>へん</rt></ruby><ruby>心<rt>しん</rt></ruby>はなく，<ruby>球<rt>きゅう</rt></ruby><ruby>差<rt>さ</rt></ruby>と<ruby>気<rt>き</rt></ruby><ruby>差<rt>さ</rt></ruby>を<ruby>合<rt>あ</rt></ruby>わせた<ruby>両<rt>りょう</rt></ruby><ruby>差<rt>さ</rt></ruby>は<ruby>考<rt>こう</rt></ruby><ruby>慮<rt>りょ</rt></ruby>しないものとする。なお，$\sin(-30^\circ) = -0.5$',
  'Để tìm cao độ của điểm mới B, từ điểm mới B dùng máy toàn đạc điện tử (TS) đo góc đứng và khoảng cách tới tâm gương phản xạ đặt tại điểm đã biết A, thu được kết quả quan trắc như bảng dưới. Cao độ của điểm mới B là bao nhiêu? Biết cao độ điểm đã biết A là 50,00 m, cả hai điểm A, B không có độ lệch tâm, và không xét sai số tổng hợp do độ cong Trái Đất và khúc xạ (両差). Ngoài ra $\sin(-30^\circ) = -0.5$.
(Bảng: góc đứng $\alpha_B = -30^\circ 00'' 00''''$; khoảng cách nghiêng $L_B = 200.00$ m; chiều cao gương tại A $f_A = 1.30$ m; chiều cao máy tại B $i_B = 1.50$ m)',
  '[{"ja": "147.20 m", "vi": "147,20 m"}, {"ja": "149.80 m", "vi": "149,80 m"}, {"ja": "150.20 m", "vi": "150,20 m"}, {"ja": "152.80 m", "vi": "152,80 m"}]'::jsonb,
  1,
  'Đáp án (2) 149,80 m là đúng.
Lập phương trình cao độ của tâm gương tại A nhìn từ B:
$H_B + i_B + L_B \sin\alpha_B = H_A + f_A$
Chênh cao theo đường ngắm: $L_B \sin\alpha_B = 200.00 \times (-0.5) = -100.00$ m (nhìn xuống A).
$H_B = H_A + f_A - i_B - L_B \sin\alpha_B$
$H_B = 50.00 + 1.30 - 1.50 + 100.00 = 149.80$ m
(1) 147,20 m: cộng/trừ ngược cả $f_A$ và $i_B$ rồi lại sai dấu.
(3) 150,20 m: đảo vị trí $f_A$ và $i_B$ ($50 - 1.30 + 1.50 + 100$).
(4) 152,80 m: cộng cả $f_A$ và $i_B$.
Mẹo: B cao hơn A (góc nhìn xuống âm) nên $H_B \approx 50 + 100 = 150$; sau đó cộng chiều cao gương $f_A$, trừ chiều cao máy $i_B$.
Từ vựng:
• 標高 (ひょうこう): Cao độ
• 既知点 (きちてん): Điểm đã biết
• 鉛直角 (えんちょくかく)・高低角 (こうていかく): Góc đứng
• 斜距離 (しゃきょり): Khoảng cách nghiêng
• 器械高 (きかいだか): Chiều cao máy
• 測標高 (そくひょうだか): Chiều cao gương (tiêu)',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R8-1/q48.png?w=733&h=833'
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 48);

-- No.49
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 49, '施工管理',
  '<ruby>公<rt>こう</rt></ruby><ruby>共<rt>きょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby><ruby>約<rt>やっ</rt></ruby><ruby>款<rt>かん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả về Điều kiện hợp đồng mẫu cho công trình công cộng, mô tả nào SAI?',
  '[{"ja": "<ruby>受<rt>じゅ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は<ruby>約<rt>やっ</rt></ruby><ruby>款<rt>かん</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>と</rt></ruby><ruby>書<rt>しょ</rt></ruby>に<ruby>特<rt>とく</rt></ruby><ruby>別<rt>べつ</rt></ruby>の<ruby>定<rt>さだ</rt></ruby>めがない<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>には<ruby>仮<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby>，<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>その<ruby>他<rt>た</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>を<ruby>完<rt>かん</rt></ruby><ruby>成<rt>せい</rt></ruby>させるために<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>な<ruby>一<rt>いっ</rt></ruby><ruby>切<rt>さい</rt></ruby>の<ruby>手<rt>しゅ</rt></ruby><ruby>段<rt>だん</rt></ruby>を，<ruby>自<rt>みずか</rt></ruby>らの<ruby>責<rt>せき</rt></ruby><ruby>任<rt>にん</rt></ruby>において<ruby>定<rt>さだ</rt></ruby>める。", "vi": "Nếu điều kiện hợp đồng và hồ sơ thiết kế không quy định đặc biệt, bên nhận thầu tự chịu trách nhiệm quyết định công trình tạm, biện pháp thi công và mọi phương tiện cần thiết khác để hoàn thành công trình."}, {"ja": "<ruby>受<rt>じゅ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>当<rt>あ</rt></ruby>たり，<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>と</rt></ruby><ruby>書<rt>しょ</rt></ruby>の<ruby>表<rt>ひょう</rt></ruby><ruby>示<rt>じ</rt></ruby>が<ruby>明<rt>めい</rt></ruby><ruby>確<rt>かく</rt></ruby>でない<ruby>事<rt>じ</rt></ruby><ruby>実<rt>じつ</rt></ruby>を<ruby>発<rt>はっ</rt></ruby><ruby>見<rt>けん</rt></ruby>したときは，その<ruby>旨<rt>むね</rt></ruby>を<ruby>直<rt>ただ</rt></ruby>ちに<ruby>監<rt>かん</rt></ruby><ruby>督<rt>とく</rt></ruby><ruby>員<rt>いん</rt></ruby>に<ruby>通<rt>つう</rt></ruby><ruby>知<rt>ち</rt></ruby>し，その<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>を<ruby>請<rt>せい</rt></ruby><ruby>求<rt>きゅう</rt></ruby>しなければならない。", "vi": "Khi thi công, nếu phát hiện hồ sơ thiết kế ghi không rõ ràng, bên nhận thầu phải lập tức thông báo cho giám sát viên và yêu cầu xác nhận."}, {"ja": "<ruby>受<rt>じゅ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>があるときは，<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>と</rt></ruby><ruby>書<rt>しょ</rt></ruby>の<ruby>変<rt>へん</rt></ruby><ruby>更<rt>こう</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>を<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>通<rt>つう</rt></ruby><ruby>知<rt>ち</rt></ruby>して，<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>と</rt></ruby><ruby>書<rt>しょ</rt></ruby>を<ruby>変<rt>へん</rt></ruby><ruby>更<rt>こう</rt></ruby>することができる。", "vi": "Khi cần thiết, bên nhận thầu có thể thông báo nội dung thay đổi cho bên giao thầu và thay đổi hồ sơ thiết kế."}, {"ja": "<ruby>受<rt>じゅ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>分<rt>ぶん</rt></ruby>が<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>と</rt></ruby><ruby>書<rt>しょ</rt></ruby>に<ruby>適<rt>てき</rt></ruby><ruby>合<rt>ごう</rt></ruby>しない<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>において，<ruby>監<rt>かん</rt></ruby><ruby>督<rt>とく</rt></ruby><ruby>員<rt>いん</rt></ruby>がその<ruby>改<rt>かい</rt></ruby><ruby>造<rt>ぞう</rt></ruby>を<ruby>請<rt>せい</rt></ruby><ruby>求<rt>きゅう</rt></ruby>したときは，<ruby>請<rt>せい</rt></ruby><ruby>求<rt>きゅう</rt></ruby>に<ruby>従<rt>したが</rt></ruby>わなければならない。", "vi": "Khi phần thi công không phù hợp với hồ sơ thiết kế và giám sát viên yêu cầu sửa chữa thì bên nhận thầu phải tuân theo yêu cầu đó."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả SAI.
(3) Sai: quyền thay đổi hồ sơ thiết kế thuộc về BÊN GIAO THẦU (発注者). Khi cần, bên giao thầu thông báo nội dung thay đổi cho bên nhận thầu và thay đổi hồ sơ thiết kế (Điều 19). Bên nhận thầu không thể tự thay đổi chỉ bằng cách thông báo.
(1) Đúng: nguyên tắc "tự chủ thi công" — biện pháp thi công, công trình tạm do bên nhận thầu tự quyết và tự chịu trách nhiệm (Điều 1).
(2) Đúng: khi phát hiện hồ sơ thiết kế không rõ, sai khác với hiện trường… phải thông báo ngay cho giám sát viên và yêu cầu xác nhận (Điều 18).
(4) Đúng: phần thi công không phù hợp với hồ sơ thiết kế thì phải sửa chữa theo yêu cầu của giám sát viên (Điều 17).
Từ vựng:
• 公共工事標準請負契約約款 (こうきょうこうじひょうじゅんうけおいけいやくやっかん): Điều kiện hợp đồng mẫu công trình công cộng
• 受注者 (じゅちゅうしゃ): Bên nhận thầu
• 発注者 (はっちゅうしゃ): Bên giao thầu
• 設計図書 (せっけいとしょ): Hồ sơ thiết kế
• 監督員 (かんとくいん): Giám sát viên',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 49);

-- No.50
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 50, '施工管理',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>は<ruby>切<rt>きり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>に<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>した<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>的<rt>てき</rt></ruby>なもたれ<ruby>式<rt>しき</rt></ruby><ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby>の<ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>図<rt>ず</rt></ruby>を<ruby>示<rt>しめ</rt></ruby>しているが，もたれ<ruby>式<rt>しき</rt></ruby><ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby><ruby>各<rt>かく</rt></ruby><ruby>部<rt>ぶ</rt></ruby>の「<ruby>名<rt>めい</rt></ruby><ruby>称<rt>しょう</rt></ruby>」と「<ruby>記<rt>き</rt></ruby><ruby>号<rt>ごう</rt></ruby>」の<ruby>表<rt>ひょう</rt></ruby><ruby>記<rt>き</rt></ruby>として，<strong>2つとも<ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Hình dưới thể hiện mặt cắt tường chắn kiểu tựa (もたれ式擁壁) tiêu chuẩn đặt trên mái đào. Phương án nào có cả 2 cặp "tên gọi" và "ký hiệu" của các bộ phận tường chắn đều phù hợp?',
  '[{"ja": "<ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby><ruby>高<rt>だか</rt></ruby>　H1，つま<ruby>先<rt>さき</rt></ruby><ruby>版<rt>ばん</rt></ruby>　　B1", "vi": "Chiều cao tường chắn: H1; bản mũi (toe): B1"}, {"ja": "<ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby><ruby>高<rt>だか</rt></ruby>　H1，<ruby>底<rt>てい</rt></ruby><ruby>版<rt>ばん</rt></ruby>かかと　B1", "vi": "Chiều cao tường chắn: H1; gót bản đáy (heel): B1"}, {"ja": "<ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby><ruby>高<rt>だか</rt></ruby>　H2，つま<ruby>先<rt>さき</rt></ruby><ruby>版<rt>ばん</rt></ruby>　　B2", "vi": "Chiều cao tường chắn: H2; bản mũi (toe): B2"}, {"ja": "<ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby><ruby>高<rt>だか</rt></ruby>　H2，<ruby>底<rt>てい</rt></ruby><ruby>版<rt>ばん</rt></ruby>かかと　B2", "vi": "Chiều cao tường chắn: H2; gót bản đáy (heel): B2"}]'::jsonb,
  0,
  'Đáp án (1) là phù hợp.
• Chiều cao tường chắn (擁壁高) là chiều cao từ mặt đáy (đáy bản móng) đến đỉnh tường = H1. H2 chỉ là chiều cao từ mặt đất phía trước đến đỉnh (chiều cao lộ ra), không phải chiều cao tường.
• B1 là phần bản đáy nhô ra phía trước mặt tường (phía mặt đất trước tường) = bản mũi (つま先版, toe).
• B2 là góc sau của đáy tường, phía đất đắp/đất tự nhiên = gót bản đáy (底版かかと, heel).
→ Cặp đúng: 擁壁高 H1 và つま先版 B1.
(2) Sai: B1 không phải gót mà là mũi.
(3), (4) Sai: chiều cao tường chắn là H1, không phải H2.
Từ vựng:
• もたれ式擁壁 (もたれしきようへき): Tường chắn kiểu tựa (tựa vào mái đất)
• 切土法面 (きりどのりめん): Mái đào
• つま先版 (つまさきばん): Bản mũi (toe)
• かかと: Gót (heel)
• 天端幅 (てんばはば): Bề rộng đỉnh
• 裏込め材 (うらごめざい): Vật liệu đắp lưng tường',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R8-1/q50.png?w=732&h=793'
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 50);

-- No.51
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 51, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>における<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の「<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>名<rt>めい</rt></ruby>」と「<ruby>性<rt>せい</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>表<rt>ひょう</rt></ruby><ruby>示<rt>じ</rt></ruby>」に<ruby>関<rt>かん</rt></ruby>する<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。
［<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>名<rt>めい</rt></ruby>］［<ruby>性<rt>せい</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>表<rt>ひょう</rt></ruby><ruby>示<rt>じ</rt></ruby>］',
  'Trong các tổ hợp giữa "tên máy" và "chỉ tiêu thể hiện tính năng" của máy xây dựng, tổ hợp nào KHÔNG phù hợp?
[Tên máy] [Chỉ tiêu tính năng]',
  '[{"ja": "コンクリートブレーカ　…　<ruby>質<rt>しつ</rt></ruby><ruby>量<rt>りょう</rt></ruby>［kg］", "vi": "Búa phá bê tông … Khối lượng [kg]"}, {"ja": "コンクリートポンプ<ruby>車<rt>しゃ</rt></ruby>　…　<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>み<ruby>能<rt>のう</rt></ruby><ruby>力<rt>りょく</rt></ruby>［$\\mathrm{m}^3/\\mathrm{h}$］", "vi": "Xe bơm bê tông … Năng suất bơm [$\\mathrm{m}^3/\\mathrm{h}$]"}, {"ja": "アスファルトフィニッシャ　…　<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>幅<rt>はば</rt></ruby>［m］", "vi": "Máy rải bê tông nhựa … Bề rộng rải [m]"}, {"ja": "クレーン　…　ブーム<ruby>長<rt>ちょう</rt></ruby>［m］", "vi": "Cần trục … Chiều dài cần [m]"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp KHÔNG phù hợp.
(4) Sai: tính năng của cần trục (クレーン) được thể hiện bằng sức nâng lớn nhất (つり上げ荷重 [t]), không phải chiều dài cần.
(1) Đúng: búa phá bê tông (コンクリートブレーカ) thể hiện bằng khối lượng [kg].
(2) Đúng: xe bơm bê tông thể hiện bằng năng suất bơm [$\mathrm{m}^3/\mathrm{h}$].
(3) Đúng: máy rải bê tông nhựa (アスファルトフィニッシャ) thể hiện bằng bề rộng rải [m].
Thêm: máy đào gầu nghịch – dung tích gầu [$\mathrm{m}^3$]; máy ủi – khối lượng [t]; lu – khối lượng [t]; xe ben – tải trọng [t].
Từ vựng:
• 性能表示 (せいのうひょうじ): Chỉ tiêu tính năng
• 質量 (しつりょう): Khối lượng
• 打込み能力 (うちこみのうりょく): Năng suất bơm/đổ
• 施工幅 (せこうはば): Bề rộng thi công
• つり上げ荷重 (つりあげかじゅう): Sức nâng',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 51);

-- No.52
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 52, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>のための<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về lập kế hoạch thi công cho công trình xây dựng, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>事<rt>じ</rt></ruby><ruby>前<rt>ぜん</rt></ruby><ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby>は，<ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby><ruby>条<rt>じょう</rt></ruby><ruby>件<rt>けん</rt></ruby>，<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>仕<rt>し</rt></ruby><ruby>様<rt>よう</rt></ruby><ruby>書<rt>しょ</rt></ruby>の<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>を<ruby>検<rt>けん</rt></ruby><ruby>討<rt>とう</rt></ruby>し，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>数<rt>すう</rt></ruby><ruby>量<rt>りょう</rt></ruby>の<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Khảo sát trước: xem xét điều kiện hợp đồng, nội dung bản vẽ thiết kế và chỉ dẫn kỹ thuật, xác nhận khối lượng công việc."}, {"ja": "<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>のうち<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>は，<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>，<ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby>，<ruby>人<rt>ひと</rt></ruby>などの1 <ruby>日<rt>にち</rt></ruby><ruby>当<rt>あ</rt></ruby>たりの<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>量<rt>りょう</rt></ruby>を<ruby>算<rt>さん</rt></ruby><ruby>出<rt>しゅつ</rt></ruby>し，<ruby>各<rt>かく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>の<ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby>と<ruby>終<rt>しゅう</rt></ruby><ruby>了<rt>りょう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>期<rt>き</rt></ruby>を<ruby>決<rt>き</rt></ruby>める。", "vi": "Trong kế hoạch kỹ thuật thi công, kế hoạch tiến độ tính khối lượng công việc mỗi ngày của máy, thiết bị, nhân lực… và quyết định thời điểm bắt đầu, kết thúc của từng hạng mục."}, {"ja": "<ruby>仮<rt>かり</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>は，<ruby>仮<rt>かり</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby>の<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>や<ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>に<ruby>応<rt>おう</rt></ruby>じて<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>算<rt>さん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>い，<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>に<ruby>合<rt>がっ</rt></ruby><ruby>致<rt>ち</rt></ruby>するものとする。", "vi": "Kế hoạch công trình tạm: tính toán kết cấu theo mục đích và thời gian sử dụng công trình tạm, sao cho phù hợp với kế hoạch quản lý chất lượng."}, {"ja": "<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>は，<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>周<rt>しゅう</rt></ruby><ruby>辺<rt>へん</rt></ruby>の<ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby>に<ruby>影<rt>えい</rt></ruby><ruby>響<rt>きょう</rt></ruby>しないよう，<ruby>公<rt>こう</rt></ruby><ruby>害<rt>がい</rt></ruby><ruby>問<rt>もん</rt></ruby><ruby>題<rt>だい</rt></ruby>，<ruby>交<rt>こう</rt></ruby><ruby>通<rt>つう</rt></ruby><ruby>問<rt>もん</rt></ruby><ruby>題<rt>だい</rt></ruby><ruby>等<rt>とう</rt></ruby>への<ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>を<ruby>立<rt>た</rt></ruby>てる。", "vi": "Kế hoạch quản lý: lập biện pháp đối phó với ô nhiễm, giao thông… để không ảnh hưởng đến môi trường xung quanh công trường."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả KHÔNG phù hợp.
(3) Sai: kế hoạch công trình tạm (仮設備計画) phải tính toán kết cấu theo mục đích, thời gian sử dụng và phải tuân thủ các QUY ĐỊNH PHÁP LUẬT về an toàn như Luật An toàn và Vệ sinh Lao động (労働安全衛生規則等の法令に合致). Không phải "phù hợp với kế hoạch quản lý chất lượng".
(1) Đúng: khảo sát trước bao gồm kiểm tra hợp đồng, bản vẽ, chỉ dẫn kỹ thuật và khối lượng, cùng điều kiện hiện trường.
(2) Đúng: kế hoạch tiến độ dựa trên năng suất mỗi ngày để định thời gian từng hạng mục.
(4) Đúng: kế hoạch quản lý bao gồm biện pháp môi trường: tiếng ồn, rung động, giao thông…
Từ vựng:
• 施工計画 (せこうけいかく): Kế hoạch thi công
• 事前調査 (じぜんちょうさ): Khảo sát trước
• 仕様書 (しようしょ): Chỉ dẫn kỹ thuật
• 工程計画 (こうていけいかく): Kế hoạch tiến độ
• 仮設備 (かせつび): Công trình/thiết bị tạm
• 公害 (こうがい): Ô nhiễm môi trường',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 52);

-- No.53
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 53, '施工管理',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>高<rt>たか</rt></ruby>さ2 m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>（つり<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>を<ruby>除<rt>のぞ</rt></ruby>く）に<ruby>設<rt>もう</rt></ruby>ける<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>床<rt>ゆか</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>講<rt>こう</rt></ruby>じなければならない<ruby>措<rt>そ</rt></ruby><ruby>置<rt>ち</rt></ruby>として，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Theo Luật An toàn và Vệ sinh Lao động, trong các mô tả về biện pháp người sử dụng lao động phải thực hiện đối với sàn công tác đặt trên giàn giáo cao từ 2 m trở lên (trừ giàn giáo treo), mô tả nào SAI?',
  '[{"ja": "<ruby>床<rt>ゆか</rt></ruby><ruby>材<rt>ざい</rt></ruby>と<ruby>建<rt>たて</rt></ruby><ruby>地<rt>じ</rt></ruby>との<ruby>隙<rt>すき</rt></ruby><ruby>間<rt>ま</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として12 cm <ruby>未<rt>み</rt></ruby><ruby>満<rt>まん</rt></ruby>とする。", "vi": "Khe hở giữa tấm sàn và cột giàn giáo về nguyên tắc nhỏ hơn 12 cm."}, {"ja": "<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>床<rt>ゆか</rt></ruby>の<ruby>幅<rt>はば</rt></ruby>は，30 cm <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>とする。", "vi": "Bề rộng sàn công tác từ 30 cm trở lên."}, {"ja": "<ruby>床<rt>ゆか</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>間<rt>かん</rt></ruby>の<ruby>隙<rt>すき</rt></ruby><ruby>間<rt>ま</rt></ruby>は，3 cm <ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>とする。", "vi": "Khe hở giữa các tấm sàn từ 3 cm trở xuống."}, {"ja": "<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>床<rt>ゆか</rt></ruby>より<ruby>物<rt>ぶっ</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby>を<ruby>防<rt>ふせ</rt></ruby>ぐ<ruby>幅<rt>はば</rt></ruby><ruby>木<rt>ぎ</rt></ruby>の<ruby>高<rt>たか</rt></ruby>さは，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として10 cm <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>とする。", "vi": "Chiều cao tấm chắn chân để ngăn vật rơi khỏi sàn công tác về nguyên tắc từ 10 cm trở lên."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả SAI.
(2) Sai: bề rộng sàn công tác phải từ 40 cm trở lên (không phải 30 cm) (Quy tắc An toàn và Vệ sinh Lao động, Điều 563).
(1) Đúng: khe hở giữa tấm sàn và cột (建地) nhỏ hơn 12 cm.
(3) Đúng: khe hở giữa các tấm sàn từ 3 cm trở xuống.
(4) Đúng: tấm chắn chân (幅木) cao từ 10 cm trở lên khi có nguy cơ vật rơi.
Các số cần nhớ: rộng ≥ 40 cm; khe sàn ≤ 3 cm; khe sàn–cột < 12 cm; lan can cao ≥ 85 cm; thanh giữa 35–50 cm; tấm chắn chân ≥ 10 cm.
Từ vựng:
• 足場 (あしば): Giàn giáo
• 作業床 (さぎょうしょう): Sàn công tác
• 床材 (ゆかざい): Tấm sàn
• 建地 (たてじ): Cột giàn giáo
• 幅木 (はばき): Tấm chắn chân',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 53);

-- No.54
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 54, '施工管理',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>高<rt>たか</rt></ruby>さ5 m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>のコンクリート<ruby>造<rt>ぞう</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>伴<rt>ともな</rt></ruby>う<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するために，<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>行<rt>おこな</rt></ruby>うべき<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Theo Luật An toàn và Vệ sinh Lao động, trong các mô tả về những việc người sử dụng lao động phải làm để phòng ngừa nguy hiểm khi phá dỡ công trình bê tông cao từ 5 m trở lên, mô tả nào SAI?',
  '[{"ja": "<ruby>外<rt>がい</rt></ruby><ruby>壁<rt>へき</rt></ruby>，<ruby>柱<rt>はしら</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>引<rt>ひき</rt></ruby><ruby>倒<rt>たお</rt></ruby>し<ruby>等<rt>とう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>において，<ruby>引<rt>ひき</rt></ruby><ruby>倒<rt>たお</rt></ruby>し<ruby>等<rt>とう</rt></ruby>について<ruby>一<rt>いっ</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>合<rt>あい</rt></ruby><ruby>図<rt>ず</rt></ruby>を<ruby>定<rt>さだ</rt></ruby>め，<ruby>関<rt>かん</rt></ruby><ruby>係<rt>けい</rt></ruby><ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>周<rt>しゅう</rt></ruby><ruby>知<rt>ち</rt></ruby>させなければならない。", "vi": "Khi làm công việc kéo đổ tường ngoài, cột…, phải quy định tín hiệu nhất định cho việc kéo đổ và phổ biến cho người lao động liên quan."}, {"ja": "<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いて<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，<ruby>物<rt>ぶっ</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>飛<rt>ひ</rt></ruby><ruby>来<rt>らい</rt></ruby><ruby>等<rt>とう</rt></ruby>により<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>が<ruby>生<rt>しょう</rt></ruby>じるおそれのある<ruby>箇<rt>か</rt></ruby><ruby>所<rt>しょ</rt></ruby>に，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>外<rt>がい</rt></ruby>の<ruby>者<rt>しゃ</rt></ruby>を<ruby>立<rt>た</rt></ruby>ち<ruby>入<rt>い</rt></ruby>らせてはならない。", "vi": "Khi làm việc bằng máy phá dỡ, không được cho người khác ngoài người chỉ huy công việc vào nơi có nguy cơ nguy hiểm do vật văng…"}, {"ja": "<ruby>強<rt>きょう</rt></ruby><ruby>風<rt>ふう</rt></ruby>，<ruby>大<rt>おお</rt></ruby><ruby>雨<rt>あめ</rt></ruby>，<ruby>大<rt>おお</rt></ruby><ruby>雪<rt>ゆき</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>悪<rt>あく</rt></ruby><ruby>天<rt>てん</rt></ruby><ruby>候<rt>こう</rt></ruby>のため，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>について<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>が<ruby>予<rt>よ</rt></ruby><ruby>想<rt>そう</rt></ruby>されるときは，<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>中<rt>ちゅう</rt></ruby><ruby>止<rt>し</rt></ruby>しなければならない。", "vi": "Khi dự báo có nguy hiểm do thời tiết xấu như gió mạnh, mưa to, tuyết lớn… thì phải dừng công việc."}, {"ja": "<ruby>工<rt>こう</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>倒<rt>とう</rt></ruby><ruby>壊<rt>かい</rt></ruby>，<ruby>物<rt>ぶっ</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>飛<rt>ひ</rt></ruby><ruby>来<rt>らい</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>等<rt>とう</rt></ruby>による<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するため，あらかじめ，<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>形<rt>けい</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby>し，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>を<ruby>定<rt>さだ</rt></ruby>め，これにより<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Để phòng ngừa nguy hiểm cho người lao động do công trình đổ sập, vật văng hoặc rơi…, phải khảo sát trước hình dạng… của công trình, lập kế hoạch công việc và làm việc theo kế hoạch đó."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả SAI.
(2) Sai: khi dùng máy phá dỡ, nơi có nguy cơ vật văng… phải CẤM MỌI NGƯỜI LAO ĐỘNG vào (労働者を立ち入らせてはならない). Không có ngoại lệ cho người chỉ huy công việc (作業主任者) — người chỉ huy cũng không được vào vùng nguy hiểm.
(1) Đúng: kéo đổ tường, cột phải có tín hiệu thống nhất và phổ biến cho người liên quan.
(3) Đúng: thời tiết xấu có nguy hiểm thì phải dừng công việc.
(4) Đúng: phải khảo sát trước và lập kế hoạch công việc (作業計画), làm việc theo kế hoạch.
Từ vựng:
• 解体 (かいたい): Phá dỡ
• 工作物 (こうさくぶつ): Công trình
• 引倒し (ひきたおし): Kéo đổ
• 合図 (あいず): Tín hiệu
• 飛来 (ひらい): Vật văng tới
• 悪天候 (あくてんこう): Thời tiết xấu',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 54);

-- No.55
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 55, '施工管理',
  'アスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>特<rt>とく</rt></ruby><ruby>性<rt>せい</rt></ruby>と<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về đặc tính chất lượng và phương pháp thí nghiệm của mặt đường bê tông nhựa, mô tả nào phù hợp?',
  '[{"ja": "アスファルトの<ruby>伸<rt>しん</rt></ruby><ruby>度<rt>ど</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>するためには，マーシャル<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để xác nhận độ kéo dài của nhựa đường, thực hiện thí nghiệm độ ổn định Marshall."}, {"ja": "アスファルトの<ruby>硬<rt>かた</rt></ruby>さを<ruby>調<rt>しら</rt></ruby>べるためには，すり<ruby>減<rt>へ</rt></ruby>り<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để kiểm tra độ cứng của nhựa đường, thực hiện thí nghiệm mài mòn."}, {"ja": "アスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>平<rt>へい</rt></ruby><ruby>坦<rt>たん</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>するためには，プルーフローリング<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để xác nhận độ bằng phẳng của mặt đường bê tông nhựa, thực hiện thí nghiệm lu thử (proof rolling)."}, {"ja": "アスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>の<ruby>強<rt>つよ</rt></ruby>さを<ruby>判<rt>はん</rt></ruby><ruby>定<rt>てい</rt></ruby>するためには，CBR <ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để đánh giá cường độ của lớp nền đường dưới mặt đường bê tông nhựa, thực hiện thí nghiệm CBR."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả phù hợp.
(4) Đúng: cường độ (sức chịu tải) của lớp nền đường (路床) được đánh giá bằng thí nghiệm CBR, dùng để thiết kế chiều dày mặt đường.
(1) Sai: độ kéo dài (伸度) của nhựa đường được kiểm tra bằng thí nghiệm độ kéo dài (伸度試験). Thí nghiệm Marshall dùng để thiết kế/kiểm tra độ ổn định của hỗn hợp bê tông nhựa.
(2) Sai: độ cứng của nhựa đường được kiểm tra bằng thí nghiệm độ kim lún (針入度試験). Thí nghiệm mài mòn (すり減り試験) dùng cho cốt liệu, hoặc kiểm tra khả năng chống mài mòn của hỗn hợp.
(3) Sai: độ bằng phẳng được kiểm tra bằng thước đo độ bằng phẳng 3 m (3mプロフィルメータ). Lu thử (プルーフローリング) dùng để kiểm tra độ lún, biến dạng của nền đường, lớp móng.
Từ vựng:
• 品質特性 (ひんしつとくせい): Đặc tính chất lượng
• 伸度 (しんど): Độ kéo dài
• 針入度 (しんにゅうど): Độ kim lún
• 平坦性 (へいたんせい): Độ bằng phẳng
• マーシャル安定度試験: Thí nghiệm độ ổn định Marshall',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 55);

-- No.56
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 56, '施工管理',
  'レディーミクストコンクリート（JIS A 5308）の<ruby>受<rt>うけ</rt></ruby><ruby>入<rt>いれ</rt></ruby><ruby>検<rt>けん</rt></ruby><ruby>査<rt>さ</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về kiểm tra nghiệm thu bê tông trộn sẵn (JIS A 5308), mô tả nào KHÔNG phù hợp?',
  '[{"ja": "スランプ12 cmのコンクリートで<ruby>許<rt>きょ</rt></ruby><ruby>容<rt>よう</rt></ruby>されるスランプの<ruby>上<rt>じょう</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>値<rt>ち</rt></ruby>は15.0 cmである。", "vi": "Với bê tông có độ sụt 12 cm, giá trị giới hạn trên cho phép của độ sụt là 15,0 cm."}, {"ja": "<ruby>塩<rt>えん</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>物<rt>ぶつ</rt></ruby><ruby>含<rt>がん</rt></ruby><ruby>有<rt>ゆう</rt></ruby><ruby>量<rt>りょう</rt></ruby>は，<ruby>塩<rt>えん</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>イオン<ruby>量<rt>りょう</rt></ruby>として<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby> $0.30\\ \\mathrm{kg/m^3}$ <ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>であること。", "vi": "Hàm lượng clorua, tính theo lượng ion clorua, về nguyên tắc từ $0.30\\ \\mathrm{kg/m^3}$ trở xuống."}, {"ja": "<ruby>空<rt>くう</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>量<rt>りょう</rt></ruby> 4.5％のコンクリートで<ruby>許<rt>きょ</rt></ruby><ruby>容<rt>よう</rt></ruby>される<ruby>空<rt>くう</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>量<rt>りょう</rt></ruby>の<ruby>上<rt>じょう</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>値<rt>ち</rt></ruby>は6.0％である。", "vi": "Với bê tông có hàm lượng khí 4,5%, giới hạn trên cho phép của hàm lượng khí là 6,0%."}, {"ja": "1 <ruby>回<rt>かい</rt></ruby>の<ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>は，<ruby>購<rt>こう</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby>した<ruby>呼<rt>よ</rt></ruby>び<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>の<ruby>値<rt>あたい</rt></ruby>の85％<ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>であること。", "vi": "Kết quả một lần thí nghiệm cường độ nén phải từ 85% trở lên so với cường độ danh định do bên mua chỉ định."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG phù hợp.
(1) Sai: dung sai độ sụt: độ sụt 8 cm ~ 18 cm cho phép ±2,5 cm. Với độ sụt 12 cm, giới hạn trên là $12 + 2.5 = 14.5$ cm, không phải 15,0 cm.
(2) Đúng: hàm lượng ion clorua tại nơi giao nhận về nguyên tắc ≤ $0.30\ \mathrm{kg/m^3}$ (được người mua chấp thuận thì có thể ≤ $0.60\ \mathrm{kg/m^3}$).
(3) Đúng: dung sai hàm lượng khí là ±1,5%. Với 4,5% thì giới hạn trên là $4.5 + 1.5 = 6.0$%.
(4) Đúng: cường độ nén: một lần thử ≥ 85% cường độ danh định, và trung bình 3 lần thử ≥ cường độ danh định.
Các số cần nhớ — dung sai độ sụt: 2,5 cm → ±1; 5 ~ 6,5 cm → ±1,5; 8 ~ 18 cm → ±2,5; 21 cm → ±1,5.
Từ vựng:
• レディーミクストコンクリート: Bê tông trộn sẵn (thương phẩm)
• 受入検査 (うけいれけんさ): Kiểm tra nghiệm thu
• 許容 (きょよう): Cho phép
• 塩化物イオン (えんかぶつイオン): Ion clorua
• 空気量 (くうきりょう): Hàm lượng khí
• 呼び強度 (よびきょうど): Cường độ danh định',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 56);

-- No.57
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 57, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>における<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>や<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về tiếng ồn và rung động trong thi công xây dựng, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>大<rt>おお</rt></ruby>きな<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>や<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>を<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby>する<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>は，できるだけ<ruby>人<rt>じん</rt></ruby><ruby>家<rt>か</rt></ruby>への<ruby>影<rt>えい</rt></ruby><ruby>響<rt>きょう</rt></ruby>を<ruby>小<rt>ちい</rt></ruby>さくするように<ruby>季<rt>き</rt></ruby><ruby>節<rt>せつ</rt></ruby>，<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>帯<rt>たい</rt></ruby>，<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>を<ruby>選<rt>せん</rt></ruby><ruby>定<rt>てい</rt></ruby>できるよう<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>段<rt>だん</rt></ruby><ruby>取<rt>ど</rt></ruby>りを<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>する<ruby>等<rt>とう</rt></ruby>の<ruby>配<rt>はい</rt></ruby><ruby>慮<rt>りょ</rt></ruby>が<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>である。", "vi": "Với công việc phát sinh tiếng ồn, rung động lớn, cần lưu ý như lên kế hoạch bố trí công việc để có thể chọn mùa, khung giờ, địa điểm sao cho ảnh hưởng tới nhà dân là nhỏ nhất."}, {"ja": "<ruby>履<rt>り</rt></ruby><ruby>帯<rt>たい</rt></ruby><ruby>式<rt>しき</rt></ruby>（クローラ<ruby>式<rt>しき</rt></ruby>）の<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>は，<ruby>車<rt>しゃ</rt></ruby><ruby>輪<rt>りん</rt></ruby><ruby>式<rt>しき</rt></ruby>（ホイール<ruby>式<rt>しき</rt></ruby>）の<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>に<ruby>比<rt>くら</rt></ruby>べて，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>や<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>のレベルが<ruby>小<rt>ちい</rt></ruby>さい。", "vi": "Máy xây dựng loại bánh xích thông thường có mức tiếng ồn và rung động nhỏ hơn so với máy loại bánh lốp."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わない<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>待<rt>ま</rt></ruby>ち<ruby>時<rt>じ</rt></ruby>は，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>等<rt>とう</rt></ruby>のエンジンをできる<ruby>限<rt>かぎ</rt></ruby>り<ruby>止<rt>と</rt></ruby>める<ruby>等<rt>とう</rt></ruby>，<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>や<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>を<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby>させない。", "vi": "Khi chờ việc, không vận hành máy xây dựng thì tắt máy… càng nhiều càng tốt để không phát sinh tiếng ồn, rung động."}, {"ja": "ブルドーザを<ruby>用<rt>もち</rt></ruby>いて<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>押<rt>お</rt></ruby>し<ruby>土<rt>ど</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>無<rt>む</rt></ruby><ruby>理<rt>り</rt></ruby>な<ruby>負<rt>ふ</rt></ruby><ruby>荷<rt>か</rt></ruby>をかけないようにし，<ruby>後<rt>こう</rt></ruby><ruby>進<rt>しん</rt></ruby><ruby>時<rt>じ</rt></ruby>の<ruby>高<rt>こう</rt></ruby><ruby>速<rt>そく</rt></ruby><ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby>を<ruby>避<rt>さ</rt></ruby>けて，ていねいに<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby>する。", "vi": "Khi dùng máy ủi để đào và đẩy đất, tránh gây quá tải, tránh chạy lùi tốc độ cao và vận hành cẩn thận."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: nói ngược. Máy bánh xích (履帯式) có xích thép va đập với bánh dẫn, mặt đất nên thông thường có tiếng ồn và rung động LỚN hơn máy bánh lốp (車輪式). Vì vậy nếu điều kiện cho phép thì nên chọn loại bánh lốp.
(1) Đúng: công việc gây ồn, rung lớn cần chọn thời điểm, địa điểm để giảm ảnh hưởng đến dân cư.
(3) Đúng: tắt máy khi chờ việc (アイドリングストップ) giảm tiếng ồn, rung động và khí thải.
(4) Đúng: máy ủi không nên chạy quá tải, chạy lùi tốc độ cao vì gây tiếng ồn, rung lớn.
Từ vựng:
• 騒音 (そうおん): Tiếng ồn
• 振動 (しんどう): Rung động
• 履帯式 (りたいしき): Bánh xích
• 車輪式 (しゃりんしき): Bánh lốp
• 押し土 (おしど): Đẩy đất',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 57);

-- No.58
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 58, '施工管理',
  '「<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>に<ruby>係<rt>かか</rt></ruby>る<ruby>資<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>再<rt>さい</rt></ruby><ruby>資<rt>し</rt></ruby><ruby>源<rt>げん</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>等<rt>とう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>法<rt>ほう</rt></ruby><ruby>律<rt>りつ</rt></ruby>」（<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby>リサイクル<ruby>法<rt>ほう</rt></ruby>）に<ruby>定<rt>さだ</rt></ruby>められている<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>資<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>するもの</strong>はどれか。',
  'Vật liệu nào thuộc "vật liệu xây dựng đặc định" được quy định trong "Luật về tái chế vật liệu liên quan đến công trình xây dựng" (Luật Tái chế Xây dựng)?',
  '[{"ja": "<ruby>廃<rt>はい</rt></ruby>プラスチック", "vi": "Nhựa phế thải"}, {"ja": "<ruby>廃<rt>はい</rt></ruby><ruby>油<rt>ゆ</rt></ruby>", "vi": "Dầu phế thải"}, {"ja": "<ruby>木<rt>もく</rt></ruby><ruby>材<rt>ざい</rt></ruby>", "vi": "Gỗ"}, {"ja": "ゴムくず", "vi": "Cao su vụn"}]'::jsonb,
  2,
  'Đáp án (3) Gỗ là đúng.
Vật liệu xây dựng đặc định (特定建設資材) theo Luật Tái chế Xây dựng gồm 4 loại:
① Bê tông (コンクリート)
② Vật liệu xây dựng làm từ bê tông và sắt (コンクリート及び鉄から成る建設資材)
③ Gỗ (木材)
④ Bê tông nhựa (アスファルト・コンクリート)
(1), (2), (4) Sai: nhựa phế thải, dầu phế thải, cao su vụn là chất thải công nghiệp nhưng không thuộc 特定建設資材 nên không bắt buộc phải phân loại phá dỡ và tái chế theo luật này.
Từ vựng:
• 建設リサイクル法 (けんせつリサイクルほう): Luật Tái chế Xây dựng
• 特定建設資材 (とくていけんせつしざい): Vật liệu xây dựng đặc định
• 再資源化 (さいしげんか): Tái chế
• 廃プラスチック (はいプラスチック): Nhựa phế thải
• 廃油 (はいゆ): Dầu phế thải
• 木材 (もくざい): Gỗ',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 58);

-- No.59
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 59, '施工管理',
  '<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>における<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>効<rt>こう</rt></ruby><ruby>率<rt>りつ</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する①～④の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なものの<ruby>数<rt>かず</rt></ruby></strong>はどれか。
①　<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>力<rt>りょく</rt></ruby>は，<ruby>単<rt>たん</rt></ruby><ruby>独<rt>どく</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>組<rt>く</rt></ruby>み<ruby>合<rt>あ</rt></ruby>わされた<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>当<rt>あ</rt></ruby>たりの<ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>量<rt>りょう</rt></ruby>で<ruby>表<rt>あらわ</rt></ruby>す。
②　ワーカビリティーとは<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby><ruby>性<rt>せい</rt></ruby>をいい，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>にコーン<ruby>指<rt>し</rt></ruby><ruby>数<rt>すう</rt></ruby>で<ruby>判<rt>はん</rt></ruby><ruby>断<rt>だん</rt></ruby>される。
③　リッパビリティーとは，<ruby>大<rt>おお</rt></ruby><ruby>型<rt>がた</rt></ruby>ブルドーザに<ruby>装<rt>そう</rt></ruby><ruby>着<rt>ちゃく</rt></ruby>されたリッパで<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>できる<ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby>をいう。
④　ダンプトラックの<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>効<rt>こう</rt></ruby><ruby>率<rt>りつ</rt></ruby>は，<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby><ruby>路<rt>ろ</rt></ruby>の<ruby>沿<rt>えん</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>条<rt>じょう</rt></ruby><ruby>件<rt>けん</rt></ruby>，<ruby>路<rt>ろ</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>態<rt>たい</rt></ruby>，<ruby>昼<rt>ちゅう</rt></ruby><ruby>夜<rt>や</rt></ruby>の<ruby>別<rt>べつ</rt></ruby><ruby>等<rt>とう</rt></ruby>で<ruby>変<rt>か</rt></ruby>わる。',
  'Trong các mô tả ①～④ về hiệu suất làm việc của máy xây dựng trong kế hoạch thi công, số mô tả phù hợp là bao nhiêu?
① Năng lực làm việc của máy xây dựng được thể hiện bằng khối lượng công việc trung bình mỗi giờ của máy đơn lẻ hoặc tổ hợp máy.
② Workability là khả năng di chuyển của máy xây dựng, thường được đánh giá bằng chỉ số xuyên côn.
③ Rippability là mức độ có thể làm việc bằng răng xới (ripper) lắp trên máy ủi cỡ lớn.
④ Hiệu suất làm việc của xe ben thay đổi theo điều kiện hai bên đường vận chuyển, tình trạng mặt đường, ngày hay đêm…',
  '[{"ja": "1つ", "vi": "1"}, {"ja": "2つ", "vi": "2"}, {"ja": "3つ", "vi": "3"}, {"ja": "4つ", "vi": "4"}]'::jsonb,
  2,
  'Đáp án (3) — có 3 mô tả phù hợp (①③④).
② Sai: khả năng di chuyển của máy xây dựng trên nền đất gọi là trafficability (トラフィカビリティー), được đánh giá bằng chỉ số xuyên côn (コーン指数). Workability (ワーカビリティー) là tính công tác (dễ thi công) của bê tông tươi.
① Đúng: năng lực làm việc = khối lượng công việc trung bình mỗi giờ (m³/h…) của máy hoặc tổ hợp máy.
③ Đúng: rippability (リッパビリティー) là mức độ đá/đất có thể xới được bằng răng xới của máy ủi lớn, thường đánh giá bằng vận tốc truyền sóng đàn hồi.
④ Đúng: hiệu suất xe ben phụ thuộc điều kiện đường (khu dân cư, giao thông), mặt đường, ban ngày/ban đêm…
Từ vựng:
• 作業効率 (さぎょうこうりつ): Hiệu suất làm việc
• 作業能力 (さぎょうのうりょく): Năng lực làm việc
• コーン指数 (コーンしすう): Chỉ số xuyên côn
• リッパ: Răng xới
• 運搬路 (うんぱんろ): Đường vận chuyển',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 59);

-- No.60
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 60, '施工管理',
  '<ruby>公<rt>こう</rt></ruby><ruby>共<rt>きょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>における<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>台<rt>だい</rt></ruby><ruby>帳<rt>ちょう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ～ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。
・<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>台<rt>だい</rt></ruby><ruby>帳<rt>ちょう</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>としてその<ruby>写<rt>うつ</rt></ruby>しを［イ］に<ruby>提<rt>てい</rt></ruby><ruby>出<rt>しゅつ</rt></ruby>しなければならない。
・<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>台<rt>だい</rt></ruby><ruby>帳<rt>ちょう</rt></ruby>は，［ロ］を<ruby>記<rt>き</rt></ruby><ruby>載<rt>さい</rt></ruby>しなければならない。
・<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby>は，［ハ］の<ruby>要<rt>よう</rt></ruby><ruby>約<rt>やく</rt></ruby><ruby>版<rt>ばん</rt></ruby>ともいえ，<ruby>必<rt>かなら</rt></ruby>ず<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>しなければならない。
・<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby>は，<ruby>変<rt>へん</rt></ruby><ruby>更<rt>こう</rt></ruby>があった<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は，［ニ］に<ruby>変<rt>へん</rt></ruby><ruby>更<rt>こう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。',
  'Tổ hợp từ ngữ điền vào ［イ］～［ニ］ trong đoạn văn về sổ cơ cấu tổ chức thi công và sơ đồ hệ thống thi công trong công trình công cộng, tổ hợp nào phù hợp?
・Về nguyên tắc, phải nộp bản sao sổ cơ cấu tổ chức thi công cho ［イ］.
・Sổ cơ cấu tổ chức thi công phải ghi ［ロ］.
・Sơ đồ hệ thống thi công có thể xem như bản tóm tắt của ［ハ］, và bắt buộc phải lập.
・Khi có thay đổi, sơ đồ hệ thống thi công phải được thay đổi ［ニ］.',
  '[{"ja": "イ：<ruby>元<rt>もと</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>　ロ：<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>の<ruby>名<rt>めい</rt></ruby><ruby>称<rt>しょう</rt></ruby>　ハ：<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby>　ニ：<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>完<rt>かん</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>検<rt>けん</rt></ruby><ruby>査<rt>さ</rt></ruby>まで", "vi": "イ: Nhà thầu chính　ロ: Tên nhà thầu phụ　ハ: Bản vẽ thiết kế　ニ: Trước khi kiểm tra hoàn thành công trình"}, {"ja": "イ：<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ロ：<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>実<rt>じっ</rt></ruby><ruby>績<rt>せき</rt></ruby>　ハ：<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby>　ニ：<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>完<rt>かん</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>検<rt>けん</rt></ruby><ruby>査<rt>さ</rt></ruby>まで", "vi": "イ: Chủ đầu tư (bên giao thầu)　ロ: Thành tích thi công của nhà thầu phụ　ハ: Bản vẽ thiết kế　ニ: Trước khi kiểm tra hoàn thành công trình"}, {"ja": "イ：<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ロ：<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>の<ruby>名<rt>めい</rt></ruby><ruby>称<rt>しょう</rt></ruby>　ハ：<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>台<rt>だい</rt></ruby><ruby>帳<rt>ちょう</rt></ruby>　ニ：<ruby>速<rt>すみ</rt></ruby>やか", "vi": "イ: Chủ đầu tư (bên giao thầu)　ロ: Tên nhà thầu phụ　ハ: Sổ cơ cấu tổ chức thi công　ニ: Ngay lập tức"}, {"ja": "イ：<ruby>元<rt>もと</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>　ロ：<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>実<rt>じっ</rt></ruby><ruby>績<rt>せき</rt></ruby>　ハ：<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>台<rt>だい</rt></ruby><ruby>帳<rt>ちょう</rt></ruby>　ニ：<ruby>速<rt>すみ</rt></ruby>やか", "vi": "イ: Nhà thầu chính　ロ: Thành tích thi công của nhà thầu phụ　ハ: Sổ cơ cấu tổ chức thi công　ニ: Ngay lập tức"}]'::jsonb,
  2,
  'Đáp án (3) là phù hợp.
イ = 発注者 (bên giao thầu): trong công trình công cộng, nhà thầu chính phải nộp bản sao sổ cơ cấu tổ chức thi công cho bên giao thầu (Luật thúc đẩy đấu thầu hợp lý công trình công cộng).
ロ = 下請負人の名称 (tên nhà thầu phụ): sổ ghi tên, nội dung công việc, thời hạn thi công, kỹ sư chủ nhiệm… của nhà thầu phụ. "Thành tích thi công" không phải mục bắt buộc.
ハ = 施工体制台帳: sơ đồ hệ thống thi công (施工体系図) là bản tóm tắt của sổ cơ cấu tổ chức thi công, thể hiện quan hệ các nhà thầu dạng sơ đồ cây, phải treo ở nơi dễ thấy tại công trường.
ニ = 速やか (ngay lập tức): khi có thay đổi phải sửa sơ đồ ngay.
→ (1), (2), (4) có ít nhất một vế sai.
Từ vựng:
• 施工体制台帳 (せこうたいせいだいちょう): Sổ cơ cấu tổ chức thi công
• 施工体系図 (せこうたいけいず): Sơ đồ hệ thống thi công
• 写し (うつし): Bản sao
• 名称 (めいしょう): Tên gọi
• 要約版 (ようやくばん): Bản tóm tắt',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 60);

-- No.61
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 61, '施工管理',
  '<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>と<ruby>特<rt>とく</rt></ruby><ruby>徴<rt>ちょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもののみを<ruby>全<rt>すべ</rt></ruby>てあげている<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せ</strong>はどれか。
①　バーチャートは，<ruby>各<rt>かく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby><ruby>日<rt>にっ</rt></ruby><ruby>数<rt>すう</rt></ruby>を<ruby>棒<rt>ぼう</rt></ruby><ruby>線<rt>せん</rt></ruby>で<ruby>表<rt>あらわ</rt></ruby>した<ruby>図<rt>ず</rt></ruby><ruby>表<rt>ひょう</rt></ruby>である。
②　ガントチャートは，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>を<ruby>系<rt>けい</rt></ruby><ruby>統<rt>とう</rt></ruby>だてて<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>相<rt>そう</rt></ruby><ruby>互<rt>ご</rt></ruby>の<ruby>関<rt>かん</rt></ruby><ruby>連<rt>れん</rt></ruby>，<ruby>順<rt>じゅん</rt></ruby><ruby>序<rt>じょ</rt></ruby>や<ruby>日<rt>にっ</rt></ruby><ruby>数<rt>すう</rt></ruby>を<ruby>表<rt>あらわ</rt></ruby>した<ruby>図<rt>ず</rt></ruby><ruby>表<rt>ひょう</rt></ruby>である。
③　グラフ<ruby>式<rt>しき</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>ごとの<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>を<ruby>斜<rt>しゃ</rt></ruby><ruby>線<rt>せん</rt></ruby>で<ruby>表<rt>あらわ</rt></ruby>した<ruby>図<rt>ず</rt></ruby><ruby>表<rt>ひょう</rt></ruby>である。
④　<ruby>出<rt>で</rt></ruby><ruby>来<rt>き</rt></ruby><ruby>高<rt>だか</rt></ruby><ruby>累<rt>るい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>出<rt>で</rt></ruby><ruby>来<rt>き</rt></ruby><ruby>高<rt>だか</rt></ruby><ruby>比<rt>ひ</rt></ruby><ruby>率<rt>りつ</rt></ruby>の<ruby>累<rt>るい</rt></ruby><ruby>計<rt>けい</rt></ruby>を<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>で<ruby>表<rt>あらわ</rt></ruby>した<ruby>図<rt>ず</rt></ruby><ruby>表<rt>ひょう</rt></ruby>である。',
  'Trong các mô tả về các loại biểu đồ tiến độ và đặc điểm của chúng, tổ hợp nào liệt kê đầy đủ và chỉ gồm các mô tả phù hợp?
① Biểu đồ thanh ngang (bar chart) là biểu đồ thể hiện số ngày cần thiết của từng công việc bằng thanh ngang.
② Biểu đồ Gantt là biểu đồ sắp xếp có hệ thống nội dung công việc, thể hiện mối liên hệ, thứ tự và số ngày giữa các công việc.
③ Biểu đồ tiến độ dạng đồ thị là biểu đồ thể hiện tiến độ của từng hạng mục bằng đường xiên.
④ Đường cong sản lượng luỹ kế là biểu đồ thể hiện luỹ kế tỉ lệ sản lượng của toàn công trình bằng đường cong.',
  '[{"ja": "①②", "vi": "①②"}, {"ja": "②③", "vi": "②③"}, {"ja": "①③④", "vi": "①③④"}, {"ja": "②③④", "vi": "②③④"}]'::jsonb,
  2,
  'Đáp án (3) ①③④ là đúng.
② Sai: biểu đồ thể hiện có hệ thống mối liên hệ, thứ tự và số ngày giữa các công việc là biểu đồ mạng (ネットワーク式工程表). Biểu đồ Gantt (ガントチャート) có trục đứng là các công việc, trục ngang là tỉ lệ hoàn thành (%) của từng công việc; không thấy được số ngày cần thiết hay quan hệ giữa các công việc.
① Đúng: bar chart có trục ngang là thời gian (ngày), thể hiện thời gian từng công việc bằng thanh ngang, dễ hiểu.
③ Đúng: biểu đồ dạng đồ thị (グラフ式) thể hiện tiến độ từng hạng mục bằng đường xiên (trục ngang thời gian, trục đứng tỉ lệ hoàn thành).
④ Đúng: đường cong sản lượng luỹ kế (出来高累計曲線, đường cong chữ S) thể hiện luỹ kế tỉ lệ sản lượng của toàn công trình.
Từ vựng:
• 工程表 (こうていひょう): Biểu đồ tiến độ
• バーチャート: Biểu đồ thanh ngang
• ガントチャート: Biểu đồ Gantt
• 斜線 (しゃせん): Đường xiên
• 出来高 (できだか): Sản lượng (khối lượng đã hoàn thành)',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 61);

-- No.62
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 62, '施工管理',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>のネットワーク<ruby>式<rt>しき</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ～ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。ただし，<ruby>図<rt>ず</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>のイベント<ruby>間<rt>かん</rt></ruby>のＡ～Ｈは<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>，<ruby>数<rt>すう</rt></ruby><ruby>字<rt>じ</rt></ruby>は<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>日<rt>にっ</rt></ruby><ruby>数<rt>すう</rt></ruby>を<ruby>表<rt>あらわ</rt></ruby>す。
・［イ］<ruby>及<rt>およ</rt></ruby>び［ロ］は，クリティカルパス<ruby>上<rt>じょう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>である。
・<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｈの<ruby>最<rt>さい</rt></ruby><ruby>早<rt>そう</rt></ruby><ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>刻<rt>こく</rt></ruby>は，［ハ］である。
・この<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>期<rt>き</rt></ruby>は，［ニ］である。',
  'Tổ hợp từ ngữ điền vào ［イ］～［ニ］ trong đoạn văn về biểu đồ tiến độ dạng mạng ở hình dưới, tổ hợp nào đúng? Trong đó A～H giữa các sự kiện là nội dung công việc, các con số là số ngày làm việc.
・［イ］ và ［ロ］ là công việc nằm trên đường găng.
・Thời điểm bắt đầu sớm nhất của công việc H là ［ハ］.
・Tổng thời gian thi công của toàn bộ tiến độ này là ［ニ］.',
  '[{"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｂ　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｆ　ハ：16 <ruby>日<rt>にち</rt></ruby>　ニ：20 <ruby>日<rt>にち</rt></ruby>", "vi": "イ: Công việc B　ロ: Công việc F　ハ: 16 ngày　ニ: 20 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｄ　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｇ　ハ：15 <ruby>日<rt>にち</rt></ruby>　ニ：21 <ruby>日<rt>にち</rt></ruby>", "vi": "イ: Công việc D　ロ: Công việc G　ハ: 15 ngày　ニ: 21 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｂ　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｆ　ハ：16 <ruby>日<rt>にち</rt></ruby>　ニ：21 <ruby>日<rt>にち</rt></ruby>", "vi": "イ: Công việc B　ロ: Công việc F　ハ: 16 ngày　ニ: 21 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｄ　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｇ　ハ：15 <ruby>日<rt>にち</rt></ruby>　ニ：20 <ruby>日<rt>にち</rt></ruby>", "vi": "イ: Công việc D　ロ: Công việc G　ハ: 15 ngày　ニ: 20 ngày"}]'::jsonb,
  2,
  'Đáp án (3) là đúng.
Tính thời điểm sớm nhất (最早開始時刻) của từng sự kiện:
• Sự kiện ①: A = 5
• Sự kiện ③: 5 + B(5) = 10
• Sự kiện ②: 5 + D(7) = 12
• Sự kiện ④: max(5 + C(4) = 9; 10 + dummy(0) = 10) = 10
• Sự kiện ⑤: max(10 + E(5) = 15; 10 + F(6) = 16) = 16 → H bắt đầu sớm nhất ngày 16 (ハ)
• Sự kiện ⑥: max(16 + H(5) = 21; 12 + G(8) = 20) = 21 → tổng thời gian 21 ngày (ニ)
Đường găng (クリティカルパス): ⓪→①→③⇢④→⑤→⑥ = A → B → (dummy) → F → H = 5 + 5 + 0 + 6 + 5 = 21 ngày → B và F nằm trên đường găng (イ, ロ).
D → G chỉ có 5 + 7 + 8 = 20 ngày nên không phải đường găng.
Từ vựng:
• ネットワーク式工程表: Biểu đồ tiến độ dạng mạng
• クリティカルパス: Đường găng
• 最早開始時刻 (さいそうかいしじこく): Thời điểm bắt đầu sớm nhất
• 工期 (こうき): Thời gian thi công
• ダミー: Công việc ảo (mũi tên nét đứt)',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R8-1/q62.png?w=761&h=380'
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 62);

-- No.63
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 63, '施工管理',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>複<rt>ふく</rt></ruby><ruby>数<rt>すう</rt></ruby>の<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>混<rt>こん</rt></ruby><ruby>在<rt>ざい</rt></ruby>している<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>場<rt>じょう</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ～ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。
・<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>のうち，<ruby>一<rt>いち</rt></ruby>の<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>で<ruby>行<rt>おこな</rt></ruby>う<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>でその<ruby>一<rt>いち</rt></ruby><ruby>部<rt>ぶ</rt></ruby>を<ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>に<ruby>請<rt>う</rt></ruby>け<ruby>負<rt>お</rt></ruby>わせているものを［イ］という。
・［イ］のうち，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>者<rt>しゃ</rt></ruby>を［ロ］という。
・ロは，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>災<rt>さい</rt></ruby><ruby>害<rt>がい</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するため，［ハ］の<ruby>運<rt>うん</rt></ruby><ruby>営<rt>えい</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなくてはならない。
・ロは，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>の<ruby>巡<rt>じゅん</rt></ruby><ruby>視<rt>し</rt></ruby>を［ニ］<ruby>少<rt>すく</rt></ruby>なくとも1 <ruby>回<rt>かい</rt></ruby><ruby>行<rt>おこな</rt></ruby>わなくてはならない。',
  'Theo Luật An toàn và Vệ sinh Lao động, tổ hợp từ ngữ điền vào ［イ］～［ニ］ trong đoạn văn về hệ thống quản lý an toàn vệ sinh tại nơi làm việc có nhiều doanh nghiệp cùng làm việc, tổ hợp nào đúng?
・Trong các doanh nghiệp, doanh nghiệp giao thầu một phần công việc thực hiện tại một địa điểm cho nhà thầu được gọi là ［イ］.
・Trong ［イ］, doanh nghiệp làm ngành xây dựng… được gọi là ［ロ］.
・ロ phải tổ chức vận hành ［ハ］ để phòng ngừa tai nạn lao động.
・ロ phải tuần tra nơi làm việc ít nhất 1 lần ［ニ］.',
  '[{"ja": "イ：<ruby>元<rt>もと</rt></ruby><ruby>方<rt>かた</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ロ：<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>元<rt>もと</rt></ruby><ruby>方<rt>かた</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ハ：<ruby>協<rt>きょう</rt></ruby><ruby>議<rt>ぎ</rt></ruby><ruby>組<rt>そ</rt></ruby><ruby>織<rt>しき</rt></ruby>　ニ：<ruby>毎<rt>まい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>日<rt>び</rt></ruby>に", "vi": "イ: Doanh nghiệp đầu mối (元方事業者)　ロ: Doanh nghiệp đầu mối đặc định (特定元方事業者)　ハ: Tổ chức hiệp thương　ニ: Mỗi ngày làm việc"}, {"ja": "イ：<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>元<rt>もと</rt></ruby><ruby>方<rt>かた</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ロ：<ruby>元<rt>もと</rt></ruby><ruby>方<rt>かた</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ハ：<ruby>技<rt>ぎ</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>講<rt>こう</rt></ruby><ruby>習<rt>しゅう</rt></ruby>　ニ：<ruby>毎<rt>まい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>日<rt>び</rt></ruby>に", "vi": "イ: Doanh nghiệp đầu mối đặc định　ロ: Doanh nghiệp đầu mối　ハ: Khoá đào tạo kỹ năng　ニ: Mỗi ngày làm việc"}, {"ja": "イ：<ruby>元<rt>もと</rt></ruby><ruby>方<rt>かた</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ロ：<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>元<rt>もと</rt></ruby><ruby>方<rt>かた</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ハ：<ruby>技<rt>ぎ</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>講<rt>こう</rt></ruby><ruby>習<rt>しゅう</rt></ruby>　ニ：<ruby>毎<rt>まい</rt></ruby><ruby>週<rt>しゅう</rt></ruby>", "vi": "イ: Doanh nghiệp đầu mối　ロ: Doanh nghiệp đầu mối đặc định　ハ: Khoá đào tạo kỹ năng　ニ: Mỗi tuần"}, {"ja": "イ：<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>元<rt>もと</rt></ruby><ruby>方<rt>かた</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ロ：<ruby>元<rt>もと</rt></ruby><ruby>方<rt>かた</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ハ：<ruby>協<rt>きょう</rt></ruby><ruby>議<rt>ぎ</rt></ruby><ruby>組<rt>そ</rt></ruby><ruby>織<rt>しき</rt></ruby>　ニ：<ruby>毎<rt>まい</rt></ruby><ruby>週<rt>しゅう</rt></ruby>", "vi": "イ: Doanh nghiệp đầu mối đặc định　ロ: Doanh nghiệp đầu mối　ハ: Tổ chức hiệp thương　ニ: Mỗi tuần"}]'::jsonb,
  0,
  'Đáp án (1) là đúng.
イ = 元方事業者 (doanh nghiệp đầu mối): doanh nghiệp giao thầu một phần công việc tại cùng một địa điểm cho nhà thầu khác (Điều 15).
ロ = 特定元方事業者 (doanh nghiệp đầu mối đặc định): doanh nghiệp đầu mối thuộc ngành xây dựng, đóng tàu.
ハ = 協議組織 (tổ chức hiệp thương): doanh nghiệp đầu mối đặc định phải thành lập và vận hành tổ chức hiệp thương có các nhà thầu tham gia (Điều 30).
ニ = 毎作業日に (mỗi ngày làm việc): tuần tra nơi làm việc ít nhất 1 lần mỗi ngày làm việc.
Các nghĩa vụ khác của 特定元方事業者: liên lạc, điều phối công việc; hướng dẫn, hỗ trợ giáo dục an toàn của nhà thầu…
→ (2), (4) đảo イ và ロ; (3), (4) sai ハ hoặc ニ.
Từ vựng:
• 元方事業者 (もとかたじぎょうしゃ): Doanh nghiệp đầu mối
• 特定元方事業者 (とくていもとかたじぎょうしゃ): Doanh nghiệp đầu mối đặc định
• 協議組織 (きょうぎそしき): Tổ chức hiệp thương
• 巡視 (じゅんし): Tuần tra
• 混在 (こんざい): Cùng làm việc lẫn lộn',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 63);

-- No.64
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 64, '施工管理',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いた<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>において，<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>行<rt>おこな</rt></ruby>うべき<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ～ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。
・<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときに<ruby>定<rt>さだ</rt></ruby>める<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>には，<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>能<rt>のう</rt></ruby><ruby>力<rt>りょく</rt></ruby>，［イ］，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>が<ruby>示<rt>しめ</rt></ruby>されていなければならない。
・<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>転<rt>てん</rt></ruby><ruby>倒<rt>とう</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>転<rt>てん</rt></ruby><ruby>落<rt>らく</rt></ruby>により<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>が<ruby>生<rt>しょう</rt></ruby>ずるおそれのある<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>においては，<ruby>転<rt>てん</rt></ruby><ruby>倒<rt>とう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>を<ruby>有<rt>ゆう</rt></ruby>し，かつ，［ロ］を<ruby>備<rt>そな</rt></ruby>えたもの<ruby>以<rt>い</rt></ruby><ruby>外<rt>がい</rt></ruby>の<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>しないように<ruby>努<rt>つと</rt></ruby>めなければならない。
・<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby>について<ruby>誘<rt>ゆう</rt></ruby><ruby>導<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>を<ruby>置<rt>お</rt></ruby>くときは，<ruby>一<rt>いっ</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>合<rt>あい</rt></ruby><ruby>図<rt>ず</rt></ruby>を<ruby>定<rt>さだ</rt></ruby>め，［ハ］に<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>合<rt>あい</rt></ruby><ruby>図<rt>ず</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わせなければならない。
・<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，ニに，ブレーキ<ruby>及<rt>およ</rt></ruby>びクラツチの<ruby>機<rt>き</rt></ruby><ruby>能<rt>のう</rt></ruby>について<ruby>点<rt>てん</rt></ruby><ruby>検<rt>けん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。',
  'Theo Luật An toàn và Vệ sinh Lao động, tổ hợp từ ngữ điền vào ［イ］～［ニ］ trong đoạn văn về những việc người sử dụng lao động phải làm khi làm việc bằng máy xây dựng loại xe, tổ hợp nào đúng?
・Kế hoạch công việc lập khi làm việc phải thể hiện loại và năng lực máy sử dụng, ［イ］, và phương pháp làm việc.
・Ở nơi có nguy cơ gây nguy hiểm cho người lái do máy lật hoặc rơi, phải cố gắng không dùng máy xây dựng loại xe nào ngoài loại có kết cấu bảo vệ khi lật và có trang bị ［ロ］.
・Khi bố trí người hướng dẫn cho việc lái máy, phải quy định tín hiệu nhất định và cho ［ハ］ ra tín hiệu đó.
・Khi làm việc, phải kiểm tra chức năng phanh và ly hợp ［ニ］.',
  '[{"ja": "イ：<ruby>運<rt>うん</rt></ruby><ruby>行<rt>こう</rt></ruby><ruby>経<rt>けい</rt></ruby><ruby>路<rt>ろ</rt></ruby>　ロ：<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby>ブロック　ハ：<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ニ：その<ruby>日<rt>ひ</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby><ruby>前<rt>まえ</rt></ruby>", "vi": "イ: Tuyến đường di chuyển　ロ: Khối an toàn (chèn)　ハ: Người lái　ニ: Trước khi bắt đầu làm việc trong ngày"}, {"ja": "イ：<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>所<rt>しょ</rt></ruby><ruby>有<rt>ゆう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ロ：シートベルト　ハ：<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ニ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>前<rt>ぜん</rt></ruby><ruby>日<rt>じつ</rt></ruby>", "vi": "イ: Chủ sở hữu máy　ロ: Dây an toàn　ハ: Người lái　ニ: Ngày hôm trước ngày làm việc"}, {"ja": "イ：<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>所<rt>しょ</rt></ruby><ruby>有<rt>ゆう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ロ：<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby>ブロック　ハ：<ruby>誘<rt>ゆう</rt></ruby><ruby>導<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ニ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>前<rt>ぜん</rt></ruby><ruby>日<rt>じつ</rt></ruby>", "vi": "イ: Chủ sở hữu máy　ロ: Khối an toàn (chèn)　ハ: Người hướng dẫn　ニ: Ngày hôm trước ngày làm việc"}, {"ja": "イ：<ruby>運<rt>うん</rt></ruby><ruby>行<rt>こう</rt></ruby><ruby>経<rt>けい</rt></ruby><ruby>路<rt>ろ</rt></ruby>　ロ：シートベルト　ハ：<ruby>誘<rt>ゆう</rt></ruby><ruby>導<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ニ：その<ruby>日<rt>ひ</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby><ruby>前<rt>まえ</rt></ruby>", "vi": "イ: Tuyến đường di chuyển　ロ: Dây an toàn　ハ: Người hướng dẫn　ニ: Trước khi bắt đầu làm việc trong ngày"}]'::jsonb,
  3,
  'Đáp án (4) là đúng.
イ = 運行経路 (tuyến đường di chuyển): kế hoạch công việc phải ghi loại, năng lực máy; tuyến đường di chuyển; phương pháp làm việc (Quy tắc ATVSLĐ, Điều 155).
ロ = シートベルト (dây an toàn): ở nơi có nguy cơ lật, rơi phải cố gắng dùng máy có kết cấu bảo vệ khi lật (ROPS) và có dây an toàn.
ハ = 誘導者 (người hướng dẫn): tín hiệu do người hướng dẫn ra, người lái phải làm theo tín hiệu đó (Điều 159).
ニ = その日の作業開始前 (trước khi bắt đầu làm việc trong ngày): kiểm tra phanh, ly hợp trước khi bắt đầu làm việc mỗi ngày (Điều 170).
→ (1), (2), (3) có vế sai: "chủ sở hữu máy", "khối an toàn", "người lái ra tín hiệu", "ngày hôm trước".
Từ vựng:
• 車両系建設機械 (しゃりょうけいけんせつきかい): Máy xây dựng loại xe
• 運行経路 (うんこうけいろ): Tuyến đường di chuyển
• 転倒時保護構造 (てんとうじほごこうぞう): Kết cấu bảo vệ khi lật (ROPS)
• 誘導者 (ゆうどうしゃ): Người hướng dẫn
• 点検 (てんけん): Kiểm tra',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 64);

-- No.65
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 65, '施工管理',
  '<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられるヒストグラムに<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもののみを<ruby>全<rt>すべ</rt></ruby>てあげている<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せ</strong>はどれか。
①　ヒストグラムは，<ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>値<rt>ち</rt></ruby>のばらつきを<ruby>知<rt>し</rt></ruby>るのに<ruby>最<rt>もっと</rt></ruby>も<ruby>簡<rt>かん</rt></ruby><ruby>単<rt>たん</rt></ruby>で<ruby>効<rt>こう</rt></ruby><ruby>率<rt>りつ</rt></ruby><ruby>的<rt>てき</rt></ruby>な<ruby>統<rt>とう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>手<rt>しゅ</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。
②　ヒストグラムは，データがどんな<ruby>分<rt>ぶん</rt></ruby><ruby>布<rt>ぷ</rt></ruby>をしているのかを<ruby>表<rt>あらわ</rt></ruby>した<ruby>柱<rt>ちゅう</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>図<rt>ず</rt></ruby>である。
③　<ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>値<rt>ち</rt></ruby>が<ruby>規<rt>き</rt></ruby><ruby>格<rt>かく</rt></ruby><ruby>値<rt>ち</rt></ruby>の<ruby>中<rt>ちゅう</rt></ruby><ruby>央<rt>おう</rt></ruby>で<ruby>左<rt>さ</rt></ruby><ruby>右<rt>ゆう</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>称<rt>しょう</rt></ruby>なヒストグラムは，<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>が<ruby>良<rt>りょう</rt></ruby><ruby>好<rt>こう</rt></ruby>である。
④　ヒストグラムでは，<ruby>縦<rt>たて</rt></ruby><ruby>軸<rt>じく</rt></ruby>に<ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>値<rt>ち</rt></ruby>，<ruby>横<rt>よこ</rt></ruby><ruby>軸<rt>じく</rt></ruby>に<ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>値<rt>ち</rt></ruby>を<ruby>示<rt>しめ</rt></ruby>している。',
  'Trong các mô tả về biểu đồ tần suất (histogram) dùng trong quản lý chất lượng, tổ hợp nào liệt kê đầy đủ và chỉ gồm các mô tả phù hợp?
① Histogram là phương pháp thống kê đơn giản và hiệu quả nhất để biết độ phân tán của giá trị đo.
② Histogram là biểu đồ cột thể hiện dữ liệu có dạng phân bố như thế nào.
③ Histogram có giá trị trung bình nằm ở giữa khoảng tiêu chuẩn và đối xứng trái phải thì quản lý chất lượng là tốt.
④ Histogram có trục đứng là giá trị trung bình, trục ngang là giá trị đo.',
  '[{"ja": "①④", "vi": "①④"}, {"ja": "②③", "vi": "②③"}, {"ja": "①②③", "vi": "①②③"}, {"ja": "②③④", "vi": "②③④"}]'::jsonb,
  2,
  'Đáp án (3) ①②③ là đúng.
④ Sai: histogram có trục ngang là giá trị đo (chia thành các khoảng), trục đứng là TẦN SỐ (度数) — số lượng dữ liệu rơi vào mỗi khoảng, không phải giá trị trung bình.
① Đúng: histogram là công cụ đơn giản, hiệu quả nhất để nắm được độ phân tán (ばらつき) của dữ liệu.
② Đúng: histogram là biểu đồ cột (柱状図) thể hiện dạng phân bố của dữ liệu.
③ Đúng: phân bố hình chuông, đối xứng, giá trị trung bình nằm giữa giới hạn trên và dưới của tiêu chuẩn, có đủ khoảng dư → trạng thái quản lý tốt.
Từ vựng:
• ヒストグラム: Biểu đồ tần suất
• ばらつき: Độ phân tán
• 柱状図 (ちゅうじょうず): Biểu đồ cột
• 規格値 (きかくち): Giá trị tiêu chuẩn
• 度数 (どすう): Tần số',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 65);

-- No.66
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 66, '施工管理',
  '<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めにおける<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する①～④の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもののみを<ruby>全<rt>すべ</rt></ruby>てあげている<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せ</strong>はどれか。
①　<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>は，<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby>を<ruby>仕<rt>し</rt></ruby><ruby>様<rt>よう</rt></ruby><ruby>書<rt>しょ</rt></ruby>に<ruby>明<rt>めい</rt></ruby><ruby>示<rt>じ</rt></ruby>し，<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めの<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>を<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>任<rt>まか</rt></ruby>せる<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。
②　<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>は，<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>機<rt>き</rt></ruby><ruby>種<rt>しゅ</rt></ruby>や<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>回<rt>かい</rt></ruby><ruby>数<rt>すう</rt></ruby>，<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>し<ruby>厚<rt>あつ</rt></ruby>さ<ruby>等<rt>とう</rt></ruby>を<ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby>する<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。
③　<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めは，<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>や<ruby>土<rt>つち</rt></ruby>の<ruby>支<rt>し</rt></ruby><ruby>持<rt>じ</rt></ruby><ruby>力<rt>りょく</rt></ruby>の<ruby>増<rt>ぞう</rt></ruby><ruby>加<rt>か</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>とし，<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>な<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>特<rt>とく</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>得<rt>え</rt></ruby>られるように<ruby>行<rt>おこな</rt></ruby>う。
④　ICT <ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby>とは，<ruby>土<rt>ど</rt></ruby><ruby>木<rt>ぼく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>で，<ruby>電<rt>でん</rt></ruby><ruby>子<rt>し</rt></ruby><ruby>情<rt>じょう</rt></ruby><ruby>報<rt>ほう</rt></ruby>を<ruby>活<rt>かつ</rt></ruby><ruby>用<rt>よう</rt></ruby>して<ruby>効<rt>こう</rt></ruby><ruby>率<rt>りつ</rt></ruby><ruby>的<rt>てき</rt></ruby>で<ruby>高<rt>こう</rt></ruby><ruby>精<rt>せい</rt></ruby><ruby>度<rt>ど</rt></ruby>な<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うものである。',
  'Trong các mô tả ①～④ về quản lý chất lượng đầm nén nền đắp, tổ hợp nào liệt kê đầy đủ và chỉ gồm các mô tả phù hợp?
① Phương thức quy định phương pháp là ghi rõ chất lượng nền đắp trong chỉ dẫn kỹ thuật và giao phương pháp đầm nén cho nhà thầu.
② Phương thức quy định chất lượng là quy định loại máy đầm, số lần đầm, chiều dày rải vật liệu đắp…
③ Đầm nén nền đắp nhằm mục đích ổn định mái dốc, tăng sức chịu tải của đất…, và được thực hiện để đạt được đặc tính cường độ cần thiết.
④ Công tác đất ICT là thi công hiệu quả, độ chính xác cao trong công trình xây dựng dân dụng bằng cách tận dụng thông tin điện tử.',
  '[{"ja": "①②", "vi": "①②"}, {"ja": "③④", "vi": "③④"}, {"ja": "①②③", "vi": "①②③"}, {"ja": "②③④", "vi": "②③④"}]'::jsonb,
  1,
  'Đáp án (2) ③④ là đúng.
① Sai: mô tả này là của phương thức quy định CHẤT LƯỢNG (品質規定方式): quy định chất lượng nền đắp (độ chặt, độ ẩm…) trong chỉ dẫn kỹ thuật, còn phương pháp đầm giao cho nhà thầu.
② Sai: mô tả này là của phương thức quy định PHƯƠNG PHÁP (工法規定方式): quy định loại máy đầm, số lần đầm, chiều dày rải… (thường quản lý bằng GNSS/TS).
→ ① và ② đã bị đảo tên.
③ Đúng: mục đích đầm nén là ổn định mái dốc, tăng sức chịu tải, giảm lún và tính thấm.
④ Đúng: ICT土工 dùng khảo sát bằng UAV/máy quét laser, máy thi công điều khiển bằng ICT, mô hình 3D… để thi công hiệu quả, chính xác cao.
Từ vựng:
• 工法規定方式 (こうほうきていほうしき): Phương thức quy định phương pháp
• 品質規定方式 (ひんしつきていほうしき): Phương thức quy định chất lượng
• 締固め回数 (しめかためかいすう): Số lần đầm
• 支持力 (しじりょく): Sức chịu tải
• ICT土工 (ICTどこう): Công tác đất ứng dụng ICT',
  NULL
from public.exams e
where e.year_label = 'R8-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 66);

-- Chuẩn hoá xuống dòng CRLF → LF cho đề R8-1
update public.questions q set
  question_ja = replace(q.question_ja, chr(13), ''),
  question_vi = replace(q.question_vi, chr(13), ''),
  explanation_vi = replace(q.explanation_vi, chr(13), ''),
  options = (select jsonb_agg(jsonb_build_object('ja', replace(o->>'ja', chr(13), ''),
                                                 'vi', replace(o->>'vi', chr(13), '')) order by i)
             from jsonb_array_elements(q.options) with ordinality t(o, i))
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and jsonb_typeof(q.options) = 'array';

commit;

-- Kiểm tra:
-- select question_number, category, correct_answer, image_url from public.questions
--  where exam_id = (select id from public.exams where year_label = 'R8-1') order by question_number;
