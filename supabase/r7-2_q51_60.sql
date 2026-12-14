-- =====================================================================
-- Dekiru 2kyu — 令和7年度 後期 (Reiwa 7 - Kỳ sau) · R7-2 · No.51 ～ No.60
-- Nguồn: 2q-doboku-r7-koki-mondai.pdf + 2q-doboku-r7-koki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.51→2, No.52→3, No.53→4, No.54→3, No.55→3, No.56→3, No.57→4, No.58→1, No.59→4, No.60→4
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

-- No.51
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 51, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>特<rt>とく</rt></ruby><ruby>徴<rt>ちょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về đặc điểm của máy xây dựng dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "フローティングクレーンは，<ruby>台<rt>だい</rt></ruby><ruby>船<rt>せん</rt></ruby><ruby>上<rt>じょう</rt></ruby>にクレーン<ruby>装<rt>そう</rt></ruby><ruby>置<rt>ち</rt></ruby>を<ruby>搭<rt>とう</rt></ruby><ruby>載<rt>さい</rt></ruby>したもので，<ruby>海<rt>かい</rt></ruby><ruby>上<rt>じょう</rt></ruby>での<ruby>橋<rt>きょう</rt></ruby><ruby>梁<rt>りょう</rt></ruby><ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>等<rt>とう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Cần trục nổi (floating crane) là loại lắp thiết bị cần trục trên sà lan, dùng để lắp dựng cầu… trên biển."}, {"ja": "アスファルトフィニッシャは，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>の<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>において，アスファルト<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Máy rải bê tông nhựa (asphalt finisher) được dùng trong công trình mặt đường để lu lèn hỗn hợp bê tông nhựa."}, {"ja": "ドリルジャンボは，さく<ruby>岩<rt>がん</rt></ruby><ruby>機<rt>き</rt></ruby>を<ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby><ruby>台<rt>だい</rt></ruby><ruby>車<rt>しゃ</rt></ruby>に<ruby>複<rt>ふく</rt></ruby><ruby>数<rt>すう</rt></ruby><ruby>搭<rt>とう</rt></ruby><ruby>載<rt>さい</rt></ruby>したもので，トンネルの<ruby>大<rt>だい</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>に<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>される。", "vi": "Drill jumbo là xe lắp nhiều máy khoan đá trên khung xe di động, dùng để đào hầm tiết diện lớn."}, {"ja": "トレーラは，<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>や<ruby>杭<rt>くい</rt></ruby><ruby>材<rt>ざい</rt></ruby>，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>など<ruby>質<rt>しつ</rt></ruby><ruby>量<rt>りょう</rt></ruby>の<ruby>大<rt>おお</rt></ruby>きな<ruby>荷<rt>に</rt></ruby><ruby>物<rt>もつ</rt></ruby>を<ruby>運<rt>はこ</rt></ruby>ぶのに<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>される<ruby>路<rt>ろ</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>で，セミトレーラとフルトレーラがある。", "vi": "Rơ-moóc (trailer) là máy vận chuyển trên đường dùng để chở hàng nặng như thép, cọc, máy xây dựng…; gồm loại sơ-mi rơ-moóc (semi trailer) và rơ-moóc toàn phần (full trailer)."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: máy rải bê tông nhựa dùng để rải và san phẳng (敷均し) hỗn hợp bê tông nhựa, tấm là (screed) chỉ đầm sơ bộ. Việc lu lèn (転圧) do xe lu bánh thép (ロードローラ) và xe lu bánh lốp (タイヤローラ) đảm nhận.
(1) Đúng: cần trục nổi gồm thiết bị cần trục đặt trên sà lan, dùng lắp dựng dầm cầu, công trình trên biển.
(3) Đúng: drill jumbo gắn nhiều cần khoan đá trên xe di động, dùng khoan lỗ nổ mìn khi đào hầm tiết diện lớn.
(4) Đúng: rơ-moóc chở vật nặng như thép, cọc, máy xây dựng; có sơ-mi rơ-moóc và rơ-moóc toàn phần.
Từ vựng:
• 台船 (だいせん): Sà lan
• 敷均し (しきならし): Rải san phẳng
• 転圧 (てんあつ): Lu lèn
• さく岩機 (さくがんき): Máy khoan đá
• 路上運搬機械 (ろじょううんぱんきかい): Máy vận chuyển trên đường',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 51);

-- No.52
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 52, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>のための<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về việc lập kế hoạch thi công cho công trình xây dựng dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>仮<rt>かり</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>は，<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>や<ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>に<ruby>応<rt>おう</rt></ruby>じて，<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>算<rt>さん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>い，<ruby>仮<rt>かり</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby>の<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>，<ruby>維<rt>い</rt></ruby><ruby>持<rt>じ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>，<ruby>撤<rt>てっ</rt></ruby><ruby>去<rt>きょ</rt></ruby>を<ruby>含<rt>ふく</rt></ruby>めた<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>を<ruby>立<rt>た</rt></ruby>てることが<ruby>主<rt>おも</rt></ruby>な<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>である。", "vi": "Kế hoạch công trình tạm có nội dung chính là tính toán kết cấu theo mục đích và thời gian sử dụng, lập kế hoạch bao gồm lắp đặt, bảo trì và tháo dỡ công trình tạm."}, {"ja": "<ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>は，<ruby>公<rt>こう</rt></ruby><ruby>害<rt>がい</rt></ruby><ruby>問<rt>もん</rt></ruby><ruby>題<rt>だい</rt></ruby>，<ruby>交<rt>こう</rt></ruby><ruby>通<rt>つう</rt></ruby><ruby>問<rt>もん</rt></ruby><ruby>題<rt>だい</rt></ruby>への<ruby>影<rt>えい</rt></ruby><ruby>響<rt>きょう</rt></ruby><ruby>等<rt>とう</rt></ruby>に<ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>を<ruby>立<rt>た</rt></ruby>てることが<ruby>主<rt>おも</rt></ruby>な<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>である。", "vi": "Kế hoạch bảo vệ môi trường có nội dung chính là đề ra biện pháp đối với vấn đề ô nhiễm, ảnh hưởng đến giao thông…"}, {"ja": "<ruby>調<rt>ちょう</rt></ruby><ruby>達<rt>たつ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>は，<ruby>労<rt>ろう</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>，<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>，<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>を<ruby>立<rt>た</rt></ruby>てることが<ruby>主<rt>おも</rt></ruby>な<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>である。", "vi": "Kế hoạch điều phối (調達計画) có nội dung chính là lập kế hoạch nhân công, kế hoạch an toàn vệ sinh, kế hoạch máy móc."}, {"ja": "<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>は，<ruby>要<rt>よう</rt></ruby><ruby>求<rt>きゅう</rt></ruby>する<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby>を<ruby>満<rt>まん</rt></ruby><ruby>足<rt>ぞく</rt></ruby>させるために<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>と</rt></ruby><ruby>書<rt>しょ</rt></ruby>に<ruby>基<rt>もと</rt></ruby>づく<ruby>規<rt>き</rt></ruby><ruby>格<rt>かく</rt></ruby><ruby>値<rt>ち</rt></ruby><ruby>内<rt>ない</rt></ruby>に<ruby>収<rt>おさ</rt></ruby>まるよう<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>することが<ruby>主<rt>おも</rt></ruby>な<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>である。", "vi": "Kế hoạch quản lý chất lượng có nội dung chính là lập kế hoạch sao cho chất lượng nằm trong trị số quy chuẩn dựa trên hồ sơ thiết kế, để thỏa mãn chất lượng yêu cầu."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả KHÔNG phù hợp.
(3) Sai: kế hoạch điều phối gồm kế hoạch nhân công (労務計画), kế hoạch máy móc (機械計画) và kế hoạch vật tư (資材計画). Kế hoạch an toàn vệ sinh (安全衛生計画) thuộc kế hoạch quản lý (管理計画).
(1) Đúng: kế hoạch công trình tạm cần tính toán kết cấu theo mục đích, thời gian sử dụng và bao quát cả lắp đặt, bảo trì, tháo dỡ.
(2) Đúng: kế hoạch bảo vệ môi trường đề ra biện pháp về ô nhiễm (tiếng ồn, rung, nước thải…) và ảnh hưởng giao thông.
(4) Đúng: kế hoạch quản lý chất lượng nhằm giữ chất lượng trong trị số quy chuẩn của hồ sơ thiết kế.
Từ vựng:
• 仮設備計画 (かせつびけいかく): Kế hoạch công trình tạm
• 調達計画 (ちょうたつけいかく): Kế hoạch điều phối (nhân công, máy, vật tư)
• 労務計画 (ろうむけいかく): Kế hoạch nhân công
• 安全衛生計画 (あんぜんえいせいけいかく): Kế hoạch an toàn vệ sinh
• 規格値 (きかくち): Trị số quy chuẩn',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 52);

-- No.53
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 53, '施工管理',
  '<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>帽<rt>ぼう</rt></ruby>の<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về việc sử dụng mũ bảo hộ dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>帽<rt>ぼう</rt></ruby>は，<ruby>見<rt>み</rt></ruby>やすい<ruby>箇<rt>か</rt></ruby><ruby>所<rt>しょ</rt></ruby>に<ruby>製<rt>せい</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>名<rt>めい</rt></ruby>，<ruby>製<rt>せい</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>年<rt>ねん</rt></ruby><ruby>月<rt>げつ</rt></ruby><ruby>等<rt>とう</rt></ruby>が<ruby>表<rt>ひょう</rt></ruby><ruby>示<rt>じ</rt></ruby>されているものを<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Sử dụng mũ bảo hộ có ghi tên nhà sản xuất, năm tháng sản xuất… ở vị trí dễ nhìn."}, {"ja": "<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>帽<rt>ぼう</rt></ruby>は，<ruby>勝<rt>かっ</rt></ruby><ruby>手<rt>て</rt></ruby>に<ruby>改<rt>かい</rt></ruby><ruby>造<rt>ぞう</rt></ruby>あるいは<ruby>加<rt>か</rt></ruby><ruby>工<rt>こう</rt></ruby>したり，<ruby>部<rt>ぶ</rt></ruby><ruby>品<rt>ひん</rt></ruby>を<ruby>取<rt>と</rt></ruby>り<ruby>除<rt>のぞ</rt></ruby>いてはならない。", "vi": "Không được tự ý cải tạo, gia công mũ bảo hộ hoặc tháo bỏ linh kiện."}, {"ja": "<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>帽<rt>ぼう</rt></ruby>は，ヘッドバンドを<ruby>正<rt>ただ</rt></ruby>しく<ruby>調<rt>ちょう</rt></ruby><ruby>整<rt>せい</rt></ruby>して<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>すると<ruby>共<rt>とも</rt></ruby>に，あごひもはきちんと<ruby>締<rt>し</rt></ruby>める。", "vi": "Khi sử dụng mũ bảo hộ phải điều chỉnh đúng băng đầu (headband) và cài chặt quai mũ."}, {"ja": "<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>帽<rt>ぼう</rt></ruby>は，<ruby>大<rt>おお</rt></ruby>きな<ruby>衝<rt>しょう</rt></ruby><ruby>撃<rt>げき</rt></ruby>を<ruby>受<rt>う</rt></ruby>けた<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>でも，<ruby>外<rt>がい</rt></ruby><ruby>観<rt>かん</rt></ruby>に<ruby>異<rt>い</rt></ruby><ruby>常<rt>じょう</rt></ruby>がなければ<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>できる。", "vi": "Mũ bảo hộ dù đã chịu va đập lớn, nếu bề ngoài không có gì bất thường thì vẫn sử dụng được."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: mũ bảo hộ đã chịu va đập lớn có thể bị hư hỏng bên trong (vỏ, lớp hấp thụ xung kích) dù bề ngoài không thấy bất thường, nên phải thay mới, không được tiếp tục sử dụng.
(1) Đúng: dùng mũ có ghi tên nhà sản xuất, năm tháng sản xuất… (mũ đạt chuẩn kiểm định).
(2) Đúng: tự ý cải tạo, gia công, tháo linh kiện làm giảm tính năng bảo vệ nên bị cấm.
(3) Đúng: phải chỉnh băng đầu vừa đầu và cài chặt quai để mũ không rơi khi bị va đập.
Từ vựng:
• 保護帽 (ほごぼう): Mũ bảo hộ
• 製造年月 (せいぞうねんげつ): Năm tháng sản xuất
• 改造 (かいぞう): Cải tạo
• あごひも: Quai mũ (dây cằm)
• 衝撃 (しょうげき): Va đập',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 53);

-- No.54
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 54, '施工管理',
  '<ruby>高<rt>たか</rt></ruby>さ5 m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>のコンクリート<ruby>造<rt>ぞう</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>伴<rt>ともな</rt></ruby>う<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するために<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>行<rt>おこな</rt></ruby>うべき<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả về những việc người sử dụng lao động phải thực hiện để phòng ngừa nguy hiểm khi phá dỡ công trình bê tông cao từ 5 m trở lên dưới đây, mô tả nào SAI theo Luật An toàn vệ sinh lao động?',
  '[{"ja": "<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>には，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>順<rt>じゅん</rt></ruby><ruby>序<rt>じょ</rt></ruby>，<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>能<rt>のう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>等<rt>とう</rt></ruby>が<ruby>記<rt>き</rt></ruby><ruby>載<rt>さい</rt></ruby>されていなければならない。", "vi": "Kế hoạch tác nghiệp phải ghi phương pháp và trình tự tác nghiệp, loại và năng lực của máy móc… sử dụng."}, {"ja": "<ruby>強<rt>きょう</rt></ruby><ruby>風<rt>ふう</rt></ruby>，<ruby>大<rt>おお</rt></ruby><ruby>雨<rt>あめ</rt></ruby><ruby>等<rt>とう</rt></ruby><ruby>悪<rt>あく</rt></ruby><ruby>天<rt>てん</rt></ruby><ruby>候<rt>こう</rt></ruby>のため，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>について<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>が<ruby>予<rt>よ</rt></ruby><ruby>想<rt>そう</rt></ruby>されるときは，<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>中<rt>ちゅう</rt></ruby><ruby>止<rt>し</rt></ruby>しなければならない。", "vi": "Khi dự báo có nguy hiểm cho việc thực hiện tác nghiệp do thời tiết xấu như gió mạnh, mưa lớn…, phải dừng tác nghiệp đó."}, {"ja": "<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いて<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，<ruby>物<rt>ぶっ</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>飛<rt>ひ</rt></ruby><ruby>来<rt>らい</rt></ruby><ruby>等<rt>とう</rt></ruby>により<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>が<ruby>生<rt>しょう</rt></ruby>ずるおそれのある<ruby>箇<rt>か</rt></ruby><ruby>所<rt>しょ</rt></ruby>に<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>外<rt>がい</rt></ruby>の<ruby>者<rt>もの</rt></ruby>を<ruby>立<rt>た</rt></ruby>ち<ruby>入<rt>い</rt></ruby>らせてはならない。", "vi": "Khi tác nghiệp bằng máy phá dỡ, không được cho người khác ngoài người phụ trách tác nghiệp (作業主任者) vào nơi có nguy cơ nguy hiểm do vật bay tới…"}, {"ja": "<ruby>外<rt>がい</rt></ruby><ruby>壁<rt>へき</rt></ruby>，<ruby>柱<rt>はしら</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>引<rt>ひき</rt></ruby><ruby>倒<rt>たお</rt></ruby>し<ruby>等<rt>とう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，<ruby>引<rt>ひき</rt></ruby><ruby>倒<rt>たお</rt></ruby>し<ruby>等<rt>とう</rt></ruby>について，<ruby>一<rt>いっ</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>合<rt>あい</rt></ruby><ruby>図<rt>ず</rt></ruby>を<ruby>定<rt>さだ</rt></ruby>め，<ruby>関<rt>かん</rt></ruby><ruby>係<rt>けい</rt></ruby><ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>周<rt>しゅう</rt></ruby><ruby>知<rt>ち</rt></ruby>させなければならない。", "vi": "Khi làm công việc kéo đổ… tường ngoài, cột…, phải định ra tín hiệu thống nhất cho việc kéo đổ và thông báo cho người lao động liên quan."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả SAI.
(3) Sai: theo Quy tắc An toàn vệ sinh lao động (第171条の6), khi tác nghiệp bằng máy phá dỡ, không được cho người lao động nào khác ngoài NGƯỜI VẬN HÀNH (運転者) vào nơi có nguy cơ nguy hiểm do vật bay tới… Ngay cả người phụ trách tác nghiệp cũng không được vào.
(1) Đúng: kế hoạch tác nghiệp phải ghi phương pháp, trình tự tác nghiệp, loại và năng lực máy móc sử dụng, biện pháp phòng ngừa nguy hiểm (第517条の14).
(2) Đúng: khi thời tiết xấu (gió mạnh, mưa lớn, tuyết lớn…) dự báo có nguy hiểm phải dừng tác nghiệp (第517条の15).
(4) Đúng: khi kéo đổ tường ngoài, cột… phải định tín hiệu thống nhất và thông báo cho người lao động liên quan (第517条の16).
Từ vựng:
• 解体 (かいたい): Phá dỡ
• 作業計画 (さぎょうけいかく): Kế hoạch tác nghiệp
• 悪天候 (あくてんこう): Thời tiết xấu
• 作業主任者 (さぎょうしゅにんしゃ): Người phụ trách tác nghiệp
• 引倒し (ひきたおし): Kéo đổ',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 54);

-- No.55
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 55, '施工管理',
  '<ruby>土<rt>ど</rt></ruby><ruby>木<rt>ぼく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>における「<ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>・<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>特<rt>とく</rt></ruby><ruby>性<rt>せい</rt></ruby>」と「<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>」に<ruby>関<rt>かん</rt></ruby>する<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
［<ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>・<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>特<rt>とく</rt></ruby><ruby>性<rt>せい</rt></ruby>］　…　［<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>］',
  'Trong các tổ hợp "Hạng mục công việc・Đặc tính chất lượng" và "Phương pháp kiểm tra" trong quản lý chất lượng công trình xây dựng dân dụng dưới đây, tổ hợp nào KHÔNG phù hợp?
[Hạng mục・Đặc tính chất lượng]　…　[Phương pháp kiểm tra]',
  '[{"ja": "<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>工<rt>こう</rt></ruby>・<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>の<ruby>最<rt>さい</rt></ruby><ruby>適<rt>てき</rt></ruby><ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>　…　<ruby>突<rt>つき</rt></ruby><ruby>固<rt>かた</rt></ruby>めによる<ruby>土<rt>つち</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>", "vi": "Lớp móng đường・Độ ẩm tối ưu của vật liệu móng　…　Thí nghiệm đầm chặt đất bằng chày đầm (Proctor)"}, {"ja": "アスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>工<rt>こう</rt></ruby>・アスファルト<ruby>合<rt>ごう</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby>　…　マーシャル<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>", "vi": "Mặt đường bê tông nhựa・Độ ổn định của hỗn hợp bê tông nhựa　…　Thí nghiệm độ ổn định Marshall"}, {"ja": "<ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby>・<ruby>支<rt>し</rt></ruby><ruby>持<rt>じ</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>値<rt>ち</rt></ruby>　…　RI <ruby>計<rt>けい</rt></ruby><ruby>器<rt>き</rt></ruby>による<ruby>土<rt>つち</rt></ruby>の<ruby>密<rt>みつ</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>", "vi": "Công tác đất・Trị số sức chịu tải　…　Thí nghiệm khối lượng riêng của đất bằng thiết bị RI"}, {"ja": "コンクリート<ruby>工<rt>こう</rt></ruby>・<ruby>骨<rt>こつ</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>粒<rt>りゅう</rt></ruby><ruby>度<rt>ど</rt></ruby>　…　ふるい<ruby>分<rt>わ</rt></ruby>け<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>", "vi": "Công tác bê tông・Thành phần hạt của cốt liệu　…　Thí nghiệm phân tích sàng"}]'::jsonb,
  2,
  'Đáp án (3) là tổ hợp KHÔNG phù hợp.
(3) Sai: thiết bị RI (đồng vị phóng xạ) đo khối lượng riêng và độ ẩm của đất tại hiện trường để quản lý độ chặt (締固め度), không đo sức chịu tải. Sức chịu tải của đất được kiểm tra bằng thí nghiệm bàn nén (平板載荷試験) hoặc thí nghiệm CBR.
(1) Đúng: độ ẩm tối ưu xác định bằng thí nghiệm đầm chặt đất bằng chày đầm.
(2) Đúng: độ ổn định của hỗn hợp bê tông nhựa xác định bằng thí nghiệm độ ổn định Marshall.
(4) Đúng: thành phần hạt của cốt liệu xác định bằng thí nghiệm phân tích sàng.
Từ vựng:
• 品質特性 (ひんしつとくせい): Đặc tính chất lượng
• 最適含水比 (さいてきがんすいひ): Độ ẩm tối ưu
• 支持力 (しじりょく): Sức chịu tải
• 平板載荷試験 (へいばんさいかしけん): Thí nghiệm bàn nén
• ふるい分け試験 (ふるいわけしけん): Thí nghiệm phân tích sàng',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 55);

-- No.56
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 56, '施工管理',
  'レディーミクストコンクリート（JIS A 5308）の<ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thí nghiệm cường độ chịu nén của bê tông trộn sẵn (JIS A 5308) dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に<ruby>材<rt>ざい</rt></ruby><ruby>齢<rt>れい</rt></ruby>28 <ruby>日<rt>にち</rt></ruby>で<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Thí nghiệm cường độ chịu nén thông thường tiến hành ở tuổi 28 ngày."}, {"ja": "1<ruby>回<rt>かい</rt></ruby>の<ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>は，<ruby>呼<rt>よ</rt></ruby>び<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>の<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>値<rt>ち</rt></ruby>の85％<ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>である。", "vi": "Kết quả của 1 lần thí nghiệm cường độ chịu nén phải từ 85% trở lên so với trị số cường độ danh định (呼び強度)."}, {"ja": "5<ruby>回<rt>かい</rt></ruby>の<ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>の<ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>値<rt>ち</rt></ruby>は，<ruby>呼<rt>よ</rt></ruby>び<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>の<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>値<rt>ち</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>である。", "vi": "Giá trị trung bình kết quả của 5 lần thí nghiệm cường độ chịu nén phải từ trị số cường độ danh định trở lên."}, {"ja": "スランプと<ruby>空<rt>くう</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>量<rt>りょう</rt></ruby>が<ruby>許<rt>きょ</rt></ruby><ruby>容<rt>よう</rt></ruby><ruby>値<rt>ち</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>内<rt>ない</rt></ruby>であっても，<ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>は<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>する。", "vi": "Dù độ sụt và hàm lượng khí nằm trong trị số cho phép vẫn phải tiến hành thí nghiệm cường độ chịu nén."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả KHÔNG phù hợp.
(3) Sai: theo JIS A 5308, giá trị trung bình kết quả của 3 lần thí nghiệm (không phải 5 lần) phải từ trị số cường độ danh định trở lên.
(1) Đúng: thí nghiệm cường độ chịu nén thông thường làm ở tuổi 28 ngày (nếu không có chỉ định khác).
(2) Đúng: kết quả 1 lần thí nghiệm phải ≥ 85% trị số cường độ danh định.
(4) Đúng: độ sụt, hàm lượng khí và cường độ là các hạng mục kiểm tra độc lập; đạt độ sụt, khí vẫn phải thí nghiệm cường độ.
Từ vựng:
• 圧縮強度 (あっしゅくきょうど): Cường độ chịu nén
• 材齢 (ざいれい): Tuổi (bê tông)
• 呼び強度 (よびきょうど): Cường độ danh định
• 平均値 (へいきんち): Giá trị trung bình
• 空気量 (くうきりょう): Hàm lượng khí',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 56);

-- No.57
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 57, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>における<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>や<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về tiếng ồn và rung động trong công trình xây dựng dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>板<rt>ばん</rt></ruby>やバケット<ruby>等<rt>とう</rt></ruby>は，できるだけ<ruby>土<rt>つち</rt></ruby>のふるい<ruby>落<rt>お</rt></ruby>としの<ruby>操<rt>そう</rt></ruby><ruby>作<rt>さ</rt></ruby>を<ruby>避<rt>さ</rt></ruby>ける。", "vi": "Với lưỡi ủi, gầu… của máy xây dựng, cố gắng tránh thao tác rũ đất."}, {"ja": "<ruby>車<rt>しゃ</rt></ruby><ruby>輪<rt>りん</rt></ruby><ruby>式<rt>しき</rt></ruby>（ホイール<ruby>式<rt>しき</rt></ruby>）の<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>は，<ruby>履<rt>り</rt></ruby><ruby>帯<rt>たい</rt></ruby><ruby>式<rt>しき</rt></ruby>（クローラ<ruby>式<rt>しき</rt></ruby>）の<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>に<ruby>比<rt>くら</rt></ruby>べて，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>や<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>レベルが<ruby>小<rt>ちい</rt></ruby>さい。", "vi": "Máy xây dựng kiểu bánh lốp (wheel) nhìn chung có mức ồn và rung nhỏ hơn máy kiểu bánh xích (crawler)."}, {"ja": "<ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>選<rt>せん</rt></ruby><ruby>定<rt>てい</rt></ruby>では，<ruby>足<rt>あし</rt></ruby><ruby>回<rt>まわ</rt></ruby>りの<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>で<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>の<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>量<rt>りょう</rt></ruby>が<ruby>異<rt>こと</rt></ruby>なるので，<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>と<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>との<ruby>相<rt>そう</rt></ruby><ruby>互<rt>ご</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>用<rt>よう</rt></ruby>による<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>の<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>量<rt>りょう</rt></ruby>が<ruby>低<rt>ひく</rt></ruby>い<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>を<ruby>選<rt>せん</rt></ruby><ruby>定<rt>てい</rt></ruby>する。", "vi": "Khi chọn máy làm đất, vì lượng rung phát sinh khác nhau tùy cấu tạo phần di chuyển, nên chọn cấu tạo có lượng rung phát sinh do tương tác giữa máy và nền đất thấp."}, {"ja": "<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>土<rt>ど</rt></ruby>をバックホウ<ruby>等<rt>とう</rt></ruby>でトラック<ruby>等<rt>とう</rt></ruby>に<ruby>積<rt>つ</rt></ruby>み<ruby>込<rt>こ</rt></ruby>む<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>高<rt>だか</rt></ruby>を<ruby>高<rt>たか</rt></ruby>くしてスムースに<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Khi xúc đất đào bằng máy đào gầu nghịch (backhoe)… chất lên xe tải…, nâng cao độ cao thả đất để làm việc trơn tru."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: khi chất đất lên xe tải phải hạ thấp độ cao thả đất (落下高を低く) và thao tác nhẹ nhàng, để giảm tiếng ồn và rung khi đất rơi vào thùng xe.
(1) Đúng: thao tác rũ đất bám ở lưỡi ủi, gầu gây ồn và rung lớn nên cần tránh.
(2) Đúng: máy bánh lốp nhìn chung ít ồn và rung hơn máy bánh xích.
(3) Đúng: chọn cấu tạo phần di chuyển có lượng rung phát sinh thấp.
Từ vựng:
• 騒音 (そうおん): Tiếng ồn
• 振動 (しんどう): Rung động
• 履帯式 (りたいしき): Kiểu bánh xích
• 車輪式 (しゃりんしき): Kiểu bánh lốp
• 落下高 (らっかだか): Độ cao rơi (thả)',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 57);

-- No.58
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 58, '施工管理',
  '「<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>に<ruby>係<rt>かか</rt></ruby>る<ruby>資<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>再<rt>さい</rt></ruby><ruby>資<rt>し</rt></ruby><ruby>源<rt>げん</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>等<rt>とう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>法<rt>ほう</rt></ruby><ruby>律<rt>りつ</rt></ruby>」（<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby>リサイクル<ruby>法<rt>ほう</rt></ruby>）に<ruby>定<rt>さだ</rt></ruby>められている<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>資<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>しないもの</strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Vật liệu nào dưới đây KHÔNG THUỘC "vật liệu xây dựng đặc định" được quy định trong "Luật về tái chế tài nguyên… đối với vật liệu dùng trong công trình xây dựng" (Luật Tái chế xây dựng)?',
  '[{"ja": "<ruby>金<rt>きん</rt></ruby><ruby>属<rt>ぞく</rt></ruby>くず", "vi": "Kim loại phế liệu"}, {"ja": "<ruby>木<rt>もく</rt></ruby><ruby>材<rt>ざい</rt></ruby>", "vi": "Gỗ"}, {"ja": "コンクリート", "vi": "Bê tông"}, {"ja": "アスファルト・コンクリート", "vi": "Bê tông nhựa (asphalt concrete)"}]'::jsonb,
  0,
  'Đáp án (1) là vật liệu KHÔNG thuộc vật liệu xây dựng đặc định.
(1) Không thuộc: kim loại phế liệu không phải vật liệu xây dựng đặc định. Vật liệu xây dựng đặc định theo Luật Tái chế xây dựng (Lệnh thi hành Điều 1) gồm 4 loại: bê tông; vật liệu gồm bê tông và sắt; gỗ; bê tông nhựa.
(2) Thuộc: gỗ là vật liệu xây dựng đặc định.
(3) Thuộc: bê tông là vật liệu xây dựng đặc định.
(4) Thuộc: bê tông nhựa là vật liệu xây dựng đặc định.
Từ vựng:
• 特定建設資材 (とくていけんせつしざい): Vật liệu xây dựng đặc định
• 再資源化 (さいしげんか): Tái chế thành tài nguyên
• 金属くず (きんぞくくず): Kim loại phế liệu
• 木材 (もくざい): Gỗ
• 建設リサイクル法 (けんせつリサイクルほう): Luật Tái chế xây dựng',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 58);

-- No.59
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 59, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ〜ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
・<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby>に<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>なコーン<ruby>指<rt>し</rt></ruby><ruby>数<rt>すう</rt></ruby>は，［イ］より［ロ］の<ruby>方<rt>ほう</rt></ruby>が<ruby>小<rt>ちい</rt></ruby>さく，［イ］より［ハ］の<ruby>方<rt>ほう</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きい。
・［ニ］では，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby>に<ruby>伴<rt>ともな</rt></ruby>うこね<ruby>返<rt>かえ</rt></ruby>しにより<ruby>土<rt>つち</rt></ruby>の<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>が<ruby>著<rt>いちじる</rt></ruby>しく<ruby>低<rt>てい</rt></ruby><ruby>下<rt>か</rt></ruby>し，<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby><ruby>不<rt>ふ</rt></ruby><ruby>能<rt>のう</rt></ruby>になることもある。',
  'Tổ hợp từ ngữ điền vào các ô trống (イ)～(ニ) trong đoạn văn về sự di chuyển của máy xây dựng dưới đây, tổ hợp nào phù hợp?
・Chỉ số cone (コーン指数) cần thiết để máy xây dựng di chuyển: [ロ] nhỏ hơn [イ], và [ハ] lớn hơn [イ].
・Ở [ニ], do đất bị nhào trộn (こね返し) khi máy di chuyển, cường độ của đất giảm mạnh, có khi máy không thể di chuyển được.',
  '[{"ja": "イ：<ruby>湿<rt>しっ</rt></ruby><ruby>地<rt>ち</rt></ruby>ブルドーザ　ロ：<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>ブルドーザ　ハ：ダンプトラック　ニ：<ruby>粘<rt>ねん</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>土<rt>ど</rt></ruby>", "vi": "(イ) Máy ủi đầm lầy　(ロ) Máy ủi thường　(ハ) Xe ben　(ニ) Đất dính"}, {"ja": "イ：ダンプトラック　ロ：<ruby>湿<rt>しっ</rt></ruby><ruby>地<rt>ち</rt></ruby>ブルドーザ　ハ：<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>ブルドーザ　ニ：<ruby>砂<rt>さ</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>土<rt>ど</rt></ruby>", "vi": "(イ) Xe ben　(ロ) Máy ủi đầm lầy　(ハ) Máy ủi thường　(ニ) Đất cát"}, {"ja": "イ：<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>ブルドーザ　ロ：ダンプトラック　ハ：<ruby>湿<rt>しっ</rt></ruby><ruby>地<rt>ち</rt></ruby>ブルドーザ　ニ：<ruby>砂<rt>さ</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>土<rt>ど</rt></ruby>", "vi": "(イ) Máy ủi thường　(ロ) Xe ben　(ハ) Máy ủi đầm lầy　(ニ) Đất cát"}, {"ja": "イ：<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>ブルドーザ　ロ：<ruby>湿<rt>しっ</rt></ruby><ruby>地<rt>ち</rt></ruby>ブルドーザ　ハ：ダンプトラック　ニ：<ruby>粘<rt>ねん</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>土<rt>ど</rt></ruby>", "vi": "(イ) Máy ủi thường　(ロ) Máy ủi đầm lầy　(ハ) Xe ben　(ニ) Đất dính"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp phù hợp.
・Chỉ số cone cần thiết để di chuyển (trafficability) tăng dần theo thứ tự: máy ủi đầm lầy (khoảng 200 kN/m² trở lên) < máy ủi thường (khoảng 500) < xe ben (khoảng 1.200). Lấy (イ) = máy ủi thường thì (ロ) nhỏ hơn = máy ủi đầm lầy, (ハ) lớn hơn = xe ben.
・Ở đất dính (粘性土), máy chạy qua lại làm đất bị nhào trộn, cường độ giảm mạnh, có khi máy không đi được → (ニ) = đất dính.
(1) Sai: (イ) máy ủi đầm lầy có chỉ số cone nhỏ nhất, không thể có (ロ) nhỏ hơn nó.
(2) Sai: (イ) xe ben có chỉ số cone lớn nhất, không thể có (ハ) lớn hơn; đất cát không bị giảm cường độ mạnh do nhào trộn.
(3) Sai: xe ben lớn hơn (không nhỏ hơn) máy ủi thường; (ニ) là đất dính.
Từ vựng:
• コーン指数 (コーンしすう): Chỉ số cone (đánh giá khả năng di chuyển)
• 湿地ブルドーザ (しっちブルドーザ): Máy ủi đầm lầy
• こね返し (こねかえし): Nhào trộn (đất)
• 粘性土 (ねんせいど): Đất dính
• 砂質土 (さしつど): Đất cát',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 59);

-- No.60
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 60, '施工管理',
  '<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ〜ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
・［イ］は，<ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby><ruby>条<rt>じょう</rt></ruby><ruby>件<rt>けん</rt></ruby>・<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>と</rt></ruby><ruby>書<rt>しょ</rt></ruby>の<ruby>検<rt>けん</rt></ruby><ruby>討<rt>とう</rt></ruby>，<ruby>現<rt>げん</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby>が<ruby>主<rt>おも</rt></ruby>な<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>である。
・［ロ］は，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>，<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>が<ruby>主<rt>おも</rt></ruby>な<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>である。
・［ハ］は，<ruby>直<rt>ちょく</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>仮<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>，<ruby>間<rt>かん</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>仮<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>が<ruby>主<rt>おも</rt></ruby>な<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>である。
・［ニ］は，<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>，<ruby>実<rt>じっ</rt></ruby><ruby>行<rt>こう</rt></ruby><ruby>予<rt>よ</rt></ruby><ruby>算<rt>さん</rt></ruby>が<ruby>主<rt>おも</rt></ruby>な<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>である。',
  'Tổ hợp từ ngữ điền vào các ô trống (イ)～(ニ) trong đoạn văn về việc lập kế hoạch thi công dưới đây, tổ hợp nào phù hợp?
・[イ] có nội dung chính là xem xét điều kiện hợp đồng, hồ sơ thiết kế và khảo sát hiện trường.
・[ロ] có nội dung chính là kế hoạch tác nghiệp, kế hoạch tiến độ.
・[ハ] có nội dung chính là kế hoạch công trình tạm trực tiếp, công trình tạm gián tiếp.
・[ニ] có nội dung chính là kế hoạch an toàn vệ sinh, dự toán thực hiện.',
  '[{"ja": "イ：<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>　ロ：<ruby>調<rt>ちょう</rt></ruby><ruby>達<rt>たつ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>　ハ：<ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>　ニ：<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>", "vi": "(イ) Kế hoạch kỹ thuật thi công　(ロ) Kế hoạch điều phối　(ハ) Kế hoạch bảo vệ môi trường　(ニ) Kế hoạch tiến độ"}, {"ja": "イ：<ruby>事<rt>じ</rt></ruby><ruby>前<rt>ぜん</rt></ruby><ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby>　ロ：<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>　ハ：<ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>　ニ：<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>", "vi": "(イ) Khảo sát trước　(ロ) Kế hoạch kỹ thuật thi công　(ハ) Kế hoạch bảo vệ môi trường　(ニ) Kế hoạch quản lý"}, {"ja": "イ：<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>　ロ：<ruby>調<rt>ちょう</rt></ruby><ruby>達<rt>たつ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>　ハ：<ruby>仮<rt>かり</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>　ニ：<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>", "vi": "(イ) Kế hoạch kỹ thuật thi công　(ロ) Kế hoạch điều phối　(ハ) Kế hoạch công trình tạm　(ニ) Kế hoạch tiến độ"}, {"ja": "イ：<ruby>事<rt>じ</rt></ruby><ruby>前<rt>ぜん</rt></ruby><ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby>　ロ：<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>　ハ：<ruby>仮<rt>かり</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>　ニ：<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>", "vi": "(イ) Khảo sát trước　(ロ) Kế hoạch kỹ thuật thi công　(ハ) Kế hoạch công trình tạm　(ニ) Kế hoạch quản lý"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp phù hợp.
・(イ) Khảo sát trước (事前調査): xem xét điều kiện hợp đồng, hồ sơ thiết kế, khảo sát hiện trường.
・(ロ) Kế hoạch kỹ thuật thi công (施工技術計画): kế hoạch tác nghiệp, kế hoạch tiến độ.
・(ハ) Kế hoạch công trình tạm (仮設備計画): công trình tạm trực tiếp (đường công vụ, giàn giáo…) và gián tiếp (văn phòng, nhà kho…).
・(ニ) Kế hoạch quản lý (管理計画): kế hoạch an toàn vệ sinh, chất lượng, môi trường, dự toán thực hiện…
(1) Sai: (イ) không phải kế hoạch kỹ thuật thi công; kế hoạch điều phối là nhân công, máy, vật tư; công trình tạm không thuộc bảo vệ môi trường; kế hoạch tiến độ không gồm an toàn vệ sinh, dự toán.
(2) Sai: (ハ) công trình tạm trực tiếp/gián tiếp thuộc kế hoạch công trình tạm, không phải bảo vệ môi trường.
(3) Sai: (イ), (ロ), (ニ) đều không đúng.
Từ vựng:
• 事前調査 (じぜんちょうさ): Khảo sát trước
• 施工技術計画 (せこうぎじゅつけいかく): Kế hoạch kỹ thuật thi công
• 直接仮設工事 (ちょくせつかせつこうじ): Công trình tạm trực tiếp
• 間接仮設工事 (かんせつかせつこうじ): Công trình tạm gián tiếp
• 実行予算 (じっこうよさん): Dự toán thực hiện',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 60);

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
