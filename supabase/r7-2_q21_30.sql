-- =====================================================================
-- Dekiru 2kyu — 令和7年度 後期 (Reiwa 7 - Kỳ sau) · R7-2 · No.21 ～ No.30
-- Nguồn: 2q-doboku-r7-koki-mondai.pdf + 2q-doboku-r7-koki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.21→3, No.22→2, No.23→3, No.24→4, No.25→1, No.26→1, No.27→4, No.28→4, No.29→2, No.30→1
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

-- No.21
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 21, '専門土木',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>の<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>や<ruby>機<rt>き</rt></ruby><ruby>能<rt>のう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về cấu tạo và chức năng của kè bảo vệ bờ sông dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>高<rt>こう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>は，<ruby>複<rt>ふく</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>において<ruby>高<rt>こう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>時<rt>じ</rt></ruby>に<ruby>表<rt>おもて</rt></ruby><ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>を<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>するために<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する。", "vi": "Kè bờ cao (kè mùa lũ) được thi công ở sông có mặt cắt phức hợp, nhằm bảo vệ mái phía sông (mái ngoài) của đê khi có lũ."}, {"ja": "<ruby>低<rt>てい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>は，<ruby>低<rt>てい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>路<rt>ろ</rt></ruby>を<ruby>維<rt>い</rt></ruby><ruby>持<rt>じ</rt></ruby>し，<ruby>高<rt>こう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>敷<rt>じき</rt></ruby>の<ruby>洗<rt>せん</rt></ruby><ruby>掘<rt>くつ</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するために<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する。", "vi": "Kè bờ thấp được thi công nhằm duy trì lòng dẫn mùa cạn và chống xói lở bãi sông (bãi cao) v.v."}, {"ja": "<ruby>法<rt>のり</rt></ruby><ruby>覆<rt>おおい</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>法<rt>のり</rt></ruby><ruby>勾<rt>こう</rt></ruby><ruby>配<rt>ばい</rt></ruby>が<ruby>緩<rt>ゆる</rt></ruby>く<ruby>流<rt>りゅう</rt></ruby><ruby>速<rt>そく</rt></ruby>が<ruby>小<rt>ちい</rt></ruby>さな<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>では，<ruby>間<rt>けん</rt></ruby><ruby>知<rt>ち</rt></ruby>ブロックで<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する。", "vi": "Lớp phủ mái (法覆工) ở nơi mái đê thoải và lưu tốc nhỏ thì thi công bằng khối bê tông kiểu kenchi (間知ブロック)."}, {"ja": "<ruby>根<rt>ね</rt></ruby><ruby>固<rt>がため</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>急<rt>きゅう</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>の<ruby>水<rt>すい</rt></ruby><ruby>衝<rt>しょう</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>等<rt>とう</rt></ruby>で<ruby>河<rt>か</rt></ruby><ruby>床<rt>しょう</rt></ruby><ruby>洗<rt>せん</rt></ruby><ruby>掘<rt>くつ</rt></ruby>を<ruby>防<rt>ふせ</rt></ruby>ぎ，<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>するために<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する。", "vi": "Công trình gia cố chân kè (根固工) được thi công ở những chỗ dòng chảy đâm thẳng vào của sông dốc lũ nhanh v.v., nhằm chống xói lòng sông và bảo vệ công trình móng v.v."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả KHÔNG phù hợp.
(1) Đúng: kè bờ cao (高水護岸) đặt trên mái phía sông của đê ở sông mặt cắt phức hợp, bảo vệ mái đê khi mực nước lũ dâng cao.
(2) Đúng: kè bờ thấp (低水護岸) đặt dọc lòng dẫn mùa cạn để giữ ổn định lòng dẫn và chống xói bãi sông (高水敷).
(3) Sai: khối kenchi (間知ブロック) dùng cho mái dốc và nơi lưu tốc lớn. Nơi mái thoải, lưu tốc nhỏ thì dùng khối bê tông lát phẳng (平張りコンクリートブロック).
(4) Đúng: gia cố chân kè (根固工) đặt trước chân kè ở chỗ dòng chảy xiết đâm vào, chống xói lòng sông, bảo vệ móng kè.
Từ vựng:
• 護岸 (ごがん): Kè bảo vệ bờ
• 高水敷 (こうすいじき): Bãi sông (phần cao, chỉ ngập khi lũ)
• 法覆工 (のりおおいこう): Lớp phủ bảo vệ mái
• 間知ブロック (けんちブロック): Khối bê tông kenchi (xếp mái dốc)
• 根固工 (ねがためこう): Công trình gia cố chân kè
• 水衝部 (すいしょうぶ): Chỗ dòng chảy đâm trực tiếp vào bờ',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 21);

