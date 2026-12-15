-- =====================================================================
-- Dekiru 2kyu — 令和5年度 後期 (Reiwa 5 - Kỳ sau) · R5-2 · No.1 ～ No.61
-- Nguồn: 2q-doboku-r5-koki-mondai.pdf + 2q-doboku-r5-koki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.1→2, No.2→4, No.3→2, No.4→3, No.5→2, No.6→2, No.7→4, No.8→3, No.9→4, No.10→1, No.11→3, No.12→3, No.13→1, No.14→3, No.15→1, No.16→3, No.17→4, No.18→2, No.19→4, No.20→3, No.21→1, No.22→3, No.23→1, No.24→2, No.25→4, No.26→2, No.27→1, No.28→1, No.29→2, No.30→3, No.31→2, No.32→3, No.33→2, No.34→3, No.35→4, No.36→1, No.37→4, No.38→1, No.39→2, No.40→2, No.41→3, No.42→3, No.43→3, No.44→4, No.45→4, No.46→1, No.47→4, No.48→4, No.49→1, No.50→2, No.51→2, No.52→2, No.53→3, No.54→1, No.55→1, No.56→4, No.57→1, No.58→1, No.59→3, No.60→4, No.61→3
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn. Không đụng đề khác.
-- INSERT: đề chỉ tạo nếu chưa có; câu chỉ thêm nếu (exam_id, question_number) chưa tồn tại.
-- Ảnh: No.31, No.43, No.45, No.57 → cần upload (extract_figures.py --exam R5-2 --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select '令和5年度 後期 (Reiwa 5 - Kỳ sau)', 'R5-2', '2kyu', '1次', 61, 130, true, 7
where not exists (select 1 from public.exams where year_label = 'R5-2');

-- No.1
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 1, '土木一般',
  '「<ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>」と「<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>」に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。
［<ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>］［<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>］',
  'Trong các tổ hợp "loại công tác đất" và "máy sử dụng" sau đây, tổ hợp nào KHÔNG phù hợp?
[Loại công tác đất] [Máy sử dụng]',
  '[{"ja": "<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>・<ruby>積<rt>つみ</rt></ruby><ruby>込<rt>こ</rt></ruby>み　…　クラムシェル", "vi": "Đào, xúc lên xe … Máy đào gầu ngoạm (clamshell)"}, {"ja": "さく<ruby>岩<rt>がん</rt></ruby>　…　モータグレーダ", "vi": "Khoan phá đá … Máy san tự hành (motor grader)"}, {"ja": "<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げ　…　バックホゥ", "vi": "Hoàn thiện mái dốc … Máy đào gầu nghịch (backhoe)"}, {"ja": "<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め　…　タイヤローラ", "vi": "Đầm nén … Lu bánh lốp (tire roller)"}]'::jsonb,
  1,
  'Đáp án (2) là tổ hợp không phù hợp.
(2) Sai: máy san tự hành (モータグレーダ) dùng để san phẳng, rải đất, hoàn thiện mặt đường, đào rãnh biên — không dùng để khoan phá đá. Khoan phá đá (さく岩) dùng máy khoan đá như ブレーカ, クローラドリル, ドリルジャンボ.
(1) Đúng: gầu ngoạm (クラムシェル) đào thẳng đứng xuống sâu ở chỗ hẹp (hố móng, giếng) và xúc đất lên xe.
(3) Đúng: máy đào gầu nghịch (バックホゥ) được dùng để gọt, hoàn thiện mái dốc (法面仕上げ) và đào ở vị trí thấp hơn chỗ máy đứng.
(4) Đúng: lu bánh lốp (タイヤローラ) dùng để đầm nén đất đắp, lớp móng đường và hỗn hợp bê tông nhựa.
Từ vựng:
• 土工作業 (どこうさぎょう): Công tác đất
• 掘削 (くっさく): Đào
• 積込み (つみこみ): Xúc lên xe
• 法面仕上げ (のりめんしあげ): Hoàn thiện mái dốc
• 締固め (しめかため): Đầm nén',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 1);

-- No.2
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 2, '土木一般',
  '<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>工<rt>こう</rt></ruby>の「<ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>」とその「<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>」の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<ruby>次<rt>つぎ</rt></ruby>のうち<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。
［<ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>］［<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>］',
  'Trong các tổ hợp "loại công trình" và "mục đích" của công tác bảo vệ mái dốc sau đây, tổ hợp nào KHÔNG phù hợp?
[Loại công trình] [Mục đích]',
  '[{"ja": "<ruby>種<rt>しゅ</rt></ruby><ruby>子<rt>し</rt></ruby><ruby>吹<rt>ふき</rt></ruby><ruby>付<rt>つ</rt></ruby>け<ruby>工<rt>こう</rt></ruby>　…　<ruby>凍<rt>とう</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>崩<rt>ほう</rt></ruby><ruby>落<rt>らく</rt></ruby>の<ruby>抑<rt>よく</rt></ruby><ruby>制<rt>せい</rt></ruby>", "vi": "Phun hạt giống … Hạn chế sạt lở do đóng băng (băng giá nâng đất)"}, {"ja": "ブロック<ruby>積<rt>づみ</rt></ruby><ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby><ruby>工<rt>こう</rt></ruby>　…　<ruby>土<rt>ど</rt></ruby><ruby>圧<rt>あつ</rt></ruby>に<ruby>対<rt>たい</rt></ruby><ruby>抗<rt>こう</rt></ruby>して<ruby>崩<rt>ほう</rt></ruby><ruby>壊<rt>かい</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Tường chắn xếp khối … Chống lại áp lực đất để ngăn sạt lở"}, {"ja": "モルタル<ruby>吹<rt>ふき</rt></ruby><ruby>付<rt>つ</rt></ruby>け<ruby>工<rt>こう</rt></ruby>　…　<ruby>表<rt>ひょう</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>の<ruby>浸<rt>しん</rt></ruby><ruby>透<rt>とう</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Phun vữa … Ngăn nước chảy tràn bề mặt thấm vào"}, {"ja": "<ruby>筋<rt>すじ</rt></ruby><ruby>芝<rt>しば</rt></ruby><ruby>工<rt>こう</rt></ruby>　…　<ruby>切<rt>きり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>浸<rt>しん</rt></ruby><ruby>食<rt>しょく</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Trồng cỏ theo dải (筋芝工) … Chống xói mòn bề mặt mái đào"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp không phù hợp.
(4) Sai: trồng cỏ theo dải (筋芝工) là cài các dải cỏ theo phương ngang vào từng lớp khi đắp đất, nên chỉ áp dụng cho mái đất ĐẮP (盛土面) để chống xói mòn; mái đào (切土面) không thể làm cách này — mái đào dùng trồng cỏ tấm phủ kín (張芝工) hoặc phun hạt giống.
(1) Đúng: phun hạt giống (種子吹付け工) là công trình bảo vệ bằng thực vật, nhằm chống xói mòn bề mặt và hạn chế sạt lở bề mặt do băng giá nâng đất (凍上崩落).
(2) Đúng: tường chắn xếp khối (ブロック積擁壁工) là công trình kết cấu, chống lại áp lực đất để ngăn mái dốc sụp đổ.
(3) Đúng: phun vữa (モルタル吹付け工) phủ kín mặt mái dốc để ngăn nước mặt thấm vào và chống phong hoá.
Từ vựng:
• 法面保護工 (のりめんほごこう): Công tác bảo vệ mái dốc
• 種子吹付け工 (しゅしふきつけこう): Phun hạt giống
• 凍上 (とうじょう): Băng giá nâng đất
• 筋芝工 (すじしばこう): Trồng cỏ theo dải
• 切土 (きりど): Đất đào',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 2);

-- No.3
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 3, '土木一般',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>として<ruby>望<rt>のぞ</rt></ruby>ましい<ruby>条<rt>じょう</rt></ruby><ruby>件<rt>けん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về điều kiện mong muốn của vật liệu đất đắp trong công tác đất làm đường, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>のトラフィカビリティーが<ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>しやすいこと。", "vi": "Dễ đảm bảo khả năng di chuyển (trafficability) của máy xây dựng."}, {"ja": "<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>後<rt>ご</rt></ruby>の<ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きく，<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>保<rt>たも</rt></ruby>てること。", "vi": "Tính nén lún sau khi đầm lớn, giữ được ổn định của nền đắp."}, {"ja": "<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>しが<ruby>容<rt>よう</rt></ruby><ruby>易<rt>い</rt></ruby>で<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>後<rt>ご</rt></ruby>のせん<ruby>断<rt>だん</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>が<ruby>高<rt>たか</rt></ruby>いこと。", "vi": "Dễ san rải và cường độ chống cắt sau khi đầm cao."}, {"ja": "<ruby>雨<rt>う</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>浸<rt>しん</rt></ruby><ruby>食<rt>しょく</rt></ruby>に<ruby>強<rt>つよ</rt></ruby>く，<ruby>吸<rt>きゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>による<ruby>膨<rt>ぼう</rt></ruby><ruby>潤<rt>じゅん</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>低<rt>ひく</rt></ruby>いこと。", "vi": "Chống xói mòn do nước mưa tốt, tính trương nở do hút nước thấp."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không phù hợp.
(2) Sai: vật liệu đắp tốt phải có tính nén lún sau khi đầm NHỎ (圧縮性が小さい). Tính nén lún lớn làm nền đắp lún nhiều sau khi thi công, không giữ được ổn định.
(1) Đúng: vật liệu đắp cần cho máy thi công đi lại được (トラフィカビリティー) trên mặt đắp.
(3) Đúng: dễ san rải và sau khi đầm có cường độ chống cắt (せん断強度) cao là điều kiện mong muốn.
(4) Đúng: vật liệu khó bị nước mưa xói mòn, ít trương nở khi hút nước là vật liệu tốt.
Từ vựng:
• 盛土材料 (もりどざいりょう): Vật liệu đất đắp
• 圧縮性 (あっしゅくせい): Tính nén lún
• せん断強度 (せんだんきょうど): Cường độ chống cắt
• 敷均し (しきならし): San rải
• 膨潤性 (ぼうじゅんせい): Tính trương nở',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 3);

-- No.4
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 4, '土木一般',
  '<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>における<ruby>次<rt>つぎ</rt></ruby>の<ruby>改<rt>かい</rt></ruby><ruby>良<rt>りょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>のうち，<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>するもの</strong>はどれか。',
  'Trong các phương pháp cải tạo nền đất yếu sau đây, phương pháp nào THUỘC nhóm phương pháp đầm chặt (締固め工法)?',
  '[{"ja": "ウェルポイント<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp giếng kim (well point)"}, {"ja": "<ruby>石<rt>せっ</rt></ruby><ruby>灰<rt>かい</rt></ruby>パイル<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp cọc vôi"}, {"ja": "バイブロフローテーション<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp đầm rung (vibroflotation)"}, {"ja": "プレローディング<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp gia tải trước (preloading)"}]'::jsonb,
  2,
  'Đáp án (3) là phương pháp đầm chặt.
(3) Đúng: phương pháp vibroflotation (バイブロフローテーション工法) đưa thiết bị rung kèm tia nước vào nền cát rời, vừa rung vừa bổ sung vật liệu để làm chặt nền → thuộc nhóm đầm chặt (締固め工法).
(1) Sai: giếng kim (ウェルポイント工法) là phương pháp hạ mực nước ngầm (地下水位低下工法).
(2) Sai: cọc vôi (石灰パイル工法) là phương pháp gia cố/ổn định bằng vôi sống, hút nước và trương nở (固結工法).
(4) Sai: gia tải trước (プレローディング工法) là phương pháp gia tải (載荷工法), cho nền lún và cố kết trước.
Từ vựng:
• 軟弱地盤 (なんじゃくじばん): Nền đất yếu
• 改良工法 (かいりょうこうほう): Phương pháp cải tạo
• 締固め工法 (しめかためこうほう): Phương pháp đầm chặt
• 石灰 (せっかい): Vôi
• 載荷工法 (さいかこうほう): Phương pháp gia tải',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 4);

-- No.5
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 5, '土木一般',
  'コンクリートで<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>される<ruby>骨<rt>こつ</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>性<rt>せい</rt></ruby><ruby>質<rt>しつ</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về tính chất của cốt liệu dùng trong bê tông, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "すりへり<ruby>減<rt>げん</rt></ruby><ruby>量<rt>りょう</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きい<ruby>骨<rt>こつ</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いると，コンクリートのすりへり<ruby>抵<rt>てい</rt></ruby><ruby>抗<rt>こう</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>低<rt>てい</rt></ruby><ruby>下<rt>か</rt></ruby>する。", "vi": "Dùng cốt liệu có độ hao mòn (mài mòn) lớn thì khả năng chống mài mòn của bê tông giảm."}, {"ja": "<ruby>骨<rt>こつ</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>粗<rt>そ</rt></ruby><ruby>粒<rt>りゅう</rt></ruby><ruby>率<rt>りつ</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きいほど，<ruby>粒<rt>りゅう</rt></ruby><ruby>度<rt>ど</rt></ruby>が<ruby>細<rt>こま</rt></ruby>かい。", "vi": "Mô đun độ lớn (粗粒率) của cốt liệu càng lớn thì cấp phối hạt càng mịn."}, {"ja": "<ruby>骨<rt>こつ</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>粒<rt>りゅう</rt></ruby><ruby>形<rt>けい</rt></ruby>は，<ruby>扁<rt>へん</rt></ruby><ruby>平<rt>ぺい</rt></ruby>や<ruby>細<rt>ほそ</rt></ruby><ruby>長<rt>なが</rt></ruby>よりも<ruby>球<rt>きゅう</rt></ruby><ruby>形<rt>けい</rt></ruby>がよい。", "vi": "Hình dạng hạt cốt liệu dạng tròn (cầu) tốt hơn dạng dẹt hay dài."}, {"ja": "<ruby>骨<rt>こつ</rt></ruby><ruby>材<rt>ざい</rt></ruby>に<ruby>有<rt>ゆう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>不<rt>ふ</rt></ruby><ruby>純<rt>じゅん</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>が<ruby>多<rt>おお</rt></ruby>く<ruby>混<rt>こん</rt></ruby><ruby>入<rt>にゅう</rt></ruby>していると，コンクリートの<ruby>凝<rt>ぎょう</rt></ruby><ruby>結<rt>けつ</rt></ruby>や<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>等<rt>など</rt></ruby>に<ruby>悪<rt>あく</rt></ruby><ruby>影<rt>えい</rt></ruby><ruby>響<rt>きょう</rt></ruby>を<ruby>及<rt>およ</rt></ruby>ぼす。", "vi": "Cốt liệu lẫn nhiều tạp chất hữu cơ sẽ ảnh hưởng xấu đến sự đông kết, cường độ … của bê tông."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không phù hợp.
(2) Sai: mô đun độ lớn (粗粒率, F.M.) càng LỚN thì cốt liệu càng THÔ (粒度が粗い); càng nhỏ thì càng mịn.
(1) Đúng: cốt liệu có độ hao mòn (すりへり減量) lớn là cốt liệu yếu, làm bê tông kém chống mài mòn.
(3) Đúng: hạt tròn, gần dạng cầu cho tính công tác tốt và ít lỗ rỗng hơn hạt dẹt, dài.
(4) Đúng: tạp chất hữu cơ cản trở sự đông kết, phát triển cường độ của xi măng.
Từ vựng:
• 骨材 (こつざい): Cốt liệu
• 粗粒率 (そりゅうりつ): Mô đun độ lớn
• 粒度 (りゅうど): Cấp phối hạt
• 粒形 (りゅうけい): Hình dạng hạt
• 有機不純物 (ゆうきふじゅんぶつ): Tạp chất hữu cơ',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 5);

-- No.6
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 6, '土木一般',
  'コンクリートの<ruby>配<rt>はい</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về thiết kế cấp phối bê tông, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>みの<ruby>最<rt>さい</rt></ruby><ruby>小<rt>しょう</rt></ruby>スランプの<ruby>目<rt>め</rt></ruby><ruby>安<rt>やす</rt></ruby>は，<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>最<rt>さい</rt></ruby><ruby>小<rt>しょう</rt></ruby>あきが<ruby>小<rt>ちい</rt></ruby>さいほど，<ruby>大<rt>おお</rt></ruby>きくなるように<ruby>定<rt>さだ</rt></ruby>める。", "vi": "Độ sụt tối thiểu khi đổ được xác định sao cho khoảng hở tối thiểu giữa các thanh thép càng nhỏ thì càng lớn."}, {"ja": "<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>みの<ruby>最<rt>さい</rt></ruby><ruby>小<rt>しょう</rt></ruby>スランプの<ruby>目<rt>め</rt></ruby><ruby>安<rt>やす</rt></ruby>は，<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>高<rt>たか</rt></ruby>さが<ruby>大<rt>おお</rt></ruby>きいほど，<ruby>小<rt>ちい</rt></ruby>さくなるように<ruby>定<rt>さだ</rt></ruby>める。", "vi": "Độ sụt tối thiểu khi đổ được xác định sao cho chiều cao thao tác đầm càng lớn thì càng nhỏ."}, {"ja": "<ruby>単<rt>たん</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>量<rt>りょう</rt></ruby>は，<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>が<ruby>可<rt>か</rt></ruby><ruby>能<rt>のう</rt></ruby>な<ruby>範<rt>はん</rt></ruby><ruby>囲<rt>い</rt></ruby><ruby>内<rt>ない</rt></ruby>で，できるだけ<ruby>少<rt>すく</rt></ruby>なくなるように<ruby>定<rt>さだ</rt></ruby>める。", "vi": "Lượng nước đơn vị được xác định càng ít càng tốt trong phạm vi có thể thi công."}, {"ja": "<ruby>細<rt>さい</rt></ruby><ruby>骨<rt>こつ</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>率<rt>りつ</rt></ruby>は，<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>が<ruby>可<rt>か</rt></ruby><ruby>能<rt>のう</rt></ruby>な<ruby>範<rt>はん</rt></ruby><ruby>囲<rt>い</rt></ruby><ruby>内<rt>ない</rt></ruby>で，<ruby>単<rt>たん</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>量<rt>りょう</rt></ruby>ができるだけ<ruby>少<rt>すく</rt></ruby>なくなるように<ruby>定<rt>さだ</rt></ruby>める。", "vi": "Tỷ lệ cốt liệu mịn được xác định sao cho lượng nước đơn vị càng ít càng tốt trong phạm vi có thể thi công."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không phù hợp.
(2) Sai: chiều cao thao tác đầm (締固め作業高さ) càng lớn thì việc đầm càng khó, nên độ sụt tối thiểu phải càng LỚN (không phải nhỏ).
(1) Đúng: khoảng hở tối thiểu giữa cốt thép (鋼材の最小あき) càng nhỏ thì bê tông càng khó lọt qua, nên cần độ sụt lớn hơn.
(3) Đúng: lượng nước đơn vị (単位水量) càng ít thì bê tông càng ít co ngót, bền hơn — nên lấy ít nhất trong phạm vi thi công được.
(4) Đúng: tỷ lệ cốt liệu mịn (細骨材率) được chọn sao cho lượng nước đơn vị nhỏ nhất trong phạm vi thi công được.
Từ vựng:
• 配合設計 (はいごうせっけい): Thiết kế cấp phối
• 最小スランプ (さいしょうスランプ): Độ sụt tối thiểu
• 単位水量 (たんいすいりょう): Lượng nước đơn vị
• 細骨材率 (さいこつざいりつ): Tỷ lệ cốt liệu mịn
• 目安 (めやす): Mức tiêu chuẩn tham khảo',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 6);

-- No.7
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 7, '土木一般',
  'フレッシュコンクリートに<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về bê tông tươi, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "コンシステンシーとは，<ruby>変<rt>へん</rt></ruby><ruby>形<rt>けい</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>流<rt>りゅう</rt></ruby><ruby>動<rt>どう</rt></ruby>に<ruby>対<rt>たい</rt></ruby>する<ruby>抵<rt>てい</rt></ruby><ruby>抗<rt>こう</rt></ruby><ruby>性<rt>せい</rt></ruby>である。", "vi": "Độ đặc (consistency) là khả năng chống lại biến dạng hoặc sự chảy."}, {"ja": "レイタンスとは，コンクリート<ruby>表<rt>ひょう</rt></ruby><ruby>面<rt>めん</rt></ruby>に<ruby>水<rt>みず</rt></ruby>とともに<ruby>浮<rt>う</rt></ruby>かび<ruby>上<rt>あ</rt></ruby>がって<ruby>沈<rt>ちん</rt></ruby><ruby>殿<rt>でん</rt></ruby>する<ruby>物<rt>ぶっ</rt></ruby><ruby>質<rt>しつ</rt></ruby>である。", "vi": "Váng xi măng (laitance) là chất nổi lên bề mặt bê tông cùng với nước rồi lắng đọng lại."}, {"ja": "<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby><ruby>分<rt>ぶん</rt></ruby><ruby>離<rt>り</rt></ruby><ruby>抵<rt>てい</rt></ruby><ruby>抗<rt>こう</rt></ruby><ruby>性<rt>せい</rt></ruby>とは，コンクリート<ruby>中<rt>ちゅう</rt></ruby>の<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>が<ruby>分<rt>ぶん</rt></ruby><ruby>離<rt>り</rt></ruby>することに<ruby>対<rt>たい</rt></ruby>する<ruby>抵<rt>てい</rt></ruby><ruby>抗<rt>こう</rt></ruby><ruby>性<rt>せい</rt></ruby>である。", "vi": "Khả năng chống phân tầng là khả năng chống lại sự phân tách của các vật liệu trong bê tông."}, {"ja": "ブリーディングとは，<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby>から<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げまでの<ruby>一<rt>いち</rt></ruby><ruby>連<rt>れん</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>のしやすさである。", "vi": "Tách nước (bleeding) là mức độ dễ dàng của chuỗi công việc từ vận chuyển đến hoàn thiện."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả không phù hợp.
(4) Sai: "mức độ dễ dàng của chuỗi công việc từ vận chuyển đến hoàn thiện" là định nghĩa tính công tác (ワーカビリティー). Tách nước (ブリーディング) là hiện tượng nước trộn tách ra và nổi lên bề mặt bê tông do vật liệu rắn lắng xuống.
(1) Đúng: độ đặc (コンシステンシー) là khả năng chống biến dạng hoặc chảy, thường biểu thị bằng độ sụt.
(2) Đúng: váng xi măng (レイタンス) là lớp chất mịn nổi lên cùng nước tách và lắng trên bề mặt; phải loại bỏ trước khi đổ lớp tiếp theo.
(3) Đúng: khả năng chống phân tầng (材料分離抵抗性) đúng như mô tả.
Từ vựng:
• 流動 (りゅうどう): Sự chảy
• 抵抗性 (ていこうせい): Khả năng chống lại
• 沈殿 (ちんでん): Lắng đọng
• 材料分離 (ざいりょうぶんり): Phân tầng vật liệu
• 運搬 (うんぱん): Vận chuyển',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 7);

-- No.8
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 8, '土木一般',
  '<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về ván khuôn, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>面<rt>めん</rt></ruby>には，<ruby>剥<rt>はく</rt></ruby><ruby>離<rt>り</rt></ruby><ruby>剤<rt>ざい</rt></ruby>を<ruby>塗<rt>と</rt></ruby><ruby>布<rt>ふ</rt></ruby>することを<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>とする。", "vi": "Về nguyên tắc, mặt trong ván khuôn được bôi chất chống dính."}, {"ja": "コンクリートの<ruby>側<rt>そく</rt></ruby><ruby>圧<rt>あつ</rt></ruby>は，コンクリート<ruby>条<rt>じょう</rt></ruby><ruby>件<rt>けん</rt></ruby>や<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>条<rt>じょう</rt></ruby><ruby>件<rt>けん</rt></ruby>により<ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>する。", "vi": "Áp lực ngang của bê tông thay đổi theo điều kiện bê tông và điều kiện thi công."}, {"ja": "<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby>は，<ruby>取<rt>と</rt></ruby>り<ruby>外<rt>はず</rt></ruby>しやすい<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>から<ruby>外<rt>はず</rt></ruby>していくことを<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>とする。", "vi": "Về nguyên tắc, ván khuôn được tháo từ chỗ dễ tháo trước."}, {"ja": "コンクリートのかどには，<ruby>特<rt>とく</rt></ruby>に<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby>がなくても<ruby>面<rt>めん</rt></ruby><ruby>取<rt>と</rt></ruby>りができる<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>とする。", "vi": "Ở các góc cạnh bê tông, dù không có chỉ định đặc biệt, vẫn làm kết cấu để có thể vát góc."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả không phù hợp.
(3) Sai: thứ tự tháo ván khuôn về nguyên tắc là tháo trước các bộ phận chịu tải trọng ít (như ván khuôn đứng của tường, cột, mặt bên dầm), sau đó mới tháo các bộ phận chịu tải trọng lớn (đáy dầm, sàn) — không phải theo chỗ "dễ tháo".
(1) Đúng: bôi chất chống dính (剥離剤) để dễ tháo và bảo vệ bề mặt bê tông.
(2) Đúng: áp lực ngang (側圧) phụ thuộc tốc độ đổ, chiều cao đổ, nhiệt độ, độ sụt, cách đầm….
(4) Đúng: góc bê tông dễ sứt mẻ nên dù không có chỉ định vẫn làm ván khuôn để vát góc (面取り).
Từ vựng:
• 型枠 (かたわく): Ván khuôn
• 剥離剤 (はくりざい): Chất chống dính
• 側圧 (そくあつ): Áp lực ngang
• 取り外し (とりはずし): Tháo dỡ
• 面取り (めんとり): Vát góc',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 8);

-- No.9
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 9, '土木一般',
  '<ruby>既<rt>き</rt></ruby><ruby>製<rt>せい</rt></ruby><ruby>杭<rt>ぐい</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả sau về thi công cọc chế tạo sẵn, mô tả nào PHÙ HỢP?',
  '[{"ja": "<ruby>打<rt>だ</rt></ruby><ruby>撃<rt>げき</rt></ruby>による<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>杭<rt>くい</rt></ruby><ruby>打<rt>う</rt></ruby>ちハンマとしてバイブロハンマが<ruby>用<rt>もち</rt></ruby>いられている。", "vi": "Phương pháp đóng dùng búa rung (vibro hammer) làm búa đóng cọc."}, {"ja": "<ruby>中<rt>なか</rt></ruby><ruby>掘<rt>ぼ</rt></ruby>り<ruby>杭<rt>ぐい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，あらかじめ<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>に<ruby>穴<rt>あな</rt></ruby>をあけておき<ruby>既<rt>き</rt></ruby><ruby>製<rt>せい</rt></ruby><ruby>杭<rt>ぐい</rt></ruby>を<ruby>挿<rt>そう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>する。", "vi": "Phương pháp khoan trong lòng cọc là khoan lỗ trước vào nền rồi cắm cọc chế tạo sẵn vào."}, {"ja": "プレボーリング<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>既<rt>き</rt></ruby><ruby>製<rt>せい</rt></ruby><ruby>杭<rt>ぐい</rt></ruby>の<ruby>中<rt>なか</rt></ruby>をアースオーガで<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>しながら<ruby>杭<rt>くい</rt></ruby>を<ruby>貫<rt>かん</rt></ruby><ruby>入<rt>にゅう</rt></ruby>する。", "vi": "Phương pháp khoan trước (pre-boring) là vừa khoan đất bên trong cọc bằng mũi khoan xoắn vừa hạ cọc."}, {"ja": "<ruby>圧<rt>あつ</rt></ruby><ruby>入<rt>にゅう</rt></ruby>による<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，オイルジャッキ<ruby>等<rt>など</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>して<ruby>杭<rt>くい</rt></ruby>を<ruby>地<rt>ち</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>に<ruby>圧<rt>あつ</rt></ruby><ruby>入<rt>にゅう</rt></ruby>する。", "vi": "Phương pháp ép dùng kích dầu … để ép cọc vào trong đất."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả phù hợp.
(4) Đúng: phương pháp ép (圧入による方法) dùng kích dầu (オイルジャッキ) … tạo lực ép tĩnh đưa cọc vào đất, ít tiếng ồn, rung động.
(1) Sai: phương pháp đóng (打撃) dùng búa diesel, búa thuỷ lực…; búa rung (バイブロハンマ) dùng cho phương pháp rung (振動による方法).
(2) Sai: mô tả này là phương pháp khoan trước (プレボーリング工法).
(3) Sai: mô tả này là phương pháp khoan trong lòng cọc (中掘り杭工法).
Từ vựng:
• 既製杭 (きせいぐい): Cọc chế tạo sẵn
• 打撃 (だげき): Đóng (va đập)
• 中掘り杭工法 (なかぼりぐいこうほう): Phương pháp khoan trong lòng cọc
• 圧入 (あつにゅう): Ép
• 貫入 (かんにゅう): Xuyên vào',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 9);

-- No.10
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 10, '土木一般',
  '<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby><ruby>打<rt>う</rt></ruby>ち<ruby>杭<rt>ぐい</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả sau về thi công cọc khoan nhồi, mô tả nào PHÙ HỢP?',
  '[{"ja": "オールケーシング<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，ケーシングチューブを<ruby>土<rt>ど</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>に<ruby>挿<rt>そう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>して，ケーシングチューブ<ruby>内<rt>ない</rt></ruby>の<ruby>土<rt>つち</rt></ruby>を<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>する。", "vi": "Phương pháp all-casing là cắm ống vách (casing tube) vào đất rồi đào đất bên trong ống vách."}, {"ja": "アースドリル<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>孔<rt>こう</rt></ruby>に<ruby>水<rt>みず</rt></ruby>を<ruby>満<rt>み</rt></ruby>たし，<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>土<rt>ど</rt></ruby>とともに<ruby>地<rt>ち</rt></ruby><ruby>上<rt>じょう</rt></ruby>に<ruby>吸<rt>す</rt></ruby>い<ruby>上<rt>あ</rt></ruby>げる。", "vi": "Phương pháp khoan gầu (earth drill) là đổ đầy nước vào lỗ khoan rồi hút nước lên mặt đất cùng với đất đào."}, {"ja": "リバースサーキュレーション<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>支<rt>し</rt></ruby><ruby>持<rt>じ</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>を<ruby>直<rt>ちょく</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>でき，<ruby>孔<rt>こう</rt></ruby><ruby>底<rt>てい</rt></ruby>の<ruby>障<rt>しょう</rt></ruby><ruby>害<rt>がい</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>除<rt>じょ</rt></ruby><ruby>去<rt>きょ</rt></ruby>が<ruby>容<rt>よう</rt></ruby><ruby>易<rt>い</rt></ruby>である。", "vi": "Phương pháp tuần hoàn ngược (reverse circulation) có thể xác nhận trực tiếp nền chịu lực và dễ loại bỏ chướng ngại ở đáy lỗ."}, {"ja": "<ruby>深<rt>しん</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，ケーシング<ruby>下<rt>か</rt></ruby><ruby>部<rt>ぶ</rt></ruby>の<ruby>孔<rt>こう</rt></ruby><ruby>壁<rt>へき</rt></ruby>の<ruby>崩<rt>ほう</rt></ruby><ruby>壊<rt>かい</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>のため，ベントナイト<ruby>水<rt>すい</rt></ruby>を<ruby>注<rt>ちゅう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>する。", "vi": "Phương pháp giếng sâu (深礎) bơm nước bentonite để chống sụt thành lỗ phía dưới ống vách."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả phù hợp.
(1) Đúng: phương pháp all-casing (オールケーシング工法) dùng máy lắc/xoay để ép ống vách suốt chiều dài lỗ, đào đất bên trong bằng gầu ngoạm (ハンマグラブ).
(2) Sai: mô tả "đổ đầy nước, hút đất đào lên cùng nước" là phương pháp tuần hoàn ngược (リバースサーキュレーション工法). Khoan gầu (アースドリル工法) dùng dung dịch bentonite giữ thành và gầu xoay để đào.
(3) Sai: "xác nhận trực tiếp nền chịu lực, dễ loại bỏ chướng ngại" là đặc điểm của giếng sâu (深礎工法) vì người xuống đào bằng tay.
(4) Sai: "bơm nước bentonite chống sụt thành phía dưới ống vách" là phương pháp khoan gầu (アースドリル工法). Giếng sâu giữ thành bằng tấm thép lượn sóng và vòng thép (ライナープレート).
Từ vựng:
• 場所打ち杭 (ばしょうちぐい): Cọc khoan nhồi
• 掘削孔 (くっさくこう): Lỗ khoan đào
• 支持地盤 (しじじばん): Nền chịu lực
• 孔壁 (こうへき): Thành lỗ khoan
• 深礎工法 (しんそこうほう): Phương pháp giếng sâu (đào tay)',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 10);

-- No.11
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 11, '土木一般',
  '<ruby>土<rt>ど</rt></ruby><ruby>留<rt>ど</rt></ruby>めの<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về thi công tường chắn đất (hố đào), mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>自<rt>じ</rt></ruby><ruby>立<rt>りつ</rt></ruby><ruby>式<rt>しき</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>留<rt>ど</rt></ruby>め<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>を<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>としない<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp tường chắn tự đứng là phương pháp không cần hệ chống đỡ."}, {"ja": "アンカー<ruby>式<rt>しき</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>留<rt>ど</rt></ruby>め<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>引<rt>ひっ</rt></ruby><ruby>張<rt>ぱり</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いる<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp tường chắn neo là phương pháp dùng vật liệu chịu kéo."}, {"ja": "ボイリングとは，<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby>な<ruby>粘<rt>ねん</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>を<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>した<ruby>時<rt>とき</rt></ruby>に，<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>底<rt>てい</rt></ruby><ruby>面<rt>めん</rt></ruby>が<ruby>盛<rt>も</rt></ruby>り<ruby>上<rt>あ</rt></ruby>がる<ruby>現<rt>げん</rt></ruby><ruby>象<rt>しょう</rt></ruby>である。", "vi": "Boiling là hiện tượng đáy hố đào bị trồi lên khi đào trong nền đất sét yếu."}, {"ja": "パイピングとは，<ruby>砂<rt>さ</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>弱<rt>よわ</rt></ruby>いところを<ruby>通<rt>とお</rt></ruby>ってボイリングがパイプ<ruby>状<rt>じょう</rt></ruby>に<ruby>生<rt>しょう</rt></ruby>じる<ruby>現<rt>げん</rt></ruby><ruby>象<rt>しょう</rt></ruby>である。", "vi": "Piping là hiện tượng boiling xảy ra dạng ống, đi qua chỗ yếu của đất cát."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả không phù hợp.
(3) Sai: hiện tượng đáy hố đào trồi lên khi đào trong nền đất sét yếu là "heaving" (ヒービング). Boiling (ボイリング) xảy ra ở nền CÁT có mực nước ngầm cao: do chênh lệch cột nước, nước ngầm đẩy cát sôi trào lên ở đáy hố đào.
(1) Đúng: tường chắn tự đứng (自立式) chỉ dựa vào sức kháng ngàm của phần cắm sâu vào đất, không cần thanh chống, dầm ngang.
(2) Đúng: tường chắn neo (アンカー式) dùng neo đất (vật liệu chịu kéo) để giữ tường.
(4) Đúng: piping (パイピング) là boiling phát triển dạng ống qua các chỗ yếu của đất cát.
Từ vựng:
• 土留め (どどめ): Tường chắn đất (hố đào)
• 支保工 (しほこう): Hệ chống đỡ
• 引張材 (ひっぱりざい): Vật liệu chịu kéo
• 掘削底面 (くっさくていめん): Đáy hố đào
• 砂質土 (さしつど): Đất cát',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 11);

-- No.12
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 12, '専門土木',
  '<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về vật liệu thép (鋼材), mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>は，<ruby>気<rt>き</rt></ruby><ruby>象<rt>しょう</rt></ruby>や<ruby>化<rt>か</rt></ruby><ruby>学<rt>がく</rt></ruby><ruby>的<rt>てき</rt></ruby>な<ruby>作<rt>さ</rt></ruby><ruby>用<rt>よう</rt></ruby>による<ruby>腐<rt>ふ</rt></ruby><ruby>食<rt>しょく</rt></ruby>により<ruby>劣<rt>れっ</rt></ruby><ruby>化<rt>か</rt></ruby>する。", "vi": "Thép bị suy giảm chất lượng do ăn mòn bởi tác động của thời tiết và tác động hoá học."}, {"ja": "<ruby>疲<rt>ひ</rt></ruby><ruby>労<rt>ろう</rt></ruby>の<ruby>激<rt>はげ</rt></ruby>しい<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>では，<ruby>急<rt>きゅう</rt></ruby><ruby>激<rt>げき</rt></ruby>な<ruby>破<rt>は</rt></ruby><ruby>壊<rt>かい</rt></ruby>が<ruby>生<rt>しょう</rt></ruby>じることがある。", "vi": "Ở thép bị mỏi nghiêm trọng, có thể xảy ra phá hoại đột ngột."}, {"ja": "<ruby>鋳<rt>ちゅう</rt></ruby><ruby>鉄<rt>てつ</rt></ruby>や<ruby>鍛<rt>たん</rt></ruby><ruby>鋼<rt>こう</rt></ruby>は，<ruby>橋<rt>きょう</rt></ruby><ruby>梁<rt>りょう</rt></ruby>の<ruby>支<rt>し</rt></ruby><ruby>承<rt>しょう</rt></ruby>や<ruby>伸<rt>しん</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby><ruby>等<rt>など</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Gang đúc và thép rèn được dùng cho gối cầu, khe co giãn… của cầu."}, {"ja": "<ruby>硬<rt>こう</rt></ruby><ruby>鋼<rt>こう</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>材<rt>ざい</rt></ruby>は，<ruby>鉄<rt>てっ</rt></ruby><ruby>線<rt>せん</rt></ruby>として<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>たて</rt></ruby>や<ruby>蛇<rt>じゃ</rt></ruby>かご<ruby>等<rt>など</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Dây thép cứng (硬鋼線材) được dùng làm dây thép buộc để lắp dựng cốt thép, làm rọ đá…"}]'::jsonb,
  2,
  'Đáp án (3) là mô tả không thích hợp. Lưu ý: theo đáp án chính thức (正答肢), câu này công nhận cả (3) và (4) đều đúng — chọn (3) hay (4) đều được chấm điểm.
(3) Sai: gối cầu (支承) và khe co giãn (伸縮継手) dùng thép đúc (鋳鋼) và thép rèn (鍛鋼) vì cần độ bền, độ dai cao. Đề ghi "鋳鉄" (gang đúc) — vật liệu giòn, chịu kéo và va đập kém — nên mô tả không chính xác, vì vậy (3) cũng được công nhận là đáp án.
(4) Sai: dây thép buộc cốt thép và dây làm rọ đá (蛇かご) dùng dây thép mềm (軟鋼線材), dễ uốn, dễ buộc. Dây thép cứng (硬鋼線材) dùng làm sợi cáp PC, cáp treo, lò xo… Đây là điểm sai mà đề bài nhắm tới.
(1) Đúng: thép bị gỉ, ăn mòn (腐食) do mưa, độ ẩm, muối, hoá chất… làm giảm tiết diện và cường độ.
(2) Đúng: tải trọng lặp lại gây nứt mỏi (疲労亀裂); vết nứt phát triển dần và có thể dẫn đến gãy đột ngột.
Từ vựng:
• 鋳鉄 (ちゅうてつ): Gang đúc
• 鋳鋼 (ちゅうこう): Thép đúc
• 鍛鋼 (たんこう): Thép rèn
• 支承 (ししょう): Gối cầu
• 軟鋼線材 (なんこうせんざい): Dây thép mềm',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 12);

-- No.13
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 13, '専門土木',
  '<ruby>鋼<rt>こう</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>橋<rt>きょう</rt></ruby>における<ruby>次<rt>つぎ</rt></ruby>の<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>のうち，クレーンを<ruby>組<rt>く</rt></ruby>み<ruby>込<rt>こ</rt></ruby>んだ<ruby>起<rt>き</rt></ruby><ruby>重<rt>じゅう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>船<rt>せん</rt></ruby>を<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>点<rt>てん</rt></ruby>まで<ruby>進<rt>しん</rt></ruby><ruby>入<rt>にゅう</rt></ruby>させ，<ruby>橋<rt>きょう</rt></ruby><ruby>梁<rt>りょう</rt></ruby>を<ruby>所<rt>しょ</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>に<ruby>吊<rt>つ</rt></ruby>り<ruby>上<rt>あ</rt></ruby>げて<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>として，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các phương pháp lắp dựng cầu đường bộ bằng thép sau, phương pháp nào THÍCH HỢP với mô tả: cho tàu cẩu (起重機船) có lắp cần cẩu tiến vào vị trí lắp dựng, cẩu nhấc cả nhịp cầu lên và lắp vào đúng vị trí quy định?',
  '[{"ja": "フローティングクレーンによる<ruby>一<rt>いっ</rt></ruby><ruby>括<rt>かつ</rt></ruby><ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp lắp dựng nguyên khối bằng cần cẩu nổi (floating crane)"}, {"ja": "クレーン<ruby>車<rt>しゃ</rt></ruby>によるベント<ruby>式<rt>しき</rt></ruby><ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp lắp dựng trên trụ tạm (bent) bằng xe cẩu"}, {"ja": "ケーブルクレーンによる<ruby>直<rt>じか</rt></ruby><ruby>吊<rt>づ</rt></ruby>り<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp treo trực tiếp bằng cẩu cáp (cable crane)"}, {"ja": "トラベラークレーンによる<ruby>片<rt>かた</rt></ruby><ruby>持<rt>も</rt></ruby>ち<ruby>式<rt>しき</rt></ruby><ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp lắp hẫng bằng cẩu di động trên dầm (traveler crane)"}]'::jsonb,
  0,
  'Đáp án (1) là phương pháp phù hợp.
(1) Đúng: cần cẩu nổi (フローティングクレーン) là tàu cẩu; đưa vào vị trí trên sông/biển, cẩu nhấc cả khối dầm lớn đã lắp sẵn và đặt lên gối một lần (一括架設) — dùng ở nơi có mặt nước đủ sâu cho tàu vào.
(2) Sai: xe cẩu đứng trên mặt đất, lắp từng đoạn dầm lên các trụ tạm (ベント) — dùng nơi không có nước, xe cẩu vào được.
(3) Sai: cẩu cáp căng cáp qua thung lũng, treo các đoạn dầm trực tiếp bằng cáp — dùng ở thung lũng sâu, sông có lòng sâu.
(4) Sai: cẩu traveler di chuyển trên phần dầm đã lắp, lắp hẫng dần từng đoạn ra phía trước (片持ち式) — không dùng tàu.
Từ vựng:
• 架設工法 (かせつこうほう): Phương pháp lắp dựng
• 起重機船 (きじゅうきせん): Tàu cẩu
• 一括架設 (いっかつかせつ): Lắp dựng nguyên khối
• 直吊り (じかづり): Treo trực tiếp
• 片持ち式 (かたもちしき): Kiểu hẫng (công-xôn)',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 13);

-- No.14
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 14, '専門土木',
  'コンクリートの「<ruby>劣<rt>れっ</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>構<rt>こう</rt></ruby>」と「<ruby>劣<rt>れっ</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>要<rt>よう</rt></ruby><ruby>因<rt>いん</rt></ruby>」に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。
［<ruby>劣<rt>れっ</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>構<rt>こう</rt></ruby>］［<ruby>劣<rt>れっ</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>要<rt>よう</rt></ruby><ruby>因<rt>いん</rt></ruby>］',
  'Trong các tổ hợp "cơ chế suy giảm" (劣化機構) và "nguyên nhân suy giảm" (劣化要因) của bê tông sau, tổ hợp nào KHÔNG THÍCH HỢP?
[Cơ chế suy giảm] [Nguyên nhân suy giảm]',
  '[{"ja": "アルカリシリカ<ruby>反<rt>はん</rt></ruby><ruby>応<rt>のう</rt></ruby>　…　<ruby>反<rt>はん</rt></ruby><ruby>応<rt>のう</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>骨<rt>こつ</rt></ruby><ruby>材<rt>ざい</rt></ruby>", "vi": "Phản ứng kiềm–silica … Cốt liệu có tính phản ứng"}, {"ja": "<ruby>疲<rt>ひ</rt></ruby><ruby>労<rt>ろう</rt></ruby>　…　<ruby>繰<rt>くり</rt></ruby><ruby>返<rt>かえ</rt></ruby>し<ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>", "vi": "Mỏi … Tải trọng lặp lại"}, {"ja": "<ruby>塩<rt>えん</rt></ruby><ruby>害<rt>がい</rt></ruby>　…　<ruby>凍<rt>とう</rt></ruby><ruby>結<rt>けつ</rt></ruby><ruby>融<rt>ゆう</rt></ruby><ruby>解<rt>かい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>用<rt>よう</rt></ruby>", "vi": "Hư hại do muối … Tác động đóng băng – tan băng"}, {"ja": "<ruby>化<rt>か</rt></ruby><ruby>学<rt>がく</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>侵<rt>しん</rt></ruby><ruby>食<rt>しょく</rt></ruby>　…　<ruby>硫<rt>りゅう</rt></ruby><ruby>酸<rt>さん</rt></ruby>", "vi": "Xâm thực hoá học … Axit sunfuric"}]'::jsonb,
  2,
  'Đáp án (3) là tổ hợp không thích hợp.
(3) Sai: hư hại do muối (塩害) có nguyên nhân là ion clorua (塩化物イオン) từ nước biển, muối chống đóng băng… làm cốt thép bị ăn mòn. Tác động đóng băng – tan băng (凍結融解作用) là nguyên nhân của hư hại do đóng băng (凍害).
(1) Đúng: phản ứng kiềm–silica (ASR) xảy ra giữa kiềm trong bê tông và cốt liệu có tính phản ứng (反応性骨材), gây trương nở, nứt.
(2) Đúng: mỏi (疲労) do tải trọng lặp lại (繰返し荷重), vd bản mặt cầu chịu xe chạy.
(4) Đúng: xâm thực hoá học (化学的侵食) do axit sunfuric (硫酸), sunfat… (vd trong cống thoát nước thải).
Ghi nhớ thêm: trung tính hoá (中性化) do khí CO₂.
Từ vựng:
• 劣化機構 (れっかきこう): Cơ chế suy giảm
• 反応性骨材 (はんのうせいこつざい): Cốt liệu có tính phản ứng
• 塩害 (えんがい): Hư hại do muối
• 凍結融解作用 (とうけつゆうかいさよう): Tác động đóng băng – tan băng
• 化学的侵食 (かがくてきしんしょく): Xâm thực hoá học',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 14);

-- No.15
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 15, '専門土木',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về sông ngòi (河川), mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>の<ruby>流<rt>りゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>がある<ruby>側<rt>がわ</rt></ruby>を<ruby>堤<rt>てい</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>地<rt>ち</rt></ruby>，<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>で<ruby>守<rt>まも</rt></ruby>られている<ruby>側<rt>がわ</rt></ruby>を<ruby>堤<rt>てい</rt></ruby><ruby>外<rt>がい</rt></ruby><ruby>地<rt>ち</rt></ruby>という。", "vi": "Phía có dòng nước sông chảy gọi là 堤内地 (đất trong đê), phía được đê bảo vệ gọi là 堤外地 (đất ngoài đê)."}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>で<ruby>一<rt>いち</rt></ruby><ruby>番<rt>ばん</rt></ruby><ruby>高<rt>たか</rt></ruby>い<ruby>平<rt>たい</rt></ruby>らな<ruby>部<rt>ぶ</rt></ruby><ruby>分<rt>ぶん</rt></ruby>を<ruby>天<rt>てん</rt></ruby><ruby>端<rt>ば</rt></ruby>という。", "vi": "Phần phẳng cao nhất trên mặt cắt đê sông gọi là đỉnh đê (天端)."}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>において，<ruby>上<rt>じょう</rt></ruby><ruby>流<rt>りゅう</rt></ruby>から<ruby>下<rt>か</rt></ruby><ruby>流<rt>りゅう</rt></ruby>を<ruby>見<rt>み</rt></ruby>て<ruby>右<rt>みぎ</rt></ruby><ruby>側<rt>がわ</rt></ruby>を<ruby>右<rt>う</rt></ruby><ruby>岸<rt>がん</rt></ruby>，<ruby>左<rt>ひだり</rt></ruby><ruby>側<rt>がわ</rt></ruby>を<ruby>左<rt>さ</rt></ruby><ruby>岸<rt>がん</rt></ruby>という。", "vi": "Đối với sông, đứng nhìn từ thượng lưu xuống hạ lưu, phía bên phải là bờ phải, phía bên trái là bờ trái."}, {"ja": "<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>は，<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>の<ruby>流<rt>りゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>がある<ruby>側<rt>がわ</rt></ruby>を<ruby>表<rt>おもて</rt></ruby><ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>，その<ruby>反<rt>はん</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>側<rt>がわ</rt></ruby>を<ruby>裏<rt>うら</rt></ruby><ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>という。", "vi": "Mái đê phía có dòng nước sông chảy gọi là mái ngoài (表法面), phía đối diện gọi là mái trong (裏法面)."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả không thích hợp.
(1) Sai: bị đảo ngược. Phía có dòng nước chảy (lòng sông) là 堤外地 (đất ngoài đê); phía được đê bảo vệ (khu dân cư, ruộng) là 堤内地 (đất trong đê).
(2) Đúng: 天端 là phần mặt phẳng trên cùng của đê.
(3) Đúng: bờ phải / bờ trái xác định khi nhìn xuôi dòng (từ thượng lưu xuống hạ lưu).
(4) Đúng: 表法面 là mái phía sông (phía 堤外地), 裏法面 là mái phía đất được bảo vệ (phía 堤内地).
Từ vựng:
• 堤内地 (ていないち): Đất trong đê (phía được bảo vệ)
• 堤外地 (ていがいち): Đất ngoài đê (phía lòng sông)
• 天端 (てんば): Đỉnh đê
• 右岸 (うがん): Bờ phải
• 表法面 (おもてのりめん): Mái đê phía sông',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 15);

