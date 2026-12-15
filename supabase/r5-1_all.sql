-- =====================================================================
-- Dekiru 2kyu — 令和5年度 前期 (Reiwa 5 - Kỳ trước) · R5-1 · No.1 ～ No.61
-- Nguồn: 2q-doboku-r5-zenki-mondai.pdf + 2q-doboku-r5-zenki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.1→1, No.2→1, No.3→4, No.4→3, No.5→1, No.6→2, No.7→1, No.8→3, No.9→1, No.10→1, No.11→3, No.12→2, No.13→4, No.14→4, No.15→2, No.16→1, No.17→2, No.18→3, No.19→2, No.20→3, No.21→4, No.22→2, No.23→2, No.24→4, No.25→3, No.26→3, No.27→2, No.28→3, No.29→4, No.30→1, No.31→4, No.32→2, No.33→1, No.34→1, No.35→4, No.36→4, No.37→1, No.38→3, No.39→1, No.40→4, No.41→4, No.42→2, No.43→4, No.44→1, No.45→3, No.46→4, No.47→2, No.48→1, No.49→4, No.50→2, No.51→3, No.52→4, No.53→3, No.54→1, No.55→2, No.56→3, No.57→2, No.58→3, No.59→3, No.60→2, No.61→1
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn. Không đụng đề khác.
-- INSERT: đề chỉ tạo nếu chưa có; câu chỉ thêm nếu (exam_id, question_number) chưa tồn tại.
-- Ảnh: No.12, No.31, No.43, No.45, No.56, No.57 → cần upload (extract_figures.py --exam R5-1 --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select '令和5年度 前期 (Reiwa 5 - Kỳ trước)', 'R5-1', '2kyu', '1次', 61, 130, true, 9
where not exists (select 1 from public.exams where year_label = 'R5-1');

-- No.1
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 1, '土木一般',
  '<ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả sau về máy xây dựng dùng cho công tác đất, mô tả nào ĐÚNG?',
  '[{"ja": "ブルドーザは，<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>・<ruby>押<rt>おし</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>短<rt>たん</rt></ruby><ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby>の<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Máy ủi (bulldozer) được dùng cho công tác đào, đẩy đất và vận chuyển cự ly ngắn."}, {"ja": "バックホゥは，<ruby>主<rt>おも</rt></ruby>に<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>より<ruby>高<rt>たか</rt></ruby>い<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>の<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Máy đào gầu nghịch (backhoe) chủ yếu được dùng để đào ở vị trí cao hơn vị trí đứng của máy."}, {"ja": "トラクターショベルは，<ruby>主<rt>おも</rt></ruby>に<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>より<ruby>高<rt>たか</rt></ruby>い<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>の<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Máy xúc lật (tractor shovel) chủ yếu được dùng để đào ở vị trí cao hơn vị trí đứng của máy."}, {"ja": "スクレーパは，<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>・<ruby>押<rt>おし</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>短<rt>たん</rt></ruby><ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby>の<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Máy cạp (scraper) được dùng cho công tác đào, đẩy đất và vận chuyển cự ly ngắn."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả đúng.
(1) Đúng: máy ủi dùng để đào, đẩy đất (押土) và vận chuyển đất ở cự ly ngắn (khoảng dưới 60 m), ngoài ra còn san rải đất.
(2) Sai: backhoe chủ yếu đào ở vị trí THẤP hơn vị trí đứng của máy (đào hố, đào rãnh). Máy đào ở vị trí cao hơn máy là máy xúc gầu thuận (パワーショベル).
(3) Sai: máy xúc lật chủ yếu dùng để xúc và chất đất, đá lên xe (積込み), không phải chuyên đào ở chỗ cao hơn máy.
(4) Sai: máy cạp dùng cho đào, chất tải, vận chuyển và san rải đất ở cự ly TRUNG BÌNH đến dài; mô tả "đào, đẩy đất, vận chuyển cự ly ngắn" là của máy ủi.
Từ vựng:
• 建設機械 (けんせつきかい): Máy xây dựng
• 掘削 (くっさく): Đào
• 押土 (おしど): Đẩy đất
• 短距離 (たんきょり): Cự ly ngắn
• 運搬 (うんぱん): Vận chuyển',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 1);

-- No.2
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 2, '土木一般',
  '<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>工<rt>こう</rt></ruby>の「<ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>」とその「<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>」の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<ruby>次<rt>つぎ</rt></ruby>のうち<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。
［<ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>］［<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>］',
  'Trong các tổ hợp "loại công trình" và "mục đích" của công tác bảo vệ mái dốc sau đây, tổ hợp nào KHÔNG phù hợp?
[Loại công trình] [Mục đích]',
  '[{"ja": "<ruby>種<rt>しゅ</rt></ruby><ruby>子<rt>し</rt></ruby><ruby>吹<rt>ふき</rt></ruby><ruby>付<rt>つ</rt></ruby>け<ruby>工<rt>こう</rt></ruby>　…　<ruby>土<rt>ど</rt></ruby><ruby>圧<rt>あつ</rt></ruby>に<ruby>対<rt>たい</rt></ruby><ruby>抗<rt>こう</rt></ruby>して<ruby>崩<rt>ほう</rt></ruby><ruby>壊<rt>かい</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Phun hạt giống … Chống lại áp lực đất để ngăn sạt lở"}, {"ja": "<ruby>張<rt>はり</rt></ruby><ruby>芝<rt>しば</rt></ruby><ruby>工<rt>こう</rt></ruby>　…　<ruby>切<rt>きり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>浸<rt>しん</rt></ruby><ruby>食<rt>しょく</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Trồng cỏ tấm … Chống xói mòn bề mặt mái đào"}, {"ja": "モルタル<ruby>吹<rt>ふき</rt></ruby><ruby>付<rt>つ</rt></ruby>け<ruby>工<rt>こう</rt></ruby>　…　<ruby>表<rt>ひょう</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>の<ruby>浸<rt>しん</rt></ruby><ruby>透<rt>とう</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Phun vữa … Ngăn nước chảy tràn bề mặt thấm vào"}, {"ja": "コンクリート<ruby>張<rt>ばり</rt></ruby><ruby>工<rt>こう</rt></ruby>　…　<ruby>岩<rt>がん</rt></ruby><ruby>盤<rt>ばん</rt></ruby>のはく<ruby>落<rt>らく</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>", "vi": "Lát (ốp) bê tông … Chống bong tróc, rơi rụng đá gốc"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp không phù hợp.
(1) Sai: phun hạt giống (種子吹付け工) là công tác bảo vệ bằng thực vật, mục đích chống xói mòn bề mặt do mưa, gió và phủ xanh mái dốc. Công trình có tác dụng chống lại áp lực đất để ngăn sạt lở là công trình kết cấu như tường chắn, khung bê tông đổ tại chỗ (現場打ちコンクリート枠工), neo đất…
(2) Đúng: trồng cỏ tấm (張芝工) phủ kín mặt mái dốc ngay sau thi công, giúp chống xói mòn bề mặt mái đào/đắp.
(3) Đúng: phun vữa (モルタル吹付け工) tạo lớp phủ trên mặt đá dễ phong hoá, ngăn nước mặt thấm vào và chống phong hoá.
(4) Đúng: lát/ốp bê tông (コンクリート張工) dùng cho mái đá nứt nẻ, chống bong tróc và rơi đá.
Từ vựng:
• 法面保護工 (のりめんほごこう): Công tác bảo vệ mái dốc
• 種子吹付け工 (しゅしふきつけこう): Phun hạt giống
• 張芝工 (はりしばこう): Trồng cỏ tấm
• 浸食防止 (しんしょくぼうし): Chống xói mòn
• 崩壊防止 (ほうかいぼうし): Ngăn sạt lở',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 2);

-- No.3
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 3, '土木一般',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>における<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về thi công nền đắp trong công trình đường, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>は，<ruby>完<rt>かん</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>後<rt>ご</rt></ruby>に<ruby>求<rt>もと</rt></ruby>められる<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>，<ruby>変<rt>へん</rt></ruby><ruby>形<rt>けい</rt></ruby><ruby>抵<rt>てい</rt></ruby><ruby>抗<rt>こう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>抵<rt>てい</rt></ruby><ruby>抗<rt>こう</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>することである。", "vi": "Mục đích đầm nén nền đắp là bảo đảm cường độ, khả năng chống biến dạng và khả năng chống nén lún yêu cầu sau khi hoàn thành."}, {"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めは，<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>体<rt>たい</rt></ruby>が<ruby>均<rt>きん</rt></ruby><ruby>等<rt>とう</rt></ruby>になるようにしなければならない。", "vi": "Đầm nén nền đắp phải được thực hiện sao cho toàn bộ nền đắp đồng đều."}, {"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>し<ruby>厚<rt>あつ</rt></ruby>さは，<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>の<ruby>粒<rt>りゅう</rt></ruby><ruby>度<rt>ど</rt></ruby>，<ruby>土<rt>ど</rt></ruby><ruby>質<rt>しつ</rt></ruby>，<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>要<rt>よう</rt></ruby><ruby>求<rt>きゅう</rt></ruby>される<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>度<rt>ど</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>条<rt>じょう</rt></ruby><ruby>件<rt>けん</rt></ruby>に<ruby>左<rt>さ</rt></ruby><ruby>右<rt>ゆう</rt></ruby>される。", "vi": "Chiều dày rải đất của nền đắp phụ thuộc vào các điều kiện như cấp phối hạt của vật liệu, loại đất, phương pháp thi công và độ chặt yêu cầu."}, {"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>における<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby><ruby>縁<rt>えん</rt></ruby><ruby>部<rt>ぶ</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めは，<ruby>大<rt>おお</rt></ruby><ruby>型<rt>がた</rt></ruby>の<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>で<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Đầm nén phần đất sát mép công trình kết cấu trong nền đắp phải được thực hiện bằng máy cỡ lớn."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả không phù hợp.
(4) Sai: phần sát mép công trình kết cấu (mố cầu, cống hộp, tường chắn…) là nơi máy cỡ lớn khó tiếp cận và dễ làm hỏng kết cấu, nên phải đầm bằng máy cỡ nhỏ như đầm cóc (タンパ), đầm bàn rung, máy lu rung cỡ nhỏ, rải mỏng từng lớp.
(1) Đúng: đầm nén nhằm làm giảm lỗ rỗng của đất, bảo đảm cường độ, khả năng chống biến dạng và chống nén lún cần thiết sau khi hoàn thành.
(2) Đúng: nền đắp phải được đầm chặt đồng đều trên toàn bộ, tránh chỗ chặt chỗ lỏng gây lún không đều.
(3) Đúng: chiều dày rải mỗi lớp được quyết định theo cấp phối hạt, loại đất, phương pháp thi công (máy đầm) và độ chặt yêu cầu.
Từ vựng:
• 盛土 (もりど): Nền đắp, đất đắp
• 締固め (しめかため): Đầm nén
• 敷均し (しきならし): San rải
• 構造物縁部 (こうぞうぶつえんぶ): Phần mép sát công trình kết cấu
• 圧縮抵抗 (あっしゅくていこう): Khả năng chống nén lún',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 3);

-- No.4
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 4, '土木一般',
  '<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>における<ruby>改<rt>かい</rt></ruby><ruby>良<rt>りょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về các phương pháp cải tạo nền đất yếu, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "サンドマット<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>表<rt>ひょう</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>の1つである。", "vi": "Phương pháp đệm cát (sand mat) là một trong các phương pháp xử lý lớp mặt."}, {"ja": "バイブロフローテーション<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>緩<rt>ゆる</rt></ruby>い<ruby>砂<rt>さ</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>改<rt>かい</rt></ruby><ruby>良<rt>りょう</rt></ruby>に<ruby>適<rt>てき</rt></ruby>している。", "vi": "Phương pháp rung nén (vibroflotation) thích hợp để cải tạo nền cát rời."}, {"ja": "<ruby>深<rt>しん</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>の1つである。", "vi": "Phương pháp trộn sâu là một trong các phương pháp đầm nén."}, {"ja": "ディープウェル<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>透<rt>とう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>性<rt>せい</rt></ruby>の<ruby>高<rt>たか</rt></ruby>い<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>改<rt>かい</rt></ruby><ruby>良<rt>りょう</rt></ruby>に<ruby>適<rt>てき</rt></ruby>している。", "vi": "Phương pháp giếng sâu (deep well) thích hợp để cải tạo nền đất có tính thấm nước cao."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả không phù hợp.
(3) Sai: phương pháp trộn sâu (深層混合処理工法) trộn xi măng/vôi với đất tại chỗ ở độ sâu lớn để tạo cọc/khối đất gia cố, thuộc nhóm phương pháp đông kết, gia cố (固結工法), không phải phương pháp đầm nén.
(1) Đúng: đệm cát rải lớp cát trên mặt nền yếu để làm đường thoát nước phía trên và bảo đảm đường đi cho máy thi công, thuộc nhóm xử lý lớp mặt (表層処理工法).
(2) Đúng: vibroflotation dùng thiết bị rung kèm phun nước đưa vào nền cát rời, vừa rung vừa bổ sung vật liệu để làm chặt, thuộc nhóm đầm nén (締固め工法), thích hợp cho nền cát rời.
(4) Đúng: deep well hạ mực nước ngầm bằng giếng sâu và bơm, thích hợp cho nền có tính thấm nước cao như nền cát, sỏi (nhóm hạ mực nước ngầm 地下水位低下工法).
Từ vựng:
• 軟弱地盤 (なんじゃくじばん): Nền đất yếu
• 表層処理工法 (ひょうそうしょりこうほう): Phương pháp xử lý lớp mặt
• 深層混合処理工法 (しんそうこんごうしょりこうほう): Phương pháp trộn sâu
• 締固め工法 (しめかためこうほう): Phương pháp đầm nén
• 透水性 (とうすいせい): Tính thấm nước',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 4);

-- No.5
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 5, '土木一般',
  'コンクリートに<ruby>用<rt>もち</rt></ruby>いられる<ruby>次<rt>つぎ</rt></ruby>の<ruby>混<rt>こん</rt></ruby><ruby>和<rt>わ</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>のうち，<ruby>水<rt>すい</rt></ruby><ruby>和<rt>わ</rt></ruby><ruby>熱<rt>ねつ</rt></ruby>による<ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>昇<rt>しょう</rt></ruby>の<ruby>低<rt>てい</rt></ruby><ruby>減<rt>げん</rt></ruby>を<ruby>図<rt>はか</rt></ruby>ることを<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>として<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>されるものとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các vật liệu trộn (phụ gia) dùng cho bê tông sau đây, loại nào ĐÚNG là loại được sử dụng với mục đích giảm mức tăng nhiệt độ do nhiệt thuỷ hoá?',
  '[{"ja": "フライアッシュ", "vi": "Tro bay (fly ash)"}, {"ja": "シリカフューム", "vi": "Muội silic (silica fume)"}, {"ja": "AE <ruby>減<rt>げん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>剤<rt>ざい</rt></ruby>", "vi": "Phụ gia giảm nước cuốn khí (AE)"}, {"ja": "<ruby>流<rt>りゅう</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>剤<rt>ざい</rt></ruby>", "vi": "Phụ gia siêu dẻo (chất hoá lỏng)"}]'::jsonb,
  0,
  'Đáp án (1) là đúng.
(1) Đúng: tro bay thay thế một phần xi măng, phản ứng puzolan diễn ra chậm nên giảm nhiệt thuỷ hoá, hạn chế nứt do nhiệt trong bê tông khối lớn; ngoài ra còn cải thiện tính công tác và cường độ dài hạn.
(2) Sai: muội silic là hạt siêu mịn, chủ yếu dùng để tạo bê tông cường độ cao, đặc chắc, không nhằm giảm nhiệt thuỷ hoá.
(3) Sai: phụ gia giảm nước AE tạo bọt khí nhỏ li ti và giảm lượng nước trộn, nhằm cải thiện tính công tác và khả năng chống đóng băng – tan băng.
(4) Sai: phụ gia siêu dẻo (流動化剤) được thêm vào để tăng độ chảy (độ sụt) của bê tông, không nhằm giảm nhiệt thuỷ hoá.
Từ vựng:
• 混和材料 (こんわざいりょう): Vật liệu trộn (phụ gia)
• 水和熱 (すいわねつ): Nhiệt thuỷ hoá
• 温度上昇 (おんどじょうしょう): Tăng nhiệt độ
• 低減 (ていげん): Giảm bớt
• 流動化剤 (りゅうどうかざい): Phụ gia siêu dẻo (chất hoá lỏng)',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 5);

-- No.6
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 6, '土木一般',
  'コンクリートのスランプ<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về thí nghiệm độ sụt của bê tông, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "スランプ<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>は，<ruby>高<rt>たか</rt></ruby>さ30 cmのスランプコーンを<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Thí nghiệm độ sụt sử dụng côn sụt cao 30 cm."}, {"ja": "スランプ<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>は，コンクリートをほぼ<ruby>等<rt>ひと</rt></ruby>しい<ruby>量<rt>りょう</rt></ruby>の2<ruby>層<rt>そう</rt></ruby>に<ruby>分<rt>わ</rt></ruby>けてスランプコーンに<ruby>詰<rt>つ</rt></ruby>める。", "vi": "Thí nghiệm độ sụt chia bê tông thành 2 lớp có lượng gần bằng nhau để đổ vào côn sụt."}, {"ja": "スランプ<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>は，<ruby>各<rt>かく</rt></ruby><ruby>層<rt>そう</rt></ruby>を<ruby>突<rt>つ</rt></ruby>き<ruby>棒<rt>ぼう</rt></ruby>で25 <ruby>回<rt>かい</rt></ruby>ずつ<ruby>一<rt>いち</rt></ruby><ruby>様<rt>よう</rt></ruby>に<ruby>突<rt>つ</rt></ruby>く。", "vi": "Thí nghiệm độ sụt dùng que chọc chọc đều mỗi lớp 25 lần."}, {"ja": "スランプ<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>は，0.5 cm <ruby>単<rt>たん</rt></ruby><ruby>位<rt>い</rt></ruby>で<ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby>する。", "vi": "Thí nghiệm độ sụt đo với đơn vị 0.5 cm."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không phù hợp.
(2) Sai: bê tông được chia thành 3 lớp có lượng gần bằng nhau để đổ vào côn sụt, không phải 2 lớp.
(1) Đúng: côn sụt có chiều cao 30 cm (đường kính đáy trên 10 cm, đáy dưới 20 cm).
(3) Đúng: mỗi lớp được chọc đều 25 lần bằng que chọc.
(4) Đúng: độ sụt được đo với đơn vị 0.5 cm (đo độ hạ xuống ở tâm khối bê tông sau khi nhấc côn lên).
Từ vựng:
• スランプ試験 (すらんぷしけん): Thí nghiệm độ sụt
• スランプコーン: Côn sụt
• 突き棒 (つきぼう): Que chọc
• 層 (そう): Lớp
• 測定 (そくてい): Đo đạc',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 6);

-- No.7
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 7, '土木一般',
  'フレッシュコンクリートに<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về bê tông tươi, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "コンシステンシーとは，<ruby>練<rt>ねり</rt></ruby><ruby>混<rt>ま</rt></ruby>ぜ<ruby>水<rt>すい</rt></ruby>の<ruby>一<rt>いち</rt></ruby><ruby>部<rt>ぶ</rt></ruby>が<ruby>遊<rt>ゆう</rt></ruby><ruby>離<rt>り</rt></ruby>してコンクリート<ruby>表<rt>ひょう</rt></ruby><ruby>面<rt>めん</rt></ruby>に<ruby>上<rt>じょう</rt></ruby><ruby>昇<rt>しょう</rt></ruby>する<ruby>現<rt>げん</rt></ruby><ruby>象<rt>しょう</rt></ruby>である。", "vi": "Độ đặc (consistency) là hiện tượng một phần nước trộn tách ra và nổi lên bề mặt bê tông."}, {"ja": "<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby><ruby>分<rt>ぶん</rt></ruby><ruby>離<rt>り</rt></ruby><ruby>抵<rt>てい</rt></ruby><ruby>抗<rt>こう</rt></ruby><ruby>性<rt>せい</rt></ruby>とは，コンクリート<ruby>中<rt>ちゅう</rt></ruby>の<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>が<ruby>分<rt>ぶん</rt></ruby><ruby>離<rt>り</rt></ruby>することに<ruby>対<rt>たい</rt></ruby>する<ruby>抵<rt>てい</rt></ruby><ruby>抗<rt>こう</rt></ruby><ruby>性<rt>せい</rt></ruby>である。", "vi": "Khả năng chống phân tầng là khả năng chống lại sự phân tách của các vật liệu trong bê tông."}, {"ja": "ワーカビリティーとは，<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby>から<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げまでの<ruby>一<rt>いち</rt></ruby><ruby>連<rt>れん</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>のしやすさである。", "vi": "Tính công tác (workability) là mức độ dễ dàng của chuỗi công việc từ vận chuyển đến hoàn thiện."}, {"ja": "レイタンスとは，コンクリート<ruby>表<rt>ひょう</rt></ruby><ruby>面<rt>めん</rt></ruby>に<ruby>水<rt>みず</rt></ruby>とともに<ruby>浮<rt>う</rt></ruby>かび<ruby>上<rt>あ</rt></ruby>がって<ruby>沈<rt>ちん</rt></ruby><ruby>殿<rt>でん</rt></ruby>する<ruby>物<rt>ぶっ</rt></ruby><ruby>質<rt>しつ</rt></ruby>である。", "vi": "Váng xi măng (laitance) là chất nổi lên bề mặt bê tông cùng với nước rồi lắng đọng lại."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả không phù hợp.
(1) Sai: hiện tượng một phần nước trộn tách ra và nổi lên bề mặt bê tông là hiện tượng tách nước (ブリーディング, bleeding). Consistency là độ đặc – mức độ biến dạng, chảy của bê tông tươi chủ yếu do lượng nước quyết định (đánh giá bằng độ sụt).
(2) Đúng: khả năng chống phân tầng là tính chất chống lại sự tách rời của cốt liệu thô, vữa, nước trong bê tông.
(3) Đúng: workability là mức độ dễ dàng của các công việc vận chuyển, đổ, đầm, hoàn thiện mà không gây phân tầng.
(4) Đúng: laitance là lớp chất mịn nổi lên bề mặt cùng với nước tách ra (bleeding) rồi lắng lại; phải loại bỏ trước khi đổ lớp tiếp theo.
Từ vựng:
• フレッシュコンクリート: Bê tông tươi
• 練混ぜ水 (ねりまぜみず): Nước trộn
• 遊離 (ゆうり): Tách ra
• 材料分離抵抗性 (ざいりょうぶんりていこうせい): Khả năng chống phân tầng
• 沈殿 (ちんでん): Lắng đọng',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 7);

-- No.8
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 8, '土木一般',
  '<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>の<ruby>加<rt>か</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>たて</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về gia công và lắp dựng cốt thép, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>は，<ruby>常<rt>じょう</rt></ruby><ruby>温<rt>おん</rt></ruby>で<ruby>加<rt>か</rt></ruby><ruby>工<rt>こう</rt></ruby>することを<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>とする。", "vi": "Về nguyên tắc, cốt thép được gia công ở nhiệt độ thường."}, {"ja": "<ruby>曲<rt>ま</rt></ruby>げ<ruby>加<rt>か</rt></ruby><ruby>工<rt>こう</rt></ruby>した<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>の<ruby>曲<rt>ま</rt></ruby>げ<ruby>戻<rt>もど</rt></ruby>しは<ruby>行<rt>おこな</rt></ruby>わないことを<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>とする。", "vi": "Về nguyên tắc, không được uốn thẳng lại cốt thép đã gia công uốn."}, {"ja": "<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>どうしの<ruby>交<rt>こう</rt></ruby><ruby>点<rt>てん</rt></ruby>の<ruby>要<rt>よう</rt></ruby><ruby>所<rt>しょ</rt></ruby>は，スペーサで<ruby>緊<rt>きん</rt></ruby><ruby>結<rt>けつ</rt></ruby>する。", "vi": "Các điểm giao nhau quan trọng giữa các thanh cốt thép được buộc chặt bằng con kê (spacer)."}, {"ja": "<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>たて</rt></ruby><ruby>後<rt>ご</rt></ruby>に<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>を<ruby>長<rt>ちょう</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>大<rt>たい</rt></ruby><ruby>気<rt>き</rt></ruby>にさらす<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は，<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby><ruby>表<rt>ひょう</rt></ruby><ruby>面<rt>めん</rt></ruby>に<ruby>防<rt>ぼう</rt></ruby><ruby>錆<rt>せい</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby>を<ruby>施<rt>ほどこ</rt></ruby>す。", "vi": "Khi để cốt thép đã lắp dựng tiếp xúc với không khí trong thời gian dài, phải xử lý chống gỉ trên bề mặt cốt thép."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả không phù hợp.
(3) Sai: các điểm giao nhau quan trọng giữa các thanh thép được buộc chặt bằng dây thép ủ mềm đường kính 0.8 mm trở lên (焼なまし鉄線) hoặc kẹp chuyên dụng. Con kê (スペーサ) dùng để bảo đảm chiều dày lớp bê tông bảo vệ, không dùng để buộc.
(1) Đúng: cốt thép về nguyên tắc được uốn nguội ở nhiệt độ thường; gia nhiệt có thể làm thay đổi tính chất của thép.
(2) Đúng: uốn thẳng lại thép đã uốn làm giảm chất lượng vật liệu, nên về nguyên tắc không được làm.
(4) Đúng: nếu cốt thép đã lắp dựng phải để ngoài trời lâu, cần xử lý chống gỉ trên bề mặt (phủ bảo vệ, quét vữa xi măng…).
Từ vựng:
• 鉄筋 (てっきん): Cốt thép
• 加工 (かこう): Gia công
• 組立 (くみたて): Lắp dựng
• 緊結 (きんけつ): Buộc chặt
• 防錆処理 (ぼうせいしょり): Xử lý chống gỉ',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 8);

-- No.9
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 9, '土木一般',
  '<ruby>打<rt>だ</rt></ruby><ruby>撃<rt>げき</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>による<ruby>既<rt>き</rt></ruby><ruby>製<rt>せい</rt></ruby><ruby>杭<rt>ぐい</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về thi công cọc chế tạo sẵn bằng phương pháp đóng, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>群<rt>ぐん</rt></ruby><ruby>杭<rt>くい</rt></ruby>の<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>杭<rt>くい</rt></ruby><ruby>群<rt>ぐん</rt></ruby>の<ruby>周<rt>しゅう</rt></ruby><ruby>辺<rt>へん</rt></ruby>から<ruby>中<rt>ちゅう</rt></ruby><ruby>央<rt>おう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>へと<ruby>打<rt>う</rt></ruby>ち<ruby>進<rt>すす</rt></ruby>むのがよい。", "vi": "Với nhóm cọc, nên đóng tiến dần từ phía ngoài vào phần giữa của nhóm cọc."}, {"ja": "<ruby>中<rt>なか</rt></ruby><ruby>掘<rt>ぼ</rt></ruby>り<ruby>杭<rt>ぐい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>比<rt>くら</rt></ruby>べて，<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>時<rt>じ</rt></ruby>の<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>や<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きい。", "vi": "So với phương pháp khoan lòng cọc, tiếng ồn và chấn động khi thi công lớn hơn."}, {"ja": "ドロップハンマや<ruby>油<rt>ゆ</rt></ruby><ruby>圧<rt>あつ</rt></ruby>ハンマ<ruby>等<rt>など</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いて<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>に<ruby>貫<rt>かん</rt></ruby><ruby>入<rt>にゅう</rt></ruby>させる。", "vi": "Dùng búa thả hoặc búa thuỷ lực để đóng cọc xuyên vào nền đất."}, {"ja": "<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>みに<ruby>際<rt>さい</rt></ruby>しては，<ruby>試<rt>ため</rt></ruby>し<ruby>打<rt>う</rt></ruby>ちを<ruby>行<rt>おこな</rt></ruby>い，<ruby>杭<rt>くい</rt></ruby><ruby>心<rt>しん</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>や<ruby>角<rt>かく</rt></ruby><ruby>度<rt>ど</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>した<ruby>後<rt>あと</rt></ruby>に<ruby>本<rt>ほん</rt></ruby><ruby>打<rt>う</rt></ruby>ちに<ruby>移<rt>うつ</rt></ruby>るのがよい。", "vi": "Khi đóng cọc, nên đóng thử để xác nhận vị trí tim cọc và góc nghiêng rồi mới chuyển sang đóng chính thức."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả không phù hợp.
(1) Sai: với nhóm cọc, nếu đóng từ ngoài vào thì đất ở giữa bị nén chặt, các cọc ở giữa khó đóng xuống. Phải đóng từ phần GIỮA tiến dần ra phía ngoài (hoặc từ một phía sang phía kia).
(2) Đúng: phương pháp đóng gây tiếng ồn và chấn động lớn hơn phương pháp khoan lòng cọc (中掘り杭工法).
(3) Đúng: cọc được đóng xuyên vào đất bằng búa thả (drop hammer), búa thuỷ lực…
(4) Đúng: trước khi đóng chính thức, đóng thử để kiểm tra vị trí tim cọc, góc nghiêng và tình trạng nền.
Từ vựng:
• 打撃工法 (だげきこうほう): Phương pháp đóng cọc
• 既製杭 (きせいぐい): Cọc chế tạo sẵn
• 群杭 (ぐんくい): Nhóm cọc
• 騒音 (そうおん): Tiếng ồn
• 振動 (しんどう): Chấn động, rung',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 9);

-- No.10
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 10, '土木一般',
  '<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby><ruby>打<rt>う</rt></ruby>ち<ruby>杭<rt>ぐい</rt></ruby>の「<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>名<rt>めい</rt></ruby>」と「<ruby>主<rt>おも</rt></ruby>な<ruby>資<rt>し</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>材<rt>ざい</rt></ruby>」に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。
［<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>名<rt>めい</rt></ruby>］［<ruby>主<rt>おも</rt></ruby>な<ruby>資<rt>し</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>材<rt>ざい</rt></ruby>］',
  'Trong các tổ hợp "tên phương pháp" và "thiết bị, vật tư chính" của cọc khoan nhồi sau đây, tổ hợp nào KHÔNG phù hợp?
[Tên phương pháp] [Thiết bị, vật tư chính]',
  '[{"ja": "リバースサーキュレーション<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　…　ベントナイト<ruby>水<rt>すい</rt></ruby>，ケーシング", "vi": "Phương pháp tuần hoàn ngược (reverse circulation) … Nước bentonite, ống vách (casing)"}, {"ja": "アースドリル<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　…　ケーシング，ドリリングバケット", "vi": "Phương pháp khoan gầu (earth drill) … Ống vách (casing), gầu khoan"}, {"ja": "<ruby>深<rt>しん</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　…　<ruby>削<rt>さく</rt></ruby><ruby>岩<rt>がん</rt></ruby><ruby>機<rt>き</rt></ruby>，<ruby>土<rt>ど</rt></ruby><ruby>留<rt>どめ</rt></ruby><ruby>材<rt>ざい</rt></ruby>", "vi": "Phương pháp giếng móng sâu (深礎) … Máy khoan đá, vật liệu chống vách"}, {"ja": "オールケーシング<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　…　ケーシングチューブ，ハンマーグラブ", "vi": "Phương pháp ống vách toàn phần (all casing) … Ống vách, gầu ngoạm (hammer grab)"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp không phù hợp.
(1) Sai: phương pháp tuần hoàn ngược dùng ống đứng (スタンドパイプ) ở phần đầu lỗ, mũi khoan xoay (回転ビット) và giữ thành lỗ bằng áp lực NƯỚC SẠCH (áp lực tĩnh lớn hơn mực nước ngầm khoảng 2 m trở lên), đất khoan được hút lên cùng nước. Không dùng nước bentonite và ống vách suốt chiều dài.
(2) Đúng: earth drill dùng ống vách ngắn ở miệng lỗ, gầu khoan (drilling bucket) và dung dịch ổn định (bentonite).
(3) Đúng: giếng móng sâu đào bằng tay/máy, dùng máy khoan đá khi gặp đá và vật liệu chống vách (tấm thép lượn sóng, vòng thép).
(4) Đúng: all casing ép ống vách suốt chiều dài lỗ để giữ thành, đào đất bên trong bằng gầu ngoạm (hammer grab).
Từ vựng:
• 場所打ち杭 (ばしょうちぐい): Cọc khoan nhồi (đổ tại chỗ)
• ベントナイト水 (べんとないとすい): Nước bentonite
• 深礎工法 (しんそこうほう): Phương pháp giếng móng sâu
• 削岩機 (さくがんき): Máy khoan đá
• 土留材 (どどめざい): Vật liệu chống vách',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 10);

-- No.11
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 11, '土木一般',
  '<ruby>土<rt>ど</rt></ruby><ruby>留<rt>ど</rt></ruby>めの<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về thi công tường chắn đất (chống vách hố đào), mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>自<rt>じ</rt></ruby><ruby>立<rt>りつ</rt></ruby><ruby>式<rt>しき</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>留<rt>ど</rt></ruby>め<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>を<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>としない<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp tường chắn đất tự đứng là phương pháp không cần hệ chống đỡ."}, {"ja": "<ruby>切<rt>きり</rt></ruby><ruby>梁<rt>ば</rt></ruby>り<ruby>式<rt>しき</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>留<rt>ど</rt></ruby>め<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>には，<ruby>中<rt>ちゅう</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>杭<rt>ぐい</rt></ruby>や<ruby>火<rt>ひ</rt></ruby><ruby>打<rt>う</rt></ruby>ち<ruby>梁<rt>ばり</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いるものがある。", "vi": "Trong phương pháp tường chắn đất kiểu thanh chống ngang, có loại sử dụng cọc trung gian và thanh chống góc."}, {"ja": "ヒービングとは，<ruby>砂<rt>さ</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>で<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>を<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>した<ruby>時<rt>とき</rt></ruby>に，<ruby>砂<rt>すな</rt></ruby>が<ruby>吹<rt>ふ</rt></ruby>き<ruby>上<rt>あ</rt></ruby>がる<ruby>現<rt>げん</rt></ruby><ruby>象<rt>しょう</rt></ruby>である。", "vi": "Heaving là hiện tượng cát phun trào lên khi đào xuống dưới mực nước ngầm trong nền cát."}, {"ja": "パイピングとは，<ruby>砂<rt>さ</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>弱<rt>よわ</rt></ruby>いところを<ruby>通<rt>とお</rt></ruby>ってボイリングがパイプ<ruby>状<rt>じょう</rt></ruby>に<ruby>生<rt>しょう</rt></ruby>じる<ruby>現<rt>げん</rt></ruby><ruby>象<rt>しょう</rt></ruby>である。", "vi": "Piping là hiện tượng sôi cát (boiling) xảy ra dạng ống theo những chỗ yếu của đất cát."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả không phù hợp.
(3) Sai: hiện tượng cát phun trào lên khi đào dưới mực nước ngầm trong nền cát là hiện tượng sôi cát (ボイリング, boiling). Heaving (ヒービング) xảy ra ở nền SÉT MỀM: do trọng lượng đất phía sau tường lớn, đất dưới đáy hố đào bị đẩy trồi lên.
(1) Đúng: tường chắn đất tự đứng chống đỡ áp lực đất chỉ bằng độ ngàm của tường vào đất, không cần hệ chống đỡ (支保工), thích hợp cho hố đào nông.
(2) Đúng: kiểu thanh chống ngang (切梁式) dùng dầm biên, thanh chống ngang, cọc trung gian (中間杭) và thanh chống góc (火打ち梁).
(4) Đúng: piping là hiện tượng nước chảy theo những chỗ yếu của đất cát tạo thành đường ống, gây sôi cát dạng ống.
Từ vựng:
• 土留め (どどめ): Tường chắn đất, chống vách hố đào
• 支保工 (しほこう): Hệ chống đỡ
• 切梁 (きりばり): Thanh chống ngang
• 火打ち梁 (ひうちばり): Thanh chống góc
• 砂質地盤 (さしつじばん): Nền cát',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 11);

-- No.12
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 12, '専門土木',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>な<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>度<rt>ど</rt></ruby>とひずみの<ruby>関<rt>かん</rt></ruby><ruby>係<rt>けい</rt></ruby>を<ruby>示<rt>しめ</rt></ruby>したものであるが，<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Hình dưới biểu diễn quan hệ giữa ứng suất và biến dạng của thép thông thường. Trong các mô tả sau, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>点<rt>てん</rt></ruby>Ｐは，<ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>度<rt>ど</rt></ruby>とひずみが<ruby>比<rt>ひ</rt></ruby><ruby>例<rt>れい</rt></ruby>する<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>度<rt>ど</rt></ruby>である。", "vi": "Điểm P là giới hạn lớn nhất mà ứng suất và biến dạng còn tỷ lệ thuận với nhau."}, {"ja": "<ruby>点<rt>てん</rt></ruby>$Y_{U}$は，<ruby>弾<rt>だん</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>変<rt>へん</rt></ruby><ruby>形<rt>けい</rt></ruby>をする<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>度<rt>ど</rt></ruby>である。", "vi": "Điểm $Y_{U}$ là giới hạn lớn nhất mà vật liệu còn biến dạng đàn hồi."}, {"ja": "<ruby>点<rt>てん</rt></ruby>Ｕは，<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>度<rt>ど</rt></ruby>の<ruby>点<rt>てん</rt></ruby>である。", "vi": "Điểm U là điểm có ứng suất lớn nhất."}, {"ja": "<ruby>点<rt>てん</rt></ruby>Ｂは，<ruby>破<rt>は</rt></ruby><ruby>壊<rt>かい</rt></ruby><ruby>点<rt>てん</rt></ruby>である。", "vi": "Điểm B là điểm phá hoại (đứt gãy)."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: giới hạn lớn nhất còn biến dạng đàn hồi là điểm E (giới hạn đàn hồi). Điểm $Y_{U}$ là điểm chảy trên (上降伏点).
(1) Đúng: điểm P là giới hạn tỷ lệ (比例限度), đến đây ứng suất tỷ lệ thuận với biến dạng.
(3) Đúng: điểm U là điểm ứng suất lớn nhất, ứng với cường độ chịu kéo.
(4) Đúng: điểm B là điểm phá hoại, thép bị đứt tại đây.
Từ vựng:
• 応力度 (おうりょくど): Ứng suất
• 比例限度 (ひれいげんど): Giới hạn tỷ lệ
• 弾性限度 (だんせいげんど): Giới hạn đàn hồi
• 上降伏点 (じょうこうふくてん): Điểm chảy trên
• 破壊点 (はかいてん): Điểm phá hoại',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R5-1/q12.png'
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 12);

