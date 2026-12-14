-- =====================================================================
-- Dekiru 2kyu — 令和7年度 前期 (Reiwa 7 - Kỳ trước) · R7-1 · No.21 ～ No.30
-- Nguồn: 2q-doboku-r7-zenki-mondai.pdf + 2q-doboku-r7-zenki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.21→2, No.22→1, No.23→3, No.24→1, No.25→4, No.26→2, No.27→4, No.28→3, No.29→4, No.30→1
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

-- No.21
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 21, '専門土木',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công kè bảo vệ bờ sông (河川護岸), mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>法<rt>のり</rt></ruby><ruby>覆<rt>おおい</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>性<rt>せい</rt></ruby>の<ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>の<ruby>観<rt>かん</rt></ruby><ruby>点<rt>てん</rt></ruby>から，<ruby>同<rt>どう</rt></ruby><ruby>一<rt>いつ</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby><ruby>同<rt>どう</rt></ruby><ruby>一<rt>いつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>による<ruby>一<rt>いっ</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>とすることが<ruby>望<rt>のぞ</rt></ruby>ましい。", "vi": "Lớp phủ mái (法覆工), xét về đảm bảo an toàn, nên làm thành kết cấu liền khối bằng cùng một loại vật liệu, cùng một phương pháp thi công."}, {"ja": "コンクリート<ruby>法<rt>のり</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>法<rt>のり</rt></ruby><ruby>勾<rt>こう</rt></ruby><ruby>配<rt>ばい</rt></ruby>の<ruby>緩<rt>ゆる</rt></ruby>やかな<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>では，<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>が<ruby>難<rt>むずか</rt></ruby>しい。", "vi": "Khung bê tông mái dốc (コンクリート法枠工) khó thi công ở những nơi mái dốc thoải."}, {"ja": "<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>法<rt>のり</rt></ruby><ruby>覆<rt>おおい</rt></ruby><ruby>工<rt>こう</rt></ruby>を<ruby>支<rt>ささ</rt></ruby>える<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>であり，<ruby>洗<rt>せん</rt></ruby><ruby>掘<rt>くつ</rt></ruby>に<ruby>対<rt>たい</rt></ruby>する<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>や<ruby>裏<rt>うら</rt></ruby><ruby>込<rt>ご</rt></ruby>め<ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>の<ruby>流<rt>りゅう</rt></ruby><ruby>出<rt>しゅつ</rt></ruby>を<ruby>防<rt>ふせ</rt></ruby>ぐために<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する。", "vi": "Móng kè (基礎工) là phần đỡ lớp phủ mái, được thi công để bảo vệ chống xói và ngăn đất cát đắp phía sau bị cuốn trôi ra ngoài."}, {"ja": "<ruby>根<rt>ね</rt></ruby><ruby>固<rt>がため</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>河<rt>か</rt></ruby><ruby>床<rt>しょう</rt></ruby>の<ruby>洗<rt>せん</rt></ruby><ruby>掘<rt>くつ</rt></ruby>を<ruby>防<rt>ふせ</rt></ruby>ぎ，<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>法<rt>のり</rt></ruby><ruby>覆<rt>おおい</rt></ruby><ruby>工<rt>こう</rt></ruby>を<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>するために<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する。", "vi": "Kết cấu giữ chân kè (根固工) được thi công để chống xói lòng sông, bảo vệ móng kè và lớp phủ mái."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: khung bê tông mái dốc (コンクリート法枠工) thích hợp cho mái dốc thoải; ngược lại, nơi mái dốc GẮT (急な場所) mới khó thi công (khó lắp ván khuôn, đổ bê tông khung). Câu đề đảo ngược "thoải" và "gắt".
(1) Đúng: lớp phủ mái nên làm liền khối bằng cùng vật liệu, cùng phương pháp; chỗ đổi vật liệu/phương pháp là điểm yếu dễ bị phá hoại khi lũ.
(3) Đúng: móng kè đỡ lớp phủ mái, bảo vệ chân kè khỏi xói và ngăn đất đắp sau lưng kè bị rửa trôi.
(4) Đúng: kết cấu giữ chân kè đặt trước móng kè, chống xói lòng sông, bảo vệ móng và lớp phủ mái.
Từ vựng:
• 護岸 (ごがん): Kè bảo vệ bờ
• 法覆工 (のりおおいこう): Lớp phủ mái (kè)
• 法枠工 (のりわくこう): Khung bảo vệ mái dốc
• 根固工 (ねがためこう): Kết cấu giữ chân kè
• 洗掘 (せんくつ): Xói lở (xói cục bộ)',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 21);

