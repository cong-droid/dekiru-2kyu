-- =====================================================================
-- Dekiru 2kyu — 令和8年度 後期 (Reiwa 8 - Kỳ sau) · R8-2 · No.27 ～ No.36
-- Nguồn: 2q-doboku-r8-koki-mondai.pdf + 2q-doboku-r8-koki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.27→2, No.28→4, No.29→2, No.30→4, No.31→4, No.32→4, No.33→1, No.34→1, No.35→2, No.36→2
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn: đề chỉ tạo nếu chưa có,
--   câu chỉ INSERT nếu (exam_id, question_number) chưa tồn tại. Không đụng đề khác.
-- Ảnh: No.30, No.35 → cần upload (extract_figures.py --exam R8-2 --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select '令和8年度 後期 (Reiwa 8 - Kỳ sau)', 'R8-2', '2kyu', '1次', 66, 130, true, 2
where not exists (select 1 from public.exams where year_label = 'R8-2');

-- No.27
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 27, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>の<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>コンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công mặt đường bê tông thông thường (普通コンクリート舗装) của đường bộ, mô tả nào KHÔNG thích hợp?',
  '[{"ja": "コンクリートの<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>しにあたって，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>にはスプレッダを<ruby>用<rt>もち</rt></ruby>いて<ruby>敷<rt>し</rt></ruby>き<ruby>均<rt>なら</rt></ruby>す。", "vi": "Khi rải bê tông, thông thường dùng máy rải (スプレッダ) để rải đều."}, {"ja": "コンクリート<ruby>版<rt>ばん</rt></ruby>が<ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>に<ruby>対<rt>たい</rt></ruby><ruby>応<rt>おう</rt></ruby>できるように，<ruby>車<rt>しゃ</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>向<rt>こう</rt></ruby>に<ruby>横<rt>よこ</rt></ruby><ruby>目<rt>め</rt></ruby><ruby>地<rt>じ</rt></ruby>を<ruby>設<rt>もう</rt></ruby>ける。", "vi": "Để tấm bê tông thích ứng với thay đổi nhiệt độ, bố trí khe ngang (横目地) theo phương dọc làn xe."}, {"ja": "コンクリートの<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めは，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>にはフィニッシャあるいは<ruby>平<rt>へい</rt></ruby><ruby>板<rt>ばん</rt></ruby><ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いる。", "vi": "Đầm chặt bê tông thông thường dùng máy hoàn thiện (フィニッシャ) hoặc máy đầm bàn (平板振動機)…"}, {"ja": "コンクリートの<ruby>表<rt>ひょう</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げは，<ruby>荒<rt>あら</rt></ruby><ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げ，<ruby>平<rt>へい</rt></ruby><ruby>坦<rt>たん</rt></ruby><ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げ，<ruby>粗<rt>そ</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げの<ruby>順<rt>じゅん</rt></ruby>に<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Hoàn thiện bề mặt bê tông được thực hiện theo thứ tự: hoàn thiện thô → hoàn thiện phẳng → hoàn thiện tạo nhám."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không thích hợp.
(1) Đúng: bê tông đổ từ xe ben xuống được rải đều bằng máy rải スプレッダ (spreader) với chiều dày đồng đều.
(2) Sai: khe ngang (横目地) được bố trí theo phương VUÔNG GÓC với làn xe (phương ngang đường) để tấm bê tông co giãn theo nhiệt độ. Khe bố trí theo phương dọc làn xe là khe dọc (縦目地).
(3) Đúng: đầm chặt dùng máy hoàn thiện (フィニッシャ) hoặc máy đầm bàn (平板振動機), chỗ sát ván khuôn dùng đầm dùi.
(4) Đúng: trình tự hoàn thiện bề mặt là 荒仕上げ (thô) → 平坦仕上げ (phẳng) → 粗面仕上げ (tạo nhám chống trơn).
Từ vựng:
• 横目地 (よこめじ): Khe ngang
• 縦目地 (たてめじ): Khe dọc
• 敷均し (しきならし): Rải đều, san đều
• 締固め (しめかため): Đầm chặt
• 粗面仕上げ (そめんしあげ): Hoàn thiện tạo nhám',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 27);

-- No.28
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 28, '専門土木',
  'コンクリートダムの<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công đập bê tông (コンクリートダム), mô tả nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>転<rt>てん</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>工<rt>こう</rt></ruby>は，ダム<ruby>本<rt>ほん</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>実<rt>じつ</rt></ruby>に，また<ruby>容<rt>よう</rt></ruby><ruby>易<rt>い</rt></ruby>に<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>するため，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>の<ruby>流<rt>なが</rt></ruby>れを<ruby>迂<rt>う</rt></ruby><ruby>回<rt>かい</rt></ruby>させるものである。", "vi": "Công trình dẫn dòng (転流工) là công trình chuyển hướng dòng chảy của sông trong thời gian thi công, để thi công thân đập chắc chắn và dễ dàng."}, {"ja": "<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>岩<rt>がん</rt></ruby><ruby>盤<rt>ばん</rt></ruby>に<ruby>損<rt>そん</rt></ruby><ruby>傷<rt>しょう</rt></ruby>を<ruby>与<rt>あた</rt></ruby>えることが<ruby>少<rt>すく</rt></ruby>なく，<ruby>大<rt>たい</rt></ruby><ruby>量<rt>りょう</rt></ruby><ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>に<ruby>対<rt>たい</rt></ruby><ruby>応<rt>おう</rt></ruby>できるベンチカット<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>が<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>である。", "vi": "Đào móng (基礎掘削工) thường dùng phương pháp đào bậc thang (ベンチカット工法), ít gây tổn hại cho nền đá và đáp ứng được khối lượng đào lớn."}, {"ja": "<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>工<rt>こう</rt></ruby>には，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>岩<rt>がん</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>弱<rt>じゃく</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>補<rt>ほ</rt></ruby><ruby>強<rt>きょう</rt></ruby>や<ruby>遮<rt>しゃ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>性<rt>せい</rt></ruby>の<ruby>改<rt>かい</rt></ruby><ruby>良<rt>りょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うコンソリデーショングラウチングとカーテングラウチングがある。", "vi": "Xử lý nền (基礎処理工) nói chung gồm phụt vữa gia cố (コンソリデーショングラウチング) và phụt vữa màn chống thấm (カーテングラウチング) để gia cố chỗ yếu và cải thiện tính chống thấm của nền đá."}, {"ja": "<ruby>堤<rt>てい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>工<rt>こう</rt></ruby>には，ブロック<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>外<rt>がい</rt></ruby>に，<ruby>単<rt>たん</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>量<rt>りょう</rt></ruby>が<ruby>少<rt>すく</rt></ruby>なく，<ruby>超<rt>ちょう</rt></ruby><ruby>硬<rt>かた</rt></ruby><ruby>練<rt>ね</rt></ruby>りに<ruby>配<rt>はい</rt></ruby><ruby>合<rt>ごう</rt></ruby>されたコンクリートをタイヤローラで<ruby>締<rt>し</rt></ruby>め<ruby>固<rt>かた</rt></ruby>めるRCD <ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>がある。", "vi": "Thi công thân đập ngoài phương pháp khối (ブロック工法) còn có phương pháp RCD, dùng bê tông siêu khô, lượng nước đơn vị ít, đầm chặt bằng lu bánh lốp (タイヤローラ)."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả không thích hợp.
(1) Đúng: 転流工 (dẫn dòng) chuyển dòng sông đi vòng qua (đường hầm dẫn dòng, đê quai…) để khô hố móng thi công thân đập.
(2) Đúng: đào móng đập thường dùng ベンチカット工法 (đào bậc thang), phần sát mặt đá nền hoàn thiện cẩn thận để không làm tổn hại nền.
(3) Đúng: コンソリデーショングラウチング gia cố phần đá nông, yếu; カーテングラウチング tạo màn chống thấm dưới đập.
(4) Sai: phương pháp RCD (Roller Compacted Dam-concrete) dùng bê tông siêu khô, rải bằng máy ủi và đầm chặt bằng LU RUNG (振動ローラ), không phải lu bánh lốp.
Từ vựng:
• 転流工 (てんりゅうこう): Công trình dẫn dòng
• 基礎掘削 (きそくっさく): Đào móng
• 基礎処理 (きそしょり): Xử lý nền
• 堤体 (ていたい): Thân đập
• 振動ローラ (しんどうローラ): Lu rung',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 28);

-- No.29
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 29, '専門土木',
  'トンネルの<ruby>山<rt>さん</rt></ruby><ruby>岳<rt>がく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>における<ruby>覆<rt>ふっ</rt></ruby><ruby>工<rt>こう</rt></ruby>コンクリートの<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>留<rt>りゅう</rt></ruby><ruby>意<rt>い</rt></ruby><ruby>点<rt>てん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về lưu ý khi thi công bê tông vỏ hầm (覆工コンクリート) trong phương pháp đào hầm miền núi (山岳工法), mô tả nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>覆<rt>ふっ</rt></ruby><ruby>工<rt>こう</rt></ruby>コンクリートのつま<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby>は，コンクリートの<ruby>圧<rt>あつ</rt></ruby><ruby>力<rt>りょく</rt></ruby>に<ruby>耐<rt>た</rt></ruby>えられる<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>とする。", "vi": "Ván khuôn chặn đầu (つま型枠) của bê tông vỏ hầm phải có kết cấu chịu được áp lực của bê tông."}, {"ja": "<ruby>覆<rt>ふっ</rt></ruby><ruby>工<rt>こう</rt></ruby>コンクリートの<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>みは，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に<ruby>地<rt>じ</rt></ruby><ruby>山<rt>やま</rt></ruby>の<ruby>変<rt>へん</rt></ruby><ruby>位<rt>い</rt></ruby>が<ruby>収<rt>しゅう</rt></ruby><ruby>束<rt>そく</rt></ruby>する<ruby>前<rt>まえ</rt></ruby>に<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Đổ bê tông vỏ hầm nói chung được thực hiện trước khi chuyển vị của khối đất đá hội tụ (ổn định)."}, {"ja": "<ruby>覆<rt>ふっ</rt></ruby><ruby>工<rt>こう</rt></ruby>コンクリートの<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby>は，<ruby>練<rt>ねり</rt></ruby><ruby>混<rt>ま</rt></ruby>ぜ<ruby>後<rt>ご</rt></ruby>，<ruby>所<rt>しょ</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>内<rt>ない</rt></ruby>に<ruby>打<rt>う</rt></ruby>ち<ruby>込<rt>こ</rt></ruby>めるように<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby>する。", "vi": "Vận chuyển bê tông vỏ hầm sao cho có thể đổ trong thời gian quy định kể từ khi trộn."}, {"ja": "<ruby>覆<rt>ふっ</rt></ruby><ruby>工<rt>こう</rt></ruby>コンクリートの<ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby>は，<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>み<ruby>後<rt>ご</rt></ruby>，<ruby>硬<rt>こう</rt></ruby><ruby>化<rt>か</rt></ruby>に<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>な<ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>湿<rt>しつ</rt></ruby><ruby>度<rt>ど</rt></ruby>を<ruby>保<rt>たも</rt></ruby>ち，<ruby>適<rt>てき</rt></ruby><ruby>切<rt>せつ</rt></ruby>な<ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>行<rt>おこな</rt></ruby>う。", "vi": "Bảo dưỡng bê tông vỏ hầm sau khi đổ được thực hiện trong thời gian thích hợp, duy trì nhiệt độ và độ ẩm cần thiết cho quá trình đông cứng."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không thích hợp.
(1) Đúng: つま型枠 (ván khuôn đầu đoạn) phải đủ cứng để chịu áp lực bê tông tươi, tránh phình, rò vữa.
(2) Sai: trong phương pháp NATM, bê tông vỏ hầm (lớp vỏ thứ cấp) nguyên tắc được đổ SAU KHI chuyển vị của khối đất đá đã hội tụ (変位が収束した後), để vỏ hầm không phải chịu tải trọng do biến dạng của nền.
(3) Đúng: bê tông phải được vận chuyển để đổ trong thời gian quy định sau khi trộn, tránh giảm chất lượng.
(4) Đúng: bảo dưỡng giữ nhiệt độ, độ ẩm thích hợp trong thời gian cần thiết.
Từ vựng:
• 覆工 (ふっこう): Vỏ hầm (lớp lót)
• 山岳工法 (さんがくこうほう): Phương pháp đào hầm miền núi (NATM)
• 地山 (じやま): Khối đất đá tự nhiên
• 変位 (へんい): Chuyển vị
• 収束 (しゅうそく): Hội tụ, ổn định',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 29);

-- No.30
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 30, '専門土木',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>は，<ruby>傾<rt>けい</rt></ruby><ruby>斜<rt>しゃ</rt></ruby><ruby>型<rt>がた</rt></ruby><ruby>海<rt>かい</rt></ruby><ruby>岸<rt>がん</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>を<ruby>示<rt>しめ</rt></ruby>したものであるが，<ruby>図<rt>ず</rt></ruby>のイ～ニの<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>名<rt>めい</rt></ruby><ruby>称<rt>しょう</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Hình dưới thể hiện cấu tạo của đê biển dạng mái nghiêng (傾斜型海岸堤防). Tổ hợp tên các bộ phận (イ)～(ニ) trong hình, tổ hợp nào THÍCH HỢP?',
  '[{"ja": "イ：<ruby>波<rt>なみ</rt></ruby><ruby>返<rt>がえ</rt></ruby>し<ruby>工<rt>こう</rt></ruby>　ロ：<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby>　ハ：<ruby>表<rt>おもて</rt></ruby><ruby>法<rt>のり</rt></ruby><ruby>被<rt>ひ</rt></ruby><ruby>覆<rt>ふく</rt></ruby><ruby>工<rt>こう</rt></ruby>　ニ：<ruby>根<rt>ね</rt></ruby><ruby>固<rt>がため</rt></ruby><ruby>工<rt>こう</rt></ruby>", "vi": "(イ) Tường hắt sóng　(ロ) Móng　(ハ) Lớp phủ mái phía biển　(ニ) Lớp chống xói chân"}, {"ja": "イ：<ruby>表<rt>おもて</rt></ruby><ruby>法<rt>のり</rt></ruby><ruby>被<rt>ひ</rt></ruby><ruby>覆<rt>ふく</rt></ruby><ruby>工<rt>こう</rt></ruby>　ロ：<ruby>根<rt>ね</rt></ruby><ruby>固<rt>がため</rt></ruby><ruby>工<rt>こう</rt></ruby>　ハ：<ruby>波<rt>なみ</rt></ruby><ruby>返<rt>がえ</rt></ruby>し<ruby>工<rt>こう</rt></ruby>　ニ：<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby>", "vi": "(イ) Lớp phủ mái phía biển　(ロ) Lớp chống xói chân　(ハ) Tường hắt sóng　(ニ) Móng"}, {"ja": "イ：<ruby>表<rt>おもて</rt></ruby><ruby>法<rt>のり</rt></ruby><ruby>被<rt>ひ</rt></ruby><ruby>覆<rt>ふく</rt></ruby><ruby>工<rt>こう</rt></ruby>　ロ：<ruby>波<rt>なみ</rt></ruby><ruby>返<rt>がえ</rt></ruby>し<ruby>工<rt>こう</rt></ruby>　ハ：<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby>　ニ：<ruby>根<rt>ね</rt></ruby><ruby>固<rt>がため</rt></ruby><ruby>工<rt>こう</rt></ruby>", "vi": "(イ) Lớp phủ mái phía biển　(ロ) Tường hắt sóng　(ハ) Móng　(ニ) Lớp chống xói chân"}, {"ja": "イ：<ruby>波<rt>なみ</rt></ruby><ruby>返<rt>がえ</rt></ruby>し<ruby>工<rt>こう</rt></ruby>　ロ：<ruby>表<rt>おもて</rt></ruby><ruby>法<rt>のり</rt></ruby><ruby>被<rt>ひ</rt></ruby><ruby>覆<rt>ふく</rt></ruby><ruby>工<rt>こう</rt></ruby>　ハ：<ruby>根<rt>ね</rt></ruby><ruby>固<rt>がため</rt></ruby><ruby>工<rt>こう</rt></ruby>　ニ：<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby>", "vi": "(イ) Tường hắt sóng　(ロ) Lớp phủ mái phía biển　(ハ) Lớp chống xói chân　(ニ) Móng"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp thích hợp.
Đọc hình từ trên xuống:
• (イ) ở đỉnh đê, cong về phía biển → 波返し工 (tường hắt sóng), ngăn sóng tràn qua.
• (ロ) lớp phủ trên mái dốc phía biển → 表法被覆工 (lớp phủ mái phía biển), bảo vệ thân đê.
• (ハ) khối đá/khối bê tông xếp ở trước chân đê → 根固工 (lớp chống xói chân), chống xói lở chân đê.
• (ニ) khối bê tông ở chân mái, có cọc ván bên dưới → 基礎工 (móng), đỡ lớp phủ mái.
(1), (2), (3) Sai: đảo vị trí các bộ phận.
Từ vựng:
• 海岸堤防 (かいがんていぼう): Đê biển
• 波返し工 (なみがえしこう): Tường hắt sóng
• 表法被覆工 (おもてのりひふくこう): Lớp phủ mái phía biển
• 根固工 (ねがためこう): Lớp chống xói chân
• 基礎工 (きそこう): Móng',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R8-2/q30.png'
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 30);