-- No.16
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 16, '専門土木',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về kè bảo vệ bờ sông (河川護岸), mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>低<rt>てい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>は，<ruby>低<rt>てい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>路<rt>ろ</rt></ruby>を<ruby>維<rt>い</rt></ruby><ruby>持<rt>じ</rt></ruby>し，<ruby>高<rt>こう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>敷<rt>じき</rt></ruby>の<ruby>洗<rt>せん</rt></ruby><ruby>掘<rt>くつ</rt></ruby><ruby>等<rt>など</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するものである。", "vi": "Kè lòng sông mùa cạn (低水護岸) dùng để duy trì lòng dẫn mùa cạn và ngăn xói lở bãi sông (高水敷)."}, {"ja": "<ruby>法<rt>のり</rt></ruby><ruby>覆<rt>おおい</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>河<rt>か</rt></ruby><ruby>岸<rt>がん</rt></ruby>の<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>を<ruby>被<rt>ひ</rt></ruby><ruby>覆<rt>ふく</rt></ruby>して<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>するものである。", "vi": "Lớp phủ mái (法覆工) dùng để phủ và bảo vệ mái đê và mái bờ sông."}, {"ja": "<ruby>低<rt>てい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>の<ruby>天<rt>てん</rt></ruby><ruby>端<rt>ば</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>流<rt>りゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>によって<ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>の<ruby>表<rt>おもて</rt></ruby><ruby>側<rt>がわ</rt></ruby>から<ruby>破<rt>は</rt></ruby><ruby>壊<rt>かい</rt></ruby>しないように<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>するものである。", "vi": "Lớp bảo vệ đỉnh (天端保護工) của kè lòng sông mùa cạn dùng để bảo vệ kè không bị dòng chảy phá hoại từ phía mặt trước kè."}, {"ja": "<ruby>横<rt>よこ</rt></ruby><ruby>帯<rt>おび</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>流<rt>りゅう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>向<rt>こう</rt></ruby>の<ruby>一<rt>いっ</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>毎<rt>ごと</rt></ruby>に<ruby>設<rt>もう</rt></ruby>け，<ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>の<ruby>破<rt>は</rt></ruby><ruby>壊<rt>かい</rt></ruby>が<ruby>他<rt>ほか</rt></ruby>に<ruby>波<rt>は</rt></ruby><ruby>及<rt>きゅう</rt></ruby>しないようにするものである。", "vi": "Dầm ngang (横帯工) được bố trí theo từng đoạn nhất định dọc theo dòng chảy, để sự phá hoại kè không lan sang đoạn khác."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả không thích hợp.
(3) Sai: 天端保護工 được đặt trên đỉnh kè lòng sông mùa cạn, phía bãi sông, để bảo vệ kè khỏi bị dòng chảy (khi lũ tràn lên bãi sông) xói phá từ phía SAU kè (裏側), không phải từ mặt trước (表側).
(1) Đúng: 低水護岸 giữ ổn định lòng dẫn mùa cạn và chống xói bãi sông.
(2) Đúng: 法覆工 là phần chính của kè, phủ lên mái đê/mái bờ (bê tông, đá hộc, tấm lát…).
(4) Đúng: 横帯工 chia kè thành từng đoạn theo phương dòng chảy, ngăn hư hỏng lan rộng; ngoài ra 縦帯工 đặt dọc ở đỉnh kè.
Từ vựng:
• 護岸 (ごがん): Kè bảo vệ bờ
• 低水護岸 (ていすいごがん): Kè lòng sông mùa cạn
• 高水敷 (こうすいじき): Bãi sông (phần ngập khi lũ)
• 法覆工 (のりおおいこう): Lớp phủ mái
• 天端保護工 (てんばほごこう): Lớp bảo vệ đỉnh kè',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 16);

-- No.17
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 17, '専門土木',
  '<ruby>砂<rt>さ</rt></ruby><ruby>防<rt>ぼう</rt></ruby>えん<ruby>堤<rt>てい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả sau về đập chắn đất đá (砂防えん堤), mô tả nào THÍCH HỢP?',
  '[{"ja": "<ruby>水<rt>みず</rt></ruby><ruby>通<rt>とお</rt></ruby>しは，<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の<ruby>流<rt>りゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>の<ruby>切<rt>きり</rt></ruby><ruby>換<rt>か</rt></ruby>えや<ruby>堆<rt>たい</rt></ruby><ruby>砂<rt>さ</rt></ruby><ruby>後<rt>ご</rt></ruby>の<ruby>本<rt>ほん</rt></ruby>えん<ruby>堤<rt>てい</rt></ruby>にかかる<ruby>水<rt>すい</rt></ruby><ruby>圧<rt>あつ</rt></ruby>を<ruby>軽<rt>けい</rt></ruby><ruby>減<rt>げん</rt></ruby>させるために<ruby>設<rt>もう</rt></ruby>ける。", "vi": "Cửa tràn (水通し) được bố trí để chuyển dòng nước trong khi thi công và để giảm áp lực nước tác dụng lên đập chính sau khi đã bồi lắng đầy."}, {"ja": "<ruby>前<rt>ぜん</rt></ruby><ruby>庭<rt>てい</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>本<rt>ほん</rt></ruby>えん<ruby>堤<rt>てい</rt></ruby>の<ruby>洗<rt>せん</rt></ruby><ruby>掘<rt>くつ</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>のために，<ruby>本<rt>ほん</rt></ruby>えん<ruby>堤<rt>てい</rt></ruby>の<ruby>上<rt>じょう</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>側<rt>がわ</rt></ruby>に<ruby>設<rt>もう</rt></ruby>ける。", "vi": "Công trình bảo vệ sân trước (前庭保護工) được bố trí ở phía thượng lưu của đập chính để chống xói cho đập chính."}, {"ja": "<ruby>袖<rt>そで</rt></ruby>は，<ruby>洪<rt>こう</rt></ruby><ruby>水<rt>ずい</rt></ruby>が<ruby>越<rt>えつ</rt></ruby><ruby>流<rt>りゅう</rt></ruby>した<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>でも<ruby>袖<rt>そで</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>破<rt>は</rt></ruby><ruby>壊<rt>かい</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>のため，<ruby>両<rt>りょう</rt></ruby><ruby>岸<rt>がん</rt></ruby>に<ruby>向<rt>む</rt></ruby>かって<ruby>水<rt>すい</rt></ruby><ruby>平<rt>へい</rt></ruby>な<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>とする。", "vi": "Cánh đập (袖) được làm có kết cấu nằm ngang về phía hai bờ để chống phá hoại cánh đập… ngay cả khi lũ tràn qua."}, {"ja": "<ruby>砂<rt>さ</rt></ruby><ruby>防<rt>ぼう</rt></ruby>えん<ruby>堤<rt>てい</rt></ruby>は，<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>性<rt>せい</rt></ruby>の<ruby>面<rt>めん</rt></ruby>から<ruby>強<rt>きょう</rt></ruby><ruby>固<rt>こ</rt></ruby>な<ruby>岩<rt>がん</rt></ruby><ruby>盤<rt>ばん</rt></ruby>に<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>することが<ruby>望<rt>のぞ</rt></ruby>ましい。", "vi": "Về mặt an toàn, đập chắn đất đá nên được thi công trên nền đá gốc vững chắc."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả thích hợp.
(4) Đúng: đập chắn đất đá chịu áp lực đất đá bồi lắng và va đập của lũ bùn đá, nên tốt nhất đặt trên nền đá gốc chắc chắn.
(1) Sai: việc chuyển dòng khi thi công và giảm áp lực nước sau khi bồi lắng là chức năng của lỗ thoát nước (水抜き). Cửa tràn (水通し) là phần khoét ở đỉnh đập để cho dòng lũ chảy tràn qua.
(2) Sai: 前庭保護工 (gồm đập phụ, đệm nước, đá lót…) đặt ở phía HẠ LƯU đập chính để chống xói chân đập do dòng nước rơi xuống.
(3) Sai: cánh đập phải làm DỐC LÊN về phía hai bờ (có độ dốc hướng lên) để dòng lũ tập trung vào cửa tràn, tránh tràn sang hai bên gây xói bờ và phá hoại cánh đập.
Từ vựng:
• 砂防えん堤 (さぼうえんてい): Đập chắn đất đá (sabo)
• 水通し (みずとおし): Cửa tràn
• 水抜き (みずぬき): Lỗ thoát nước
• 前庭保護工 (ぜんていほごこう): Công trình bảo vệ sân trước (hạ lưu)
• 袖 (そで): Cánh đập',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 17);