-- No.13
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 13, '専門土木',
  '<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>溶<rt>よう</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>合<rt>ごう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về liên kết hàn thép dưới đây, mô tả nào phù hợp?',
  '[{"ja": "<ruby>開<rt>かい</rt></ruby><ruby>先<rt>さき</rt></ruby><ruby>溶<rt>よう</rt></ruby><ruby>接<rt>せつ</rt></ruby>の<ruby>始<rt>し</rt></ruby><ruby>端<rt>たん</rt></ruby>と<ruby>終<rt>しゅう</rt></ruby><ruby>端<rt>たん</rt></ruby>は，<ruby>溶<rt>よう</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>欠<rt>けっ</rt></ruby><ruby>陥<rt>かん</rt></ruby>が<ruby>生<rt>しょう</rt></ruby>じやすいので，スカラップという<ruby>部<rt>ぶ</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>設<rt>もう</rt></ruby>ける。", "vi": "Đầu bắt đầu và đầu kết thúc của đường hàn vát mép dễ phát sinh khuyết tật hàn, nên bố trí chi tiết gọi là lỗ khoét (scallop)."}, {"ja": "<ruby>溶<rt>よう</rt></ruby><ruby>接<rt>せつ</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>にあたっては，<ruby>溶<rt>よう</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>近<rt>きん</rt></ruby><ruby>傍<rt>ぼう</rt></ruby>を<ruby>湿<rt>しつ</rt></ruby><ruby>潤<rt>じゅん</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>態<rt>たい</rt></ruby>にする。", "vi": "Khi thi công hàn, làm cho khu vực lân cận đường hàn ở trạng thái ẩm ướt."}, {"ja": "すみ<ruby>肉<rt>にく</rt></ruby><ruby>溶<rt>よう</rt></ruby><ruby>接<rt>せつ</rt></ruby>においては，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>裏<rt>うら</rt></ruby>はつりを<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Đối với hàn góc, về nguyên tắc phải đục/thổi gốc mặt sau (裏はつり)."}, {"ja": "エンドタブは，<ruby>溶<rt>よう</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>終<rt>しゅう</rt></ruby><ruby>了<rt>りょう</rt></ruby><ruby>後<rt>ご</rt></ruby>，ガス<ruby>切<rt>せつ</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>法<rt>ほう</rt></ruby>により<ruby>除<rt>じょ</rt></ruby><ruby>去<rt>きょ</rt></ruby>してその<ruby>跡<rt>あと</rt></ruby>をグラインダ<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げする。", "vi": "Sau khi hàn xong, tấm đệm đầu đường hàn (end tab) được cắt bỏ bằng khí, rồi mài nhẵn vết cắt bằng máy mài."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả phù hợp.
(4) Đúng: end tab chỉ dùng tạm để đưa khuyết tật đầu/cuối đường hàn ra ngoài cấu kiện, hàn xong thì cắt bằng khí và mài phẳng.
(1) Sai: chi tiết đặt ở đầu và cuối đường hàn là end tab (エンドタブ). Scallop là lỗ khoét hình quạt để các đường hàn không giao nhau.
(2) Sai: khu vực hàn phải được làm KHÔ; hơi ẩm gây rỗ khí và nứt do hydro.
(3) Sai: 裏はつり áp dụng cho hàn vát mép ngấu hoàn toàn (hàn hai mặt), không áp dụng cho hàn góc.
Từ vựng:
• 溶接 (ようせつ): Hàn
• 開先溶接 (かいさきようせつ): Hàn vát mép (hàn rãnh)
• すみ肉溶接 (すみにくようせつ): Hàn góc
• 溶接欠陥 (ようせつけっかん): Khuyết tật hàn
• 裏はつり (うらはつり): Đục/thổi gốc mặt sau đường hàn',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 13);

-- No.14
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 14, '専門土木',
  'コンクリート<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>耐<rt>たい</rt></ruby><ruby>久<rt>きゅう</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>向<rt>こう</rt></ruby><ruby>上<rt>じょう</rt></ruby>させる<ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về biện pháp nâng cao độ bền lâu của kết cấu bê tông dưới đây, mô tả nào phù hợp?',
  '[{"ja": "<ruby>塩<rt>えん</rt></ruby><ruby>害<rt>がい</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>として，<ruby>水<rt>みず</rt></ruby>セメント<ruby>比<rt>ひ</rt></ruby>をできるだけ<ruby>大<rt>おお</rt></ruby>きくする。", "vi": "Để chống hư hại do muối, lấy tỷ lệ nước/xi măng càng lớn càng tốt."}, {"ja": "<ruby>塩<rt>えん</rt></ruby><ruby>害<rt>がい</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>として，<ruby>膨<rt>ぼう</rt></ruby><ruby>張<rt>ちょう</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いる。", "vi": "Để chống hư hại do muối, sử dụng phụ gia trương nở."}, {"ja": "<ruby>凍<rt>とう</rt></ruby><ruby>害<rt>がい</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>として，<ruby>吸<rt>きゅう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>率<rt>りつ</rt></ruby>の<ruby>大<rt>おお</rt></ruby>きい<ruby>骨<rt>こつ</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Để chống hư hại do đóng băng, sử dụng cốt liệu có tỷ lệ hút nước lớn."}, {"ja": "<ruby>凍<rt>とう</rt></ruby><ruby>害<rt>がい</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>として，AE <ruby>減<rt>げん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>剤<rt>ざい</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いる。", "vi": "Để chống hư hại do đóng băng, sử dụng phụ gia giảm nước cuốn khí (AE)."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả phù hợp.
(4) Đúng: phụ gia AE giảm nước tạo các bọt khí nhỏ phân bố đều, giảm áp lực trương nở khi nước đóng băng, đồng thời giảm được lượng nước.
(1) Sai: chống muối phải lấy tỷ lệ nước/xi măng càng NHỎ càng tốt để bê tông đặc chắc, ion clorua khó thấm.
(2) Sai: phụ gia trương nở dùng để giảm nứt do co ngót, không phải biện pháp chính chống muối (thường dùng xi măng xỉ lò cao, tăng lớp bê tông bảo vệ).
(3) Sai: phải dùng cốt liệu có tỷ lệ hút nước NHỎ; cốt liệu hút nước nhiều dễ bị phá hoại khi đóng băng.
Từ vựng:
• 耐久性 (たいきゅうせい): Độ bền lâu
• 塩害 (えんがい): Hư hại do muối
• 凍害 (とうがい): Hư hại do đóng băng
• 吸水率 (きゅうすいりつ): Tỷ lệ hút nước
• AE減水剤 (エーイーげんすいざい): Phụ gia giảm nước cuốn khí',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 14);

-- No.15
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 15, '専門土木',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công đê sông dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>腹<rt>はら</rt></ruby><ruby>付<rt>づ</rt></ruby>け<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>では，<ruby>旧<rt>きゅう</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>との<ruby>接<rt>せつ</rt></ruby><ruby>合<rt>ごう</rt></ruby>を<ruby>高<rt>たか</rt></ruby>めるため<ruby>階<rt>かい</rt></ruby><ruby>段<rt>だん</rt></ruby><ruby>状<rt>じょう</rt></ruby>に<ruby>段<rt>だん</rt></ruby><ruby>切<rt>ぎ</rt></ruby>りを<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Khi đắp áp trúc (mở rộng thân đê), đánh cấp theo bậc thang để tăng liên kết với đê cũ."}, {"ja": "<ruby>引<rt>ひき</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>った<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>の<ruby>旧<rt>きゅう</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>は，<ruby>新<rt>しん</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>完<rt>かん</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>後<rt>ご</rt></ruby>，ただちに<ruby>撤<rt>てっ</rt></ruby><ruby>去<rt>きょ</rt></ruby>する。", "vi": "Khi thi công dời đê lùi vào trong, đê cũ được dỡ bỏ ngay sau khi đê mới hoàn thành."}, {"ja": "<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>腹<rt>はら</rt></ruby><ruby>付<rt>づ</rt></ruby>け<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>では，<ruby>旧<rt>きゅう</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>裏<rt>うら</rt></ruby><ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>に<ruby>腹<rt>はら</rt></ruby><ruby>付<rt>づ</rt></ruby>けを<ruby>行<rt>おこな</rt></ruby>うのが<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>である。", "vi": "Khi đắp áp trúc, thông thường đắp áp trúc ở mái phía đồng (mái sau) của đê cũ."}, {"ja": "<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>は，<ruby>堤<rt>てい</rt></ruby><ruby>体<rt>たい</rt></ruby>への<ruby>雨<rt>う</rt></ruby><ruby>水<rt>すい</rt></ruby>の<ruby>滞<rt>たい</rt></ruby><ruby>水<rt>すい</rt></ruby>や<ruby>浸<rt>しん</rt></ruby><ruby>透<rt>とう</rt></ruby>が<ruby>生<rt>しょう</rt></ruby>じないよう<ruby>堤<rt>てい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>横<rt>おう</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>向<rt>こう</rt></ruby>に<ruby>勾<rt>こう</rt></ruby><ruby>配<rt>ばい</rt></ruby>を<ruby>設<rt>もう</rt></ruby>ける。", "vi": "Trong khi đắp, tạo độ dốc theo phương ngang thân đê để nước mưa không đọng và thấm vào thân đê."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: đê mới đắp cần thời gian để lún, ổn định và cỏ mái phát triển, nên KHÔNG dỡ đê cũ ngay; thường giữ lại một thời gian (khoảng 3 năm).
(1) Đúng: đánh cấp giúp đất mới bám chắc vào đê cũ, tránh trượt tại mặt tiếp giáp.
(3) Đúng: áp trúc thường làm ở phía đồng (裏法面) để không thu hẹp mặt cắt thoát lũ.
(4) Đúng: tạo dốc ngang giúp thoát nước mưa nhanh trong khi thi công.
Từ vựng:
• 腹付け (はらづけ): Đắp áp trúc, mở rộng thân đê
• 段切り (だんぎり): Đánh cấp
• 引堤 (ひきてい): Dời đê lùi vào trong
• 裏法面 (うらのりめん): Mái đê phía đồng
• 勾配 (こうばい): Độ dốc',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 15);

-- No.16
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 16, '専門土木',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về thi công kè bờ sông dưới đây, mô tả nào phù hợp?',
  '[{"ja": "<ruby>根<rt>ね</rt></ruby><ruby>固<rt>がため</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>水<rt>すい</rt></ruby><ruby>衝<rt>しょう</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>等<rt>など</rt></ruby>で<ruby>河<rt>か</rt></ruby><ruby>床<rt>しょう</rt></ruby><ruby>洗<rt>せん</rt></ruby><ruby>掘<rt>くつ</rt></ruby>を<ruby>防<rt>ふせ</rt></ruby>ぎ，<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>等<rt>など</rt></ruby>を<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>するために<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する。", "vi": "Công trình gia cố chân (根固工) được thi công ở những nơi như đoạn bị dòng chảy xô mạnh, để ngăn xói lòng sông và bảo vệ móng kè."}, {"ja": "<ruby>高<rt>こう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>は，<ruby>単<rt>たん</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>において<ruby>高<rt>こう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>時<rt>じ</rt></ruby>に<ruby>表<rt>おもて</rt></ruby><ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>を<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>するために<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する。", "vi": "Kè bãi cao (高水護岸) được thi công ở sông mặt cắt đơn để bảo vệ mái đê phía sông khi có lũ."}, {"ja": "<ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>天<rt>てん</rt></ruby><ruby>端<rt>ば</rt></ruby>の<ruby>高<rt>たか</rt></ruby>さは，<ruby>洗<rt>せん</rt></ruby><ruby>掘<rt>くつ</rt></ruby>に<ruby>対<rt>たい</rt></ruby>する<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>のため<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby><ruby>河<rt>か</rt></ruby><ruby>床<rt>しょう</rt></ruby><ruby>高<rt>だか</rt></ruby>より<ruby>高<rt>たか</rt></ruby>く<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する。", "vi": "Cao độ đỉnh móng kè được thi công cao hơn cao độ lòng sông kế hoạch để bảo vệ chống xói."}, {"ja": "<ruby>法<rt>のり</rt></ruby><ruby>覆<rt>おおい</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>法<rt>のり</rt></ruby><ruby>勾<rt>こう</rt></ruby><ruby>配<rt>ばい</rt></ruby>が<ruby>緩<rt>ゆる</rt></ruby>く<ruby>流<rt>りゅう</rt></ruby><ruby>速<rt>そく</rt></ruby>が<ruby>小<rt>ちい</rt></ruby>さな<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>では，<ruby>間<rt>けん</rt></ruby><ruby>知<rt>ち</rt></ruby>ブロックで<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する。", "vi": "Lớp phủ mái (法覆工), ở nơi mái đê thoải và lưu tốc nhỏ, được thi công bằng khối xây Kenchi (間知ブロック)."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả phù hợp.
(1) Đúng: 根固工 đặt trước móng kè, chống xói lòng sông ở đoạn nước xô, giữ ổn định cho móng và mái kè.
(2) Sai: kè bãi cao dùng cho sông mặt cắt KÉP (複断面), bảo vệ mái đê phía trên bãi sông khi lũ. Ở sông mặt cắt đơn thì gọi là kè đê (堤防護岸).
(3) Sai: đỉnh móng kè phải đặt THẤP hơn lòng sông kế hoạch (xét đến chiều sâu xói) để móng không bị moi rỗng.
(4) Sai: mái thoải, lưu tốc nhỏ thì dùng tấm phẳng/khối liên kết (平板ブロック); 間知ブロック dùng cho mái dốc, lưu tốc lớn.
Từ vựng:
• 護岸 (ごがん): Kè bờ
• 根固工 (ねがためこう): Công trình gia cố chân kè
• 洗掘 (せんくつ): Xói lở
• 天端 (てんば): Đỉnh (mặt trên cùng)
• 法覆工 (のりおおいこう): Lớp phủ bảo vệ mái',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 16);

-- No.17
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 17, '専門土木',
  '<ruby>砂<rt>さ</rt></ruby><ruby>防<rt>ぼう</rt></ruby>えん<ruby>堤<rt>てい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về đập chắn bùn cát (砂防えん堤) dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>袖<rt>そで</rt></ruby>は，<ruby>洪<rt>こう</rt></ruby><ruby>水<rt>ずい</rt></ruby>を<ruby>越<rt>えつ</rt></ruby><ruby>流<rt>りゅう</rt></ruby>させないようにし，<ruby>土<rt>ど</rt></ruby><ruby>石<rt>せき</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>流<rt>りゅう</rt></ruby><ruby>下<rt>か</rt></ruby>による<ruby>衝<rt>しょう</rt></ruby><ruby>撃<rt>げき</rt></ruby>に<ruby>対<rt>たい</rt></ruby>して<ruby>強<rt>きょう</rt></ruby><ruby>固<rt>こ</rt></ruby>な<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>とする。", "vi": "Cánh đập (袖) không để lũ tràn qua và có kết cấu vững chắc chống lại va đập của đất đá trôi xuống."}, {"ja": "<ruby>堤<rt>てい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>の<ruby>根<rt>ね</rt></ruby><ruby>入<rt>い</rt></ruby>れは，<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>が<ruby>岩<rt>がん</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は0.5 m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>行<rt>おこな</rt></ruby>うのが<ruby>通<rt>つう</rt></ruby><ruby>常<rt>じょう</rt></ruby>である。", "vi": "Độ chôn sâu móng thân đập thông thường là từ 0,5 m trở lên khi nền móng là đá gốc."}, {"ja": "<ruby>前<rt>ぜん</rt></ruby><ruby>庭<rt>てい</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>本<rt>ほん</rt></ruby>えん<ruby>堤<rt>てい</rt></ruby>を<ruby>越<rt>えつ</rt></ruby><ruby>流<rt>りゅう</rt></ruby>した<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby>による<ruby>前<rt>ぜん</rt></ruby><ruby>庭<rt>てい</rt></ruby><ruby>部<rt>ぶ</rt></ruby>の<ruby>洗<rt>せん</rt></ruby><ruby>掘<rt>くつ</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するための<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>である。", "vi": "Công trình bảo vệ sân tiêu năng là kết cấu ngăn xói khu vực hạ lưu do nước tràn qua đập chính đổ xuống."}, {"ja": "<ruby>本<rt>ほん</rt></ruby>えん<ruby>堤<rt>てい</rt></ruby>の<ruby>堤<rt>てい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>流<rt>りゅう</rt></ruby>の<ruby>法<rt>のり</rt></ruby><ruby>勾<rt>こう</rt></ruby><ruby>配<rt>ばい</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に1：0.2 <ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby>としている。", "vi": "Độ dốc mái hạ lưu của thân đập chính thông thường vào khoảng 1:0,2."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: nền đá thì độ chôn móng thường từ 1 m trở lên; nền cát sỏi thường từ 2 m trở lên.