-- No.31
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 31, '専門土木',
  'ケーソン<ruby>式<rt>しき</rt></ruby><ruby>混<rt>こん</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>堤<rt>てい</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công đê chắn sóng hỗn hợp kiểu thùng chìm (ケーソン式混成堤), mô tả nào KHÔNG thích hợp?',
  '[{"ja": "ケーソンの<ruby>底<rt>てい</rt></ruby><ruby>面<rt>めん</rt></ruby>が<ruby>据<rt>すえ</rt></ruby><ruby>付<rt>つ</rt></ruby>け<ruby>面<rt>めん</rt></ruby>に<ruby>近<rt>ちか</rt></ruby>づいたら，<ruby>注<rt>ちゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>を<ruby>一<rt>いち</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>止<rt>と</rt></ruby>め，<ruby>潜<rt>せん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>士<rt>し</rt></ruby>によって<ruby>正<rt>せい</rt></ruby><ruby>確<rt>かく</rt></ruby>な<ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>を<ruby>決<rt>き</rt></ruby>めたのち，<ruby>再<rt>ふたた</rt></ruby>び<ruby>注<rt>ちゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>して<ruby>正<rt>ただ</rt></ruby>しく<ruby>据<rt>す</rt></ruby>え<ruby>付<rt>つ</rt></ruby>ける。", "vi": "Khi đáy thùng chìm đến gần mặt lắp đặt thì tạm dừng bơm nước vào, thợ lặn xác định vị trí chính xác, sau đó lại bơm nước vào để lắp đặt đúng vị trí."}, {"ja": "ケーソンは，<ruby>据<rt>す</rt></ruby>え<ruby>付<rt>つ</rt></ruby>けたらすぐに，<ruby>内<rt>ない</rt></ruby><ruby>部<rt>ぶ</rt></ruby>に<ruby>中<rt>なか</rt></ruby><ruby>詰<rt>づ</rt></ruby>めを<ruby>行<rt>おこな</rt></ruby>い，<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>高<rt>たか</rt></ruby>めなければならない。", "vi": "Thùng chìm sau khi lắp đặt phải được lấp vật liệu chèn bên trong ngay để tăng độ ổn định."}, {"ja": "ケーソンの<ruby>中<rt>なか</rt></ruby><ruby>詰<rt>づ</rt></ruby>め<ruby>材<rt>ざい</rt></ruby>は，<ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>，<ruby>割<rt>わ</rt></ruby>り<ruby>石<rt>いし</rt></ruby>，コンクリート，プレパックドコンクリート<ruby>等<rt>とう</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Vật liệu chèn trong thùng chìm dùng đất cát, đá hộc, bê tông, bê tông cốt liệu đặt trước (プレパックドコンクリート)…"}, {"ja": "ケーソンの<ruby>中<rt>なか</rt></ruby><ruby>詰<rt>づ</rt></ruby>め<ruby>後<rt>ご</rt></ruby>は，ケーソンの<ruby>剛<rt>ごう</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>高<rt>たか</rt></ruby>めるため，ケーソンの<ruby>蓋<rt>ふた</rt></ruby>となるコンクリートを<ruby>打<rt>だ</rt></ruby><ruby>設<rt>せつ</rt></ruby>する。", "vi": "Sau khi lấp vật liệu chèn, đổ bê tông nắp thùng chìm nhằm tăng độ cứng của thùng chìm."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả không thích hợp.