-- No.18
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 18, '専門土木',
  '<ruby>地<rt>じ</rt></ruby>すべり<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về công trình chống trượt lở đất (地すべり防止工), mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>排<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby>トンネル<ruby>工<rt>こう</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>した<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>にトンネルを<ruby>設<rt>もう</rt></ruby>け，ここから<ruby>帯<rt>たい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>層<rt>そう</rt></ruby>に<ruby>向<rt>む</rt></ruby>けてボーリングを<ruby>行<rt>おこな</rt></ruby>い，トンネルを<ruby>使<rt>つか</rt></ruby>って<ruby>排<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>であり，<ruby>抑<rt>よく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>分<rt>ぶん</rt></ruby><ruby>類<rt>るい</rt></ruby>される。", "vi": "Đường hầm thoát nước (排水トンネル工) về nguyên tắc là làm đường hầm trong nền đất ổn định, từ đó khoan về phía tầng chứa nước và dùng đường hầm để thoát nước; được phân loại là biện pháp hạn chế (抑制工)."}, {"ja": "<ruby>排<rt>はい</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>地<rt>じ</rt></ruby>すべり<ruby>頭<rt>とう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>の<ruby>不<rt>ふ</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>な<ruby>土<rt>ど</rt></ruby><ruby>塊<rt>かい</rt></ruby>を<ruby>排<rt>はい</rt></ruby><ruby>除<rt>じょ</rt></ruby>し，<ruby>土<rt>ど</rt></ruby><ruby>塊<rt>かい</rt></ruby>の<ruby>滑<rt>かつ</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>力<rt>りょく</rt></ruby>を<ruby>減<rt>げん</rt></ruby><ruby>少<rt>しょう</rt></ruby>させる<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>であり，<ruby>抑<rt>よく</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>分<rt>ぶん</rt></ruby><ruby>類<rt>るい</rt></ruby>される。", "vi": "Đào bỏ đất (排土工) là loại bỏ khối đất không ổn định ở phần đầu khối trượt, làm giảm lực gây trượt của khối đất; được phân loại là biện pháp ngăn chặn (抑止工)."}, {"ja": "<ruby>水<rt>すい</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>地<rt>ち</rt></ruby><ruby>表<rt>ひょう</rt></ruby>の<ruby>水<rt>みず</rt></ruby>を<ruby>水<rt>すい</rt></ruby><ruby>路<rt>ろ</rt></ruby>に<ruby>集<rt>あつ</rt></ruby>め，<ruby>速<rt>すみ</rt></ruby>やかに<ruby>地<rt>じ</rt></ruby>すべりの<ruby>地<rt>ち</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>外<rt>がい</rt></ruby>に<ruby>排<rt>はい</rt></ruby><ruby>除<rt>じょ</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>であり，<ruby>抑<rt>よく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>分<rt>ぶん</rt></ruby><ruby>類<rt>るい</rt></ruby>される。", "vi": "Mương dẫn nước (水路工) là gom nước mặt vào mương và nhanh chóng thoát ra ngoài khu vực trượt lở; được phân loại là biện pháp hạn chế (抑制工)."}, {"ja": "シャフト<ruby>工<rt>こう</rt></ruby>は，<ruby>井<rt>い</rt></ruby><ruby>筒<rt>づつ</rt></ruby>を<ruby>山<rt>やま</rt></ruby><ruby>留<rt>ど</rt></ruby>めとして<ruby>掘<rt>ほ</rt></ruby>り<ruby>下<rt>さ</rt></ruby>げ，<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>コンクリートを<ruby>充<rt>じゅう</rt></ruby><ruby>塡<rt>てん</rt></ruby>して，シャフト（<ruby>杭<rt>くい</rt></ruby>）とする<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>であり，<ruby>抑<rt>よく</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>分<rt>ぶん</rt></ruby><ruby>類<rt>るい</rt></ruby>される。", "vi": "Giếng trụ (シャフト工) là đào giếng có chống vách, đổ bê tông cốt thép vào để tạo thành trụ (cọc); được phân loại là biện pháp ngăn chặn (抑止工)."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không thích hợp.
(2) Sai: 排土工 làm thay đổi hình dạng địa hình (bớt tải phần đầu) để giảm lực gây trượt — đây là biện pháp HẠN CHẾ (抑制工), không phải biện pháp ngăn chặn (抑止工).
Phân loại: 抑制工 = thay đổi điều kiện tự nhiên (nước ngầm, địa hình) để giảm/ngừng chuyển động trượt: thoát nước mặt, thoát nước ngầm, đào bỏ đất, đắp phản áp (押え盛土)… 抑止工 = dùng kết cấu chịu lực để chống lại trực tiếp lực trượt: cọc (杭工), giếng trụ (シャフト工), neo đất (アンカー工).
(1) Đúng: đường hầm thoát nước là biện pháp thoát nước ngầm → 抑制工.
(3) Đúng: mương dẫn nước mặt → 抑制工.
(4) Đúng: giếng trụ BTCT chịu lực trượt trực tiếp → 抑止工.
Từ vựng:
• 地すべり (じすべり): Trượt lở đất
• 抑制工 (よくせいこう): Biện pháp hạn chế
• 抑止工 (よくしこう): Biện pháp ngăn chặn
• 排土工 (はいどこう): Đào bỏ đất (giảm tải)
• 帯水層 (たいすいそう): Tầng chứa nước',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 18);

-- No.19
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 19, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>における<ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về thi công nền đường (路床) của mặt đường bê tông nhựa, mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>は，<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>と<ruby>一<rt>いっ</rt></ruby><ruby>体<rt>たい</rt></ruby>となって<ruby>交<rt>こう</rt></ruby><ruby>通<rt>つう</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>を<ruby>支<rt>し</rt></ruby><ruby>持<rt>じ</rt></ruby>し，<ruby>厚<rt>あつ</rt></ruby>さは1mを<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby>とする。", "vi": "Nền đường cùng với kết cấu mặt đường chịu tải trọng giao thông, chiều dày tiêu chuẩn là 1 m."}, {"ja": "<ruby>切<rt>きり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>では，<ruby>土<rt>ど</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の<ruby>木<rt>もっ</rt></ruby><ruby>根<rt>こん</rt></ruby>，<ruby>転<rt>てん</rt></ruby><ruby>石<rt>せき</rt></ruby><ruby>等<rt>など</rt></ruby>を<ruby>表<rt>ひょう</rt></ruby><ruby>面<rt>めん</rt></ruby>から30 cm <ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>内<rt>ない</rt></ruby>は<ruby>取<rt>と</rt></ruby>り<ruby>除<rt>のぞ</rt></ruby>く。", "vi": "Với nền đường đào, rễ cây, đá lăn… trong đất được loại bỏ trong phạm vi khoảng 30 cm tính từ bề mặt."}, {"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>は，<ruby>均<rt>きん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>得<rt>え</rt></ruby>るために，<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>の<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>粒<rt>りゅう</rt></ruby><ruby>径<rt>けい</rt></ruby>は100 mm <ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>であることが<ruby>望<rt>のぞ</rt></ruby>ましい。", "vi": "Với nền đường đắp, để đạt được tính đồng nhất, cỡ hạt lớn nhất của vật liệu nên từ 100 mm trở xuống."}, {"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>では，1<ruby>層<rt>そう</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>し<ruby>厚<rt>あつ</rt></ruby>さは<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あが</rt></ruby>り<ruby>厚<rt>あつ</rt></ruby>で40 cm <ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>を<ruby>目<rt>め</rt></ruby><ruby>安<rt>やす</rt></ruby>とする。", "vi": "Với nền đường đắp, chiều dày rải mỗi lớp lấy khoảng 40 cm trở xuống tính theo chiều dày sau đầm."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả không thích hợp.
(4) Sai: nền đường đắp (盛土路床) rải mỗi lớp khoảng 25 cm trở xuống trước đầm, tức chiều dày sau đầm (仕上り厚) khoảng 20 cm trở xuống — không phải 40 cm. (Lớp đắp thân nền thông thường mới lấy sau đầm ≤ 30 cm.)
(1) Đúng: 路床 là lớp đất dày khoảng 1 m ngay dưới kết cấu mặt đường, cùng mặt đường đỡ tải trọng giao thông.
(2) Đúng: nền đào cần loại bỏ rễ cây, đá lăn trong khoảng 30 cm từ bề mặt để tránh lún không đều.
(3) Đúng: cỡ hạt lớn nhất của vật liệu đắp nền đường khoảng 100 mm trở xuống để nền đồng nhất, dễ đầm.
Từ vựng:
• 路床 (ろしょう): Nền đường (lớp đất dưới mặt đường)
• 切土 (きりど): Đào đất
• 盛土 (もりど): Đắp đất
• 最大粒径 (さいだいりゅうけい): Cỡ hạt lớn nhất
• 仕上り厚 (しあがりあつ): Chiều dày sau khi hoàn thiện (sau đầm)',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 19);

-- No.20
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 20, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>におけるアスファルト<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めに<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả sau về đầm nén hỗn hợp bê tông nhựa của mặt đường bê tông nhựa, mô tả nào THÍCH HỢP?',
  '[{"ja": "<ruby>初<rt>しょ</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に10〜12 tのタイヤローラで2<ruby>回<rt>かい</rt></ruby>（1<ruby>往<rt>おう</rt></ruby><ruby>復<rt>ふく</rt></ruby>）<ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>行<rt>おこな</rt></ruby>う。", "vi": "Lu sơ bộ (初転圧) thường dùng lu bánh lốp 10〜12 t, lu khoảng 2 lượt (1 lượt đi về)."}, {"ja": "<ruby>二<rt>に</rt></ruby><ruby>次<rt>じ</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に8〜20 tのロードローラで<ruby>行<rt>おこな</rt></ruby>うが，<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>ローラを<ruby>用<rt>もち</rt></ruby>いることもある。", "vi": "Lu thứ hai (二次転圧) thường dùng lu bánh thép (road roller) 8〜20 t, cũng có thể dùng lu rung."}, {"ja": "<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby>は，<ruby>高<rt>たか</rt></ruby>いほうが<ruby>良<rt>よ</rt></ruby>いが，<ruby>高<rt>たか</rt></ruby>すぎるとヘアクラックが<ruby>多<rt>おお</rt></ruby>く<ruby>見<rt>み</rt></ruby>られることがある。", "vi": "Nhiệt độ đầm nén cao thì tốt, nhưng nếu quá cao thì có thể xuất hiện nhiều vết nứt chân chim (hair crack)."}, {"ja": "<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>は，<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>し<ruby>終<rt>しゅう</rt></ruby><ruby>了<rt>りょう</rt></ruby><ruby>後<rt>ご</rt></ruby>，<ruby>初<rt>しょ</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>，<ruby>継<rt>つぎ</rt></ruby><ruby>目<rt>め</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>，<ruby>二<rt>に</rt></ruby><ruby>次<rt>じ</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>，<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げ<ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>の<ruby>順<rt>じゅん</rt></ruby><ruby>序<rt>じょ</rt></ruby>で<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Công tác đầm nén được thực hiện sau khi rải xong, theo thứ tự: lu sơ bộ, lu mối nối, lu thứ hai, lu hoàn thiện."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả thích hợp.
(3) Đúng: nhiệt độ cao giúp hỗn hợp dễ đầm chặt, nhưng nếu quá cao, hỗn hợp mềm bị xô dưới bánh lu và dễ sinh nhiều vết nứt nhỏ (ヘアクラック).
(1) Sai: lu sơ bộ thường dùng lu bánh thép (ロードローラ) 10〜12 t, khoảng 2 lượt (1 đi về). Lu bánh lốp dùng ở lu thứ hai.
(2) Sai: lu thứ hai thường dùng lu bánh lốp (タイヤローラ) 8〜20 t; cũng có thể dùng lu rung.
(4) Sai: thứ tự đúng là lu mối nối (継目転圧) → lu sơ bộ (初転圧) → lu thứ hai (二次転圧) → lu hoàn thiện (仕上げ転圧).
Từ vựng:
• 締固め (しめかため): Đầm nén
• 初転圧 (しょてんあつ): Lu sơ bộ
• 二次転圧 (にじてんあつ): Lu thứ hai (lu chính)
• 継目転圧 (つぎめてんあつ): Lu mối nối
• 敷均し (しきならし): Rải, san phẳng',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 20);