(1) Đúng: cánh đập thiết kế để nước lũ không tràn qua, chịu được va đập của đá, gỗ trôi.
(3) Đúng: 前庭保護工 (đập phụ, sân tiêu năng…) chống xói chân đập do nước đổ xuống.
(4) Đúng: mái hạ lưu làm dốc, khoảng 1:0,2, để đất đá rơi qua không va vào mái đập.
Từ vựng:
• 砂防えん堤 (さぼうえんてい): Đập chắn bùn cát
• 袖 (そで): Cánh đập
• 根入れ (ねいれ): Độ chôn sâu móng
• 前庭保護工 (ぜんていほごこう): Công trình bảo vệ sân hạ lưu
• 岩盤 (がんばん): Nền đá gốc',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 17);

-- No.18
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 18, '専門土木',
  '<ruby>地<rt>じ</rt></ruby>すべり<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về công trình phòng chống trượt đất dưới đây, mô tả nào phù hợp?',
  '[{"ja": "<ruby>杭<rt>くい</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>地<rt>じ</rt></ruby>すべり<ruby>運<rt>うん</rt></ruby><ruby>動<rt>どう</rt></ruby>ブロックの<ruby>頭<rt>とう</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>斜<rt>しゃ</rt></ruby><ruby>面<rt>めん</rt></ruby>に<ruby>杭<rt>くい</rt></ruby>をそう<ruby>入<rt>にゅう</rt></ruby>し，<ruby>斜<rt>しゃ</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>を<ruby>高<rt>たか</rt></ruby>める<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Công trình cọc về nguyên tắc là phương pháp đóng cọc vào mái dốc phần đầu khối trượt để tăng độ ổn định mái dốc."}, {"ja": "<ruby>集<rt>しゅう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>井<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>井<rt>い</rt></ruby><ruby>筒<rt>づつ</rt></ruby>を<ruby>設<rt>もう</rt></ruby>けて<ruby>集<rt>しゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>ボーリング<ruby>等<rt>など</rt></ruby>で<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby>を<ruby>集<rt>しゅう</rt></ruby><ruby>水<rt>すい</rt></ruby>し，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>としてポンプにより<ruby>排<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Giếng thu nước là phương pháp làm giếng, thu nước ngầm bằng khoan thu nước v.v., và về nguyên tắc tiêu nước bằng máy bơm."}, {"ja": "<ruby>横<rt>よこ</rt></ruby>ボーリング<ruby>工<rt>こう</rt></ruby>は，<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>をもとに，<ruby>帯<rt>たい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>層<rt>そう</rt></ruby>に<ruby>向<rt>む</rt></ruby>けてボーリングを<ruby>行<rt>おこな</rt></ruby>い，<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby>を<ruby>排<rt>はい</rt></ruby><ruby>除<rt>じょ</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Khoan thoát nước ngang là phương pháp dựa trên kết quả khảo sát nước ngầm, khoan hướng vào tầng chứa nước để tiêu thoát nước ngầm."}, {"ja": "<ruby>排<rt>はい</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>土<rt>ど</rt></ruby><ruby>塊<rt>かい</rt></ruby>の<ruby>滑<rt>かつ</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>力<rt>りょく</rt></ruby>を<ruby>減<rt>げん</rt></ruby><ruby>少<rt>しょう</rt></ruby>させることを<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>に，<ruby>地<rt>じ</rt></ruby>すべり<ruby>脚<rt>きゃく</rt></ruby><ruby>部<rt>ぶ</rt></ruby>の<ruby>不<rt>ふ</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>な<ruby>土<rt>ど</rt></ruby><ruby>塊<rt>かい</rt></ruby>を<ruby>排<rt>はい</rt></ruby><ruby>除<rt>じょ</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Công trình đào bỏ đất là phương pháp loại bỏ khối đất không ổn định ở phần chân khối trượt nhằm giảm lực gây trượt."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả phù hợp.
(3) Đúng: khoan ngang cắm vào tầng chứa nước để hạ mực nước ngầm, làm giảm áp lực nước lỗ rỗng.
(1) Sai: cọc thường đặt ở phần giữa đến phần dưới khối trượt, nơi mặt trượt cho sức kháng tốt, không phải ở phần đầu.
(2) Sai: nước trong giếng thu về nguyên tắc được tiêu TỰ CHẢY bằng lỗ khoan thoát nước, không dùng bơm.
(4) Sai: đào bỏ đất làm ở phần ĐẦU khối trượt để giảm lực gây trượt; phần chân thì phải đắp ép (押え盛土).
Từ vựng:
• 地すべり (じすべり): Trượt đất
• 杭工 (くいこう): Công trình cọc
• 集水井工 (しゅうすいせいこう): Giếng thu nước
• 帯水層 (たいすいそう): Tầng chứa nước
• 排土工 (はいどこう): Công trình đào bỏ đất',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 18);

-- No.19
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 19, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>における<ruby>上<rt>じょう</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công lớp móng trên của mặt đường bê tông nhựa dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>粒<rt>りゅう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>調<rt>ちょう</rt></ruby><ruby>整<rt>せい</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>は，1<ruby>層<rt>そう</rt></ruby>の<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あが</rt></ruby>り<ruby>厚<rt>あつ</rt></ruby>が15 cm <ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>を<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby>とする。", "vi": "Móng cấp phối điều chỉnh thành phần hạt lấy chiều dày hoàn thiện một lớp từ 15 cm trở xuống làm tiêu chuẩn."}, {"ja": "<ruby>加<rt>か</rt></ruby><ruby>熱<rt>ねつ</rt></ruby>アスファルト<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>しは，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>にモータグレーダで<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Vật liệu móng gia cố nhựa nóng thường được rải bằng máy san (motor grader)."}, {"ja": "セメント<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>は，1<ruby>層<rt>そう</rt></ruby>の<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あが</rt></ruby>り<ruby>厚<rt>あつ</rt></ruby>が10〜20 cmを<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby>とする。", "vi": "Móng gia cố xi măng lấy chiều dày hoàn thiện một lớp 10～20 cm làm tiêu chuẩn."}, {"ja": "<ruby>石<rt>せっ</rt></ruby><ruby>灰<rt>かい</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めは，<ruby>最<rt>さい</rt></ruby><ruby>適<rt>てき</rt></ruby><ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>よりやや<ruby>湿<rt>しつ</rt></ruby><ruby>潤<rt>じゅん</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>態<rt>たい</rt></ruby>で<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Đầm nén vật liệu móng gia cố vôi được thực hiện ở trạng thái hơi ẩm hơn độ ẩm tối ưu."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: vật liệu gia cố nhựa nóng thường được rải bằng máy rải bê tông nhựa (アスファルトフィニッシャ), không phải máy san.
(1) Đúng: móng cấp phối điều chỉnh thành phần hạt, mỗi lớp hoàn thiện ≤ 15 cm (dùng lu rung có thể tối đa 20 cm).
(3) Đúng: móng gia cố xi măng, mỗi lớp hoàn thiện 10～20 cm.
(4) Đúng: gia cố vôi nên đầm ở trạng thái hơi ẩm hơn độ ẩm tối ưu.
Từ vựng:
• 上層路盤 (じょうそうろばん): Lớp móng trên
• 粒度調整 (りゅうどちょうせい): Điều chỉnh thành phần hạt
• 敷均し (しきならし): Rải, san phẳng
• 石灰安定処理 (せっかいあんていしょり): Gia cố bằng vôi
• 最適含水比 (さいてきがんすいひ): Độ ẩm tối ưu',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 19);

-- No.20
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 20, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>におけるアスファルト<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công hỗn hợp bê tông nhựa trên đường dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>気<rt>き</rt></ruby><ruby>温<rt>おん</rt></ruby>が5℃<ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>では，<ruby>所<rt>しょ</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>度<rt>ど</rt></ruby>が<ruby>得<rt>え</rt></ruby>られることを<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>したうえで<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する。", "vi": "Khi thi công lúc nhiệt độ không khí từ 5℃ trở xuống, phải xác nhận đạt được độ chặt đầm nén quy định rồi mới thi công."}, {"ja": "<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>し<ruby>時<rt>じ</rt></ruby>の<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に110℃を<ruby>下<rt>した</rt></ruby><ruby>回<rt>まわ</rt></ruby>らないようにする。", "vi": "Nhiệt độ hỗn hợp khi rải thông thường không được thấp hơn 110℃."}, {"ja": "<ruby>初<rt>しょ</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に90〜100℃である。", "vi": "Nhiệt độ lu sơ bộ thông thường là 90～100℃."}, {"ja": "<ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>終<rt>しゅう</rt></ruby><ruby>了<rt>りょう</rt></ruby><ruby>後<rt>ご</rt></ruby>の<ruby>交<rt>こう</rt></ruby><ruby>通<rt>つう</rt></ruby><ruby>開<rt>かい</rt></ruby><ruby>放<rt>ほう</rt></ruby>は，<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>表<rt>ひょう</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby>が<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に50℃<ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>になってから<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Việc thông xe sau khi lu xong thông thường được thực hiện sau khi nhiệt độ bề mặt đường xuống 50℃ trở xuống."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả KHÔNG phù hợp.
(3) Sai: nhiệt độ lu sơ bộ (初転圧) thông thường là 110～140℃. 70～90℃ là nhiệt độ kết thúc lu lần 2.
(1) Đúng: trời lạnh ≤ 5℃ hỗn hợp nguội nhanh, phải xác nhận đạt độ chặt quy định mới thi công.
(2) Đúng: nhiệt độ rải thường không dưới 110℃.
(4) Đúng: thông xe khi bề mặt ≤ 50℃ để tránh hằn lún vệt bánh ban đầu.
Từ vựng:
• 混合物 (こんごうぶつ): Hỗn hợp
• 初転圧 (しょてんあつ): Lu sơ bộ
• 締固め度 (しめかためど): Độ chặt đầm nén
• 下回る (したまわる): Thấp hơn
• 交通開放 (こうつうかいほう): Thông xe',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 20);

-- No.21
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 21, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>における<ruby>破<rt>は</rt></ruby><ruby>損<rt>そん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về hư hỏng mặt đường bê tông nhựa dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>沈<rt>ちん</rt></ruby><ruby>下<rt>か</rt></ruby>わだち<ruby>掘<rt>ぼ</rt></ruby>れは，<ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>・<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>沈<rt>ちん</rt></ruby><ruby>下<rt>か</rt></ruby>により<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby>する。", "vi": "Hằn vệt bánh do lún phát sinh do nền đường và lớp móng bị lún."}, {"ja": "<ruby>線<rt>せん</rt></ruby><ruby>状<rt>じょう</rt></ruby>ひび<ruby>割<rt>わ</rt></ruby>れは，<ruby>縦<rt>たて</rt></ruby>・<ruby>横<rt>よこ</rt></ruby>に<ruby>長<rt>なが</rt></ruby>く<ruby>生<rt>しょう</rt></ruby>じるひび<ruby>割<rt>わ</rt></ruby>れで，<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>継<rt>つぎ</rt></ruby><ruby>目<rt>め</rt></ruby>に<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby>する。", "vi": "Nứt dạng đường thẳng là vết nứt kéo dài theo phương dọc hoặc ngang, phát sinh tại mối nối mặt đường."}, {"ja": "<ruby>亀<rt>きっ</rt></ruby><ruby>甲<rt>こう</rt></ruby><ruby>状<rt>じょう</rt></ruby>ひび<ruby>割<rt>わ</rt></ruby>れは，<ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>・<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>支<rt>し</rt></ruby><ruby>持<rt>じ</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>低<rt>てい</rt></ruby><ruby>下<rt>か</rt></ruby>により<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby>する。", "vi": "Nứt dạng mai rùa phát sinh do sức chịu tải của nền đường và lớp móng bị giảm."}, {"ja": "<ruby>流<rt>りゅう</rt></ruby><ruby>動<rt>どう</rt></ruby>わだち<ruby>掘<rt>ぼ</rt></ruby>れは，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>の<ruby>延<rt>えん</rt></ruby><ruby>長<rt>ちょう</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>向<rt>こう</rt></ruby>の<ruby>凹<rt>おう</rt></ruby><ruby>凸<rt>とつ</rt></ruby>で，<ruby>比<rt>ひ</rt></ruby><ruby>較<rt>かく</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>長<rt>なが</rt></ruby>い<ruby>波<rt>は</rt></ruby><ruby>長<rt>ちょう</rt></ruby>で<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby>する。", "vi": "Hằn vệt bánh do chảy dẻo là sự lồi lõm theo phương dọc tuyến đường, phát sinh với bước sóng tương đối dài."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: hằn vệt bánh do chảy dẻo là lún lõm theo phương NGANG đường, tại vị trí bánh xe chạy, do hỗn hợp nhựa chảy dẻo khi nhiệt độ cao. Lồi lõm bước sóng dài theo phương dọc là mất bằng phẳng dọc (縦断方向の凹凸).
(1) Đúng: nền và móng lún làm vệt bánh xe bị lún xuống.
(2) Đúng: nứt đường thẳng chạy dọc hoặc ngang, hay gặp ở mối nối thi công.
(3) Đúng: nứt mai rùa cho thấy sức chịu tải nền, móng suy giảm (hoặc mặt đường mỏi).
Từ vựng:
• 破損 (はそん): Hư hỏng
• わだち掘れ (わだちぼれ): Hằn lún vệt bánh xe
• ひび割れ (ひびわれ): Vết nứt
• 亀甲状 (きっこうじょう): Dạng mai rùa
• 支持力 (しじりょく): Sức chịu tải',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 21);

-- No.22
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 22, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のコンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về mặt đường bê tông xi măng dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>コンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>は，<ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>によって<ruby>膨<rt>ぼう</rt></ruby><ruby>張<rt>ちょう</rt></ruby>・<ruby>収<rt>しゅう</rt></ruby><ruby>縮<rt>しゅく</rt></ruby>するので<ruby>目<rt>め</rt></ruby><ruby>地<rt>じ</rt></ruby>が<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>である。", "vi": "Mặt đường bê tông thông thường giãn nở và co ngót theo thay đổi nhiệt độ nên cần có khe nối."}, {"ja": "コンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>は，<ruby>主<rt>しゅ</rt></ruby>としてコンクリートの<ruby>引<rt>ひっ</rt></ruby><ruby>張<rt>ぱり</rt></ruby><ruby>抵<rt>てい</rt></ruby><ruby>抗<rt>こう</rt></ruby>で<ruby>交<rt>こう</rt></ruby><ruby>通<rt>つう</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>を<ruby>支<rt>ささ</rt></ruby>える。", "vi": "Mặt đường bê tông chịu tải trọng giao thông chủ yếu bằng sức kháng kéo của bê tông."}, {"ja": "<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>コンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>は，<ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>が<ruby>長<rt>なが</rt></ruby>く<ruby>部<rt>ぶ</rt></ruby><ruby>分<rt>ぶん</rt></ruby><ruby>的<rt>てき</rt></ruby>な<ruby>補<rt>ほ</rt></ruby><ruby>修<rt>しゅう</rt></ruby>が<ruby>困<rt>こん</rt></ruby><ruby>難<rt>なん</rt></ruby>である。", "vi": "Mặt đường bê tông thông thường có thời gian bảo dưỡng dài và khó sửa chữa cục bộ."}, {"ja": "コンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>は，アスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>に<ruby>比<rt>くら</rt></ruby>べて<ruby>耐<rt>たい</rt></ruby><ruby>久<rt>きゅう</rt></ruby><ruby>性<rt>せい</rt></ruby>に<ruby>富<rt>と</rt></ruby>む。", "vi": "Mặt đường bê tông bền lâu hơn so với mặt đường bê tông nhựa."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: tấm bê tông chịu tải trọng giao thông chủ yếu bằng sức kháng UỐN (曲げ抵抗) của tấm; vì vậy còn gọi là mặt đường cứng (剛性舗装).
(1) Đúng: cần khe co giãn để hạn chế nứt do nhiệt.
(3) Đúng: phải chờ bê tông đủ cường độ, và đã cứng thì khó đục sửa từng chỗ.
(4) Đúng: tuổi thọ cao hơn mặt đường nhựa, ít bị hằn vệt bánh.
Từ vựng:
• 舗装 (ほそう): Mặt đường, lớp phủ
• 目地 (めじ): Khe nối
• 曲げ抵抗 (まげていこう): Sức kháng uốn
• 養生期間 (ようじょうきかん): Thời gian bảo dưỡng
• 耐久性 (たいきゅうせい): Độ bền lâu',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 22);

-- No.23
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 23, '専門土木',
  'ダムの<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công đập dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>転<rt>てん</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>工<rt>こう</rt></ruby>は，ダム<ruby>本<rt>ほん</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>実<rt>じつ</rt></ruby>にまた<ruby>容<rt>よう</rt></ruby><ruby>易<rt>い</rt></ruby>に<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>するため，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>の<ruby>流<rt>なが</rt></ruby>れを<ruby>迂<rt>う</rt></ruby><ruby>回<rt>かい</rt></ruby>させるものである。", "vi": "Công trình dẫn dòng là công trình chuyển hướng dòng sông trong thời gian thi công, để thi công thân đập chắc chắn và dễ dàng."}, {"ja": "ダム<ruby>本<rt>ほん</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>の<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>は，<ruby>大<rt>たい</rt></ruby><ruby>量<rt>りょう</rt></ruby><ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>に<ruby>対<rt>たい</rt></ruby><ruby>応<rt>おう</rt></ruby>できる<ruby>爆<rt>ばく</rt></ruby><ruby>破<rt>は</rt></ruby><ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>によるブレーカ<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>が<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Đào móng thân đập thường dùng phương pháp búa phá (breaker) bằng nổ mìn, đáp ứng được khối lượng đào lớn."}, {"ja": "<ruby>重<rt>じゅう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>式<rt>しき</rt></ruby>コンクリートダムの<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby>は，コンソリデーショングラウチングとカーテングラウチングの<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>が<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>である。", "vi": "Xử lý nền đập bê tông trọng lực thông thường thi công khoan phụt gia cố (consolidation) và khoan phụt màn chống thấm (curtain)."}, {"ja": "RCD <ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>にコンクリートをダンプトラックで<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby>し，ブルドーザで<ruby>敷<rt>し</rt></ruby>き<ruby>均<rt>なら</rt></ruby>し，<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>ローラ<ruby>等<rt>など</rt></ruby>で<ruby>締<rt>し</rt></ruby>め<ruby>固<rt>かた</rt></ruby>める。", "vi": "Phương pháp RCD thông thường vận chuyển bê tông bằng xe ben, san rải bằng máy ủi, đầm chặt bằng lu rung v.v."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: đào móng khối lượng lớn thường dùng nổ mìn đào theo bậc (ベンチカット工法). Breaker là phương pháp phá cơ giới, không phải nổ mìn và không hợp đào khối lượng lớn.
(1) Đúng: dẫn dòng (転流工) giữ khu vực thi công khô ráo.
(3) Đúng: consolidation grouting cải thiện nền nông, curtain grouting tạo màn ngăn thấm.
(4) Đúng: RCD dùng bê tông siêu cứng, chở bằng xe ben, rải bằng máy ủi, đầm bằng lu rung.
Từ vựng:
• 転流工 (てんりゅうこう): Công trình dẫn dòng
• 迂回 (うかい): Đi vòng, chuyển hướng
• 掘削 (くっさく): Đào
• 爆破掘削 (ばくはくっさく): Đào bằng nổ mìn
• 基礎処理 (きそしょり): Xử lý nền móng',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 23);

-- No.24
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 24, '専門土木',
  'トンネルの<ruby>山<rt>さん</rt></ruby><ruby>岳<rt>がく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>における<ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về kết cấu chống đỡ (支保工) trong thi công hầm theo phương pháp đào hầm núi (NATM) dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "ロックボルトは，<ruby>緩<rt>ゆる</rt></ruby>んだ<ruby>岩<rt>がん</rt></ruby><ruby>盤<rt>ばん</rt></ruby>を<ruby>緩<rt>ゆる</rt></ruby>んでいない<ruby>地<rt>じ</rt></ruby><ruby>山<rt>やま</rt></ruby>に<ruby>固<rt>こ</rt></ruby><ruby>定<rt>てい</rt></ruby>し<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>する<ruby>等<rt>など</rt></ruby>の<ruby>効<rt>こう</rt></ruby><ruby>果<rt>か</rt></ruby>がある。", "vi": "Neo đá (rock bolt) có tác dụng như cố định khối đá bị long rời vào địa tầng ổn định để ngăn rơi."}, {"ja": "<ruby>吹<rt>ふき</rt></ruby><ruby>付<rt>つ</rt></ruby>けコンクリートは，<ruby>地<rt>じ</rt></ruby><ruby>山<rt>やま</rt></ruby>の<ruby>凹<rt>おう</rt></ruby><ruby>凸<rt>とつ</rt></ruby>をなくすように<ruby>吹<rt>ふ</rt></ruby>き<ruby>付<rt>つ</rt></ruby>ける。", "vi": "Bê tông phun được phun sao cho làm mất độ lồi lõm của vách đào."}, {"ja": "<ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>岩<rt>がん</rt></ruby><ruby>石<rt>せき</rt></ruby>や<ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>の<ruby>崩<rt>ほう</rt></ruby><ruby>壊<rt>かい</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>し，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>するために<ruby>設<rt>もう</rt></ruby>ける。", "vi": "Kết cấu chống đỡ được bố trí để ngăn đá, đất sụp đổ, bảo đảm an toàn thi công."}, {"ja": "<ruby>鋼<rt>こう</rt></ruby>アーチ<ruby>式<rt>しき</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>一<rt>いち</rt></ruby><ruby>次<rt>じ</rt></ruby><ruby>吹<rt>ふき</rt></ruby><ruby>付<rt>つ</rt></ruby>けコンクリート<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>前<rt>まえ</rt></ruby>に<ruby>建<rt>た</rt></ruby>て<ruby>込<rt>こ</rt></ruby>む。", "vi": "Vì chống thép dạng vòm được dựng trước khi thi công lớp bê tông phun lần đầu."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: vì chống thép được dựng SAU khi phun lớp bê tông đầu tiên (一次吹付け), rồi phun tiếp để liền khối.
(1) Đúng: neo đá “treo” khối đá rời vào phần địa tầng còn nguyên vẹn.
(2) Đúng: phun bê tông làm phẳng mặt đào để tránh tập trung ứng suất và thuận lợi cho lớp chống thấm.
(3) Đúng: đây là mục đích cơ bản của kết cấu chống đỡ.
Từ vựng:
• 支保工 (しほこう): Kết cấu chống đỡ
• 地山 (じやま): Địa tầng tự nhiên
• 吹付けコンクリート (ふきつけコンクリート): Bê tông phun
• 凹凸 (おうとつ): Lồi lõm
• 建て込む (たてこむ): Lắp dựng vào vị trí',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 24);

-- No.25
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 25, '専門土木',
  '<ruby>海<rt>かい</rt></ruby><ruby>岸<rt>がん</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>異<rt>い</rt></ruby><ruby>形<rt>けい</rt></ruby>コンクリートブロックによる<ruby>消<rt>しょう</rt></ruby><ruby>波<rt>は</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về công trình tiêu sóng bằng khối bê tông dị hình của đê biển dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>異<rt>い</rt></ruby><ruby>形<rt>けい</rt></ruby>コンクリートブロックは，ブロックとブロックの<ruby>間<rt>あいだ</rt></ruby>を<ruby>波<rt>なみ</rt></ruby>が<ruby>通<rt>つう</rt></ruby><ruby>過<rt>か</rt></ruby>することにより，<ruby>波<rt>なみ</rt></ruby>のエネルギーを<ruby>減<rt>げん</rt></ruby><ruby>少<rt>しょう</rt></ruby>させる。", "vi": "Khối bê tông dị hình làm giảm năng lượng sóng khi sóng đi qua khe giữa các khối."}, {"ja": "<ruby>異<rt>い</rt></ruby><ruby>形<rt>けい</rt></ruby>コンクリートブロックは，<ruby>海<rt>かい</rt></ruby><ruby>岸<rt>がん</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>消<rt>しょう</rt></ruby><ruby>波<rt>は</rt></ruby><ruby>工<rt>こう</rt></ruby>のほかに，<ruby>海<rt>かい</rt></ruby><ruby>岸<rt>がん</rt></ruby>の<ruby>侵<rt>しん</rt></ruby><ruby>食<rt>しょく</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>としても<ruby>多<rt>おお</rt></ruby>く<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Khối bê tông dị hình, ngoài việc làm công trình tiêu sóng cho đê biển, còn được dùng nhiều làm biện pháp chống xói lở bờ biển."}, {"ja": "<ruby>層<rt>そう</rt></ruby><ruby>積<rt>づ</rt></ruby>みは，<ruby>規<rt>き</rt></ruby><ruby>則<rt>そく</rt></ruby><ruby>正<rt>ただ</rt></ruby>しく<ruby>配<rt>はい</rt></ruby><ruby>列<rt>れつ</rt></ruby>する<ruby>積<rt>つ</rt></ruby>み<ruby>方<rt>かた</rt></ruby>で<ruby>整<rt>せい</rt></ruby><ruby>然<rt>ぜん</rt></ruby>と<ruby>並<rt>なら</rt></ruby>び，<ruby>外<rt>がい</rt></ruby><ruby>観<rt>かん</rt></ruby>が<ruby>美<rt>うつく</rt></ruby>しく，<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>良<rt>よ</rt></ruby>く，<ruby>捨<rt>すて</rt></ruby><ruby>石<rt>いし</rt></ruby><ruby>均<rt>なら</rt></ruby>し<ruby>面<rt>めん</rt></ruby>に<ruby>凹<rt>おう</rt></ruby><ruby>凸<rt>とつ</rt></ruby>があっても<ruby>支<rt>し</rt></ruby><ruby>障<rt>しょう</rt></ruby>なく<ruby>据<rt>す</rt></ruby>え<ruby>付<rt>つ</rt></ruby>けられる。", "vi": "Xếp theo lớp (層積み) là cách xếp đều đặn, ngay ngắn, đẹp mắt, ổn định tốt, và dù mặt đá đổ san phẳng có lồi lõm vẫn lắp đặt được không trở ngại."}, {"ja": "<ruby>乱<rt>らん</rt></ruby><ruby>積<rt>づ</rt></ruby>みは，<ruby>荒<rt>こう</rt></ruby><ruby>天<rt>てん</rt></ruby><ruby>時<rt>じ</rt></ruby>の<ruby>高<rt>たか</rt></ruby><ruby>波<rt>なみ</rt></ruby>を<ruby>受<rt>う</rt></ruby>けるたびに<ruby>沈<rt>ちん</rt></ruby><ruby>下<rt>か</rt></ruby>し，<ruby>徐<rt>じょ</rt></ruby><ruby>々<rt>じょ</rt></ruby>にブロックどうしのかみ<ruby>合<rt>あ</rt></ruby>わせが<ruby>良<rt>よ</rt></ruby>くなり<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>してくる。", "vi": "Xếp ngẫu nhiên (乱積み) lún dần mỗi khi chịu sóng lớn lúc bão, các khối dần cài vào nhau tốt hơn và ổn định."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả KHÔNG phù hợp.
(3) Sai: xếp theo lớp đòi hỏi mặt đá đổ phải san PHẲNG; mặt lồi lõm thì khó đặt khối đúng vị trí. Xếp ngẫu nhiên mới ít bị ảnh hưởng bởi độ gồ ghề.
(1) Đúng: sóng luồn qua các khe rỗng, bị tiêu hao năng lượng.
(2) Đúng: khối dị hình dùng cả cho đê chắn sóng xa bờ, mỏ hàn… để chống xói bờ biển.
(4) Đúng: xếp ngẫu nhiên ban đầu kém ổn định, sau các đợt sóng lún và cài chặt dần.
Từ vựng:
• 消波工 (しょうはこう): Công trình tiêu sóng
• 異形 (いけい): Dị hình
• 層積み (そうづみ): Xếp theo lớp
• 乱積み (らんづみ): Xếp ngẫu nhiên
• 捨石 (すていし): Đá đổ',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 25);