-- No.22
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 22, '専門土木',
  '<ruby>砂<rt>さ</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về đập ngăn cát (砂防堰堤) dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>側<rt>そく</rt></ruby><ruby>壁<rt>へき</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>は，<ruby>越<rt>えつ</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>からの<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby>が<ruby>左<rt>さ</rt></ruby><ruby>右<rt>ゆう</rt></ruby>の<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>を<ruby>侵<rt>しん</rt></ruby><ruby>食<rt>しょく</rt></ruby>することを<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するために<ruby>設<rt>もう</rt></ruby>ける。", "vi": "Kè tường bên (側壁護岸) được đặt nhằm ngăn nước rơi từ phần tràn xói mòn các mái hai bên trái phải."}, {"ja": "<ruby>堤<rt>てい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>の<ruby>根<rt>ね</rt></ruby><ruby>入<rt>い</rt></ruby>れは，<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>が<ruby>岩<rt>がん</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は0.5 m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>行<rt>おこな</rt></ruby>うのが<ruby>通<rt>つう</rt></ruby><ruby>常<rt>じょう</rt></ruby>である。", "vi": "Độ ngàm sâu của móng thân đập, khi nền móng là đá gốc thì thông thường làm từ 0.5 m trở lên."}, {"ja": "<ruby>袖<rt>そで</rt></ruby>は，<ruby>土<rt>ど</rt></ruby><ruby>石<rt>せき</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>流<rt>りゅう</rt></ruby><ruby>下<rt>か</rt></ruby>による<ruby>衝<rt>しょう</rt></ruby><ruby>撃<rt>げき</rt></ruby>に<ruby>対<rt>たい</rt></ruby>して<ruby>強<rt>きょう</rt></ruby><ruby>固<rt>こ</rt></ruby>な<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>とする。", "vi": "Phần cánh đập (袖) được làm kết cấu vững chắc để chịu va đập do đất đá v.v. trôi xuống."}, {"ja": "<ruby>本<rt>ほん</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>流<rt>りゅう</rt></ruby>の<ruby>法<rt>のり</rt></ruby><ruby>勾<rt>こう</rt></ruby><ruby>配<rt>ばい</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に1：0.2 <ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby>としている。", "vi": "Mái hạ lưu của đập chính thông thường có độ dốc khoảng 1 : 0.2."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(1) Đúng: kè tường bên (側壁護岸) bảo vệ hai bờ ở hạ lưu khỏi bị nước rơi qua phần tràn xói lở.
(2) Sai: độ ngàm của móng đập ngăn cát thông thường là từ 1 m trở lên nếu nền là đá gốc (từ 2 m trở lên nếu nền là đất, sỏi cuội), không phải 0.5 m.
(3) Đúng: cánh đập (袖) phải chịu được va đập của đá, gỗ trôi nên làm kết cấu vững chắc; đỉnh cánh thường dốc về phía bờ để nước không tràn qua cánh.
(4) Đúng: mái hạ lưu đập chính thường dốc khoảng 1 : 0.2 để giảm va đập của đất đá rơi xuống mặt đập.
Từ vựng:
• 砂防堰堤 (さぼうえんてい): Đập ngăn cát (đập kiểm soát bùn đá)
• 越流部 (えつりゅうぶ): Phần tràn (nước chảy qua đỉnh)
• 根入れ (ねいれ): Độ ngàm sâu của móng
• 袖 (そで): Cánh đập (phần hai bên phần tràn)
• 岩盤 (がんばん): Nền đá gốc',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 22);