-- No.21
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 21, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>補<rt>ほ</rt></ruby><ruby>修<rt>しゅう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về phương pháp sửa chữa mặt đường bê tông nhựa, mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "オーバーレイ<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>既<rt>き</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>上<rt>うえ</rt></ruby>に，<ruby>加<rt>か</rt></ruby><ruby>熱<rt>ねつ</rt></ruby>アスファルト<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>外<rt>がい</rt></ruby>の<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>して，<ruby>薄<rt>うす</rt></ruby>い<ruby>封<rt>ふう</rt></ruby>かん<ruby>層<rt>そう</rt></ruby>を<ruby>設<rt>もう</rt></ruby>ける<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp phủ tăng cường (overlay) là phương pháp dùng vật liệu khác ngoài hỗn hợp bê tông nhựa nóng để tạo một lớp láng kín mỏng trên mặt đường hiện có."}, {"ja": "<ruby>打<rt>うち</rt></ruby><ruby>換<rt>か</rt></ruby>え<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>不<rt>ふ</rt></ruby><ruby>良<rt>りょう</rt></ruby>な<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>一<rt>いち</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>分<rt>ぶん</rt></ruby>，<ruby>又<rt>また</rt></ruby>は<ruby>全<rt>ぜん</rt></ruby><ruby>部<rt>ぶ</rt></ruby>を<ruby>取<rt>と</rt></ruby>り<ruby>除<rt>のぞ</rt></ruby>き，<ruby>新<rt>あたら</rt></ruby>しい<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp thay thế (打換え) là loại bỏ một phần hoặc toàn bộ mặt đường hư hỏng và làm mặt đường mới."}, {"ja": "<ruby>切<rt>せっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>路<rt>ろ</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>凹<rt>おう</rt></ruby><ruby>凸<rt>とつ</rt></ruby>を<ruby>削<rt>けず</rt></ruby>り<ruby>除<rt>じょ</rt></ruby><ruby>去<rt>きょ</rt></ruby>し，<ruby>不<rt>ふ</rt></ruby><ruby>陸<rt>りく</rt></ruby>や<ruby>段<rt>だん</rt></ruby><ruby>差<rt>さ</rt></ruby>を<ruby>解<rt>かい</rt></ruby><ruby>消<rt>しょう</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp cào bóc (切削) là cào bỏ chỗ lồi lõm của mặt đường để khắc phục mặt không bằng phẳng và chênh cao."}, {"ja": "パッチング<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>局<rt>きょく</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>的<rt>てき</rt></ruby>なひび<ruby>割<rt>わ</rt></ruby>れやくぼみ，<ruby>段<rt>だん</rt></ruby><ruby>差<rt>さ</rt></ruby><ruby>等<rt>など</rt></ruby>を<ruby>応<rt>おう</rt></ruby><ruby>急<rt>きゅう</rt></ruby><ruby>的<rt>てき</rt></ruby>に<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>で<ruby>充<rt>じゅう</rt></ruby><ruby>塡<rt>てん</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp vá (patching) là trám tạm thời các vết nứt, ổ gà, chênh cao… cục bộ bằng vật liệu mặt đường."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả không thích hợp.
(1) Sai: オーバーレイ工法 là rải thêm lớp hỗn hợp bê tông nhựa nóng (加熱アスファルト混合物) dày khoảng 3 cm trở lên lên mặt đường hiện có. Mô tả trong đề (dùng vật liệu khác, tạo lớp láng kín mỏng 封かん層) là phương pháp xử lý bề mặt (表面処理工法).
(2) Đúng: 打換え工法 dùng khi hư hỏng nặng, đào bỏ và làm lại mặt đường.
(3) Đúng: 切削工法 dùng máy cào bóc để loại bỏ chỗ lồi, chênh cao.
(4) Đúng: パッチング là vá tạm thời các hư hỏng cục bộ.
Từ vựng:
• 補修工法 (ほしゅうこうほう): Phương pháp sửa chữa
• 封かん層 (ふうかんそう): Lớp láng kín
• 打換え (うちかえ): Thay thế (làm lại)
• 切削 (せっさく): Cào bóc
• 不陸 (ふりく): Mặt không bằng phẳng',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 21);

-- No.22
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 22, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のコンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về thi công mặt đường bê tông xi măng, mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>コンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>は，<ruby>厚<rt>あつ</rt></ruby>さ30 cm <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は<ruby>上<rt>じょう</rt></ruby><ruby>層<rt>そう</rt></ruby>と<ruby>下<rt>か</rt></ruby><ruby>層<rt>そう</rt></ruby>に<ruby>分<rt>わ</rt></ruby>けて<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する。", "vi": "Móng đường của mặt đường bê tông thông thường, khi dày từ 30 cm trở lên thì thi công chia thành lớp trên và lớp dưới."}, {"ja": "<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>コンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>は，コンクリート<ruby>版<rt>ばん</rt></ruby>が<ruby>膨<rt>ぼう</rt></ruby><ruby>張<rt>ちょう</rt></ruby>・<ruby>収<rt>しゅう</rt></ruby><ruby>縮<rt>しゅく</rt></ruby>できるよう，<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>上<rt>じょう</rt></ruby>に<ruby>厚<rt>あつ</rt></ruby>さ2cm <ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby>の<ruby>砂<rt>じゃ</rt></ruby><ruby>利<rt>り</rt></ruby>を<ruby>敷<rt>ふ</rt></ruby><ruby>設<rt>せつ</rt></ruby>する。", "vi": "Ở móng đường của mặt đường bê tông thông thường, để tấm bê tông có thể giãn nở – co ngót, rải lớp sỏi (cát) dày khoảng 2 cm trên mặt móng."}, {"ja": "<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>コンクリート<ruby>版<rt>ばん</rt></ruby>の<ruby>縦<rt>たて</rt></ruby><ruby>目<rt>め</rt></ruby><ruby>地<rt>じ</rt></ruby>は，<ruby>版<rt>ばん</rt></ruby>の<ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>に<ruby>対<rt>たい</rt></ruby><ruby>応<rt>おう</rt></ruby>するよう，<ruby>車<rt>しゃ</rt></ruby><ruby>線<rt>せん</rt></ruby>に<ruby>直<rt>ちょっ</rt></ruby><ruby>交<rt>こう</rt></ruby>する<ruby>方<rt>ほう</rt></ruby><ruby>向<rt>こう</rt></ruby>に<ruby>設<rt>もう</rt></ruby>ける。", "vi": "Khe dọc của tấm bê tông thông thường được bố trí theo phương vuông góc với làn xe để thích ứng với thay đổi nhiệt độ của tấm."}, {"ja": "<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>コンクリート<ruby>版<rt>ばん</rt></ruby>の<ruby>縦<rt>たて</rt></ruby><ruby>目<rt>め</rt></ruby><ruby>地<rt>じ</rt></ruby>は，ひび<ruby>割<rt>わ</rt></ruby>れが<ruby>生<rt>しょう</rt></ruby>じても<ruby>亀<rt>き</rt></ruby><ruby>裂<rt>れつ</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きくならないためと，<ruby>版<rt>ばん</rt></ruby>に<ruby>段<rt>だん</rt></ruby><ruby>差<rt>さ</rt></ruby>が<ruby>生<rt>しょう</rt></ruby>じないためにダミー<ruby>目<rt>め</rt></ruby><ruby>地<rt>じ</rt></ruby>が<ruby>設<rt>もう</rt></ruby>けられる。", "vi": "Ở khe dọc của tấm bê tông thông thường, bố trí khe giả (dummy) để dù có nứt thì vết nứt không mở rộng và tấm không bị chênh cao."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả không thích hợp.
(3) Sai: khe dọc (縦目地) được bố trí SONG SONG với hướng xe chạy (thường ở ranh giới làn xe). Khe bố trí vuông góc với làn xe để thích ứng co giãn do nhiệt độ là khe ngang (横目地: khe giãn 膨張目地, khe co 収縮目地).
(1) Đúng: móng đường dày từ 30 cm trở lên chia làm móng trên và móng dưới để thi công, đầm chặt đều.
(2) Đúng (theo đề): lớp cát/sỏi mỏng khoảng 2 cm (hoặc giấy lót, nhũ tương nhựa…) giảm ma sát giữa tấm bê tông và móng để tấm tự do co giãn.
(4) Đúng: khe dọc thường là khe giả có thanh truyền lực/thanh liên kết (タイバー), giữ vết nứt không mở rộng và hai tấm không chênh cao.
Từ vựng:
• 路盤 (ろばん): Móng đường
• 縦目地 (たてめじ): Khe dọc
• 横目地 (よこめじ): Khe ngang
• ダミー目地 (ダミーめじ): Khe giả
• 膨張・収縮 (ぼうちょう・しゅうしゅく): Giãn nở – co ngót',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 22);

-- No.23
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 23, '専門土木',
  'コンクリートダムの<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về thi công đập bê tông, mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>転<rt>てん</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>工<rt>こう</rt></ruby>は，ダム<ruby>本<rt>ほん</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>にとりかかるまでに<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>な<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>で，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>や<ruby>土<rt>ど</rt></ruby><ruby>捨<rt>すて</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うものである。", "vi": "Công trình dẫn dòng (転流工) là công việc cần thiết trước khi bắt đầu thi công thân đập, thực hiện các hạng mục như đường công vụ, bãi thải đất…"}, {"ja": "<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>岩<rt>がん</rt></ruby><ruby>盤<rt>ばん</rt></ruby>に<ruby>損<rt>そん</rt></ruby><ruby>傷<rt>しょう</rt></ruby>を<ruby>与<rt>あた</rt></ruby>えることが<ruby>少<rt>すく</rt></ruby>なく，<ruby>大<rt>たい</rt></ruby><ruby>量<rt>りょう</rt></ruby><ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>に<ruby>対<rt>たい</rt></ruby><ruby>応<rt>おう</rt></ruby>できるベンチカット<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>が<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>である。", "vi": "Đào móng (基礎掘削工) thường dùng phương pháp đào bậc thang (bench cut), ít gây hư hại cho đá nền và đáp ứng được khối lượng đào lớn."}, {"ja": "<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>工<rt>こう</rt></ruby>は，セメントミルク<ruby>等<rt>など</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いて，ダムの<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>岩<rt>がん</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>状<rt>じょう</rt></ruby><ruby>態<rt>たい</rt></ruby>が<ruby>均<rt>きん</rt></ruby><ruby>一<rt>いつ</rt></ruby>ではない<ruby>弱<rt>じゃく</rt></ruby><ruby>部<rt>ぶ</rt></ruby>の<ruby>補<rt>ほ</rt></ruby><ruby>強<rt>きょう</rt></ruby>，<ruby>改<rt>かい</rt></ruby><ruby>良<rt>りょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うものである。", "vi": "Xử lý nền (基礎処理工) dùng vữa xi măng… để gia cố, cải tạo các phần yếu ở những nơi trạng thái đá nền của đập không đồng đều."}, {"ja": "RCD <ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>単<rt>たん</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>量<rt>りょう</rt></ruby>が<ruby>少<rt>すく</rt></ruby>なく，<ruby>超<rt>ちょう</rt></ruby><ruby>硬<rt>かた</rt></ruby><ruby>練<rt>ね</rt></ruby>りに<ruby>配<rt>はい</rt></ruby><ruby>合<rt>ごう</rt></ruby>されたコンクリートを<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>ローラで<ruby>締<rt>し</rt></ruby>め<ruby>固<rt>かた</rt></ruby>める<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp RCD là phương pháp dùng lu rung để đầm bê tông có lượng nước đơn vị ít, cấp phối siêu khô."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả không thích hợp.
(1) Sai: 転流工 là công trình dẫn dòng — chuyển tạm dòng sông sang đường khác (đường hầm dẫn dòng, kênh dẫn dòng) để thi công đập trên lòng sông khô. Đường công vụ, bãi thải đất… thuộc công tác chuẩn bị / công trình tạm (準備工・仮設備工).
(2) Đúng: ベンチカット工法 đào theo từng bậc, phù hợp đào khối lượng lớn; phần sát mặt nền hoàn thiện đào cẩn thận để không làm hỏng đá nền.
(3) Đúng: 基礎処理工 phụt vữa (グラウチング) như consolidation grouting, curtain grouting để gia cố, chống thấm nền đá.
(4) Đúng: bê tông RCD (Roller Compacted Dam-concrete) là bê tông siêu khô, rải bằng máy ủi và đầm bằng lu rung.
Từ vựng:
• 転流工 (てんりゅうこう): Công trình dẫn dòng
• 基礎掘削 (きそくっさく): Đào móng
• 基礎岩盤 (きそがんばん): Đá nền móng
• 基礎処理工 (きそしょりこう): Xử lý nền
• 超硬練り (ちょうかたねり): Cấp phối siêu khô',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 23);

-- No.24
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 24, '専門土木',
  'トンネルの<ruby>山<rt>さん</rt></ruby><ruby>岳<rt>がく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>における<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về đào hầm theo phương pháp hầm núi (山岳工法), mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>は，<ruby>発<rt>はっ</rt></ruby><ruby>破<rt>ぱ</rt></ruby><ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>に<ruby>比<rt>くら</rt></ruby>べて<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>や<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>が<ruby>比<rt>ひ</rt></ruby><ruby>較<rt>かく</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>少<rt>すく</rt></ruby>ない。", "vi": "Đào bằng máy ít tiếng ồn và rung động hơn so với đào bằng nổ mìn."}, {"ja": "<ruby>発<rt>はっ</rt></ruby><ruby>破<rt>ぱ</rt></ruby><ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>は，<ruby>主<rt>おも</rt></ruby>に<ruby>地<rt>ち</rt></ruby><ruby>質<rt>しつ</rt></ruby>が<ruby>軟<rt>なん</rt></ruby><ruby>岩<rt>がん</rt></ruby>の<ruby>地<rt>じ</rt></ruby><ruby>山<rt>やま</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Đào bằng nổ mìn chủ yếu được dùng cho khối đất đá có địa chất là đá mềm."}, {"ja": "<ruby>全<rt>ぜん</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，トンネルの<ruby>全<rt>ぜん</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>を<ruby>一<rt>いち</rt></ruby><ruby>度<rt>ど</rt></ruby>に<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp đào toàn tiết diện là đào toàn bộ tiết diện đường hầm trong một lần."}, {"ja": "ベンチカット<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>にトンネル<ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>を<ruby>上<rt>じょう</rt></ruby><ruby>下<rt>げ</rt></ruby>に<ruby>分<rt>ぶん</rt></ruby><ruby>割<rt>かつ</rt></ruby>して<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp đào bậc (bench cut) thông thường là chia tiết diện đường hầm thành phần trên và phần dưới để đào."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không thích hợp.
(2) Sai: đào nổ mìn (発破掘削) chủ yếu dùng cho đá cứng đến đá trung bình (硬岩〜中硬岩). Với đá mềm, đất (軟岩・土砂) thường dùng đào bằng máy (機械掘削).
(1) Đúng: đào bằng máy (máy đào tiết diện từng phần, máy xúc…) ít tiếng ồn, rung động hơn và ít làm xáo trộn khối đất đá xung quanh.
(3) Đúng: 全断面工法 đào cả tiết diện một lần, phù hợp đá tốt, ổn định.
(4) Đúng: ベンチカット工法 chia thành bậc trên và bậc dưới (đôi khi 3 bậc), dùng phổ biến khi đất đá kém ổn định hơn.
Từ vựng:
• 山岳工法 (さんがくこうほう): Phương pháp hầm núi
• 発破掘削 (はっぱくっさく): Đào bằng nổ mìn
• 機械掘削 (きかいくっさく): Đào bằng máy
• 軟岩 (なんがん): Đá mềm
• 地山 (じやま): Khối đất đá tự nhiên',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 24);

-- No.25
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 25, '専門土木',
  '<ruby>海<rt>かい</rt></ruby><ruby>岸<rt>がん</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>形<rt>けい</rt></ruby><ruby>式<rt>しき</rt></ruby>の<ruby>特<rt>とく</rt></ruby><ruby>徴<rt>ちょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về đặc điểm các dạng đê biển (海岸堤防), mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>直<rt>ちょく</rt></ruby><ruby>立<rt>りつ</rt></ruby><ruby>型<rt>がた</rt></ruby>は，<ruby>比<rt>ひ</rt></ruby><ruby>較<rt>かく</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>良<rt>りょう</rt></ruby><ruby>好<rt>こう</rt></ruby>な<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>で，<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>地<rt>ち</rt></ruby>が<ruby>容<rt>よう</rt></ruby><ruby>易<rt>い</rt></ruby>に<ruby>得<rt>え</rt></ruby>られない<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>に<ruby>適<rt>てき</rt></ruby>している。", "vi": "Dạng tường đứng phù hợp với nền đất tương đối tốt, ở nơi khó có được đất làm đê."}, {"ja": "<ruby>傾<rt>けい</rt></ruby><ruby>斜<rt>しゃ</rt></ruby><ruby>型<rt>がた</rt></ruby>は，<ruby>比<rt>ひ</rt></ruby><ruby>較<rt>かく</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby>な<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>で，<ruby>堤<rt>てい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>が<ruby>容<rt>よう</rt></ruby><ruby>易<rt>い</rt></ruby>に<ruby>得<rt>え</rt></ruby>られる<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>に<ruby>適<rt>てき</rt></ruby>している。", "vi": "Dạng mái nghiêng phù hợp với nền đất tương đối yếu, ở nơi dễ có được đất đá làm thân đê."}, {"ja": "<ruby>緩<rt>かん</rt></ruby><ruby>傾<rt>けい</rt></ruby><ruby>斜<rt>しゃ</rt></ruby><ruby>型<rt>がた</rt></ruby>は，<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>地<rt>ち</rt></ruby>が<ruby>広<rt>ひろ</rt></ruby>く<ruby>得<rt>え</rt></ruby>られる<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>や，<ruby>海<rt>かい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>浴<rt>よく</rt></ruby><ruby>場<rt>じょう</rt></ruby><ruby>等<rt>など</rt></ruby>に<ruby>利<rt>り</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>に<ruby>適<rt>てき</rt></ruby>している。", "vi": "Dạng mái thoải phù hợp với nơi có được diện tích đất làm đê rộng, hoặc nơi được sử dụng làm bãi tắm biển…"}, {"ja": "<ruby>混<rt>こん</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>型<rt>がた</rt></ruby>は，<ruby>水<rt>すい</rt></ruby><ruby>深<rt>しん</rt></ruby>が<ruby>割<rt>わり</rt></ruby><ruby>合<rt>あい</rt></ruby>に<ruby>深<rt>ふか</rt></ruby>く，<ruby>比<rt>ひ</rt></ruby><ruby>較<rt>かく</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>良<rt>りょう</rt></ruby><ruby>好<rt>こう</rt></ruby>な<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>に<ruby>適<rt>てき</rt></ruby>している。", "vi": "Dạng hỗn hợp phù hợp với nơi nước tương đối sâu, nền đất tương đối tốt."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả không thích hợp.
(4) Sai: dạng hỗn hợp (混成型 — phần dưới mái nghiêng/đá đổ, phần trên tường đứng) phù hợp với nơi nước tương đối sâu và nền đất tương đối YẾU (比較的軟弱な地盤), vì phần đá đổ bên dưới phân bố tải trọng xuống nền.
(1) Đúng: 直立型 chiếm ít mặt bằng, nhưng tải trọng tập trung nên cần nền tốt.
(2) Đúng: 傾斜型 có đáy rộng, tải trọng phân bố đều nên hợp nền yếu; cần nhiều đất đá đắp.
(3) Đúng: 緩傾斜型 mái rất thoải, cần mặt bằng rộng, thân thiện với người sử dụng bờ biển (bãi tắm…).
Từ vựng:
• 海岸堤防 (かいがんていぼう): Đê biển
• 直立型 (ちょくりつがた): Dạng tường đứng
• 傾斜型 (けいしゃがた): Dạng mái nghiêng
• 緩傾斜型 (かんけいしゃがた): Dạng mái thoải
• 混成型 (こんせいがた): Dạng hỗn hợp',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 25);

-- No.26
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 26, '専門土木',
  'ケーソン<ruby>式<rt>しき</rt></ruby><ruby>混<rt>こん</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>堤<rt>てい</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về thi công đê chắn sóng hỗn hợp kiểu thùng chìm (ケーソン式混成堤), mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "ケーソンの<ruby>底<rt>てい</rt></ruby><ruby>面<rt>めん</rt></ruby>が<ruby>据<rt>すえ</rt></ruby><ruby>付<rt>つ</rt></ruby>け<ruby>面<rt>めん</rt></ruby>に<ruby>近<rt>ちか</rt></ruby>づいたら，<ruby>注<rt>ちゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>を<ruby>一<rt>いち</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>止<rt>と</rt></ruby>め，<ruby>潜<rt>せん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>士<rt>し</rt></ruby>によって<ruby>正<rt>せい</rt></ruby><ruby>確<rt>かく</rt></ruby>な<ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>を<ruby>決<rt>き</rt></ruby>めたのち，ふたたび<ruby>注<rt>ちゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>して<ruby>正<rt>ただ</rt></ruby>しく<ruby>据<rt>す</rt></ruby>え<ruby>付<rt>つ</rt></ruby>ける。", "vi": "Khi đáy thùng chìm đến gần mặt đặt, tạm dừng bơm nước vào, thợ lặn xác định vị trí chính xác, sau đó lại bơm nước vào để đặt đúng vị trí."}, {"ja": "<ruby>据<rt>す</rt></ruby>え<ruby>付<rt>つ</rt></ruby>けたケーソンは，できるだけゆっくりケーソン<ruby>内<rt>ない</rt></ruby><ruby>部<rt>ぶ</rt></ruby>に<ruby>中<rt>なか</rt></ruby><ruby>詰<rt>づ</rt></ruby>めを<ruby>行<rt>おこな</rt></ruby>って，ケーソンの<ruby>質<rt>しつ</rt></ruby><ruby>量<rt>りょう</rt></ruby>を<ruby>増<rt>ま</rt></ruby>し，<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>高<rt>たか</rt></ruby>める。", "vi": "Thùng chìm sau khi đặt xong được đổ vật liệu lấp lòng (中詰め) vào bên trong càng chậm càng tốt, để tăng khối lượng thùng chìm và nâng cao tính ổn định."}, {"ja": "ケーソンは，<ruby>波<rt>なみ</rt></ruby>が<ruby>静<rt>しず</rt></ruby>かなときを<ruby>選<rt>えら</rt></ruby>び，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>にケーソンにワイヤをかけて<ruby>引<rt>ひ</rt></ruby>き<ruby>船<rt>ふね</rt></ruby>により<ruby>据<rt>すえ</rt></ruby><ruby>付<rt>つ</rt></ruby>け，<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>までえい<ruby>航<rt>こう</rt></ruby>する。", "vi": "Thùng chìm được kéo ra hiện trường vào lúc sóng lặng, thông thường bằng cách móc cáp vào thùng chìm và dùng tàu kéo để kéo."}, {"ja": "<ruby>中<rt>なか</rt></ruby><ruby>詰<rt>づ</rt></ruby>め<ruby>後<rt>ご</rt></ruby>は，<ruby>波<rt>なみ</rt></ruby>によって<ruby>中<rt>なか</rt></ruby><ruby>詰<rt>づ</rt></ruby>め<ruby>材<rt>ざい</rt></ruby>が<ruby>洗<rt>あら</rt></ruby>い<ruby>出<rt>だ</rt></ruby>されないように，ケーソンの<ruby>蓋<rt>ふた</rt></ruby>となるコンクリートを<ruby>打<rt>だ</rt></ruby><ruby>設<rt>せつ</rt></ruby>する。", "vi": "Sau khi lấp lòng, đổ bê tông làm nắp thùng chìm để vật liệu lấp lòng không bị sóng cuốn trôi."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không thích hợp.
(2) Sai: thùng chìm sau khi đặt chỉ đứng nhờ nước bên trong nên rất dễ bị sóng làm xê dịch; phải lấp lòng (cát, đá…) NGAY / NHANH CHÓNG (速やかに) để tăng trọng lượng và ổn định, không phải "càng chậm càng tốt".
(1) Đúng: bơm nước vào để hạ chìm; khi gần chạm đáy thì dừng lại, chỉnh vị trí (có thợ lặn kiểm tra) rồi bơm tiếp để đặt.
(3) Đúng: chọn lúc sóng lặng, móc cáp và dùng tàu kéo kéo nổi thùng chìm (えい航) đến hiện trường.
(4) Đúng: đổ bê tông nắp (蓋コンクリート) ngay sau khi lấp lòng để chống sóng cuốn trôi vật liệu lấp.
Từ vựng:
• ケーソン: Thùng chìm (caisson)
• 混成堤 (こんせいてい): Đê chắn sóng hỗn hợp
• 据付け (すえつけ): Lắp đặt
• 中詰め (なかづめ): Lấp lòng (vật liệu đổ bên trong)
• えい航 (えいこう): Kéo (bằng tàu kéo)',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 26);

-- No.27
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 27, '専門土木',
  '<ruby>鉄<rt>てつ</rt></ruby><ruby>道<rt>どう</rt></ruby>の「<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby>の<ruby>用<rt>よう</rt></ruby><ruby>語<rt>ご</rt></ruby>」と「<ruby>説<rt>せつ</rt></ruby><ruby>明<rt>めい</rt></ruby>」に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。
［<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby>の<ruby>用<rt>よう</rt></ruby><ruby>語<rt>ご</rt></ruby>］［<ruby>説<rt>せつ</rt></ruby><ruby>明<rt>めい</rt></ruby>］',
  'Trong các tổ hợp "thuật ngữ đường ray" (軌道の用語) và "giải thích" (説明) của đường sắt sau, tổ hợp nào KHÔNG THÍCH HỢP?
[Thuật ngữ đường ray] [Giải thích]',
  '[{"ja": "スラック　…　<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>部<rt>ぶ</rt></ruby>において<ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby>の<ruby>通<rt>つう</rt></ruby><ruby>過<rt>か</rt></ruby>を<ruby>円<rt>えん</rt></ruby><ruby>滑<rt>かつ</rt></ruby>にするために<ruby>軌<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>縮<rt>しゅく</rt></ruby><ruby>小<rt>しょう</rt></ruby>する<ruby>量<rt>りょう</rt></ruby>のこと", "vi": "Slack (スラック) … Lượng THU HẸP khổ đường ở đoạn cong để tàu chạy qua trơn tru"}, {"ja": "カント　…　<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>部<rt>ぶ</rt></ruby>において<ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby>の<ruby>転<rt>てん</rt></ruby><ruby>倒<rt>とう</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するために<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>外<rt>そと</rt></ruby><ruby>側<rt>がわ</rt></ruby>レールを<ruby>高<rt>たか</rt></ruby>くすること", "vi": "Cant (カント) … Nâng cao ray phía ngoài đường cong để chống lật tàu ở đoạn cong"}, {"ja": "<ruby>軌<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>　…　<ruby>両<rt>りょう</rt></ruby><ruby>側<rt>がわ</rt></ruby>のレール<ruby>頭<rt>とう</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>間<rt>かん</rt></ruby>の<ruby>最<rt>さい</rt></ruby><ruby>短<rt>たん</rt></ruby><ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby>のこと", "vi": "Khổ đường (軌間) … Khoảng cách ngắn nhất giữa đầu ray hai bên"}, {"ja": "スラブ<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby>　…　プレキャストのコンクリート<ruby>版<rt>ばん</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いた<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby>のこと", "vi": "Đường ray tấm (スラブ軌道) … Đường ray dùng tấm bê tông đúc sẵn"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp không thích hợp.
(1) Sai: スラック là lượng MỞ RỘNG (拡大) khổ đường ở đoạn cong (ray phía trong được dịch vào trong), để bánh xe của toa có trục cố định chạy qua đường cong trơn tru — không phải thu hẹp (縮小).
(2) Đúng: カント là chênh cao giữa ray ngoài và ray trong ở đường cong, chống lại lực ly tâm, chống lật.
(3) Đúng: 軌間 là khoảng cách ngắn nhất giữa mặt trong đầu hai ray (vd 1,067 mm đường sắt thường ở Nhật).
(4) Đúng: スラブ軌道 là đặt ray lên tấm bê tông đúc sẵn (đệm vữa nhựa xi măng), thay cho lớp đá ba-lát.
Từ vựng:
• 軌道 (きどう): Đường ray
• 軌間 (きかん): Khổ đường
• 曲線部 (きょくせんぶ): Đoạn cong
• 拡大 (かくだい): Mở rộng
• 縮小 (しゅくしょう): Thu hẹp',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 27);

-- No.28
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 28, '専門土木',
  '<ruby>鉄<rt>てつ</rt></ruby><ruby>道<rt>どう</rt></ruby>（<ruby>在<rt>ざい</rt></ruby><ruby>来<rt>らい</rt></ruby><ruby>線<rt>せん</rt></ruby>）の<ruby>営<rt>えい</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>及<rt>およ</rt></ruby>びこれに<ruby>近<rt>きん</rt></ruby><ruby>接<rt>せつ</rt></ruby>した<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về thi công trong phạm vi tuyến đường sắt đang khai thác (đường sắt thường) và gần tuyến đó, mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>重<rt>じゅう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>による<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>は，<ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby>の<ruby>近<rt>きん</rt></ruby><ruby>接<rt>せつ</rt></ruby>から<ruby>通<rt>つう</rt></ruby><ruby>過<rt>か</rt></ruby>の<ruby>完<rt>かん</rt></ruby><ruby>了<rt>りょう</rt></ruby>まで<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>界<rt>かい</rt></ruby>をおかさないよう<ruby>注<rt>ちゅう</rt></ruby><ruby>意<rt>い</rt></ruby>して<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Công việc bằng máy móc hạng nặng được tiến hành cẩn thận để không xâm phạm giới hạn kiến trúc (建築限界) từ khi tàu đến gần cho đến khi tàu đi qua hết."}, {"ja": "<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>が<ruby>信<rt>しん</rt></ruby><ruby>号<rt>ごう</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>間<rt>かん</rt></ruby>では，バール・スパナ・スチールテープ<ruby>等<rt>など</rt></ruby>の<ruby>金<rt>きん</rt></ruby><ruby>属<rt>ぞく</rt></ruby>による<ruby>短<rt>たん</rt></ruby><ruby>絡<rt>らく</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>する。", "vi": "Khi vị trí thi công nằm trong khu vực có tín hiệu, phải ngăn ngừa chập mạch do kim loại như xà beng, cờ lê, thước thép…"}, {"ja": "<ruby>営<rt>えい</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>線<rt>せん</rt></ruby>での<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>のため，<ruby>所<rt>しょ</rt></ruby><ruby>要<rt>よう</rt></ruby>の<ruby>防<rt>ぼう</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>策<rt>さく</rt></ruby>を<ruby>設<rt>もう</rt></ruby>け<ruby>定<rt>てい</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>的<rt>てき</rt></ruby>に<ruby>点<rt>てん</rt></ruby><ruby>検<rt>けん</rt></ruby>する。", "vi": "Để bảo đảm an toàn trên tuyến đang khai thác, bố trí các biện pháp bảo vệ cần thiết và kiểm tra định kỳ."}, {"ja": "<ruby>重<rt>じゅう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>重<rt>じゅう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby>の<ruby>講<rt>こう</rt></ruby><ruby>習<rt>しゅう</rt></ruby><ruby>会<rt>かい</rt></ruby><ruby>修<rt>しゅう</rt></ruby><ruby>了<rt>りょう</rt></ruby><ruby>証<rt>しょう</rt></ruby>の<ruby>写<rt>うつ</rt></ruby>しを<ruby>添<rt>そ</rt></ruby>え，<ruby>監<rt>かん</rt></ruby><ruby>督<rt>とく</rt></ruby><ruby>員<rt>いん</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>承<rt>しょう</rt></ruby><ruby>認<rt>にん</rt></ruby>を<ruby>得<rt>え</rt></ruby>る。", "vi": "Người vận hành máy móc hạng nặng phải đính kèm bản sao chứng chỉ hoàn thành khoá học vận hành an toàn máy móc hạng nặng và được người giám sát… chấp thuận."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả không thích hợp.
(1) Sai: khi tàu đến gần cho tới khi tàu đi qua hết, công việc bằng máy móc hạng nặng phải TẠM DỪNG (một cách nguyên tắc), không phải vẫn tiếp tục làm "cẩn thận để không xâm phạm giới hạn kiến trúc".
(2) Đúng: trong khu vực tín hiệu, mạch điện ray (軌道回路) có thể bị kim loại nối tắt giữa hai ray → tín hiệu báo sai; phải ngăn chập mạch.
(3) Đúng: bố trí rào chắn, biện pháp phòng hộ và kiểm tra định kỳ.
(4) Đúng: người vận hành phải nộp bản sao chứng chỉ khoá học vận hành an toàn và được người giám sát (監督員等) chấp thuận.
Từ vựng:
• 営業線 (えいぎょうせん): Tuyến đang khai thác
• 建築限界 (けんちくげんかい): Giới hạn kiến trúc (khổ giới hạn)
• 短絡 (たんらく): Chập mạch (nối tắt)
• 防護策 (ぼうごさく): Biện pháp phòng hộ
• 承認 (しょうにん): Chấp thuận',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 28);

-- No.29
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 29, '専門土木',
  'シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về phương pháp khiên đào (シールド工法), mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>泥<rt>でい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>式<rt>しき</rt></ruby>シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>泥<rt>でい</rt></ruby><ruby>水<rt>すい</rt></ruby>を<ruby>循<rt>じゅん</rt></ruby><ruby>環<rt>かん</rt></ruby>させ，<ruby>泥<rt>でい</rt></ruby><ruby>水<rt>すい</rt></ruby>によって<ruby>切<rt>きり</rt></ruby><ruby>羽<rt>は</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>を<ruby>図<rt>はか</rt></ruby>る<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Khiên đào kiểu dung dịch bùn (泥水式) là phương pháp tuần hoàn dung dịch bùn và nhờ dung dịch bùn để ổn định gương đào."}, {"ja": "<ruby>泥<rt>でい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>式<rt>しき</rt></ruby>シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>した<ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>に<ruby>添<rt>てん</rt></ruby><ruby>加<rt>か</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>注<rt>ちゅう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>して<ruby>強<rt>きょう</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>的<rt>てき</rt></ruby>に<ruby>攪<rt>かく</rt></ruby><ruby>拌<rt>はん</rt></ruby>し，<ruby>流<rt>りゅう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>輸<rt>ゆ</rt></ruby><ruby>送<rt>そう</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>によって<ruby>地<rt>ち</rt></ruby><ruby>上<rt>じょう</rt></ruby>に<ruby>搬<rt>はん</rt></ruby><ruby>出<rt>しゅつ</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Khiên đào kiểu dung dịch bùn là phương pháp bơm phụ gia vào đất đào được rồi khuấy trộn cưỡng bức, sau đó vận chuyển lên mặt đất bằng phương thức vận chuyển thuỷ lực."}, {"ja": "<ruby>土<rt>ど</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>式<rt>しき</rt></ruby>シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，カッターチャンバー<ruby>内<rt>ない</rt></ruby>に<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>した<ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>を<ruby>充<rt>じゅう</rt></ruby><ruby>満<rt>まん</rt></ruby>させ，<ruby>切<rt>きり</rt></ruby><ruby>羽<rt>は</rt></ruby>の<ruby>土<rt>ど</rt></ruby><ruby>圧<rt>あつ</rt></ruby>と<ruby>平<rt>へい</rt></ruby><ruby>衡<rt>こう</rt></ruby>を<ruby>保<rt>たも</rt></ruby>つ<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Khiên đào kiểu cân bằng áp lực đất (土圧式) là phương pháp lấp đầy khoang cắt (cutter chamber) bằng đất đào được, giữ cân bằng với áp lực đất ở gương đào."}, {"ja": "<ruby>土<rt>ど</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>式<rt>しき</rt></ruby>シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>した<ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>をスクリューコンベヤで<ruby>排<rt>はい</rt></ruby><ruby>土<rt>ど</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Khiên đào kiểu cân bằng áp lực đất là phương pháp thải đất đào được bằng băng tải xoắn (screw conveyor)."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không thích hợp.
(2) Sai: bơm phụ gia (添加材) vào đất đào rồi khuấy trộn cưỡng bức thành bùn đất dẻo là đặc trưng của khiên đào áp lực đất (kiểu 泥土圧式). Khiên đào kiểu dung dịch bùn trộn đất đào với dung dịch bùn trong khoang rồi bơm qua ống (流体輸送) lên mặt đất, tách đất ở trạm xử lý.
(1) Đúng: dung dịch bùn có áp lực giữ ổn định gương đào và tạo màng bùn trên gương.
(3) Đúng: đất đào lấp đầy khoang cắt, áp lực của nó cân bằng với áp lực đất và nước ở gương.
(4) Đúng: đất được thải ra bằng băng tải xoắn, điều chỉnh lượng thải để giữ áp lực.
Từ vựng:
• 泥水式 (でいすいしき): Kiểu dung dịch bùn
• 土圧式 (どあつしき): Kiểu cân bằng áp lực đất
• 切羽 (きりは): Gương đào
• 添加材 (てんかざい): Phụ gia
• 流体輸送 (りゅうたいゆそう): Vận chuyển thuỷ lực (dạng chất lỏng)',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 29);

-- No.30
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 30, '専門土木',
  '<ruby>上<rt>じょう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>道<rt>どう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いる<ruby>配<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>管<rt>かん</rt></ruby>と<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>の<ruby>特<rt>とく</rt></ruby><ruby>徴<rt>ちょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về đặc điểm của ống phân phối nước và mối nối dùng cho cấp nước, mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>鋼<rt>こう</rt></ruby><ruby>管<rt>かん</rt></ruby>の<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>の<ruby>溶<rt>よう</rt></ruby><ruby>接<rt>せつ</rt></ruby>は，<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>がかかり，<ruby>雨<rt>う</rt></ruby><ruby>天<rt>てん</rt></ruby><ruby>時<rt>じ</rt></ruby>には<ruby>溶<rt>よう</rt></ruby><ruby>接<rt>せつ</rt></ruby>に<ruby>注<rt>ちゅう</rt></ruby><ruby>意<rt>い</rt></ruby>しなければならない。", "vi": "Hàn mối nối ống thép tốn thời gian, khi trời mưa phải chú ý đến việc hàn."}, {"ja": "ポリエチレン<ruby>管<rt>かん</rt></ruby>の<ruby>融<rt>ゆう</rt></ruby><ruby>着<rt>ちゃく</rt></ruby><ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>は，<ruby>雨<rt>う</rt></ruby><ruby>天<rt>てん</rt></ruby><ruby>時<rt>じ</rt></ruby>や<ruby>湧<rt>ゆう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>での<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>が<ruby>困<rt>こん</rt></ruby><ruby>難<rt>なん</rt></ruby>である。", "vi": "Mối nối hàn nhiệt (融着) của ống polyetylen khó thi công khi trời mưa hoặc ở nền có nước ngầm chảy ra."}, {"ja": "ダクタイル<ruby>鋳<rt>ちゅう</rt></ruby><ruby>鉄<rt>てつ</rt></ruby><ruby>管<rt>かん</rt></ruby>のメカニカル<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>は，<ruby>地<rt>じ</rt></ruby><ruby>震<rt>しん</rt></ruby>の<ruby>変<rt>へん</rt></ruby><ruby>動<rt>どう</rt></ruby>への<ruby>適<rt>てき</rt></ruby><ruby>応<rt>おう</rt></ruby>が<ruby>困<rt>こん</rt></ruby><ruby>難<rt>なん</rt></ruby>である。", "vi": "Mối nối cơ khí (mechanical) của ống gang dẻo khó thích ứng với biến động do động đất."}, {"ja": "<ruby>硬<rt>こう</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>塩<rt>えん</rt></ruby><ruby>化<rt>か</rt></ruby>ビニル<ruby>管<rt>かん</rt></ruby>の<ruby>接<rt>せっ</rt></ruby><ruby>着<rt>ちゃく</rt></ruby>した<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>は，<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>や<ruby>水<rt>すい</rt></ruby><ruby>密<rt>みつ</rt></ruby><ruby>性<rt>せい</rt></ruby>に<ruby>注<rt>ちゅう</rt></ruby><ruby>意<rt>い</rt></ruby>しなければならない。", "vi": "Mối nối dán của ống PVC cứng phải chú ý đến cường độ và độ kín nước."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả không thích hợp.
(3) Sai: mối nối cơ khí (メカニカル継手) của ống gang dẻo (ダクタイル鋳鉄管) có tính co giãn, uốn được, nên thích ứng TỐT với chuyển vị của nền khi động đất (loại chống động đất còn có cơ cấu chống tuột).
(1) Đúng: ống thép nối bằng hàn, cần thời gian; mưa ảnh hưởng chất lượng mối hàn nên phải che chắn, chú ý.
(2) Đúng: hàn nhiệt (điện) ống polyetylen cần mặt ống khô; trời mưa hoặc nước ngầm chảy ra thì khó thi công.
(4) Đúng: mối nối dán bằng keo của ống PVC cứng cần chú ý cường độ, độ kín nước (thi công đúng, chờ keo khô).
Từ vựng:
• 配水管 (はいすいかん): Ống phân phối nước
• 継手 (つぎて): Mối nối
• 融着 (ゆうちゃく): Hàn nhiệt (nóng chảy dính)
• ダクタイル鋳鉄管 (ダクタイルちゅうてつかん): Ống gang dẻo
• 硬質塩化ビニル管 (こうしつえんかビニルかん): Ống PVC cứng',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 30);

-- No.31
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 31, '専門土木',
  '<ruby>下<rt>げ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>道<rt>どう</rt></ruby>の<ruby>剛<rt>ごう</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>渠<rt>きょ</rt></ruby>を<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する<ruby>際<rt>さい</rt></ruby>の<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の「<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>土<rt>ど</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>分<rt>ぶん</rt></ruby>」と「<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>」の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
［<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>土<rt>ど</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>分<rt>ぶん</rt></ruby>］
・イ：<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby><ruby>土<rt>ど</rt></ruby>（シルト<ruby>及<rt>およ</rt></ruby>び<ruby>有<rt>ゆう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>土<rt>ど</rt></ruby>）
・ロ：<ruby>硬<rt>こう</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>土<rt>ど</rt></ruby>（<ruby>硬<rt>こう</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>粘<rt>ねん</rt></ruby><ruby>土<rt>ど</rt></ruby>，<ruby>礫<rt>れき</rt></ruby><ruby>混<rt>ま</rt></ruby>じり<ruby>土<rt>ど</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>礫<rt>れき</rt></ruby><ruby>混<rt>ま</rt></ruby>じり<ruby>砂<rt>すな</rt></ruby>）
・ハ：<ruby>極<rt>ごく</rt></ruby><ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby><ruby>土<rt>ど</rt></ruby>（<ruby>非<rt>ひ</rt></ruby><ruby>常<rt>じょう</rt></ruby>に<ruby>緩<rt>ゆる</rt></ruby>いシルト<ruby>及<rt>およ</rt></ruby>び<ruby>有<rt>ゆう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>土<rt>ど</rt></ruby>）
［<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>］',
  'Khi thi công cống thoát nước thải loại ống cứng (剛性管渠), tổ hợp giữa "phân loại đất nền móng" và "loại móng" (xem hình dưới) nào sau đây là THÍCH HỢP?
[Phân loại đất nền móng]
・イ: Đất yếu (bùn bụi và đất hữu cơ)
・ロ: Đất cứng (sét cứng, đất lẫn sỏi và cát lẫn sỏi)
・ハ: Đất rất yếu (bùn bụi và đất hữu cơ rất xốp)
[Loại móng] Móng cát / Móng bê tông / Móng bê tông cốt thép (hình dưới)',
  '[{"ja": "イ：<ruby>砂<rt>すな</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>　ロ：コンクリート<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>　ハ：<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>コンクリート<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>", "vi": "(イ) Móng cát　(ロ) Móng bê tông　(ハ) Móng bê tông cốt thép"}, {"ja": "イ：コンクリート<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>　ロ：<ruby>砂<rt>すな</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>　ハ：<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>コンクリート<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>", "vi": "(イ) Móng bê tông　(ロ) Móng cát　(ハ) Móng bê tông cốt thép"}, {"ja": "イ：<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>コンクリート<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>　ロ：<ruby>砂<rt>すな</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>　ハ：コンクリート<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>", "vi": "(イ) Móng bê tông cốt thép　(ロ) Móng cát　(ハ) Móng bê tông"}, {"ja": "イ：<ruby>砂<rt>すな</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>　ロ：<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>コンクリート<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>　ハ：コンクリート<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>", "vi": "(イ) Móng cát　(ロ) Móng bê tông cốt thép　(ハ) Móng bê tông"}]'::jsonb,
  1,
  'Đáp án (2) là tổ hợp thích hợp.
Nguyên tắc: nền càng yếu thì móng của ống cứng (ống bê tông cốt thép, ống sành…) càng phải chắc chắn để ống không bị lún lệch, gãy.
(ロ) Đất cứng (硬質土) → móng cát (砂基礎) là đủ: lớp cát chỉ để đỡ đều thân ống.
(イ) Đất yếu (軟弱土) → móng bê tông (コンクリート基礎) để phân bố tải trọng, chống lún.
(ハ) Đất rất yếu (極軟弱土) → móng bê tông cốt thép (鉄筋コンクリート基礎), có thể kết hợp cọc nếu cần.
Vậy イ: bê tông, ロ: cát, ハ: BTCT → đáp án (2). Các tổ hợp (1), (3), (4) đều đặt móng yếu hơn cho nền yếu hơn hoặc ngược thứ tự nên sai.
Từ vựng:
• 剛性管渠 (ごうせいかんきょ): Cống ống cứng
• 軟弱土 (なんじゃくど): Đất yếu
• 硬質土 (こうしつど): Đất cứng
• 砂基礎 (すなきそ): Móng cát
• 鉄筋コンクリート基礎 (てっきんコンクリートきそ): Móng bê tông cốt thép',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R5-2/q31.png'
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 31);