-- No.26
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 26, '専門土木',
  'グラブ<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về thi công nạo vét bằng gàu ngoạm dưới đây, mô tả nào phù hợp?',
  '[{"ja": "グラブ<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby><ruby>船<rt>せん</rt></ruby>は，<ruby>岸<rt>がん</rt></ruby><ruby>壁<rt>ぺき</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby><ruby>前<rt>ぜん</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby>や<ruby>狭<rt>せま</rt></ruby>い<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>での<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby>には<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>できない。", "vi": "Tàu nạo vét gàu ngoạm không dùng được để nạo vét trước mặt công trình như bến cảng hay ở nơi chật hẹp."}, {"ja": "<ruby>非<rt>ひ</rt></ruby><ruby>航<rt>こう</rt></ruby><ruby>式<rt>しき</rt></ruby>グラブ<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby><ruby>船<rt>せん</rt></ruby>の<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>的<rt>てき</rt></ruby>な<ruby>船<rt>せん</rt></ruby><ruby>団<rt>だん</rt></ruby>は，グラブ<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby><ruby>船<rt>せん</rt></ruby>と<ruby>土<rt>ど</rt></ruby><ruby>運<rt>うん</rt></ruby><ruby>船<rt>せん</rt></ruby>の2<ruby>隻<rt>せき</rt></ruby>で<ruby>構<rt>こう</rt></ruby><ruby>成<rt>せい</rt></ruby>される。", "vi": "Đội tàu tiêu chuẩn của tàu nạo vét gàu ngoạm không tự hành gồm 2 chiếc: tàu nạo vét gàu ngoạm và sà lan chở đất."}, {"ja": "<ruby>余<rt>よ</rt></ruby><ruby>掘<rt>ぼ</rt></ruby>りは，<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>した<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby>の<ruby>範<rt>はん</rt></ruby><ruby>囲<rt>い</rt></ruby>を<ruby>一<rt>いっ</rt></ruby><ruby>定<rt>てい</rt></ruby>した<ruby>水<rt>すい</rt></ruby><ruby>深<rt>しん</rt></ruby>に<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げるために<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>である。", "vi": "Đào dư (余掘り) là cần thiết để hoàn thiện phạm vi nạo vét theo kế hoạch đạt một độ sâu nước đồng đều."}, {"ja": "<ruby>浚<rt>しゅん</rt></ruby><ruby>渫<rt>せつ</rt></ruby><ruby>後<rt>ご</rt></ruby>の<ruby>出<rt>で</rt></ruby><ruby>来<rt>き</rt></ruby><ruby>形<rt>がた</rt></ruby><ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby><ruby>測<rt>そく</rt></ruby><ruby>量<rt>りょう</rt></ruby>には，<ruby>音<rt>おん</rt></ruby><ruby>響<rt>きょう</rt></ruby><ruby>測<rt>そく</rt></ruby><ruby>深<rt>しん</rt></ruby><ruby>機<rt>き</rt></ruby>は<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>できない。", "vi": "Khi đo đạc xác nhận hình dạng hoàn thành sau nạo vét, không dùng được máy đo sâu hồi âm."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả phù hợp.
(3) Đúng: đáy đào bằng gàu ngoạm không phẳng tuyệt đối, nên phải đào dư để toàn bộ phạm vi đạt độ sâu kế hoạch.
(1) Sai: tàu gàu ngoạm rất phù hợp nạo vét trước bến và nơi chật hẹp.
(2) Sai: đội tàu không tự hành còn cần tàu kéo (引船), tàu thả neo…, không chỉ 2 chiếc.
(4) Sai: đo đạc sau nạo vét thường dùng máy đo sâu hồi âm (音響測深機).
Từ vựng:
• 浚渫 (しゅんせつ): Nạo vét
• 非航式 (ひこうしき): Kiểu không tự hành
• 土運船 (どうんせん): Sà lan chở đất
• 余掘り (よぼり): Đào dư
• 音響測深機 (おんきょうそくしんき): Máy đo sâu hồi âm',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 26);

-- No.27
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 27, '専門土木',
  '<ruby>鉄<rt>てつ</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>における<ruby>道<rt>どう</rt></ruby><ruby>床<rt>しょう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>留<rt>りゅう</rt></ruby><ruby>意<rt>い</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về lưu ý khi thi công lớp đá ba lát và nền móng trong công trình đường sắt dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "バラスト<ruby>道<rt>どう</rt></ruby><ruby>床<rt>しょう</rt></ruby>は，<ruby>安<rt>あん</rt></ruby><ruby>価<rt>か</rt></ruby>で<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>・<ruby>保<rt>ほ</rt></ruby><ruby>守<rt>しゅ</rt></ruby>が<ruby>容<rt>よう</rt></ruby><ruby>易<rt>い</rt></ruby>であるが<ruby>定<rt>てい</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>的<rt>てき</rt></ruby>な<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby>の<ruby>修<rt>しゅう</rt></ruby><ruby>正<rt>せい</rt></ruby>・<ruby>修<rt>しゅう</rt></ruby><ruby>復<rt>ふく</rt></ruby>が<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>である。", "vi": "Đường ray trên đá ba lát rẻ, dễ thi công và bảo trì, nhưng cần định kỳ chỉnh sửa, phục hồi đường ray."}, {"ja": "バラスト<ruby>道<rt>どう</rt></ruby><ruby>床<rt>しょう</rt></ruby>は，<ruby>耐<rt>たい</rt></ruby><ruby>摩<rt>ま</rt></ruby><ruby>耗<rt>もう</rt></ruby><ruby>性<rt>せい</rt></ruby>に<ruby>優<rt>すぐ</rt></ruby>れ，<ruby>単<rt>たん</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>容<rt>よう</rt></ruby><ruby>積<rt>せき</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>量<rt>りょう</rt></ruby>やせん<ruby>断<rt>だん</rt></ruby><ruby>抵<rt>てい</rt></ruby><ruby>抗<rt>こう</rt></ruby><ruby>角<rt>かく</rt></ruby>が<ruby>小<rt>ちい</rt></ruby>さい<ruby>砕<rt>さい</rt></ruby><ruby>石<rt>せき</rt></ruby>を<ruby>選<rt>せん</rt></ruby><ruby>定<rt>てい</rt></ruby>する。", "vi": "Đá ba lát chọn loại đá dăm chịu mài mòn tốt, có khối lượng thể tích đơn vị và góc kháng cắt nhỏ."}, {"ja": "<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>は，<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby>を<ruby>支<rt>し</rt></ruby><ruby>持<rt>じ</rt></ruby>するもので，<ruby>十<rt>じゅう</rt></ruby><ruby>分<rt>ぶん</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>固<rt>こ</rt></ruby>で<ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>な<ruby>弾<rt>だん</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>有<rt>ゆう</rt></ruby>し，<ruby>排<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby>を<ruby>考<rt>こう</rt></ruby><ruby>慮<rt>りょ</rt></ruby>する<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>がある。", "vi": "Nền móng đỡ kết cấu đường ray, phải đủ vững chắc, có độ đàn hồi thích hợp và cần xét đến thoát nước."}, {"ja": "<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>は，<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>により，<ruby>粒<rt>りゅう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>調<rt>ちょう</rt></ruby><ruby>整<rt>せい</rt></ruby><ruby>砕<rt>さい</rt></ruby><ruby>石<rt>せき</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いた<ruby>強<rt>きょう</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>，<ruby>良<rt>りょう</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>土<rt>ど</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いた<ruby>土<rt>つち</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>等<rt>など</rt></ruby>がある。", "vi": "Theo vật liệu sử dụng, nền móng có loại nền tăng cường dùng đá dăm cấp phối, nền đất dùng đất tốt v.v."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: đá ba lát phải có khối lượng thể tích đơn vị và góc kháng cắt (góc ma sát trong) LỚN để đường ray ổn định.
(1) Đúng: đường đá ba lát rẻ, dễ bảo trì nhưng dễ biến dạng nên phải chỉnh sửa định kỳ.
(3) Đúng: nền móng cần đủ cứng, đàn hồi phù hợp và thoát nước tốt.
(4) Đúng: có nền tăng cường (強化路盤) và nền đất (土路盤).
Từ vựng:
• 道床 (どうしょう): Lớp đá ba lát (đỡ tà vẹt)
• 軌道 (きどう): Đường ray
• 耐摩耗性 (たいまもうせい): Tính chịu mài mòn
• せん断抵抗角 (せんだんていこうかく): Góc kháng cắt
• 強化路盤 (きょうかろばん): Nền móng tăng cường',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 27);

-- No.28
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 28, '専門土木',
  '<ruby>鉄<rt>てつ</rt></ruby><ruby>道<rt>どう</rt></ruby>（<ruby>在<rt>ざい</rt></ruby><ruby>来<rt>らい</rt></ruby><ruby>線<rt>せん</rt></ruby>）の<ruby>営<rt>えい</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>における<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về tổ chức bảo đảm an toàn cho công trình thi công trong phạm vi đường sắt đang khai thác (tuyến thông thường) dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby><ruby>見<rt>み</rt></ruby><ruby>張<rt>はり</rt></ruby><ruby>員<rt>いん</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>ごとに<ruby>専<rt>せん</rt></ruby><ruby>任<rt>にん</rt></ruby>の<ruby>者<rt>もの</rt></ruby>を<ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>しなければならない。", "vi": "Người cảnh giới tàu phải được bố trí chuyên trách cho từng công trường."}, {"ja": "<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>ごとに<ruby>専<rt>せん</rt></ruby><ruby>任<rt>にん</rt></ruby>の<ruby>者<rt>もの</rt></ruby>を<ruby>常<rt>じょう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>しなければならない。", "vi": "Người quản lý công trình phải thường xuyên bố trí người chuyên trách cho từng công trường."}, {"ja": "<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>責<rt>せき</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>ごとに<ruby>専<rt>せん</rt></ruby><ruby>任<rt>にん</rt></ruby>の<ruby>者<rt>もの</rt></ruby>を<ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>しなければならない。", "vi": "Người phụ trách tác nghiệp đường ray phải bố trí người chuyên trách cho từng công trường."}, {"ja": "<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>ごとに<ruby>専<rt>せん</rt></ruby><ruby>任<rt>にん</rt></ruby>の<ruby>者<rt>もの</rt></ruby>を<ruby>常<rt>じょう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>しなければならない。", "vi": "Người quản lý công trình đường ray phải thường xuyên bố trí người chuyên trách cho từng công trường."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả KHÔNG phù hợp.
(3) Sai: người phụ trách tác nghiệp đường ray (軌道作業責任者) được bố trí chuyên trách cho từng NHÓM tác nghiệp (作業集団ごと), không phải cho từng công trường.
(1) Đúng: người cảnh giới tàu bố trí chuyên trách theo từng công trường.
(2) Đúng: người quản lý công trình (工事管理者) bố trí chuyên trách, thường trực tại từng công trường.
(4) Đúng: người quản lý công trình đường ray (軌道工事管理者) cũng bố trí chuyên trách, thường trực tại từng công trường.
Từ vựng:
• 営業線 (えいぎょうせん): Tuyến đang khai thác
• 列車見張員 (れっしゃみはりいん): Người cảnh giới tàu
• 専任 (せんにん): Chuyên trách
• 軌道作業責任者 (きどうさぎょうせきにんしゃ): Người phụ trách tác nghiệp đường ray
• 常時配置 (じょうじはいち): Bố trí thường trực',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 28);

-- No.29
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 29, '専門土木',
  'シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về phương pháp đào hầm bằng khiên (shield) dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>開<rt>かい</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>が<ruby>困<rt>こん</rt></ruby><ruby>難<rt>なん</rt></ruby>な<ruby>都<rt>と</rt></ruby><ruby>市<rt>し</rt></ruby>の<ruby>下<rt>げ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>や<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>鉄<rt>てつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>等<rt>など</rt></ruby>で<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Phương pháp khiên được dùng cho công trình cống thoát nước, tàu điện ngầm v.v. ở đô thị, nơi khó thi công đào hở."}, {"ja": "シールド<ruby>掘<rt>くっ</rt></ruby><ruby>進<rt>しん</rt></ruby><ruby>後<rt>ご</rt></ruby>は，セグメント<ruby>外<rt>がい</rt></ruby><ruby>周<rt>しゅう</rt></ruby>にモルタル<ruby>等<rt>など</rt></ruby>を<ruby>注<rt>ちゅう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>し，<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>緩<rt>ゆる</rt></ruby>みと<ruby>沈<rt>ちん</rt></ruby><ruby>下<rt>か</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>する。", "vi": "Sau khi khiên tiến, bơm vữa v.v. ra phía ngoài vòng vỏ hầm (segment) để ngăn địa tầng bị long rời và lún."}, {"ja": "シールドのフード<ruby>部<rt>ぶ</rt></ruby>は，トンネル<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>する<ruby>切<rt>せっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>を<ruby>備<rt>そな</rt></ruby>えている。", "vi": "Phần mũ (hood) của khiên được trang bị máy cắt để đào hầm."}, {"ja": "<ruby>密<rt>みっ</rt></ruby><ruby>閉<rt>ぺい</rt></ruby><ruby>型<rt>がた</rt></ruby>シールドは，ガーダー<ruby>部<rt>ぶ</rt></ruby>とテール<ruby>部<rt>ぶ</rt></ruby>が<ruby>隔<rt>かく</rt></ruby><ruby>壁<rt>へき</rt></ruby>で<ruby>仕<rt>し</rt></ruby><ruby>切<rt>き</rt></ruby>られている。", "vi": "Khiên kiểu kín có vách ngăn tách phần thân giữa (girder) và phần đuôi (tail)."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: khiên kiểu kín có vách ngăn (隔壁) giữa phần MŨ (フード部) và phần THÂN (ガーダー部), tạo buồng chứa đất hoặc bùn ở phía gương đào.
(1) Đúng: phương pháp khiên hợp với đô thị, không phải đào hở mặt đường.
(2) Đúng: bơm vữa lấp khoảng trống sau vỏ hầm (裏込め注入) để chống lún.
(3) Đúng: phần mũ nằm ở phía gương đào, nơi bố trí cơ cấu cắt đất.
Từ vựng:
• 開削工法 (かいさくこうほう): Phương pháp đào hở
• 掘進 (くっしん): Đào tiến
• セグメント: Tấm vỏ hầm lắp ghép
• 隔壁 (かくへき): Vách ngăn
• 密閉型 (みっぺいがた): Kiểu kín',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 29);

-- No.30
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 30, '専門土木',
  '<ruby>上<rt>じょう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>道<rt>どう</rt></ruby>の<ruby>管<rt>かん</rt></ruby><ruby>布<rt>ふ</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về công tác đặt ống cấp nước dưới đây, mô tả nào phù hợp?',
  '[{"ja": "<ruby>鋼<rt>こう</rt></ruby><ruby>管<rt>かん</rt></ruby>の<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby>にあたっては，<ruby>管<rt>かん</rt></ruby><ruby>端<rt>たん</rt></ruby>の<ruby>非<rt>ひ</rt></ruby><ruby>塗<rt>と</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>分<rt>ぶん</rt></ruby>に<ruby>当<rt>あ</rt></ruby>て<ruby>材<rt>ざい</rt></ruby>を<ruby>介<rt>かい</rt></ruby>して<ruby>支<rt>し</rt></ruby><ruby>持<rt>じ</rt></ruby>する。", "vi": "Khi vận chuyển ống thép, đỡ ống tại phần đầu ống không sơn phủ, có lót vật liệu đệm."}, {"ja": "<ruby>管<rt>かん</rt></ruby>の<ruby>布<rt>ふ</rt></ruby><ruby>設<rt>せつ</rt></ruby>にあたっては，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>高<rt>こう</rt></ruby><ruby>所<rt>しょ</rt></ruby>から<ruby>低<rt>てい</rt></ruby><ruby>所<rt>しょ</rt></ruby>に<ruby>向<rt>む</rt></ruby>けて<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Khi đặt ống, về nguyên tắc tiến hành từ chỗ cao xuống chỗ thấp."}, {"ja": "ダクタイル<ruby>鋳<rt>ちゅう</rt></ruby><ruby>鉄<rt>てつ</rt></ruby><ruby>管<rt>かん</rt></ruby>は，<ruby>表<rt>ひょう</rt></ruby><ruby>示<rt>じ</rt></ruby><ruby>記<rt>き</rt></ruby><ruby>号<rt>ごう</rt></ruby>の<ruby>管<rt>かん</rt></ruby><ruby>径<rt>けい</rt></ruby>，<ruby>年<rt>ねん</rt></ruby><ruby>号<rt>ごう</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>号<rt>ごう</rt></ruby>を<ruby>下<rt>した</rt></ruby>に<ruby>向<rt>む</rt></ruby>けて<ruby>据<rt>す</rt></ruby>え<ruby>付<rt>つ</rt></ruby>ける。", "vi": "Ống gang dẻo được lắp đặt sao cho ký hiệu đường kính ống và ký hiệu năm sản xuất hướng xuống dưới."}, {"ja": "<ruby>鋳<rt>ちゅう</rt></ruby><ruby>鉄<rt>てつ</rt></ruby><ruby>管<rt>かん</rt></ruby>の<ruby>切<rt>せつ</rt></ruby><ruby>断<rt>だん</rt></ruby>は，<ruby>直<rt>ちょく</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>異<rt>い</rt></ruby><ruby>形<rt>けい</rt></ruby><ruby>管<rt>かん</rt></ruby>ともに<ruby>切<rt>せつ</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>機<rt>き</rt></ruby>で<ruby>行<rt>おこな</rt></ruby>うことを<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby>とする。", "vi": "Việc cắt ống gang, cả ống thẳng lẫn phụ kiện dị hình, lấy việc cắt bằng máy cắt làm tiêu chuẩn."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả phù hợp.
(1) Đúng: đỡ ở phần đầu ống không sơn, có vật đệm, để không làm hỏng lớp sơn phủ.
(2) Sai: về nguyên tắc đặt ống từ chỗ THẤP lên chỗ cao.
(3) Sai: ký hiệu đường kính, năm sản xuất phải hướng LÊN trên để kiểm tra được.
(4) Sai: chỉ ống thẳng được cắt bằng máy cắt; phụ kiện dị hình (異形管) không được cắt.
Từ vựng:
• 布設 (ふせつ): Đặt (ống)
• 非塗装部分 (ひとそうぶぶん): Phần không sơn phủ
• 当て材 (あてざい): Vật liệu đệm
• ダクタイル鋳鉄管 (ダクタイルちゅうてつかん): Ống gang dẻo
• 異形管 (いけいかん): Phụ kiện ống dị hình',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 30);

-- No.31
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 31, '専門土木',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>に<ruby>示<rt>しめ</rt></ruby>す<ruby>下<rt>げ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>道<rt>どう</rt></ruby>の<ruby>遠<rt>えん</rt></ruby><ruby>心<rt>しん</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>コンクリート<ruby>管<rt>かん</rt></ruby>（ヒューム<ruby>管<rt>かん</rt></ruby>）のイ〜ハの<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>の<ruby>名<rt>めい</rt></ruby><ruby>称<rt>しょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các tổ hợp tên mối nối (イ)～(ハ) của ống bê tông cốt thép ly tâm (ống Hume) dùng cho thoát nước ở hình dưới, tổ hợp nào phù hợp?',
  '[{"ja": "イ：カラー<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>　ロ：いんろう<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>　ハ：ソケット<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>", "vi": "イ: Mối nối măng sông (collar)　ロ: Mối nối âm dương (いんろう)　ハ: Mối nối miệng bát (socket)"}, {"ja": "イ：いんろう<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>　ロ：ソケット<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>　ハ：カラー<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>", "vi": "イ: Mối nối âm dương (いんろう)　ロ: Mối nối miệng bát (socket)　ハ: Mối nối măng sông (collar)"}, {"ja": "イ：ソケット<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>　ロ：カラー<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>　ハ：いんろう<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>", "vi": "イ: Mối nối miệng bát (socket)　ロ: Mối nối măng sông (collar)　ハ: Mối nối âm dương (いんろう)"}, {"ja": "イ：いんろう<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>　ロ：カラー<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>　ハ：ソケット<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>", "vi": "イ: Mối nối âm dương (いんろう)　ロ: Mối nối măng sông (collar)　ハ: Mối nối miệng bát (socket)"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp phù hợp: イ âm dương, ロ măng sông, ハ miệng bát.
(4) Đúng: (イ) hai đầu ống được khía bậc lồng khớp vào nhau → いんろう; (ロ) có vòng ống ngắn ôm ngoài chỗ nối → カラー; (ハ) một đầu ống loe rộng nhận đầu ống kia → ソケット.
(1) Sai: (イ) không có vòng măng sông bên ngoài, (ロ) không phải dạng âm dương.
(2) Sai: (ロ) không có đầu loe nên không phải socket; (ハ) không phải collar.
(3) Sai: (イ) không phải socket, (ハ) không phải âm dương.
Từ vựng:
• 遠心力鉄筋コンクリート管 (えんしんりょくてっきんコンクリートかん): Ống bê tông cốt thép ly tâm
• 継手 (つぎて): Mối nối
• いんろう継手 (いんろうつぎて): Mối nối âm dương
• ソケット継手 (ソケットつぎて): Mối nối miệng bát
• 目地 (めじ): Mạch nối',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R5-1/q31.png'
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 31);

-- No.32
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 32, '法規',
  '<ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả sau về tiền lương (賃金), mô tả nào SAI theo Luật Tiêu chuẩn Lao động (労働基準法)?',
  '[{"ja": "<ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby>とは，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby>の<ruby>対<rt>たい</rt></ruby><ruby>償<rt>しょう</rt></ruby>として<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>支<rt>し</rt></ruby><ruby>払<rt>はら</rt></ruby>うすべてのものをいう。", "vi": "Tiền lương là toàn bộ những gì người sử dụng lao động trả cho người lao động như khoản đền bù cho sức lao động."}, {"ja": "<ruby>未<rt>み</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>年<rt>ねん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>親<rt>しん</rt></ruby><ruby>権<rt>けん</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>後<rt>こう</rt></ruby><ruby>見<rt>けん</rt></ruby><ruby>人<rt>にん</rt></ruby>は，<ruby>未<rt>み</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>年<rt>ねん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby>を<ruby>代<rt>かわ</rt></ruby>って<ruby>受<rt>う</rt></ruby>け<ruby>取<rt>と</rt></ruby>ることができる。", "vi": "Người có quyền nuôi dưỡng (cha mẹ) hoặc người giám hộ của người chưa thành niên có thể nhận tiền lương thay cho người chưa thành niên."}, {"ja": "<ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby>の<ruby>最<rt>さい</rt></ruby><ruby>低<rt>てい</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>しては，<ruby>最<rt>さい</rt></ruby><ruby>低<rt>てい</rt></ruby><ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby><ruby>法<rt>ほう</rt></ruby>の<ruby>定<rt>さだ</rt></ruby>めるところによる。", "vi": "Về mức tiêu chuẩn tối thiểu của tiền lương, áp dụng theo quy định của Luật Tiền lương tối thiểu (最低賃金法)."}, {"ja": "<ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として，<ruby>通<rt>つう</rt></ruby><ruby>貨<rt>か</rt></ruby>で，<ruby>直<rt>ちょく</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に，その<ruby>全<rt>ぜん</rt></ruby><ruby>額<rt>がく</rt></ruby>を<ruby>支<rt>し</rt></ruby><ruby>払<rt>はら</rt></ruby>わなければならない。", "vi": "Về nguyên tắc, tiền lương phải được trả bằng tiền tệ, trực tiếp cho người lao động và trả đủ toàn bộ số tiền."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả SAI.
(2) Sai: Điều 59 Luật Tiêu chuẩn Lao động quy định người chưa thành niên được tự mình nhận tiền lương; người có quyền nuôi dưỡng (親権者) hoặc người giám hộ (後見人) KHÔNG được nhận thay tiền lương của người chưa thành niên.
(1) Đúng: Điều 11 định nghĩa tiền lương là mọi khoản (dù gọi là lương, phụ cấp, thưởng…) mà người sử dụng lao động trả cho người lao động như khoản đền bù cho lao động (労働の対償).
(3) Đúng: Điều 28 quy định tiêu chuẩn tối thiểu của tiền lương theo Luật Tiền lương tối thiểu.
(4) Đúng: Điều 24 – 5 nguyên tắc trả lương: bằng tiền tệ (通貨払い), trực tiếp (直接払い), trả đủ (全額払い), ít nhất mỗi tháng 1 lần, vào ngày cố định.
Từ vựng:
• 賃金 (ちんぎん): Tiền lương
• 対償 (たいしょう): Khoản đền bù, thù lao
• 親権者 (しんけんしゃ): Người có quyền nuôi dưỡng (cha mẹ)
• 後見人 (こうけんにん): Người giám hộ
• 通貨 (つうか): Tiền tệ',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 32);

-- No.33
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 33, '法規',
  '<ruby>災<rt>さい</rt></ruby><ruby>害<rt>がい</rt></ruby><ruby>補<rt>ほ</rt></ruby><ruby>償<rt>しょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả sau về bồi thường tai nạn lao động (災害補償), mô tả nào SAI theo Luật Tiêu chuẩn Lao động?',
  '[{"ja": "<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>疾<rt>しっ</rt></ruby><ruby>病<rt>ぺい</rt></ruby>にかかった<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>においては，<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>な<ruby>療<rt>りょう</rt></ruby><ruby>養<rt>よう</rt></ruby><ruby>費<rt>ひ</rt></ruby><ruby>用<rt>よう</rt></ruby>の<ruby>一<rt>いち</rt></ruby><ruby>部<rt>ぶ</rt></ruby>を<ruby>補<rt>ほ</rt></ruby><ruby>助<rt>じょ</rt></ruby>しなければならない。", "vi": "Khi người lao động mắc bệnh do công việc, người sử dụng lao động phải hỗ trợ một phần chi phí điều trị cần thiết."}, {"ja": "<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>負<rt>ふ</rt></ruby><ruby>傷<rt>しょう</rt></ruby>し，<ruby>又<rt>また</rt></ruby>は<ruby>疾<rt>しっ</rt></ruby><ruby>病<rt>ぺい</rt></ruby>にかかった<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>の<ruby>補<rt>ほ</rt></ruby><ruby>償<rt>しょう</rt></ruby>を<ruby>受<rt>う</rt></ruby>ける<ruby>権<rt>けん</rt></ruby><ruby>利<rt>り</rt></ruby>は，<ruby>差<rt>さ</rt></ruby>し<ruby>押<rt>お</rt></ruby>さえてはならない。", "vi": "Quyền được nhận bồi thường khi người lao động bị thương hoặc mắc bệnh do công việc không được phép bị kê biên (tịch thu)."}, {"ja": "<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>負<rt>ふ</rt></ruby><ruby>傷<rt>しょう</rt></ruby>し<ruby>治<rt>なお</rt></ruby>った<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>に，その<ruby>身<rt>しん</rt></ruby><ruby>体<rt>たい</rt></ruby>に<ruby>障<rt>しょう</rt></ruby><ruby>害<rt>がい</rt></ruby>が<ruby>存<rt>そん</rt></ruby>するときは，<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，その<ruby>障<rt>しょう</rt></ruby><ruby>害<rt>がい</rt></ruby>の<ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby>に<ruby>応<rt>おう</rt></ruby>じて<ruby>障<rt>しょう</rt></ruby><ruby>害<rt>がい</rt></ruby><ruby>補<rt>ほ</rt></ruby><ruby>償<rt>しょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Khi người lao động bị thương do công việc và đã chữa khỏi nhưng cơ thể còn để lại thương tật, người sử dụng lao động phải bồi thường thương tật tương ứng với mức độ thương tật."}, {"ja": "<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>死<rt>し</rt></ruby><ruby>亡<rt>ぼう</rt></ruby>した<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>においては，<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>遺<rt>い</rt></ruby><ruby>族<rt>ぞく</rt></ruby>に<ruby>対<rt>たい</rt></ruby>して，<ruby>遺<rt>い</rt></ruby><ruby>族<rt>ぞく</rt></ruby><ruby>補<rt>ほ</rt></ruby><ruby>償<rt>しょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Khi người lao động chết do công việc, người sử dụng lao động phải bồi thường cho thân nhân (gia đình) người chết."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả SAI.