-- No.23
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 23, '専門土木',
  '<ruby>地<rt>じ</rt></ruby>すべり<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về công trình phòng chống trượt lở đất dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>抑<rt>よく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>地<rt>ち</rt></ruby><ruby>形<rt>けい</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>自<rt>し</rt></ruby><ruby>然<rt>ぜん</rt></ruby><ruby>条<rt>じょう</rt></ruby><ruby>件<rt>けん</rt></ruby>を<ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>させ，<ruby>地<rt>じ</rt></ruby>すべり<ruby>運<rt>うん</rt></ruby><ruby>動<rt>どう</rt></ruby>を<ruby>停<rt>てい</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>緩<rt>かん</rt></ruby><ruby>和<rt>わ</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Công trình hạn chế (抑制工) là phương pháp làm thay đổi điều kiện tự nhiên như địa hình v.v. để dừng hoặc làm chậm chuyển động trượt."}, {"ja": "<ruby>抑<rt>よく</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>杭<rt>くい</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>によって，<ruby>地<rt>じ</rt></ruby>すべり<ruby>運<rt>うん</rt></ruby><ruby>動<rt>どう</rt></ruby>の<ruby>一<rt>いち</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>全<rt>ぜん</rt></ruby><ruby>部<rt>ぶ</rt></ruby>を<ruby>停<rt>てい</rt></ruby><ruby>止<rt>し</rt></ruby>させる<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Công trình ngăn chặn (抑止工) là phương pháp dùng kết cấu như cọc v.v. để dừng một phần hoặc toàn bộ chuyển động trượt."}, {"ja": "シャフト<ruby>工<rt>こう</rt></ruby>は，<ruby>井<rt>い</rt></ruby><ruby>筒<rt>づつ</rt></ruby>を<ruby>山<rt>やま</rt></ruby><ruby>留<rt>ど</rt></ruby>めとして<ruby>掘<rt>ほ</rt></ruby>り<ruby>下<rt>さ</rt></ruby>げ，コンクリートを<ruby>充<rt>じゅう</rt></ruby><ruby>塡<rt>てん</rt></ruby>する<ruby>無<rt>む</rt></ruby><ruby>筋<rt>きん</rt></ruby>コンクリートの<ruby>杭<rt>くい</rt></ruby>とする<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Công trình giếng trục (シャフト工) là phương pháp đào giếng có vách chống làm tường chắn, rồi đổ đầy bê tông để tạo thành cọc bê tông không cốt thép."}, {"ja": "<ruby>集<rt>しゅう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>井<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>井<rt>い</rt></ruby><ruby>筒<rt>づつ</rt></ruby>を<ruby>設<rt>もう</rt></ruby>けて<ruby>集<rt>しゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>ボーリング<ruby>等<rt>とう</rt></ruby>で<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby>を<ruby>集<rt>しゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>し，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>排<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby>ボーリングにより<ruby>排<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>管<rt>かん</rt></ruby>を<ruby>挿<rt>そう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>して<ruby>自<rt>し</rt></ruby><ruby>然<rt>ぜん</rt></ruby><ruby>排<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Công trình giếng thu nước (集水井工) là phương pháp làm giếng, thu nước ngầm bằng các lỗ khoan thu nước v.v., về nguyên tắc luồn ống thoát nước vào lỗ khoan thoát nước để thoát nước tự chảy."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả KHÔNG phù hợp.
(1) Đúng: 抑制工 (như thoát nước mặt, thoát nước ngầm, đào giảm tải, đắp phản áp) thay đổi điều kiện tự nhiên để dừng hoặc làm chậm trượt.
(2) Đúng: 抑止工 (cọc, neo, giếng trục) dùng sức chịu của kết cấu để chặn một phần hoặc toàn bộ chuyển động trượt.
(3) Sai: シャフト工 đào giếng đường kính lớn (2.5–6.5 m) rồi đổ bê tông CỐT THÉP (鉄筋コンクリート) tạo thành cọc lớn chịu lực trượt, không phải cọc bê tông không cốt thép.
(4) Đúng: giếng thu nước gom nước ngầm bằng các lỗ khoan thu nước, rồi về nguyên tắc dẫn ra ngoài bằng lỗ khoan thoát nước có luồn ống, thoát tự chảy.
Từ vựng:
• 地すべり (じすべり): Trượt lở đất
• 抑制工 (よくせいこう): Công trình hạn chế (thay đổi điều kiện tự nhiên)
• 抑止工 (よくしこう): Công trình ngăn chặn (bằng kết cấu)
• 井筒 (いづつ): Giếng có vách (giếng chìm)
• 無筋コンクリート (むきんコンクリート): Bê tông không cốt thép',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 23);

-- No.24
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 24, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>における<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công lớp móng (路盤) của mặt đường bê tông nhựa dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>粒<rt>りゅう</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いた<ruby>下<rt>か</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>は，<ruby>修<rt>しゅう</rt></ruby><ruby>正<rt>せい</rt></ruby>CBR 20％<ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いる。", "vi": "Lớp móng dưới dùng vật liệu móng dạng hạt thì dùng vật liệu có CBR hiệu chỉnh từ 20% trở lên."}, {"ja": "<ruby>粒<rt>りゅう</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いた<ruby>下<rt>か</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>は，1<ruby>層<rt>そう</rt></ruby>の<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あが</rt></ruby>り<ruby>厚<rt>あつ</rt></ruby>さが20 cm <ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>を<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby>とする。", "vi": "Lớp móng dưới dùng vật liệu móng dạng hạt thì chiều dày hoàn thiện mỗi lớp tiêu chuẩn là 20 cm trở xuống."}, {"ja": "<ruby>粒<rt>りゅう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>調<rt>ちょう</rt></ruby><ruby>整<rt>せい</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いた<ruby>上<rt>じょう</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>は，1<ruby>層<rt>そう</rt></ruby>の<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あが</rt></ruby>り<ruby>厚<rt>あつ</rt></ruby>さが15 cm <ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>を<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby>とする。", "vi": "Lớp móng trên dùng vật liệu cấp phối điều chỉnh thì chiều dày hoàn thiện mỗi lớp tiêu chuẩn là 15 cm trở xuống."}, {"ja": "<ruby>石<rt>せっ</rt></ruby><ruby>灰<rt>かい</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いた<ruby>上<rt>じょう</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>は，<ruby>最<rt>さい</rt></ruby><ruby>適<rt>てき</rt></ruby><ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>より15％<ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>乾<rt>かん</rt></ruby><ruby>燥<rt>そう</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>態<rt>たい</rt></ruby>で<ruby>締<rt>し</rt></ruby>め<ruby>固<rt>かた</rt></ruby>める。", "vi": "Lớp móng trên dùng vật liệu gia cố vôi thì đầm nén ở trạng thái khô hơn độ ẩm tối ưu từ 15% trở lên."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(1) Đúng: vật liệu hạt cho lớp móng dưới yêu cầu CBR hiệu chỉnh ≥ 20% (vật liệu cấp phối điều chỉnh cho lớp móng trên ≥ 80%).
(2) Đúng: lớp móng dưới bằng vật liệu hạt có chiều dày hoàn thiện mỗi lớp ≤ 20 cm.
(3) Đúng: lớp móng trên bằng cấp phối điều chỉnh có chiều dày hoàn thiện mỗi lớp ≤ 15 cm.
(4) Sai: lớp móng gia cố vôi được đầm nén ở trạng thái hơi ướt, độ ẩm cao hơn một chút so với độ ẩm tối ưu (vì vôi cần nước để phản ứng), không phải trạng thái khô.
Từ vựng:
• 路盤 (ろばん): Lớp móng mặt đường
• 下層路盤 (かそうろばん): Lớp móng dưới
• 上層路盤 (じょうそうろばん): Lớp móng trên
• 修正CBR (しゅうせいシービーアール): Chỉ số CBR hiệu chỉnh
• 石灰安定処理 (せっかいあんていしょり): Gia cố (ổn định) bằng vôi
• 最適含水比 (さいてきがんすいひ): Độ ẩm tối ưu',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 24);