-- No.22
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 22, '専門土木',
  '<ruby>砂<rt>さ</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về đập ngăn bùn cát (砂防堰堤), mô tả nào phù hợp?',
  '[{"ja": "<ruby>砂<rt>さ</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby>は，<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>面<rt>めん</rt></ruby>から<ruby>強<rt>きょう</rt></ruby><ruby>固<rt>こ</rt></ruby>な<ruby>岩<rt>がん</rt></ruby><ruby>盤<rt>ばん</rt></ruby>に<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>することが<ruby>望<rt>のぞ</rt></ruby>ましい。", "vi": "Đập ngăn bùn cát, xét về mặt an toàn…, nên được thi công trên nền đá vững chắc."}, {"ja": "<ruby>水<rt>みず</rt></ruby><ruby>抜<rt>ぬ</rt></ruby>きは，<ruby>本<rt>ほん</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby>からの<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby>の<ruby>衝<rt>しょう</rt></ruby><ruby>撃<rt>げき</rt></ruby>を<ruby>緩<rt>かん</rt></ruby><ruby>和<rt>わ</rt></ruby>し，<ruby>洗<rt>せん</rt></ruby><ruby>掘<rt>くつ</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するための<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>である。", "vi": "Lỗ thoát nước (水抜き) là kết cấu làm giảm va đập của dòng nước rơi từ đập chính xuống và chống xói."}, {"ja": "<ruby>水<rt>みず</rt></ruby><ruby>通<rt>とお</rt></ruby>しは，<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の<ruby>流<rt>りゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>の<ruby>切<rt>きり</rt></ruby><ruby>換<rt>か</rt></ruby>えや<ruby>堆<rt>たい</rt></ruby><ruby>砂<rt>さ</rt></ruby><ruby>後<rt>ご</rt></ruby>の<ruby>本<rt>ほん</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby>にかかる<ruby>水<rt>すい</rt></ruby><ruby>圧<rt>あつ</rt></ruby>を<ruby>軽<rt>けい</rt></ruby><ruby>減<rt>げん</rt></ruby>させるために<ruby>設<rt>もう</rt></ruby>ける。", "vi": "Khe tràn (水通し) được bố trí để chuyển dòng chảy trong khi thi công và giảm áp lực nước tác dụng lên đập chính sau khi bùn cát đã bồi lắng."}, {"ja": "<ruby>前<rt>ぜん</rt></ruby><ruby>庭<rt>てい</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>堤<rt>てい</rt></ruby><ruby>体<rt>たい</rt></ruby>への<ruby>土<rt>ど</rt></ruby><ruby>石<rt>せき</rt></ruby><ruby>流<rt>りゅう</rt></ruby>の<ruby>直<rt>ちょく</rt></ruby><ruby>撃<rt>げき</rt></ruby>を<ruby>防<rt>ふせ</rt></ruby>ぐために<ruby>設<rt>もう</rt></ruby>ける。", "vi": "Kết cấu bảo vệ sân trước (前庭保護工) được bố trí để ngăn dòng lũ bùn đá đập trực tiếp vào thân đập."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả phù hợp.
(1) Đúng: đập ngăn bùn cát chịu tải trọng lớn (bùn cát, lũ bùn đá) nên về nguyên tắc đặt trên nền đá vững chắc để đảm bảo ổn định, chống xói chân đập.
(2) Sai: kết cấu giảm va đập của nước rơi và chống xói là sân tiêu năng (水叩き) / đập phụ (副堰堤). Lỗ thoát nước (水抜き) dùng để chuyển dòng chảy khi thi công và giảm áp lực nước lên đập sau khi bồi lắng.
(3) Sai: nội dung này là chức năng của lỗ thoát nước (水抜き). Khe tràn (水通し) là phần lõm trên đỉnh đập để cho dòng chảy tràn qua an toàn.
(4) Sai: kết cấu bảo vệ sân trước (前庭保護工: đập phụ, sân tiêu năng, tường bên…) đặt ở hạ lưu để chống xói do dòng nước tràn qua đập rơi xuống, không phải để chặn lũ bùn đá đập vào thân đập.
Từ vựng:
• 砂防堰堤 (さぼうえんてい): Đập ngăn bùn cát
• 水抜き (みずぬき): Lỗ thoát nước (qua thân đập)
• 水通し (みずとおし): Khe tràn (trên đỉnh đập)
• 前庭保護工 (ぜんていほごこう): Kết cấu bảo vệ sân trước (hạ lưu)
• 土石流 (どせきりゅう): Lũ bùn đá',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 22);

