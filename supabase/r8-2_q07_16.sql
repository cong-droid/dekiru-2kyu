-- =====================================================================
-- Dekiru 2kyu — 令和8年度 後期 (Reiwa 8 - Kỳ sau) · R8-2 · No.7 ～ No.16
-- Nguồn: 2q-doboku-r8-koki-mondai.pdf + 2q-doboku-r8-koki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.7→1, No.8→4, No.9→2, No.10→2, No.11→4, No.12→3, No.13→1, No.14→4, No.15→3, No.16→2
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn: đề chỉ tạo nếu chưa có,
--   câu chỉ INSERT nếu (exam_id, question_number) chưa tồn tại. Không đụng đề khác.
-- Ảnh: No.16 → cần upload (extract_figures.py --exam R8-2 --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select '令和8年度 後期 (Reiwa 8 - Kỳ sau)', 'R8-2', '2kyu', '1次', 66, 130, true, 2
where not exists (select 1 from public.exams where year_label = 'R8-2');

-- No.7
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 7, '土木一般',
  '<ruby>土<rt>ど</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>における「<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>名<rt>めい</rt></ruby>」とその「<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>の<ruby>利<rt>り</rt></ruby><ruby>用<rt>よう</rt></ruby>」の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。
［<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>名<rt>めい</rt></ruby>］［<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>の<ruby>利<rt>り</rt></ruby><ruby>用<rt>よう</rt></ruby>］',
  'Trong các tổ hợp "Tên thí nghiệm" và "Ứng dụng kết quả thí nghiệm" của thí nghiệm đất dưới đây, tổ hợp nào KHÔNG phù hợp?
[Tên thí nghiệm] [Ứng dụng kết quả thí nghiệm]',
  '[{"ja": "<ruby>砂<rt>すな</rt></ruby><ruby>置<rt>ち</rt></ruby><ruby>換<rt>かん</rt></ruby><ruby>法<rt>ほう</rt></ruby>による<ruby>土<rt>つち</rt></ruby>の<ruby>密<rt>みつ</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>　…　<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>改<rt>かい</rt></ruby><ruby>良<rt>りょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>の<ruby>選<rt>せん</rt></ruby><ruby>定<rt>てい</rt></ruby>", "vi": "Thí nghiệm khối lượng thể tích đất bằng phương pháp rót cát … Lựa chọn phương pháp cải tạo nền"}, {"ja": "<ruby>突<rt>つき</rt></ruby><ruby>固<rt>かた</rt></ruby>めによる<ruby>土<rt>つち</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>　…　<ruby>土<rt>つち</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>", "vi": "Thí nghiệm đầm nén đất (đầm chặt) … Quản lý đầm nén đất"}, {"ja": "<ruby>土<rt>つち</rt></ruby>の<ruby>液<rt>えき</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>界<rt>かい</rt></ruby>・<ruby>塑<rt>そ</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>界<rt>かい</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>　…　<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>の<ruby>適<rt>てき</rt></ruby><ruby>否<rt>ひ</rt></ruby>の<ruby>判<rt>はん</rt></ruby><ruby>断<rt>だん</rt></ruby>", "vi": "Thí nghiệm giới hạn chảy・giới hạn dẻo của đất … Đánh giá đất có phù hợp làm vật liệu đắp hay không"}, {"ja": "<ruby>土<rt>つち</rt></ruby>の<ruby>一<rt>いち</rt></ruby><ruby>軸<rt>じく</rt></ruby><ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>　…　<ruby>支<rt>し</rt></ruby><ruby>持<rt>じ</rt></ruby><ruby>力<rt>りょく</rt></ruby>の<ruby>推<rt>すい</rt></ruby><ruby>定<rt>てい</rt></ruby>", "vi": "Thí nghiệm nén một trục (nở hông tự do) … Ước tính sức chịu tải"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp KHÔNG phù hợp.
(1) Sai: thí nghiệm rót cát (砂置換法) đo khối lượng thể tích (độ chặt) của đất tại hiện trường, dùng để quản lý đầm nén (kiểm tra độ chặt K) chứ không dùng để chọn phương pháp cải tạo nền.
(2) Đúng: thí nghiệm đầm nén (突固め試験) cho khối lượng thể tích khô lớn nhất và độ ẩm tối ưu → dùng làm chuẩn quản lý đầm nén.
(3) Đúng: giới hạn chảy/giới hạn dẻo (độ sệt) dùng để phân loại đất và đánh giá vật liệu đắp có phù hợp hay không.
(4) Đúng: thí nghiệm nén một trục cho cường độ nén nở hông $q_u$ → ước tính sức chịu tải, ổn định của nền đất dính.
Từ vựng:
• 砂置換法 (すなちかんほう): Phương pháp rót cát (thay thế cát)
• 締固め (しめかため): Đầm nén
• 液性限界 (えきせいげんかい): Giới hạn chảy
• 塑性限界 (そせいげんかい): Giới hạn dẻo
• 一軸圧縮試験 (いちじくあっしゅくしけん): Thí nghiệm nén một trục',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 7);

-- No.8
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 8, '土木一般',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>における<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công nền đắp đường, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>は，<ruby>予<rt>あらかじ</rt></ruby>め<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>完<rt>かん</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>後<rt>ご</rt></ruby>に<ruby>不<rt>ふ</rt></ruby><ruby>同<rt>どう</rt></ruby><ruby>沈<rt>ちん</rt></ruby><ruby>下<rt>か</rt></ruby>や<ruby>破<rt>は</rt></ruby><ruby>壊<rt>かい</rt></ruby>を<ruby>生<rt>しょう</rt></ruby>じるおそれがないか<ruby>検<rt>けん</rt></ruby><ruby>討<rt>とう</rt></ruby>する。", "vi": "Với nền tự nhiên dưới nền đắp, cần kiểm tra trước xem sau khi hoàn thành nền đắp có nguy cơ lún lệch hay phá hoại hay không."}, {"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めの<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>は，<ruby>土<rt>つち</rt></ruby>の<ruby>空<rt>くう</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>隙<rt>げき</rt></ruby>を<ruby>少<rt>すく</rt></ruby>なくすることにより，<ruby>土<rt>つち</rt></ruby>を<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>した<ruby>状<rt>じょう</rt></ruby><ruby>態<rt>たい</rt></ruby>にすることである。", "vi": "Mục đích của đầm nén nền đắp là làm giảm lỗ rỗng chứa khí trong đất, qua đó đưa đất về trạng thái ổn định."}, {"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>には，<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>と<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>があり，どちらを<ruby>適<rt>てき</rt></ruby><ruby>用<rt>よう</rt></ruby>するかは<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>性<rt>せい</rt></ruby><ruby>格<rt>かく</rt></ruby>・<ruby>規<rt>き</rt></ruby><ruby>模<rt>ぼ</rt></ruby>・<ruby>土<rt>ど</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>条<rt>じょう</rt></ruby><ruby>件<rt>けん</rt></ruby><ruby>等<rt>とう</rt></ruby>，<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>状<rt>じょう</rt></ruby><ruby>況<rt>きょう</rt></ruby>を<ruby>踏<rt>ふ</rt></ruby>まえ<ruby>判<rt>はん</rt></ruby><ruby>断<rt>だん</rt></ruby>する。", "vi": "Quản lý đầm nén trong thi công nền đắp có phương thức quy định chất lượng và phương thức quy định phương pháp thi công; áp dụng phương thức nào được quyết định dựa trên tình hình hiện trường như tính chất, quy mô công trình, điều kiện đất…"}, {"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>の<ruby>自<rt>し</rt></ruby><ruby>然<rt>ぜん</rt></ruby><ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>が<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>の<ruby>範<rt>はん</rt></ruby><ruby>囲<rt>い</rt></ruby><ruby>内<rt>ない</rt></ruby>にないときは，<ruby>空<rt>くう</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>量<rt>りょう</rt></ruby>の<ruby>調<rt>ちょう</rt></ruby><ruby>節<rt>せつ</rt></ruby>が<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>となる。", "vi": "Khi độ ẩm tự nhiên của vật liệu đắp không nằm trong phạm vi độ ẩm thi công thì cần điều chỉnh hàm lượng khí."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: khi độ ẩm tự nhiên nằm ngoài phạm vi độ ẩm thi công thì phải điều chỉnh ĐỘ ẨM (含水量調節): phơi khô, rạch rãnh thoát nước khi quá ướt; tưới nước khi quá khô. "Điều chỉnh hàm lượng khí" là khái niệm của bê tông, không dùng cho đất đắp.
(1) Đúng: phải khảo sát nền tự nhiên trước để tránh lún lệch, trượt phá hoại sau khi đắp.
(2) Đúng: đầm nén làm giảm lỗ rỗng khí, tăng độ chặt → đất ổn định, giảm thấm và lún.
(3) Đúng: có 2 phương thức quản lý đầm nén: quy định chất lượng (độ chặt, độ bão hoà…) và quy định phương pháp (loại máy lu, số lượt lu, chiều dày lớp), chọn theo điều kiện hiện trường.
Từ vựng:
• 盛土 (もりど): Nền đắp
• 不同沈下 (ふどうちんか): Lún lệch (lún không đều)
• 空気間隙 (くうきかんげき): Lỗ rỗng chứa khí
• 品質規定方式 (ひんしつきていほうしき): Phương thức quy định chất lượng
• 施工含水比 (せこうがんすいひ): Độ ẩm thi công',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 8);

-- No.9
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 9, '土木一般',
  '<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>における<ruby>改<rt>かい</rt></ruby><ruby>良<rt>りょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>のうち，<ruby>表<rt>ひょう</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>するもの</strong>はどれか。',
  'Trong các phương pháp cải tạo nền đất yếu, phương pháp nào thuộc nhóm phương pháp xử lý lớp mặt (表層処理工法)?',
  '[{"ja": "<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>置<rt>ち</rt></ruby><ruby>換<rt>かん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp đào thay đất"}, {"ja": "サンドマット<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp đệm cát (sand mat)"}, {"ja": "ディープウェル<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp giếng sâu (deep well)"}, {"ja": "<ruby>深<rt>しん</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp trộn sâu (trộn xi măng dưới sâu)"}]'::jsonb,
  1,
  'Đáp án (2) là phương pháp xử lý lớp mặt.
(2) Đúng: đệm cát (サンドマット) là trải lớp cát dày 0,5～1,2 m trên mặt nền yếu để làm lớp thoát nước phía trên và đảm bảo đường đi cho máy thi công (trafficability) → thuộc nhóm xử lý lớp mặt.
(1) Sai: đào thay đất (掘削置換工法) thuộc nhóm phương pháp thay thế (置換工法).
(3) Sai: giếng sâu (ディープウェル) hạ mực nước ngầm → thuộc nhóm hạ mực nước ngầm (地下水位低下工法).
(4) Sai: trộn sâu (深層混合処理) trộn xi măng/vôi với đất dưới sâu → thuộc nhóm gia cố (固結工法).
Các phương pháp xử lý lớp mặt khác: trải vải địa kỹ thuật (敷設材工法), trộn vôi/xi măng lớp mặt (表層混合処理), rãnh thoát nước mặt (表層排水).
Từ vựng:
• 軟弱地盤 (なんじゃくじばん): Nền đất yếu
• 表層処理工法 (ひょうそうしょりこうほう): Phương pháp xử lý lớp mặt
• 置換 (ちかん): Thay thế
• 深層混合処理 (しんそうこんごうしょり): Trộn sâu
• 固結工法 (こけつこうほう): Phương pháp gia cố (đông kết)',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 9);

-- No.10
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 10, '土木一般',
  'コンクリートに<ruby>用<rt>もち</rt></ruby>いられる<ruby>混<rt>こん</rt></ruby><ruby>和<rt>わ</rt></ruby><ruby>材<rt>ざい</rt></ruby>のうち，<ruby>収<rt>しゅう</rt></ruby><ruby>縮<rt>しゅく</rt></ruby>に<ruby>伴<rt>ともな</rt></ruby>うひび<ruby>割<rt>わ</rt></ruby>れの<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby>を<ruby>低<rt>てい</rt></ruby><ruby>減<rt>げん</rt></ruby>することができる<ruby>混<rt>こん</rt></ruby><ruby>和<rt>わ</rt></ruby><ruby>材<rt>ざい</rt></ruby>として，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các phụ gia khoáng (混和材) dùng cho bê tông, loại nào phù hợp để giảm phát sinh vết nứt do co ngót?',
  '[{"ja": "<ruby>高<rt>こう</rt></ruby><ruby>炉<rt>ろ</rt></ruby>スラグ<ruby>微<rt>び</rt></ruby><ruby>粉<rt>ふん</rt></ruby><ruby>末<rt>まつ</rt></ruby>", "vi": "Bột xỉ lò cao"}, {"ja": "<ruby>膨<rt>ぼう</rt></ruby><ruby>張<rt>ちょう</rt></ruby><ruby>材<rt>ざい</rt></ruby>", "vi": "Phụ gia nở (chất trương nở)"}, {"ja": "フライアッシュ", "vi": "Tro bay"}, {"ja": "シリカフューム", "vi": "Muội silic (silica fume)"}]'::jsonb,
  1,
  'Đáp án (2) là phù hợp.
(2) Đúng: phụ gia nở (膨張材) tạo ra giãn nở trong quá trình đông cứng, bù lại co ngót khô → giảm vết nứt do co ngót.
(1) Sai: bột xỉ lò cao (高炉スラグ微粉末) chủ yếu tăng độ bền lâu dài, kín nước, chống xâm nhập muối, chống phản ứng kiềm-silic; không phải loại chuyên để giảm co ngót.
(3) Sai: tro bay (フライアッシュ) cải thiện tính công tác, giảm nhiệt thuỷ hoá, tăng cường độ dài hạn.
(4) Sai: muội silic (シリカフューム) dùng để chế tạo bê tông cường độ cao, rất đặc chắc.
Từ vựng:
• 混和材 (こんわざい): Phụ gia khoáng (dùng lượng lớn, tính vào thể tích)
• 収縮 (しゅうしゅく): Co ngót
• 膨張材 (ぼうちょうざい): Phụ gia nở
• 高炉スラグ微粉末 (こうろスラグびふんまつ): Bột xỉ lò cao
• 低減 (ていげん): Giảm bớt',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 10);

-- No.11
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 11, '土木一般',
  'コンクリートの<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby>・<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>みに<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về vận chuyển・đổ bê tông, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "バケットにより<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>内<rt>ない</rt></ruby>での<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby>をクレーンで<ruby>行<rt>おこな</rt></ruby>う<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby><ruby>分<rt>ぶん</rt></ruby><ruby>離<rt>り</rt></ruby>を<ruby>起<rt>お</rt></ruby>こしにくい。", "vi": "Phương pháp vận chuyển trong công trường bằng thùng (bucket) treo trên cần trục ít gây phân tầng vật liệu."}, {"ja": "<ruby>降<rt>こう</rt></ruby><ruby>雨<rt>う</rt></ruby>や<ruby>強<rt>きょう</rt></ruby><ruby>風<rt>ふう</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>天<rt>てん</rt></ruby><ruby>候<rt>こう</rt></ruby>への<ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>をとっておく。", "vi": "Chuẩn bị sẵn biện pháp đối phó với thời tiết như mưa, gió mạnh…"}, {"ja": "<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>み<ruby>前<rt>まえ</rt></ruby>には，<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>や<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby>の<ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>，<ruby>清<rt>せい</rt></ruby><ruby>掃<rt>そう</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>態<rt>たい</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>する。", "vi": "Trước khi đổ, kiểm tra bố trí cốt thép, ván khuôn và tình trạng vệ sinh."}, {"ja": "<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>み<ruby>前<rt>まえ</rt></ruby>の<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>内<rt>ない</rt></ruby>にたまった<ruby>水<rt>みず</rt></ruby>は，そのまま<ruby>残<rt>のこ</rt></ruby>しておく。", "vi": "Nước đọng trong ván khuôn trước khi đổ được để nguyên như vậy."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: nước đọng trong ván khuôn phải được loại bỏ trước khi đổ, vì nước làm tăng tỉ lệ nước/xi măng cục bộ, gây giảm cường độ và phân tầng.
(1) Đúng: thùng (バケット) treo cần trục vận chuyển bê tông ít rung lắc, ít gây phân tầng — là phương pháp được khuyến nghị.
(2) Đúng: phải chuẩn bị che chắn mưa, gió… vì thời tiết ảnh hưởng trực tiếp đến chất lượng bê tông.
(3) Đúng: trước khi đổ phải kiểm tra vị trí cốt thép, ván khuôn, và dọn sạch rác, mạt cưa… bên trong.
Từ vựng:
• 運搬 (うんぱん): Vận chuyển
• 打込み (うちこみ): Đổ bê tông
• 材料分離 (ざいりょうぶんり): Phân tầng vật liệu
• 型枠 (かたわく): Ván khuôn
• 清掃 (せいそう): Vệ sinh, dọn sạch',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 11);

-- No.12
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 12, '土木一般',
  '<ruby>各<rt>かく</rt></ruby><ruby>種<rt>しゅ</rt></ruby>のコンクリートに<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về các loại bê tông, mô tả nào phù hợp?',
  '[{"ja": "<ruby>寒<rt>かん</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>コンクリートとしての<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>を<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>とするのは，<ruby>日<rt>にち</rt></ruby><ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>温<rt>おん</rt></ruby>が5℃<ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>になると<ruby>想<rt>そう</rt></ruby><ruby>定<rt>てい</rt></ruby>されるときである。", "vi": "Cần thi công theo bê tông mùa lạnh khi dự kiến nhiệt độ trung bình ngày từ 5℃ trở xuống."}, {"ja": "<ruby>高<rt>こう</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>コンクリートの<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>は，コンクリート<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>示<rt>し</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>書<rt>しょ</rt></ruby>では$200 \\sim 300\\ \\mathrm{N/mm^2}$のコンクリートである。", "vi": "Theo Tiêu chuẩn kỹ thuật bê tông (コンクリート標準示方書), bê tông cường độ cao là bê tông có cường độ thiết kế $200 \\sim 300\\ \\mathrm{N/mm^2}$."}, {"ja": "<ruby>水<rt>すい</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>コンクリートの<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>みには，<ruby>静<rt>せい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>で<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>が<ruby>分<rt>ぶん</rt></ruby><ruby>離<rt>り</rt></ruby>しないよう，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>としてトレミー<ruby>管<rt>かん</rt></ruby><ruby>若<rt>も</rt></ruby>しくはコンクリートポンプを<ruby>用<rt>もち</rt></ruby>いる。", "vi": "Khi đổ bê tông dưới nước, để vật liệu không bị phân tầng trong nước tĩnh, về nguyên tắc dùng ống tremie hoặc bơm bê tông."}, {"ja": "マスコンクリートでは，セメントのアルカリシリカ<ruby>反<rt>はん</rt></ruby><ruby>応<rt>のう</rt></ruby>による<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby>に<ruby>伴<rt>ともな</rt></ruby>うひび<ruby>割<rt>わ</rt></ruby>れに<ruby>対<rt>たい</rt></ruby>する<ruby>注<rt>ちゅう</rt></ruby><ruby>意<rt>い</rt></ruby>が<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>である。", "vi": "Với bê tông khối lớn, cần chú ý vết nứt do ứng suất nhiệt của kết cấu gây ra bởi phản ứng kiềm-silic của xi măng."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả phù hợp.
(3) Đúng: bê tông dưới nước phải đổ trong nước tĩnh, về nguyên tắc dùng ống tremie (トレミー管) hoặc bơm bê tông, đầu ống luôn ngập trong bê tông để tránh phân tầng, rửa trôi xi măng.
(1) Sai: bê tông mùa lạnh (寒中コンクリート) áp dụng khi nhiệt độ trung bình ngày dự kiến từ 4℃ trở xuống, không phải 5℃.
(2) Sai: theo Tiêu chuẩn kỹ thuật bê tông, bê tông cường độ cao có cường độ thiết kế khoảng $50 \sim 100\ \mathrm{N/mm^2}$; $200 \sim 300\ \mathrm{N/mm^2}$ là quá lớn.
(4) Sai: ứng suất nhiệt của bê tông khối lớn (マスコンクリート) là do nhiệt thuỷ hoá (水和熱) của xi măng, không phải do phản ứng kiềm-silic.
Từ vựng:
• 寒中コンクリート (かんちゅうコンクリート): Bê tông mùa lạnh
• 設計基準強度 (せっけいきじゅんきょうど): Cường độ thiết kế
• 水中コンクリート (すいちゅうコンクリート): Bê tông dưới nước
• マスコンクリート: Bê tông khối lớn
• 水和熱 (すいわねつ): Nhiệt thuỷ hoá',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 12);

-- No.13
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 13, '土木一般',
  'コンクリートの<ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về bảo dưỡng bê tông, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby>セメントの<ruby>湿<rt>しつ</rt></ruby><ruby>潤<rt>じゅん</rt></ruby><ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>は，<ruby>早<rt>そう</rt></ruby><ruby>強<rt>きょう</rt></ruby>ポルトランドセメントより<ruby>短<rt>みじか</rt></ruby>くする。", "vi": "Thời gian bảo dưỡng ẩm của xi măng hỗn hợp được lấy ngắn hơn so với xi măng poóc-lăng đóng rắn nhanh."}, {"ja": "<ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>は<ruby>有<rt>ゆう</rt></ruby><ruby>害<rt>がい</rt></ruby>な<ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby>や<ruby>変<rt>へん</rt></ruby><ruby>形<rt>けい</rt></ruby>を<ruby>加<rt>くわ</rt></ruby>えないようコンクリートを<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>する。", "vi": "Trong thời gian bảo dưỡng, bảo vệ bê tông để không chịu ứng suất hay biến dạng có hại."}, {"ja": "<ruby>寒<rt>さむ</rt></ruby>い<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>には，ヒーター<ruby>等<rt>とう</rt></ruby>で<ruby>給<rt>きゅう</rt></ruby><ruby>熱<rt>ねつ</rt></ruby>してコンクリート<ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby>を<ruby>適<rt>てき</rt></ruby><ruby>切<rt>せつ</rt></ruby>に<ruby>保<rt>たも</rt></ruby>つ。", "vi": "Khi trời lạnh, cấp nhiệt bằng máy sưởi… để giữ nhiệt độ bê tông thích hợp."}, {"ja": "<ruby>暑<rt>あつ</rt></ruby>い<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>には，<ruby>散<rt>さん</rt></ruby><ruby>水<rt>すい</rt></ruby>して<ruby>放<rt>ほう</rt></ruby><ruby>熱<rt>ねつ</rt></ruby>させてコンクリート<ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby>を<ruby>適<rt>てき</rt></ruby><ruby>切<rt>せつ</rt></ruby>に<ruby>保<rt>たも</rt></ruby>つ。", "vi": "Khi trời nóng, tưới nước để toả nhiệt, giữ nhiệt độ bê tông thích hợp."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG phù hợp.
(1) Sai: xi măng hỗn hợp (xi măng xỉ lò cao, xi măng tro bay…) phát triển cường độ chậm nên thời gian bảo dưỡng ẩm phải DÀI hơn. Chuẩn tham khảo (nhiệt độ trung bình ngày ≥ 15℃): xi măng đóng rắn nhanh 3 ngày, xi măng poóc-lăng thường 5 ngày, xi măng hỗn hợp loại B 7 ngày.
(2) Đúng: trong thời gian bảo dưỡng phải tránh rung động, va đập, chất tải gây hại cho bê tông.
(3) Đúng: khi lạnh phải giữ ấm, cấp nhiệt để bê tông không bị đóng băng sớm.
(4) Đúng: khi nóng phải tưới nước, che nắng để hạ nhiệt và giữ ẩm bề mặt.
Từ vựng:
• 養生 (ようじょう): Bảo dưỡng
• 湿潤養生 (しつじゅんようじょう): Bảo dưỡng ẩm
• 混合セメント (こんごうセメント): Xi măng hỗn hợp
• 早強ポルトランドセメント (そうきょうポルトランドセメント): Xi măng poóc-lăng đóng rắn nhanh
• 給熱 (きゅうねつ): Cấp nhiệt',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 13);

-- No.14
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 14, '土木一般',
  '<ruby>既<rt>き</rt></ruby><ruby>製<rt>せい</rt></ruby><ruby>杭<rt>ぐい</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công cọc chế tạo sẵn (cọc đúc sẵn), mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>油<rt>ゆ</rt></ruby><ruby>圧<rt>あつ</rt></ruby>ハンマは，<ruby>油<rt>ゆ</rt></ruby><ruby>圧<rt>あつ</rt></ruby>でラムの<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>高<rt>たか</rt></ruby>さを<ruby>任<rt>にん</rt></ruby><ruby>意<rt>い</rt></ruby>に<ruby>調<rt>ちょう</rt></ruby><ruby>整<rt>せい</rt></ruby>でき，<ruby>杭<rt>くい</rt></ruby><ruby>打<rt>う</rt></ruby>ち<ruby>時<rt>じ</rt></ruby>の<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>を<ruby>小<rt>ちい</rt></ruby>さくできる。", "vi": "Búa thuỷ lực có thể điều chỉnh tuỳ ý chiều cao rơi của quả búa bằng thuỷ lực, có thể giảm tiếng ồn khi đóng cọc."}, {"ja": "バイブロハンマは，<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>と<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>杭<rt>くい</rt></ruby>の<ruby>重<rt>じゅう</rt></ruby><ruby>量<rt>りょう</rt></ruby>によって，<ruby>杭<rt>くい</rt></ruby>を<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>に<ruby>押<rt>お</rt></ruby>し<ruby>込<rt>こ</rt></ruby>む。", "vi": "Búa rung ấn cọc vào nền đất nhờ rung động cùng trọng lượng của máy rung và cọc."}, {"ja": "<ruby>圧<rt>あつ</rt></ruby><ruby>入<rt>にゅう</rt></ruby>による<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，オイルジャッキ<ruby>等<rt>とう</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>して<ruby>杭<rt>くい</rt></ruby>を<ruby>地<rt>ち</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>に<ruby>圧<rt>あつ</rt></ruby><ruby>入<rt>にゅう</rt></ruby>する。", "vi": "Phương pháp ép cọc dùng kích dầu… để ép cọc vào trong đất."}, {"ja": "プレボーリングによる<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>既<rt>き</rt></ruby><ruby>製<rt>せい</rt></ruby><ruby>杭<rt>ぐい</rt></ruby>の<ruby>中<rt>なか</rt></ruby>をアースオーガで<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>しながら<ruby>杭<rt>くい</rt></ruby>を<ruby>貫<rt>かん</rt></ruby><ruby>入<rt>にゅう</rt></ruby>する。", "vi": "Phương pháp khoan dẫn trước (pre-boring) là vừa khoan đất bên trong lòng cọc bằng mũi khoan xoắn (earth auger) vừa hạ cọc."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: mô tả "khoan bên trong lòng cọc bằng mũi khoan xoắn vừa hạ cọc" là phương pháp khoan trong lòng cọc (中掘り工法). Phương pháp khoan dẫn trước (プレボーリング工法) là khoan tạo lỗ trước bằng mũi khoan xoắn, bơm dung dịch gia cố chân cọc / dung dịch quanh thân cọc, rồi mới hạ cọc vào lỗ.
(1) Đúng: búa thuỷ lực (油圧ハンマ) điều chỉnh được chiều cao rơi, có vỏ cách âm nên ít ồn và ít dầu văng hơn búa diesel.
(2) Đúng: búa rung (バイブロハンマ) làm giảm ma sát bằng rung động, cọc lún vào đất nhờ trọng lượng máy rung + cọc.
(3) Đúng: phương pháp ép (圧入) dùng kích dầu ép cọc, gần như không ồn, không rung.
Từ vựng:
• 既製杭 (きせいぐい): Cọc chế tạo sẵn
• 油圧ハンマ (ゆあつハンマ): Búa thuỷ lực
• 圧入 (あつにゅう): Ép (cọc)
• 中掘り工法 (なかぼりこうほう): Phương pháp khoan trong lòng cọc
• 貫入 (かんにゅう): Xuyên, hạ (cọc) vào đất',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 14);

-- No.15
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 15, '土木一般',
  '<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby><ruby>打<rt>う</rt></ruby>ち<ruby>杭<rt>ぐい</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về thi công cọc khoan nhồi, mô tả nào phù hợp?',
  '[{"ja": "リバースサーキュレーション<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，ケーシングチューブを<ruby>挿<rt>そう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>して<ruby>孔<rt>こう</rt></ruby><ruby>壁<rt>へき</rt></ruby>を<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>しながら，ハンマーグラブで<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>する。", "vi": "Phương pháp tuần hoàn ngược (reverse circulation) là đưa ống vách vào để bảo vệ thành lỗ, đồng thời đào bằng gầu ngoạm (hammer grab)."}, {"ja": "オールケーシング<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，ケーシングを<ruby>挿<rt>そう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>して<ruby>孔<rt>こう</rt></ruby><ruby>壁<rt>へき</rt></ruby>を<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>しながら，ドリリングバケットで<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>する。", "vi": "Phương pháp ống vách toàn phần (all casing) là đưa ống vách vào để bảo vệ thành lỗ, đồng thời đào bằng gầu khoan (drilling bucket)."}, {"ja": "<ruby>深<rt>しん</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>孔<rt>こう</rt></ruby>の<ruby>壁<rt>かべ</rt></ruby>が<ruby>自<rt>じ</rt></ruby><ruby>立<rt>りつ</rt></ruby>する<ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby>に<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>して<ruby>土<rt>ど</rt></ruby><ruby>留<rt>ど</rt></ruby>めを<ruby>施<rt>ほどこ</rt></ruby>し，<ruby>人<rt>じん</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>で<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>する。", "vi": "Phương pháp giếng chìm sâu (深礎工法) là đào đến mức thành lỗ đào còn tự đứng được rồi gia cố chắn đất, đào bằng sức người hoặc máy."}, {"ja": "アースドリル<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>静<rt>せい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>圧<rt>あつ</rt></ruby>によって<ruby>孔<rt>こう</rt></ruby><ruby>壁<rt>へき</rt></ruby>を<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>しながら，<ruby>削<rt>さっ</rt></ruby><ruby>孔<rt>こう</rt></ruby><ruby>機<rt>き</rt></ruby>で<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>する。", "vi": "Phương pháp khoan gầu (earth drill) là vừa bảo vệ thành lỗ bằng áp lực nước tĩnh vừa đào bằng máy khoan."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả phù hợp.
(3) Đúng: phương pháp giếng sâu (深礎工法) đào từng đoạn sao cho thành lỗ tự đứng được, lắp tấm chắn đất (tôn sóng, vòng thép…) rồi đào tiếp bằng thủ công hoặc máy.
(1) Sai: tuần hoàn ngược (リバースサーキュレーション) giữ thành lỗ bằng áp lực nước tĩnh (mực nước trong lỗ cao hơn nước ngầm ≥ 2 m), đào bằng mũi khoan xoay và hút đất cùng nước ra qua cần khoan. Mô tả "ống vách + gầu ngoạm" là của phương pháp ống vách toàn phần.
(2) Sai: ống vách toàn phần (オールケーシング) đào bằng gầu ngoạm (ハンマーグラブ), không phải gầu khoan.
(4) Sai: khoan gầu (アースドリル) giữ thành lỗ bằng dung dịch ổn định (bentonite…), đào bằng gầu khoan (ドリリングバケット). "Áp lực nước tĩnh" là đặc trưng của phương pháp tuần hoàn ngược.
Từ vựng:
• 場所打ち杭 (ばしょうちぐい): Cọc khoan nhồi (đổ tại chỗ)
• 孔壁 (こうへき): Thành lỗ khoan
• 静水圧 (せいすいあつ): Áp lực nước tĩnh
• 安定液 (あんていえき): Dung dịch ổn định (bentonite)
• 深礎工法 (しんそこうほう): Phương pháp giếng chìm sâu (đào thủ công)',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 15);

-- No.16
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 16, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>土<rt>ど</rt></ruby><ruby>留<rt>ど</rt></ruby>め<ruby>工<rt>こう</rt></ruby>のイ，ロの<ruby>部<rt>ぶ</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>名<rt>めい</rt></ruby><ruby>称<rt>しょう</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Tổ hợp tên gọi các cấu kiện (イ), (ロ) của hệ chắn đất trong hình dưới, tổ hợp nào phù hợp?',
  '[{"ja": "イ：<ruby>火<rt>ひ</rt></ruby><ruby>打<rt>う</rt></ruby>ち　ロ：<ruby>腹<rt>はら</rt></ruby>おこし", "vi": "(イ) Thanh chống góc (火打ち)　(ロ) Thanh dầm biên (腹おこし)"}, {"ja": "イ：<ruby>切<rt>き</rt></ruby>りばり　ロ：<ruby>腹<rt>はら</rt></ruby>おこし", "vi": "(イ) Thanh chống ngang (切りばり)　(ロ) Thanh dầm biên (腹おこし)"}, {"ja": "イ：<ruby>腹<rt>はら</rt></ruby>おこし　ロ：<ruby>切<rt>き</rt></ruby>りばり", "vi": "(イ) Thanh dầm biên (腹おこし)　(ロ) Thanh chống ngang (切りばり)"}, {"ja": "イ：<ruby>切<rt>き</rt></ruby>りばり　ロ：<ruby>火<rt>ひ</rt></ruby><ruby>打<rt>う</rt></ruby>ち", "vi": "(イ) Thanh chống ngang (切りばり)　(ロ) Thanh chống góc (火打ち)"}]'::jsonb,
  1,
  'Đáp án (2) là tổ hợp phù hợp.
(イ) = 切りばり (thanh chống ngang): thanh nằm ngang băng qua giữa hố đào, chống hai bên tường chắn lại với nhau, chịu nén.
(ロ) = 腹おこし (thanh dầm biên / waler): thanh nằm ngang chạy dọc sát mặt trong tường cừ, nhận áp lực đất từ cừ rồi truyền sang thanh chống ngang.
火打ち (thanh chống góc) là thanh xiên đặt ở góc hố đào hoặc chỗ nối dầm biên với thanh chống ngang, không phải (イ) hay (ロ).
→ (1), (3), (4) có ít nhất một vế sai.
Cấu kiện khác: 矢板 (cừ), 中間杭 (cọc trung gian đỡ thanh chống), 親杭 (cọc chính).
Từ vựng:
• 土留め工 (どどめこう): Hệ chắn đất (tường chống hố đào)
• 切りばり (きりばり): Thanh chống ngang
• 腹おこし (はらおこし): Thanh dầm biên (waler)
• 火打ち (ひうち): Thanh chống góc
• 部材 (ぶざい): Cấu kiện',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R8-2/q16.png'
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 16);

commit;

-- Kiểm tra:
-- select question_number, category, correct_answer, image_url from public.questions
--  where exam_id = (select id from public.exams where year_label = 'R8-2') order by question_number;