-- No.25
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 25, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルトの<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về thi công bê tông nhựa đường bộ dưới đây, mô tả nào PHÙ HỢP?',
  '[{"ja": "タックコートの<ruby>散<rt>さん</rt></ruby><ruby>布<rt>ぷ</rt></ruby><ruby>量<rt>りょう</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に0.3〜0.6 $\\ell/\\mathrm{m^2}$ が<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby>である。", "vi": "Lượng tưới lớp dính bám (tack coat) tiêu chuẩn thông thường là 0.3〜0.6 $\\ell/\\mathrm{m^2}$."}, {"ja": "<ruby>初<rt>しょ</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に10〜12 tのタイヤローラで2<ruby>回<rt>かい</rt></ruby>（1<ruby>往<rt>おう</rt></ruby><ruby>復<rt>ふく</rt></ruby>）<ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>行<rt>おこな</rt></ruby>う。", "vi": "Lu sơ bộ (初転圧) thông thường thực hiện khoảng 2 lượt (1 lượt đi về) bằng lu bánh lốp 10〜12 t."}, {"ja": "<ruby>初<rt>しょ</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に90〜100℃とする。", "vi": "Nhiệt độ lu sơ bộ thông thường là 90〜100℃."}, {"ja": "<ruby>二<rt>に</rt></ruby><ruby>次<rt>じ</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に8〜20tのロードローラで<ruby>行<rt>おこな</rt></ruby>うが，6〜10tの<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>ローラを<ruby>用<rt>もち</rt></ruby>いることもある。", "vi": "Lu thứ hai (二次転圧) thông thường dùng lu bánh thép (road roller) 8〜20 t, cũng có khi dùng lu rung 6〜10 t."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả PHÙ HỢP.
(1) Đúng: lượng tưới tack coat (nhũ tương nhựa) tiêu chuẩn là 0.3〜0.6 $\ell/\mathrm{m^2}$ (prime coat lớn hơn: 1〜2 $\ell/\mathrm{m^2}$).
(2) Sai: lu sơ bộ thông thường dùng lu bánh thép (ロードローラ) 10〜12 t, lu khoảng 2 lượt (1 lượt đi về), không phải lu bánh lốp.
(3) Sai: nhiệt độ lu sơ bộ thông thường là 110〜140℃; 90〜100℃ là quá thấp cho lu sơ bộ (nhiệt độ kết thúc lu thứ hai mới khoảng 70〜90℃).
(4) Sai: lu thứ hai thông thường dùng lu bánh lốp (タイヤローラ) 8〜20 t, cũng có khi dùng lu rung 6〜10 t; không phải lu bánh thép.
Từ vựng:
• タックコート: Lớp dính bám (tưới nhựa giữa các lớp)
• 散布量 (さんぷりょう): Lượng tưới
• 初転圧 (しょてんあつ): Lu sơ bộ (lu lần đầu)
• 二次転圧 (にじてんあつ): Lu thứ hai (lu chặt)
• タイヤローラ: Lu bánh lốp
• 振動ローラ (しんどうローラ): Lu rung',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 25);