-- No.23
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 23, '専門土木',
  '<ruby>地<rt>じ</rt></ruby>すべり<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về công trình chống trượt lở đất (地すべり防止工), mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>排<rt>はい</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>地<rt>じ</rt></ruby>すべり<ruby>頭<rt>とう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>の<ruby>不<rt>ふ</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>な<ruby>土<rt>ど</rt></ruby><ruby>塊<rt>かい</rt></ruby>を<ruby>排<rt>はい</rt></ruby><ruby>除<rt>じょ</rt></ruby>し，<ruby>土<rt>ど</rt></ruby><ruby>塊<rt>かい</rt></ruby>の<ruby>滑<rt>かつ</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>力<rt>りょく</rt></ruby>を<ruby>減<rt>げん</rt></ruby><ruby>少<rt>しょう</rt></ruby>させる<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>であり，<ruby>抑<rt>よく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>分<rt>ぶん</rt></ruby><ruby>類<rt>るい</rt></ruby>される。", "vi": "Biện pháp đào bỏ đất (排土工) là phương pháp loại bỏ khối đất không ổn định ở phần đầu khối trượt để giảm lực gây trượt, được xếp vào nhóm biện pháp hạn chế (抑制工)."}, {"ja": "<ruby>水<rt>すい</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>地<rt>ち</rt></ruby><ruby>表<rt>ひょう</rt></ruby>の<ruby>水<rt>みず</rt></ruby>を<ruby>水<rt>すい</rt></ruby><ruby>路<rt>ろ</rt></ruby>に<ruby>集<rt>あつ</rt></ruby>め，<ruby>速<rt>すみ</rt></ruby>やかに<ruby>地<rt>じ</rt></ruby>すべりの<ruby>地<rt>ち</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>外<rt>がい</rt></ruby>に<ruby>排<rt>はい</rt></ruby><ruby>除<rt>じょ</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>であり，<ruby>抑<rt>よく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>分<rt>ぶん</rt></ruby><ruby>類<rt>るい</rt></ruby>される。", "vi": "Biện pháp mương dẫn nước (水路工) là phương pháp gom nước mặt vào mương rồi nhanh chóng thoát ra ngoài khu vực trượt, được xếp vào nhóm biện pháp hạn chế (抑制工)."}, {"ja": "<ruby>排<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby>トンネル<ruby>工<rt>こう</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>した<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>にトンネルを<ruby>設<rt>もう</rt></ruby>け，ここから<ruby>帯<rt>たい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>層<rt>そう</rt></ruby>に<ruby>向<rt>む</rt></ruby>けてボーリングを<ruby>行<rt>おこな</rt></ruby>い，トンネルを<ruby>使<rt>つか</rt></ruby>って<ruby>排<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>であり，<ruby>抑<rt>よく</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>分<rt>ぶん</rt></ruby><ruby>類<rt>るい</rt></ruby>される。", "vi": "Biện pháp đường hầm thoát nước (排水トンネル工) là phương pháp về nguyên tắc làm đường hầm trong nền ổn định, từ đó khoan về phía tầng chứa nước và dùng đường hầm để thoát nước, được xếp vào nhóm biện pháp ngăn chặn (抑止工)."}, {"ja": "アンカー<ruby>工<rt>こう</rt></ruby>は，すべり<ruby>面<rt>めん</rt></ruby>の<ruby>下<rt>した</rt></ruby>にある<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>した<ruby>岩<rt>がん</rt></ruby><ruby>盤<rt>ばん</rt></ruby>に<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>定<rt>てい</rt></ruby><ruby>着<rt>ちゃく</rt></ruby>させて<ruby>引<rt>ひ</rt></ruby>っ<ruby>張<rt>ぱ</rt></ruby>り，<ruby>地<rt>ち</rt></ruby><ruby>表<rt>ひょう</rt></ruby>と<ruby>固<rt>こ</rt></ruby><ruby>定<rt>てい</rt></ruby>して<ruby>地<rt>じ</rt></ruby>すべりを<ruby>抑<rt>おさ</rt></ruby>える<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>であり，<ruby>抑<rt>よく</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>分<rt>ぶん</rt></ruby><ruby>類<rt>るい</rt></ruby>される。", "vi": "Biện pháp neo (アンカー工) là phương pháp neo thép vào lớp đá ổn định nằm dưới mặt trượt, kéo căng và cố định với mặt đất để giữ khối trượt, được xếp vào nhóm biện pháp ngăn chặn (抑止工)."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả KHÔNG phù hợp.
(3) Sai: đường hầm thoát nước là biện pháp hạ mực nước ngầm, làm thay đổi điều kiện tự nhiên (nước) để giảm lực gây trượt → thuộc nhóm biện pháp HẠN CHẾ (抑制工), không phải nhóm ngăn chặn (抑止工).
(1) Đúng: đào bỏ đất ở đầu khối trượt làm giảm tải trọng gây trượt → biện pháp hạn chế.
(2) Đúng: mương dẫn nước mặt ngăn nước thấm vào khối trượt → biện pháp hạn chế (thoát nước mặt).
(4) Đúng: neo, cọc, giếng chống… dùng sức chịu của kết cấu để trực tiếp chống lại lực trượt → biện pháp ngăn chặn.
Ghi nhớ: 抑制工 = thay đổi điều kiện tự nhiên (thoát nước, đào bỏ đất, đắp phản áp); 抑止工 = kết cấu chịu lực (cọc, neo, giếng thép).
Từ vựng:
• 地すべり (じすべり): Trượt lở đất
• 抑制工 (よくせいこう): Biện pháp hạn chế
• 抑止工 (よくしこう): Biện pháp ngăn chặn
• 排土工 (はいどこう): Biện pháp đào bỏ đất
• 帯水層 (たいすいそう): Tầng chứa nước',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 23);