(1) Đúng: thùng chìm được hạ bằng cách bơm nước vào; khi gần chạm mặt lắp đặt thì dừng bơm, thợ lặn chỉnh vị trí rồi mới bơm tiếp để hạ xuống chính xác.
(2) Đúng: sau khi lắp đặt phải chèn ruột ngay để tăng trọng lượng, chống bị sóng làm xê dịch.
(3) Đúng: vật liệu chèn gồm đất cát, đá hộc, bê tông, プレパックドコンクリート…
(4) Sai: bê tông nắp (蓋コンクリート) được đổ nhằm NGĂN VẬT LIỆU CHÈN BỊ SÓNG CUỐN TRÔI ra ngoài (中詰め材の流出防止), không phải để tăng độ cứng của thùng chìm.
Từ vựng:
• ケーソン: Thùng chìm (caisson)
• 混成堤 (こんせいてい): Đê chắn sóng hỗn hợp
• 中詰め (なかづめ): Vật liệu chèn ruột
• 据付け (すえつけ): Lắp đặt
• 注水 (ちゅうすい): Bơm nước vào',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 31);

-- No.32
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 32, '専門土木',
  '<ruby>鉄<rt>てつ</rt></ruby><ruby>道<rt>どう</rt></ruby>の「<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby>の<ruby>用<rt>よう</rt></ruby><ruby>語<rt>ご</rt></ruby>」と「<ruby>説<rt>せつ</rt></ruby><ruby>明<rt>めい</rt></ruby>」に<ruby>関<rt>かん</rt></ruby>する<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Tổ hợp "Thuật ngữ đường ray" và "Giải thích" của đường sắt, tổ hợp nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>緩<rt>かん</rt></ruby><ruby>和<rt>わ</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>：<ruby>直<rt>ちょく</rt></ruby><ruby>線<rt>せん</rt></ruby>と<ruby>円<rt>えん</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>，<ruby>又<rt>また</rt></ruby>は<ruby>二<rt>ふた</rt></ruby>つの<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>間<rt>かん</rt></ruby>をゆるやかにつなぐ<ruby>特<rt>とく</rt></ruby><ruby>殊<rt>しゅ</rt></ruby>な<ruby>線<rt>せん</rt></ruby><ruby>形<rt>けい</rt></ruby>のこと", "vi": "Đường cong chuyển tiếp (緩和曲線): đường có hình dạng đặc biệt nối êm giữa đoạn thẳng và đường cong tròn, hoặc giữa hai đường cong"}, {"ja": "<ruby>軌<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>：<ruby>両<rt>りょう</rt></ruby><ruby>側<rt>がわ</rt></ruby>のレールの<ruby>頭<rt>とう</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>隔<rt>かく</rt></ruby>が<ruby>最<rt>もっと</rt></ruby>も<ruby>狭<rt>せま</rt></ruby>い<ruby>部<rt>ぶ</rt></ruby><ruby>分<rt>ぶん</rt></ruby>の<ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby>のこと", "vi": "Khổ đường ray (軌間): khoảng cách tại chỗ hẹp nhất giữa phần đầu của hai ray hai bên"}, {"ja": "スラブ<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby>：<ruby>省<rt>しょう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby>の<ruby>一<rt>ひと</rt></ruby>つで，プレキャストのコンクリート<ruby>版<rt>ばん</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いた<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby>のこと", "vi": "Đường ray bản (スラブ軌道): một loại đường ray giảm công bảo dưỡng, dùng tấm bê tông đúc sẵn"}, {"ja": "<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>：<ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>を<ruby>直<rt>ちょく</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>持<rt>じ</rt></ruby>する<ruby>部<rt>ぶ</rt></ruby><ruby>分<rt>ぶん</rt></ruby>のこと", "vi": "Nền đường (路盤): phần trực tiếp đỡ lớp đất nền (路床)"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp không thích hợp.