-- No.26
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 26, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>維<rt>い</rt></ruby><ruby>持<rt>じ</rt></ruby><ruby>修<rt>しゅう</rt></ruby><ruby>繕<rt>ぜん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về phương pháp duy tu sửa chữa mặt đường bê tông nhựa dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>注<rt>ちゅう</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>面<rt>めん</rt></ruby>のわだち<ruby>掘<rt>ぼ</rt></ruby>れにシール<ruby>材<rt>ざい</rt></ruby>を<ruby>充<rt>じゅう</rt></ruby><ruby>塡<rt>てん</rt></ruby>する。", "vi": "Phương pháp bơm phun (注入工法) là chèn đầy vật liệu trám (sealant) vào vệt hằn lún bánh xe trên mặt đường."}, {"ja": "パッチング<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>局<rt>きょく</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>的<rt>てき</rt></ruby>なくぼみや<ruby>段<rt>だん</rt></ruby><ruby>差<rt>さ</rt></ruby><ruby>等<rt>とう</rt></ruby>に，<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>で<ruby>応<rt>おう</rt></ruby><ruby>急<rt>きゅう</rt></ruby><ruby>的<rt>てき</rt></ruby>に<ruby>充<rt>じゅう</rt></ruby><ruby>塡<rt>てん</rt></ruby>する。", "vi": "Phương pháp vá ổ gà (patching) là chèn đầy tạm thời bằng vật liệu mặt đường vào các chỗ lõm cục bộ, chỗ chênh cao v.v."}, {"ja": "<ruby>切<rt>せっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>路<rt>ろ</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>凸<rt>とつ</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>切<rt>せっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>除<rt>じょ</rt></ruby><ruby>去<rt>きょ</rt></ruby>して<ruby>不<rt>ふ</rt></ruby><ruby>陸<rt>りく</rt></ruby>や<ruby>段<rt>だん</rt></ruby><ruby>差<rt>さ</rt></ruby>を<ruby>解<rt>かい</rt></ruby><ruby>消<rt>しょう</rt></ruby>する。", "vi": "Phương pháp cào bóc (切削工法) là cắt bỏ các chỗ lồi v.v. trên mặt đường để xử lý mặt đường không bằng phẳng và chênh cao."}, {"ja": "オーバーレイ<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>既<rt>き</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>上<rt>じょう</rt></ruby>にタックコートを<ruby>行<rt>おこな</rt></ruby>い，アスファルト<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>重<rt>かさ</rt></ruby>ねる。", "vi": "Phương pháp thảm tăng cường (overlay) là tưới tack coat lên mặt đường hiện hữu rồi rải chồng hỗn hợp bê tông nhựa v.v. lên trên."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG phù hợp.
(1) Sai: 注入工法 là bơm vật liệu (vữa, nhựa…) vào khoảng rỗng dưới tấm bê tông / dưới mặt đường để lấp lỗ rỗng, chống lún. Việc chèn vật liệu trám vào vết nứt là phương pháp trám vết nứt (シール材注入工法 / ひび割れ充塡); vệt hằn lún bánh xe thì xử lý bằng cào bóc, thảm tăng cường v.v.
(2) Đúng: patching là xử lý tạm thời ổ gà, chỗ lõm, chênh cao cục bộ bằng vật liệu mặt đường.
(3) Đúng: cào bóc cắt bỏ chỗ lồi để khắc phục mặt đường lồi lõm, chênh cao.
(4) Đúng: overlay là tưới tack coat lên mặt đường cũ rồi rải thêm lớp hỗn hợp bê tông nhựa.
Từ vựng:
• 維持修繕 (いじしゅうぜん): Duy tu sửa chữa
• わだち掘れ (わだちぼれ): Vệt hằn lún bánh xe
• 充塡 (じゅうてん): Chèn đầy, lấp đầy
• 切削 (せっさく): Cào bóc, cắt gọt
• 不陸 (ふりく): Mặt không bằng phẳng',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 26);

-- No.27
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 27, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のコンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>特<rt>とく</rt></ruby><ruby>徴<rt>ちょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về đặc điểm của mặt đường bê tông xi măng dưới đây, mô tả nào PHÙ HỢP?',
  '[{"ja": "コンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>は，アスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>と<ruby>比<rt>くら</rt></ruby>べると，たわみ<ruby>性<rt>せい</rt></ruby>に<ruby>富<rt>と</rt></ruby>んでいる。", "vi": "Mặt đường bê tông xi măng so với mặt đường bê tông nhựa thì có tính mềm dẻo (khả năng uốn võng) cao hơn."}, {"ja": "コンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>は，<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>がしやすく，<ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の<ruby>収<rt>しゅう</rt></ruby><ruby>縮<rt>しゅく</rt></ruby>が<ruby>多<rt>おお</rt></ruby>いコンクリートを<ruby>用<rt>もち</rt></ruby>いる。", "vi": "Mặt đường bê tông xi măng dùng loại bê tông dễ thi công và co ngót nhiều trong thời gian bảo dưỡng."}, {"ja": "コンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>は，<ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>で<ruby>膨<rt>ぼう</rt></ruby><ruby>張<rt>ちょう</rt></ruby>・<ruby>収<rt>しゅう</rt></ruby><ruby>縮<rt>しゅく</rt></ruby>するため，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に<ruby>目<rt>め</rt></ruby><ruby>地<rt>じ</rt></ruby>が<ruby>不<rt>ふ</rt></ruby><ruby>要<rt>よう</rt></ruby>である。", "vi": "Mặt đường bê tông xi măng do giãn nở・co ngót theo thay đổi nhiệt độ nên thông thường không cần khe nối."}, {"ja": "コンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>は，トンネル<ruby>内<rt>ない</rt></ruby>や<ruby>急<rt>きゅう</rt></ruby>な<ruby>坂<rt>さか</rt></ruby><ruby>道<rt>みち</rt></ruby><ruby>等<rt>とう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられることが<ruby>多<rt>おお</rt></ruby>い。", "vi": "Mặt đường bê tông xi măng thường được dùng trong hầm, trên đường dốc v.v."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả PHÙ HỢP.