-- No.24
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 24, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>における<ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>留<rt>りゅう</rt></ruby><ruby>意<rt>い</rt></ruby><ruby>点<rt>てん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về điểm lưu ý khi thi công nền đường (路床) của mặt đường bê tông nhựa, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>では，1<ruby>層<rt>そう</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>し<ruby>厚<rt>あつ</rt></ruby>さは，<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あが</rt></ruby>り<ruby>厚<rt>あつ</rt></ruby>さで40 cm <ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>を<ruby>目<rt>め</rt></ruby><ruby>安<rt>やす</rt></ruby>とする。", "vi": "Với nền đường đắp, chiều dày rải mỗi lớp lấy mức chuẩn là không quá 40 cm theo chiều dày sau khi hoàn thiện."}, {"ja": "<ruby>切<rt>きり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>では，<ruby>表<rt>ひょう</rt></ruby><ruby>面<rt>めん</rt></ruby>から30 cm <ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>内<rt>ない</rt></ruby>の<ruby>木<rt>もっ</rt></ruby><ruby>根<rt>こん</rt></ruby>，<ruby>転<rt>てん</rt></ruby><ruby>石<rt>せき</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>取<rt>と</rt></ruby>り<ruby>除<rt>のぞ</rt></ruby>いて<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げる。", "vi": "Với nền đường đào, loại bỏ rễ cây, đá lăn… trong phạm vi khoảng 30 cm tính từ bề mặt rồi hoàn thiện."}, {"ja": "<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby>による<ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>では，<ruby>所<rt>しょ</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>量<rt>りょう</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>散<rt>さん</rt></ruby><ruby>布<rt>ぷ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>，<ruby>又<rt>また</rt></ruby>は<ruby>人<rt>じん</rt></ruby><ruby>力<rt>りょく</rt></ruby>により<ruby>均<rt>きん</rt></ruby><ruby>等<rt>とう</rt></ruby>に<ruby>散<rt>さん</rt></ruby><ruby>布<rt>ぷ</rt></ruby>する。", "vi": "Với nền đường gia cố (安定処理), rải đều lượng chất gia cố quy định bằng máy rải hoặc bằng nhân công."}, {"ja": "<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby>による<ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>では，<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>終<rt>しゅう</rt></ruby><ruby>了<rt>りょう</rt></ruby><ruby>後<rt>ご</rt></ruby>，タイヤローラ<ruby>等<rt>とう</rt></ruby>で<ruby>仮<rt>かり</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Với nền đường gia cố, sau khi trộn xong chất gia cố, tiến hành lu sơ bộ bằng lu bánh lốp…"}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG phù hợp.
(1) Sai: với nền đường đắp (盛土路床), chiều dày rải mỗi lớp lấy chuẩn là không quá 20 cm theo chiều dày sau khi hoàn thiện (đầm chặt), không phải 40 cm. Lớp quá dày sẽ đầm không đủ chặt.
(2) Đúng: nền đường đào phải loại bỏ rễ cây, đá lăn… trong phạm vi khoảng 30 cm từ bề mặt rồi mới hoàn thiện.
(3) Đúng: chất gia cố (vôi, xi măng…) phải được rải đều với lượng quy định, bằng máy rải hoặc nhân công.
(4) Đúng: sau khi trộn, lu sơ bộ bằng lu bánh lốp hoặc máy ủi, để ổn định rồi trộn lại / lu chính.
Từ vựng:
• 路床 (ろしょう): Nền đường (subgrade)
• 盛土路床 (もりどろしょう): Nền đường đắp
• 敷均し (しきならし): Rải, san phẳng
• 安定処理 (あんていしょり): Gia cố (ổn định hoá)
• 仮転圧 (かりてんあつ): Lu sơ bộ',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 24);

-- No.25
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 25, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công mặt đường bê tông nhựa, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>基<rt>き</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>表<rt>ひょう</rt></ruby><ruby>面<rt>めん</rt></ruby>のごみ，<ruby>泥<rt>どろ</rt></ruby>，<ruby>浮<rt>うき</rt></ruby><ruby>石<rt>いし</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>取<rt>と</rt></ruby>り<ruby>除<rt>のぞ</rt></ruby>き，<ruby>加<rt>か</rt></ruby><ruby>熱<rt>ねつ</rt></ruby>アスファルト<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>を<ruby>舗<rt>ほ</rt></ruby><ruby>設<rt>せつ</rt></ruby>する。", "vi": "Loại bỏ rác, bùn, đá rời… trên bề mặt lớp móng hoặc lớp liên kết (基層) rồi mới rải hỗn hợp bê tông nhựa nóng."}, {"ja": "<ruby>初<rt>しょ</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>時<rt>じ</rt></ruby>のローラへの<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>付<rt>ふ</rt></ruby><ruby>着<rt>ちゃく</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>には，<ruby>少<rt>しょう</rt></ruby><ruby>量<rt>りょう</rt></ruby>の<ruby>水<rt>みず</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>軽<rt>けい</rt></ruby><ruby>油<rt>ゆ</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>薄<rt>うす</rt></ruby>く<ruby>塗<rt>と</rt></ruby><ruby>布<rt>ふ</rt></ruby>する。", "vi": "Để chống hỗn hợp dính vào lu khi lu sơ bộ, quét một lớp mỏng nước hoặc dầu nhẹ… với lượng nhỏ."}, {"ja": "<ruby>初<rt>しょ</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby>が<ruby>高<rt>たか</rt></ruby>すぎたり<ruby>過<rt>か</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，ヘアクラックが<ruby>多<rt>おお</rt></ruby>くみられることがある。", "vi": "Khi nhiệt độ lu sơ bộ quá cao hoặc lu quá mức…, có thể xuất hiện nhiều vết nứt chân chim (hair crack)."}, {"ja": "<ruby>継<rt>つぎ</rt></ruby><ruby>目<rt>め</rt></ruby>や<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>との<ruby>接<rt>せっ</rt></ruby><ruby>触<rt>しょく</rt></ruby><ruby>面<rt>めん</rt></ruby>には，プライムコートを<ruby>塗<rt>と</rt></ruby><ruby>布<rt>ふ</rt></ruby><ruby>後<rt>ご</rt></ruby>，<ruby>舗<rt>ほ</rt></ruby><ruby>設<rt>せつ</rt></ruby>し<ruby>密<rt>みっ</rt></ruby><ruby>着<rt>ちゃく</rt></ruby>させる。", "vi": "Tại mối nối hoặc mặt tiếp xúc với công trình, quét lớp tưới thấm (prime coat) rồi rải để bám chặt."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: tại mối nối hoặc mặt tiếp xúc với công trình (bó vỉa, hố ga…) phải quét lớp nhựa dính bám (タックコート, tack coat) rồi rải để hỗn hợp bám chặt. Lớp tưới thấm (プライムコート, prime coat) dùng trên mặt lớp móng (路盤) để tăng liên kết và chống thấm.
(1) Đúng: bề mặt phải sạch rác, bùn, đá rời trước khi rải để đảm bảo liên kết giữa các lớp.
(2) Đúng: chống dính bánh lu bằng lượng nhỏ nước hoặc dầu nhẹ quét mỏng; dùng nhiều sẽ làm hỏng hỗn hợp.
(3) Đúng: nhiệt độ lu sơ bộ quá cao hoặc lu quá mức dễ sinh nứt chân chim trên mặt.
Từ vựng:
• 基層 (きそう): Lớp liên kết (binder course)
• 初転圧 (しょてんあつ): Lu sơ bộ (lu lần đầu)
• 継目 (つぎめ): Mối nối
• プライムコート: Lớp tưới thấm (trên lớp móng)
• タックコート: Lớp nhựa dính bám (giữa các lớp)',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 25);