(1) Đúng: 緩和曲線 là đường cong chuyển tiếp nối đoạn thẳng với đường cong tròn (hoặc hai đường cong) để độ cong, siêu cao thay đổi dần.
(2) Đúng: 軌間 (khổ ray) là khoảng cách ngắn nhất giữa mặt trong đầu hai ray.
(3) Đúng: スラブ軌道 là đường ray giảm công bảo dưỡng (省力化軌道), đặt ray lên tấm bê tông đúc sẵn thay cho lớp đá ba lát.
(4) Sai: 路盤 (nền đường) là phần trực tiếp đỡ KẾT CẤU TẦNG TRÊN ĐƯỜNG RAY (軌道: ray, tà vẹt, đá ba lát) và truyền tải trọng xuống 路床. Thứ tự từ trên xuống: 軌道 → 路盤 → 路床, nên 路盤 không "đỡ" 路床 mà nằm trên 路床.
Từ vựng:
• 軌道 (きどう): Đường ray (kết cấu tầng trên)
• 緩和曲線 (かんわきょくせん): Đường cong chuyển tiếp
• 軌間 (きかん): Khổ đường ray
• 路盤 (ろばん): Nền đường (lớp móng)
• 路床 (ろしょう): Lớp đất nền',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 32);

-- No.33
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 33, '専門土木',
  '<ruby>鉄<rt>てつ</rt></ruby><ruby>道<rt>どう</rt></ruby>（<ruby>在<rt>ざい</rt></ruby><ruby>来<rt>らい</rt></ruby><ruby>線<rt>せん</rt></ruby>）の<ruby>営<rt>えい</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>及<rt>およ</rt></ruby>びこれに<ruby>近<rt>きん</rt></ruby><ruby>接<rt>せつ</rt></ruby>した<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về công trình trên tuyến đường sắt đang khai thác (tuyến thường) và công trình gần tuyến đang khai thác, mô tả nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>複<rt>ふく</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>路<rt>ろ</rt></ruby><ruby>線<rt>せん</rt></ruby>での<ruby>積<rt>つみ</rt></ruby>おろしは，<ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby><ruby>見<rt>み</rt></ruby><ruby>張<rt>はり</rt></ruby><ruby>員<rt>いん</rt></ruby>を<ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>し<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>界<rt>かい</rt></ruby>をおかさないよう<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>を<ruby>置<rt>お</rt></ruby>く。", "vi": "Khi bốc dỡ hàng trên tuyến từ đường đôi trở lên, bố trí người canh tàu và đặt vật liệu sao cho không xâm phạm khổ giới hạn toa xe (車両限界)."}, {"ja": "<ruby>保<rt>ほ</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>指<rt>し</rt></ruby><ruby>揮<rt>き</rt></ruby><ruby>者<rt>しゃ</rt></ruby>と<ruby>相<rt>そう</rt></ruby><ruby>談<rt>だん</rt></ruby>し，<ruby>事<rt>じ</rt></ruby><ruby>故<rt>こ</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>責<rt>せき</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>を<ruby>指<rt>し</rt></ruby><ruby>導<rt>どう</rt></ruby>し，<ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>運<rt>うん</rt></ruby><ruby>行<rt>こう</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>する。", "vi": "Người quản lý an toàn (保安管理者) bàn bạc với người chỉ huy công trình, hướng dẫn người chịu trách nhiệm phòng ngừa tai nạn, đảm bảo tàu chạy an toàn."}, {"ja": "<ruby>営<rt>えい</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>線<rt>せん</rt></ruby>での<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>のため，<ruby>所<rt>しょ</rt></ruby><ruby>要<rt>よう</rt></ruby>の<ruby>防<rt>ぼう</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>柵<rt>さく</rt></ruby>を<ruby>設<rt>もう</rt></ruby>け<ruby>定<rt>てい</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>的<rt>てき</rt></ruby>に<ruby>点<rt>てん</rt></ruby><ruby>検<rt>けん</rt></ruby>する。", "vi": "Để đảm bảo an toàn trên tuyến đang khai thác, lắp đặt hàng rào bảo vệ cần thiết và kiểm tra định kỳ."}, {"ja": "<ruby>重<rt>じゅう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>による<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>は，<ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby>の<ruby>近<rt>きん</rt></ruby><ruby>接<rt>せつ</rt></ruby>から<ruby>通<rt>つう</rt></ruby><ruby>過<rt>か</rt></ruby>の<ruby>完<rt>かん</rt></ruby><ruby>了<rt>りょう</rt></ruby>まで<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>一<rt>いち</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>中<rt>ちゅう</rt></ruby><ruby>止<rt>し</rt></ruby>する。", "vi": "Công việc bằng máy thi công hạng nặng phải tạm dừng từ khi tàu đến gần cho đến khi tàu đi qua hoàn toàn."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả không thích hợp.