(1) Sai: Điều 75 (bồi thường điều trị – 療養補償) quy định người sử dụng lao động phải tự mình chi trả để thực hiện điều trị cần thiết, hoặc chịu TOÀN BỘ chi phí điều trị cần thiết; không phải chỉ "hỗ trợ một phần".
(2) Đúng: Điều 83 khoản 2 – quyền nhận bồi thường không được chuyển nhượng và không được kê biên (差し押さえ).
(3) Đúng: Điều 77 – bồi thường thương tật (障害補償) theo mức độ thương tật còn lại sau khi chữa khỏi.
(4) Đúng: Điều 79 – bồi thường cho thân nhân (遺族補償) khi người lao động chết do công việc.
Từ vựng:
• 災害補償 (さいがいほしょう): Bồi thường tai nạn lao động
• 療養 (りょうよう): Điều trị, chữa bệnh
• 疾病 (しっぺい): Bệnh tật
• 差し押さえ (さしおさえ): Kê biên, tịch thu
• 遺族 (いぞく): Thân nhân người chết',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 33);

-- No.34
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 34, '法規',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が，<ruby>技<rt>ぎ</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>講<rt>こう</rt></ruby><ruby>習<rt>しゅう</rt></ruby>を<ruby>修<rt>しゅう</rt></ruby><ruby>了<rt>りょう</rt></ruby>した<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>を<ruby>選<rt>せん</rt></ruby><ruby>任<rt>にん</rt></ruby>しなければならない<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>として，<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>しないもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Theo Luật An toàn và Vệ sinh Lao động (労働安全衛生法), công việc nào sau đây KHÔNG thuộc loại công việc mà doanh nghiệp phải chỉ định trưởng nhóm công việc (作業主任者) đã hoàn thành khoá đào tạo kỹ năng (技能講習)?',
  '[{"ja": "<ruby>高<rt>たか</rt></ruby>さが3 mのコンクリート<ruby>橋<rt>きょう</rt></ruby><ruby>梁<rt>りょう</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>の<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc lắp dựng kết cấu phần trên của cầu bê tông có chiều cao 3 m"}, {"ja": "<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>た</rt></ruby>て<ruby>又<rt>また</rt></ruby>は<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc lắp dựng hoặc tháo dỡ hệ chống đỡ cốp pha"}, {"ja": "<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>高<rt>たか</rt></ruby>さが2 m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>となる<ruby>地<rt>じ</rt></ruby><ruby>山<rt>やま</rt></ruby>の<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc đào đất tự nhiên có chiều cao mặt đào từ 2 m trở lên"}, {"ja": "<ruby>土<rt>ど</rt></ruby><ruby>止<rt>ど</rt></ruby>め<ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>切<rt>き</rt></ruby>りばり<ruby>又<rt>また</rt></ruby>は<ruby>腹<rt>はら</rt></ruby><ruby>起<rt>お</rt></ruby>こしの<ruby>取<rt>とり</rt></ruby><ruby>付<rt>つ</rt></ruby>け<ruby>又<rt>また</rt></ruby>は<ruby>取<rt>と</rt></ruby>り<ruby>外<rt>はず</rt></ruby>しの<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc lắp đặt hoặc tháo dỡ thanh chống ngang hoặc dầm đai (腹起こし) của hệ chống đỡ tường chắn đất"}]'::jsonb,
  0,
  'Đáp án (1) là công việc KHÔNG cần chỉ định trưởng nhóm.
(1) Không thuộc: theo Điều 6 Lệnh thi hành Luật ATVSLĐ, công việc lắp dựng, tháo dỡ, cải tạo kết cấu phần trên của cầu bê tông chỉ bắt buộc có 作業主任者 khi chiều cao từ 5 m trở lên, hoặc chiều dài nhịp từ 30 m trở lên. Cao 3 m thì không thuộc diện bắt buộc.
(2) Thuộc: lắp dựng/tháo dỡ hệ chống đỡ cốp pha (型枠支保工) → 型枠支保工の組立て等作業主任者.
(3) Thuộc: đào đất tự nhiên có mặt đào cao từ 2 m trở lên → 地山の掘削作業主任者.
(4) Thuộc: lắp/tháo thanh chống, dầm đai của hệ chống đỡ đất (土止め支保工) → 土止め支保工作業主任者.
Từ vựng:
• 作業主任者 (さぎょうしゅにんしゃ): Trưởng nhóm (chủ nhiệm) công việc
• 技能講習 (ぎのうこうしゅう): Khoá đào tạo kỹ năng
• 型枠支保工 (かたわくしほこう): Hệ chống đỡ cốp pha
• 地山 (じやま): Đất tự nhiên (đất nguyên trạng)
• 腹起こし (はらおこし): Dầm đai (dầm ngang đỡ tường chắn)',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 34);

-- No.35
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 35, '法規',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả sau về Luật Kinh doanh Xây dựng (建設業法), mô tả nào SAI?',
  '[{"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>担<rt>にな</rt></ruby>い<ruby>手<rt>て</rt></ruby>の<ruby>育<rt>いく</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>，その<ruby>他<rt>た</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby>の<ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>に<ruby>努<rt>つと</rt></ruby>めなければならない。", "vi": "Nhà thầu xây dựng phải nỗ lực đào tạo và đảm bảo nguồn nhân lực cho công trình xây dựng, cùng các biện pháp đảm bảo kỹ thuật thi công khác."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby>を<ruby>締<rt>てい</rt></ruby><ruby>結<rt>けつ</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>別<rt>べつ</rt></ruby>ごとの<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby><ruby>費<rt>ひ</rt></ruby>，<ruby>労<rt>ろう</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>費<rt>ひ</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>内<rt>うち</rt></ruby><ruby>訳<rt>わけ</rt></ruby>により<ruby>見<rt>み</rt></ruby><ruby>積<rt>つも</rt></ruby>りを<ruby>行<rt>おこな</rt></ruby>うようにする。", "vi": "Khi ký hợp đồng nhận thầu, nhà thầu xây dựng cần lập dự toán theo chi tiết chi phí vật liệu, chi phí nhân công… cho từng loại công việc."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>とは，<ruby>元<rt>もと</rt></ruby><ruby>請<rt>うけ</rt></ruby>，<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby>その<ruby>他<rt>た</rt></ruby>いかなる<ruby>名<rt>めい</rt></ruby><ruby>義<rt>ぎ</rt></ruby>をもってするのかを<ruby>問<rt>と</rt></ruby>わず，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>完<rt>かん</rt></ruby><ruby>成<rt>せい</rt></ruby>を<ruby>請<rt>う</rt></ruby>け<ruby>負<rt>お</rt></ruby>う<ruby>営<rt>えい</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>をいう。", "vi": "Kinh doanh xây dựng là hoạt động kinh doanh nhận thầu hoàn thành công trình xây dựng, bất kể dưới danh nghĩa thầu chính, thầu phụ hay bất kỳ danh nghĩa nào khác."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>請<rt>うけ</rt></ruby><ruby>負<rt>お</rt></ruby>った<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>を<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>するときは，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>経<rt>けい</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>をつかさどる<ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby>を<ruby>置<rt>お</rt></ruby>かなければならない。", "vi": "Khi thi công công trình đã nhận thầu, nhà thầu xây dựng phải bố trí kỹ sư chủ nhiệm (主任技術者) phụ trách quản lý về mặt kế toán của công trình."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả SAI.
(4) Sai: theo Điều 26 và Điều 26-4, kỹ sư chủ nhiệm (主任技術者) phụ trách quản lý về mặt KỸ THUẬT (技術上の管理) của công trình (lập kế hoạch thi công, quản lý tiến độ, chất lượng, chỉ đạo kỹ thuật…), không phải quản lý về mặt kế toán (経理上の管理).
(1) Đúng: Điều 25-27 – nhà thầu phải nỗ lực đào tạo, đảm bảo nhân lực và kỹ thuật thi công.
(2) Đúng: Điều 20 khoản 1 – khi ký hợp đồng, lập dự toán theo chi tiết chi phí vật liệu, nhân công… cho từng hạng mục.
(3) Đúng: Điều 2 khoản 2 – định nghĩa kinh doanh xây dựng.
Từ vựng:
• 主任技術者 (しゅにんぎじゅつしゃ): Kỹ sư chủ nhiệm
• 請負契約 (うけおいけいやく): Hợp đồng nhận thầu
• 見積り (みつもり): Dự toán, báo giá
• 元請 (もとうけ): Thầu chính
• 下請 (したうけ): Thầu phụ',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 35);

-- No.36
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 36, '法規',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>に<ruby>工<rt>こう</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>，<ruby>物<rt>ぶっ</rt></ruby><ruby>件<rt>けん</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby>を<ruby>設<rt>もう</rt></ruby>け，<ruby>継<rt>けい</rt></ruby><ruby>続<rt>ぞく</rt></ruby>して<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>しようとする<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>において，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>を<ruby>受<rt>う</rt></ruby>けるために<ruby>提<rt>てい</rt></ruby><ruby>出<rt>しゅつ</rt></ruby>する<ruby>申<rt>しん</rt></ruby><ruby>請<rt>せい</rt></ruby><ruby>書<rt>しょ</rt></ruby>に<ruby>記<rt>き</rt></ruby><ruby>載<rt>さい</rt></ruby>すべき<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>するもの</strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Khi muốn lắp đặt công trình, vật thể hoặc thiết bị trên đường và sử dụng đường liên tục, hạng mục nào sau đây PHẢI ghi trong đơn xin phép nộp cho cơ quan quản lý đường bộ (道路管理者)?',
  '[{"ja": "<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby>", "vi": "Sơ đồ hệ thống tổ chức thi công"}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby><ruby>番<rt>ばん</rt></ruby><ruby>号<rt>ごう</rt></ruby>", "vi": "Số giấy phép kinh doanh xây dựng"}, {"ja": "<ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>名<rt>めい</rt></ruby>", "vi": "Tên kỹ sư chủ nhiệm"}, {"ja": "<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>の<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp thực hiện công trình"}]'::jsonb,
  3,
  'Đáp án (4) là hạng mục phải ghi.
(4) Đúng: Điều 32 khoản 2 Luật Đường bộ (道路法) quy định đơn xin phép chiếm dụng đường phải ghi: mục đích chiếm dụng, thời gian chiếm dụng, địa điểm chiếm dụng, cấu tạo của công trình/vật thể, phương pháp thực hiện công trình (工事実施の方法), thời gian thi công, phương pháp hoàn trả mặt đường.
(1) Sai: sơ đồ hệ thống thi công (施工体系図) là yêu cầu của Luật Kinh doanh Xây dựng, không phải nội dung đơn xin chiếm dụng đường.
(2) Sai: số giấy phép kinh doanh xây dựng không thuộc nội dung bắt buộc.
(3) Sai: tên kỹ sư chủ nhiệm không thuộc nội dung bắt buộc.
Từ vựng:
• 道路管理者 (どうろかんりしゃ): Cơ quan quản lý đường bộ
• 占用 (せんよう): Chiếm dụng
• 申請書 (しんせいしょ): Đơn xin phép
• 工作物 (こうさくぶつ): Công trình, vật kiến trúc
• 施工体系図 (せこうたいけいず): Sơ đồ hệ thống tổ chức thi công',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 36);

-- No.37
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 37, '法規',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả sau về Luật Sông ngòi (河川法), mô tả nào SAI?',
  '[{"ja": "<ruby>都<rt>と</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>府<rt>ふ</rt></ruby><ruby>県<rt>けん</rt></ruby><ruby>知<rt>ち</rt></ruby><ruby>事<rt>じ</rt></ruby>が<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>する<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として，<ruby>二<rt>に</rt></ruby><ruby>級<rt>きゅう</rt></ruby><ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>に<ruby>加<rt>くわ</rt></ruby>えて<ruby>準<rt>じゅん</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>が<ruby>含<rt>ふく</rt></ruby>まれる。", "vi": "Về nguyên tắc, sông do Thống đốc tỉnh quản lý gồm sông cấp 2 và cả sông áp dụng tương tự (準用河川)."}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby>は，<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>に<ruby>挟<rt>はさ</rt></ruby>まれた<ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby>と，<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>地<rt>ち</rt></ruby>である<ruby>土<rt>と</rt></ruby><ruby>地<rt>ち</rt></ruby>の<ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby>が<ruby>含<rt>ふく</rt></ruby>まれる。", "vi": "Khu vực sông (河川区域) bao gồm khu vực nằm giữa các đê và khu vực đất là mặt bằng của công trình quản lý sông."}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>には，ダム，<ruby>堰<rt>せき</rt></ruby>，<ruby>水<rt>すい</rt></ruby><ruby>門<rt>もん</rt></ruby>，<ruby>床<rt>とこ</rt></ruby><ruby>止<rt>ど</rt></ruby>め，<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>，<ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby>が<ruby>含<rt>ふく</rt></ruby>まれる。", "vi": "Sông theo Luật Sông ngòi bao gồm cả các công trình quản lý sông như đập, đập dâng (堰), cửa cống, ngưỡng đáy (床止め), đê, kè bờ…"}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>法<rt>ほう</rt></ruby>の<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>には，<ruby>洪<rt>こう</rt></ruby><ruby>水<rt>ずい</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>御<rt>ぎょ</rt></ruby>と<ruby>水<rt>みず</rt></ruby><ruby>利<rt>り</rt></ruby><ruby>用<rt>よう</rt></ruby>に<ruby>加<rt>くわ</rt></ruby>えて<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby>の<ruby>整<rt>せい</rt></ruby><ruby>備<rt>び</rt></ruby>と<ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby>が<ruby>含<rt>ふく</rt></ruby>まれる。", "vi": "Mục đích của Luật Sông ngòi ngoài phòng chống lũ và sử dụng nước còn bao gồm cải thiện và bảo tồn môi trường sông."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả SAI.
(1) Sai: sông cấp 1 (一級河川) do Bộ trưởng Bộ Đất đai – Hạ tầng – Giao thông quản lý; sông cấp 2 (二級河川) do Thống đốc tỉnh quản lý; còn sông áp dụng tương tự (準用河川) do Thị trưởng / Trưởng thị trấn, làng (市町村長) quản lý (Điều 100).
(2) Đúng: Điều 6 – khu vực sông gồm vùng có nước chảy liên tục, vùng giữa các đê (堤外地) và đất làm mặt bằng của công trình quản lý sông.
(3) Đúng: Điều 3 – sông bao gồm cả công trình quản lý sông (đập, đập dâng, cửa cống, đê, kè bờ, ngưỡng đáy…).
(4) Đúng: Điều 1 – mục đích gồm phòng chống thiên tai lũ lụt, sử dụng hợp lý nước sông và cải thiện, bảo tồn môi trường sông (bổ sung năm 1997).
Từ vựng:
• 河川区域 (かせんくいき): Khu vực sông
• 準用河川 (じゅんようかせん): Sông áp dụng tương tự
• 堤防 (ていぼう): Đê
• 護岸 (ごがん): Kè bờ
• 河川管理施設 (かせんかんりしせつ): Công trình quản lý sông',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 37);

-- No.38
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 38, '法規',
  '<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>しないもの</strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Theo Luật Tiêu chuẩn Xây dựng (建築基準法), hạng mục nào sau đây KHÔNG thuộc thiết bị công trình (建築設備)?',
  '[{"ja": "<ruby>煙<rt>えん</rt></ruby><ruby>突<rt>とつ</rt></ruby>", "vi": "Ống khói"}, {"ja": "<ruby>排<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby>", "vi": "Thiết bị thoát nước"}, {"ja": "<ruby>階<rt>かい</rt></ruby><ruby>段<rt>だん</rt></ruby>", "vi": "Cầu thang"}, {"ja": "<ruby>冷<rt>れい</rt></ruby><ruby>暖<rt>だん</rt></ruby><ruby>房<rt>ぼう</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby>", "vi": "Thiết bị điều hoà nóng lạnh"}]'::jsonb,
  2,
  'Đáp án (3) là hạng mục KHÔNG thuộc thiết bị công trình.
(3) Đúng (không thuộc): cầu thang (階段) là bộ phận kết cấu chính của toà nhà (主要構造部 – Điều 2 khoản 5), không phải thiết bị công trình.
(1), (2), (4) Thuộc: Điều 2 khoản 3 Luật Tiêu chuẩn Xây dựng định nghĩa 建築設備 là các thiết bị gắn với công trình như điện, gas, cấp nước, thoát nước (排水), thông gió, sưởi ấm, làm mát (冷暖房), chữa cháy, thoát khói, xử lý nước thải (浄化槽), thang máy, cũng như ống khói (煙突), thu lôi (避雷針).
Từ vựng:
• 建築設備 (けんちくせつび): Thiết bị công trình
• 煙突 (えんとつ): Ống khói
• 排水 (はいすい): Thoát nước
• 階段 (かいだん): Cầu thang
• 冷暖房 (れいだんぼう): Điều hoà nóng lạnh',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 38);

-- No.39
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 39, '法規',
  '<ruby>火<rt>か</rt></ruby><ruby>薬<rt>やく</rt></ruby><ruby>類<rt>るい</rt></ruby>の<ruby>取<rt>とり</rt></ruby><ruby>扱<rt>あつか</rt></ruby>いに<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>火<rt>か</rt></ruby><ruby>薬<rt>やく</rt></ruby><ruby>類<rt>るい</rt></ruby><ruby>取<rt>とり</rt></ruby><ruby>締<rt>しまり</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả sau về việc xử lý vật liệu nổ (火薬類), mô tả nào SAI theo Luật Quản lý Vật liệu nổ (火薬類取締法)?',
  '[{"ja": "<ruby>火<rt>か</rt></ruby><ruby>薬<rt>やく</rt></ruby><ruby>類<rt>るい</rt></ruby>を<ruby>取<rt>と</rt></ruby>り<ruby>扱<rt>あつか</rt></ruby>う<ruby>者<rt>もの</rt></ruby>は，<ruby>所<rt>しょ</rt></ruby><ruby>有<rt>ゆう</rt></ruby><ruby>又<rt>また</rt></ruby>は，<ruby>占<rt>せん</rt></ruby><ruby>有<rt>ゆう</rt></ruby>する<ruby>火<rt>か</rt></ruby><ruby>薬<rt>やく</rt></ruby><ruby>類<rt>るい</rt></ruby>，<ruby>譲<rt>じょう</rt></ruby><ruby>渡<rt>と</rt></ruby><ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby><ruby>証<rt>しょう</rt></ruby>，<ruby>譲<rt>じょう</rt></ruby><ruby>受<rt>じゅ</rt></ruby><ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby><ruby>証<rt>しょう</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby><ruby>証<rt>しょう</rt></ruby><ruby>明<rt>めい</rt></ruby><ruby>書<rt>しょ</rt></ruby>を<ruby>紛<rt>ふん</rt></ruby><ruby>失<rt>しつ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>盗<rt>とう</rt></ruby><ruby>取<rt>しゅ</rt></ruby>されたときは，<ruby>遅<rt>ち</rt></ruby><ruby>滞<rt>たい</rt></ruby>なくその<ruby>旨<rt>むね</rt></ruby>を<ruby>都<rt>と</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>府<rt>ふ</rt></ruby><ruby>県<rt>けん</rt></ruby><ruby>知<rt>ち</rt></ruby><ruby>事<rt>じ</rt></ruby>に<ruby>届<rt>とど</rt></ruby>け<ruby>出<rt>で</rt></ruby>なければならない。", "vi": "Người xử lý vật liệu nổ, khi làm mất hoặc bị trộm vật liệu nổ mình sở hữu hoặc chiếm hữu, giấy phép chuyển nhượng, giấy phép nhận chuyển nhượng hoặc giấy chứng nhận vận chuyển, phải khai báo ngay việc đó với Thống đốc tỉnh."}, {"ja": "<ruby>火<rt>か</rt></ruby><ruby>薬<rt>やく</rt></ruby><ruby>庫<rt>こ</rt></ruby>を<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>し<ruby>移<rt>い</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby>を<ruby>変<rt>へん</rt></ruby><ruby>更<rt>こう</rt></ruby>しようとする<ruby>者<rt>もの</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>都<rt>と</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>府<rt>ふ</rt></ruby><ruby>県<rt>けん</rt></ruby><ruby>知<rt>ち</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>を<ruby>受<rt>う</rt></ruby>けなければならない。", "vi": "Người muốn xây dựng, di dời kho vật liệu nổ hoặc thay đổi thiết bị của kho, về nguyên tắc phải được Thống đốc tỉnh cấp phép."}, {"ja": "<ruby>火<rt>か</rt></ruby><ruby>薬<rt>やく</rt></ruby><ruby>類<rt>るい</rt></ruby>を<ruby>譲<rt>ゆず</rt></ruby>り<ruby>渡<rt>わた</rt></ruby>し，<ruby>又<rt>また</rt></ruby>は<ruby>譲<rt>ゆず</rt></ruby>り<ruby>受<rt>う</rt></ruby>けようとする<ruby>者<rt>もの</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>都<rt>と</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>府<rt>ふ</rt></ruby><ruby>県<rt>けん</rt></ruby><ruby>知<rt>ち</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>を<ruby>受<rt>う</rt></ruby>けなければならない。", "vi": "Người muốn chuyển nhượng hoặc nhận chuyển nhượng vật liệu nổ, về nguyên tắc phải được Thống đốc tỉnh cấp phép."}, {"ja": "<ruby>火<rt>か</rt></ruby><ruby>薬<rt>やく</rt></ruby><ruby>類<rt>るい</rt></ruby>を<ruby>廃<rt>はい</rt></ruby><ruby>棄<rt>き</rt></ruby>しようとする<ruby>者<rt>もの</rt></ruby>は，<ruby>経<rt>けい</rt></ruby><ruby>済<rt>ざい</rt></ruby><ruby>産<rt>さん</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>省<rt>しょう</rt></ruby><ruby>令<rt>れい</rt></ruby>で<ruby>定<rt>さだ</rt></ruby>めるところにより，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として，<ruby>都<rt>と</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>府<rt>ふ</rt></ruby><ruby>県<rt>けん</rt></ruby><ruby>知<rt>ち</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>を<ruby>受<rt>う</rt></ruby>けなければならない。", "vi": "Người muốn huỷ bỏ vật liệu nổ, theo quy định của Pháp lệnh Bộ Kinh tế – Thương mại – Công nghiệp, về nguyên tắc phải được Thống đốc tỉnh cấp phép."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả SAI.
(1) Sai: Điều 46 – khi làm mất hoặc bị trộm vật liệu nổ, giấy phép chuyển nhượng/nhận chuyển nhượng hoặc giấy chứng nhận vận chuyển, phải khai báo ngay cho CẢNH SÁT (警察官) hoặc lực lượng bảo vệ bờ biển (海上保安官), không phải Thống đốc tỉnh.
(2) Đúng: Điều 12 – xây dựng, di dời kho hoặc thay đổi thiết bị kho vật liệu nổ phải được Thống đốc tỉnh cấp phép.
(3) Đúng: Điều 17 – chuyển nhượng / nhận chuyển nhượng vật liệu nổ phải được Thống đốc tỉnh cấp phép.
(4) Đúng: Điều 27 – huỷ bỏ vật liệu nổ phải được Thống đốc tỉnh cấp phép theo quy định của Pháp lệnh Bộ Kinh tế – Thương mại – Công nghiệp.
Từ vựng:
• 火薬類 (かやくるい): Vật liệu nổ
• 火薬庫 (かやくこ): Kho vật liệu nổ
• 紛失 (ふんしつ): Làm mất
• 盗取 (とうしゅ): Bị trộm
• 廃棄 (はいき): Huỷ bỏ, tiêu huỷ',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 39);

-- No.40
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 40, '法規',
  '<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>住<rt>じゅう</rt></ruby><ruby>民<rt>みん</rt></ruby>の<ruby>生<rt>せい</rt></ruby><ruby>活<rt>かつ</rt></ruby><ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby>を<ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby>する<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>があると<ruby>認<rt>みと</rt></ruby>める<ruby>地<rt>ち</rt></ruby><ruby>域<rt>いき</rt></ruby>の<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>者<rt>もの</rt></ruby>として，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Theo Luật Quy chế Tiếng ồn (騒音規制法), người có thẩm quyền chỉ định khu vực cần bảo vệ môi trường sống của cư dân là ai? Chọn đáp án ĐÚNG.',
  '[{"ja": "<ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>臣<rt>じん</rt></ruby>", "vi": "Bộ trưởng Bộ Môi trường"}, {"ja": "<ruby>国<rt>こく</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>交<rt>こう</rt></ruby><ruby>通<rt>つう</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>臣<rt>じん</rt></ruby>", "vi": "Bộ trưởng Bộ Đất đai – Hạ tầng – Giao thông"}, {"ja": "<ruby>町<rt>ちょう</rt></ruby><ruby>村<rt>そん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>", "vi": "Trưởng thị trấn, làng"}, {"ja": "<ruby>都<rt>と</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>府<rt>ふ</rt></ruby><ruby>県<rt>けん</rt></ruby><ruby>知<rt>ち</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>市<rt>し</rt></ruby><ruby>長<rt>ちょう</rt></ruby>", "vi": "Thống đốc tỉnh hoặc Thị trưởng thành phố"}]'::jsonb,
  3,
  'Đáp án (4) là đáp án ĐÚNG.
(4) Đúng: Điều 3 Luật Quy chế Tiếng ồn – Thống đốc tỉnh (都道府県知事), hoặc Thị trưởng (市長) đối với thành phố, chỉ định khu vực cần bảo vệ môi trường sống của cư dân khỏi tiếng ồn (指定地域).
(1) Sai: Bộ trưởng Bộ Môi trường quy định tiêu chuẩn tiếng ồn, không chỉ định khu vực.
(2) Sai: Bộ trưởng Bộ Đất đai – Hạ tầng – Giao thông không có thẩm quyền này.
(3) Sai: Trưởng thị trấn, làng (町村長) nhận hồ sơ khai báo 特定建設作業, nhưng không chỉ định khu vực.
Từ vựng:
• 騒音規制法 (そうおんきせいほう): Luật Quy chế Tiếng ồn
• 生活環境 (せいかつかんきょう): Môi trường sống
• 保全 (ほぜん): Bảo vệ, bảo toàn
• 指定 (してい): Chỉ định
• 都道府県知事 (とどうふけんちじ): Thống đốc tỉnh',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 40);

-- No.41
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 41, '法規',
  '<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>において<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>しようとする<ruby>者<rt>もの</rt></ruby>が，<ruby>届<rt>とど</rt></ruby>け<ruby>出<rt>で</rt></ruby>なければならない<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>として，<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>しないもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Theo Luật Quy chế Rung động (振動規制法), hạng mục nào sau đây KHÔNG thuộc nội dung mà người muốn thực hiện công việc xây dựng đặc định (特定建設作業) trong khu vực chỉ định phải khai báo?',
  '[{"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>付<rt>ふ</rt></ruby><ruby>近<rt>きん</rt></ruby>の<ruby>見<rt>み</rt></ruby><ruby>取<rt>と</rt></ruby>り<ruby>図<rt>ず</rt></ruby>", "vi": "Sơ đồ vị trí khu vực lân cận hiện trường công việc xây dựng đặc định"}, {"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "Thời gian thực hiện công việc xây dựng đặc định"}, {"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>の<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Biện pháp chống rung của công việc xây dựng đặc định"}, {"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>", "vi": "Bảng tổ chức thi công tại hiện trường công việc xây dựng đặc định"}]'::jsonb,
  3,
  'Đáp án (4) là hạng mục KHÔNG phải khai báo.