(1) Sai: mặt đường bê tông xi măng là mặt đường cứng, ít uốn võng; mặt đường bê tông nhựa mới là mặt đường mềm, có tính mềm dẻo.
(2) Sai: dùng bê tông khô (độ sụt nhỏ), co ngót ít; bê tông co ngót nhiều sẽ dễ nứt.
(3) Sai: chính vì giãn nở・co ngót theo nhiệt độ nên phải bố trí khe nối (khe co, khe giãn).
(4) Đúng: mặt đường bê tông bền, sáng màu, chịu mài mòn tốt nên hay dùng trong hầm và trên dốc gắt.
Từ vựng:
• コンクリート舗装 (コンクリートほそう): Mặt đường bê tông xi măng
• たわみ性 (たわみせい): Tính mềm dẻo, khả năng uốn võng
• 養生 (ようじょう): Bảo dưỡng
• 収縮 (しゅうしゅく): Co ngót
• 目地 (めじ): Khe nối',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 27);

-- No.28
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 28, '専門土木',
  'ダムに<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về đập (ダム) dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "ダム<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>準<rt>じゅん</rt></ruby><ruby>備<rt>び</rt></ruby><ruby>工<rt>こう</rt></ruby>は，ダム<ruby>本<rt>ほん</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>にとりかかるまでに<ruby>行<rt>おこな</rt></ruby>う<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>で，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>や<ruby>土<rt>ど</rt></ruby><ruby>捨<rt>すて</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>整<rt>せい</rt></ruby><ruby>備<rt>び</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>がある。", "vi": "Công tác chuẩn bị của công trình đập là các hạng mục làm trước khi bắt tay vào thi công thân đập, gồm làm đường công vụ, bãi thải đất v.v."}, {"ja": "ダム<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>転<rt>てん</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>工<rt>こう</rt></ruby>は，ダム<ruby>本<rt>ほん</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>実<rt>じつ</rt></ruby>に<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>するため，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>の<ruby>流<rt>なが</rt></ruby>れを<ruby>迂<rt>う</rt></ruby><ruby>回<rt>かい</rt></ruby>させるものである。", "vi": "Công trình dẫn dòng (転流工) của công trình đập là để chuyển hướng dòng sông trong suốt thời gian thi công, nhằm thi công thân đập một cách chắc chắn."}, {"ja": "グラウチング<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，ダムの<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>岩<rt>がん</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>弱<rt>じゃく</rt></ruby><ruby>部<rt>ぶ</rt></ruby>の<ruby>補<rt>ほ</rt></ruby><ruby>強<rt>きょう</rt></ruby>を<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>とした<ruby>最<rt>もっと</rt></ruby>も<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>な<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp phụt vữa (グラウチング) là phương pháp xử lý nền phổ biến nhất, nhằm gia cố các chỗ yếu của nền đá móng đập."}, {"ja": "RCD <ruby>用<rt>よう</rt></ruby>コンクリートは，<ruby>単<rt>たん</rt></ruby><ruby>位<rt>い</rt></ruby>セメント<ruby>量<rt>りょう</rt></ruby>が<ruby>多<rt>おお</rt></ruby>く，<ruby>水<rt>すい</rt></ruby><ruby>和<rt>わ</rt></ruby><ruby>熱<rt>ねつ</rt></ruby>をおさえ，ひび<ruby>割<rt>わ</rt></ruby>れを<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>する<ruby>超<rt>ちょう</rt></ruby><ruby>硬<rt>かた</rt></ruby><ruby>練<rt>ね</rt></ruby>りコンクリートである。", "vi": "Bê tông RCD là bê tông siêu khô có lượng xi măng đơn vị nhiều, kìm hãm nhiệt thủy hóa và chống nứt."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(1) Đúng: công tác chuẩn bị gồm đường công vụ, bãi thải, hệ thống điện nước, nhà xưởng… làm trước khi thi công thân đập.