(1) Sai: khi bốc dỡ trên tuyến từ đường đôi trở lên, phải bố trí người canh tàu (列車見張員) và đặt vật liệu sao cho không xâm phạm KHỔ GIỚI HẠN KIẾN TRÚC (建築限界), không phải 車両限界. 建築限界 là không gian mà công trình, vật liệu không được lấn vào; 車両限界 là kích thước lớn nhất của bản thân toa xe.
(2) Đúng: 保安管理者 phối hợp với 工事指揮者, hướng dẫn 事故防止責任者 để đảm bảo chạy tàu an toàn.
(3) Đúng: lắp hàng rào bảo vệ cần thiết và kiểm tra định kỳ.
(4) Đúng: máy hạng nặng phải tạm dừng làm việc từ lúc tàu đến gần cho tới khi tàu qua hết.
Từ vựng:
• 営業線 (えいぎょうせん): Tuyến đang khai thác
• 列車見張員 (れっしゃみはりいん): Người canh tàu
• 建築限界 (けんちくげんかい): Khổ giới hạn kiến trúc
• 車両限界 (しゃりょうげんかい): Khổ giới hạn toa xe
• 防護柵 (ぼうごさく): Hàng rào bảo vệ',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 33);

-- No.34
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 34, '専門土木',
  'シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về phương pháp khiên đào (シールド工法), mô tả nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>泥<rt>でい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>式<rt>しき</rt></ruby>シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>切<rt>せっ</rt></ruby><ruby>削<rt>さく</rt></ruby>された<ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>を<ruby>坑<rt>こう</rt></ruby><ruby>外<rt>がい</rt></ruby>にベルトコンベヤで<ruby>輸<rt>ゆ</rt></ruby><ruby>送<rt>そう</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp khiên đào kiểu vữa sét (泥水式) là phương pháp vận chuyển đất đá đào ra ngoài hầm bằng băng tải."}, {"ja": "<ruby>泥<rt>でい</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>式<rt>しき</rt></ruby>シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>添<rt>てん</rt></ruby><ruby>加<rt>か</rt></ruby><ruby>剤<rt>ざい</rt></ruby>を<ruby>注<rt>ちゅう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>した<ruby>泥<rt>でい</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>泥<rt>でい</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>圧<rt>あつ</rt></ruby>で<ruby>切<rt>きり</rt></ruby><ruby>羽<rt>は</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>を<ruby>保<rt>たも</rt></ruby>つ<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp khiên đào cân bằng áp lực đất bùn (泥土圧式) giữ ổn định gương đào bằng áp lực của đất bùn đã trộn phụ gia."}, {"ja": "シールドマシンは，<ruby>地<rt>じ</rt></ruby><ruby>山<rt>やま</rt></ruby>を<ruby>切<rt>せっ</rt></ruby><ruby>削<rt>さく</rt></ruby>する<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>，シールドを<ruby>推<rt>すい</rt></ruby><ruby>進<rt>しん</rt></ruby>させるジャッキ<ruby>等<rt>とう</rt></ruby>を<ruby>備<rt>そな</rt></ruby>えている。", "vi": "Máy khiên đào được trang bị máy cắt gọt khối đất, kích đẩy khiên tiến lên…"}, {"ja": "セグメントは，<ruby>掘<rt>くっ</rt></ruby><ruby>進<rt>しん</rt></ruby><ruby>完<rt>かん</rt></ruby><ruby>了<rt>りょう</rt></ruby><ruby>後<rt>ご</rt></ruby>すみやかに，<ruby>正<rt>せい</rt></ruby><ruby>確<rt>かく</rt></ruby>かつ<ruby>堅<rt>けん</rt></ruby><ruby>固<rt>ご</rt></ruby>に<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する。", "vi": "Vòng vỏ hầm (セグメント) được lắp đặt nhanh chóng, chính xác và chắc chắn ngay sau khi đào xong mỗi đoạn."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả không thích hợp.