(4) Không thuộc: bảng tổ chức thi công (施工体制表) không nằm trong nội dung khai báo theo Luật Quy chế Rung động.
(1), (2), (3) Thuộc: Điều 14 – trước ngày bắt đầu ít nhất 7 ngày, phải khai báo với Trưởng thị trấn/làng (Thị trưởng) các nội dung: họ tên, địa chỉ; mục đích công trình; loại công việc; địa điểm và thời gian thực hiện (実施期間); biện pháp chống rung (振動防止対策の方法)…, kèm theo sơ đồ vị trí khu vực lân cận hiện trường (見取り図) và lịch trình công việc.
Từ vựng:
• 振動規制法 (しんどうきせいほう): Luật Quy chế Rung động
• 特定建設作業 (とくていけんせつさぎょう): Công việc xây dựng đặc định
• 見取り図 (みとりず): Sơ đồ vị trí (phác hoạ)
• 実施期間 (じっしきかん): Thời gian thực hiện
• 届け出 (とどけで): Khai báo',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 41);

-- No.42
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 42, '法規',
  '<ruby>港<rt>こう</rt></ruby><ruby>則<rt>そく</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby><ruby>申<rt>しん</rt></ruby><ruby>請<rt>せい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Theo Luật Quy tắc Cảng (港則法), trong các mô tả sau về xin phép / khai báo, mô tả nào SAI?',
  '[{"ja": "<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby>の<ruby>境<rt>きょう</rt></ruby><ruby>界<rt>かい</rt></ruby><ruby>附<rt>ふ</rt></ruby><ruby>近<rt>きん</rt></ruby>において<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>を<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby>しようとするときは，<ruby>港<rt>こう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>を<ruby>受<rt>う</rt></ruby>けなければならない。", "vi": "Khi tàu thuyền muốn vận chuyển hàng nguy hiểm trong cảng đặc định hoặc gần ranh giới cảng đặc định, phải được Cảng trưởng (港長) cấp phép."}, {"ja": "<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby>において<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>積<rt>つみ</rt></ruby><ruby>込<rt>こみ</rt></ruby>，<ruby>積<rt>つみ</rt></ruby><ruby>替<rt>かえ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>荷<rt>に</rt></ruby><ruby>卸<rt>おろし</rt></ruby>をするには，その<ruby>旨<rt>むね</rt></ruby>を<ruby>港<rt>こう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>に<ruby>届<rt>とど</rt></ruby>け<ruby>出<rt>で</rt></ruby>なければならない。", "vi": "Khi tàu thuyền xếp, chuyển tải hoặc dỡ hàng nguy hiểm tại cảng đặc định, phải khai báo việc đó với Cảng trưởng."}, {"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby><ruby>内<rt>ない</rt></ruby>において，<ruby>汽<rt>き</rt></ruby><ruby>艇<rt>てい</rt></ruby><ruby>等<rt>とう</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>外<rt>がい</rt></ruby>の<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>を<ruby>修<rt>しゅう</rt></ruby><ruby>繕<rt>ぜん</rt></ruby>しようとする<ruby>者<rt>もの</rt></ruby>は，その<ruby>旨<rt>むね</rt></ruby>を<ruby>港<rt>こう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>に<ruby>届<rt>とど</rt></ruby>け<ruby>出<rt>で</rt></ruby>なければならない。", "vi": "Người muốn sửa chữa tàu thuyền không phải tàu nhỏ (汽艇等) trong cảng đặc định phải khai báo việc đó với Cảng trưởng."}, {"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby>の<ruby>境<rt>きょう</rt></ruby><ruby>界<rt>かい</rt></ruby><ruby>附<rt>ふ</rt></ruby><ruby>近<rt>きん</rt></ruby>で<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>をしようとする<ruby>者<rt>もの</rt></ruby>は，<ruby>港<rt>こう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>を<ruby>受<rt>う</rt></ruby>けなければならない。", "vi": "Người muốn thi công công trình hoặc tiến hành công việc trong cảng đặc định hoặc gần ranh giới cảng đặc định phải được Cảng trưởng cấp phép."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả SAI.
(2) Sai: Điều 22 – xếp hàng (積込), chuyển tải (積替) hoặc dỡ hàng (荷卸) nguy hiểm tại cảng đặc định phải được Cảng trưởng CẤP PHÉP (許可), không phải chỉ khai báo (届出).
(1) Đúng: Điều 22 – vận chuyển hàng nguy hiểm trong cảng đặc định hoặc gần ranh giới phải được Cảng trưởng cấp phép.
(3) Đúng: Điều 25 – sửa chữa hoặc neo giữ (係船) tàu không phải tàu nhỏ trong cảng đặc định chỉ cần khai báo với Cảng trưởng.
(4) Đúng: Điều 31 – thi công công trình hoặc tiến hành công việc trong cảng đặc định hoặc gần ranh giới phải được Cảng trưởng cấp phép.
Từ vựng:
• 港長 (こうちょう): Cảng trưởng
• 特定港 (とくていこう): Cảng đặc định
• 危険物 (きけんぶつ): Hàng nguy hiểm
• 荷卸 (におろし): Dỡ hàng
• 修繕 (しゅうぜん): Sửa chữa',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 42);

-- No.43
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 43, '施工管理',
  '<ruby>閉<rt>へい</rt></ruby><ruby>合<rt>ごう</rt></ruby>トラバース<ruby>測<rt>そく</rt></ruby><ruby>量<rt>りょう</rt></ruby>による<ruby>下<rt>か</rt></ruby><ruby>表<rt>ひょう</rt></ruby>の<ruby>観<rt>かん</rt></ruby><ruby>測<rt>そく</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>において，<ruby>測<rt>そく</rt></ruby><ruby>線<rt>せん</rt></ruby>ABの<ruby>方<rt>ほう</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>角<rt>かく</rt></ruby>が182°50′39″のとき，<ruby>測<rt>そく</rt></ruby><ruby>線<rt>せん</rt></ruby>BCの<ruby>方<rt>ほう</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>角<rt>かく</rt></ruby>として，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Trong kết quả quan trắc của đo vẽ đa giác khép kín (閉合トラバース測量) ở bảng và hình dưới, khi phương vị của cạnh đo AB là 182°50′39″, phương vị của cạnh đo BC là giá trị nào sau đây THÍCH HỢP?',
  '[{"ja": "102°51′5″", "vi": "102°51′5″"}, {"ja": "102°53′7″", "vi": "102°53′7″"}, {"ja": "102°55′10″", "vi": "102°55′10″"}, {"ja": "102°57′13″", "vi": "102°57′13″"}]'::jsonb,
  3,
  'Đáp án (4) là giá trị đúng.
Kiểm tra sai số khép góc: đa giác 5 đỉnh có tổng góc trong = (5 − 2) × 180° = 540°. Cộng 5 góc đo: 115°54′38″ + 100°6′34″ + 112°33′39″ + 108°45′25″ + 102°39′44″ = 540°0′0″ → không có sai số khép, dùng trực tiếp góc đo.
Phương vị cạnh BA (ngược chiều AB) = 182°50′39″ − 180° = 2°50′39″ (gần hướng Bắc).
Từ B, quay theo chiều kim đồng hồ từ hướng BA một góc trong ∠B = 100°6′34″ ta được hướng BC:
Phương vị BC = 2°50′39″ + 100°6′34″ = 102°57′13″.
(4) Đúng: 102°57′13″.
(1), (2), (3) Sai: các giá trị 102°51′5″, 102°53′7″, 102°55′10″ là kết quả tính sai (cộng/trừ nhầm phút, giây hoặc hiệu chỉnh góc không cần thiết).
Từ vựng:
• 閉合トラバース (へいごうトラバース): Đa giác (đường chuyền) khép kín
• 方位角 (ほういかく): Góc phương vị
• 観測角 (かんそくかく): Góc quan trắc
• 測線 (そくせん): Cạnh đo
• 磁北 (じほく): Bắc từ',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R5-1/q43.png'
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 43);

-- No.44
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 44, '施工管理',
  '<ruby>公<rt>こう</rt></ruby><ruby>共<rt>きょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby><ruby>約<rt>やっ</rt></ruby><ruby>款<rt>かん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả sau về Điều khoản mẫu hợp đồng thầu công trình công cộng (公共工事標準請負契約約款), mô tả nào SAI?',
  '[{"ja": "<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>と</rt></ruby><ruby>書<rt>しょ</rt></ruby>とは，<ruby>図<rt>ず</rt></ruby><ruby>面<rt>めん</rt></ruby>，<ruby>仕<rt>し</rt></ruby><ruby>様<rt>よう</rt></ruby><ruby>書<rt>しょ</rt></ruby>，<ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby><ruby>書<rt>しょ</rt></ruby>，<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>説<rt>せつ</rt></ruby><ruby>明<rt>めい</rt></ruby><ruby>書<rt>しょ</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>説<rt>せつ</rt></ruby><ruby>明<rt>めい</rt></ruby>に<ruby>対<rt>たい</rt></ruby>する<ruby>質<rt>しつ</rt></ruby><ruby>問<rt>もん</rt></ruby><ruby>回<rt>かい</rt></ruby><ruby>答<rt>とう</rt></ruby><ruby>書<rt>しょ</rt></ruby>をいう。", "vi": "Hồ sơ thiết kế (設計図書) là bản vẽ, chỉ dẫn kỹ thuật, văn bản hợp đồng, bản thuyết minh hiện trường và văn bản trả lời câu hỏi về thuyết minh hiện trường."}, {"ja": "<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>代<rt>だい</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>人<rt>にん</rt></ruby>とは，<ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby>を<ruby>取<rt>と</rt></ruby>り<ruby>交<rt>か</rt></ruby>わした<ruby>会<rt>かい</rt></ruby><ruby>社<rt>しゃ</rt></ruby>の<ruby>代<rt>だい</rt></ruby><ruby>理<rt>り</rt></ruby>として，<ruby>任<rt>にん</rt></ruby><ruby>務<rt>む</rt></ruby>を<ruby>代<rt>だい</rt></ruby><ruby>行<rt>こう</rt></ruby>する<ruby>責<rt>せき</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>をいう。", "vi": "Người đại diện hiện trường (現場代理人) là người chịu trách nhiệm thay mặt công ty đã ký hợp đồng để thực hiện nhiệm vụ."}, {"ja": "<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>代<rt>だい</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>人<rt>にん</rt></ruby>，<ruby>監<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>等<rt>とう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>専<rt>せん</rt></ruby><ruby>門<rt>もん</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，これを<ruby>兼<rt>か</rt></ruby>ねることができる。", "vi": "Người đại diện hiện trường, kỹ sư giám sát (監理技術者等) và kỹ sư chuyên môn (専門技術者) có thể kiêm nhiệm lẫn nhau."}, {"ja": "<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>完<rt>かん</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>検<rt>けん</rt></ruby><ruby>査<rt>さ</rt></ruby>において，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>を<ruby>最<rt>さい</rt></ruby><ruby>小<rt>しょう</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>破<rt>は</rt></ruby><ruby>壊<rt>かい</rt></ruby>して<ruby>検<rt>けん</rt></ruby><ruby>査<rt>さ</rt></ruby>することができる。", "vi": "Trong kiểm tra hoàn thành công trình, chủ đầu tư có thể phá huỷ ở mức tối thiểu đối tượng công trình để kiểm tra."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả sai.
(1) Sai: theo Điều 1 của điều khoản mẫu, 設計図書 gồm bản vẽ (図面), chỉ dẫn kỹ thuật (仕様書), bản thuyết minh hiện trường (現場説明書) và văn bản trả lời câu hỏi (質問回答書). Văn bản hợp đồng (契約書) KHÔNG thuộc hồ sơ thiết kế.
(2) Đúng: 現場代理人 thường trú tại hiện trường, thay mặt nhà thầu điều hành và quản lý công trường.
(3) Đúng: Điều 10 cho phép 現場代理人, 監理技術者等 và 専門技術者 kiêm nhiệm.
(4) Đúng: khi cần thiết, chủ đầu tư báo lý do cho nhà thầu và có thể phá huỷ ở mức tối thiểu để kiểm tra (chi phí do nhà thầu chịu).
Từ vựng:
• 約款 (やっかん): Điều khoản (hợp đồng mẫu)
• 設計図書 (せっけいとしょ): Hồ sơ thiết kế
• 現場代理人 (げんばだいりにん): Người đại diện hiện trường
• 兼ねる (かねる): Kiêm nhiệm
• 完成検査 (かんせいけんさ): Kiểm tra hoàn thành',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 44);

-- No.45
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 45, '施工管理',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>は<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>的<rt>てき</rt></ruby>なブロック<ruby>積<rt>づみ</rt></ruby><ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby>の<ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>図<rt>ず</rt></ruby>であるが，ブロック<ruby>積<rt>づみ</rt></ruby><ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby><ruby>各<rt>かく</rt></ruby><ruby>部<rt>ぶ</rt></ruby>の<ruby>名<rt>めい</rt></ruby><ruby>称<rt>しょう</rt></ruby>と<ruby>記<rt>き</rt></ruby><ruby>号<rt>ごう</rt></ruby>の<ruby>表<rt>ひょう</rt></ruby><ruby>記<rt>き</rt></ruby>として2つとも<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Hình dưới là mặt cắt tiêu chuẩn của tường chắn xếp khối bê tông (ブロック積擁壁). Tổ hợp tên gọi và ký hiệu các bộ phận nào sau đây mà CẢ HAI đều THÍCH HỢP?',
  '[{"ja": "<ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby>の<ruby>直<rt>ちょく</rt></ruby><ruby>高<rt>だか</rt></ruby>Ｌ1，<ruby>裏<rt>うら</rt></ruby><ruby>込<rt>ご</rt></ruby>めコンクリートＮ1", "vi": "Chiều cao thẳng đứng của tường L1, bê tông đệm lưng N1"}, {"ja": "<ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby>の<ruby>直<rt>ちょく</rt></ruby><ruby>高<rt>だか</rt></ruby>Ｌ2，<ruby>裏<rt>うら</rt></ruby><ruby>込<rt>ご</rt></ruby>めコンクリートＮ2", "vi": "Chiều cao thẳng đứng của tường L2, bê tông đệm lưng N2"}, {"ja": "<ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby>の<ruby>直<rt>ちょく</rt></ruby><ruby>高<rt>だか</rt></ruby>Ｌ1，<ruby>裏<rt>うら</rt></ruby><ruby>込<rt>ご</rt></ruby>め<ruby>材<rt>ざい</rt></ruby>Ｎ1", "vi": "Chiều cao thẳng đứng của tường L1, vật liệu đệm lưng N1"}, {"ja": "<ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby>の<ruby>直<rt>ちょく</rt></ruby><ruby>高<rt>だか</rt></ruby>Ｌ2，<ruby>裏<rt>うら</rt></ruby><ruby>込<rt>ご</rt></ruby>め<ruby>材<rt>ざい</rt></ruby>Ｎ2", "vi": "Chiều cao thẳng đứng của tường L2, vật liệu đệm lưng N2"}]'::jsonb,
  2,
  'Đáp án (3) là tổ hợp đúng.
• 直高 (chiều cao thẳng đứng) của tường là khoảng cách thẳng đứng từ đỉnh tường đến chân tường (mặt trên móng), tức là L1 — tính cả phần chôn trong đất (根入れ). L2 chỉ đo đến mặt đất phía trước, không phải 直高.
• Phía sau khối xếp có lớp bê tông đệm lưng (裏込めコンクリート) mỏng sát khối — đó là N2; lớp ngoài cùng rộng hơn bằng đá dăm / đá hộc (裏込め材) để thoát nước — đó là N1.
(3) Đúng: L1 = 直高, N1 = 裏込め材.
(1) Sai: N1 là vật liệu đệm lưng, không phải bê tông đệm lưng.
(2) Sai: L2 không phải 直高 (dù N2 là bê tông đệm lưng).
(4) Sai: L2 không phải 直高, và N2 là bê tông đệm lưng chứ không phải vật liệu đệm lưng.
Từ vựng:
• 擁壁 (ようへき): Tường chắn đất
• 直高 (ちょくだか): Chiều cao thẳng đứng
• 裏込めコンクリート (うらごめコンクリート): Bê tông đệm lưng
• 裏込め材 (うらごめざい): Vật liệu đệm lưng (đá dăm, đá hộc)
• 断面図 (だんめんず): Bản vẽ mặt cắt',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R5-1/q45.png'
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 45);

-- No.46
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 46, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>における<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の「<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>名<rt>めい</rt></ruby>」と「<ruby>性<rt>せい</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>表<rt>ひょう</rt></ruby><ruby>示<rt>じ</rt></ruby>」に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。
［<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>名<rt>めい</rt></ruby>］　［<ruby>性<rt>せい</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>表<rt>ひょう</rt></ruby><ruby>示<rt>じ</rt></ruby>］',
  'Trong các tổ hợp "tên máy" và "chỉ tiêu tính năng" của máy xây dựng dưới đây, tổ hợp nào THÍCH HỢP?
［Tên máy］　［Chỉ tiêu tính năng］',
  '[{"ja": "バックホゥ　…　バケット<ruby>質<rt>しつ</rt></ruby><ruby>量<rt>りょう</rt></ruby>（kg）", "vi": "Máy đào gầu nghịch (バックホゥ) … Khối lượng gầu (kg)"}, {"ja": "ダンプトラック　…　<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby><ruby>重<rt>じゅう</rt></ruby><ruby>量<rt>りょう</rt></ruby>（t）", "vi": "Xe ben (ダンプトラック) … Trọng lượng xe (t)"}, {"ja": "クレーン　…　ブーム<ruby>長<rt>ちょう</rt></ruby>（m）", "vi": "Cần trục (クレーン) … Chiều dài cần (m)"}, {"ja": "ブルドーザ　…　<ruby>質<rt>しつ</rt></ruby><ruby>量<rt>りょう</rt></ruby>（t）", "vi": "Máy ủi (ブルドーザ) … Khối lượng (t)"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp đúng.
(4) Đúng: tính năng của máy ủi được biểu thị bằng khối lượng máy (t), vd. máy ủi 21 t.
(1) Sai: máy đào gầu nghịch biểu thị bằng dung tích gầu (バケット容量, m³), vd. 0.8 m³.
(2) Sai: xe ben biểu thị bằng tải trọng chở tối đa (最大積載量, t), vd. xe 10 t.
(3) Sai: cần trục biểu thị bằng tải trọng nâng lớn nhất (最大つり上げ荷重, t).
Từ vựng:
• 性能表示 (せいのうひょうじ): Chỉ tiêu tính năng
• バケット容量 (バケットようりょう): Dung tích gầu
• 最大積載量 (さいだいせきさいりょう): Tải trọng chở tối đa
• 最大つり上げ荷重 (さいだいつりあげかじゅう): Tải trọng nâng lớn nhất
• 質量 (しつりょう): Khối lượng',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 46);

-- No.47
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 47, '施工管理',
  '<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>のための<ruby>事<rt>じ</rt></ruby><ruby>前<rt>ぜん</rt></ruby><ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về khảo sát sơ bộ để lập kế hoạch thi công, mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "<ruby>近<rt>きん</rt></ruby><ruby>隣<rt>りん</rt></ruby><ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby>の<ruby>把<rt>は</rt></ruby><ruby>握<rt>あく</rt></ruby>のため，<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>周<rt>しゅう</rt></ruby><ruby>辺<rt>へん</rt></ruby>の<ruby>状<rt>じょう</rt></ruby><ruby>況<rt>きょう</rt></ruby>，<ruby>近<rt>きん</rt></ruby><ruby>隣<rt>りん</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby>，<ruby>交<rt>こう</rt></ruby><ruby>通<rt>つう</rt></ruby><ruby>量<rt>りょう</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để nắm môi trường lân cận, khảo sát tình trạng xung quanh hiện trường, công trình lân cận, lưu lượng giao thông…"}, {"ja": "<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>の<ruby>把<rt>は</rt></ruby><ruby>握<rt>あく</rt></ruby>のため，<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>所<rt>しょ</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>地<rt>ち</rt></ruby>，<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>と</rt></ruby><ruby>書<rt>しょ</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>仕<rt>し</rt></ruby><ruby>様<rt>よう</rt></ruby><ruby>書<rt>しょ</rt></ruby>の<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để nắm nội dung công việc, khảo sát đất làm văn phòng hiện trường, nội dung hồ sơ thiết kế và chỉ dẫn kỹ thuật…"}, {"ja": "<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>自<rt>し</rt></ruby><ruby>然<rt>ぜん</rt></ruby><ruby>条<rt>じょう</rt></ruby><ruby>件<rt>けん</rt></ruby>の<ruby>把<rt>は</rt></ruby><ruby>握<rt>あく</rt></ruby>のため，<ruby>地<rt>ち</rt></ruby><ruby>質<rt>しつ</rt></ruby>，<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby>，<ruby>湧<rt>ゆう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để nắm điều kiện tự nhiên của hiện trường, khảo sát địa chất, nước ngầm, nước phun trào…"}, {"ja": "<ruby>労<rt>ろう</rt></ruby><ruby>務<rt>む</rt></ruby>，<ruby>資<rt>し</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>把<rt>は</rt></ruby><ruby>握<rt>あく</rt></ruby>のため，<ruby>労<rt>ろう</rt></ruby><ruby>務<rt>む</rt></ruby>の<ruby>供<rt>きょう</rt></ruby><ruby>給<rt>きゅう</rt></ruby>，<ruby>資<rt>し</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>調<rt>ちょう</rt></ruby><ruby>達<rt>たつ</rt></ruby><ruby>先<rt>さき</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để nắm nhân lực, vật tư thiết bị, khảo sát nguồn cung nhân lực, nơi mua sắm vật tư thiết bị…"}]'::jsonb,
  1,
  'Đáp án (2) là mô tả không thích hợp.
(2) Sai: nội dung công việc (工事内容) được nắm qua hồ sơ thiết kế, chỉ dẫn kỹ thuật, điều kiện hợp đồng. Đất làm văn phòng hiện trường (現場事務所用地) thuộc khảo sát điều kiện hiện trường (現場条件) / bố trí công trình tạm, không phải để nắm nội dung công việc.
(1) Đúng: khảo sát môi trường lân cận gồm tình trạng xung quanh, công trình lân cận, giao thông.
(3) Đúng: điều kiện tự nhiên gồm địa chất, nước ngầm, nước phun trào, khí tượng…
(4) Đúng: khảo sát nguồn nhân lực và nơi cung cấp vật tư, thiết bị.
Từ vựng:
• 事前調査 (じぜんちょうさ): Khảo sát sơ bộ
• 施工計画 (せこうけいかく): Kế hoạch thi công
• 現場事務所 (げんばじむしょ): Văn phòng hiện trường
• 湧水 (ゆうすい): Nước phun trào
• 調達 (ちょうたつ): Mua sắm, cung ứng',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 47);

-- No.48
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 48, '施工管理',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するための<ruby>措<rt>そ</rt></ruby><ruby>置<rt>ち</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả sau về biện pháp phòng ngừa nguy hiểm cho người lao động, mô tả nào SAI theo Luật An toàn Vệ sinh Lao động?',
  '[{"ja": "<ruby>橋<rt>きょう</rt></ruby><ruby>梁<rt>りょう</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>間<rt>かん</rt></ruby>20 m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>鋼<rt>こう</rt></ruby><ruby>橋<rt>きょう</rt></ruby>の<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，<ruby>物<rt>ぶっ</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>飛<rt>ひ</rt></ruby><ruby>来<rt>らい</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby>による<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するため，<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>帽<rt>ぼう</rt></ruby>を<ruby>着<rt>ちゃく</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Khi lắp dựng cầu thép có nhịp cầu từ 20 m trở lên, phải đội mũ bảo hộ để phòng nguy hiểm do vật bay hoặc rơi."}, {"ja": "<ruby>明<rt>あか</rt></ruby>り<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，<ruby>物<rt>ぶっ</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>飛<rt>ひ</rt></ruby><ruby>来<rt>らい</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby>による<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するため，<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>帽<rt>ぼう</rt></ruby>を<ruby>着<rt>ちゃく</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Khi đào lộ thiên (明り掘削), phải đội mũ bảo hộ để phòng nguy hiểm do vật bay hoặc rơi."}, {"ja": "<ruby>高<rt>たか</rt></ruby>さ2 m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>箇<rt>か</rt></ruby><ruby>所<rt>しょ</rt></ruby>で<ruby>墜<rt>つい</rt></ruby><ruby>落<rt>らく</rt></ruby>の<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>がある<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>で<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>床<rt>ゆか</rt></ruby>を<ruby>設<rt>もう</rt></ruby>けることが<ruby>困<rt>こん</rt></ruby><ruby>難<rt>なん</rt></ruby>なときは，<ruby>防<rt>ぼう</rt></ruby><ruby>網<rt>もう</rt></ruby>を<ruby>張<rt>は</rt></ruby>り，<ruby>要<rt>よう</rt></ruby><ruby>求<rt>きゅう</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>墜<rt>つい</rt></ruby><ruby>落<rt>らく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>器<rt>き</rt></ruby><ruby>具<rt>ぐ</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Khi làm việc ở nơi cao từ 2 m trở lên có nguy cơ rơi ngã mà khó bố trí sàn thao tác, phải căng lưới chống rơi và sử dụng dụng cụ chống rơi đạt tính năng yêu cầu."}, {"ja": "つり<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>，<ruby>張<rt>はり</rt></ruby><ruby>出<rt>だ</rt></ruby>し<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>た</rt></ruby>て，<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>では，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>要<rt>よう</rt></ruby><ruby>求<rt>きゅう</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>墜<rt>つい</rt></ruby><ruby>落<rt>らく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>器<rt>き</rt></ruby><ruby>具<rt>ぐ</rt></ruby>を<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby>に<ruby>取<rt>と</rt></ruby>り<ruby>付<rt>つ</rt></ruby>けるための<ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>設<rt>もう</rt></ruby>け，かつ，<ruby>要<rt>よう</rt></ruby><ruby>求<rt>きゅう</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>墜<rt>つい</rt></ruby><ruby>落<rt>らく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>器<rt>き</rt></ruby><ruby>具<rt>ぐ</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Khi lắp dựng, tháo dỡ giàn giáo treo, giàn giáo công-xôn, về nguyên tắc phải bố trí thiết bị để móc dụng cụ chống rơi an toàn và sử dụng dụng cụ chống rơi đạt tính năng yêu cầu."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả sai.
(1) Sai: nghĩa vụ đội mũ bảo hộ khi lắp dựng cầu thép áp dụng cho kết cấu cao từ 5 m trở lên hoặc có nhịp cầu (支間) từ 30 m trở lên (Quy tắc An toàn Vệ sinh Lao động Điều 517-10), không phải 20 m.
(2) Đúng: khi đào lộ thiên phải cho người lao động đội mũ bảo hộ phòng vật rơi.
(3) Đúng: chỗ cao ≥ 2 m khó làm sàn thao tác → căng lưới chống rơi (防網) và dùng dụng cụ chống rơi.
(4) Đúng: lắp/tháo giàn giáo treo, giàn giáo công-xôn phải có thiết bị móc dây an toàn và sử dụng dụng cụ chống rơi.
Từ vựng:
• 支間 (しかん): Nhịp (khoảng cách giữa hai gối)
• 保護帽 (ほごぼう): Mũ bảo hộ
• 明り掘削 (あかりくっさく): Đào lộ thiên
• 墜落制止用器具 (ついらくせいしようきぐ): Dụng cụ chống rơi ngã (dây đai an toàn)
• 防網 (ぼうもう): Lưới chống rơi',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 48);