(2) Đúng: dẫn dòng (đường hầm dẫn dòng, đê quây…) chuyển dòng sông ra ngoài khu vực thi công trong suốt thời gian thi công.
(3) Đúng: phụt vữa (グラウチング) là phương pháp xử lý nền phổ biến nhất, gia cố và chống thấm cho chỗ yếu của nền đá.
(4) Sai: bê tông RCD là bê tông siêu khô có lượng xi măng đơn vị ÍT, nhờ đó giảm nhiệt thủy hóa và hạn chế nứt; lượng xi măng nhiều sẽ làm tăng nhiệt thủy hóa.
Từ vựng:
• 準備工 (じゅんびこう): Công tác chuẩn bị
• 転流工 (てんりゅうこう): Công trình dẫn dòng
• 基礎処理 (きそしょり): Xử lý nền móng
• 単位セメント量 (たんいセメントりょう): Lượng xi măng đơn vị (kg/m³)
• 水和熱 (すいわねつ): Nhiệt thủy hóa
• 超硬練り (ちょうかたねり): Siêu khô (độ sụt bằng 0)',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 28);

-- No.29
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 29, '専門土木',
  'トンネルの<ruby>山<rt>さん</rt></ruby><ruby>岳<rt>がく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>における<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về đào trong phương pháp thi công hầm vùng núi (NATM) dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>導<rt>どう</rt></ruby><ruby>坑<rt>こう</rt></ruby><ruby>先<rt>せん</rt></ruby><ruby>進<rt>しん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，トンネル<ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>を<ruby>数<rt>すう</rt></ruby><ruby>個<rt>こ</rt></ruby>の<ruby>小<rt>ちい</rt></ruby>さな<ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>に<ruby>分<rt>わ</rt></ruby>け<ruby>徐<rt>じょ</rt></ruby><ruby>々<rt>じょ</rt></ruby>に<ruby>切<rt>き</rt></ruby>り<ruby>拡<rt>ひろ</rt></ruby>げていく<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp đào hầm dẫn trước (導坑先進工法) là phương pháp chia mặt cắt hầm thành vài mặt cắt nhỏ rồi mở rộng dần."}, {"ja": "ベンチカット<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，トンネル<ruby>全<rt>ぜん</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>を<ruby>一<rt>いち</rt></ruby><ruby>度<rt>ど</rt></ruby>に<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp đào bậc thang (ベンチカット工法) là phương pháp đào toàn bộ mặt cắt hầm trong một lần."}, {"ja": "<ruby>発<rt>はっ</rt></ruby><ruby>破<rt>ぱ</rt></ruby><ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>は，<ruby>地<rt>じ</rt></ruby><ruby>山<rt>やま</rt></ruby>にせん<ruby>孔<rt>こう</rt></ruby>して，その<ruby>孔<rt>こう</rt></ruby><ruby>内<rt>ない</rt></ruby>にダイナマイト<ruby>等<rt>とう</rt></ruby>の<ruby>爆<rt>ばく</rt></ruby><ruby>薬<rt>やく</rt></ruby>を<ruby>装<rt>そう</rt></ruby><ruby>填<rt>てん</rt></ruby>し<ruby>爆<rt>ばく</rt></ruby><ruby>破<rt>は</rt></ruby>させて<ruby>地<rt>じ</rt></ruby><ruby>山<rt>やま</rt></ruby>を<ruby>切<rt>き</rt></ruby>り<ruby>崩<rt>くず</rt></ruby>す<ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>である。", "vi": "Đào bằng nổ mìn là phương thức khoan lỗ vào khối đá, nạp thuốc nổ như dynamite v.v. vào lỗ rồi cho nổ để phá vỡ khối đá."}, {"ja": "<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>は，<ruby>全<rt>ぜん</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>機<rt>き</rt></ruby>やブーム<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>自<rt>じ</rt></ruby><ruby>由<rt>ゆう</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>機<rt>き</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いて<ruby>岩<rt>がん</rt></ruby><ruby>石<rt>せき</rt></ruby>を<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>する<ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>である。", "vi": "Đào bằng máy là phương thức đào đá bằng các máy đào mặt cắt tự do như máy đào toàn mặt cắt, máy đào cần (boom) v.v."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(1) Đúng: đào hầm dẫn trước chia mặt cắt thành vài hầm nhỏ, đào trước rồi mở rộng dần; dùng cho địa chất yếu.
(2) Sai: ベンチカット工法 chia mặt cắt thành phần trên (bậc trên) và phần dưới (bậc dưới) để đào lệch nhau. Đào toàn bộ mặt cắt trong một lần là phương pháp đào toàn mặt cắt (全断面工法).
(3) Đúng: đào nổ mìn = khoan lỗ, nạp thuốc nổ, cho nổ phá đá.
(4) Đúng: đào bằng máy dùng máy đào toàn mặt cắt (TBM) hoặc máy đào mặt cắt tự do như máy đào cần.
Từ vựng:
• 山岳工法 (さんがくこうほう): Phương pháp thi công hầm vùng núi
• 導坑 (どうこう): Hầm dẫn
• ベンチカット工法 (ベンチカットこうほう): Phương pháp đào bậc thang
• 全断面 (ぜんだんめん): Toàn bộ mặt cắt
• 発破 (はっぱ): Nổ mìn',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 29);