(1) Sai: khiên đào kiểu vữa sét (泥水式) trộn đất đào với vữa sét rồi vận chuyển ra ngoài bằng ĐƯỜNG ỐNG BƠM (流体輸送, ống xả bùn), sau đó tách đất ở thiết bị xử lý. Vận chuyển bằng băng tải hoặc xe goòng là đặc trưng của khiên đào kiểu áp lực đất (土圧式).
(2) Đúng: 泥土圧式 trộn phụ gia vào đất đào để tạo đất bùn có tính chảy dẻo, dùng áp lực đó cân bằng gương đào.
(3) Đúng: máy khiên gồm đầu cắt (カッターヘッド), kích đẩy (シールドジャッキ), thiết bị lắp セグメント…
(4) Đúng: セグメント phải được lắp nhanh, chính xác, chắc chắn ngay sau mỗi chu kỳ đào.
Từ vựng:
• 泥水式 (でいすいしき): Kiểu vữa sét (slurry)
• 泥土圧式 (でいどあつしき): Kiểu áp lực đất bùn
• 切羽 (きりは): Gương đào
• 掘進 (くっしん): Đào tiến
• 添加剤 (てんかざい): Phụ gia',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 34);

-- No.35
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 35, '専門土木',
  '<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>な<ruby>上<rt>じょう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の［　］のイ～ハに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>名<rt>めい</rt></ruby><ruby>称<rt>しょう</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。