-- No.32
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 32, '法規',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>，<ruby>休<rt>きゅう</rt></ruby><ruby>憩<rt>けい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả dưới đây về thời giờ làm việc và thời gian nghỉ giải lao, mô tả nào SAI theo Luật Tiêu chuẩn Lao động (労働基準法)?',
  '[{"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に，<ruby>休<rt>きゅう</rt></ruby><ruby>憩<rt>けい</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>除<rt>のぞ</rt></ruby>き1 <ruby>週<rt>しゅう</rt></ruby><ruby>間<rt>かん</rt></ruby>に40 <ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>超<rt>こ</rt></ruby>えて，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby>させてはならない。", "vi": "Về nguyên tắc, người sử dụng lao động không được cho người lao động làm việc quá 40 giờ trong 1 tuần, không tính thời gian nghỉ giải lao."}, {"ja": "<ruby>災<rt>さい</rt></ruby><ruby>害<rt>がい</rt></ruby>その<ruby>他<rt>た</rt></ruby><ruby>避<rt>さ</rt></ruby>けることのできない<ruby>事<rt>じ</rt></ruby><ruby>由<rt>ゆう</rt></ruby>によって，<ruby>臨<rt>りん</rt></ruby><ruby>時<rt>じ</rt></ruby>の<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>がある<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は，<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>行<rt>ぎょう</rt></ruby><ruby>政<rt>せい</rt></ruby><ruby>官<rt>かん</rt></ruby><ruby>庁<rt>ちょう</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>を<ruby>受<rt>う</rt></ruby>けて，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>延<rt>えん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>することができる。", "vi": "Khi có nhu cầu tạm thời do thiên tai hoặc lý do bất khả kháng khác, người sử dụng lao động có thể kéo dài thời giờ làm việc sau khi được cơ quan hành chính cho phép."}, {"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>が8<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>超<rt>こ</rt></ruby>える<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>においては<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>の<ruby>途<rt>と</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>に<ruby>少<rt>すく</rt></ruby>なくとも45 <ruby>分<rt>ふん</rt></ruby>の<ruby>休<rt>きゅう</rt></ruby><ruby>憩<rt>けい</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として，<ruby>一<rt>いっ</rt></ruby><ruby>斉<rt>せい</rt></ruby>に<ruby>与<rt>あた</rt></ruby>えなければならない。", "vi": "Khi thời giờ làm việc vượt quá 8 giờ, người sử dụng lao động phải cho người lao động nghỉ giải lao ít nhất 45 phút giữa giờ làm việc, về nguyên tắc là cho nghỉ đồng loạt."}, {"ja": "<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>は，<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>場<rt>じょう</rt></ruby>を<ruby>異<rt>い</rt></ruby>にする<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>においても，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>適<rt>てき</rt></ruby><ruby>用<rt>よう</rt></ruby>について<ruby>通<rt>つう</rt></ruby><ruby>算<rt>さん</rt></ruby>する。", "vi": "Thời giờ làm việc, kể cả khi làm ở các nơi làm việc khác nhau, vẫn được cộng dồn khi áp dụng các quy định về thời giờ làm việc."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả SAI.
(3) Sai: theo Điều 34 Luật Tiêu chuẩn Lao động, làm việc quá 6 giờ thì nghỉ ít nhất 45 phút, còn quá 8 giờ thì phải nghỉ ít nhất 1 giờ (60 phút) giữa giờ làm việc; thời gian nghỉ về nguyên tắc cho nghỉ đồng loạt. Đề ghi "quá 8 giờ → 45 phút" là sai.
(1) Đúng: Điều 32 — không quá 40 giờ/tuần và 8 giờ/ngày, không tính thời gian nghỉ.
(2) Đúng: Điều 33 — khi có thiên tai hoặc lý do bất khả kháng, được kéo dài thời giờ làm việc với sự cho phép của cơ quan hành chính (gấp quá thì báo cáo sau).
(4) Đúng: Điều 38 — làm ở nhiều nơi làm việc khác nhau thì thời giờ làm việc vẫn cộng dồn.
Từ vựng:
• 休憩時間 (きゅうけいじかん): Thời gian nghỉ giải lao
• 使用者 (しようしゃ): Người sử dụng lao động
• 行政官庁 (ぎょうせいかんちょう): Cơ quan hành chính
• 一斉 (いっせい): Đồng loạt, cùng lúc
• 通算 (つうさん): Cộng dồn, tính gộp',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 32);

-- No.33
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 33, '法規',
  '<ruby>満<rt>まん</rt></ruby>18 <ruby>才<rt>さい</rt></ruby>に<ruby>満<rt>み</rt></ruby>たない<ruby>者<rt>もの</rt></ruby>の<ruby>就<rt>しゅう</rt></ruby><ruby>労<rt>ろう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả dưới đây về việc sử dụng lao động chưa đủ 18 tuổi, mô tả nào SAI theo Luật Tiêu chuẩn Lao động (労働基準法)?',
  '[{"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>毒<rt>どく</rt></ruby><ruby>劇<rt>げき</rt></ruby><ruby>薬<rt>やく</rt></ruby>，<ruby>又<rt>また</rt></ruby>は<ruby>爆<rt>ばく</rt></ruby><ruby>発<rt>はつ</rt></ruby><ruby>性<rt>せい</rt></ruby>の<ruby>原<rt>げん</rt></ruby><ruby>料<rt>りょう</rt></ruby>を<ruby>取<rt>と</rt></ruby>り<ruby>扱<rt>あつか</rt></ruby>う<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby>に<ruby>就<rt>つ</rt></ruby>かせてはならない。", "vi": "Người sử dụng lao động không được giao cho họ công việc xử lý chất độc, chất kịch độc hoặc nguyên liệu dễ nổ."}, {"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，その<ruby>年<rt>ねん</rt></ruby><ruby>齢<rt>れい</rt></ruby>を<ruby>証<rt>しょう</rt></ruby><ruby>明<rt>めい</rt></ruby>する<ruby>後<rt>こう</rt></ruby><ruby>見<rt>けん</rt></ruby><ruby>人<rt>にん</rt></ruby>の<ruby>証<rt>しょう</rt></ruby><ruby>明<rt>めい</rt></ruby><ruby>書<rt>しょ</rt></ruby>を<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>場<rt>じょう</rt></ruby>に<ruby>備<rt>そな</rt></ruby>え<ruby>付<rt>つ</rt></ruby>けなければならない。", "vi": "Người sử dụng lao động phải lưu giữ tại nơi làm việc giấy chứng nhận của người giám hộ để chứng minh tuổi của họ."}, {"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>動<rt>どう</rt></ruby><ruby>力<rt>りょく</rt></ruby>によるクレーンの<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby>をさせてはならない。", "vi": "Người sử dụng lao động không được cho họ vận hành cần trục chạy bằng động cơ."}, {"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>坑<rt>こう</rt></ruby><ruby>内<rt>ない</rt></ruby>で<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby>させてはならない。", "vi": "Người sử dụng lao động không được cho họ làm việc trong hầm lò (坑内)."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả SAI.
(2) Sai: theo Điều 57, với người chưa đủ 18 tuổi, người sử dụng lao động phải lưu giữ tại nơi làm việc giấy chứng nhận hộ tịch (戸籍証明書) chứng minh tuổi, không phải giấy chứng nhận của người giám hộ (後見人).
(1) Đúng: Điều 62 và Quy tắc Tiêu chuẩn Lao động Người chưa thành niên (年少者労働基準規則) Điều 8 cấm giao công việc xử lý chất độc, kịch độc, chất dễ nổ.
(3) Đúng: vận hành cần trục chạy bằng động cơ là công việc nguy hiểm bị cấm (cùng quy tắc trên, Điều 8).
(4) Đúng: Điều 63 — cấm cho người chưa đủ 18 tuổi làm việc trong hầm lò.
Từ vựng:
• 満18才 (まんじゅうはっさい): Đủ 18 tuổi
• 就労 (しゅうろう): Làm việc, đi làm
• 後見人 (こうけんにん): Người giám hộ
• 毒劇薬 (どくげきやく): Chất độc và chất kịch độc
• 坑内 (こうない): Trong hầm lò, trong hầm',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 33);

-- No.34
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 34, '法規',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>選<rt>せん</rt></ruby><ruby>任<rt>にん</rt></ruby>を<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>としない<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby></strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Theo Luật An toàn Vệ sinh Lao động (労働安全衛生法), công việc nào sau đây KHÔNG cần chọn cử người chỉ huy công việc (作業主任者)?',
  '[{"ja": "<ruby>土<rt>ど</rt></ruby><ruby>止<rt>ど</rt></ruby>め<ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>切<rt>き</rt></ruby>りばり<ruby>又<rt>また</rt></ruby>は<ruby>腹<rt>はら</rt></ruby><ruby>起<rt>お</rt></ruby>こしの<ruby>取<rt>とり</rt></ruby><ruby>付<rt>つ</rt></ruby>け<ruby>又<rt>また</rt></ruby>は<ruby>取<rt>と</rt></ruby>り<ruby>外<rt>はず</rt></ruby>しの<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc lắp đặt hoặc tháo dỡ thanh chống ngang (切りばり) hoặc dầm ốp (腹起こし) của hệ chống đỡ vách đất"}, {"ja": "<ruby>高<rt>たか</rt></ruby>さが5m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>のコンクリート<ruby>造<rt>ぞう</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>破<rt>は</rt></ruby><ruby>壊<rt>かい</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc tháo dỡ hoặc phá huỷ công trình bê tông cao từ 5 m trở lên"}, {"ja": "<ruby>既<rt>き</rt></ruby><ruby>製<rt>せい</rt></ruby>コンクリート<ruby>杭<rt>ぐい</rt></ruby>の<ruby>杭<rt>くい</rt></ruby><ruby>打<rt>う</rt></ruby>ちの<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc đóng cọc bê tông đúc sẵn"}, {"ja": "<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>高<rt>たか</rt></ruby>さが2m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>となる<ruby>地<rt>じ</rt></ruby><ruby>山<rt>やま</rt></ruby>の<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc đào nền đất tự nhiên có chiều cao mặt đào từ 2 m trở lên"}]'::jsonb,
  2,
  'Đáp án (3) là công việc không cần 作業主任者.
(3) Đúng (không cần): đóng cọc bê tông đúc sẵn không nằm trong danh sách công việc phải chọn cử 作業主任者 (Điều 14 luật, Điều 6 Lệnh thi hành). Người vận hành máy đóng cọc chỉ cần có chứng chỉ/khoá đào tạo vận hành máy xây dựng.
(1) Cần: phải chọn cử "người chỉ huy công việc hệ chống đỡ vách đất" (土止め支保工作業主任者).
(2) Cần: tháo dỡ, phá huỷ công trình bê tông cao từ 5 m trở lên phải có "người chỉ huy công việc tháo dỡ công trình bê tông" (コンクリート造の工作物の解体等作業主任者).
(4) Cần: đào nền đất tự nhiên cao mặt đào từ 2 m trở lên phải có "người chỉ huy công việc đào đất" (地山の掘削作業主任者).
Từ vựng:
• 作業主任者 (さぎょうしゅにんしゃ): Người chỉ huy công việc
• 選任 (せんにん): Chọn cử, bổ nhiệm
• 土止め支保工 (どどめしほこう): Hệ chống đỡ vách đất
• 既製コンクリート杭 (きせいコンクリートぐい): Cọc bê tông đúc sẵn
• 地山 (じやま): Nền đất tự nhiên',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 34);

-- No.35
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 35, '法規',
  '<ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>監<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>職<rt>しょく</rt></ruby><ruby>務<rt>む</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>正<rt>ただ</rt></ruby>しいものは</strong>どれか。',
  'Trong các mô tả dưới đây về nhiệm vụ của kỹ sư phụ trách (主任技術者) và kỹ sư giám sát (監理技術者), mô tả nào ĐÚNG theo Luật Xây dựng (建設業法)?',
  '[{"ja": "<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby><ruby>書<rt>しょ</rt></ruby>の<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Phải lập hợp đồng thầu phụ của công trình xây dựng đó."}, {"ja": "<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>代<rt>だい</rt></ruby><ruby>金<rt>きん</rt></ruby>の<ruby>支<rt>し</rt></ruby><ruby>払<rt>はら</rt></ruby>いを<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Phải thanh toán tiền thầu phụ của công trình xây dựng đó."}, {"ja": "<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>資<rt>し</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>調<rt>ちょう</rt></ruby><ruby>達<rt>たつ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Phải mua sắm vật tư, thiết bị cho công trình xây dựng đó."}, {"ja": "<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Phải quản lý chất lượng của công trình xây dựng đó."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả đúng.
(4) Đúng: theo Điều 26-4 Luật Xây dựng, 主任技術者 và 監理技術者 phải thực hiện trung thực việc lập kế hoạch thi công, quản lý tiến độ, quản lý chất lượng và các công tác quản lý kỹ thuật khác, cùng với việc chỉ đạo, giám sát kỹ thuật người lao động thi công.
(1) Sai: lập hợp đồng thầu phụ là việc ký kết hợp đồng của doanh nghiệp xây dựng, không phải nhiệm vụ kỹ thuật của 主任技術者・監理技術者.
(2) Sai: thanh toán tiền thầu phụ là nghĩa vụ của doanh nghiệp (nhà thầu chính), không thuộc nhiệm vụ của họ.
(3) Sai: mua sắm vật tư, thiết bị là việc kinh doanh/mua bán, không thuộc nhiệm vụ quản lý kỹ thuật.
Từ vựng:
• 主任技術者 (しゅにんぎじゅつしゃ): Kỹ sư phụ trách
• 監理技術者 (かんりぎじゅつしゃ): Kỹ sư giám sát
• 下請契約書 (したうけけいやくしょ): Hợp đồng thầu phụ
• 資機材 (しきざい): Vật tư và thiết bị
• 品質管理 (ひんしつかんり): Quản lý chất lượng',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 35);

-- No.36
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 36, '法規',
  '<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>の<ruby>最<rt>さい</rt></ruby><ruby>高<rt>こう</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>度<rt>ど</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>令<rt>れい</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。ただし，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>の<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>の<ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>交<rt>こう</rt></ruby><ruby>通<rt>つう</rt></ruby>の<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>の<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>障<rt>しょう</rt></ruby>がないと<ruby>認<rt>みと</rt></ruby>めて<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby>した<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>を<ruby>通<rt>つう</rt></ruby><ruby>行<rt>こう</rt></ruby>する<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>を<ruby>除<rt>のぞ</rt></ruby>く。',
  'Trong các mô tả dưới đây về giới hạn tối đa của xe, mô tả nào ĐÚNG theo Lệnh Hạn chế Xe (車両制限令)? Không xét các xe đi trên tuyến đường mà cơ quan quản lý đường bộ đã chỉ định vì thấy không gây trở ngại cho việc bảo vệ kết cấu đường và phòng ngừa nguy hiểm giao thông.',
  '[{"ja": "<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>の<ruby>幅<rt>はば</rt></ruby>は，2.5 mである。", "vi": "Chiều rộng xe là 2.5 m."}, {"ja": "<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>の<ruby>輪<rt>りん</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>は，10 tである。", "vi": "Tải trọng bánh xe là 10 t."}, {"ja": "<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>の<ruby>高<rt>たか</rt></ruby>さは，4.5 mである。", "vi": "Chiều cao xe là 4.5 m."}, {"ja": "<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>の<ruby>長<rt>なが</rt></ruby>さは，14 mである。", "vi": "Chiều dài xe là 14 m."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả đúng.
(1) Đúng: theo Điều 3 Lệnh Hạn chế Xe, chiều rộng tối đa là 2.5 m.
(2) Sai: tải trọng bánh xe (輪荷重) tối đa là 5 t; 10 t là tải trọng trục (軸重).
(3) Sai: chiều cao tối đa là 3.8 m (đường được chỉ định là 4.1 m), không phải 4.5 m.
(4) Sai: chiều dài tối đa là 12 m, không phải 14 m.
Ghi nhớ thêm: tổng trọng lượng 20 t (đường chỉ định tối đa 25 t), bán kính quay vòng tối thiểu 12 m.
Từ vựng:
• 車両制限令 (しゃりょうせいげんれい): Lệnh Hạn chế Xe
• 最高限度 (さいこうげんど): Giới hạn tối đa
• 輪荷重 (りんかじゅう): Tải trọng bánh xe
• 道路管理者 (どうろかんりしゃ): Cơ quan quản lý đường bộ
• 通行 (つうこう): Lưu thông, đi qua',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 36);

-- No.37
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 37, '法規',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>において，<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>を<strong><ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>としないもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Theo Luật Sông ngòi (河川法), trong phạm vi khu vực sông, việc nào sau đây KHÔNG cần giấy phép của cơ quan quản lý sông?',
  '[{"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>に<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>されているトイレの<ruby>撤<rt>てっ</rt></ruby><ruby>去<rt>きょ</rt></ruby>", "vi": "Tháo dỡ nhà vệ sinh đang đặt trong khu vực sông"}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>の<ruby>上<rt>じょう</rt></ruby><ruby>空<rt>くう</rt></ruby>を<ruby>横<rt>おう</rt></ruby><ruby>断<rt>だん</rt></ruby>する<ruby>送<rt>そう</rt></ruby><ruby>電<rt>でん</rt></ruby><ruby>線<rt>せん</rt></ruby>の<ruby>改<rt>かい</rt></ruby><ruby>築<rt>ちく</rt></ruby>", "vi": "Cải tạo đường dây tải điện vượt ngang trên không phía trên khu vực sông"}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>の<ruby>土<rt>と</rt></ruby><ruby>地<rt>ち</rt></ruby>を<ruby>利<rt>り</rt></ruby><ruby>用<rt>よう</rt></ruby>した<ruby>鉄<rt>てつ</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>橋<rt>きょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>資<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>置<rt>おき</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>", "vi": "Đặt bãi tập kết vật tư cho công trình cầu đường sắt bằng cách sử dụng đất trong khu vực sông"}, {"ja": "<ruby>取<rt>しゅ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby>の<ruby>機<rt>き</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>維<rt>い</rt></ruby><ruby>持<rt>じ</rt></ruby>のために<ruby>行<rt>おこな</rt></ruby>う<ruby>取<rt>しゅ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>口<rt>こう</rt></ruby><ruby>付<rt>ふ</rt></ruby><ruby>近<rt>きん</rt></ruby>に<ruby>堆<rt>たい</rt></ruby><ruby>積<rt>せき</rt></ruby>した<ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>の<ruby>排<rt>はい</rt></ruby><ruby>除<rt>じょ</rt></ruby>", "vi": "Dọn bỏ đất cát bồi lắng gần cửa lấy nước để duy trì chức năng của công trình lấy nước"}]'::jsonb,
  3,
  'Đáp án (4) là việc không cần giấy phép.
(4) Đúng (không cần phép): đào đất, thay đổi địa hình trong khu vực sông về nguyên tắc cần phép theo Điều 27, nhưng Lệnh thi hành Luật Sông ngòi miễn phép cho việc dọn bỏ đất cát bồi lắng gần cửa lấy nước/cửa xả nước nhằm duy trì chức năng của công trình quản lý sông hoặc công trình đã được cấp phép.
(1) Cần phép: theo Điều 26, xây mới, cải tạo hoặc tháo dỡ (除却) công trình trong khu vực sông đều cần phép — kể cả việc tháo dỡ.
(2) Cần phép: Điều 26 cũng áp dụng cho công trình trên không và dưới lòng đất của khu vực sông, như đường dây điện vượt ngang.
(3) Cần phép: dùng đất trong khu vực sông làm bãi vật tư là chiếm dụng đất, cần phép theo Điều 24.
Từ vựng:
• 河川区域 (かせんくいき): Khu vực sông
• 河川管理者 (かせんかんりしゃ): Cơ quan quản lý sông
• 送電線 (そうでんせん): Đường dây tải điện
• 資材置場 (しざいおきば): Bãi tập kết vật tư
• 堆積 (たいせき): Bồi lắng, tích tụ',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 37);

-- No.38
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 38, '法規',
  '<ruby>敷<rt>しき</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>積<rt>せき</rt></ruby>1000 $\mathrm{m^2}$の<ruby>土<rt>と</rt></ruby><ruby>地<rt>ち</rt></ruby>に，<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>積<rt>せき</rt></ruby>500 $\mathrm{m^2}$の2<ruby>階<rt>かい</rt></ruby><ruby>建<rt>だ</rt></ruby>ての<ruby>倉<rt>そう</rt></ruby><ruby>庫<rt>こ</rt></ruby>を<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby>しようとする<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>建<rt>けん</rt></ruby>ぺい<ruby>率<rt>りつ</rt></ruby>（％）として<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Khi xây dựng một nhà kho 2 tầng có diện tích xây dựng 500 m² trên khu đất có diện tích 1000 m², tỷ lệ xây dựng (建ぺい率, %) theo Luật Tiêu chuẩn Xây dựng (建築基準法) là bao nhiêu?',
  '[{"ja": "50", "vi": "50"}, {"ja": "100", "vi": "100"}, {"ja": "150", "vi": "150"}, {"ja": "200", "vi": "200"}]'::jsonb,
  0,
  'Đáp án (1) là 50%.
(1) Đúng: tỷ lệ xây dựng (建ぺい率) = diện tích xây dựng / diện tích khu đất × 100 = 500 / 1000 × 100 = 50 (%). Số tầng không ảnh hưởng đến 建ぺい率.
(2) Sai: 100% là hệ số sử dụng đất (容積率) = tổng diện tích sàn / diện tích khu đất; nếu 2 tầng đều 500 m² thì 1000 / 1000 × 100 = 100%, nhưng đề hỏi 建ぺい率.
(3) Sai: không có cách tính hợp lý nào cho ra 150%.
(4) Sai: 200% là lấy diện tích khu đất chia diện tích xây dựng (tính ngược).
Từ vựng:
• 敷地面積 (しきちめんせき): Diện tích khu đất
• 建築面積 (けんちくめんせき): Diện tích xây dựng
• 建ぺい率 (けんぺいりつ): Tỷ lệ xây dựng (mật độ xây dựng)
• 容積率 (ようせきりつ): Hệ số sử dụng đất
• 倉庫 (そうこ): Nhà kho',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 38);

-- No.39
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 39, '法規',
  '<ruby>火<rt>か</rt></ruby><ruby>薬<rt>やく</rt></ruby><ruby>類<rt>るい</rt></ruby>の<ruby>取<rt>とり</rt></ruby><ruby>扱<rt>あつか</rt></ruby>いに<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>火<rt>か</rt></ruby><ruby>薬<rt>やく</rt></ruby><ruby>類<rt>るい</rt></ruby><ruby>取<rt>とり</rt></ruby><ruby>締<rt>しまり</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả dưới đây về việc xử lý vật liệu nổ, mô tả nào SAI theo Luật Kiểm soát Vật liệu Nổ (火薬類取締法)?',
  '[{"ja": "<ruby>火<rt>か</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>所<rt>じょ</rt></ruby>に<ruby>火<rt>か</rt></ruby><ruby>薬<rt>やく</rt></ruby><ruby>類<rt>るい</rt></ruby>を<ruby>存<rt>ぞん</rt></ruby><ruby>置<rt>ち</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>には，<ruby>見<rt>み</rt></ruby><ruby>張<rt>はり</rt></ruby><ruby>人<rt>にん</rt></ruby>を<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>常<rt>じょう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>すること。", "vi": "Khi để vật liệu nổ tại nơi gia công thuốc nổ (火工所), về nguyên tắc phải bố trí người canh gác thường trực."}, {"ja": "<ruby>火<rt>か</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>所<rt>じょ</rt></ruby>として<ruby>建<rt>たて</rt></ruby><ruby>物<rt>もの</rt></ruby>を<ruby>設<rt>もう</rt></ruby>ける<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>には，<ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>な<ruby>換<rt>かん</rt></ruby><ruby>気<rt>き</rt></ruby>の<ruby>措<rt>そ</rt></ruby><ruby>置<rt>ち</rt></ruby>を<ruby>講<rt>こう</rt></ruby>じ，<ruby>床<rt>ゆか</rt></ruby><ruby>面<rt>めん</rt></ruby>は<ruby>鉄<rt>てつ</rt></ruby><ruby>類<rt>るい</rt></ruby>で<ruby>覆<rt>おお</rt></ruby>い，<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby>に<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>ができるような<ruby>措<rt>そ</rt></ruby><ruby>置<rt>ち</rt></ruby>を<ruby>講<rt>こう</rt></ruby>ずること。", "vi": "Khi dựng nhà làm nơi gia công thuốc nổ, phải có biện pháp thông gió thích hợp, phủ mặt sàn bằng vật liệu sắt thép và có biện pháp để làm việc an toàn."}, {"ja": "<ruby>火<rt>か</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>所<rt>じょ</rt></ruby>の<ruby>周<rt>しゅう</rt></ruby><ruby>囲<rt>い</rt></ruby>には，<ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>な<ruby>柵<rt>さく</rt></ruby>を<ruby>設<rt>もう</rt></ruby>け，「<ruby>火<rt>か</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>厳<rt>げん</rt></ruby><ruby>禁<rt>きん</rt></ruby>」<ruby>等<rt>とう</rt></ruby>と<ruby>書<rt>か</rt></ruby>いた<ruby>警<rt>けい</rt></ruby><ruby>戒<rt>かい</rt></ruby><ruby>札<rt>ふだ</rt></ruby>を<ruby>掲<rt>けい</rt></ruby><ruby>示<rt>じ</rt></ruby>すること。", "vi": "Xung quanh nơi gia công thuốc nổ phải dựng hàng rào thích hợp và treo biển cảnh báo ghi \"Nghiêm cấm lửa\" v.v."}, {"ja": "<ruby>火<rt>か</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>所<rt>じょ</rt></ruby>は，<ruby>通<rt>つう</rt></ruby><ruby>路<rt>ろ</rt></ruby>，<ruby>通<rt>つう</rt></ruby><ruby>路<rt>ろ</rt></ruby>となる<ruby>坑<rt>こう</rt></ruby><ruby>道<rt>どう</rt></ruby>，<ruby>動<rt>どう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>線<rt>せん</rt></ruby>，<ruby>火<rt>か</rt></ruby><ruby>薬<rt>やく</rt></ruby><ruby>類<rt>るい</rt></ruby><ruby>取<rt>とり</rt></ruby><ruby>扱<rt>あつかい</rt></ruby><ruby>所<rt>じょ</rt></ruby>，<ruby>他<rt>た</rt></ruby>の<ruby>火<rt>か</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>所<rt>じょ</rt></ruby>，<ruby>火<rt>か</rt></ruby><ruby>薬<rt>やく</rt></ruby><ruby>庫<rt>こ</rt></ruby>，<ruby>火<rt>か</rt></ruby><ruby>気<rt>き</rt></ruby>を<ruby>取<rt>と</rt></ruby>り<ruby>扱<rt>あつか</rt></ruby>う<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>，<ruby>人<rt>ひと</rt></ruby>の<ruby>出<rt>で</rt></ruby><ruby>入<rt>い</rt></ruby>りする<ruby>建<rt>たて</rt></ruby><ruby>物<rt>もの</rt></ruby><ruby>等<rt>とう</rt></ruby>に<ruby>対<rt>たい</rt></ruby>し<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby>で，かつ，<ruby>湿<rt>しっ</rt></ruby><ruby>気<rt>け</rt></ruby>の<ruby>少<rt>すく</rt></ruby>ない<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>に<ruby>設<rt>もう</rt></ruby>けること。", "vi": "Nơi gia công thuốc nổ phải đặt ở vị trí an toàn đối với lối đi, đường hầm dùng làm lối đi, đường dây điện động lực, nơi xử lý vật liệu nổ, nơi gia công khác, kho thuốc nổ, nơi dùng lửa, nhà có người ra vào v.v., đồng thời ít ẩm ướt."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả SAI.
(2) Sai: theo Quy tắc thi hành Luật Kiểm soát Vật liệu Nổ (Điều 52-2), khi dựng nhà làm 火工所 phải thông gió thích hợp và mặt sàn KHÔNG được để lộ vật liệu sắt thép (鉄類を表さない), vì sắt thép va chạm có thể phát tia lửa gây nổ. "Phủ sàn bằng sắt thép" là ngược quy định.
(1) Đúng: khi để vật liệu nổ tại 火工所, về nguyên tắc phải bố trí người canh gác thường trực.
(3) Đúng: xung quanh 火工所 phải có hàng rào thích hợp và biển cảnh báo "火気厳禁" v.v.
(4) Đúng: 火工所 phải đặt ở nơi an toàn đối với lối đi, đường dây điện, kho thuốc nổ, nơi dùng lửa, nhà có người… và ít ẩm ướt.
Từ vựng:
• 火薬類 (かやくるい): Vật liệu nổ
• 火工所 (かこうじょ): Nơi gia công (lắp kíp) thuốc nổ
• 見張人 (みはりにん): Người canh gác
• 換気 (かんき): Thông gió
• 警戒札 (けいかいふだ): Biển cảnh báo',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 39);