-- No.49
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 49, '施工管理',
  '<ruby>高<rt>たか</rt></ruby>さ5 m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>のコンクリート<ruby>造<rt>ぞう</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>にともなう<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するために<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>行<rt>おこな</rt></ruby>うべき<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả sau về những việc người sử dụng lao động phải thực hiện để phòng nguy hiểm khi phá dỡ công trình bê tông cao từ 5 m trở lên, mô tả nào SAI theo Luật An toàn Vệ sinh Lao động?',
  '[{"ja": "<ruby>強<rt>きょう</rt></ruby><ruby>風<rt>ふう</rt></ruby>，<ruby>大<rt>おお</rt></ruby><ruby>雨<rt>あめ</rt></ruby>，<ruby>大<rt>おお</rt></ruby><ruby>雪<rt>ゆき</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>悪<rt>あく</rt></ruby><ruby>天<rt>てん</rt></ruby><ruby>候<rt>こう</rt></ruby>のため，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>について<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>が<ruby>予<rt>よ</rt></ruby><ruby>想<rt>そう</rt></ruby>されるときは，<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>中<rt>ちゅう</rt></ruby><ruby>止<rt>し</rt></ruby>しなければならない。", "vi": "Khi dự báo nguy hiểm cho việc thi công do thời tiết xấu như gió mạnh, mưa lớn, tuyết lớn, phải dừng công việc đó."}, {"ja": "<ruby>外<rt>がい</rt></ruby><ruby>壁<rt>へき</rt></ruby>，<ruby>柱<rt>はしら</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>引<rt>ひき</rt></ruby><ruby>倒<rt>たお</rt></ruby>し<ruby>等<rt>とう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，<ruby>引<rt>ひき</rt></ruby><ruby>倒<rt>たお</rt></ruby>し<ruby>等<rt>とう</rt></ruby>について<ruby>一<rt>いっ</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>合<rt>あい</rt></ruby><ruby>図<rt>ず</rt></ruby>を<ruby>定<rt>さだ</rt></ruby>め，<ruby>関<rt>かん</rt></ruby><ruby>係<rt>けい</rt></ruby><ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>周<rt>しゅう</rt></ruby><ruby>知<rt>ち</rt></ruby>させなければならない。", "vi": "Khi kéo đổ tường ngoài, cột…, phải quy định tín hiệu thống nhất cho việc kéo đổ và phổ biến cho người lao động liên quan."}, {"ja": "<ruby>器<rt>き</rt></ruby><ruby>具<rt>ぐ</rt></ruby>，<ruby>工<rt>こう</rt></ruby><ruby>具<rt>ぐ</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>上<rt>あ</rt></ruby>げ，<ruby>又<rt>また</rt></ruby>は<ruby>下<rt>お</rt></ruby>ろすときは，つり<ruby>綱<rt>つな</rt></ruby>，つり<ruby>袋<rt>ぶくろ</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>させなければならない。", "vi": "Khi nâng lên hoặc hạ xuống dụng cụ, công cụ…, phải cho người lao động sử dụng dây treo, túi treo…"}, {"ja": "<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>には，<ruby>関<rt>かん</rt></ruby><ruby>係<rt>けい</rt></ruby><ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>外<rt>がい</rt></ruby>の<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>立<rt>たち</rt></ruby><ruby>入<rt>い</rt></ruby>り<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby>を<ruby>明<rt>めい</rt></ruby><ruby>示<rt>じ</rt></ruby>しなければならない。", "vi": "Trong khu vực làm việc, phải chỉ rõ khu vực cho phép người lao động không liên quan được vào."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả sai.
(4) Sai: Quy tắc An toàn Vệ sinh Lao động (Điều 517-15) yêu cầu CẤM người lao động không liên quan vào khu vực làm việc (立入りを禁止), chứ không phải chỉ định khu vực cho phép họ vào.
(1) Đúng: thời tiết xấu có nguy cơ → phải dừng công việc.
(2) Đúng: kéo đổ tường, cột phải định tín hiệu thống nhất và phổ biến cho người liên quan.
(3) Đúng: nâng/hạ dụng cụ phải dùng dây treo, túi treo để tránh rơi.
Từ vựng:
• 解体 (かいたい): Phá dỡ
• 工作物 (こうさくぶつ): Công trình, kết cấu
• 悪天候 (あくてんこう): Thời tiết xấu
• 引倒し (ひきたおし): Kéo đổ
• 立入り禁止 (たちいりきんし): Cấm vào',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 49);

-- No.50
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 50, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>における「<ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>・<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>特<rt>とく</rt></ruby><ruby>性<rt>せい</rt></ruby>」とその「<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>」との<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
［<ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>・<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>特<rt>とく</rt></ruby><ruby>性<rt>せい</rt></ruby>］　［<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>］',
  'Trong các tổ hợp "hạng mục công việc・đặc tính chất lượng" và "phương pháp thí nghiệm" trong quản lý chất lượng công trình xây dựng dưới đây, tổ hợp nào KHÔNG THÍCH HỢP?
［Hạng mục・Đặc tính chất lượng］　［Phương pháp thí nghiệm］',
  '[{"ja": "<ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby>・<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>度<rt>ど</rt></ruby>　…　RI <ruby>計<rt>けい</rt></ruby><ruby>器<rt>き</rt></ruby>による<ruby>乾<rt>かん</rt></ruby><ruby>燥<rt>そう</rt></ruby><ruby>密<rt>みつ</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby>", "vi": "Công tác đất・Độ chặt đắp nền … Đo khối lượng thể tích khô bằng thiết bị RI"}, {"ja": "アスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>工<rt>こう</rt></ruby>・<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby>　…　<ruby>平<rt>へい</rt></ruby><ruby>坦<rt>たん</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>", "vi": "Mặt đường bê tông nhựa・Độ ổn định … Thí nghiệm độ bằng phẳng"}, {"ja": "コンクリート<ruby>工<rt>こう</rt></ruby>・コンクリート<ruby>用<rt>よう</rt></ruby><ruby>骨<rt>こつ</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>粒<rt>りゅう</rt></ruby><ruby>度<rt>ど</rt></ruby>　…　ふるい<ruby>分<rt>わ</rt></ruby>け<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>", "vi": "Công tác bê tông・Thành phần hạt cốt liệu bê tông … Thí nghiệm sàng"}, {"ja": "<ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby>・<ruby>最<rt>さい</rt></ruby><ruby>適<rt>てき</rt></ruby><ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>　…　<ruby>突<rt>つき</rt></ruby><ruby>固<rt>かた</rt></ruby>めによる<ruby>土<rt>つち</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>", "vi": "Công tác đất・Độ ẩm tối ưu … Thí nghiệm đầm nén đất"}]'::jsonb,
  1,
  'Đáp án (2) là tổ hợp không thích hợp.
(2) Sai: độ ổn định (安定度) của hỗn hợp bê tông nhựa được xác định bằng thí nghiệm ổn định Marshall (マーシャル安定度試験). Thí nghiệm độ bằng phẳng (平坦性試験) dùng để kiểm tra độ bằng phẳng mặt đường.
(1) Đúng: độ chặt đắp nền kiểm tra qua khối lượng thể tích khô đo bằng thiết bị RI (đồng vị phóng xạ).
(3) Đúng: thành phần hạt của cốt liệu xác định bằng thí nghiệm sàng.
(4) Đúng: độ ẩm tối ưu xác định bằng thí nghiệm đầm nén đất (突固め試験, tương tự Proctor).
Từ vựng:
• 品質特性 (ひんしつとくせい): Đặc tính chất lượng
• 締固め度 (しめかためど): Độ chặt
• 安定度 (あんていど): Độ ổn định
• 平坦性 (へいたんせい): Độ bằng phẳng
• 最適含水比 (さいてきがんすいひ): Độ ẩm tối ưu',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 50);

-- No.51
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 51, '施工管理',
  'レディーミクストコンクリート（JIS A 5308）の<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả sau về quản lý chất lượng bê tông trộn sẵn (JIS A 5308), mô tả nào KHÔNG THÍCH HỢP?',
  '[{"ja": "スランプ12 cmのコンクリートの<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>で<ruby>許<rt>きょ</rt></ruby><ruby>容<rt>よう</rt></ruby>されるスランプの<ruby>上<rt>じょう</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>値<rt>ち</rt></ruby>は，14.5 cmである。", "vi": "Với bê tông có độ sụt 12 cm, giá trị trên cho phép của độ sụt trong kết quả thí nghiệm là 14.5 cm."}, {"ja": "<ruby>空<rt>くう</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>量<rt>りょう</rt></ruby>5.0％のコンクリートの<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>で<ruby>許<rt>きょ</rt></ruby><ruby>容<rt>よう</rt></ruby>される<ruby>空<rt>くう</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>量<rt>りょう</rt></ruby>の<ruby>下<rt>か</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>値<rt>ち</rt></ruby>は，3.5％である。", "vi": "Với bê tông có hàm lượng khí 5.0 %, giá trị dưới cho phép của hàm lượng khí trong kết quả thí nghiệm là 3.5 %."}, {"ja": "<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>項<rt>こう</rt></ruby><ruby>目<rt>もく</rt></ruby>は，<ruby>質<rt>しつ</rt></ruby><ruby>量<rt>りょう</rt></ruby>，スランプ，<ruby>空<rt>くう</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>量<rt>りょう</rt></ruby>，<ruby>塩<rt>えん</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>物<rt>ぶつ</rt></ruby><ruby>含<rt>がん</rt></ruby><ruby>有<rt>ゆう</rt></ruby><ruby>量<rt>りょう</rt></ruby>である。", "vi": "Các hạng mục quản lý chất lượng là khối lượng, độ sụt, hàm lượng khí, hàm lượng clorua."}, {"ja": "レディーミクストコンクリートの<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>検<rt>けん</rt></ruby><ruby>査<rt>さ</rt></ruby>は，<ruby>荷<rt>に</rt></ruby><ruby>卸<rt>おろ</rt></ruby>し<ruby>地<rt>ち</rt></ruby><ruby>点<rt>てん</rt></ruby>で<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Kiểm tra chất lượng bê tông trộn sẵn được thực hiện tại điểm dỡ hàng."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả không thích hợp.
(3) Sai: các hạng mục kiểm tra chất lượng theo JIS A 5308 là cường độ (強度), độ sụt (hoặc độ chảy sụt), hàm lượng khí và hàm lượng clorua. "Khối lượng" (質量) không phải hạng mục kiểm tra.
(1) Đúng: độ sụt 8～18 cm có sai số cho phép ±2.5 cm → 12 + 2.5 = 14.5 cm.
(2) Đúng: sai số cho phép của hàm lượng khí là ±1.5 % → 5.0 − 1.5 = 3.5 %.
(4) Đúng: kiểm tra chất lượng bê tông trộn sẵn thực hiện tại điểm dỡ hàng (荷卸し地点).
Từ vựng:
• レディーミクストコンクリート: Bê tông trộn sẵn (bê tông thương phẩm)
• スランプ: Độ sụt
• 空気量 (くうきりょう): Hàm lượng khí
• 塩化物含有量 (えんかぶつがんゆうりょう): Hàm lượng clorua
• 荷卸し地点 (におろしちてん): Điểm dỡ hàng',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 51);

-- No.52
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 52, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>における<ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả sau về biện pháp bảo vệ môi trường trong thi công xây dựng, mô tả nào THÍCH HỢP?',
  '[{"ja": "<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>や<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>の<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>では，<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>や<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>の<ruby>絶<rt>ぜっ</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>値<rt>ち</rt></ruby>を<ruby>下<rt>さ</rt></ruby>げること<ruby>及<rt>およ</rt></ruby>び<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>の<ruby>延<rt>えん</rt></ruby><ruby>伸<rt>しん</rt></ruby>を<ruby>検<rt>けん</rt></ruby><ruby>討<rt>とう</rt></ruby>する。", "vi": "Trong biện pháp chống ồn và rung, xem xét giảm trị số tuyệt đối của tiếng ồn, rung và kéo dài thời gian phát sinh."}, {"ja": "<ruby>造<rt>ぞう</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>等<rt>など</rt></ruby>の<ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>にともなう<ruby>土<rt>つち</rt></ruby>ぼこりの<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>には，アスファルトによる<ruby>被<rt>ひ</rt></ruby><ruby>覆<rt>ふく</rt></ruby><ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby>が<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>である。", "vi": "Biện pháp chống bụi đất trong công tác đất như san lấp mặt bằng thường là phủ bảo dưỡng bằng nhựa đường."}, {"ja": "<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>の<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>には，<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>源<rt>げん</rt></ruby>での<ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>，<ruby>伝<rt>でん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby><ruby>経<rt>けい</rt></ruby><ruby>路<rt>ろ</rt></ruby>での<ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>，<ruby>受<rt>じゅ</rt></ruby><ruby>音<rt>おん</rt></ruby><ruby>点<rt>てん</rt></ruby>での<ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>があるが，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>では<ruby>受<rt>じゅ</rt></ruby><ruby>音<rt>おん</rt></ruby><ruby>点<rt>てん</rt></ruby>での<ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>が<ruby>広<rt>ひろ</rt></ruby>く<ruby>行<rt>おこな</rt></ruby>われる。", "vi": "Biện pháp chống ồn có biện pháp tại nguồn phát, trên đường truyền và tại điểm tiếp nhận; trong xây dựng, biện pháp tại điểm tiếp nhận được áp dụng rộng rãi."}, {"ja": "<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby><ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>の<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>や<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>の<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>のためには，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>付<rt>ふ</rt></ruby><ruby>近<rt>きん</rt></ruby>の<ruby>状<rt>じょう</rt></ruby><ruby>況<rt>きょう</rt></ruby>によって，<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>に<ruby>応<rt>おう</rt></ruby>じ<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby><ruby>速<rt>そく</rt></ruby><ruby>度<rt>ど</rt></ruby>に<ruby>制<rt>せい</rt></ruby><ruby>限<rt>げん</rt></ruby>を<ruby>加<rt>くわ</rt></ruby>える。", "vi": "Để chống ồn và rung của xe vận chuyển, tuỳ tình trạng đường và khu vực lân cận, khi cần thiết hạn chế tốc độ chạy xe."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả thích hợp.
(4) Đúng: tuỳ tình trạng đường và khu dân cư, hạn chế tốc độ xe vận chuyển để giảm ồn, rung.
(1) Sai: phải xem xét giảm trị số tuyệt đối và RÚT NGẮN (短縮) thời gian phát sinh ồn, rung, không phải kéo dài.
(2) Sai: chống bụi đất trong công tác đất thường là tưới nước (散水), phủ bạt, trồng cỏ…; phủ nhựa đường không phải biện pháp phổ biến.
(3) Sai: trong xây dựng, biện pháp tại nguồn phát (発生源対策:dùng máy ít ồn, phương pháp thi công ít ồn) được áp dụng rộng rãi nhất.
Từ vựng:
• 環境保全 (かんきょうほぜん): Bảo vệ môi trường
• 騒音 (そうおん): Tiếng ồn
• 振動 (しんどう): Rung động
• 発生源 (はっせいげん): Nguồn phát sinh
• 受音点 (じゅおんてん): Điểm tiếp nhận âm',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 52);

-- No.53
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 53, '施工管理',
  '「<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>に<ruby>係<rt>かか</rt></ruby>る<ruby>資<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>再<rt>さい</rt></ruby><ruby>資<rt>し</rt></ruby><ruby>源<rt>げん</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>等<rt>とう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>法<rt>ほう</rt></ruby><ruby>律<rt>りつ</rt></ruby>」（<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby>リサイクル<ruby>法<rt>ほう</rt></ruby>）に<ruby>定<rt>さだ</rt></ruby>められている<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>資<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>するもの</strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Vật liệu nào sau đây THUỘC "vật liệu xây dựng đặc định" (特定建設資材) quy định trong "Luật về tái chế vật liệu trong công trình xây dựng" (Luật Tái chế Xây dựng)?',
  '[{"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>土<rt>ど</rt></ruby>", "vi": "Đất đào phát sinh từ xây dựng"}, {"ja": "<ruby>廃<rt>はい</rt></ruby>プラスチック", "vi": "Nhựa phế thải"}, {"ja": "コンクリート", "vi": "Bê tông"}, {"ja": "ガラス<ruby>類<rt>るい</rt></ruby>", "vi": "Các loại thuỷ tinh"}]'::jsonb,
  2,
  'Đáp án (3) là vật liệu thuộc nhóm đặc định.
Vật liệu xây dựng đặc định theo Luật Tái chế Xây dựng gồm 4 loại: bê tông; vật liệu gồm bê tông và sắt thép; gỗ; bê tông nhựa (アスファルト・コンクリート).
(3) Đúng: bê tông là vật liệu xây dựng đặc định.
(1) Sai: đất đào phát sinh (建設発生土) không phải chất thải, không thuộc vật liệu đặc định (là tài nguyên tái sử dụng theo Luật Thúc đẩy Sử dụng Tài nguyên).
(2) Sai: nhựa phế thải không thuộc 4 loại trên.
(4) Sai: thuỷ tinh không thuộc 4 loại trên.
Từ vựng:
• 特定建設資材 (とくていけんせつしざい): Vật liệu xây dựng đặc định
• 再資源化 (さいしげんか): Tái chế (tái tạo tài nguyên)
• 建設発生土 (けんせつはっせいど): Đất đào phát sinh từ xây dựng
• 廃プラスチック (はいプラスチック): Nhựa phế thải
• 建設リサイクル法 (けんせつリサイクルほう): Luật Tái chế Xây dựng',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 53);

-- No.54
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 54, '施工管理',
  '<ruby>公<rt>こう</rt></ruby><ruby>共<rt>きょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>における<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>台<rt>だい</rt></ruby><ruby>帳<rt>ちょう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①〜④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>正<rt>ただ</rt></ruby>しいものの<ruby>数<rt>かず</rt></ruby></strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
①<ruby>公<rt>こう</rt></ruby><ruby>共<rt>きょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>を<ruby>受<rt>じゅ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby>した<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が，<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby>を<ruby>締<rt>てい</rt></ruby><ruby>結<rt>けつ</rt></ruby>するときは，その<ruby>金<rt>きん</rt></ruby><ruby>額<rt>がく</rt></ruby>にかかわらず，<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>台<rt>だい</rt></ruby><ruby>帳<rt>ちょう</rt></ruby>を<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>し，その<ruby>写<rt>うつ</rt></ruby>しを<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>に<ruby>提<rt>てい</rt></ruby><ruby>出<rt>しゅつ</rt></ruby>するものとする。
②<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby>は，<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>引<rt>ひき</rt></ruby><ruby>渡<rt>わた</rt></ruby>しをした<ruby>時<rt>とき</rt></ruby>から20 <ruby>年<rt>ねん</rt></ruby><ruby>間<rt>かん</rt></ruby>は<ruby>保<rt>ほ</rt></ruby><ruby>存<rt>ぞん</rt></ruby>しなければならない。
③<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>された<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>関<rt>かん</rt></ruby><ruby>係<rt>けい</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>公<rt>こう</rt></ruby><ruby>衆<rt>しゅう</rt></ruby>が<ruby>見<rt>み</rt></ruby>やすい<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>に<ruby>掲<rt>かか</rt></ruby>げなければならない。
④<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>は，<ruby>請<rt>う</rt></ruby>け<ruby>負<rt>お</rt></ruby>った<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>を<ruby>再<rt>さい</rt></ruby><ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby>に<ruby>出<rt>だ</rt></ruby>すときは，<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>台<rt>だい</rt></ruby><ruby>帳<rt>ちょう</rt></ruby>に<ruby>記<rt>き</rt></ruby><ruby>載<rt>さい</rt></ruby>する<ruby>再<rt>さい</rt></ruby><ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>人<rt>にん</rt></ruby>の<ruby>名<rt>めい</rt></ruby><ruby>称<rt>しょう</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>通<rt>つう</rt></ruby><ruby>知<rt>ち</rt></ruby>しなければならない。',
  'Trong 4 mô tả ①～④ dưới đây về sổ thể chế thi công (施工体制台帳) và sơ đồ hệ thống thi công (施工体系図) trong công trình công cộng, SỐ mô tả ĐÚNG theo Luật Kinh doanh Xây dựng là bao nhiêu?
① Khi nhà thầu xây dựng nhận công trình công cộng ký hợp đồng thầu phụ, bất kể giá trị bao nhiêu, phải lập sổ thể chế thi công và nộp bản sao cho nhà thầu phụ.
② Sơ đồ hệ thống thi công phải được lưu giữ 20 năm kể từ khi bàn giao công trình.
③ Sơ đồ hệ thống thi công đã lập phải được treo ở nơi những người liên quan đến công trình và công chúng dễ nhìn thấy.
④ Khi nhà thầu phụ giao lại phần việc đã nhận cho thầu phụ cấp dưới, phải thông báo cho chủ đầu tư tên… của thầu phụ cấp dưới để ghi vào sổ thể chế thi công.',
  '[{"ja": "1つ", "vi": "1"}, {"ja": "2つ", "vi": "2"}, {"ja": "3つ", "vi": "3"}, {"ja": "4つ", "vi": "4"}]'::jsonb,
  0,
  'Đáp án (1): chỉ có 1 mô tả đúng (③).
① Sai: với công trình công cộng, khi ký hợp đồng thầu phụ thì bất kể giá trị đều phải lập sổ thể chế thi công, nhưng bản sao phải nộp cho CHỦ ĐẦU TƯ (発注者), không phải cho nhà thầu phụ.
② Sai: sơ đồ hệ thống thi công là một trong các tài liệu kinh doanh phải lưu giữ 10 năm kể từ khi bàn giao, không phải 20 năm.
③ Đúng: với công trình công cộng, sơ đồ hệ thống thi công phải treo ở nơi người liên quan công trình và công chúng dễ nhìn thấy.
④ Sai: nhà thầu phụ giao lại việc phải thông báo tên thầu phụ cấp dưới… cho nhà thầu chính đã lập sổ (元請の特定建設業者), không phải cho chủ đầu tư.
Từ vựng:
• 施工体制台帳 (せこうたいせいだいちょう): Sổ thể chế thi công
• 施工体系図 (せこうたいけいず): Sơ đồ hệ thống thi công
• 下請負人 (したうけおいにん): Nhà thầu phụ
• 再下請 (さいしたうけ): Thầu phụ lại (cấp dưới)
• 保存 (ほぞん): Lưu giữ',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 54);

-- No.55
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 55, '施工管理',
  'ダンプトラックを<ruby>用<rt>もち</rt></ruby>いて<ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>（<ruby>粘<rt>ねん</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>土<rt>ど</rt></ruby>）を<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby>する<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>に，<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>当<rt>あ</rt></ruby>たり<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>量<rt>りょう</rt></ruby>（<ruby>地<rt>じ</rt></ruby><ruby>山<rt>やま</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>量<rt>りょう</rt></ruby>）Q（$\mathrm{m^3}$/h）を<ruby>算<rt>さん</rt></ruby><ruby>出<rt>しゅつ</rt></ruby>する<ruby>計<rt>けい</rt></ruby><ruby>算<rt>さん</rt></ruby><ruby>式<rt>しき</rt></ruby>として<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の［　］の［イ］〜［ニ］に<ruby>当<rt>あ</rt></ruby>てはまる<ruby>数<rt>すう</rt></ruby><ruby>値<rt>ち</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
・ダンプトラックの<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>当<rt>あ</rt></ruby>たり<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>量<rt>りょう</rt></ruby>Ｑ（$\mathrm{m^3}$/h）
$$Q = \frac{\text{［イ］} \times \text{［ロ］} \times E}{\text{［ハ］}} \times 60 = \text{［ニ］}\ \mathrm{m^3/h}$$
ｑ：1<ruby>回<rt>かい</rt></ruby><ruby>当<rt>あ</rt></ruby>たりの<ruby>積<rt>せき</rt></ruby><ruby>載<rt>さい</rt></ruby><ruby>量<rt>りょう</rt></ruby>（7 $\mathrm{m^3}$）
ｆ：<ruby>土<rt>ど</rt></ruby><ruby>量<rt>りょう</rt></ruby><ruby>換<rt>かん</rt></ruby><ruby>算<rt>さん</rt></ruby><ruby>係<rt>けい</rt></ruby><ruby>数<rt>すう</rt></ruby>＝1/L（<ruby>土<rt>ど</rt></ruby><ruby>量<rt>りょう</rt></ruby>の<ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>率<rt>りつ</rt></ruby> L＝1.25）
Ｅ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>効<rt>こう</rt></ruby><ruby>率<rt>りつ</rt></ruby>（0.9）
Cm：サイクルタイム（24 <ruby>分<rt>ふん</rt></ruby>）',
  'Khi dùng xe ben vận chuyển đất (đất dính), tổ hợp số liệu điền vào các ô ［イ］～［ニ］ trong công thức tính năng suất giờ (tính theo đất nguyên thổ) $Q$ ($\mathrm{m^3}$/h) dưới đây, tổ hợp nào ĐÚNG?
$$Q = \frac{\text{［イ］} \times \text{［ロ］} \times E}{\text{［ハ］}} \times 60 = \text{［ニ］}\ \mathrm{m^3/h}$$
q: khối lượng chở mỗi chuyến (7 $\mathrm{m^3}$)
f: hệ số quy đổi khối lượng đất = 1/L (hệ số thay đổi thể tích đất L = 1.25)
E: hiệu suất làm việc (0.9)
Cm: thời gian chu kỳ (24 phút)',
  '[{"ja": "イ：24　ロ：1.25　ハ：7　ニ：231.4", "vi": "(イ) 24　(ロ) 1.25　(ハ) 7　(ニ) 231.4"}, {"ja": "イ：7　ロ：0.8　ハ：24　ニ：12.6", "vi": "(イ) 7　(ロ) 0.8　(ハ) 24　(ニ) 12.6"}, {"ja": "イ：24　ロ：0.8　ハ：7　ニ：148.1", "vi": "(イ) 24　(ロ) 0.8　(ハ) 7　(ニ) 148.1"}, {"ja": "イ：7　ロ：1.25　ハ：24　ニ：19.7", "vi": "(イ) 7　(ロ) 1.25　(ハ) 24　(ニ) 19.7"}]'::jsonb,
  1,
  'Đáp án (2) là tổ hợp đúng.
Công thức năng suất giờ của xe ben: $Q = \frac{q \times f \times E}{C_m} \times 60$.
(イ) = q = 7 $\mathrm{m^3}$.
(ロ) = f = 1/L = 1/1.25 = 0.8 (đổi từ đất tơi chở trên xe về thể tích đất nguyên thổ).
(ハ) = Cm = 24 phút (thời gian chu kỳ nằm ở mẫu số; × 60 để đổi phút sang giờ).
(ニ) = $\frac{7 \times 0.8 \times 0.9}{24} \times 60 = \frac{5.04}{24} \times 60 = 12.6\ \mathrm{m^3/h}$.
(1), (3) Sai: đặt Cm = 24 lên tử số và q = 7 xuống mẫu số là sai vị trí.
(4) Sai: dùng f = L = 1.25 thay vì 1/L → 7 × 1.25 × 0.9 / 24 × 60 ≈ 19.7, sai.
Từ vựng:
• 作業量 (さぎょうりょう): Năng suất (khối lượng công việc)
• 地山土量 (じやまどりょう): Khối lượng đất nguyên thổ
• 積載量 (せきさいりょう): Khối lượng chở
• 土量換算係数 (どりょうかんさんけいすう): Hệ số quy đổi khối lượng đất
• サイクルタイム: Thời gian chu kỳ',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 55);

-- No.56
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 56, '施工管理',
  '<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①〜④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもののみを<ruby>全<rt>すべ</rt></ruby>てあげている<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せ</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