・<ruby>水<rt>すい</rt></ruby><ruby>源<rt>げん</rt></ruby>から<ruby>取<rt>しゅ</rt></ruby><ruby>水<rt>すい</rt></ruby>した<ruby>原<rt>げん</rt></ruby><ruby>水<rt>すい</rt></ruby>を，［イ］まで<ruby>導<rt>どう</rt></ruby><ruby>水<rt>すい</rt></ruby>し，<ruby>所<rt>しょ</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>水<rt>すい</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby>を<ruby>満<rt>まん</rt></ruby><ruby>足<rt>ぞく</rt></ruby>するよう<ruby>浄<rt>じょう</rt></ruby><ruby>化<rt>か</rt></ruby>する。
・<ruby>浄<rt>じょう</rt></ruby><ruby>化<rt>か</rt></ruby>された<ruby>水<rt>みず</rt></ruby>を［ロ］に<ruby>送<rt>そう</rt></ruby><ruby>水<rt>すい</rt></ruby>し，そこからポンプで<ruby>圧<rt>あつ</rt></ruby><ruby>力<rt>りょく</rt></ruby>をかけて<ruby>各<rt>かく</rt></ruby><ruby>需<rt>じゅ</rt></ruby><ruby>要<rt>よう</rt></ruby><ruby>家<rt>か</rt></ruby>や<ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>近<rt>ちか</rt></ruby>くまで<ruby>配<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby>し，［ハ］によって<ruby>個<rt>こ</rt></ruby><ruby>別<rt>べつ</rt></ruby>に<ruby>供<rt>きょう</rt></ruby><ruby>給<rt>きゅう</rt></ruby>する。',
  'Tổ hợp tên công trình điền vào các ô trống (イ)～(ハ) trong đoạn văn về hệ thống cấp nước thông thường và trong hình dưới, tổ hợp nào THÍCH HỢP?
・Nước thô lấy từ nguồn nước được dẫn đến [イ] và được làm sạch để đạt tiêu chuẩn chất lượng nước quy định.
・Nước đã làm sạch được chuyển đến [ロ], từ đó dùng bơm tạo áp lực để phân phối đến gần các hộ tiêu thụ và công trình, rồi cấp riêng cho từng nơi bằng [ハ].',
  '[{"ja": "イ：<ruby>配<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>池<rt>ち</rt></ruby>　ロ：<ruby>浄<rt>じょう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>場<rt>じょう</rt></ruby>　ハ：<ruby>送<rt>そう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>管<rt>かん</rt></ruby>", "vi": "(イ) Bể phân phối　(ロ) Nhà máy xử lý nước　(ハ) Ống chuyển nước"}, {"ja": "イ：<ruby>浄<rt>じょう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>場<rt>じょう</rt></ruby>　ロ：<ruby>配<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>池<rt>ち</rt></ruby>　ハ：<ruby>給<rt>きゅう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>管<rt>かん</rt></ruby>", "vi": "(イ) Nhà máy xử lý nước　(ロ) Bể phân phối　(ハ) Ống cấp nước vào nhà"}, {"ja": "イ：<ruby>浄<rt>じょう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>場<rt>じょう</rt></ruby>　ロ：<ruby>配<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>池<rt>ち</rt></ruby>　ハ：<ruby>送<rt>そう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>管<rt>かん</rt></ruby>", "vi": "(イ) Nhà máy xử lý nước　(ロ) Bể phân phối　(ハ) Ống chuyển nước"}, {"ja": "イ：<ruby>配<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>池<rt>ち</rt></ruby>　ロ：<ruby>浄<rt>じょう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>場<rt>じょう</rt></ruby>　ハ：<ruby>給<rt>きゅう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>管<rt>かん</rt></ruby>", "vi": "(イ) Bể phân phối　(ロ) Nhà máy xử lý nước　(ハ) Ống cấp nước vào nhà"}]'::jsonb,
  1,
  'Đáp án (2) là tổ hợp thích hợp.