-- No.26
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 26, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>破<rt>は</rt></ruby><ruby>損<rt>そん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về hư hỏng của mặt đường bê tông nhựa, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "わだち<ruby>掘<rt>ぼ</rt></ruby>れは，<ruby>車<rt>しゃ</rt></ruby><ruby>輪<rt>りん</rt></ruby>が<ruby>通<rt>つう</rt></ruby><ruby>過<rt>か</rt></ruby>する<ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>に，<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>向<rt>こう</rt></ruby>に<ruby>生<rt>しょう</rt></ruby>じる<ruby>連<rt>れん</rt></ruby><ruby>続<rt>ぞく</rt></ruby><ruby>的<rt>てき</rt></ruby>なへこみをいう。", "vi": "Hằn lún vệt bánh xe (わだち掘れ) là chỗ lõm liên tục theo hướng xe chạy, xuất hiện tại vị trí bánh xe đi qua."}, {"ja": "<ruby>亀<rt>きっ</rt></ruby><ruby>甲<rt>こう</rt></ruby><ruby>状<rt>じょう</rt></ruby>ひび<ruby>割<rt>わ</rt></ruby>れは，<ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>や<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>支<rt>し</rt></ruby><ruby>持<rt>じ</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>低<rt>てい</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>等<rt>とう</rt></ruby>により，<ruby>主<rt>おも</rt></ruby>に<ruby>車<rt>しゃ</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>中<rt>ちゅう</rt></ruby><ruby>央<rt>おう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>から<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby>する。", "vi": "Nứt mai rùa (亀甲状ひび割れ) phát sinh chủ yếu từ giữa làn xe do sức chịu tải của nền đường, lớp móng bị giảm…"}, {"ja": "<ruby>縦<rt>じゅう</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>向<rt>こう</rt></ruby>の<ruby>凹<rt>おう</rt></ruby><ruby>凸<rt>とつ</rt></ruby>は，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>の<ruby>縦<rt>じゅう</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>向<rt>こう</rt></ruby>に<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby>する<ruby>比<rt>ひ</rt></ruby><ruby>較<rt>かく</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>波<rt>は</rt></ruby><ruby>長<rt>ちょう</rt></ruby>の<ruby>長<rt>なが</rt></ruby>い<ruby>不<rt>ふ</rt></ruby><ruby>陸<rt>りく</rt></ruby>である。", "vi": "Lồi lõm theo phương dọc là độ gồ ghề có bước sóng tương đối dài, phát sinh theo phương dọc của đường."}, {"ja": "<ruby>線<rt>せん</rt></ruby><ruby>状<rt>じょう</rt></ruby>ひび<ruby>割<rt>わ</rt></ruby>れは，<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>表<rt>ひょう</rt></ruby><ruby>面<rt>めん</rt></ruby>に，<ruby>縦<rt>たて</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>向<rt>こう</rt></ruby>あるいは<ruby>横<rt>よこ</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>向<rt>こう</rt></ruby>に<ruby>入<rt>はい</rt></ruby>るひび<ruby>割<rt>わ</rt></ruby>れである。", "vi": "Nứt dạng đường (線状ひび割れ) là vết nứt xuất hiện trên mặt đường theo phương dọc hoặc phương ngang."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: nứt mai rùa do sức chịu tải của nền đường, lớp móng giảm (hoặc mỏi do tải trọng) phát sinh chủ yếu tại vị trí VỆT BÁNH XE (わだち部), nơi chịu tải trọng lặp lại, không phải ở giữa làn xe.
(1) Đúng: hằn lún vệt bánh xe là các vệt lõm liên tục theo hướng xe chạy tại vị trí bánh xe đi qua.
(3) Đúng: lồi lõm theo phương dọc là độ gồ ghề bước sóng tương đối dài, phát sinh theo phương dọc đường.
(4) Đúng: nứt dạng đường là vết nứt chạy dọc hoặc ngang trên mặt đường (ví dụ ở mối nối thi công).
Từ vựng:
• わだち掘れ (わだちぼれ): Hằn lún vệt bánh xe
• 亀甲状ひび割れ (きっこうじょうひびわれ): Nứt mai rùa
• 支持力 (しじりょく): Sức chịu tải
• 縦断方向 (じゅうだんほうこう): Phương dọc (tuyến)
• 不陸 (ふりく): Độ gồ ghề, không bằng phẳng',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 26);

-- No.27
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 27, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のコンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>特<rt>とく</rt></ruby><ruby>徴<rt>ちょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về đặc điểm của mặt đường bê tông xi măng, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "コンクリート<ruby>版<rt>ばん</rt></ruby>には，<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>コンクリート<ruby>版<rt>ばん</rt></ruby>，<ruby>連<rt>れん</rt></ruby><ruby>続<rt>ぞく</rt></ruby><ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>コンクリート<ruby>版<rt>ばん</rt></ruby>，<ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>コンクリート<ruby>版<rt>ばん</rt></ruby>がある。", "vi": "Tấm bê tông gồm có tấm bê tông thường, tấm bê tông cốt thép liên tục và tấm bê tông đầm lăn."}, {"ja": "コンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>は，<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>で<ruby>大<rt>たい</rt></ruby><ruby>別<rt>べつ</rt></ruby>すると，セットフォーム<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>，スリップフォーム<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>，<ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>がある。", "vi": "Mặt đường bê tông, chia theo phương pháp thi công, có phương pháp ván khuôn cố định (set form), ván khuôn trượt (slip form) và đầm lăn."}, {"ja": "コンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>では，<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>最<rt>さい</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>にアスファルト<ruby>中<rt>ちゅう</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>層<rt>そう</rt></ruby>を<ruby>設<rt>もう</rt></ruby>けることがある。", "vi": "Ở mặt đường bê tông, đôi khi bố trí lớp trung gian bê tông nhựa ở phần trên cùng của lớp móng."}, {"ja": "コンクリート<ruby>版<rt>ばん</rt></ruby>が<ruby>膨<rt>ぼう</rt></ruby><ruby>張<rt>ちょう</rt></ruby>，<ruby>収<rt>しゅう</rt></ruby><ruby>縮<rt>しゅく</rt></ruby>しないように，<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>上<rt>じょう</rt></ruby>に<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>紙<rt>し</rt></ruby>や<ruby>砂<rt>じゃ</rt></ruby><ruby>利<rt>り</rt></ruby>を<ruby>敷<rt>し</rt></ruby>くことがある。", "vi": "Để tấm bê tông không giãn nở, co ngót, đôi khi trải giấy lót móng hoặc sỏi lên trên lớp móng."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: giấy lót móng (路盤紙) hoặc lớp cát mỏng được trải để GIẢM MA SÁT giữa tấm bê tông và lớp móng, giúp tấm bê tông giãn nở, co ngót được dễ dàng (tránh nứt), đồng thời chống mất nước vữa xuống lớp móng; không phải để ngăn tấm giãn nở, co ngót.
(1) Đúng: 3 loại tấm: bê tông thường (có khe nối), bê tông cốt thép liên tục, bê tông đầm lăn (RCCP).
(2) Đúng: 3 phương pháp thi công: ván khuôn cố định, ván khuôn trượt, đầm lăn.
(3) Đúng: lớp trung gian bê tông nhựa đặt trên cùng lớp móng để tăng độ bền, chống xói (pumping) dưới tấm.
Từ vựng:
• コンクリート版 (コンクリートばん): Tấm bê tông
• 連続鉄筋 (れんぞくてっきん): Cốt thép liên tục
• 転圧コンクリート (てんあつコンクリート): Bê tông đầm lăn
• 中間層 (ちゅうかんそう): Lớp trung gian
• 路盤紙 (ろばんし): Giấy lót móng',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 27);

-- No.28
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 28, '専門土木',
  'ダムの<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công đập, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "ダム<ruby>本<rt>ほん</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>岩<rt>がん</rt></ruby><ruby>盤<rt>ばん</rt></ruby>に<ruby>損<rt>そん</rt></ruby><ruby>傷<rt>しょう</rt></ruby>を<ruby>与<rt>あた</rt></ruby>えることが<ruby>少<rt>すく</rt></ruby>なく，<ruby>大<rt>たい</rt></ruby><ruby>量<rt>りょう</rt></ruby><ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>に<ruby>対<rt>たい</rt></ruby><ruby>応<rt>おう</rt></ruby>できるベンチカット<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>が<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>である。", "vi": "Đào móng thân đập thường dùng phương pháp đào bậc (bench cut), ít gây hư hại cho đá nền và đáp ứng được khối lượng đào lớn."}, {"ja": "<ruby>重<rt>じゅう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>式<rt>しき</rt></ruby>コンクリートダムの<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby>は，コンソリデーショングラウチングとカーテングラウチングの<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>が<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>である。", "vi": "Xử lý nền của đập bê tông trọng lực thường là thi công khoan phụt gia cố (consolidation grouting) và khoan phụt màn chống thấm (curtain grouting)."}, {"ja": "RCD <ruby>用<rt>よう</rt></ruby>コンクリートの<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>し<ruby>後<rt>ご</rt></ruby>，<ruby>堤<rt>てい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>内<rt>ない</rt></ruby>に<ruby>不<rt>ふ</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>則<rt>そく</rt></ruby>な<ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby>ひび<ruby>割<rt>わ</rt></ruby>れの<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby>を<ruby>防<rt>ふせ</rt></ruby>ぐため，<ruby>横<rt>よこ</rt></ruby><ruby>継<rt>つぎ</rt></ruby><ruby>目<rt>め</rt></ruby>をダム<ruby>軸<rt>じく</rt></ruby>と<ruby>平<rt>へい</rt></ruby><ruby>行<rt>こう</rt></ruby>に<ruby>設<rt>もう</rt></ruby>ける。", "vi": "Sau khi rải bê tông RCD, để ngăn vết nứt nhiệt bất quy tắc trong thân đập, bố trí khe nối ngang song song với trục đập."}, {"ja": "<ruby>中<rt>ちゅう</rt></ruby><ruby>央<rt>おう</rt></ruby>コア<ruby>型<rt>がた</rt></ruby>ロックフィルダムは，<ruby>堤<rt>てい</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>中<rt>ちゅう</rt></ruby><ruby>央<rt>おう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>に<ruby>遮<rt>しゃ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>性<rt>せい</rt></ruby>の<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>を<ruby>用<rt>もち</rt></ruby>い，<ruby>堤<rt>てい</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>上<rt>じょう</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>側<rt>がわ</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>下<rt>か</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>側<rt>がわ</rt></ruby>に<ruby>半<rt>はん</rt></ruby><ruby>透<rt>とう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>性<rt>せい</rt></ruby>の<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いる。", "vi": "Đập đá đổ lõi giữa (中央コア型) dùng vật liệu chống thấm ở phần giữa thân đập, và vật liệu bán thấm ở phía thượng lưu và hạ lưu."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả KHÔNG phù hợp.
(3) Sai: trong phương pháp RCD, khe nối ngang (横継目) được tạo bằng máy cắt rung sau khi rải, bố trí VUÔNG GÓC với trục đập (ダム軸に直角) để chia thân đập thành các khối, ngăn nứt nhiệt; không phải song song với trục đập.
(1) Đúng: đào bậc (ベンチカット工法) ít làm hư đá nền, phù hợp đào khối lượng lớn → phổ biến khi đào móng đập.
(2) Đúng: đập bê tông trọng lực thường xử lý nền bằng khoan phụt gia cố (cải thiện nền nông) và khoan phụt màn chống thấm (ngăn thấm sâu).
(4) Đúng: đập đá đổ lõi giữa có lõi chống thấm ở giữa, hai bên là vật liệu bán thấm (lớp lọc, chuyển tiếp), ngoài cùng là đá thấm nước.
Từ vựng:
• 基礎掘削 (きそくっさく): Đào móng
• ベンチカット工法 (ベンチカットこうほう): Phương pháp đào bậc
• 横継目 (よこつぎめ): Khe nối ngang
• ダム軸 (ダムじく): Trục đập
• 遮水性 (しゃすいせい): Tính chống thấm',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 28);

-- No.29
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 29, '専門土木',
  'トンネルの<ruby>山<rt>さん</rt></ruby><ruby>岳<rt>がく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về thi công đường hầm bằng phương pháp miền núi (山岳工法), mô tả nào phù hợp?',
  '[{"ja": "<ruby>吹<rt>ふき</rt></ruby><ruby>付<rt>つ</rt></ruby>けコンクリートは，<ruby>地<rt>じ</rt></ruby><ruby>山<rt>やま</rt></ruby>の<ruby>凹<rt>おう</rt></ruby><ruby>凸<rt>とつ</rt></ruby>を<ruby>残<rt>のこ</rt></ruby>すように<ruby>吹<rt>ふ</rt></ruby>き<ruby>付<rt>つ</rt></ruby>ける。", "vi": "Bê tông phun được phun sao cho vẫn giữ lại các chỗ lồi lõm của khối đất đá."}, {"ja": "<ruby>鋼<rt>こう</rt></ruby>アーチ<ruby>式<rt>しき</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>一<rt>いち</rt></ruby><ruby>次<rt>じ</rt></ruby><ruby>吹<rt>ふき</rt></ruby><ruby>付<rt>つ</rt></ruby>けコンクリート<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>前<rt>まえ</rt></ruby>に<ruby>建<rt>た</rt></ruby>て<ruby>込<rt>こ</rt></ruby>む。", "vi": "Vì chống vòm thép được dựng trước khi thi công bê tông phun lớp thứ nhất."}, {"ja": "ロックボルトは，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として，トンネル<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>面<rt>めん</rt></ruby>に<ruby>対<rt>たい</rt></ruby>して<ruby>斜<rt>なな</rt></ruby>めに<ruby>設<rt>もう</rt></ruby>ける。", "vi": "Neo đá (rock bolt), về nguyên tắc, được đặt xiên so với mặt đào đường hầm."}, {"ja": "<ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>岩<rt>がん</rt></ruby><ruby>石<rt>せき</rt></ruby>や<ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>の<ruby>崩<rt>ほう</rt></ruby><ruby>壊<rt>かい</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>し，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>するために<ruby>設<rt>もう</rt></ruby>ける。", "vi": "Kết cấu chống đỡ (支保工) được bố trí để ngăn sụp đổ đất đá và đảm bảo an toàn cho công việc."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả phù hợp.
(4) Đúng: kết cấu chống đỡ (bê tông phun, neo đá, vì chống thép) giữ ổn định khối đất đá xung quanh, ngăn sụp lở và đảm bảo an toàn thi công.
(1) Sai: bê tông phun phải lấp đầy các chỗ lõm, tạo mặt nhẵn để tránh tập trung ứng suất, chứ không để lại lồi lõm.
(2) Sai: vì chống vòm thép được dựng SAU khi phun lớp bê tông thứ nhất (一次吹付け後), rồi phun tiếp lớp thứ hai.
(3) Sai: neo đá về nguyên tắc đặt VUÔNG GÓC với mặt đào (hướng bán kính) để phát huy hiệu quả gia cố.
Từ vựng:
• 山岳工法 (さんがくこうほう): Phương pháp đào hầm miền núi (NATM)
• 吹付けコンクリート (ふきつけコンクリート): Bê tông phun
• 鋼アーチ式支保工 (こうアーチしきしほこう): Vì chống vòm thép
• 地山 (じやま): Khối đất đá nguyên trạng
• 掘削面 (くっさくめん): Mặt đào',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 29);

-- No.30
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 30, '専門土木',
  '<ruby>海<rt>かい</rt></ruby><ruby>岸<rt>がん</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>異<rt>い</rt></ruby><ruby>形<rt>けい</rt></ruby>コンクリートブロック（<ruby>消<rt>しょう</rt></ruby><ruby>波<rt>は</rt></ruby>ブロック）による<ruby>消<rt>しょう</rt></ruby><ruby>波<rt>は</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về công trình tiêu sóng bằng khối bê tông dị hình (khối tiêu sóng) của đê biển, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>乱<rt>らん</rt></ruby><ruby>積<rt>づ</rt></ruby>みは，<ruby>荒<rt>こう</rt></ruby><ruby>天<rt>てん</rt></ruby><ruby>時<rt>じ</rt></ruby>の<ruby>高<rt>たか</rt></ruby><ruby>波<rt>なみ</rt></ruby>を<ruby>受<rt>う</rt></ruby>けるたびに<ruby>沈<rt>ちん</rt></ruby><ruby>下<rt>か</rt></ruby>し，<ruby>徐<rt>じょ</rt></ruby><ruby>々<rt>じょ</rt></ruby>にブロックどうしのかみ<ruby>合<rt>あ</rt></ruby>わせが<ruby>悪<rt>わる</rt></ruby>くなり<ruby>不<rt>ふ</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>になってくる。", "vi": "Xếp ngẫu nhiên (乱積み) bị lún mỗi lần chịu sóng lớn khi bão, dần dần các khối ăn khớp với nhau kém đi và trở nên mất ổn định."}, {"ja": "<ruby>消<rt>しょう</rt></ruby><ruby>波<rt>は</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>波<rt>なみ</rt></ruby>の<ruby>打<rt>うち</rt></ruby><ruby>上<rt>あ</rt></ruby>げ<ruby>高<rt>たか</rt></ruby>さを<ruby>小<rt>ちい</rt></ruby>さくすることや，<ruby>波<rt>なみ</rt></ruby>による<ruby>圧<rt>あつ</rt></ruby><ruby>力<rt>りょく</rt></ruby>を<ruby>減<rt>へ</rt></ruby>らすために<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>前<rt>ぜん</rt></ruby><ruby>面<rt>めん</rt></ruby>に<ruby>設<rt>もう</rt></ruby>けられる。", "vi": "Công trình tiêu sóng được bố trí phía trước đê để giảm chiều cao sóng leo và giảm áp lực do sóng."}, {"ja": "<ruby>層<rt>そう</rt></ruby><ruby>積<rt>づ</rt></ruby>みは，<ruby>規<rt>き</rt></ruby><ruby>則<rt>そく</rt></ruby><ruby>正<rt>ただ</rt></ruby>しく<ruby>配<rt>はい</rt></ruby><ruby>列<rt>れつ</rt></ruby>する<ruby>積<rt>つ</rt></ruby>み<ruby>方<rt>かた</rt></ruby>で<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>良<rt>よ</rt></ruby>いが，<ruby>据<rt>すえ</rt></ruby><ruby>付<rt>つ</rt></ruby>けに<ruby>手<rt>て</rt></ruby><ruby>間<rt>ま</rt></ruby>がかかり，<ruby>海<rt>かい</rt></ruby><ruby>岸<rt>がん</rt></ruby><ruby>線<rt>せん</rt></ruby>の<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>が<ruby>難<rt>むずか</rt></ruby>しい。", "vi": "Xếp theo lớp (層積み) là cách xếp đều đặn, có tính ổn định tốt nhưng tốn công lắp đặt, khó thi công ở các đoạn đường bờ biển cong…"}, {"ja": "<ruby>異<rt>い</rt></ruby><ruby>形<rt>けい</rt></ruby>コンクリートブロックは，ブロックとブロックの<ruby>間<rt>あいだ</rt></ruby>を<ruby>波<rt>なみ</rt></ruby>が<ruby>通<rt>つう</rt></ruby><ruby>過<rt>か</rt></ruby>することにより，<ruby>波<rt>なみ</rt></ruby>のエネルギーを<ruby>減<rt>げん</rt></ruby><ruby>少<rt>しょう</rt></ruby>させる。", "vi": "Khối bê tông dị hình làm giảm năng lượng sóng nhờ sóng đi qua khe giữa các khối."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG phù hợp.
(1) Sai: với xếp ngẫu nhiên, mỗi lần chịu sóng lớn khi bão thì các khối lún xuống, dần dần ăn khớp với nhau TỐT HƠN và trở nên ỔN ĐỊNH, chứ không phải kém đi.
(2) Đúng: công trình tiêu sóng đặt trước đê để giảm chiều cao sóng leo và áp lực sóng tác dụng lên đê.
(3) Đúng: xếp theo lớp xếp đều đặn, ổn định tốt, đẹp, nhưng lắp đặt tốn công và khó thi công ở đoạn bờ cong.
(4) Đúng: sóng đi qua khe rỗng giữa các khối bị tiêu hao năng lượng (ma sát, xáo trộn).
Từ vựng:
• 消波工 (しょうはこう): Công trình tiêu sóng
• 異形コンクリートブロック (いけいコンクリートブロック): Khối bê tông dị hình
• 乱積み (らんづみ): Xếp ngẫu nhiên
• 層積み (そうづみ): Xếp theo lớp
• 打上げ高 (うちあげだか): Chiều cao sóng leo',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 30);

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