-- No.40
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 40, '法規',
  '<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>規<rt>き</rt></ruby><ruby>格<rt>かく</rt></ruby><ruby>等<rt>など</rt></ruby>にかかわらず<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<strong><ruby>対<rt>たい</rt></ruby><ruby>象<rt>しょう</rt></ruby>とならない<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby></strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。ただし，<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>がその<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby>した<ruby>日<rt>ひ</rt></ruby>に<ruby>終<rt>お</rt></ruby>わるものを<ruby>除<rt>のぞ</rt></ruby>く。',
  'Theo Luật Kiểm soát Tiếng ồn (騒音規制法), công việc nào sau đây KHÔNG thuộc đối tượng "công việc xây dựng đặc định" (特定建設作業) bất kể quy cách của máy xây dựng? Không xét các công việc kết thúc ngay trong ngày bắt đầu.',
  '[{"ja": "さく<ruby>岩<rt>がん</rt></ruby><ruby>機<rt>き</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc sử dụng máy khoan đá"}, {"ja": "<ruby>圧<rt>あつ</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>式<rt>しき</rt></ruby><ruby>杭<rt>くい</rt></ruby><ruby>打<rt>うち</rt></ruby><ruby>杭<rt>くい</rt></ruby><ruby>抜<rt>ぬき</rt></ruby><ruby>機<rt>き</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc sử dụng máy đóng – nhổ cọc kiểu ép tĩnh"}, {"ja": "バックホゥを<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc sử dụng máy đào gầu nghịch (backhoe)"}, {"ja": "ブルドーザを<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc sử dụng máy ủi (bulldozer)"}]'::jsonb,
  1,
  'Đáp án (2) là công việc không thuộc đối tượng.
(2) Đúng (không thuộc đối tượng): theo Lệnh thi hành Luật Kiểm soát Tiếng ồn (別表第2), công việc dùng máy đóng cọc, nhổ cọc, đóng–nhổ cọc là 特定建設作業, NGOẠI TRỪ loại ép tĩnh (圧入式) vì ít gây tiếng ồn.
(1) Thuộc đối tượng: công việc dùng máy khoan đá (さく岩機).
(3) Thuộc đối tượng: công việc dùng backhoe (công suất định mức từ 80 kW trở lên, trừ loại tiếng ồn thấp do Bộ trưởng Môi trường chỉ định).
(4) Thuộc đối tượng: công việc dùng máy ủi (công suất định mức từ 40 kW trở lên, trừ loại tiếng ồn thấp được chỉ định).
Từ vựng:
• 騒音規制法 (そうおんきせいほう): Luật Kiểm soát Tiếng ồn
• 特定建設作業 (とくていけんせつさぎょう): Công việc xây dựng đặc định
• さく岩機 (さくがんき): Máy khoan đá
• 圧入式 (あつにゅうしき): Kiểu ép tĩnh (ép vào)
• 杭打杭抜機 (くいうちくいぬきき): Máy đóng – nhổ cọc',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 40);

-- No.41
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 41, '法規',
  '<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>規<rt>き</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>として，<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  'Theo Luật Kiểm soát Rung động (振動規制法), về vị trí đo liên quan đến tiêu chuẩn kiểm soát của công việc xây dựng đặc định (特定建設作業), mô tả nào sau đây ĐÚNG?',
  '[{"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>内<rt>ない</rt></ruby>の<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>源<rt>げん</rt></ruby>", "vi": "Nguồn phát rung trong khu đất thi công của công việc xây dựng đặc định"}, {"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>地<rt>ち</rt></ruby>の<ruby>中<rt>ちゅう</rt></ruby><ruby>心<rt>しん</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>点<rt>てん</rt></ruby>", "vi": "Điểm trung tâm của khu đất thi công của công việc xây dựng đặc định"}, {"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>地<rt>ち</rt></ruby>の<ruby>境<rt>きょう</rt></ruby><ruby>界<rt>かい</rt></ruby><ruby>線<rt>せん</rt></ruby>", "vi": "Đường ranh giới của khu đất thi công của công việc xây dựng đặc định"}, {"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>地<rt>ち</rt></ruby>に<ruby>最<rt>もっと</rt></ruby>も<ruby>近<rt>きん</rt></ruby><ruby>接<rt>せつ</rt></ruby>した<ruby>家<rt>か</rt></ruby><ruby>屋<rt>おく</rt></ruby><ruby>内<rt>ない</rt></ruby>", "vi": "Bên trong ngôi nhà gần nhất với khu đất thi công của công việc xây dựng đặc định"}]'::jsonb,
  2,
  'Đáp án (3) là mô tả đúng.
(3) Đúng: theo tiêu chuẩn kiểm soát rung động của công việc xây dựng đặc định (Quy tắc thi hành Luật Kiểm soát Rung động, 別表第1), mức rung được đo tại đường ranh giới khu đất nơi thi công và không được vượt quá 75 dB.
(1) Sai: không đo tại nguồn phát rung.
(2) Sai: không đo tại điểm trung tâm khu đất.
(4) Sai: không đo bên trong nhà dân gần nhất; tiêu chuẩn áp dụng tại ranh giới khu đất.
Ghi nhớ: Luật Kiểm soát Tiếng ồn cũng đo tại ranh giới khu đất (85 dB).
Từ vựng:
• 振動規制法 (しんどうきせいほう): Luật Kiểm soát Rung động
• 規制基準 (きせいきじゅん): Tiêu chuẩn kiểm soát
• 測定位置 (そくていいち): Vị trí đo
• 敷地 (しきち): Khu đất
• 境界線 (きょうかいせん): Đường ranh giới',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 41);

-- No.42
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 42, '法規',
  '<ruby>港<rt>こう</rt></ruby><ruby>則<rt>そく</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby><ruby>内<rt>ない</rt></ruby>の<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>の<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>航<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả dưới đây về luồng tàu và quy tắc hàng hải của tàu thuyền trong cảng đặc định, mô tả nào SAI theo Luật Quy tắc Cảng (港則法)?',
  '[{"ja": "<ruby>汽<rt>き</rt></ruby><ruby>艇<rt>てい</rt></ruby><ruby>等<rt>とう</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>外<rt>がい</rt></ruby>の<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby>に<ruby>出<rt>で</rt></ruby><ruby>入<rt>いり</rt></ruby>し，<ruby>又<rt>また</rt></ruby>は<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby>を<ruby>通<rt>つう</rt></ruby><ruby>過<rt>か</rt></ruby>するには，<ruby>国<rt>こく</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>交<rt>こう</rt></ruby><ruby>通<rt>つう</rt></ruby><ruby>省<rt>しょう</rt></ruby><ruby>令<rt>れい</rt></ruby>で<ruby>定<rt>さだ</rt></ruby>める<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby>によらなければならない。", "vi": "Tàu thuyền không phải tàu nhỏ (汽艇等) khi ra vào hoặc đi qua cảng đặc định phải đi theo luồng do Pháp lệnh Bộ Đất đai, Hạ tầng và Giao thông quy định."}, {"ja": "<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>内<rt>ない</rt></ruby>においては，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>投<rt>とう</rt></ruby>びょうし，<ruby>又<rt>また</rt></ruby>はえい<ruby>航<rt>こう</rt></ruby>している<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>を<ruby>放<rt>はな</rt></ruby>してはならない。", "vi": "Trong luồng tàu, về nguyên tắc tàu thuyền không được thả neo hoặc thả rời tàu đang được lai dắt."}, {"ja": "<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>内<rt>ない</rt></ruby>において，<ruby>他<rt>た</rt></ruby>の<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>と<ruby>行<rt>い</rt></ruby>き<ruby>会<rt>あ</rt></ruby>うときは，<ruby>左<rt>ひだり</rt></ruby><ruby>側<rt>がわ</rt></ruby>を<ruby>航<rt>こう</rt></ruby><ruby>行<rt>こう</rt></ruby>しなければならない。", "vi": "Trong luồng tàu, khi đi ngược chiều gặp tàu khác, tàu thuyền phải đi về phía bên trái."}, {"ja": "<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby>から<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>外<rt>がい</rt></ruby>に<ruby>出<rt>で</rt></ruby>ようとする<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby>を<ruby>航<rt>こう</rt></ruby><ruby>行<rt>こう</rt></ruby>する<ruby>他<rt>た</rt></ruby>の<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>の<ruby>進<rt>しん</rt></ruby><ruby>路<rt>ろ</rt></ruby>を<ruby>避<rt>さ</rt></ruby>けなければならない。", "vi": "Tàu thuyền đang từ trong luồng đi ra ngoài luồng phải tránh đường cho tàu khác đang chạy trong luồng."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả SAI.
(3) Sai: theo Điều 13 Luật Quy tắc Cảng, trong luồng tàu khi gặp tàu khác đi ngược chiều thì phải đi về phía bên PHẢI, không phải bên trái.
(1) Đúng: Điều 11 — tàu không phải 汽艇等 khi ra vào/đi qua cảng đặc định phải đi theo luồng quy định.
(2) Đúng: Điều 12 — trong luồng, về nguyên tắc không được thả neo hoặc thả rời tàu đang lai dắt (trừ trường hợp khẩn cấp như sự cố hàng hải).
(4) Đúng: Điều 13 — tàu từ ngoài vào luồng hoặc từ trong luồng ra ngoài phải nhường đường cho tàu đang chạy trong luồng.
Từ vựng:
• 港則法 (こうそくほう): Luật Quy tắc Cảng
• 特定港 (とくていこう): Cảng đặc định
• 航路 (こうろ): Luồng tàu
• 投びょう (とうびょう): Thả neo
• えい航 (えいこう): Lai dắt (kéo tàu)',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 42);

-- No.43
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 43, '施工管理',
  '<ruby>閉<rt>へい</rt></ruby><ruby>合<rt>ごう</rt></ruby>トラバース<ruby>測<rt>そく</rt></ruby><ruby>量<rt>りょう</rt></ruby>による<ruby>下<rt>か</rt></ruby><ruby>表<rt>ひょう</rt></ruby>の<ruby>観<rt>かん</rt></ruby><ruby>測<rt>そく</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>において，<ruby>閉<rt>へい</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>誤<rt>ご</rt></ruby><ruby>差<rt>さ</rt></ruby>が0.008 mのとき，<strong><ruby>閉<rt>へい</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>比<rt>ひ</rt></ruby></strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。ただし，<ruby>閉<rt>へい</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>比<rt>ひ</rt></ruby>は<ruby>有<rt>ゆう</rt></ruby><ruby>効<rt>こう</rt></ruby><ruby>数<rt>すう</rt></ruby><ruby>字<rt>じ</rt></ruby>4<ruby>桁<rt>けた</rt></ruby><ruby>目<rt>め</rt></ruby>を<ruby>切<rt>き</rt></ruby>り<ruby>捨<rt>す</rt></ruby>て，3<ruby>桁<rt>けた</rt></ruby>に<ruby>丸<rt>まる</rt></ruby>める。',
  'Trong kết quả quan trắc đo đường chuyền khép kín (閉合トラバース測量) ở bảng dưới, khi sai số khép là 0.008 m thì tỷ số khép (閉合比) là bao nhiêu? Biết rằng tỷ số khép được làm tròn còn 3 chữ số có nghĩa bằng cách bỏ chữ số có nghĩa thứ 4.',
  '[{"ja": "1／24400", "vi": "1／24400"}, {"ja": "1／24500", "vi": "1／24500"}, {"ja": "1／24600", "vi": "1／24600"}, {"ja": "1／24700", "vi": "1／24700"}]'::jsonb,
  2,
  'Đáp án (3) là đúng: 1／24600.
Tỷ số khép = sai số khép ÷ tổng chiều dài các cạnh = 0.008 ÷ 197.377 = 1 ÷ (197.377 ÷ 0.008) = 1／24672.1…
Theo đề, bỏ chữ số có nghĩa thứ 4 trở đi (切り捨て) và giữ 3 chữ số: 24672 → 24600 → tỷ số khép = 1／24600.
(3) Đúng: 1／24600.
(1) Sai: 1／24400 không khớp kết quả tính.
(2) Sai: 1／24500 không khớp kết quả tính.
(4) Sai: 1／24700 là kết quả nếu làm tròn lên (四捨五入), trong khi đề yêu cầu bỏ đi (切り捨て).
Ghi chú: tổng chiều dài 197.377 m lấy ở dòng 計 của cột 距離; sai số khép $\sqrt{0.005^2 + 0.006^2} \approx 0.008$ m tính từ tổng 緯距 và 経距.
Từ vựng:
• 閉合トラバース (へいごうトラバース): Đường chuyền khép kín
• 閉合誤差 (へいごうごさ): Sai số khép
• 閉合比 (へいごうひ): Tỷ số khép (độ chính xác tương đối)
• 緯距・経距 (いきょ・けいきょ): Gia số toạ độ theo trục Bắc–Nam / Đông–Tây
• 切り捨て (きりすて): Bỏ phần lẻ (làm tròn xuống)',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R5-2/q43.png'
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 43);

-- No.44
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 44, '施工管理',
  '<ruby>公<rt>こう</rt></ruby><ruby>共<rt>きょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>で<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>示<rt>しめ</rt></ruby>す<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>と</rt></ruby><ruby>書<rt>しょ</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>しないもの</strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Trong công trình công cộng, tài liệu nào sau đây KHÔNG thuộc "hồ sơ thiết kế" (設計図書) do bên đặt hàng đưa ra?',
  '[{"ja": "<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>説<rt>せつ</rt></ruby><ruby>明<rt>めい</rt></ruby><ruby>書<rt>しょ</rt></ruby>", "vi": "Bản thuyết minh hiện trường (現場説明書)"}, {"ja": "<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>説<rt>せつ</rt></ruby><ruby>明<rt>めい</rt></ruby>に<ruby>対<rt>たい</rt></ruby>する<ruby>質<rt>しつ</rt></ruby><ruby>問<rt>もん</rt></ruby><ruby>回<rt>かい</rt></ruby><ruby>答<rt>とう</rt></ruby><ruby>書<rt>しょ</rt></ruby>", "vi": "Văn bản trả lời câu hỏi về thuyết minh hiện trường"}, {"ja": "<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby><ruby>面<rt>めん</rt></ruby>", "vi": "Bản vẽ thiết kế"}, {"ja": "<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby><ruby>書<rt>しょ</rt></ruby>", "vi": "Bản kế hoạch thi công (施工計画書)"}]'::jsonb,
  3,
  'Đáp án (4) là tài liệu không thuộc hồ sơ thiết kế.
Theo Điều khoản hợp đồng xây dựng công trình công cộng (公共工事標準請負契約約款 Điều 1), 設計図書 gồm: 図面 (bản vẽ), 仕様書 (chỉ dẫn kỹ thuật), 現場説明書 (thuyết minh hiện trường) và 現場説明に対する質問回答書 (văn bản trả lời câu hỏi).
(4) Sai (không thuộc): 施工計画書 là tài liệu do nhà thầu (受注者) lập và nộp, không phải tài liệu bên đặt hàng đưa ra.
(1) Đúng (thuộc): 現場説明書 là một phần của hồ sơ thiết kế.
(2) Đúng (thuộc): 質問回答書 cũng là một phần của hồ sơ thiết kế.
(3) Đúng (thuộc): 設計図面 (bản vẽ) là một phần của hồ sơ thiết kế.
Từ vựng:
• 設計図書 (せっけいとしょ): Hồ sơ thiết kế
• 発注者 (はっちゅうしゃ): Bên đặt hàng / chủ đầu tư
• 現場説明書 (げんばせつめいしょ): Bản thuyết minh hiện trường
• 質問回答書 (しつもんかいとうしょ): Văn bản trả lời câu hỏi
• 施工計画書 (せこうけいかくしょ): Bản kế hoạch thi công',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 44);

-- No.45
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 45, '施工管理',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>は<ruby>橋<rt>はし</rt></ruby>の<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>な<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>を<ruby>示<rt>しめ</rt></ruby>したものであるが，（イ）〜（ニ）の<ruby>橋<rt>はし</rt></ruby>の<ruby>長<rt>なが</rt></ruby>さを<ruby>表<rt>あらわ</rt></ruby>す<ruby>名<rt>めい</rt></ruby><ruby>称<rt>しょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Hình dưới thể hiện cấu tạo thông thường của một cây cầu. Tổ hợp tên gọi các chiều dài của cầu (イ)～(ニ) nào sau đây là THÍCH HỢP?',
  '[{"ja": "イ：<ruby>橋<rt>きょう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ロ：<ruby>桁<rt>けた</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ハ：<ruby>径<rt>けい</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ニ：<ruby>支<rt>し</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>", "vi": "(イ) Chiều dài cầu　(ロ) Chiều dài dầm　(ハ) Chiều dài nhịp thông thuỷ　(ニ) Chiều dài nhịp tính toán"}, {"ja": "イ：<ruby>桁<rt>けた</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ロ：<ruby>橋<rt>きょう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ハ：<ruby>支<rt>し</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ニ：<ruby>径<rt>けい</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>", "vi": "(イ) Chiều dài dầm　(ロ) Chiều dài cầu　(ハ) Chiều dài nhịp tính toán　(ニ) Chiều dài nhịp thông thuỷ"}, {"ja": "イ：<ruby>桁<rt>けた</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ロ：<ruby>橋<rt>きょう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ハ：<ruby>径<rt>けい</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ニ：<ruby>支<rt>し</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>", "vi": "(イ) Chiều dài dầm　(ロ) Chiều dài cầu　(ハ) Chiều dài nhịp thông thuỷ　(ニ) Chiều dài nhịp tính toán"}, {"ja": "イ：<ruby>橋<rt>きょう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ロ：<ruby>桁<rt>けた</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ハ：<ruby>支<rt>し</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>　ニ：<ruby>径<rt>けい</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>", "vi": "(イ) Chiều dài cầu　(ロ) Chiều dài dầm　(ハ) Chiều dài nhịp tính toán　(ニ) Chiều dài nhịp thông thuỷ"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp đúng.
(イ) 橋長: chiều dài toàn cầu, đo giữa hai đầu tường đỉnh mố (đường dài nhất trong hình).
(ロ) 桁長: chiều dài của từng dầm (từ đầu dầm đến đầu dầm), mỗi nhịp có một dầm nên hình có 2 kích thước (ロ).
(ハ) 支間長: khoảng cách giữa tim hai gối cầu (支承) — trong hình đo từ tâm gối trên mố đến tâm gối trên trụ.
(ニ) 径間長: khoảng cách thông thuỷ giữa mặt trước của mố và mặt trụ (đo ở thân mố/trụ, ngắn hơn 支間長).
(1) Sai: đảo 径間長 và 支間長.
(2) Sai: đảo 橋長 và 桁長.
(3) Sai: đảo cả hai cặp trên.
Từ vựng:
• 橋長 (きょうちょう): Chiều dài cầu
• 桁長 (けたちょう): Chiều dài dầm
• 支間長 (しかんちょう): Chiều dài nhịp tính toán (tim gối – tim gối)
• 径間長 (けいかんちょう): Chiều dài nhịp thông thuỷ (mặt mố/trụ – mặt mố/trụ)
• 支承 (ししょう): Gối cầu',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R5-2/q45.png'
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 45);