Trình tự hệ thống cấp nước: 取水 (lấy nước) → 導水 (dẫn nước thô) → 浄水 (xử lý) → 送水 (chuyển nước sạch) → 配水 (phân phối) → 給水 (cấp vào nhà).
• (イ) Nước thô được dẫn đến 浄水場 (nhà máy xử lý nước) để làm sạch; trong hình là các bể lắng, lọc.
• (ロ) Nước sạch được 送水ポンプ đẩy đến 配水池 (bể phân phối/bể chứa); trong hình là các bồn chứa trong vòng tròn nét đứt.
• (ハ) Từ ống phân phối (配水管) nước vào từng nhà, toà nhà qua 給水管 (ống cấp nước vào nhà).
(1), (4) Sai: đảo 浄水場 và 配水池.
(3) Sai: 送水管 là ống chuyển nước sạch từ nhà máy xử lý đến bể phân phối, không phải ống cấp cho từng hộ.
Từ vựng:
• 上水道 (じょうすいどう): Hệ thống cấp nước
• 浄水場 (じょうすいじょう): Nhà máy xử lý nước
• 配水池 (はいすいち): Bể phân phối (bể chứa nước sạch)
• 給水管 (きゅうすいかん): Ống cấp nước vào nhà
• 導水 (どうすい): Dẫn nước thô',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R8-2/q35.png'
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 35);

-- No.36
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 36, '専門土木',
  '<ruby>下<rt>げ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>渠<rt>きょ</rt></ruby>の<ruby>接<rt>せつ</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về phương thức nối cống thoát nước thải (下水道管渠), mô tả nào KHÔNG thích hợp?',
  '[{"ja": "<ruby>管<rt>かん</rt></ruby><ruby>底<rt>てい</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>合<rt>ごう</rt></ruby>は，<ruby>管<rt>かん</rt></ruby><ruby>渠<rt>きょ</rt></ruby>の<ruby>内<rt>ない</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>管<rt>かん</rt></ruby><ruby>底<rt>てい</rt></ruby><ruby>部<rt>ぶ</rt></ruby>の<ruby>高<rt>たか</rt></ruby>さを<ruby>一<rt>いっ</rt></ruby><ruby>致<rt>ち</rt></ruby>させ<ruby>接<rt>せつ</rt></ruby><ruby>続<rt>ぞく</rt></ruby>する<ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>である。", "vi": "Nối theo đáy cống (管底接合) là phương thức nối sao cho cao độ đáy trong lòng các cống trùng nhau."}, {"ja": "<ruby>管<rt>かん</rt></ruby><ruby>中<rt>ちゅう</rt></ruby><ruby>心<rt>しん</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>合<rt>ごう</rt></ruby>は，<ruby>管<rt>かん</rt></ruby><ruby>渠<rt>きょ</rt></ruby>の<ruby>水<rt>すい</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>高<rt>たか</rt></ruby>さを<ruby>接<rt>せつ</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>で<ruby>一<rt>いっ</rt></ruby><ruby>致<rt>ち</rt></ruby>させる<ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>である。", "vi": "Nối theo tâm cống (管中心接合) là phương thức làm cho cao độ mặt nước của các cống trùng nhau tại chỗ nối."}, {"ja": "<ruby>段<rt>だん</rt></ruby><ruby>差<rt>さ</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>合<rt>ごう</rt></ruby>は，<ruby>特<rt>とく</rt></ruby>に<ruby>急<rt>きゅう</rt></ruby>な<ruby>地<rt>ち</rt></ruby><ruby>形<rt>けい</rt></ruby><ruby>等<rt>とう</rt></ruby>で，マンホールの<ruby>間<rt>かん</rt></ruby><ruby>隔<rt>かく</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>考<rt>こう</rt></ruby><ruby>慮<rt>りょ</rt></ruby>しながら<ruby>接<rt>せつ</rt></ruby><ruby>続<rt>ぞく</rt></ruby>する<ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>である。", "vi": "Nối bậc (段差接合) là phương thức nối có xét đến khoảng cách các hố ga… đặc biệt ở địa hình dốc gắt."}, {"ja": "<ruby>階<rt>かい</rt></ruby><ruby>段<rt>だん</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>合<rt>ごう</rt></ruby>は，<ruby>開<rt>かい</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>で<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>される<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>打<rt>う</rt></ruby>ちコンクリート<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>の<ruby>管<rt>かん</rt></ruby><ruby>渠<rt>きょ</rt></ruby>で<ruby>用<rt>もち</rt></ruby>いられる<ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>である。", "vi": "Nối bậc thang (階段接合) là phương thức dùng cho cống kết cấu bê tông đổ tại chỗ thi công bằng phương pháp đào mở."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không thích hợp.
(1) Đúng: 管底接合 nối sao cho cao độ đáy trong của cống trùng nhau; đào ít nhưng mực nước phía thượng lưu có thể bị dâng.
(2) Sai: 管中心接合 là nối sao cho ĐƯỜNG TÂM của các cống trùng nhau. Phương thức làm cho cao độ mặt nước trùng nhau là 水面接合 (nối theo mặt nước).
(3) Đúng: 段差接合 dùng ở địa hình dốc gắt, tạo bậc chênh tại hố ga, có xét khoảng cách hố ga.
(4) Đúng: 階段接合 (đáy cống làm thành bậc thang) dùng cho cống lớn bằng bê tông đổ tại chỗ thi công đào mở.
Từ vựng:
• 管渠 (かんきょ): Cống, đường ống thoát nước
• 接合 (せつごう): Nối
• 管底 (かんてい): Đáy cống
• 水面接合 (すいめんせつごう): Nối theo mặt nước
• 開削工法 (かいさくこうほう): Phương pháp đào mở',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 36);

commit;

-- Kiểm tra:
-- select question_number, category, correct_answer, image_url from public.questions
--  where exam_id = (select id from public.exams where year_label = 'R8-2') order by question_number;
