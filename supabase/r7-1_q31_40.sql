-- =====================================================================
-- Dekiru 2kyu — 令和7年度 前期 (Reiwa 7 - Kỳ trước) · R7-1 · No.31 ～ No.40
-- Nguồn: 2q-doboku-r7-zenki-mondai.pdf + 2q-doboku-r7-zenki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.31→2, No.32→2, No.33→4, No.34→2, No.35→3, No.36→1, No.37→4, No.38→1, No.39→2, No.40→4
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn. Không đụng đề khác.
-- INSERT: đề chỉ tạo nếu chưa có; câu chỉ thêm nếu (exam_id, question_number) chưa tồn tại.
-- Ảnh: — → cần upload (extract_figures.py --exam R7-1 --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select '令和7年度 前期 (Reiwa 7 - Kỳ trước)', 'R7-1', '2kyu', '1次', 66, 130, true, 3
where not exists (select 1 from public.exams where year_label = 'R7-1');

-- No.31
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 31, '専門土木',
  'グラブ<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về thi công nạo vét bằng gầu ngoạm (グラブ浚渫), mô tả nào PHÙ HỢP?',
  '[{"ja": "グラブ<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby><ruby>船<rt>せん</rt></ruby>は，<ruby>岸<rt>がん</rt></ruby><ruby>壁<rt>ぺき</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby><ruby>前<rt>ぜん</rt></ruby><ruby>面<rt>めん</rt></ruby>や<ruby>狭<rt>せま</rt></ruby>い<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>での<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby>には<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>できない。", "vi": "Tàu nạo vét gầu ngoạm không thể dùng để nạo vét phía trước các công trình như tường bến cảng hoặc ở những nơi chật hẹp."}, {"ja": "グラブ<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby><ruby>船<rt>せん</rt></ruby>は，ポンプ<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby><ruby>船<rt>せん</rt></ruby>に<ruby>比<rt>くら</rt></ruby>べて<ruby>底<rt>てい</rt></ruby><ruby>面<rt>めん</rt></ruby>を<ruby>平<rt>へい</rt></ruby><ruby>坦<rt>たん</rt></ruby>に<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げるのが<ruby>難<rt>むずか</rt></ruby>しい。", "vi": "So với tàu nạo vét hút bùn (ポンプ浚渫船), tàu nạo vét gầu ngoạm khó hoàn thiện mặt đáy cho bằng phẳng."}, {"ja": "<ruby>出<rt>で</rt></ruby><ruby>来<rt>き</rt></ruby><ruby>形<rt>がた</rt></ruby><ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby><ruby>測<rt>そく</rt></ruby><ruby>量<rt>りょう</rt></ruby>は<ruby>音<rt>おん</rt></ruby><ruby>響<rt>きょう</rt></ruby><ruby>測<rt>そく</rt></ruby><ruby>深<rt>しん</rt></ruby><ruby>機<rt>き</rt></ruby>によるが，グラブ<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby><ruby>船<rt>せん</rt></ruby>が<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>にいる<ruby>間<rt>あいだ</rt></ruby>に<ruby>行<rt>おこな</rt></ruby>ってはならない。", "vi": "Khảo sát nghiệm thu kích thước hoàn thành dùng máy đo sâu hồi âm, nhưng không được tiến hành trong lúc tàu nạo vét gầu ngoạm còn ở hiện trường."}, {"ja": "グラブ<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby>では，<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>した<ruby>面<rt>めん</rt></ruby><ruby>積<rt>せき</rt></ruby>を<ruby>一<rt>いっ</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>水<rt>すい</rt></ruby><ruby>深<rt>しん</rt></ruby>に<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げるために<ruby>余<rt>よ</rt></ruby><ruby>掘<rt>ぼり</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>ってはならない。", "vi": "Khi nạo vét gầu ngoạm, để hoàn thiện diện tích theo kế hoạch đến một độ sâu nhất định thì không được đào dư (余掘)."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả phù hợp.
(2) Đúng: gầu ngoạm đào từng gầu một nên đáy sau nạo vét lồi lõm, khó hoàn thiện phẳng hơn so với tàu hút bùn (hút liên tục bằng đầu cắt xoay).
(1) Sai: tàu gầu ngoạm thích hợp nạo vét trước tường bến (岸壁) và nơi chật hẹp, vì gầu được thả thẳng đứng, thao tác chính xác ở sát công trình.
(3) Sai: khảo sát nghiệm thu (出来形確認測量) bằng máy đo sâu hồi âm nên làm trong khi tàu nạo vét còn ở hiện trường, để nếu chỗ nào chưa đủ độ sâu thì nạo vét bổ sung ngay.
(4) Sai: vì mặt đáy lồi lõm, phải đào dư (余掘) một lượng nhất định để toàn bộ diện tích đạt độ sâu thiết kế.
Từ vựng:
• 浚渫 (しゅんせつ): Nạo vét
• 岸壁 (がんぺき): Tường bến cảng
• 出来形 (できがた): Kích thước/hình dạng hoàn thành
• 音響測深機 (おんきょうそくしんき): Máy đo sâu hồi âm
• 余掘 (よぼり): Đào dư',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 31);

-- No.32
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 32, '専門土木',
  '<ruby>鉄<rt>てつ</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>における<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công kết cấu tầng trên đường ray (軌道) trong công trình đường sắt, mô tả nào KHÔNG PHÙ HỢP?',
  '[{"ja": "バラスト<ruby>道<rt>どう</rt></ruby><ruby>床<rt>しょう</rt></ruby>は，<ruby>強<rt>きょう</rt></ruby><ruby>固<rt>こ</rt></ruby>で<ruby>耐<rt>たい</rt></ruby><ruby>摩<rt>ま</rt></ruby><ruby>耗<rt>もう</rt></ruby><ruby>性<rt>せい</rt></ruby>に<ruby>優<rt>すぐ</rt></ruby>れ，<ruby>単<rt>たん</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>容<rt>よう</rt></ruby><ruby>積<rt>せき</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>量<rt>りょう</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きい<ruby>砕<rt>さい</rt></ruby><ruby>石<rt>せき</rt></ruby>を<ruby>選<rt>せん</rt></ruby><ruby>定<rt>てい</rt></ruby>する。", "vi": "Lớp đá ba-lát (バラスト道床) chọn đá dăm cứng chắc, chịu mài mòn tốt và có khối lượng đơn vị thể tích lớn."}, {"ja": "バラスト<ruby>道<rt>どう</rt></ruby><ruby>床<rt>しょう</rt></ruby>は，<ruby>安<rt>あん</rt></ruby><ruby>価<rt>か</rt></ruby>で<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>・<ruby>保<rt>ほ</rt></ruby><ruby>守<rt>しゅ</rt></ruby>が<ruby>容<rt>よう</rt></ruby><ruby>易<rt>い</rt></ruby>であり，<ruby>定<rt>てい</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>的<rt>てき</rt></ruby>な<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby>の<ruby>修<rt>しゅう</rt></ruby><ruby>正<rt>せい</rt></ruby>・<ruby>修<rt>しゅう</rt></ruby><ruby>復<rt>ふく</rt></ruby>は<ruby>不<rt>ふ</rt></ruby><ruby>要<rt>よう</rt></ruby>である。", "vi": "Lớp đá ba-lát rẻ, dễ thi công và bảo dưỡng, không cần sửa chữa・khôi phục đường ray định kỳ."}, {"ja": "<ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby><ruby>表<rt>ひょう</rt></ruby><ruby>面<rt>めん</rt></ruby>には，<ruby>横<rt>おう</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>排<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>勾<rt>こう</rt></ruby><ruby>配<rt>ばい</rt></ruby>を<ruby>設<rt>もう</rt></ruby>け，<ruby>表<rt>ひょう</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>付<rt>ふ</rt></ruby><ruby>近<rt>きん</rt></ruby>の<ruby>玉<rt>たま</rt></ruby><ruby>石<rt>いし</rt></ruby>・<ruby>木<rt>もっ</rt></ruby><ruby>根<rt>こん</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>除<rt>じょ</rt></ruby><ruby>去<rt>きょ</rt></ruby>し<ruby>平<rt>へい</rt></ruby><ruby>滑<rt>かつ</rt></ruby>に<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げる。", "vi": "Mặt nền đường (路床) phải tạo dốc thoát nước ngang, loại bỏ đá cuội・rễ cây… gần bề mặt và hoàn thiện phẳng."}, {"ja": "マクラギは，<ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>を<ruby>支<rt>し</rt></ruby><ruby>持<rt>じ</rt></ruby>するのに<ruby>十<rt>じゅう</rt></ruby><ruby>分<rt>ぶん</rt></ruby>な<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>を<ruby>有<rt>ゆう</rt></ruby>し，<ruby>耐<rt>たい</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>年<rt>ねん</rt></ruby><ruby>数<rt>すう</rt></ruby>が<ruby>長<rt>なが</rt></ruby>いものを<ruby>選<rt>せん</rt></ruby><ruby>択<rt>たく</rt></ruby>する。", "vi": "Tà vẹt (マクラギ) chọn loại có cường độ đủ để chịu tải trọng đoàn tàu và có tuổi thọ dài."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: lớp đá ba-lát tuy rẻ, dễ thi công・bảo dưỡng nhưng đá bị lún, xô lệch, vỡ vụn dưới tải trọng tàu lặp lại, làm hình học đường ray biến dạng → BẮT BUỘC phải sửa chữa・chỉnh đường ray định kỳ (chèn đá, nâng chỉnh…).
(1) Đúng: đá ba-lát phải cứng, bền mài mòn, nặng (khối lượng đơn vị thể tích lớn) để giữ ổn định tà vẹt và phân bố tải.
(3) Đúng: mặt nền đường tạo dốc ngang để thoát nước, dọn sạch đá cuội・rễ cây rồi hoàn thiện phẳng.
(4) Đúng: tà vẹt phải đủ cường độ đỡ tải trọng tàu và bền lâu.
Từ vựng:
• 軌道 (きどう): Đường ray (kết cấu tầng trên)
• 道床 (どうしょう): Lớp đệm đường ray (ba-lát)
• 路床 (ろしょう): Nền đường
• 排水勾配 (はいすいこうばい): Độ dốc thoát nước
• 耐用年数 (たいようねんすう): Tuổi thọ sử dụng',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 32);

-- No.33
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 33, '専門土木',
  '<ruby>鉄<rt>てつ</rt></ruby><ruby>道<rt>どう</rt></ruby>（<ruby>在<rt>ざい</rt></ruby><ruby>来<rt>らい</rt></ruby><ruby>線<rt>せん</rt></ruby>）の<ruby>営<rt>えい</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>における<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về tổ chức đảm bảo an toàn khi thi công trong phạm vi tuyến đường sắt đang khai thác (tuyến thông thường 在来線), mô tả nào KHÔNG PHÙ HỢP?',
  '[{"ja": "<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>責<rt>せき</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>集<rt>しゅう</rt></ruby><ruby>団<rt>だん</rt></ruby>ごとに<ruby>専<rt>せん</rt></ruby><ruby>任<rt>にん</rt></ruby>の<ruby>者<rt>もの</rt></ruby>を<ruby>常<rt>じょう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>しなければならない。", "vi": "Người phụ trách tác nghiệp đường ray (軌道作業責任者) phải bố trí thường trực một người chuyên trách cho mỗi nhóm tác nghiệp."}, {"ja": "<ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby><ruby>見<rt>み</rt></ruby><ruby>張<rt>はり</rt></ruby><ruby>員<rt>いん</rt></ruby>が<ruby>見<rt>み</rt></ruby><ruby>通<rt>とお</rt></ruby>し<ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>できない<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は，<ruby>中<rt>ちゅう</rt></ruby><ruby>継<rt>けい</rt></ruby><ruby>見<rt>み</rt></ruby><ruby>張<rt>はり</rt></ruby><ruby>員<rt>いん</rt></ruby>を<ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>しなければならない。", "vi": "Khi người canh tàu (列車見張員) không đảm bảo được cự ly quan sát, phải bố trí người canh tàu trung gian (中継見張員)."}, {"ja": "<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>ごとに<ruby>専<rt>せん</rt></ruby><ruby>任<rt>にん</rt></ruby>の<ruby>者<rt>もの</rt></ruby>を<ruby>常<rt>じょう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>しなければならない。", "vi": "Người quản lý công trình (工事管理者) phải bố trí thường trực một người chuyên trách cho mỗi công trường."}, {"ja": "き<ruby>電<rt>でん</rt></ruby><ruby>停<rt>てい</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わない<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>でも，<ruby>停<rt>てい</rt></ruby><ruby>電<rt>でん</rt></ruby><ruby>責<rt>せき</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>を<ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>しなければならない。", "vi": "Ngay cả khi không thi công cắt điện đường dây tiếp xúc (き電停止), cũng phải bố trí người phụ trách cắt điện (停電責任者)."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: người phụ trách cắt điện (停電責任者) chỉ cần bố trí khi tiến hành công việc có cắt điện đường dây tiếp xúc (き電停止工事), để làm thủ tục xin cắt điện, xác nhận đã cắt, nối đất… Không cắt điện thì không cần bố trí.
(1) Đúng: theo quy định an toàn thi công trên tuyến đang khai thác, 軌道作業責任者 được bố trí chuyên trách, thường trực cho từng nhóm tác nghiệp.
(2) Đúng: khi tầm nhìn không đủ (đường cong, hầm…), phải bố trí thêm 中継見張員 để truyền tín hiệu tàu đến kịp thời.
(3) Đúng: 工事管理者 được bố trí chuyên trách, thường trực cho từng công trường.
Từ vựng:
• 営業線 (えいぎょうせん): Tuyến đường sắt đang khai thác
• 保安体制 (ほあんたいせい): Tổ chức đảm bảo an toàn
• 列車見張員 (れっしゃみはりいん): Người canh tàu
• き電停止 (きでんていし): Cắt điện đường dây cấp điện (tiếp xúc)
• 停電責任者 (ていでんせきにんしゃ): Người phụ trách cắt điện',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 33);

-- No.34
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 34, '専門土木',
  'シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công phương pháp khiên đào (シールド工法), mô tả nào KHÔNG PHÙ HỢP?',
  '[{"ja": "シールドは，フード<ruby>部<rt>ぶ</rt></ruby>，ガーダー<ruby>部<rt>ぶ</rt></ruby><ruby>及<rt>およ</rt></ruby>びテール<ruby>部<rt>ぶ</rt></ruby>からなり，それぞれ<ruby>役<rt>やく</rt></ruby><ruby>割<rt>わり</rt></ruby>を<ruby>持<rt>も</rt></ruby>つ。", "vi": "Máy khiên gồm phần mũi (フード部), phần dầm (ガーダー部) và phần đuôi (テール部), mỗi phần có vai trò riêng."}, {"ja": "シールドをフード<ruby>部<rt>ぶ</rt></ruby>にあるジャッキで<ruby>推<rt>すい</rt></ruby><ruby>進<rt>しん</rt></ruby>させ，テール<ruby>部<rt>ぶ</rt></ruby>でセグメントを<ruby>用<rt>もち</rt></ruby>いた<ruby>覆<rt>ふっ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Máy khiên được đẩy tiến bằng kích đặt ở phần mũi (フード部), và công tác vỏ hầm bằng các đốt vỏ (セグメント) được thực hiện ở phần đuôi."}, {"ja": "シールド<ruby>掘<rt>くっ</rt></ruby><ruby>進<rt>しん</rt></ruby><ruby>後<rt>ご</rt></ruby>の<ruby>地<rt>じ</rt></ruby><ruby>山<rt>やま</rt></ruby>の<ruby>緩<rt>ゆる</rt></ruby>みや<ruby>沈<rt>ちん</rt></ruby><ruby>下<rt>か</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するために，セグメント<ruby>外<rt>がい</rt></ruby><ruby>周<rt>しゅう</rt></ruby>にモルタル<ruby>等<rt>とう</rt></ruby>を<ruby>注<rt>ちゅう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>する。", "vi": "Để ngăn đất đá xung quanh bị nới lỏng và lún sau khi khiên đào qua, bơm vữa… vào phía ngoài chu vi các đốt vỏ."}, {"ja": "シールド<ruby>掘<rt>くっ</rt></ruby><ruby>進<rt>しん</rt></ruby><ruby>時<rt>じ</rt></ruby>には<ruby>土<rt>ど</rt></ruby><ruby>質<rt>しつ</rt></ruby>や<ruby>土<rt>ど</rt></ruby><ruby>被<rt>かぶ</rt></ruby>り<ruby>等<rt>とう</rt></ruby>の<ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>に<ruby>留<rt>りゅう</rt></ruby><ruby>意<rt>い</rt></ruby>し，<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>を<ruby>取<rt>と</rt></ruby>り<ruby>込<rt>こ</rt></ruby>み<ruby>過<rt>す</rt></ruby>ぎないようにする。", "vi": "Khi đào khiên phải chú ý sự thay đổi của loại đất, chiều dày lớp phủ…, không để lấy đất đào vào quá nhiều."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: kích đẩy (シールドジャッキ) được bố trí ở phần dầm (ガーダー部), tì vào các đốt vỏ đã lắp để đẩy máy tiến. Phần mũi (フード部) là nơi lắp đầu cắt để đào đất, giữ ổn định gương đào. Lắp đốt vỏ (覆工) làm ở phần đuôi (テール部) là đúng.
(1) Đúng: khiên gồm 3 phần フード部 (đào), ガーダー部 (đặt kích, thiết bị, chịu lực), テール部 (lắp đốt vỏ).
(3) Đúng: bơm vữa lấp khe sau đốt vỏ (裏込め注入) để lấp khoảng hở đuôi, chống nới lỏng và lún mặt đất.
(4) Đúng: lấy đất quá nhiều làm sụt gương đào, lún mặt đất → quản lý lượng đất đào theo điều kiện địa chất, chiều dày lớp phủ.
Từ vựng:
• シールド工法 (シールドこうほう): Phương pháp khiên đào
• セグメント: Đốt vỏ hầm (tấm lắp ghép)
• 覆工 (ふっこう): Vỏ hầm (công tác lót vỏ)
• 地山 (じやま): Đất đá tự nhiên xung quanh
• 土被り (どかぶり): Chiều dày lớp đất phủ',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 34);

-- No.35
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 35, '専門土木',
  '<ruby>上<rt>じょう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>道<rt>どう</rt></ruby>の<ruby>管<rt>かん</rt></ruby><ruby>布<rt>ふ</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về thi công lắp đặt ống cấp nước (上水道), mô tả nào PHÙ HỢP?',
  '[{"ja": "<ruby>管<rt>かん</rt></ruby>の<ruby>布<rt>ふ</rt></ruby><ruby>設<rt>せつ</rt></ruby>にあたっては，<ruby>受<rt>うけ</rt></ruby><ruby>口<rt>ぐち</rt></ruby>のある<ruby>管<rt>かん</rt></ruby>は<ruby>受<rt>うけ</rt></ruby><ruby>口<rt>ぐち</rt></ruby>を<ruby>低<rt>てい</rt></ruby><ruby>所<rt>しょ</rt></ruby>に<ruby>向<rt>む</rt></ruby>けて<ruby>配<rt>はい</rt></ruby><ruby>管<rt>かん</rt></ruby>する。", "vi": "Khi lắp đặt ống, ống có đầu loe (受口) thì quay đầu loe về phía thấp."}, {"ja": "ダクタイル<ruby>鋳<rt>ちゅう</rt></ruby><ruby>鉄<rt>てつ</rt></ruby><ruby>管<rt>かん</rt></ruby>は，<ruby>表<rt>ひょう</rt></ruby><ruby>示<rt>じ</rt></ruby><ruby>記<rt>き</rt></ruby><ruby>号<rt>ごう</rt></ruby>の<ruby>管<rt>かん</rt></ruby><ruby>径<rt>けい</rt></ruby>，<ruby>年<rt>ねん</rt></ruby><ruby>号<rt>ごう</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>号<rt>ごう</rt></ruby>を<ruby>下<rt>した</rt></ruby>に<ruby>向<rt>む</rt></ruby>けて<ruby>据<rt>す</rt></ruby>え<ruby>付<rt>つ</rt></ruby>ける。", "vi": "Ống gang dẻo (ダクタイル鋳鉄管) được đặt sao cho ký hiệu đường kính ống, ký hiệu năm sản xuất quay xuống dưới."}, {"ja": "<ruby>塩<rt>えん</rt></ruby><ruby>化<rt>か</rt></ruby>ビニル<ruby>管<rt>かん</rt></ruby>の<ruby>保<rt>ほ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>は，なるべく<ruby>風<rt>かぜ</rt></ruby><ruby>通<rt>とお</rt></ruby>しの<ruby>良<rt>よ</rt></ruby>い<ruby>直<rt>ちょく</rt></ruby><ruby>射<rt>しゃ</rt></ruby><ruby>日<rt>にっ</rt></ruby><ruby>光<rt>こう</rt></ruby>の<ruby>当<rt>あ</rt></ruby>たらない<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>とする。", "vi": "Nơi bảo quản ống PVC (塩化ビニル管) nên chọn chỗ thông gió tốt, không bị ánh nắng trực tiếp chiếu vào."}, {"ja": "<ruby>鋳<rt>ちゅう</rt></ruby><ruby>鉄<rt>てつ</rt></ruby><ruby>管<rt>かん</rt></ruby>の<ruby>切<rt>せつ</rt></ruby><ruby>断<rt>だん</rt></ruby>は，<ruby>直<rt>ちょく</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>異<rt>い</rt></ruby><ruby>形<rt>けい</rt></ruby><ruby>管<rt>かん</rt></ruby>ともに<ruby>切<rt>せつ</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>機<rt>き</rt></ruby>で<ruby>行<rt>おこな</rt></ruby>うことを<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby>とする。", "vi": "Việc cắt ống gang, tiêu chuẩn là cắt bằng máy cắt đối với cả ống thẳng và ống phụ kiện (ống định hình)."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả phù hợp.
(3) Đúng: ống PVC bị lão hoá, biến dạng do tia tử ngoại và nhiệt → bảo quản nơi thoáng gió, tránh nắng trực tiếp (che phủ), xa nguồn nhiệt.
(1) Sai: ống có đầu loe phải quay đầu loe về phía CAO (thường lắp từ thấp lên cao), giúp đặt ống và nối dễ, ổn định.
(2) Sai: ống gang dẻo đặt sao cho ký hiệu (đường kính, năm sản xuất…) quay LÊN trên để dễ kiểm tra.
(4) Sai: chỉ cắt ống thẳng bằng máy cắt; ống định hình (異形管) về nguyên tắc KHÔNG được cắt.
Từ vựng:
• 布設 (ふせつ): Lắp đặt (đường ống)
• 受口 (うけぐち): Đầu loe (đầu nối ống)
• ダクタイル鋳鉄管 (ダクタイルちゅうてつかん): Ống gang dẻo
• 塩化ビニル管 (えんかビニルかん): Ống nhựa PVC
• 異形管 (いけいかん): Ống phụ kiện (cút, tê…)',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 35);

-- No.36
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 36, '専門土木',
  '<ruby>下<rt>げ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>渠<rt>きょ</rt></ruby>の<ruby>更<rt>こう</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>のイ，ロの<ruby>説<rt>せつ</rt></ruby><ruby>明<rt>めい</rt></ruby>とその<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>名<rt>めい</rt></ruby>の<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。
イ　<ruby>既<rt>き</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>渠<rt>きょ</rt></ruby>より<ruby>小<rt>ちい</rt></ruby>さな<ruby>管<rt>かん</rt></ruby><ruby>径<rt>けい</rt></ruby>で<ruby>工<rt>こう</rt></ruby><ruby>場<rt>じょう</rt></ruby><ruby>製<rt>せい</rt></ruby><ruby>作<rt>さく</rt></ruby>された<ruby>二<rt>に</rt></ruby><ruby>次<rt>じ</rt></ruby><ruby>製<rt>せい</rt></ruby><ruby>品<rt>ひん</rt></ruby>を<ruby>牽<rt>けん</rt></ruby><ruby>引<rt>いん</rt></ruby><ruby>挿<rt>そう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>し，<ruby>間<rt>かん</rt></ruby><ruby>隙<rt>げき</rt></ruby>にモルタル<ruby>等<rt>とう</rt></ruby>の<ruby>充<rt>じゅう</rt></ruby><ruby>塡<rt>てん</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>注<rt>ちゅう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>することで<ruby>更<rt>こう</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>渠<rt>きょ</rt></ruby>を<ruby>構<rt>こう</rt></ruby><ruby>築<rt>ちく</rt></ruby>する。
ロ　<ruby>既<rt>き</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>渠<rt>きょ</rt></ruby><ruby>内<rt>ない</rt></ruby>に<ruby>表<rt>ひょう</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>材<rt>ざい</rt></ruby>となる<ruby>硬<rt>こう</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>塩<rt>えん</rt></ruby><ruby>化<rt>か</rt></ruby>ビニル<ruby>樹<rt>じゅ</rt></ruby><ruby>脂<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>等<rt>とう</rt></ruby>をかん<ruby>合<rt>ごう</rt></ruby>し，その<ruby>樹<rt>じゅ</rt></ruby><ruby>脂<rt>し</rt></ruby>パイプと<ruby>既<rt>き</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>渠<rt>きょ</rt></ruby>との<ruby>間<rt>かん</rt></ruby><ruby>隙<rt>げき</rt></ruby>にモルタル<ruby>等<rt>とう</rt></ruby>の<ruby>充<rt>じゅう</rt></ruby><ruby>塡<rt>てん</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>注<rt>ちゅう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>することで<ruby>更<rt>こう</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>渠<rt>きょ</rt></ruby>を<ruby>構<rt>こう</rt></ruby><ruby>築<rt>ちく</rt></ruby>する。',
  'Về phương pháp cải tạo (phục hồi) cống thoát nước thải (下水道管渠), tổ hợp giữa mô tả (イ), (ロ) dưới đây và tên phương pháp, tổ hợp nào PHÙ HỢP?
(イ) Kéo luồn vào trong cống cũ các ống đúc sẵn tại nhà máy có đường kính nhỏ hơn cống cũ, rồi bơm vật liệu lấp đầy như vữa… vào khe hở để tạo thành cống mới.
(ロ) Ghép khớp các tấm vật liệu nhựa PVC cứng… làm lớp bề mặt bên trong cống cũ, rồi bơm vật liệu lấp đầy như vữa… vào khe hở giữa ống nhựa đó và cống cũ để tạo thành cống mới.',
  '[{"ja": "イ：さや<ruby>管<rt>かん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　ロ：<ruby>製<rt>せい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "(イ) Phương pháp ống lồng (さや管工法)　(ロ) Phương pháp tạo ống tại chỗ (製管工法)"}, {"ja": "イ：<ruby>形<rt>けい</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　ロ：<ruby>製<rt>せい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "(イ) Phương pháp định hình (形成工法)　(ロ) Phương pháp tạo ống tại chỗ (製管工法)"}, {"ja": "イ：<ruby>製<rt>せい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　ロ：<ruby>形<rt>けい</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "(イ) Phương pháp tạo ống tại chỗ (製管工法)　(ロ) Phương pháp định hình (形成工法)"}, {"ja": "イ：さや<ruby>管<rt>かん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　ロ：<ruby>形<rt>けい</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "(イ) Phương pháp ống lồng (さや管工法)　(ロ) Phương pháp định hình (形成工法)"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp phù hợp.
(イ) = さや管工法 (phương pháp ống lồng): kéo/đẩy ống chế tạo sẵn (đường kính nhỏ hơn) vào trong cống cũ rồi bơm vữa lấp khe hở.
(ロ) = 製管工法 (phương pháp tạo ống tại chỗ): ghép các dải/tấm PVC cứng thành ống ngay trong cống cũ (かん合 = ghép khớp), rồi bơm vữa vào khe giữa ống nhựa và cống cũ.
形成工法 (phương pháp định hình) là đưa vật liệu ống mềm (nhựa nhiệt dẻo, ống tẩm nhựa nhiệt rắn…) vào cống cũ, dùng áp lực hơi・nước làm nở áp sát thành cống rồi cho cứng lại bằng nhiệt hoặc ánh sáng — không bơm vữa vào khe hở.
→ (2), (3), (4) có ít nhất một vế sai.
Từ vựng:
• 管渠 (かんきょ): Cống, đường ống thoát nước
• 更生工法 (こうせいこうほう): Phương pháp cải tạo (phục hồi) ống
• さや管工法 (さやかんこうほう): Phương pháp ống lồng
• 製管工法 (せいかんこうほう): Phương pháp tạo ống tại chỗ
• 充塡材 (じゅうてんざい): Vật liệu lấp đầy',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 36);

-- No.37
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 37, '法規',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>，<ruby>休<rt>きゅう</rt></ruby><ruby>憩<rt>けい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả về thời giờ làm việc, nghỉ giải lao, mô tả nào SAI theo Luật Tiêu chuẩn Lao động?',
  '[{"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>が 8 <ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>超<rt>こ</rt></ruby>える<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>においては<ruby>少<rt>すく</rt></ruby>なくとも 1 <ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>の<ruby>休<rt>きゅう</rt></ruby><ruby>憩<rt>けい</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>の<ruby>途<rt>と</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>に<ruby>与<rt>あた</rt></ruby>えなければならない。", "vi": "Khi thời giờ làm việc vượt quá 8 giờ, người sử dụng lao động phải cho nghỉ giải lao ít nhất 1 giờ vào giữa thời giờ làm việc."}, {"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>延<rt>えん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>し<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby>させた<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は，その<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>の<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby>について<ruby>割<rt>わり</rt></ruby><ruby>増<rt>まし</rt></ruby><ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby>を<ruby>支<rt>し</rt></ruby><ruby>払<rt>はら</rt></ruby>わなければならない。", "vi": "Khi người sử dụng lao động kéo dài thời giờ làm việc, phải trả lương làm thêm (割増賃金) cho phần thời gian lao động đó."}, {"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が，<ruby>通<rt>つう</rt></ruby><ruby>常<rt>じょう</rt></ruby><ruby>予<rt>よ</rt></ruby><ruby>見<rt>けん</rt></ruby>される<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>外<rt>がい</rt></ruby><ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby>の<ruby>範<rt>はん</rt></ruby><ruby>囲<rt>い</rt></ruby><ruby>内<rt>ない</rt></ruby>において<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby>させることができる<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として 1 <ruby>年<rt>ねん</rt></ruby>については 360 <ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>限<rt>げん</rt></ruby><ruby>度<rt>ど</rt></ruby>とする。", "vi": "Thời gian người sử dụng lao động được cho làm thêm trong phạm vi làm thêm giờ có thể dự kiến thông thường, về nguyên tắc giới hạn 360 giờ đối với 1 năm."}, {"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>災<rt>さい</rt></ruby><ruby>害<rt>がい</rt></ruby>その<ruby>他<rt>た</rt></ruby><ruby>避<rt>さ</rt></ruby>けることのできない<ruby>事<rt>じ</rt></ruby><ruby>由<rt>ゆう</rt></ruby>によって，<ruby>臨<rt>りん</rt></ruby><ruby>時<rt>じ</rt></ruby>の<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>がある<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>においては，<ruby>限<rt>げん</rt></ruby><ruby>度<rt>ど</rt></ruby>なく<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>延<rt>えん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>し，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby>させることができる。", "vi": "Khi có nhu cầu tạm thời do thiên tai hoặc lý do bất khả kháng khác, người sử dụng lao động được kéo dài thời giờ làm việc không giới hạn."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả SAI.
(4) Sai: theo Điều 33 khoản 1 Luật Tiêu chuẩn Lao động, khi có nhu cầu tạm thời do thiên tai… người sử dụng lao động phải được cơ quan hành chính (労働基準監督署長) cho phép (gấp thì báo cáo sau), và chỉ được kéo dài 「その必要の限度において」 (trong giới hạn cần thiết), không phải không giới hạn.
(1) Đúng: Điều 34 — làm quá 6 giờ thì nghỉ ít nhất 45 phút, quá 8 giờ thì nghỉ ít nhất 1 giờ, cho nghỉ giữa giờ làm.
(2) Đúng: Điều 37 — làm thêm giờ, ngày nghỉ, ban đêm phải trả lương tăng thêm (割増賃金).
(3) Đúng: Điều 36 khoản 4 — giới hạn làm thêm theo thoả thuận 36 (36協定) về nguyên tắc là 45 giờ/tháng, 360 giờ/năm.
Từ vựng:
• 休憩時間 (きゅうけいじかん): Thời gian nghỉ giải lao
• 割増賃金 (わりましちんぎん): Lương làm thêm (có phụ trội)
• 時間外労働 (じかんがいろうどう): Làm thêm giờ
• 限度 (げんど): Giới hạn
• 延長 (えんちょう): Kéo dài',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 37);

-- No.38
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 38, '法規',
  '<ruby>年<rt>ねん</rt></ruby><ruby>少<rt>しょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>，<ruby>女<rt>じょ</rt></ruby><ruby>性<rt>せい</rt></ruby>の<ruby>就<rt>しゅう</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả về việc sử dụng lao động vị thành niên và lao động nữ, mô tả nào SAI theo Luật Tiêu chuẩn Lao động?',
  '[{"ja": "<ruby>親<rt>しん</rt></ruby><ruby>権<rt>けん</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>後<rt>こう</rt></ruby><ruby>見<rt>けん</rt></ruby><ruby>人<rt>にん</rt></ruby>は，<ruby>未<rt>み</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>年<rt>ねん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>代<rt>かわ</rt></ruby>って<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby>を<ruby>締<rt>てい</rt></ruby><ruby>結<rt>けつ</rt></ruby>しなければならない。", "vi": "Cha mẹ (người có quyền nuôi dưỡng) hoặc người giám hộ phải ký kết hợp đồng lao động thay cho người chưa thành niên."}, {"ja": "<ruby>親<rt>しん</rt></ruby><ruby>権<rt>けん</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>後<rt>こう</rt></ruby><ruby>見<rt>けん</rt></ruby><ruby>人<rt>にん</rt></ruby>は，<ruby>未<rt>み</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>年<rt>ねん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby>を<ruby>代<rt>かわ</rt></ruby>って<ruby>受<rt>う</rt></ruby>け<ruby>取<rt>と</rt></ruby>ってはならない。", "vi": "Cha mẹ (người có quyền nuôi dưỡng) hoặc người giám hộ không được nhận tiền lương thay cho người chưa thành niên."}, {"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>満<rt>まん</rt></ruby> 18 <ruby>歳<rt>さい</rt></ruby>に<ruby>満<rt>み</rt></ruby>たない<ruby>者<rt>もの</rt></ruby>に，<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>な<ruby>部<rt>ぶ</rt></ruby><ruby>分<rt>ぶん</rt></ruby>の<ruby>掃<rt>そう</rt></ruby><ruby>除<rt>じ</rt></ruby>，<ruby>注<rt>ちゅう</rt></ruby><ruby>油<rt>ゆ</rt></ruby>，<ruby>検<rt>けん</rt></ruby><ruby>査<rt>さ</rt></ruby><ruby>若<rt>も</rt></ruby>しくは<ruby>修<rt>しゅう</rt></ruby><ruby>繕<rt>ぜん</rt></ruby>をさせる<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby>に<ruby>就<rt>つ</rt></ruby>かせてはならない。", "vi": "Người sử dụng lao động không được giao cho người chưa đủ 18 tuổi công việc vệ sinh, tra dầu, kiểm tra hoặc sửa chữa phần nguy hiểm của máy đang vận hành."}, {"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>満<rt>まん</rt></ruby> 18 <ruby>歳<rt>さい</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>女<rt>じょ</rt></ruby><ruby>性<rt>せい</rt></ruby>であっても，<ruby>坑<rt>こう</rt></ruby><ruby>内<rt>ない</rt></ruby>で<ruby>行<rt>おこな</rt></ruby>われる<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby>のうち<ruby>人<rt>じん</rt></ruby><ruby>力<rt>りょく</rt></ruby>により<ruby>行<rt>おこな</rt></ruby>われる<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>の<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby>に<ruby>就<rt>つ</rt></ruby>かせてはならない。", "vi": "Người sử dụng lao động không được giao cho lao động nữ, kể cả từ đủ 18 tuổi trở lên, công việc đào bằng sức người trong số các công việc làm trong hầm lò."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả SAI.
(1) Sai: Điều 58 khoản 1 Luật Tiêu chuẩn Lao động quy định cha mẹ hoặc người giám hộ KHÔNG ĐƯỢC ký kết hợp đồng lao động thay cho người chưa thành niên (người chưa thành niên tự ký, có sự đồng ý của người đại diện).
(2) Đúng: Điều 59 — người chưa thành niên tự nhận lương; cha mẹ・người giám hộ không được nhận thay.
(3) Đúng: Điều 62 và Quy tắc tiêu chuẩn lao động người vị thành niên (年少者労働基準規則 Điều 8) cấm người dưới 18 tuổi làm vệ sinh, tra dầu, kiểm tra, sửa chữa phần nguy hiểm của máy đang chạy.
(4) Đúng: Điều 64-2 và Quy tắc tiêu chuẩn lao động nữ (女性労働基準規則 Điều 1) cấm mọi lao động nữ từ 18 tuổi trở lên làm công việc đào bằng sức người, nổ mìn… trong hầm lò.
Từ vựng:
• 親権者 (しんけんしゃ): Người có quyền nuôi dưỡng (cha mẹ)
• 後見人 (こうけんにん): Người giám hộ
• 未成年者 (みせいねんしゃ): Người chưa thành niên
• 労働契約 (ろうどうけいやく): Hợp đồng lao động
• 坑内 (こうない): Trong hầm lò',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 38);

-- No.39
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 39, '法規',
  '<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>対<rt>たい</rt></ruby>して<ruby>特<rt>とく</rt></ruby><ruby>別<rt>べつ</rt></ruby>の<ruby>教<rt>きょう</rt></ruby><ruby>育<rt>いく</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>しないもの</strong>はどれか。',
  'Trong các công việc mà người sử dụng lao động phải tổ chức đào tạo đặc biệt (特別の教育) cho người lao động, công việc nào KHÔNG thuộc diện này theo Luật An toàn Vệ sinh Lao động?',
  '[{"ja": "つり<ruby>上<rt>あ</rt></ruby>げ<ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>が 1 t <ruby>未<rt>み</rt></ruby><ruby>満<rt>まん</rt></ruby>の<ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby>クレーンの<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby>の<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby>", "vi": "Công việc vận hành cần trục di động có tải trọng nâng dưới 1 t"}, {"ja": "<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>たて</rt></ruby>，<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby>", "vi": "Công việc lắp dựng, tháo dỡ hệ đà giáo chống cốp pha"}, {"ja": "アーク<ruby>溶<rt>よう</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby>", "vi": "Công việc hàn hồ quang"}, {"ja": "つり<ruby>上<rt>あ</rt></ruby>げ<ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>が 5 t <ruby>未<rt>み</rt></ruby><ruby>満<rt>まん</rt></ruby>のクレーンの<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby>の<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby>", "vi": "Công việc vận hành cần trục có tải trọng nâng dưới 5 t"}]'::jsonb,
  1,
  'Đáp án (2) là công việc KHÔNG thuộc diện đào tạo đặc biệt.
(2) Không thuộc: lắp dựng・tháo dỡ đà giáo chống cốp pha (型枠支保工) là công việc phải bố trí người chỉ huy tác nghiệp (作業主任者) được tuyển chọn từ người đã hoàn thành khoá đào tạo kỹ năng (技能講習) (Điều 14 Luật ATVSLĐ, Điều 6 khoản 14 Lệnh thi hành), không phải đối tượng 特別教育.
(1) Thuộc: vận hành cần trục di động tải trọng nâng dưới 1 t (Quy tắc ATVSLĐ 安衛則 Điều 36 khoản 16).
(3) Thuộc: hàn hồ quang (安衛則 Điều 36 khoản 3).
(4) Thuộc: vận hành cần trục (クレーン) tải trọng nâng dưới 5 t (安衛則 Điều 36 khoản 15).
Cơ sở: Điều 59 khoản 3 Luật ATVSLĐ — khi giao công việc nguy hiểm・có hại theo quy định, phải đào tạo đặc biệt.
Từ vựng:
• 特別の教育 (とくべつのきょういく): Đào tạo đặc biệt (an toàn)
• つり上げ荷重 (つりあげかじゅう): Tải trọng nâng
• 移動式クレーン (いどうしきクレーン): Cần trục di động
• 型枠支保工 (かたわくしほこう): Hệ đà giáo chống cốp pha
• アーク溶接 (アークようせつ): Hàn hồ quang',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 39);

-- No.40
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 40, '法規',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả về Luật Ngành Xây dựng (建設業法), mô tả nào SAI?',
  '[{"ja": "<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>における<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>従<rt>じゅう</rt></ruby><ruby>事<rt>じ</rt></ruby>する<ruby>者<rt>もの</rt></ruby>は，<ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>監<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby>がその<ruby>職<rt>しょく</rt></ruby><ruby>務<rt>む</rt></ruby>として<ruby>行<rt>おこな</rt></ruby>う<ruby>指<rt>し</rt></ruby><ruby>導<rt>どう</rt></ruby>に<ruby>従<rt>したが</rt></ruby>わなければならない。", "vi": "Người tham gia thi công công trình xây dựng tại công trường phải tuân theo chỉ đạo mà kỹ sư phụ trách chính (主任技術者) hoặc kỹ sư giám sát (監理技術者) đưa ra trong phạm vi nhiệm vụ."}, {"ja": "<ruby>元<rt>もと</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>はその<ruby>請<rt>う</rt></ruby>け<ruby>負<rt>お</rt></ruby>った<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>を<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>するために<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>な<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>の<ruby>細<rt>さい</rt></ruby><ruby>目<rt>もく</rt></ruby><ruby>等<rt>とう</rt></ruby>，<ruby>元<rt>もと</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>において<ruby>定<rt>さだ</rt></ruby>めるべき<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>を<ruby>定<rt>さだ</rt></ruby>めようとするときは，あらかじめ<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>の<ruby>意<rt>い</rt></ruby><ruby>見<rt>けん</rt></ruby>をきかなければならない。", "vi": "Khi nhà thầu chính định ra các hạng mục mà mình phải quyết định, như chi tiết tiến độ cần thiết để thi công công trình đã nhận thầu, phải hỏi ý kiến nhà thầu phụ trước."}, {"ja": "<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>から<ruby>直<rt>ちょく</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>を<ruby>請<rt>う</rt></ruby>け<ruby>負<rt>お</rt></ruby>った<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby>の<ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>代<rt>だい</rt></ruby><ruby>金<rt>きん</rt></ruby>の<ruby>額<rt>がく</rt></ruby>が<ruby>政<rt>せい</rt></ruby><ruby>令<rt>れい</rt></ruby>で<ruby>定<rt>さだ</rt></ruby>める<ruby>金<rt>きん</rt></ruby><ruby>額<rt>がく</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>になる<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>監<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby>を<ruby>置<rt>お</rt></ruby>かなければならない。", "vi": "Nhà thầu xây dựng đặc định nhận thầu trực tiếp từ chủ đầu tư, khi giá trị hợp đồng thầu phụ từ mức do Lệnh chính phủ quy định trở lên, phải bố trí kỹ sư giám sát (監理技術者)."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby>を<ruby>締<rt>てい</rt></ruby><ruby>結<rt>けつ</rt></ruby>するに<ruby>際<rt>さい</rt></ruby>して，<ruby>主<rt>おも</rt></ruby>な<ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>のみの<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby><ruby>費<rt>ひ</rt></ruby>，<ruby>労<rt>ろう</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>費<rt>ひ</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>内<rt>うち</rt></ruby><ruby>訳<rt>わけ</rt></ruby>により<ruby>見<rt>み</rt></ruby><ruby>積<rt>つも</rt></ruby>りを<ruby>行<rt>おこな</rt></ruby>うことができる。", "vi": "Khi ký kết hợp đồng nhận thầu, nhà thầu xây dựng có thể lập dự toán chỉ với bảng chi tiết chi phí vật liệu, nhân công… của các hạng mục công việc chính."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả SAI.
(4) Sai: Điều 20 khoản 1 Luật Ngành Xây dựng yêu cầu nhà thầu cố gắng lập dự toán ghi rõ chi tiết chi phí vật liệu, nhân công và chi phí khác cho TỪNG LOẠI công việc (工事の種別ごと), cùng số ngày cần cho từng công đoạn — không phải chỉ các hạng mục chính.
(1) Đúng: Điều 26-4 khoản 2 — người làm việc tại công trường phải tuân theo chỉ đạo của 主任技術者・監理技術者.
(2) Đúng: Điều 24-2 — nhà thầu chính phải nghe ý kiến nhà thầu phụ trước khi định chi tiết tiến độ, phương pháp thi công…
(3) Đúng: Điều 26 khoản 2 — nhà thầu đặc định nhận thầu trực tiếp, tổng giá trị thầu phụ từ mức theo Lệnh chính phủ trở lên (hiện là 5.000 vạn yên; công trình kiến trúc tổng hợp 8.000 vạn yên) phải bố trí 監理技術者.
Từ vựng:
• 主任技術者 (しゅにんぎじゅつしゃ): Kỹ sư phụ trách chính
• 監理技術者 (かんりぎじゅつしゃ): Kỹ sư giám sát
• 元請負人 (もとうけおいにん): Nhà thầu chính
• 下請負人 (したうけおいにん): Nhà thầu phụ
• 見積り (みつもり): Dự toán, báo giá',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 40);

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
