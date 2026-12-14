-- =====================================================================
-- Dekiru 2kyu — 令和7年度 後期 (Reiwa 7 - Kỳ sau) · R7-2 · No.11 ～ No.20
-- Nguồn: 2q-doboku-r7-koki-mondai.pdf + 2q-doboku-r7-koki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.11→3, No.12→2, No.13→1, No.14→4, No.15→1, No.16→3, No.17→2, No.18→3, No.19→3, No.20→1
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn. Không đụng đề khác.
-- INSERT: đề chỉ tạo nếu chưa có; câu chỉ thêm nếu (exam_id, question_number) chưa tồn tại.
-- Ảnh: — → cần upload (extract_figures.py --exam R7-2 --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select '令和7年度 後期 (Reiwa 7 - Kỳ sau)', 'R7-2', '2kyu', '1次', 66, 130, true, 4
where not exists (select 1 from public.exams where year_label = 'R7-2');

-- No.11
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 11, '土木一般',
  'コンクリートの<ruby>配<rt>はい</rt></ruby><ruby>合<rt>ごう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về cấp phối (thiết kế thành phần) bê tông dưới đây, mô tả nào phù hợp?',
  '[{"ja": "スランプは，<ruby>所<rt>しょ</rt></ruby><ruby>要<rt>よう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>ができる<ruby>範<rt>はん</rt></ruby><ruby>囲<rt>い</rt></ruby><ruby>内<rt>ない</rt></ruby>で，できるだけ<ruby>大<rt>おお</rt></ruby>きくする。", "vi": "Độ sụt được lấy càng lớn càng tốt trong phạm vi có thể thi công theo yêu cầu."}, {"ja": "<ruby>単<rt>たん</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>量<rt>りょう</rt></ruby>は，<ruby>所<rt>しょ</rt></ruby><ruby>要<rt>よう</rt></ruby>のワーカビリティーが<ruby>得<rt>え</rt></ruby>られる<ruby>範<rt>はん</rt></ruby><ruby>囲<rt>い</rt></ruby><ruby>内<rt>ない</rt></ruby>で，できるだけ<ruby>大<rt>おお</rt></ruby>きくする。", "vi": "Lượng nước đơn vị được lấy càng lớn càng tốt trong phạm vi đạt được tính dễ thi công (workability) yêu cầu."}, {"ja": "<ruby>細<rt>さい</rt></ruby><ruby>骨<rt>こつ</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>率<rt>りつ</rt></ruby>とは，<ruby>全<rt>ぜん</rt></ruby><ruby>骨<rt>こつ</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>量<rt>りょう</rt></ruby>に<ruby>対<rt>たい</rt></ruby>する<ruby>細<rt>さい</rt></ruby><ruby>骨<rt>こつ</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>量<rt>りょう</rt></ruby>の<ruby>絶<rt>ぜっ</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>容<rt>よう</rt></ruby><ruby>積<rt>せき</rt></ruby><ruby>比<rt>ひ</rt></ruby>を，<ruby>百<rt>ひゃく</rt></ruby><ruby>分<rt>ぶん</rt></ruby><ruby>率<rt>りつ</rt></ruby>で<ruby>表<rt>あらわ</rt></ruby>した<ruby>値<rt>あたい</rt></ruby>のことをいう。", "vi": "Tỷ lệ cốt liệu nhỏ là giá trị biểu thị bằng phần trăm tỷ số thể tích tuyệt đối của lượng cốt liệu nhỏ so với tổng lượng cốt liệu."}, {"ja": "<ruby>水<rt>みず</rt></ruby>セメント<ruby>比<rt>ひ</rt></ruby>とは，コンクリート<ruby>中<rt>ちゅう</rt></ruby>の<ruby>水<rt>みず</rt></ruby>とセメントの<ruby>絶<rt>ぜっ</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>容<rt>よう</rt></ruby><ruby>積<rt>せき</rt></ruby><ruby>比<rt>ひ</rt></ruby>を，<ruby>百<rt>ひゃく</rt></ruby><ruby>分<rt>ぶん</rt></ruby><ruby>率<rt>りつ</rt></ruby>で<ruby>表<rt>あらわ</rt></ruby>した<ruby>値<rt>あたい</rt></ruby>のことをいう。", "vi": "Tỷ lệ nước/xi măng là giá trị biểu thị bằng phần trăm tỷ số thể tích tuyệt đối giữa nước và xi măng trong bê tông."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả phù hợp.
(3) Đúng: tỷ lệ cốt liệu nhỏ s/a = thể tích tuyệt đối cốt liệu nhỏ ÷ thể tích tuyệt đối toàn bộ cốt liệu × 100 (%).
(1) Sai: độ sụt phải lấy càng NHỎ càng tốt trong phạm vi vẫn thi công được (độ sụt lớn dễ phân tầng, tốn nước).
(2) Sai: lượng nước đơn vị phải lấy càng NHỎ càng tốt trong phạm vi đạt workability yêu cầu (nhiều nước → co ngót, nứt, giảm độ bền).
(4) Sai: tỷ lệ nước/xi măng W/C là tỷ số KHỐI LƯỢNG (質量比) của nước và xi măng, không phải tỷ số thể tích tuyệt đối.
Từ vựng:
• 配合 (はいごう): Cấp phối, thành phần hỗn hợp
• 単位水量 (たんいすいりょう): Lượng nước đơn vị (kg/m³)
• 細骨材率 (さいこつざいりつ): Tỷ lệ cốt liệu nhỏ (s/a)
• 絶対容積 (ぜったいようせき): Thể tích tuyệt đối
• 水セメント比 (みずセメントひ): Tỷ lệ nước/xi măng (W/C)',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 11);

-- No.12
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 12, '土木一般',
  '<ruby>各<rt>かく</rt></ruby><ruby>種<rt>しゅ</rt></ruby>のコンクリートに<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về các loại bê tông dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>寒<rt>かん</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>コンクリートとしての<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>を<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>とするのは，<ruby>日<rt>にち</rt></ruby><ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>温<rt>おん</rt></ruby>が4℃<ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>になると<ruby>想<rt>そう</rt></ruby><ruby>定<rt>てい</rt></ruby>されるときである。", "vi": "Cần thi công theo bê tông mùa lạnh khi dự kiến nhiệt độ trung bình ngày xuống 4℃ trở xuống."}, {"ja": "マスコンクリートでは，セメントのアルカリシリカ<ruby>反<rt>はん</rt></ruby><ruby>応<rt>のう</rt></ruby>による<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby>に<ruby>伴<rt>ともな</rt></ruby>うひび<ruby>割<rt>わ</rt></ruby>れに<ruby>対<rt>たい</rt></ruby>する<ruby>注<rt>ちゅう</rt></ruby><ruby>意<rt>い</rt></ruby>が<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>である。", "vi": "Với bê tông khối lớn, cần chú ý đến vết nứt do ứng suất nhiệt của kết cấu gây ra bởi phản ứng kiềm–silic của xi măng."}, {"ja": "<ruby>高<rt>こう</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>コンクリートの<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>は，コンクリート<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>示<rt>し</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>書<rt>しょ</rt></ruby>では50〜100 $\\mathrm{N/mm^2}$のコンクリートである。", "vi": "Theo Tiêu chuẩn kỹ thuật bê tông (コンクリート標準示方書), bê tông cường độ cao là bê tông có cường độ thiết kế tiêu chuẩn 50～100 N/mm²."}, {"ja": "<ruby>水<rt>すい</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>コンクリートの<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>みには，<ruby>静<rt>せい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>で<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>が<ruby>分<rt>ぶん</rt></ruby><ruby>離<rt>り</rt></ruby>しないよう，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>としてトレミー<ruby>管<rt>かん</rt></ruby><ruby>若<rt>も</rt></ruby>しくはコンクリートポンプを<ruby>用<rt>もち</rt></ruby>いる。", "vi": "Khi đổ bê tông dưới nước, để vật liệu không bị phân tách trong nước tĩnh, về nguyên tắc dùng ống tremie hoặc bơm bê tông."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: ở bê tông khối lớn, nguyên nhân của ứng suất nhiệt (温度応力) là NHIỆT THỦY HÓA (水和熱) của xi măng, không phải phản ứng kiềm–silic. Phản ứng kiềm–silic (ASR) là hiện tượng xuống cấp do cốt liệu phản ứng, gây trương nở.
(1) Đúng: thi công theo bê tông mùa lạnh khi dự kiến nhiệt độ trung bình ngày ≤ 4℃.
(3) Đúng: Tiêu chuẩn kỹ thuật bê tông coi bê tông có cường độ thiết kế 50～100 N/mm² là bê tông cường độ cao.
(4) Đúng: bê tông dưới nước về nguyên tắc đổ bằng ống tremie hoặc bơm bê tông, đổ trong nước tĩnh để tránh phân tách vật liệu.
Từ vựng:
• 寒中コンクリート (かんちゅうコンクリート): Bê tông mùa lạnh
• マスコンクリート: Bê tông khối lớn
• 温度応力 (おんどおうりょく): Ứng suất nhiệt
• アルカリシリカ反応 (アルカリシリカはんのう): Phản ứng kiềm–silic (ASR)
• トレミー管 (トレミーかん): Ống tremie',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 12);

-- No.13
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 13, '土木一般',
  'コンクリートの<ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về bảo dưỡng bê tông dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "セメントの<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>にかかわらず，<ruby>日<rt>にち</rt></ruby><ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>温<rt>おん</rt></ruby>が<ruby>低<rt>ひく</rt></ruby>い<ruby>時<rt>じ</rt></ruby><ruby>期<rt>き</rt></ruby>は，<ruby>日<rt>にち</rt></ruby><ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>温<rt>おん</rt></ruby>が<ruby>高<rt>たか</rt></ruby>い<ruby>時<rt>じ</rt></ruby><ruby>期<rt>き</rt></ruby>よりも，<ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>短<rt>みじか</rt></ruby>くする。", "vi": "Bất kể loại xi măng, thời kỳ nhiệt độ trung bình ngày thấp thì rút ngắn thời gian bảo dưỡng so với thời kỳ nhiệt độ trung bình ngày cao."}, {"ja": "<ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby>では，<ruby>散<rt>さん</rt></ruby><ruby>水<rt>すい</rt></ruby>や<ruby>湛<rt>たん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>等<rt>とう</rt></ruby>により，コンクリートを<ruby>湿<rt>しつ</rt></ruby><ruby>潤<rt>じゅん</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>態<rt>たい</rt></ruby>に<ruby>保<rt>たも</rt></ruby>つようにする。", "vi": "Khi bảo dưỡng, giữ bê tông ở trạng thái ẩm bằng cách tưới nước, ngâm nước (giữ nước trên mặt) v.v."}, {"ja": "<ruby>初<rt>しょ</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>凍<rt>とう</rt></ruby><ruby>害<rt>がい</rt></ruby>のおそれがある<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>には，ジェットヒータ<ruby>等<rt>とう</rt></ruby>で<ruby>給<rt>きゅう</rt></ruby><ruby>熱<rt>ねつ</rt></ruby>し<ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby>する。", "vi": "Khi có nguy cơ bị đóng băng sớm, cấp nhiệt bằng máy sưởi thổi (jet heater) v.v. để bảo dưỡng."}, {"ja": "<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby>セメントB <ruby>種<rt>しゅ</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>した<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>ポルトランドセメントを<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>した<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>よりも<ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>長<rt>なが</rt></ruby>くする。", "vi": "Khi dùng xi măng hỗn hợp loại B, kéo dài thời gian bảo dưỡng hơn so với khi dùng xi măng poóc lăng thông thường."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG phù hợp.
(1) Sai: nhiệt độ thấp thì phản ứng thủy hóa chậm, cường độ phát triển chậm → phải KÉO DÀI thời gian bảo dưỡng ẩm (vd xi măng thường: ≥15℃ khoảng 5 ngày, ≥10℃ khoảng 7 ngày, ≥5℃ khoảng 9 ngày).
(2) Đúng: giữ ẩm bằng tưới nước, ngâm nước, phủ thảm ướt… là nguyên tắc cơ bản của bảo dưỡng.
(3) Đúng: khi có nguy cơ đóng băng sớm thì che chắn và cấp nhiệt (jet heater…) để giữ nhiệt độ.
(4) Đúng: xi măng hỗn hợp loại B (xỉ lò cao, tro bay) phát triển cường độ ban đầu chậm → thời gian bảo dưỡng dài hơn xi măng thường.
Từ vựng:
• 養生 (ようじょう): Bảo dưỡng bê tông
• 日平均気温 (にちへいきんきおん): Nhiệt độ trung bình ngày
• 湛水 (たんすい): Ngâm nước, giữ nước trên mặt
• 初期凍害 (しょきとうがい): Đóng băng sớm (hư hại do đóng băng ở tuổi sớm)
• 混合セメント (こんごうセメント): Xi măng hỗn hợp',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 13);

-- No.14
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 14, '土木一般',
  '<ruby>既<rt>き</rt></ruby><ruby>製<rt>せい</rt></ruby><ruby>杭<rt>ぐい</rt></ruby>の<ruby>杭<rt>くい</rt></ruby><ruby>打<rt>う</rt></ruby>ち<ruby>機<rt>き</rt></ruby>の<ruby>特<rt>とく</rt></ruby><ruby>徴<rt>ちょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về đặc điểm của các loại búa đóng cọc chế tạo sẵn dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "バイブロハンマは，<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>と<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>杭<rt>くい</rt></ruby>の<ruby>重<rt>じゅう</rt></ruby><ruby>量<rt>りょう</rt></ruby>で<ruby>杭<rt>くい</rt></ruby>を<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>に<ruby>押<rt>お</rt></ruby>し<ruby>込<rt>こ</rt></ruby>む。", "vi": "Búa rung (vibro hammer) ấn cọc vào đất nhờ rung động cùng trọng lượng của máy rung và cọc."}, {"ja": "ディーゼルハンマは，<ruby>杭<rt>くい</rt></ruby>への<ruby>打<rt>だ</rt></ruby><ruby>撃<rt>げき</rt></ruby><ruby>力<rt>りょく</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きく，<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>，<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>と<ruby>油<rt>あぶら</rt></ruby>の<ruby>飛<rt>ひ</rt></ruby><ruby>散<rt>さん</rt></ruby>をともなう。", "vi": "Búa diesel có lực đóng vào cọc lớn, kèm theo tiếng ồn, rung động và văng dầu."}, {"ja": "<ruby>油<rt>ゆ</rt></ruby><ruby>圧<rt>あつ</rt></ruby>ハンマは，ラムの<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>高<rt>たか</rt></ruby>さを<ruby>調<rt>ちょう</rt></ruby><ruby>節<rt>せつ</rt></ruby>することで，<ruby>杭<rt>くい</rt></ruby>への<ruby>打<rt>だ</rt></ruby><ruby>撃<rt>げき</rt></ruby><ruby>力<rt>りょく</rt></ruby>を<ruby>調<rt>ちょう</rt></ruby><ruby>整<rt>せい</rt></ruby>できる。", "vi": "Búa thủy lực có thể điều chỉnh lực đóng vào cọc bằng cách điều chỉnh chiều cao rơi của quả búa (ram)."}, {"ja": "ドロップハンマは，<ruby>杭<rt>くい</rt></ruby>の<ruby>重<rt>じゅう</rt></ruby><ruby>量<rt>りょう</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>のハンマを<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby>させて<ruby>杭<rt>くい</rt></ruby>を<ruby>打<rt>う</rt></ruby>ち<ruby>込<rt>こ</rt></ruby>む。", "vi": "Búa rơi (drop hammer) đóng cọc bằng cách thả rơi quả búa có trọng lượng nhỏ hơn hoặc bằng trọng lượng cọc."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: với búa rơi, trọng lượng quả búa phải BẰNG HOẶC LỚN HƠN trọng lượng cọc (thường khoảng 1～3 lần), nếu búa nhẹ hơn cọc thì hiệu quả đóng kém và dễ làm hỏng đầu cọc.
(1) Đúng: búa rung truyền rung động làm giảm ma sát, cọc lún vào nhờ trọng lượng máy rung + cọc.
(2) Đúng: búa diesel lực đóng lớn nhưng ồn, rung và văng dầu, khói.
(3) Đúng: búa thủy lực điều chỉnh được chiều cao rơi của ram → điều chỉnh lực đóng, ít ồn, không văng dầu.
Từ vựng:
• 既製杭 (きせいぐい): Cọc chế tạo sẵn
• 杭打ち機 (くいうちき): Máy đóng cọc
• 打撃力 (だげきりょく): Lực đóng (lực va đập)
• 落下高さ (らっかたかさ): Chiều cao rơi
• ドロップハンマ: Búa rơi',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 14);

-- No.15
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 15, '土木一般',
  '<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby><ruby>打<rt>う</rt></ruby>ち<ruby>杭<rt>ぐい</rt></ruby>の<ruby>各<rt>かく</rt></ruby><ruby>種<rt>しゅ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về các phương pháp thi công cọc khoan nhồi dưới đây, mô tả nào phù hợp?',
  '[{"ja": "アースドリル<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，ケーシングを<ruby>建<rt>た</rt></ruby>て<ruby>込<rt>こ</rt></ruby>み，<ruby>以<rt>い</rt></ruby><ruby>深<rt>しん</rt></ruby>はベントナイト<ruby>泥<rt>でい</rt></ruby><ruby>水<rt>すい</rt></ruby>により<ruby>孔<rt>こう</rt></ruby><ruby>壁<rt>へき</rt></ruby>を<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>させる。", "vi": "Phương pháp khoan gầu (earth drill) dựng ống vách (casing) ở phần trên, phần sâu hơn thì ổn định thành lỗ bằng dung dịch bentonite."}, {"ja": "リバースサーキュレーション<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>湧<rt>ゆう</rt></ruby><ruby>水<rt>すい</rt></ruby>の<ruby>多<rt>おお</rt></ruby>い<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>での<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>は<ruby>困<rt>こん</rt></ruby><ruby>難<rt>なん</rt></ruby>で，<ruby>酸<rt>さん</rt></ruby><ruby>欠<rt>けつ</rt></ruby><ruby>等<rt>とう</rt></ruby>に<ruby>十<rt>じゅう</rt></ruby><ruby>分<rt>ぶん</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>意<rt>い</rt></ruby>する。", "vi": "Phương pháp tuần hoàn ngược (reverse circulation) khó làm việc ở nơi có nhiều nước ngầm phun lên, phải hết sức chú ý thiếu ôxy v.v."}, {"ja": "<ruby>深<rt>しん</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，ケーシングチューブを<ruby>土<rt>ど</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>に<ruby>挿<rt>そう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>して，ケーシングチューブ<ruby>内<rt>ない</rt></ruby>の<ruby>土<rt>つち</rt></ruby>を<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>する。", "vi": "Phương pháp giếng móng (深礎) đưa ống vách (casing tube) vào trong đất rồi đào đất bên trong ống vách."}, {"ja": "オールケーシング<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>孔<rt>こう</rt></ruby>を<ruby>水<rt>みず</rt></ruby>で<ruby>満<rt>み</rt></ruby>たし，<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>土<rt>ど</rt></ruby>と<ruby>共<rt>とも</rt></ruby>に<ruby>地<rt>ち</rt></ruby><ruby>上<rt>じょう</rt></ruby>に<ruby>吸<rt>す</rt></ruby>い<ruby>上<rt>あ</rt></ruby>げる。", "vi": "Phương pháp ống vách toàn bộ (all casing) đổ đầy nước vào lỗ khoan rồi hút đất đào cùng với nước lên mặt đất."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả phù hợp.
(1) Đúng: phương pháp khoan gầu dựng ống vách ngắn ở lớp đất mặt (表層ケーシング), phần sâu hơn ổn định thành lỗ bằng dung dịch bentonite.
(2) Sai: mô tả này là của phương pháp GIẾNG MÓNG (深礎工法) – người xuống đào thủ công nên khó làm nơi nhiều nước ngầm, phải chú ý thiếu ôxy, khí độc. Phương pháp tuần hoàn ngược dùng áp lực nước tĩnh nên làm được cả nơi nhiều nước.
(3) Sai: đưa ống vách vào đất rồi đào đất bên trong là phương pháp ỐNG VÁCH TOÀN BỘ (オールケーシング工法). Giếng móng đào bằng thủ công/máy nhỏ, giữ thành bằng tấm thép lượn sóng và vòng chống.
(4) Sai: đổ đầy nước vào lỗ khoan, hút đất đào cùng nước lên mặt đất là phương pháp TUẦN HOÀN NGƯỢC (リバースサーキュレーション工法).
Từ vựng:
• 場所打ち杭 (ばしょうちぐい): Cọc khoan nhồi (cọc đổ tại chỗ)
• 孔壁 (こうへき): Thành lỗ khoan
• ベントナイト泥水 (ベントナイトでいすい): Dung dịch bentonite
• 深礎工法 (しんそこうほう): Phương pháp giếng móng (đào tay)
• 酸欠 (さんけつ): Thiếu ôxy',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 15);

-- No.16
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 16, '土木一般',
  '<ruby>土<rt>ど</rt></ruby><ruby>留<rt>ど</rt></ruby>め<ruby>壁<rt>へき</rt></ruby>の「<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>」と「<ruby>特<rt>とく</rt></ruby><ruby>徴<rt>ちょう</rt></ruby>」に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。
［<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>］　…　［<ruby>特<rt>とく</rt></ruby><ruby>徴<rt>ちょう</rt></ruby>］',
  'Trong các tổ hợp "Loại" và "Đặc điểm" của tường chắn đất dưới đây, tổ hợp nào phù hợp?
[Loại] [Đặc điểm]',
  '[{"ja": "<ruby>親<rt>おや</rt></ruby><ruby>杭<rt>ぐい</rt></ruby>・<ruby>横<rt>よこ</rt></ruby><ruby>矢<rt>や</rt></ruby><ruby>板<rt>いた</rt></ruby>　…　<ruby>遮<rt>しゃ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>高<rt>たか</rt></ruby>く，<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>位<rt>い</rt></ruby>の<ruby>高<rt>たか</rt></ruby>い<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>に<ruby>適<rt>てき</rt></ruby>する", "vi": "Cọc chính・ván ngang (H-pile & lagging) … Tính chống thấm cao, thích hợp cho nền có mực nước ngầm cao"}, {"ja": "<ruby>鋼<rt>こう</rt></ruby><ruby>矢<rt>や</rt></ruby><ruby>板<rt>いた</rt></ruby>　…　<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>時<rt>じ</rt></ruby>のたわみ<ruby>性<rt>せい</rt></ruby>が<ruby>小<rt>ちい</rt></ruby>さく，<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>が<ruby>容<rt>よう</rt></ruby><ruby>易<rt>い</rt></ruby>である", "vi": "Cừ thép (steel sheet pile) … Độ võng khi đào nhỏ, thi công dễ dàng"}, {"ja": "<ruby>連<rt>れん</rt></ruby><ruby>続<rt>ぞく</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>中<rt>ちゅう</rt></ruby><ruby>壁<rt>へき</rt></ruby>　…　<ruby>剛<rt>ごう</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>極<rt>きわ</rt></ruby>めて<ruby>大<rt>おお</rt></ruby>きく，<ruby>大<rt>だい</rt></ruby><ruby>深<rt>しん</rt></ruby><ruby>度<rt>ど</rt></ruby>の<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>に<ruby>適<rt>てき</rt></ruby>する", "vi": "Tường liên tục trong đất (diaphragm wall) … Độ cứng rất lớn, thích hợp cho đào sâu lớn"}, {"ja": "<ruby>柱<rt>ちゅう</rt></ruby><ruby>列<rt>れつ</rt></ruby><ruby>杭<rt>ぐい</rt></ruby>　…　<ruby>剛<rt>ごう</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>小<rt>ちい</rt></ruby>さく，<ruby>浅<rt>あさ</rt></ruby>い<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>に<ruby>適<rt>てき</rt></ruby>する", "vi": "Tường cọc hàng (soil cement column wall) … Độ cứng nhỏ, thích hợp cho đào nông"}]'::jsonb,
  2,
  'Đáp án (3) là tổ hợp phù hợp.
(3) Đúng: tường liên tục trong đất (bê tông cốt thép đổ tại chỗ) có độ cứng và tính chống thấm rất cao, dùng cho hố đào sâu, quy mô lớn.
(1) Sai: cọc chính・ván ngang có khe hở giữa các tấm ván nên tính chống thấm THẤP, thích hợp cho nền có mực nước ngầm thấp (hoặc đã hạ mực nước).
(2) Sai: cừ thép có tính chống thấm cao nhưng độ cứng nhỏ nên độ võng khi đào LỚN.
(4) Sai: tường cọc hàng (cột xi măng-đất có lõi thép H) có độ cứng LỚN, chống thấm tốt, thích hợp cho đào sâu.
Từ vựng:
• 土留め壁 (どどめへき): Tường chắn đất (hố đào)
• 親杭・横矢板 (おやぐい・よこやいた): Cọc chính và ván ngang
• 遮水性 (しゃすいせい): Tính chống thấm (ngăn nước)
• 連続地中壁 (れんぞくちちゅうへき): Tường liên tục trong đất
• 剛性 (ごうせい): Độ cứng',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 16);

-- No.17
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 17, '専門土木',
  '「<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>」と「<ruby>主<rt>おも</rt></ruby>な<ruby>用<rt>よう</rt></ruby><ruby>途<rt>と</rt></ruby>」に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。
［<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>］　…　［<ruby>主<rt>おも</rt></ruby>な<ruby>用<rt>よう</rt></ruby><ruby>途<rt>と</rt></ruby>］',
  'Trong các tổ hợp "Loại thép" và "Công dụng chính" dưới đây, tổ hợp nào phù hợp?
[Loại thép] [Công dụng chính]',
  '[{"ja": "<ruby>鋳<rt>ちゅう</rt></ruby><ruby>鉄<rt>てつ</rt></ruby>　…　<ruby>橋<rt>きょう</rt></ruby><ruby>梁<rt>りょう</rt></ruby>の<ruby>支<rt>し</rt></ruby><ruby>承<rt>しょう</rt></ruby>，<ruby>伸<rt>しん</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>", "vi": "Gang (鋳鉄) … Gối cầu, khe co giãn"}, {"ja": "<ruby>管<rt>かん</rt></ruby><ruby>材<rt>ざい</rt></ruby>　…　<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>杭<rt>ぐい</rt></ruby>，<ruby>支<rt>し</rt></ruby><ruby>柱<rt>ちゅう</rt></ruby>", "vi": "Thép ống … Cọc móng, cột chống"}, {"ja": "<ruby>棒<rt>ぼう</rt></ruby><ruby>鋼<rt>こう</rt></ruby>　…　<ruby>吊<rt>つり</rt></ruby><ruby>橋<rt>ばし</rt></ruby>や<ruby>斜<rt>しゃ</rt></ruby><ruby>張<rt>ちょう</rt></ruby><ruby>橋<rt>きょう</rt></ruby>のケーブル", "vi": "Thép thanh … Cáp của cầu treo và cầu dây văng"}, {"ja": "<ruby>線<rt>せん</rt></ruby><ruby>材<rt>ざい</rt></ruby>　…　<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>，PC <ruby>鋼<rt>こう</rt></ruby><ruby>棒<rt>ぼう</rt></ruby>", "vi": "Thép sợi (dây thép) … Cốt thép, thanh thép dự ứng lực (PC鋼棒)"}]'::jsonb,
  1,
  'Đáp án (2) là tổ hợp phù hợp.
(2) Đúng: thép ống (鋼管) dùng làm cọc móng (cọc ống thép), cột chống, trụ.
(1) Sai: gang giòn, chịu kéo và va đập kém; gối cầu, khe co giãn thường dùng THÉP ĐÚC (鋳鋼). Gang dùng cho ống dẫn nước, nắp cống v.v.
(3) Sai: cáp của cầu treo, cầu dây văng làm từ THÉP SỢI (線材 – dây thép cường độ cao).
(4) Sai: cốt thép và thanh PC là THÉP THANH (棒鋼).
→ (3) và (4) bị đảo công dụng cho nhau.
Từ vựng:
• 鋳鉄 (ちゅうてつ): Gang
• 支承 (ししょう): Gối cầu
• 伸縮継手 (しんしゅくつぎて): Khe co giãn
• 棒鋼 (ぼうこう): Thép thanh
• 線材 (せんざい): Thép sợi, dây thép',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 17);

-- No.18
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 18, '専門土木',
  '<ruby>鋼<rt>こう</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>橋<rt>きょう</rt></ruby>の<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>のうち，<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>点<rt>てん</rt></ruby>が<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>，<ruby>鉄<rt>てつ</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>横<rt>おう</rt></ruby><ruby>断<rt>だん</rt></ruby>し，<ruby>桁<rt>けた</rt></ruby><ruby>下<rt>した</rt></ruby><ruby>空<rt>くう</rt></ruby><ruby>間<rt>かん</rt></ruby>やアンカー<ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby>が<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>できない<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>で<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>として，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các phương pháp lắp dựng cầu thép đường bộ, phương pháp nào thường được dùng ở công trường mà vị trí lắp dựng cắt ngang đường bộ, đường sắt v.v., không thể sử dụng không gian dưới dầm cũng như thiết bị neo?',
  '[{"ja": "<ruby>自<rt>じ</rt></ruby><ruby>走<rt>そう</rt></ruby>クレーンによるベント<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp trụ tạm (bent) dùng cần trục tự hành"}, {"ja": "<ruby>全<rt>ぜん</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>柱<rt>ちゅう</rt></ruby><ruby>式<rt>しき</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp lắp dựng trên hệ đà giáo chống toàn bộ"}, {"ja": "<ruby>手<rt>て</rt></ruby><ruby>延<rt>のべ</rt></ruby><ruby>機<rt>き</rt></ruby>による<ruby>送<rt>おくり</rt></ruby><ruby>出<rt>だ</rt></ruby>し<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp đẩy (lao kéo) dùng mũi dẫn (手延機)"}, {"ja": "ケーブルクレーンによる<ruby>直<rt>じか</rt></ruby><ruby>吊<rt>づり</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp treo trực tiếp dùng cần trục cáp (cable crane)"}]'::jsonb,
  2,
  'Đáp án (3) là phương pháp phù hợp.
(3) Đúng: phương pháp đẩy dùng mũi dẫn lắp dầm ở phía sau mố rồi đẩy dần ra nhịp, không cần trụ tạm dưới dầm hay neo → dùng khi vượt đường bộ, đường sắt.
(1) Sai: phương pháp trụ tạm (ベント工法) phải dựng trụ tạm dưới dầm và cho cần trục vào → cần không gian dưới dầm.
(2) Sai: đà giáo chống toàn bộ cũng chiếm toàn bộ không gian dưới dầm.
(4) Sai: cần trục cáp treo trực tiếp dùng ở thung lũng, sông sâu, cần có thiết bị neo (アンカー) cho cáp.
Từ vựng:
• 架設工法 (かせつこうほう): Phương pháp lắp dựng
• 桁下空間 (けたしたくうかん): Không gian dưới dầm
• ベント: Trụ tạm
• 送出し工法 (おくりだしこうほう): Phương pháp đẩy (lao dầm)
• 手延機 (てのべき): Mũi dẫn (launching nose)',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 18);

-- No.19
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 19, '専門土木',
  'コンクリートの「<ruby>劣<rt>れっ</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>構<rt>こう</rt></ruby>」と「<ruby>劣<rt>れっ</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>要<rt>よう</rt></ruby><ruby>因<rt>いん</rt></ruby>」に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。
［<ruby>劣<rt>れっ</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>構<rt>こう</rt></ruby>］　…　［<ruby>劣<rt>れっ</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>要<rt>よう</rt></ruby><ruby>因<rt>いん</rt></ruby>］',
  'Trong các tổ hợp "Cơ chế xuống cấp" và "Nguyên nhân xuống cấp" của bê tông dưới đây, tổ hợp nào KHÔNG phù hợp?
[Cơ chế xuống cấp] [Nguyên nhân xuống cấp]',
  '[{"ja": "<ruby>疲<rt>ひ</rt></ruby><ruby>労<rt>ろう</rt></ruby>　…　<ruby>繰<rt>くり</rt></ruby><ruby>返<rt>かえ</rt></ruby>し<ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>", "vi": "Mỏi … Tải trọng lặp"}, {"ja": "<ruby>塩<rt>えん</rt></ruby><ruby>害<rt>がい</rt></ruby>　…　<ruby>塩<rt>えん</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>イオン", "vi": "Hư hại do muối … Ion clorua"}, {"ja": "<ruby>化<rt>か</rt></ruby><ruby>学<rt>がく</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>侵<rt>しん</rt></ruby><ruby>食<rt>しょく</rt></ruby>　…　<ruby>二<rt>に</rt></ruby><ruby>酸<rt>さん</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>炭<rt>たん</rt></ruby><ruby>素<rt>そ</rt></ruby>", "vi": "Ăn mòn hóa học … Khí CO₂ (cacbon điôxít)"}, {"ja": "<ruby>凍<rt>とう</rt></ruby><ruby>害<rt>がい</rt></ruby>　…　<ruby>凍<rt>とう</rt></ruby><ruby>結<rt>けつ</rt></ruby><ruby>融<rt>ゆう</rt></ruby><ruby>解<rt>かい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>用<rt>よう</rt></ruby>", "vi": "Hư hại do đóng băng … Tác động đóng băng – tan băng"}]'::jsonb,
  2,
  'Đáp án (3) là tổ hợp KHÔNG phù hợp.
(3) Sai: khí CO₂ là nguyên nhân của CACBONAT HÓA (中性化). Ăn mòn hóa học (化学的侵食) do axit, muối sunfat, nước thải… làm hòa tan, phá hủy bê tông.
(1) Đúng: mỏi do tải trọng lặp (vd bản mặt cầu chịu xe chạy).
(2) Đúng: hư hại do muối – ion clorua xâm nhập làm gỉ cốt thép.
(4) Đúng: hư hại do đóng băng – nước trong bê tông đóng băng/tan băng lặp lại gây bong tróc, nứt.
Từ vựng:
• 劣化機構 (れっかきこう): Cơ chế xuống cấp
• 塩害 (えんがい): Hư hại do muối
• 化学的侵食 (かがくてきしんしょく): Ăn mòn hóa học
• 中性化 (ちゅうせいか): Cacbonat hóa (trung tính hóa)
• 凍結融解作用 (とうけつゆうかいさよう): Tác động đóng băng – tan băng',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 19);

-- No.20
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 20, '専門土木',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về sông dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>において，<ruby>浅<rt>あさ</rt></ruby>くて<ruby>流<rt>なが</rt></ruby>れの<ruby>速<rt>はや</rt></ruby>い<ruby>部<rt>ぶ</rt></ruby><ruby>分<rt>ぶん</rt></ruby>を<ruby>淵<rt>ふち</rt></ruby>，<ruby>深<rt>ふか</rt></ruby>くて<ruby>流<rt>なが</rt></ruby>れの<ruby>緩<rt>ゆる</rt></ruby>やかな<ruby>部<rt>ぶ</rt></ruby><ruby>分<rt>ぶん</rt></ruby>を<ruby>瀬<rt>せ</rt></ruby>という。", "vi": "Trong sông, phần nông và nước chảy nhanh gọi là 淵 (vực), phần sâu và nước chảy chậm gọi là 瀬 (ghềnh)."}, {"ja": "<ruby>霞<rt>かすみ</rt></ruby><ruby>堤<rt>てい</rt></ruby>は<ruby>下<rt>か</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>側<rt>がわ</rt></ruby>の<ruby>先<rt>せん</rt></ruby><ruby>端<rt>たん</rt></ruby>が<ruby>開<rt>かい</rt></ruby><ruby>放<rt>ほう</rt></ruby>されているため，<ruby>洪<rt>こう</rt></ruby><ruby>水<rt>ずい</rt></ruby><ruby>時<rt>じ</rt></ruby>に<ruby>逆<rt>ぎゃく</rt></ruby><ruby>流<rt>りゅう</rt></ruby>するので<ruby>地<rt>ち</rt></ruby><ruby>形<rt>けい</rt></ruby>に<ruby>合<rt>あ</rt></ruby>わせて<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>を<ruby>重<rt>ちょう</rt></ruby><ruby>複<rt>ふく</rt></ruby>させるものをいう。", "vi": "Đê kasumi (霞堤) có đầu phía hạ lưu để hở nên khi lũ nước chảy ngược vào, là loại đê được bố trí chồng lên nhau theo địa hình."}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>の<ruby>流<rt>りゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>がある<ruby>側<rt>がわ</rt></ruby>を<ruby>堤<rt>てい</rt></ruby><ruby>外<rt>がい</rt></ruby><ruby>地<rt>ち</rt></ruby>，<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>で<ruby>守<rt>まも</rt></ruby>られている<ruby>側<rt>がわ</rt></ruby>を<ruby>堤<rt>てい</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>地<rt>ち</rt></ruby>という。", "vi": "Phía có dòng nước sông chảy gọi là đất ngoài đê, phía được đê bảo vệ gọi là đất trong đê."}, {"ja": "<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>は，<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>の<ruby>流<rt>りゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>がある<ruby>側<rt>がわ</rt></ruby>を<ruby>表<rt>おもて</rt></ruby><ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>，<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>で<ruby>守<rt>まも</rt></ruby>られている<ruby>側<rt>がわ</rt></ruby>を<ruby>裏<rt>うら</rt></ruby><ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>という。", "vi": "Mái đê phía có dòng nước sông gọi là mái trước (mái sông), phía được đê bảo vệ gọi là mái sau."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG phù hợp.
(1) Sai: bị đảo ngược. Phần nông, nước chảy nhanh là 瀬 (せ – ghềnh), phần sâu, nước chảy chậm là 淵 (ふち – vực).
(2) Đúng: đê kasumi là đê không liên tục, các đoạn chồng lên nhau; đầu hạ lưu để hở nên khi lũ nước tràn ngược vào giữa hai đoạn đê để trữ tạm, khi rút thì nước thoát ra sông.
(3) Đúng: phía có nước sông là 堤外地 (đất ngoài đê), phía được bảo vệ (khu dân cư) là 堤内地 (đất trong đê).
(4) Đúng: mái phía sông là 表法面 (mái trước), mái phía đất trong đê là 裏法面 (mái sau).
Từ vựng:
• 瀬 (せ): Ghềnh (chỗ nông, nước chảy xiết)
• 淵 (ふち): Vực (chỗ sâu, nước chảy chậm)
• 霞堤 (かすみてい): Đê kasumi (đê không liên tục, chồng so le)
• 堤外地 / 堤内地 (ていがいち / ていないち): Đất ngoài đê / đất trong đê
• 表法面 / 裏法面 (おもてのりめん / うらのりめん): Mái trước / mái sau của đê',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 20);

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