-- No.46
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 46, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>用<rt>よう</rt></ruby><ruby>途<rt>と</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về công dụng của máy xây dựng, mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "ブルドーザは，<ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>板<rt>ばん</rt></ruby>を<ruby>取<rt>と</rt></ruby>り<ruby>付<rt>つ</rt></ruby>けた<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>で，<ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>の<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>・<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby>（<ruby>押<rt>おし</rt></ruby><ruby>土<rt>ど</rt></ruby>），<ruby>積<rt>つみ</rt></ruby><ruby>込<rt>こ</rt></ruby>み<ruby>等<rt>など</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Máy ủi (ブルドーザ) là máy có gắn lưỡi ủi, dùng để đào, vận chuyển (đẩy đất) và xúc đất đá lên xe."}, {"ja": "ランマは，<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>や<ruby>打<rt>だ</rt></ruby><ruby>撃<rt>げき</rt></ruby>を<ruby>与<rt>あた</rt></ruby>えて，<ruby>路<rt>ろ</rt></ruby><ruby>肩<rt>かた</rt></ruby>や<ruby>狭<rt>せま</rt></ruby>い<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めに<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>される。", "vi": "Máy đầm cóc (ランマ) tạo rung động hoặc va đập, dùng để đầm chặt lề đường hoặc những chỗ hẹp."}, {"ja": "モーターグレーダは，<ruby>路<rt>ろ</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>精<rt>せい</rt></ruby><ruby>密<rt>みつ</rt></ruby>な<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げに<ruby>適<rt>てき</rt></ruby>しており，<ruby>砂<rt>じゃ</rt></ruby><ruby>利<rt>り</rt></ruby><ruby>道<rt>みち</rt></ruby>の<ruby>補<rt>ほ</rt></ruby><ruby>修<rt>しゅう</rt></ruby>，<ruby>土<rt>つち</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>し<ruby>等<rt>など</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Máy san (モーターグレーダ) thích hợp cho việc hoàn thiện chính xác mặt đường, dùng để sửa đường cấp phối sỏi, san rải đất v.v."}, {"ja": "タイヤローラは，<ruby>接<rt>せっ</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>圧<rt>あつ</rt></ruby>の<ruby>調<rt>ちょう</rt></ruby><ruby>整<rt>せい</rt></ruby>や<ruby>自<rt>じ</rt></ruby><ruby>重<rt>じゅう</rt></ruby>を<ruby>加<rt>か</rt></ruby><ruby>減<rt>げん</rt></ruby>することができ，<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めに<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>される。", "vi": "Lu bánh lốp (タイヤローラ) có thể điều chỉnh áp lực tiếp xúc và tăng giảm tự trọng, dùng để đầm chặt lớp móng đường v.v."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả không thích hợp.
(1) Sai: máy ủi dùng để đào, vận chuyển cự ly ngắn (đẩy đất), san rải, đầm sơ bộ… nhưng KHÔNG dùng để xúc đất lên xe (積込み). Việc xúc lên xe là của máy xúc lật (トラクタショベル) hay máy đào gầu nghịch (バックホゥ).
(2) Đúng: ランマ (và タンパ) đầm bằng va đập/rung, dùng cho lề đường, quanh kết cấu, chỗ hẹp mà máy lớn không vào được.
(3) Đúng: モーターグレーダ có lưỡi san dài, điều chỉnh tinh, dùng hoàn thiện mặt đường, sửa đường sỏi, san rải đất, đào rãnh biên.
(4) Đúng: タイヤローラ chất thêm tải (nước, cát) để thay đổi tự trọng và chỉnh áp suất lốp để thay đổi áp lực tiếp xúc; dùng đầm lớp móng đường, bê tông nhựa.
Từ vựng:
• 土工板 (どこうばん): Lưỡi ủi
• 押土 (おしど): Đẩy đất
• 積込み (つみこみ): Xúc lên xe
• 敷均し (しきならし): San rải
• 接地圧 (せっちあつ): Áp lực tiếp xúc (với mặt đất)',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 46);

-- No.47
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 47, '施工管理',
  '<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về việc lập kế hoạch thi công, mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>は，<ruby>公<rt>こう</rt></ruby><ruby>害<rt>がい</rt></ruby><ruby>問<rt>もん</rt></ruby><ruby>題<rt>だい</rt></ruby>，<ruby>交<rt>こう</rt></ruby><ruby>通<rt>つう</rt></ruby><ruby>問<rt>もん</rt></ruby><ruby>題<rt>だい</rt></ruby>，<ruby>近<rt>きん</rt></ruby><ruby>隣<rt>りん</rt></ruby><ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby>への<ruby>影<rt>えい</rt></ruby><ruby>響<rt>きょう</rt></ruby><ruby>等<rt>など</rt></ruby>に<ruby>対<rt>たい</rt></ruby>し，<ruby>十<rt>じゅう</rt></ruby><ruby>分<rt>ぶん</rt></ruby>な<ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>を<ruby>立<rt>た</rt></ruby>てることが<ruby>主<rt>おも</rt></ruby>な<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>である。", "vi": "Kế hoạch bảo vệ môi trường có nội dung chính là lập các biện pháp đầy đủ đối với vấn đề ô nhiễm, vấn đề giao thông, ảnh hưởng đến môi trường xung quanh v.v."}, {"ja": "<ruby>調<rt>ちょう</rt></ruby><ruby>達<rt>たつ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>は，<ruby>労<rt>ろう</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>，<ruby>資<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>，<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>を<ruby>立<rt>た</rt></ruby>てることが<ruby>主<rt>おも</rt></ruby>な<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>である。", "vi": "Kế hoạch cung ứng có nội dung chính là lập kế hoạch nhân lực, kế hoạch vật tư và kế hoạch máy móc."}, {"ja": "<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>は，<ruby>要<rt>よう</rt></ruby><ruby>求<rt>きゅう</rt></ruby>する<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby>を<ruby>満<rt>まん</rt></ruby><ruby>足<rt>ぞく</rt></ruby>させるために<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>と</rt></ruby><ruby>書<rt>しょ</rt></ruby>に<ruby>基<rt>もと</rt></ruby>づく<ruby>規<rt>き</rt></ruby><ruby>格<rt>かく</rt></ruby><ruby>値<rt>ち</rt></ruby><ruby>内<rt>ない</rt></ruby>に<ruby>収<rt>おさ</rt></ruby>まるよう<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>することが<ruby>主<rt>おも</rt></ruby>な<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>である。", "vi": "Kế hoạch quản lý chất lượng có nội dung chính là lập kế hoạch sao cho chất lượng nằm trong giá trị tiêu chuẩn dựa trên hồ sơ thiết kế để thoả mãn chất lượng yêu cầu."}, {"ja": "<ruby>仮<rt>かり</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>は，<ruby>仮<rt>かり</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby>の<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby>や<ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>，<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>を<ruby>立<rt>た</rt></ruby>てることが<ruby>主<rt>おも</rt></ruby>な<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>である。", "vi": "Kế hoạch công trình tạm có nội dung chính là thiết kế công trình tạm, kế hoạch bố trí và kế hoạch an toàn vệ sinh lao động."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả không thích hợp.
(4) Sai: kế hoạch công trình tạm (仮設備計画) gồm thiết kế công trình tạm và kế hoạch bố trí chúng (kèm kiểm tra an toàn kết cấu). Kế hoạch an toàn vệ sinh (安全衛生計画) là một hạng mục riêng của kế hoạch thi công (thuộc kế hoạch quản lý), không phải nội dung chính của 仮設備計画.
(1) Đúng: 環境保全計画 lập biện pháp chống tiếng ồn, rung, ô nhiễm, ùn tắc giao thông, ảnh hưởng tới khu dân cư.
(2) Đúng: 調達計画 gồm 労務計画 (nhân lực), 資材計画 (vật tư), 機械計画 (máy móc).
(3) Đúng: 品質管理計画 lập để chất lượng nằm trong giá trị tiêu chuẩn (規格値) của hồ sơ thiết kế.
Từ vựng:
• 施工計画 (せこうけいかく): Kế hoạch thi công
• 調達計画 (ちょうたつけいかく): Kế hoạch cung ứng
• 仮設備計画 (かりせつびけいかく): Kế hoạch công trình tạm
• 安全衛生計画 (あんぜんえいせいけいかく): Kế hoạch an toàn vệ sinh lao động
• 規格値 (きかくち): Giá trị tiêu chuẩn',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 47);

-- No.48
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 48, '施工管理',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>帽<rt>ぼう</rt></ruby>の<ruby>着<rt>ちゃく</rt></ruby><ruby>用<rt>よう</rt></ruby>をさせなければならない<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>しないもの</strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Theo Luật An toàn Vệ sinh Lao động, công việc nào sau đây KHÔNG thuộc loại công việc mà người sử dụng lao động bắt buộc phải cho người lao động đội mũ bảo hộ?',
  '[{"ja": "<ruby>物<rt>ぶっ</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>飛<rt>ひ</rt></ruby><ruby>来<rt>らい</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby>の<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>のある<ruby>採<rt>さい</rt></ruby><ruby>石<rt>せき</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc khai thác đá có nguy cơ vật thể văng ra hoặc rơi xuống"}, {"ja": "<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>積<rt>せき</rt></ruby><ruby>載<rt>さい</rt></ruby><ruby>量<rt>りょう</rt></ruby>が5tの<ruby>貨<rt>か</rt></ruby><ruby>物<rt>もつ</rt></ruby><ruby>自<rt>じ</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>車<rt>しゃ</rt></ruby>の<ruby>荷<rt>に</rt></ruby>の<ruby>積<rt>つ</rt></ruby>み<ruby>卸<rt>おろ</rt></ruby>しの<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc bốc dỡ hàng của xe tải có tải trọng chở tối đa 5 t"}, {"ja": "ジャッキ<ruby>式<rt>しき</rt></ruby>つり<ruby>上<rt>あ</rt></ruby>げ<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いた<ruby>荷<rt>に</rt></ruby>のつり<ruby>上<rt>あ</rt></ruby>げ，つり<ruby>下<rt>さ</rt></ruby>げの<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc nâng, hạ hàng bằng máy nâng kiểu kích (ジャッキ式つり上げ機械)"}, {"ja": "<ruby>橋<rt>きょう</rt></ruby><ruby>梁<rt>りょう</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>間<rt>かん</rt></ruby>20 mのコンクリート<ruby>橋<rt>きょう</rt></ruby>の<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc lắp dựng cầu bê tông có chiều dài nhịp 20 m"}]'::jsonb,
  3,
  'Đáp án (4) là công việc không bắt buộc đội mũ bảo hộ.
(4) Sai (không thuộc): theo Quy tắc An toàn Vệ sinh Lao động (安衛則, mục công việc lắp dựng cầu bê tông), nghĩa vụ đội mũ bảo hộ khi lắp dựng cầu bê tông áp dụng cho cầu có phần kết cấu trên cao từ 5 m trở lên hoặc chiều dài nhịp từ 30 m trở lên. Nhịp 20 m (không nói chiều cao) không thuộc đối tượng.
(1) Đúng (thuộc): công việc khai thác đá có nguy cơ vật văng/rơi phải đội mũ bảo hộ (安衛則, mục 採石作業).
(2) Đúng (thuộc): bốc dỡ hàng trên xe tải có tải trọng tối đa từ 5 t trở lên phải đội mũ bảo hộ (安衛則 Điều 151-74).
(3) Đúng (thuộc): công việc nâng hạ bằng máy nâng kiểu kích phải đội mũ bảo hộ (安衛則, mục ジャッキ式つり上げ機械).
Từ vựng:
• 保護帽 (ほごぼう): Mũ bảo hộ
• 採石作業 (さいせきさぎょう): Công việc khai thác đá
• 最大積載量 (さいだいせきさいりょう): Tải trọng chở tối đa
• 荷の積み卸し (にのつみおろし): Bốc dỡ hàng
• 架設 (かせつ): Lắp dựng (cầu)',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 48);

-- No.49
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 49, '施工管理',
  '<ruby>高<rt>たか</rt></ruby>さ5m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>のコンクリート<ruby>造<rt>ぞう</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>にともなう<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するために<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>行<rt>おこな</rt></ruby>うべき<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả sau về những việc người sử dụng lao động phải làm để phòng ngừa nguy hiểm trong công việc phá dỡ công trình kết cấu bê tông cao từ 5 m trở lên, mô tả nào SAI theo Luật An toàn Vệ sinh Lao động?',
  '[{"ja": "<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>を<ruby>決<rt>けっ</rt></ruby><ruby>定<rt>てい</rt></ruby>し，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>直<rt>ちょく</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>指<rt>し</rt></ruby><ruby>揮<rt>き</rt></ruby>する。", "vi": "Quyết định phương pháp làm việc và bố trí người lao động, trực tiếp chỉ huy công việc."}, {"ja": "<ruby>強<rt>きょう</rt></ruby><ruby>風<rt>ふう</rt></ruby>，<ruby>大<rt>おお</rt></ruby><ruby>雨<rt>あめ</rt></ruby>，<ruby>大<rt>おお</rt></ruby><ruby>雪<rt>ゆき</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>悪<rt>あく</rt></ruby><ruby>天<rt>てん</rt></ruby><ruby>候<rt>こう</rt></ruby>のため，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>について<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>が<ruby>予<rt>よ</rt></ruby><ruby>想<rt>そう</rt></ruby>されるときは，<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>中<rt>ちゅう</rt></ruby><ruby>止<rt>し</rt></ruby>しなければならない。", "vi": "Khi dự báo có nguy hiểm trong khi thực hiện công việc do thời tiết xấu như gió mạnh, mưa lớn, tuyết lớn v.v. thì phải dừng công việc đó."}, {"ja": "<ruby>器<rt>き</rt></ruby><ruby>具<rt>ぐ</rt></ruby>，<ruby>工<rt>こう</rt></ruby><ruby>具<rt>ぐ</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>上<rt>あ</rt></ruby>げ，<ruby>又<rt>また</rt></ruby>は<ruby>下<rt>お</rt></ruby>ろすときは，つり<ruby>綱<rt>つな</rt></ruby>，つり<ruby>袋<rt>ふくろ</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>させる。", "vi": "Khi đưa lên hoặc hạ xuống dụng cụ, công cụ v.v. thì cho người lao động sử dụng dây treo, túi treo v.v."}, {"ja": "<ruby>外<rt>がい</rt></ruby><ruby>壁<rt>へき</rt></ruby>，<ruby>柱<rt>はしら</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>引<rt>ひき</rt></ruby><ruby>倒<rt>たお</rt></ruby>し<ruby>等<rt>とう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，<ruby>引<rt>ひき</rt></ruby><ruby>倒<rt>たお</rt></ruby>し<ruby>等<rt>とう</rt></ruby>について<ruby>一<rt>いっ</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>合<rt>あい</rt></ruby><ruby>図<rt>ず</rt></ruby>を<ruby>定<rt>さだ</rt></ruby>め，<ruby>関<rt>かん</rt></ruby><ruby>係<rt>けい</rt></ruby><ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>周<rt>しゅう</rt></ruby><ruby>知<rt>ち</rt></ruby>させなければならない。", "vi": "Khi tiến hành công việc kéo đổ tường ngoài, cột v.v. thì phải quy định một tín hiệu nhất định cho việc kéo đổ và phổ biến cho người lao động liên quan."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả sai.
(1) Sai: "quyết định phương pháp làm việc và bố trí người lao động, trực tiếp chỉ huy công việc" là nhiệm vụ của Trưởng tổ công việc phá dỡ công trình bê tông (コンクリート造の工作物の解体等作業主任者) theo 安衛則 Điều 517-18, không phải việc mà người sử dụng lao động phải tự làm. Người sử dụng lao động có nghĩa vụ chọn cử trưởng tổ này (Điều 517-17).
(2) Đúng: dừng công việc khi thời tiết xấu là nghĩa vụ của người sử dụng lao động (安衛則 Điều 517-15).
(3) Đúng: cho dùng dây treo, túi treo khi đưa lên/hạ xuống dụng cụ (安衛則 Điều 517-15).
(4) Đúng: quy định tín hiệu nhất định khi kéo đổ tường, cột và phổ biến cho người liên quan (安衛則 Điều 517-16).
Từ vựng:
• 解体作業 (かいたいさぎょう): Công việc phá dỡ
• 工作物 (こうさくぶつ): Công trình (kết cấu)
• 作業主任者 (さぎょうしゅにんしゃ): Trưởng tổ công việc (người chỉ huy có chứng chỉ)
• 悪天候 (あくてんこう): Thời tiết xấu
• 引倒し (ひきたおし): Kéo đổ',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 49);

-- No.50
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 50, '施工管理',
  '<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>活<rt>かつ</rt></ruby><ruby>動<rt>どう</rt></ruby>における<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>のPDCA（Plan，Do，Check，Action）に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về chu trình PDCA (Plan, Do, Check, Action) của quản lý chất lượng trong hoạt động quản lý chất lượng công trình, mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>第<rt>だい</rt></ruby>1<ruby>段<rt>だん</rt></ruby><ruby>階<rt>かい</rt></ruby>（<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>Plan）では，<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>特<rt>とく</rt></ruby><ruby>性<rt>せい</rt></ruby>の<ruby>選<rt>せん</rt></ruby><ruby>定<rt>てい</rt></ruby>と<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>格<rt>かく</rt></ruby>を<ruby>決<rt>けっ</rt></ruby><ruby>定<rt>てい</rt></ruby>する。", "vi": "Ở giai đoạn 1 (Kế hoạch – Plan), chọn đặc tính chất lượng và quyết định tiêu chuẩn chất lượng."}, {"ja": "<ruby>第<rt>だい</rt></ruby>2<ruby>段<rt>だん</rt></ruby><ruby>階<rt>かい</rt></ruby>（<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>Do）では，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>日<rt>にっ</rt></ruby><ruby>報<rt>ぽう</rt></ruby>に<ruby>基<rt>もと</rt></ruby>づき，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>する。", "vi": "Ở giai đoạn 2 (Thực hiện – Do), thực hiện công việc dựa trên nhật ký công việc."}, {"ja": "<ruby>第<rt>だい</rt></ruby>3<ruby>段<rt>だん</rt></ruby><ruby>階<rt>かい</rt></ruby>（<ruby>検<rt>けん</rt></ruby><ruby>討<rt>とう</rt></ruby>Check）では，<ruby>統<rt>とう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>手<rt>しゅ</rt></ruby><ruby>法<rt>ほう</rt></ruby>により，<ruby>解<rt>かい</rt></ruby><ruby>析<rt>せき</rt></ruby>・<ruby>検<rt>けん</rt></ruby><ruby>討<rt>とう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Ở giai đoạn 3 (Kiểm tra – Check), phân tích và xem xét bằng phương pháp thống kê."}, {"ja": "<ruby>第<rt>だい</rt></ruby>4<ruby>段<rt>だん</rt></ruby><ruby>階<rt>かい</rt></ruby>（<ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby>Action）では，<ruby>異<rt>い</rt></ruby><ruby>常<rt>じょう</rt></ruby><ruby>原<rt>げん</rt></ruby><ruby>因<rt>いん</rt></ruby>を<ruby>追<rt>つい</rt></ruby><ruby>究<rt>きゅう</rt></ruby>し，<ruby>除<rt>じょ</rt></ruby><ruby>去<rt>きょ</rt></ruby>する<ruby>処<rt>しょ</rt></ruby><ruby>置<rt>ち</rt></ruby>をとる。", "vi": "Ở giai đoạn 4 (Xử lý – Action), truy tìm nguyên nhân bất thường và có biện pháp loại bỏ."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không thích hợp.
(2) Sai: ở giai đoạn Do, công việc được thực hiện dựa trên tiêu chuẩn công việc (作業標準) đã lập ở giai đoạn Plan, đồng thời đào tạo người lao động theo tiêu chuẩn đó. 作業日報 (nhật ký công việc) chỉ là bản ghi kết quả sau khi làm, không phải căn cứ để thực hiện.
(1) Đúng: Plan = chọn đặc tính chất lượng (品質特性), quyết định tiêu chuẩn chất lượng (品質規格) và lập tiêu chuẩn công việc.
(3) Đúng: Check = dùng phương pháp thống kê (biểu đồ tần suất, biểu đồ kiểm soát…) để phân tích, đánh giá.
(4) Đúng: Action = truy tìm nguyên nhân bất thường, loại bỏ và phòng ngừa tái diễn.
Từ vựng:
• 品質特性 (ひんしつとくせい): Đặc tính chất lượng
• 品質規格 (ひんしつきかく): Tiêu chuẩn chất lượng
• 作業標準 (さぎょうひょうじゅん): Tiêu chuẩn công việc
• 作業日報 (さぎょうにっぽう): Nhật ký công việc hằng ngày
• 統計的手法 (とうけいてきしゅほう): Phương pháp thống kê',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 50);

-- No.51
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 51, '施工管理',
  'レディーミクストコンクリート（JIS A 5308）の<ruby>受<rt>うけ</rt></ruby><ruby>入<rt>い</rt></ruby>れ<ruby>検<rt>けん</rt></ruby><ruby>査<rt>さ</rt></ruby>と<ruby>合<rt>ごう</rt></ruby><ruby>格<rt>かく</rt></ruby><ruby>判<rt>はん</rt></ruby><ruby>定<rt>てい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về kiểm tra tiếp nhận và đánh giá đạt của bê tông trộn sẵn (JIS A 5308), mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>の1<ruby>回<rt>かい</rt></ruby>の<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>は，<ruby>購<rt>こう</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby>した<ruby>呼<rt>よ</rt></ruby>び<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>の<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>値<rt>ち</rt></ruby>の85％<ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>である。", "vi": "Kết quả 1 lần thí nghiệm cường độ nén phải từ 85％ trở lên so với giá trị cường độ danh định (呼び強度) mà người mua chỉ định."}, {"ja": "<ruby>空<rt>くう</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>量<rt>りょう</rt></ruby>4.5％のコンクリートの<ruby>空<rt>くう</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>量<rt>りょう</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>容<rt>よう</rt></ruby><ruby>差<rt>さ</rt></ruby>は，±2.0％である。", "vi": "Sai số cho phép về hàm lượng khí của bê tông có hàm lượng khí 4.5％ là ±2.0％."}, {"ja": "スランプ12 cmのコンクリートのスランプの<ruby>許<rt>きょ</rt></ruby><ruby>容<rt>よう</rt></ruby><ruby>差<rt>さ</rt></ruby>は，±2.5 cmである。", "vi": "Sai số cho phép về độ sụt của bê tông có độ sụt 12 cm là ±2.5 cm."}, {"ja": "<ruby>塩<rt>えん</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>物<rt>ぶつ</rt></ruby><ruby>含<rt>がん</rt></ruby><ruby>有<rt>ゆう</rt></ruby><ruby>量<rt>りょう</rt></ruby>は，<ruby>塩<rt>えん</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>イオン<ruby>量<rt>りょう</rt></ruby>として<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>0.3 $\\mathrm{kg/m^3}$<ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>である。", "vi": "Hàm lượng clorua, tính theo lượng ion clorua, về nguyên tắc từ 0.3 $\\mathrm{kg/m^3}$ trở xuống."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không thích hợp.
(2) Sai: theo JIS A 5308, sai số cho phép về hàm lượng khí của bê tông thường (4.5％) là ±1.5％, không phải ±2.0％.
(1) Đúng: kết quả 1 lần thí nghiệm cường độ nén phải ≥ 85％ cường độ danh định, và trung bình 3 lần thí nghiệm phải ≥ cường độ danh định.
(3) Đúng: độ sụt từ 8 cm đến 18 cm có sai số cho phép ±2.5 cm (độ sụt 5～6.5 cm: ±1.5 cm; 2.5 cm: ±1 cm; 21 cm: ±1.5 cm).
(4) Đúng: lượng ion clorua về nguyên tắc ≤ 0.30 $\mathrm{kg/m^3}$ (nếu được người mua chấp thuận có thể tới 0.60 $\mathrm{kg/m^3}$).
Từ vựng:
• レディーミクストコンクリート: Bê tông trộn sẵn (bê tông thương phẩm)
• 受入れ検査 (うけいれけんさ): Kiểm tra tiếp nhận
• 呼び強度 (よびきょうど): Cường độ danh định
• 許容差 (きょようさ): Sai số cho phép
• 塩化物イオン量 (えんかぶつイオンりょう): Lượng ion clorua',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 51);

-- No.52
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 52, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>における<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>や<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về tiếng ồn và rung động trong công trình xây dựng, mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>，<ruby>積<rt>つみ</rt></ruby><ruby>込<rt>こ</rt></ruby>み<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>にあたっては，<ruby>低<rt>てい</rt></ruby><ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby><ruby>型<rt>がた</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>を<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>とする。", "vi": "Khi đào và xúc đất, về nguyên tắc sử dụng máy xây dựng loại ít ồn."}, {"ja": "アスファルトフィニッシャでの<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>で，<ruby>特<rt>とく</rt></ruby>に<ruby>静<rt>しず</rt></ruby>かな<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>が<ruby>要<rt>よう</rt></ruby><ruby>求<rt>きゅう</rt></ruby>される<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，バイブレータ<ruby>式<rt>しき</rt></ruby>よりタンパ<ruby>式<rt>しき</rt></ruby>の<ruby>採<rt>さい</rt></ruby><ruby>用<rt>よう</rt></ruby>が<ruby>望<rt>のぞ</rt></ruby>ましい。", "vi": "Trong thi công mặt đường bằng máy rải nhựa (アスファルトフィニッシャ), khi đặc biệt yêu cầu thi công yên tĩnh thì nên dùng loại đầm kiểu tamper (タンパ式) hơn là kiểu rung (バイブレータ式)."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>板<rt>ばん</rt></ruby>やバケット<ruby>等<rt>など</rt></ruby>は，できるだけ<ruby>土<rt>つち</rt></ruby>のふるい<ruby>落<rt>お</rt></ruby>としの<ruby>操<rt>そう</rt></ruby><ruby>作<rt>さ</rt></ruby>を<ruby>避<rt>さ</rt></ruby>ける。", "vi": "Với lưỡi ủi, gầu xúc v.v. của máy xây dựng, cố gắng tránh thao tác rũ đất."}, {"ja": "<ruby>履<rt>り</rt></ruby><ruby>帯<rt>たい</rt></ruby><ruby>式<rt>しき</rt></ruby>の<ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>では，<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby><ruby>速<rt>そく</rt></ruby><ruby>度<rt>ど</rt></ruby>が<ruby>速<rt>はや</rt></ruby>くなると<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby><ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>も<ruby>大<rt>おお</rt></ruby>きくなるので，<ruby>不<rt>ふ</rt></ruby><ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>な<ruby>高<rt>こう</rt></ruby><ruby>速<rt>そく</rt></ruby><ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby>は<ruby>避<rt>さ</rt></ruby>ける。", "vi": "Với máy làm đất bánh xích, tốc độ di chuyển càng nhanh thì tiếng ồn và rung động càng lớn, nên tránh di chuyển tốc độ cao không cần thiết."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không thích hợp.
(2) Sai: bộ đầm kiểu tamper (タンパ式) đầm bằng va đập nên ồn hơn. Khi cần thi công đặc biệt yên tĩnh, nên dùng kiểu rung (バイブレータ式) thay cho kiểu tamper — đề nói ngược lại.
(1) Đúng: đào, xúc đất về nguyên tắc dùng máy loại ít ồn (低騒音型) được chỉ định.
(3) Đúng: thao tác rũ đất bám ở lưỡi ủi, gầu gây ồn và va đập nên cần tránh.
(4) Đúng: máy bánh xích chạy nhanh làm tăng tiếng ồn, rung; tránh chạy tốc độ cao không cần thiết.
Từ vựng:
• 騒音 (そうおん): Tiếng ồn
• 振動 (しんどう): Rung động
• 低騒音型建設機械 (ていそうおんがたけんせつきかい): Máy xây dựng loại ít ồn
• 履帯式 (りたいしき): Kiểu bánh xích
• ふるい落とし (ふるいおとし): Rũ (đất) cho rơi xuống',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 52);

-- No.53
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 53, '施工管理',
  '「<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>に<ruby>係<rt>かか</rt></ruby>る<ruby>資<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>再<rt>さい</rt></ruby><ruby>資<rt>し</rt></ruby><ruby>源<rt>げん</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>等<rt>とう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>法<rt>ほう</rt></ruby><ruby>律<rt>りつ</rt></ruby>」（<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby>リサイクル<ruby>法<rt>ほう</rt></ruby>）に<ruby>定<rt>さだ</rt></ruby>められている<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>資<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>するもの</strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Vật liệu nào sau đây THUỘC "vật liệu xây dựng đặc định" (特定建設資材) được quy định trong "Luật về tái chế tài nguyên vật liệu liên quan đến công trình xây dựng" (Luật Tái chế xây dựng)?',
  '[{"ja": "ガラス<ruby>類<rt>るい</rt></ruby>", "vi": "Thuỷ tinh"}, {"ja": "<ruby>廃<rt>はい</rt></ruby>プラスチック", "vi": "Nhựa phế thải"}, {"ja": "アスファルト・コンクリート", "vi": "Bê tông nhựa (アスファルト・コンクリート)"}, {"ja": "<ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>", "vi": "Đất cát"}]'::jsonb,
  2,
  'Đáp án (3) là vật liệu thuộc 特定建設資材.
Theo Luật Tái chế xây dựng (建設リサイクル法) và Lệnh thi hành Điều 1, 特定建設資材 gồm 4 loại: ① bê tông, ② vật liệu gồm bê tông và thép, ③ gỗ, ④ bê tông nhựa (アスファルト・コンクリート).
(3) Đúng: アスファルト・コンクリート là vật liệu xây dựng đặc định.
(1) Sai: thuỷ tinh không thuộc 特定建設資材.
(2) Sai: nhựa phế thải là chất thải công nghiệp, không thuộc 特定建設資材.
(4) Sai: đất cát (土砂) là đất đào xây dựng (建設発生土), không phải chất thải, không thuộc 特定建設資材.
Từ vựng:
• 建設リサイクル法 (けんせつリサイクルほう): Luật Tái chế xây dựng
• 特定建設資材 (とくていけんせつしざい): Vật liệu xây dựng đặc định
• 再資源化 (さいしげんか): Tái chế thành tài nguyên
• 廃プラスチック (はいプラスチック): Nhựa phế thải
• 土砂 (どしゃ): Đất cát',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 53);

-- No.54
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 54, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］の［イ］〜［ニ］に<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
・<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby>に<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>なコーン<ruby>指<rt>し</rt></ruby><ruby>数<rt>すう</rt></ruby>は，［イ］より［ロ］の<ruby>方<rt>ほう</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きく，［イ］より［ハ］の<ruby>方<rt>ほう</rt></ruby>が<ruby>小<rt>ちい</rt></ruby>さい。
・［ニ］では，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby>に<ruby>伴<rt>ともな</rt></ruby>うこね<ruby>返<rt>かえ</rt></ruby>しにより<ruby>土<rt>つち</rt></ruby>の<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>が<ruby>低<rt>てい</rt></ruby><ruby>下<rt>か</rt></ruby>し，<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby><ruby>不<rt>ふ</rt></ruby><ruby>可<rt>か</rt></ruby><ruby>能<rt>のう</rt></ruby>になることもある。',
  'Tổ hợp từ ngữ điền vào các ô trống (イ)～(ニ) trong đoạn văn dưới đây về sự di chuyển của máy xây dựng, tổ hợp nào THÍCH HỢP?
・Chỉ số xuyên côn (コーン指数) cần thiết để máy xây dựng di chuyển thì ［ロ］ lớn hơn ［イ］, và ［ハ］ nhỏ hơn ［イ］.
・Ở ［ニ］, do bị nhào trộn lại khi máy xây dựng di chuyển nên cường độ đất giảm, có khi máy không thể di chuyển được.',
  '[{"ja": "イ：<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>ブルドーザ　ロ：ダンプトラック　ハ：<ruby>湿<rt>しっ</rt></ruby><ruby>地<rt>ち</rt></ruby>ブルドーザ　ニ：<ruby>粘<rt>ねん</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>土<rt>ど</rt></ruby>", "vi": "(イ) Máy ủi thường　(ロ) Xe tự đổ　(ハ) Máy ủi đầm lầy　(ニ) Đất dính"}, {"ja": "イ：ダンプトラック　ロ：<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>ブルドーザ　ハ：<ruby>湿<rt>しっ</rt></ruby><ruby>地<rt>ち</rt></ruby>ブルドーザ　ニ：<ruby>砂<rt>さ</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>土<rt>ど</rt></ruby>", "vi": "(イ) Xe tự đổ　(ロ) Máy ủi thường　(ハ) Máy ủi đầm lầy　(ニ) Đất cát"}, {"ja": "イ：ダンプトラック　ロ：<ruby>湿<rt>しっ</rt></ruby><ruby>地<rt>ち</rt></ruby>ブルドーザ　ハ：<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>ブルドーザ　ニ：<ruby>粘<rt>ねん</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>土<rt>ど</rt></ruby>", "vi": "(イ) Xe tự đổ　(ロ) Máy ủi đầm lầy　(ハ) Máy ủi thường　(ニ) Đất dính"}, {"ja": "イ：<ruby>湿<rt>しっ</rt></ruby><ruby>地<rt>ち</rt></ruby>ブルドーザ　ロ：ダンプトラック　ハ：<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>ブルドーザ　ニ：<ruby>砂<rt>さ</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>土<rt>ど</rt></ruby>", "vi": "(イ) Máy ủi đầm lầy　(ロ) Xe tự đổ　(ハ) Máy ủi thường　(ニ) Đất cát"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp đúng.
Chỉ số côn cần thiết (qc, kN/m²) để máy di chuyển: máy ủi đầm lầy (湿地ブルドーザ) ≈ 300 < máy ủi thường (普通ブルドーザ) ≈ 500～700 < xe tự đổ (ダンプトラック) ≈ 1,200 trở lên.
(イ) 普通ブルドーザ: lấy làm mốc ở giữa.
(ロ) ダンプトラック: cần chỉ số côn lớn hơn máy ủi thường.
(ハ) 湿地ブルドーザ: xích rộng, áp lực tiếp xúc nhỏ nên cần chỉ số côn nhỏ hơn.
(ニ) 粘性土: đất dính bị máy chạy qua lại nhào trộn (こね返し) nên cường độ giảm mạnh, có thể không đi được.
(2), (3), (4) Sai: thứ tự máy không đúng, và đất cát (砂質土) ít bị giảm cường độ do nhào trộn.
Từ vựng:
• コーン指数 (コーンしすう): Chỉ số xuyên côn
• 湿地ブルドーザ (しっちブルドーザ): Máy ủi đầm lầy (xích rộng)
• こね返し (こねかえし): Nhào trộn lại (làm xáo trộn đất)
• 粘性土 (ねんせいど): Đất dính
• 砂質土 (さしつど): Đất cát',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 54);

-- No.55
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 55, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①〜④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なものの<ruby>数<rt>かず</rt></ruby></strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
①リッパビリティとは，バックホゥに<ruby>装<rt>そう</rt></ruby><ruby>着<rt>ちゃく</rt></ruby>されたリッパによって<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>できる<ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby>をいう。
②トラフィカビリティとは，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby><ruby>性<rt>せい</rt></ruby>をいい，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に $N$ <ruby>値<rt>ち</rt></ruby>で<ruby>判<rt>はん</rt></ruby><ruby>断<rt>だん</rt></ruby>される。
③ブルドーザの<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>効<rt>こう</rt></ruby><ruby>率<rt>りつ</rt></ruby>は，<ruby>砂<rt>すな</rt></ruby>の<ruby>方<rt>ほう</rt></ruby>が<ruby>岩<rt>がん</rt></ruby><ruby>塊<rt>かい</rt></ruby>・<ruby>玉<rt>たま</rt></ruby><ruby>石<rt>いし</rt></ruby>より<ruby>小<rt>ちい</rt></ruby>さい。
④ダンプトラックの<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>効<rt>こう</rt></ruby><ruby>率<rt>りつ</rt></ruby>は，<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby><ruby>路<rt>ろ</rt></ruby>の<ruby>沿<rt>えん</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>条<rt>じょう</rt></ruby><ruby>件<rt>けん</rt></ruby>，<ruby>路<rt>ろ</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>態<rt>たい</rt></ruby>，<ruby>昼<rt>ちゅう</rt></ruby><ruby>夜<rt>や</rt></ruby>の<ruby>別<rt>べつ</rt></ruby>で<ruby>変<rt>か</rt></ruby>わる。',
  'Trong 4 mô tả ①～④ dưới đây về công việc của máy xây dựng, SỐ mô tả THÍCH HỢP là bao nhiêu?
① Khả năng xới (リッパビリティ) là mức độ có thể làm việc bằng răng xới gắn trên máy đào gầu nghịch (バックホゥ).
② Khả năng thông hành (トラフィカビリティ) là tính di chuyển được của máy xây dựng, thông thường được đánh giá bằng trị số $N$.
③ Hiệu suất làm việc của máy ủi với cát thì nhỏ hơn so với đá tảng, đá cuội.
④ Hiệu suất làm việc của xe tự đổ thay đổi theo điều kiện dọc tuyến đường vận chuyển, tình trạng mặt đường, ban ngày hay ban đêm.',
  '[{"ja": "1つ", "vi": "1 mô tả"}, {"ja": "2つ", "vi": "2 mô tả"}, {"ja": "3つ", "vi": "3 mô tả"}, {"ja": "4つ", "vi": "4 mô tả"}]'::jsonb,
  0,
  'Đáp án (1) là đúng: chỉ có 1 mô tả thích hợp (④).
① Sai: リッパビリティ là mức độ có thể xới đá/đất bằng răng xới (リッパ) gắn sau máy ủi (ブルドーザ), không phải máy đào gầu nghịch.
② Sai: トラフィカビリティ thường được đánh giá bằng chỉ số xuyên côn (コーン指数), không phải trị số $N$.
③ Sai: hiệu suất làm việc của máy ủi với cát LỚN hơn với đá tảng, đá cuội (đất đá càng khó đào, đẩy thì hiệu suất càng nhỏ).
④ Đúng: hiệu suất xe tự đổ phụ thuộc điều kiện dọc tuyến (khu dân cư, giao thông), tình trạng mặt đường, làm ban ngày hay ban đêm.
Từ vựng:
• リッパビリティ: Khả năng xới (bằng răng xới)
• トラフィカビリティ: Khả năng thông hành của máy
• 作業効率 (さぎょうこうりつ): Hiệu suất làm việc
• 岩塊・玉石 (がんかい・たまいし): Đá tảng, đá cuội
• 沿道条件 (えんどうじょうけん): Điều kiện dọc tuyến đường',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 55);

-- No.56
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 56, '施工管理',
  '<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①〜④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもののみを<ruby>全<rt>すべ</rt></ruby>てあげている<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せ</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
①<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>と<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>に<ruby>差<rt>さ</rt></ruby>が<ruby>生<rt>しょう</rt></ruby>じた<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>には，その<ruby>原<rt>げん</rt></ruby><ruby>因<rt>いん</rt></ruby>を<ruby>追<rt>つい</rt></ruby><ruby>及<rt>きゅう</rt></ruby>して<ruby>改<rt>かい</rt></ruby><ruby>善<rt>ぜん</rt></ruby>する。
②<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>では，<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>が<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>よりも，やや<ruby>上<rt>うわ</rt></ruby><ruby>回<rt>まわ</rt></ruby>る<ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby>に<ruby>進<rt>しん</rt></ruby><ruby>行<rt>こう</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>を<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>する。
③<ruby>常<rt>つね</rt></ruby>に<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>の<ruby>進<rt>しん</rt></ruby><ruby>捗<rt>ちょく</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>況<rt>きょう</rt></ruby>を<ruby>全<rt>ぜん</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>員<rt>いん</rt></ruby>に<ruby>周<rt>しゅう</rt></ruby><ruby>知<rt>ち</rt></ruby><ruby>徹<rt>てっ</rt></ruby><ruby>底<rt>てい</rt></ruby>させ，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>率<rt>りつ</rt></ruby>を<ruby>高<rt>たか</rt></ruby>めるように<ruby>努<rt>ど</rt></ruby><ruby>力<rt>りょく</rt></ruby>する。
④<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>順<rt>じゅん</rt></ruby><ruby>序<rt>じょ</rt></ruby>と<ruby>所<rt>しょ</rt></ruby><ruby>要<rt>よう</rt></ruby>の<ruby>日<rt>にっ</rt></ruby><ruby>数<rt>すう</rt></ruby><ruby>等<rt>など</rt></ruby>をわかりやすく<ruby>図<rt>ず</rt></ruby><ruby>表<rt>ひょう</rt></ruby><ruby>化<rt>か</rt></ruby>したものである。',
  'Trong 4 mô tả ①～④ dưới đây về quản lý tiến độ, tổ hợp nào liệt kê ĐẦY ĐỦ và CHỈ GỒM các mô tả THÍCH HỢP?
① Khi có chênh lệch giữa tiến độ kế hoạch và tiến độ thực tế, truy tìm nguyên nhân và cải thiện.
② Trong quản lý tiến độ, quản lý sao cho tiến độ kế hoạch vượt hơn tiến độ thực tế một chút.
③ Luôn phổ biến tình hình tiến triển công việc cho toàn bộ công nhân, cố gắng nâng cao năng suất lao động.
④ Bảng tiến độ là sơ đồ hoá dễ hiểu trình tự thi công và số ngày cần thiết v.v. của công trình.',
  '[{"ja": "①②", "vi": "①②"}, {"ja": "②③", "vi": "②③"}, {"ja": "①②③", "vi": "①②③"}, {"ja": "①③④", "vi": "①③④"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp đúng: ①③④.
① Đúng: khi thực tế lệch kế hoạch phải tìm nguyên nhân và có biện pháp khắc phục.
② Sai: phải quản lý sao cho tiến độ THỰC TẾ vượt hơn tiến độ kế hoạch một chút (để có dự phòng), đề nói ngược lại.
③ Đúng: phổ biến tình hình tiến độ cho toàn bộ công nhân giúp nâng cao ý thức và năng suất.
④ Đúng: bảng tiến độ (工程表) thể hiện trình tự thi công và thời gian cần thiết dưới dạng biểu đồ dễ hiểu.
Các tổ hợp (1), (2), (3) đều chứa ② sai nên bị loại.
Từ vựng:
• 工程管理 (こうていかんり): Quản lý tiến độ
• 計画工程 (けいかくこうてい): Tiến độ kế hoạch
• 実施工程 (じっしこうてい): Tiến độ thực tế
• 進捗状況 (しんちょくじょうきょう): Tình hình tiến triển
• 工程表 (こうていひょう): Bảng tiến độ',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 56);

-- No.57
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 57, '施工管理',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>のネットワーク<ruby>式<rt>しき</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>について<ruby>記<rt>き</rt></ruby><ruby>載<rt>さい</rt></ruby>している<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］の［イ］〜［ニ］に<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。ただし，<ruby>図<rt>ず</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>のイベント<ruby>間<rt>かん</rt></ruby>のA〜Gは<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>，<ruby>数<rt>すう</rt></ruby><ruby>字<rt>じ</rt></ruby>は<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>日<rt>にっ</rt></ruby><ruby>数<rt>すう</rt></ruby>を<ruby>表<rt>あらわ</rt></ruby>す。
・［イ］<ruby>及<rt>およ</rt></ruby>び［ロ］は，クリティカルパス<ruby>上<rt>じょう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>である。
・<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Dが［ハ］<ruby>遅<rt>ち</rt></ruby><ruby>延<rt>えん</rt></ruby>しても，<ruby>全<rt>ぜん</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>期<rt>き</rt></ruby>に<ruby>影<rt>えい</rt></ruby><ruby>響<rt>きょう</rt></ruby>はない。
・この<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>期<rt>き</rt></ruby>は，［ニ］である。',
  'Tổ hợp nào ĐÚNG cho các ô trống (イ)～(ニ) trong đoạn văn dưới đây về bảng tiến độ dạng sơ đồ mạng ở hình dưới? Trong hình, A～G giữa các sự kiện là nội dung công việc, con số là số ngày thực hiện công việc.
・［イ］ và ［ロ］ là công việc nằm trên đường găng (クリティカルパス).
・Dù công việc D bị chậm ［ハ］ thì cũng không ảnh hưởng đến tổng thời gian thi công.
・Tổng thời gian thi công của toàn bộ tiến độ này là ［ニ］.',
  '[{"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>B　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>F　ハ：3<ruby>日<rt>にち</rt></ruby>　ニ：22 <ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "(イ) Công việc B　(ロ) Công việc F　(ハ) 3 ngày　(ニ) 22 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>C　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>E　ハ：4<ruby>日<rt>にち</rt></ruby>　ニ：20 <ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "(イ) Công việc C　(ロ) Công việc E　(ハ) 4 ngày　(ニ) 20 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>C　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>E　ハ：3<ruby>日<rt>にち</rt></ruby>　ニ：20 <ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "(イ) Công việc C　(ロ) Công việc E　(ハ) 3 ngày　(ニ) 20 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>B　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>F　ハ：4<ruby>日<rt>にち</rt></ruby>　ニ：22 <ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "(イ) Công việc B　(ロ) Công việc F　(ハ) 4 ngày　(ニ) 22 ngày"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp đúng.
Tính thời điểm sớm nhất của các sự kiện: ① = 4 (A); ② = 4 + 6 = 10 (B); ③ = max(4 + 3 qua C, 10 qua đường giả ②→③) = 10; ④ = 10 + 6 = 16 (F); ⑤ = max(10 + 3 qua D = 13, 10 + 4 qua E = 14, 16 qua đường giả ④→⑤) = 16; ⑥ = 16 + 6 = 22 (G).
(ニ) Tổng thời gian = 22 ngày.
(イ)(ロ) Đường găng: A → B → (giả) → F → (giả) → G = 4 + 6 + 6 + 6 = 22 ngày, nên B và F nằm trên đường găng (C, E không).
(ハ) Công việc D bắt đầu sớm nhất ngày 10, xong ngày 13, trong khi sự kiện ⑤ muộn nhất là ngày 16 → thời gian dự trữ của D = 16 − 13 = 3 ngày.
(2), (3), (4) Sai: C, E không thuộc đường găng; tổng thời gian không phải 20 ngày; D chậm 4 ngày sẽ làm tổng thời gian tăng 1 ngày.
Từ vựng:
• ネットワーク式工程表 (ネットワークしきこうていひょう): Bảng tiến độ dạng sơ đồ mạng
• クリティカルパス: Đường găng
• 工期 (こうき): Thời gian thi công
• 遅延 (ちえん): Chậm trễ
• 作業日数 (さぎょうにっすう): Số ngày thực hiện công việc',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R5-2/q57.png'
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 57);