-- No.30
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 30, '専門土木',
  '<ruby>海<rt>かい</rt></ruby><ruby>岸<rt>がん</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>形<rt>けい</rt></ruby><ruby>式<rt>しき</rt></ruby>の<ruby>特<rt>とく</rt></ruby><ruby>徴<rt>ちょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về đặc điểm các dạng đê biển dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>傾<rt>けい</rt></ruby><ruby>斜<rt>しゃ</rt></ruby><ruby>型<rt>がた</rt></ruby>は，<ruby>比<rt>ひ</rt></ruby><ruby>較<rt>かく</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby>な<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>で，<ruby>堤<rt>てい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>が<ruby>容<rt>よう</rt></ruby><ruby>易<rt>い</rt></ruby>に<ruby>得<rt>え</rt></ruby>られない<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>に<ruby>適<rt>てき</rt></ruby>している。", "vi": "Dạng mái nghiêng phù hợp với nền tương đối yếu và trường hợp khó kiếm được đất đắp thân đê."}, {"ja": "<ruby>緩<rt>かん</rt></ruby><ruby>傾<rt>けい</rt></ruby><ruby>斜<rt>しゃ</rt></ruby><ruby>型<rt>がた</rt></ruby>は，<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>地<rt>ち</rt></ruby>が<ruby>広<rt>ひろ</rt></ruby>く<ruby>得<rt>え</rt></ruby>られる<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>や，<ruby>海<rt>かい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>浴<rt>よく</rt></ruby><ruby>場<rt>じょう</rt></ruby><ruby>等<rt>とう</rt></ruby>に<ruby>利<rt>り</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>に<ruby>適<rt>てき</rt></ruby>している。", "vi": "Dạng mái thoải phù hợp với trường hợp có đủ quỹ đất rộng cho đê hoặc khi dùng làm bãi tắm biển v.v."}, {"ja": "<ruby>直<rt>ちょく</rt></ruby><ruby>立<rt>りつ</rt></ruby><ruby>型<rt>がた</rt></ruby>は，<ruby>比<rt>ひ</rt></ruby><ruby>較<rt>かく</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>良<rt>りょう</rt></ruby><ruby>好<rt>こう</rt></ruby>な<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>で，<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>地<rt>ち</rt></ruby>が<ruby>容<rt>よう</rt></ruby><ruby>易<rt>い</rt></ruby>に<ruby>得<rt>え</rt></ruby>られない<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>に<ruby>適<rt>てき</rt></ruby>している。", "vi": "Dạng tường đứng phù hợp với nền tương đối tốt và trường hợp khó có được quỹ đất cho đê."}, {"ja": "<ruby>混<rt>こん</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>型<rt>がた</rt></ruby>は，<ruby>水<rt>すい</rt></ruby><ruby>深<rt>しん</rt></ruby>が<ruby>割<rt>わり</rt></ruby><ruby>合<rt>あい</rt></ruby>に<ruby>深<rt>ふか</rt></ruby>く，<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>が<ruby>比<rt>ひ</rt></ruby><ruby>較<rt>かく</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby>な<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>に<ruby>適<rt>てき</rt></ruby>している。", "vi": "Dạng hỗn hợp phù hợp với trường hợp nước khá sâu và nền tương đối yếu."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG phù hợp.
(1) Sai: dạng mái nghiêng (傾斜型) phù hợp với nền tương đối yếu và khi DỄ kiếm được đất đắp thân đê (cần nhiều đất, chiếm nhiều diện tích).
(2) Đúng: dạng mái thoải (緩傾斜型) cần nhiều đất, phù hợp khi có quỹ đất rộng hoặc kết hợp làm bãi tắm, khu vui chơi ven biển.
(3) Đúng: dạng tường đứng (直立型) chiếm ít diện tích nhưng tải trọng tập trung nên cần nền tương đối tốt.
(4) Đúng: dạng hỗn hợp (混成型: tường đứng trên ụ mái nghiêng) phù hợp khi nước khá sâu và nền tương đối yếu.
Từ vựng:
• 海岸堤防 (かいがんていぼう): Đê biển
• 傾斜型 (けいしゃがた): Dạng mái nghiêng
• 緩傾斜型 (かんけいしゃがた): Dạng mái thoải
• 直立型 (ちょくりつがた): Dạng tường đứng
• 混成型 (こんせいがた): Dạng hỗn hợp
• 堤防用地 (ていぼうようち): Quỹ đất xây đê',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 30);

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