①<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>式<rt>しき</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>には，バーチャート，グラフ<ruby>式<rt>しき</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>，<ruby>出<rt>で</rt></ruby><ruby>来<rt>き</rt></ruby><ruby>高<rt>だか</rt></ruby><ruby>累<rt>るい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>とがある。
②バーチャートは，<ruby>図<rt>ず</rt></ruby>1のように<ruby>縦<rt>たて</rt></ruby><ruby>軸<rt>じく</rt></ruby>に<ruby>日<rt>にっ</rt></ruby><ruby>数<rt>すう</rt></ruby>をとり，<ruby>横<rt>よこ</rt></ruby><ruby>軸<rt>じく</rt></ruby>にその<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>に<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>な<ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby>を<ruby>棒<rt>ぼう</rt></ruby><ruby>線<rt>せん</rt></ruby>で<ruby>表<rt>あらわ</rt></ruby>す。
③グラフ<ruby>式<rt>しき</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>は，<ruby>図<rt>ず</rt></ruby>2のように<ruby>出<rt>で</rt></ruby><ruby>来<rt>き</rt></ruby><ruby>高<rt>だか</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>量<rt>りょう</rt></ruby><ruby>比<rt>ひ</rt></ruby><ruby>率<rt>りつ</rt></ruby>を<ruby>縦<rt>たて</rt></ruby><ruby>軸<rt>じく</rt></ruby>にとり，<ruby>日<rt>にっ</rt></ruby><ruby>数<rt>すう</rt></ruby>を<ruby>横<rt>よこ</rt></ruby><ruby>軸<rt>じく</rt></ruby>にとって<ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>ごとの<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>を<ruby>斜<rt>しゃ</rt></ruby><ruby>線<rt>せん</rt></ruby>で<ruby>表<rt>あらわ</rt></ruby>す。
④<ruby>出<rt>で</rt></ruby><ruby>来<rt>き</rt></ruby><ruby>高<rt>だか</rt></ruby><ruby>累<rt>るい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>は，<ruby>図<rt>ず</rt></ruby>3のように<ruby>縦<rt>たて</rt></ruby><ruby>軸<rt>じく</rt></ruby>に<ruby>出<rt>で</rt></ruby><ruby>来<rt>き</rt></ruby><ruby>高<rt>だか</rt></ruby><ruby>比<rt>ひ</rt></ruby><ruby>率<rt>りつ</rt></ruby>をとり<ruby>横<rt>よこ</rt></ruby><ruby>軸<rt>じく</rt></ruby>に<ruby>工<rt>こう</rt></ruby><ruby>期<rt>き</rt></ruby>をとって，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>出<rt>で</rt></ruby><ruby>来<rt>き</rt></ruby><ruby>高<rt>だか</rt></ruby><ruby>比<rt>ひ</rt></ruby><ruby>率<rt>りつ</rt></ruby>の<ruby>累<rt>るい</rt></ruby><ruby>計<rt>けい</rt></ruby>を<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>で<ruby>表<rt>あらわ</rt></ruby>す。',
  'Trong 4 mô tả ①～④ dưới đây về các bảng tiến độ dùng trong quản lý tiến độ (xem hình dưới), tổ hợp nào liệt kê ĐẦY ĐỦ và CHỈ các mô tả THÍCH HỢP?
① Bảng tiến độ dạng đường cong gồm có biểu đồ thanh ngang (バーチャート), bảng tiến độ dạng đồ thị và đường cong sản lượng luỹ kế.
② Biểu đồ thanh ngang, như Hình 1, lấy số ngày ở trục tung và biểu thị khoảng cách cần thiết của công trình bằng đoạn thẳng ở trục hoành.
③ Bảng tiến độ dạng đồ thị, như Hình 2, lấy sản lượng hoặc tỷ lệ khối lượng công việc ở trục tung, số ngày ở trục hoành, và biểu thị tiến độ từng hạng mục bằng đường xiên.
④ Đường cong sản lượng luỹ kế, như Hình 3, lấy tỷ lệ sản lượng ở trục tung, thời gian thi công ở trục hoành, và biểu thị luỹ kế tỷ lệ sản lượng của toàn công trình bằng đường cong.',
  '[{"ja": "①②", "vi": "①②"}, {"ja": "②③", "vi": "②③"}, {"ja": "③④", "vi": "③④"}, {"ja": "①④", "vi": "①④"}]'::jsonb,
  2,
  'Đáp án (3): ③ và ④ thích hợp.
① Sai: biểu đồ thanh ngang (バーチャート) là bảng tiến độ dạng thanh, không phải dạng đường cong. Bảng tiến độ dạng đường cong gồm bảng dạng đồ thị (グラフ式工程表), đường cong sản lượng luỹ kế (出来高累計曲線) và đường cong chuối (バナナ曲線).
② Sai: Hình 1 (trục tung số ngày, trục hoành khoảng cách) là bảng tiến độ dạng đường xiên (斜線式工程表), dùng cho công trình tuyến như đường, hầm. Biểu đồ thanh ngang lấy hạng mục công việc ở trục tung và số ngày ở trục hoành.
③ Đúng: bảng dạng đồ thị — trục tung là tỷ lệ sản lượng, trục hoành là ngày, mỗi hạng mục là một đường xiên.
④ Đúng: đường cong sản lượng luỹ kế thường có dạng chữ S (S字カーブ) là lý tưởng.
Từ vựng:
• 工程表 (こうていひょう): Bảng tiến độ
• 出来高 (できだか): Sản lượng (khối lượng hoàn thành)
• 累計曲線 (るいけいきょくせん): Đường cong luỹ kế
• 縦軸 (たてじく): Trục tung
• 横軸 (よこじく): Trục hoành',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R5-1/q56.png'
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 56);

-- No.57
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 57, '施工管理',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>のネットワーク<ruby>式<rt>しき</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>について<ruby>記<rt>き</rt></ruby><ruby>載<rt>さい</rt></ruby>している<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］の［イ］〜［ニ］に<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。ただし，<ruby>図<rt>ず</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>のイベント<ruby>間<rt>かん</rt></ruby>のＡ〜Ｇは<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>，<ruby>数<rt>すう</rt></ruby><ruby>字<rt>じ</rt></ruby>は<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>日<rt>にっ</rt></ruby><ruby>数<rt>すう</rt></ruby>を<ruby>表<rt>あらわ</rt></ruby>す。
・［イ］<ruby>及<rt>およ</rt></ruby>び［ロ］は，クリティカルパス<ruby>上<rt>じょう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>である。
・<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｆが［ハ］<ruby>遅<rt>ち</rt></ruby><ruby>延<rt>えん</rt></ruby>しても，<ruby>全<rt>ぜん</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>期<rt>き</rt></ruby>に<ruby>影<rt>えい</rt></ruby><ruby>響<rt>きょう</rt></ruby>はない。
・この<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>期<rt>き</rt></ruby>は，［ニ］である。',
  'Về bảng tiến độ dạng mạng (ネットワーク式工程表) ở hình dưới, tổ hợp từ ngữ điền vào các ô ［イ］～［ニ］ trong đoạn văn sau, tổ hợp nào ĐÚNG? Biết rằng A～G giữa các sự kiện là các công việc, con số là số ngày thực hiện.
・［イ］ và ［ロ］ là các công việc nằm trên đường găng (クリティカルパス).
・Dù công việc F chậm ［ハ］ thì cũng không ảnh hưởng đến tổng thời gian thi công.
・Tổng thời gian thi công của tiến độ này là ［ニ］.',
  '[{"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｃ　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｄ　ハ：1<ruby>日<rt>にち</rt></ruby>　ニ：23 <ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "(イ) Công việc C　(ロ) Công việc D　(ハ) 1 ngày　(ニ) 23 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｃ　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｅ　ハ：1<ruby>日<rt>にち</rt></ruby>　ニ：23 <ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "(イ) Công việc C　(ロ) Công việc E　(ハ) 1 ngày　(ニ) 23 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｂ　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｅ　ハ：2<ruby>日<rt>にち</rt></ruby>　ニ：22 <ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "(イ) Công việc B　(ロ) Công việc E　(ハ) 2 ngày　(ニ) 22 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｂ　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｄ　ハ：2<ruby>日<rt>にち</rt></ruby>　ニ：22 <ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "(イ) Công việc B　(ロ) Công việc D　(ハ) 2 ngày　(ニ) 22 ngày"}]'::jsonb,
  1,
  'Đáp án (2) là tổ hợp đúng.
Tính thời điểm bắt đầu sớm nhất của từng sự kiện:
• ① = A = 5
• ② = 5 + B(5) = 10
• ③ = max(5 + C(6) = 11, ② qua công việc ảo = 10) = 11
• ④ = 11 + F(7) = 18
• ⑤ = max(10 + D(4) = 14, 11 + E(8) = 19, ④ qua công việc ảo = 18) = 19
• ⑥ = 19 + G(4) = 23
Đường găng: A → C → E → G = 5 + 6 + 8 + 4 = 23 ngày → (イ) C, (ロ) E, (ニ) 23 ngày.
Công việc F: đường A→C→F→G = 5 + 6 + 7 + 4 = 22 ngày → thời gian dự trữ của F = 23 − 22 = 1 ngày → (ハ) 1 ngày.
(1) Sai: D không nằm trên đường găng (đường A→B→D→G chỉ 18 ngày).
(3), (4) Sai: B không nằm trên đường găng, và tổng thời gian là 23 ngày.
Từ vựng:
• ネットワーク式工程表 (ネットワークしきこうていひょう): Bảng tiến độ dạng mạng
• クリティカルパス: Đường găng
• 作業日数 (さぎょうにっすう): Số ngày thực hiện công việc
• 遅延 (ちえん): Chậm trễ
• 工期 (こうき): Thời gian thi công',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R5-1/q57.png'
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 57);

-- No.58
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 58, '施工管理',
  '<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①〜④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なものの<ruby>数<rt>かず</rt></ruby></strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
①<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>を<ruby>組<rt>く</rt></ruby>み<ruby>立<rt>た</rt></ruby>てるときは，<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>たて</rt></ruby><ruby>図<rt>ず</rt></ruby>を<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>し，かつ，この<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>たて</rt></ruby><ruby>図<rt>ず</rt></ruby>により<ruby>組<rt>く</rt></ruby>み<ruby>立<rt>た</rt></ruby>てなければならない。
②<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>は，<ruby>著<rt>いちじる</rt></ruby>しい<ruby>損<rt>そん</rt></ruby><ruby>傷<rt>しょう</rt></ruby>，<ruby>変<rt>へん</rt></ruby><ruby>形<rt>けい</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>腐<rt>ふ</rt></ruby><ruby>食<rt>しょく</rt></ruby>があるものは，<ruby>補<rt>ほ</rt></ruby><ruby>修<rt>しゅう</rt></ruby>して<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>しなければならない。
③<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby>の<ruby>形<rt>けい</rt></ruby><ruby>状<rt>じょう</rt></ruby>，コンクリートの<ruby>打<rt>だ</rt></ruby><ruby>設<rt>せつ</rt></ruby>の<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>等<rt>など</rt></ruby>に<ruby>応<rt>おう</rt></ruby>じた<ruby>堅<rt>けん</rt></ruby><ruby>固<rt>ご</rt></ruby>な<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>のものでなければならない。
④<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>は，<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>たて</rt></ruby><ruby>等<rt>とう</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>直<rt>ちょく</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>指<rt>し</rt></ruby><ruby>揮<rt>き</rt></ruby>しなければならない。',
  'Trong 4 mô tả ①～④ dưới đây về hệ chống đỡ ván khuôn (型枠支保工), SỐ mô tả THÍCH HỢP là bao nhiêu?
① Khi lắp dựng hệ chống đỡ ván khuôn, phải lập bản vẽ lắp dựng và lắp dựng theo đúng bản vẽ đó.
② Vật liệu dùng cho hệ chống đỡ ván khuôn nếu có hư hỏng, biến dạng hoặc ăn mòn nghiêm trọng thì phải sửa chữa rồi mới sử dụng.
③ Hệ chống đỡ ván khuôn phải có kết cấu vững chắc phù hợp với hình dạng ván khuôn, phương pháp đổ bê tông…
④ Công tác hệ chống đỡ ván khuôn phải do người phụ trách công tác lắp dựng hệ chống đỡ ván khuôn trực tiếp chỉ huy.',
  '[{"ja": "1つ", "vi": "1"}, {"ja": "2つ", "vi": "2"}, {"ja": "3つ", "vi": "3"}, {"ja": "4つ", "vi": "4"}]'::jsonb,
  2,
  'Đáp án (3): có 3 mô tả thích hợp (①, ③, ④).
① Đúng: Quy tắc An toàn Vệ sinh Lao động yêu cầu lập bản vẽ lắp dựng (組立図) và lắp theo bản vẽ đó.
② Sai: vật liệu có hư hỏng, biến dạng hoặc ăn mòn nghiêm trọng thì KHÔNG ĐƯỢC SỬ DỤNG (使用してはならない), không phải sửa chữa để dùng.
③ Đúng: hệ chống đỡ phải có kết cấu vững chắc phù hợp hình dạng ván khuôn và phương pháp đổ bê tông.
④ Đúng: người phụ trách công tác (作業主任者) quyết định phương pháp làm việc và trực tiếp chỉ huy công việc.
Từ vựng:
• 型枠支保工 (かたわくしほこう): Hệ chống đỡ ván khuôn
• 組立図 (くみたてず): Bản vẽ lắp dựng
• 損傷 (そんしょう): Hư hỏng
• 腐食 (ふしょく): Ăn mòn
• 作業主任者 (さぎょうしゅにんしゃ): Người phụ trách công tác',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 58);

-- No.59
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 59, '施工管理',
  '<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いた<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>において，<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>行<rt>おこな</rt></ruby>うべき<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①〜④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>正<rt>ただ</rt></ruby>しいものの<ruby>数<rt>かず</rt></ruby></strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
①<ruby>岩<rt>がん</rt></ruby><ruby>石<rt>せき</rt></ruby>の<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>等<rt>とう</rt></ruby>により<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>が<ruby>生<rt>しょう</rt></ruby>ずるおそれのある<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>で<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は，<ruby>堅<rt>けん</rt></ruby><ruby>固<rt>ご</rt></ruby>なヘッドガードを<ruby>装<rt>そう</rt></ruby><ruby>備<rt>び</rt></ruby>した<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>させなければならない。
②<ruby>転<rt>てん</rt></ruby><ruby>倒<rt>とう</rt></ruby>や<ruby>転<rt>てん</rt></ruby><ruby>落<rt>らく</rt></ruby>により<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>が<ruby>生<rt>しょう</rt></ruby>ずるおそれのある<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>では，<ruby>転<rt>てん</rt></ruby><ruby>倒<rt>とう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>を<ruby>有<rt>ゆう</rt></ruby>し，かつ，シートベルトを<ruby>備<rt>そな</rt></ruby>えたもの<ruby>以<rt>い</rt></ruby><ruby>外<rt>がい</rt></ruby>の<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>しないように<ruby>努<rt>つと</rt></ruby>めなければならない。
③<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>修<rt>しゅう</rt></ruby><ruby>理<rt>り</rt></ruby>やアタッチメントの<ruby>装<rt>そう</rt></ruby><ruby>着<rt>ちゃく</rt></ruby>や<ruby>取<rt>と</rt></ruby>り<ruby>外<rt>はず</rt></ruby>しを<ruby>行<rt>おこな</rt></ruby>う<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>指<rt>し</rt></ruby><ruby>揮<rt>き</rt></ruby><ruby>者<rt>しゃ</rt></ruby>を<ruby>定<rt>さだ</rt></ruby>め，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>手<rt>て</rt></ruby><ruby>順<rt>じゅん</rt></ruby>を<ruby>決<rt>き</rt></ruby>めさせるとともに，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>指<rt>し</rt></ruby><ruby>揮<rt>き</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わせなければならない。
④ブームやアームを<ruby>上<rt>あ</rt></ruby>げ，その<ruby>下<rt>した</rt></ruby>で<ruby>修<rt>しゅう</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は，<ruby>不<rt>ふ</rt></ruby><ruby>意<rt>い</rt></ruby>に<ruby>降<rt>こう</rt></ruby><ruby>下<rt>か</rt></ruby>することによる<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するため，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>指<rt>し</rt></ruby><ruby>揮<rt>き</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>柱<rt>ちゅう</rt></ruby>や<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby>ブロック<ruby>等<rt>とう</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>させなければならない。',
  'Trong 4 mô tả ①～④ dưới đây về những việc người sử dụng lao động phải thực hiện khi làm việc với máy xây dựng loại xe (車両系建設機械), SỐ mô tả ĐÚNG theo Luật An toàn Vệ sinh Lao động là bao nhiêu?
① Khi làm việc ở nơi có nguy cơ gây nguy hiểm cho người lao động do đá rơi…, phải cho sử dụng máy có trang bị mái che bảo vệ (ヘッドガード) chắc chắn.
② Ở nơi có nguy cơ gây nguy hiểm cho người lái do lật đổ hoặc rơi, phải cố gắng không sử dụng máy xây dựng loại xe nào khác ngoài loại có kết cấu bảo vệ khi lật và có dây an toàn.
③ Khi sửa chữa máy hoặc lắp, tháo phụ kiện công tác (アタッチメント), phải chỉ định người chỉ huy công việc, cho người đó quyết định trình tự làm việc và chỉ huy công việc.
④ Khi nâng cần (ブーム) hoặc tay gầu (アーム) và làm việc sửa chữa bên dưới, để phòng nguy hiểm do hạ xuống bất ngờ, phải cho người chỉ huy công việc sử dụng cột chống an toàn, khối chèn an toàn…',
  '[{"ja": "1つ", "vi": "1"}, {"ja": "2つ", "vi": "2"}, {"ja": "3つ", "vi": "3"}, {"ja": "4つ", "vi": "4"}]'::jsonb,
  2,
  'Đáp án (3): có 3 mô tả đúng (①, ②, ③).
① Đúng: nơi có nguy cơ đá rơi phải dùng máy có ヘッドガード chắc chắn.
② Đúng: nơi có nguy cơ lật đổ, phải cố gắng (努めなければならない) chỉ dùng máy có kết cấu bảo vệ khi lật (ROPS) và có dây an toàn.
③ Đúng: sửa chữa, lắp/tháo phụ kiện phải chỉ định người chỉ huy, quyết định trình tự và chỉ huy công việc.
④ Sai: phải cho NGƯỜI LAO ĐỘNG đang làm việc bên dưới (作業に従事する労働者) sử dụng cột chống an toàn, khối chèn an toàn…, không phải cho người chỉ huy công việc sử dụng.
Từ vựng:
• 車両系建設機械 (しゃりょうけいけんせつきかい): Máy xây dựng loại xe
• 転倒時保護構造 (てんとうじほごこうぞう): Kết cấu bảo vệ khi lật (ROPS)
• 作業指揮者 (さぎょうしきしゃ): Người chỉ huy công việc
• 安全支柱 (あんぜんしちゅう): Cột chống an toàn
• 装着 (そうちゃく): Lắp đặt (gắn vào)',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 59);

-- No.60
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 60, '施工管理',
  '$\bar{x}$-R <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①〜④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なものの<ruby>数<rt>かず</rt></ruby></strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
①$\bar{x}$-R <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>は，<ruby>統<rt>とう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>実<rt>じつ</rt></ruby>に<ruby>基<rt>もと</rt></ruby>づき，ばらつきの<ruby>範<rt>はん</rt></ruby><ruby>囲<rt>い</rt></ruby>の<ruby>目<rt>め</rt></ruby><ruby>安<rt>やす</rt></ruby>となる<ruby>限<rt>げん</rt></ruby><ruby>界<rt>かい</rt></ruby>の<ruby>線<rt>せん</rt></ruby>を<ruby>決<rt>き</rt></ruby>めてつくった<ruby>図<rt>ず</rt></ruby><ruby>表<rt>ひょう</rt></ruby>である。
②$\bar{x}$-R <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby><ruby>上<rt>じょう</rt></ruby>に<ruby>記<rt>き</rt></ruby><ruby>入<rt>にゅう</rt></ruby>したデータが<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>界<rt>かい</rt></ruby><ruby>線<rt>せん</rt></ruby>の<ruby>外<rt>そと</rt></ruby>に<ruby>出<rt>で</rt></ruby>た<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は，その<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>に<ruby>異<rt>い</rt></ruby><ruby>常<rt>じょう</rt></ruby>があることが<ruby>疑<rt>うたが</rt></ruby>われる。
③$\bar{x}$-R <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>は，<ruby>通<rt>つう</rt></ruby><ruby>常<rt>じょう</rt></ruby><ruby>連<rt>れん</rt></ruby><ruby>続<rt>ぞく</rt></ruby>した<ruby>棒<rt>ぼう</rt></ruby>グラフで<ruby>示<rt>しめ</rt></ruby>される。
④<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>では，$\bar{x}$-R <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いて，<ruby>連<rt>れん</rt></ruby><ruby>続<rt>ぞく</rt></ruby><ruby>量<rt>りょう</rt></ruby>として<ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby>される<ruby>計<rt>けい</rt></ruby><ruby>数<rt>すう</rt></ruby><ruby>値<rt>ち</rt></ruby>を<ruby>扱<rt>あつか</rt></ruby>うことが<ruby>多<rt>おお</rt></ruby>い。',
  'Trong 4 mô tả ①～④ dưới đây về biểu đồ kiểm soát $\bar{x}$-R, SỐ mô tả THÍCH HỢP là bao nhiêu?
① Biểu đồ kiểm soát $\bar{x}$-R là biểu đồ được lập dựa trên dữ liệu thống kê, xác định các đường giới hạn làm mốc cho phạm vi biến động.
② Khi dữ liệu ghi trên biểu đồ kiểm soát $\bar{x}$-R nằm ngoài đường giới hạn kiểm soát, có thể nghi ngờ quá trình đó có bất thường.
③ Biểu đồ kiểm soát $\bar{x}$-R thường được biểu diễn bằng biểu đồ cột liên tục.
④ Trong xây dựng, thường dùng biểu đồ kiểm soát $\bar{x}$-R để xử lý giá trị đếm (計数値) được đo dưới dạng đại lượng liên tục.',
  '[{"ja": "1つ", "vi": "1"}, {"ja": "2つ", "vi": "2"}, {"ja": "3つ", "vi": "3"}, {"ja": "4つ", "vi": "4"}]'::jsonb,
  1,
  'Đáp án (2): có 2 mô tả thích hợp (①, ②).
① Đúng: biểu đồ kiểm soát lập dựa trên thống kê, có đường trung tâm và các đường giới hạn kiểm soát trên/dưới làm mốc cho phạm vi biến động.
② Đúng: điểm nằm ngoài đường giới hạn kiểm soát → nghi ngờ quá trình có bất thường, cần tìm nguyên nhân.
③ Sai: biểu đồ $\bar{x}$-R được biểu diễn bằng đường gấp khúc (折れ線グラフ) nối các điểm, không phải biểu đồ cột (biểu đồ cột liên tục là histogram).
④ Sai: đại lượng đo liên tục (cường độ, độ dày, độ sụt…) là giá trị đo lường (計量値), không phải giá trị đếm (計数値). Biểu đồ $\bar{x}$-R dùng cho 計量値.
Từ vựng:
• 管理図 (かんりず): Biểu đồ kiểm soát
• 管理限界線 (かんりげんかいせん): Đường giới hạn kiểm soát
• ばらつき: Độ biến động (độ phân tán)
• 計量値 (けいりょうち): Giá trị đo lường (liên tục)
• 計数値 (けいすうち): Giá trị đếm (rời rạc)',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 60);

-- No.61
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 61, '施工管理',
  '<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めにおける<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①〜④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもののみを<ruby>全<rt>すべ</rt></ruby>てあげている<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せ</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
①<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>は，<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>度<rt>ど</rt></ruby><ruby>等<rt>など</rt></ruby>を<ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby>する<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。
②<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めの<ruby>効<rt>こう</rt></ruby><ruby>果<rt>か</rt></ruby>や<ruby>特<rt>とく</rt></ruby><ruby>性<rt>せい</rt></ruby>は，<ruby>土<rt>つち</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>や<ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>，<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>によって<ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>しない。
③<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>が<ruby>最<rt>もっと</rt></ruby>もよく<ruby>締<rt>し</rt></ruby>まる<ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>は，<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>乾<rt>かん</rt></ruby><ruby>燥<rt>そう</rt></ruby><ruby>密<rt>みつ</rt></ruby><ruby>度<rt>ど</rt></ruby>が<ruby>得<rt>え</rt></ruby>られる<ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>で<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>である。
④<ruby>土<rt>つち</rt></ruby>の<ruby>乾<rt>かん</rt></ruby><ruby>燥<rt>そう</rt></ruby><ruby>密<rt>みつ</rt></ruby><ruby>度<rt>ど</rt></ruby>の<ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>には，<ruby>砂<rt>すな</rt></ruby><ruby>置<rt>ち</rt></ruby><ruby>換<rt>かん</rt></ruby><ruby>法<rt>ほう</rt></ruby>やRI <ruby>計<rt>けい</rt></ruby><ruby>器<rt>き</rt></ruby>による<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>がある。',
  'Trong 4 mô tả ①～④ dưới đây về quản lý chất lượng đầm nén nền đắp, tổ hợp nào liệt kê ĐẦY ĐỦ và CHỈ các mô tả THÍCH HỢP?
① Phương thức quy định chất lượng là phương pháp quy định độ chặt… của nền đắp.
② Hiệu quả và đặc tính đầm nén nền đắp không thay đổi theo loại đất, độ ẩm và phương pháp thi công.
③ Độ ẩm mà nền đắp chặt nhất là độ ẩm cho khối lượng thể tích khô lớn nhất, gọi là độ ẩm lớn nhất.
④ Phương pháp đo khối lượng thể tích khô của đất có phương pháp rót cát và phương pháp dùng thiết bị RI.',
  '[{"ja": "①④", "vi": "①④"}, {"ja": "②③", "vi": "②③"}, {"ja": "①②④", "vi": "①②④"}, {"ja": "②③④", "vi": "②③④"}]'::jsonb,
  0,
  'Đáp án (1): ① và ④ thích hợp.
① Đúng: phương thức quy định chất lượng (品質規定方式) quy định chất lượng cần đạt như độ chặt, độ bão hoà, tỷ lệ lỗ rỗng khí… (khác với phương thức quy định phương pháp thi công 工法規定方式 quy định loại máy, số lượt lu…).
② Sai: hiệu quả đầm nén thay đổi rất nhiều theo loại đất, độ ẩm và phương pháp thi công.
③ Sai: độ ẩm cho khối lượng thể tích khô lớn nhất gọi là độ ẩm TỐI ƯU (最適含水比), không phải độ ẩm lớn nhất.
④ Đúng: đo khối lượng thể tích khô hiện trường bằng phương pháp rót cát (砂置換法) hoặc thiết bị RI.
Từ vựng:
• 品質規定方式 (ひんしつきていほうしき): Phương thức quy định chất lượng
• 最大乾燥密度 (さいだいかんそうみつど): Khối lượng thể tích khô lớn nhất
• 最適含水比 (さいてきがんすいひ): Độ ẩm tối ưu
• 砂置換法 (すなちかんほう): Phương pháp rót cát
• 締固め (しめかため): Đầm nén',
  NULL
from public.exams e
where e.year_label = 'R5-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 61);

-- Chuẩn hoá xuống dòng CRLF → LF cho đề R5-1
update public.questions q set
  question_ja = replace(q.question_ja, chr(13), ''),
  question_vi = replace(q.question_vi, chr(13), ''),
  explanation_vi = replace(q.explanation_vi, chr(13), ''),
  options = (select jsonb_agg(jsonb_build_object('ja', replace(o->>'ja', chr(13), ''),
                                                 'vi', replace(o->>'vi', chr(13), '')) order by i)
             from jsonb_array_elements(q.options) with ordinality t(o, i))
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and jsonb_typeof(q.options) = 'array';

commit;

-- Kiểm tra:
-- select question_number, category, correct_answer, image_url from public.questions
--  where exam_id = (select id from public.exams where year_label = 'R5-1') order by question_number;