-- No.58
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 58, '施工管理',
  '<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］の［イ］〜［ニ］に<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
・<ruby>高<rt>たか</rt></ruby>さ2m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>（<ruby>一<rt>ひと</rt></ruby><ruby>側<rt>かわ</rt></ruby><ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>及<rt>およ</rt></ruby>びわく<ruby>組<rt>ぐみ</rt></ruby><ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>を<ruby>除<rt>のぞ</rt></ruby>く）の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>床<rt>ゆか</rt></ruby>には，<ruby>墜<rt>つい</rt></ruby><ruby>落<rt>らく</rt></ruby>や<ruby>転<rt>てん</rt></ruby><ruby>落<rt>らく</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するため，<ruby>手<rt>て</rt></ruby>すりと［イ］を<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>する。
・<ruby>高<rt>たか</rt></ruby>さ2m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>（<ruby>一<rt>ひと</rt></ruby><ruby>側<rt>かわ</rt></ruby><ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>及<rt>およ</rt></ruby>びつり<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>を<ruby>除<rt>のぞ</rt></ruby>く）の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>床<rt>ゆか</rt></ruby>の<ruby>幅<rt>はば</rt></ruby>は40 cm <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>とし，<ruby>物<rt>ぶっ</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby>を<ruby>防<rt>ふせ</rt></ruby>ぐ［ロ］を<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>する。
・<ruby>高<rt>たか</rt></ruby>さ2m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>（<ruby>一<rt>ひと</rt></ruby><ruby>側<rt>かわ</rt></ruby><ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>及<rt>およ</rt></ruby>びつり<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>を<ruby>除<rt>のぞ</rt></ruby>く）の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>床<rt>ゆか</rt></ruby>における<ruby>床<rt>ゆか</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>間<rt>かん</rt></ruby>の［ハ］は，3cm <ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>とする。
・<ruby>高<rt>たか</rt></ruby>さ5m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>た</rt></ruby>て，<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は，［ニ］が<ruby>指<rt>し</rt></ruby><ruby>揮<rt>き</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。',
  'Tổ hợp từ ngữ điền vào các ô trống (イ)～(ニ) trong đoạn văn dưới đây về an toàn giàn giáo, tổ hợp nào ĐÚNG theo Luật An toàn Vệ sinh Lao động?
・Sàn công tác của giàn giáo cao từ 2 m trở lên (trừ giàn giáo một hàng cột và giàn giáo khung) phải lắp tay vịn và ［イ］ để phòng ngừa rơi ngã.
・Sàn công tác của giàn giáo cao từ 2 m trở lên (trừ giàn giáo một hàng cột và giàn giáo treo) có bề rộng từ 40 cm trở lên, và lắp ［ロ］ để ngăn vật rơi.
・Trên sàn công tác của giàn giáo cao từ 2 m trở lên (trừ giàn giáo một hàng cột và giàn giáo treo), ［ハ］ giữa các tấm sàn là 3 cm trở xuống.
・Khi lắp dựng, tháo dỡ v.v. giàn giáo cao từ 5 m trở lên thì ［ニ］ chỉ huy công việc.',
  '[{"ja": "イ：<ruby>中<rt>なか</rt></ruby>さん　ロ：<ruby>幅<rt>はば</rt></ruby><ruby>木<rt>き</rt></ruby>　ハ：<ruby>隙<rt>すき</rt></ruby><ruby>間<rt>ま</rt></ruby>　ニ：<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>た</rt></ruby>て<ruby>等<rt>とう</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>", "vi": "(イ) Thanh giằng giữa　(ロ) Tấm chắn chân　(ハ) Khe hở　(ニ) Trưởng tổ công việc lắp dựng giàn giáo"}, {"ja": "イ：<ruby>幅<rt>はば</rt></ruby><ruby>木<rt>き</rt></ruby>　ロ：<ruby>中<rt>なか</rt></ruby>さん　ハ：<ruby>段<rt>だん</rt></ruby><ruby>差<rt>さ</rt></ruby>　ニ：<ruby>監<rt>かん</rt></ruby><ruby>視<rt>し</rt></ruby><ruby>人<rt>にん</rt></ruby>", "vi": "(イ) Tấm chắn chân　(ロ) Thanh giằng giữa　(ハ) Chênh lệch cao độ　(ニ) Người giám sát"}, {"ja": "イ：<ruby>中<rt>なか</rt></ruby>さん　ロ：<ruby>幅<rt>はば</rt></ruby><ruby>木<rt>き</rt></ruby>　ハ：<ruby>段<rt>だん</rt></ruby><ruby>差<rt>さ</rt></ruby>　ニ：<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>た</rt></ruby>て<ruby>等<rt>とう</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>", "vi": "(イ) Thanh giằng giữa　(ロ) Tấm chắn chân　(ハ) Chênh lệch cao độ　(ニ) Trưởng tổ công việc lắp dựng giàn giáo"}, {"ja": "イ：<ruby>幅<rt>はば</rt></ruby><ruby>木<rt>き</rt></ruby>　ロ：<ruby>中<rt>なか</rt></ruby>さん　ハ：<ruby>隙<rt>すき</rt></ruby><ruby>間<rt>ま</rt></ruby>　ニ：<ruby>監<rt>かん</rt></ruby><ruby>視<rt>し</rt></ruby><ruby>人<rt>にん</rt></ruby>", "vi": "(イ) Tấm chắn chân　(ロ) Thanh giằng giữa　(ハ) Khe hở　(ニ) Người giám sát"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp đúng.
(イ) 中さん: thiết bị chống rơi của sàn công tác là tay vịn (cao ≥ 85 cm) kèm thanh giằng giữa (中さん, cao 35～50 cm) v.v. (安衛則 Điều 563).
(ロ) 幅木: tấm chắn chân (cao ≥ 10 cm) để ngăn vật rơi khỏi sàn công tác; bề rộng sàn ≥ 40 cm (安衛則 Điều 563).
(ハ) 隙間: khe hở giữa các tấm sàn ≤ 3 cm (安衛則 Điều 563). "段差" (chênh lệch cao độ) không phải nội dung quy định này.
(ニ) 足場の組立て等作業主任者: lắp dựng, tháo dỡ giàn giáo cao ≥ 5 m phải chọn cử trưởng tổ công việc lắp dựng giàn giáo để trực tiếp chỉ huy (安衛令 Điều 6, 安衛則 Điều 565, 566), không phải người giám sát (監視人).
(2), (3), (4) Sai vì chứa ít nhất một từ không đúng như trên.
Từ vựng:
• 中さん (なかさん): Thanh giằng giữa (của lan can)
• 幅木 (はばき): Tấm chắn chân
• 作業床 (さぎょうゆか): Sàn công tác
• 隙間 (すきま): Khe hở
• 一側足場 (ひとかわあしば): Giàn giáo một hàng cột',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 58);

-- No.59
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 59, '施工管理',
  '<ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby>クレーンを<ruby>用<rt>もち</rt></ruby>いた<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>において，<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>行<rt>おこな</rt></ruby>うべき<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①〜④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，クレーン<ruby>等<rt>とう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>則<rt>そく</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>正<rt>ただ</rt></ruby>しいものの<ruby>数<rt>かず</rt></ruby></strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
①<ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby>クレーンにその<ruby>定<rt>てい</rt></ruby><ruby>格<rt>かく</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>をこえる<ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>をかけて<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>してはならない。
②<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>のような<ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby>クレーンが<ruby>転<rt>てん</rt></ruby><ruby>倒<rt>とう</rt></ruby>するおそれのある<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>では，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>ってはならない。
③アウトリガーを<ruby>有<rt>ゆう</rt></ruby>する<ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby>クレーンを<ruby>用<rt>もち</rt></ruby>いて<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>としてアウトリガーを<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>限<rt>げん</rt></ruby>に<ruby>張<rt>は</rt></ruby>り<ruby>出<rt>だ</rt></ruby>さなければならない。
④<ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby>クレーンの<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>を，<ruby>荷<rt>に</rt></ruby>をつったままで<ruby>旋<rt>せん</rt></ruby><ruby>回<rt>かい</rt></ruby><ruby>範<rt>はん</rt></ruby><ruby>囲<rt>い</rt></ruby>から<ruby>離<rt>はな</rt></ruby>れさせてはならない。',
  'Trong 4 mô tả ①～④ dưới đây về những việc người sử dụng lao động phải làm trong công việc dùng cần trục di động (移動式クレーン), SỐ mô tả ĐÚNG theo Quy tắc An toàn Cần trục là bao nhiêu?
① Không được sử dụng cần trục di động với tải trọng vượt quá tải trọng định mức của nó.
② Ở nơi có nguy cơ cần trục di động bị lật như nền đất yếu thì về nguyên tắc không được làm việc.
③ Khi làm việc bằng cần trục di động có chân chống (アウトリガー) thì về nguyên tắc phải mở chân chống ra tối đa.
④ Không được để người vận hành cần trục di động rời khỏi phạm vi quay khi đang treo hàng.',
  '[{"ja": "1つ", "vi": "1 mô tả"}, {"ja": "2つ", "vi": "2 mô tả"}, {"ja": "3つ", "vi": "3 mô tả"}, {"ja": "4つ", "vi": "4 mô tả"}]'::jsonb,
  2,
  'Đáp án (3) là đúng: có 3 mô tả đúng (①②③).
① Đúng: cấm sử dụng vượt tải trọng định mức (クレーン則 Điều 69).
② Đúng: ở nơi có nguy cơ lật do nền đất yếu, công trình ngầm bị phá hỏng v.v., về nguyên tắc không được làm việc (クレーン則 Điều 70-3).
③ Đúng: cần trục có chân chống thì về nguyên tắc phải mở chân chống ra tối đa (クレーン則 Điều 70-5).
④ Sai: quy định là không được để người vận hành rời khỏi VỊ TRÍ VẬN HÀNH (運転位置) khi đang treo hàng (クレーン則 Điều 75), chứ không phải "phạm vi quay" (旋回範囲).
Từ vựng:
• 移動式クレーン (いどうしきクレーン): Cần trục di động
• 定格荷重 (ていかくかじゅう): Tải trọng định mức
• 軟弱地盤 (なんじゃくじばん): Nền đất yếu
• アウトリガー: Chân chống
• 運転位置 (うんてんいち): Vị trí vận hành',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 59);

-- No.60
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 60, '施工管理',
  '<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］の［イ］〜［ニ］に<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>数<rt>すう</rt></ruby><ruby>値<rt>ち</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
・<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>は，いくつかある<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>の<ruby>手<rt>しゅ</rt></ruby><ruby>法<rt>ほう</rt></ruby>の<ruby>中<rt>なか</rt></ruby>で，<ruby>応<rt>おう</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>範<rt>はん</rt></ruby><ruby>囲<rt>い</rt></ruby>が［イ］<ruby>便<rt>べん</rt></ruby><ruby>利<rt>り</rt></ruby>で，<ruby>最<rt>もっと</rt></ruby>も<ruby>多<rt>おお</rt></ruby>く<ruby>活<rt>かつ</rt></ruby><ruby>用<rt>よう</rt></ruby>されている。
・<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に，<ruby>上<rt>じょう</rt></ruby><ruby>下<rt>げ</rt></ruby>の<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>界<rt>かい</rt></ruby>の<ruby>線<rt>せん</rt></ruby>は，<ruby>統<rt>とう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>量<rt>りょう</rt></ruby>の<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>偏<rt>へん</rt></ruby><ruby>差<rt>さ</rt></ruby>の［ロ］<ruby>倍<rt>ばい</rt></ruby>の<ruby>幅<rt>はば</rt></ruby>に<ruby>記<rt>き</rt></ruby><ruby>入<rt>にゅう</rt></ruby>している。
・<ruby>不<rt>ふ</rt></ruby><ruby>良<rt>りょう</rt></ruby><ruby>品<rt>ひん</rt></ruby>の<ruby>個<rt>こ</rt></ruby><ruby>数<rt>すう</rt></ruby>や<ruby>事<rt>じ</rt></ruby><ruby>故<rt>こ</rt></ruby>の<ruby>回<rt>かい</rt></ruby><ruby>数<rt>すう</rt></ruby>など<ruby>個<rt>こ</rt></ruby><ruby>数<rt>すう</rt></ruby>で<ruby>数<rt>かぞ</rt></ruby>えられるデータは，［ハ］と<ruby>呼<rt>よ</rt></ruby>ばれている。
・<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>界<rt>かい</rt></ruby><ruby>内<rt>ない</rt></ruby>にあっても，<ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>値<rt>ち</rt></ruby>が［ニ］<ruby>上<rt>じょう</rt></ruby><ruby>下<rt>げ</rt></ruby>するときは<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>に<ruby>異<rt>い</rt></ruby><ruby>常<rt>じょう</rt></ruby>があると<ruby>考<rt>かんが</rt></ruby>える。',
  'Tổ hợp từ ngữ hoặc số liệu điền vào các ô trống (イ)～(ニ) trong đoạn văn dưới đây về biểu đồ kiểm soát (管理図), tổ hợp nào THÍCH HỢP?
・Trong các phương pháp quản lý chất lượng, biểu đồ kiểm soát có phạm vi ứng dụng ［イ］, tiện lợi và được sử dụng nhiều nhất.
・Thông thường, đường giới hạn kiểm soát trên và dưới được vẽ với độ rộng bằng ［ロ］ lần độ lệch chuẩn của đại lượng thống kê.
・Dữ liệu đếm được bằng số cái như số sản phẩm lỗi hay số lần sự cố được gọi là ［ハ］.
・Dù nằm trong giới hạn kiểm soát, nếu giá trị đo lên xuống ［ニ］ thì coi là quá trình có bất thường.',
  '[{"ja": "イ：<ruby>広<rt>ひろ</rt></ruby>く　ロ：10　ハ：<ruby>計<rt>けい</rt></ruby><ruby>数<rt>すう</rt></ruby><ruby>値<rt>ち</rt></ruby>　ニ：1<ruby>度<rt>ど</rt></ruby>でも", "vi": "(イ) Rộng　(ロ) 10　(ハ) Giá trị đếm　(ニ) Dù chỉ 1 lần"}, {"ja": "イ：<ruby>狭<rt>せま</rt></ruby>く　ロ：3　ハ：<ruby>計<rt>けい</rt></ruby><ruby>量<rt>りょう</rt></ruby><ruby>値<rt>ち</rt></ruby>　ニ：1<ruby>度<rt>ど</rt></ruby>でも", "vi": "(イ) Hẹp　(ロ) 3　(ハ) Giá trị đo　(ニ) Dù chỉ 1 lần"}, {"ja": "イ：<ruby>狭<rt>せま</rt></ruby>く　ロ：10　ハ：<ruby>計<rt>けい</rt></ruby><ruby>量<rt>りょう</rt></ruby><ruby>値<rt>ち</rt></ruby>　ニ：<ruby>周<rt>しゅう</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>的<rt>てき</rt></ruby>に", "vi": "(イ) Hẹp　(ロ) 10　(ハ) Giá trị đo　(ニ) Có chu kỳ"}, {"ja": "イ：<ruby>広<rt>ひろ</rt></ruby>く　ロ：3　ハ：<ruby>計<rt>けい</rt></ruby><ruby>数<rt>すう</rt></ruby><ruby>値<rt>ち</rt></ruby>　ニ：<ruby>周<rt>しゅう</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>的<rt>てき</rt></ruby>に", "vi": "(イ) Rộng　(ロ) 3　(ハ) Giá trị đếm　(ニ) Có chu kỳ"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp đúng.
(イ) 広く: biểu đồ kiểm soát có phạm vi ứng dụng rộng, tiện lợi nên được dùng nhiều nhất.
(ロ) 3: giới hạn kiểm soát trên/dưới thường đặt ở trung bình ± 3 lần độ lệch chuẩn (3σ).
(ハ) 計数値: dữ liệu đếm được (số sản phẩm lỗi, số sự cố) là giá trị đếm; còn 計量値 là giá trị đo liên tục (chiều dài, khối lượng, cường độ).
(ニ) 周期的に: dù các điểm đều nằm trong giới hạn, nếu lên xuống có chu kỳ (hoặc liên tục về một phía, có xu hướng tăng/giảm) thì coi là có bất thường.
(1), (2), (3) Sai vì chứa ít nhất một mục không đúng như trên.
Từ vựng:
• 管理図 (かんりず): Biểu đồ kiểm soát
• 管理限界 (かんりげんかい): Giới hạn kiểm soát
• 標準偏差 (ひょうじゅんへんさ): Độ lệch chuẩn
• 計数値 (けいすうち): Giá trị đếm
• 計量値 (けいりょうち): Giá trị đo',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 60);

-- No.61
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 61, '施工管理',
  '<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めにおける<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①〜④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なものの<ruby>数<rt>かず</rt></ruby></strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
①<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>は，<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>度<rt>ど</rt></ruby>を<ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby>する<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。
②<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めの<ruby>効<rt>こう</rt></ruby><ruby>果<rt>か</rt></ruby>や<ruby>特<rt>とく</rt></ruby><ruby>性<rt>せい</rt></ruby>は，<ruby>土<rt>つち</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>や<ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>，<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>によって<ruby>大<rt>おお</rt></ruby>きく<ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>する。
③<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>が<ruby>最<rt>もっと</rt></ruby>もよく<ruby>締<rt>し</rt></ruby>まる<ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>は，<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>乾<rt>かん</rt></ruby><ruby>燥<rt>そう</rt></ruby><ruby>密<rt>みつ</rt></ruby><ruby>度<rt>ど</rt></ruby>が<ruby>得<rt>え</rt></ruby>られる<ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>で<ruby>最<rt>さい</rt></ruby><ruby>適<rt>てき</rt></ruby><ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>である。
④<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>での<ruby>土<rt>つち</rt></ruby>の<ruby>乾<rt>かん</rt></ruby><ruby>燥<rt>そう</rt></ruby><ruby>密<rt>みつ</rt></ruby><ruby>度<rt>ど</rt></ruby>の<ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>には，<ruby>砂<rt>すな</rt></ruby><ruby>置<rt>ち</rt></ruby><ruby>換<rt>かん</rt></ruby><ruby>法<rt>ほう</rt></ruby>やRI <ruby>計<rt>けい</rt></ruby><ruby>器<rt>き</rt></ruby>による<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>がある。',
  'Trong 4 mô tả ①～④ dưới đây về quản lý chất lượng đầm nén nền đắp, SỐ mô tả THÍCH HỢP là bao nhiêu?
① Phương thức quy định theo phương pháp thi công (工法規定方式) là phương pháp quy định độ chặt của nền đắp.
② Hiệu quả và đặc tính đầm nén nền đắp thay đổi lớn tuỳ theo loại đất, độ ẩm và phương pháp thi công.
③ Độ ẩm mà tại đó nền đắp được đầm chặt nhất là độ ẩm cho khối lượng thể tích khô lớn nhất, gọi là độ ẩm tối ưu.
④ Phương pháp đo khối lượng thể tích khô của đất tại hiện trường có phương pháp rót cát và phương pháp dùng máy đo RI.',
  '[{"ja": "1つ", "vi": "1 mô tả"}, {"ja": "2つ", "vi": "2 mô tả"}, {"ja": "3つ", "vi": "3 mô tả"}, {"ja": "4つ", "vi": "4 mô tả"}]'::jsonb,
  2,
  'Đáp án (3) là đúng: có 3 mô tả thích hợp (②③④).
① Sai: 工法規定方式 quy định phương pháp thi công (loại máy đầm, số lượt lu, chiều dày rải). Phương thức quy định độ chặt (締固め度), khối lượng thể tích khô… là 品質規定方式 (phương thức quy định theo chất lượng).
② Đúng: kết quả đầm nén phụ thuộc mạnh vào loại đất, độ ẩm và phương pháp thi công.
③ Đúng: độ ẩm cho khối lượng thể tích khô lớn nhất ($\rho_{dmax}$) trên đường cong đầm nén là độ ẩm tối ưu ($w_{opt}$).
④ Đúng: tại hiện trường đo khối lượng thể tích khô bằng phương pháp rót cát (砂置換法) hoặc máy đo đồng vị phóng xạ RI.
Từ vựng:
• 工法規定方式 (こうほうきていほうしき): Phương thức quy định theo phương pháp thi công
• 品質規定方式 (ひんしつきていほうしき): Phương thức quy định theo chất lượng
• 締固め度 (しめかためど): Độ chặt (độ đầm nén)
• 最適含水比 (さいてきがんすいひ): Độ ẩm tối ưu
• 砂置換法 (すなちかんほう): Phương pháp rót cát',
  NULL
from public.exams e
where e.year_label = 'R5-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 61);

-- Chuẩn hoá xuống dòng CRLF → LF cho đề R5-2
update public.questions q set
  question_ja = replace(q.question_ja, chr(13), ''),
  question_vi = replace(q.question_vi, chr(13), ''),
  explanation_vi = replace(q.explanation_vi, chr(13), ''),
  options = (select jsonb_agg(jsonb_build_object('ja', replace(o->>'ja', chr(13), ''),
                                                 'vi', replace(o->>'vi', chr(13), '')) order by i)
             from jsonb_array_elements(q.options) with ordinality t(o, i))
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and jsonb_typeof(q.options) = 'array';

commit;

-- Kiểm tra:
-- select question_number, category, correct_answer, image_url from public.questions
--  where exam_id = (select id from public.exams where year_label = 'R5-2') order by question_number;
