-- =====================================================================
-- Dekiru 2kyu — 令和8年度 後期 (Reiwa 8 - Kỳ sau) · R8-2 · No.17 ～ No.26
-- Nguồn: 2q-doboku-r8-koki-mondai.pdf + 2q-doboku-r8-koki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.17→3, No.18→3, No.19→1, No.20→2, No.21→2, No.22→2, No.23→1, No.24→2, No.25→3, No.26→1
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn: đề chỉ tạo nếu chưa có,
--   câu chỉ INSERT nếu (exam_id, question_number) chưa tồn tại. Không đụng đề khác.
-- Ảnh: No.17 → cần upload (extract_figures.py --exam R8-2 --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select '令和8年度 後期 (Reiwa 8 - Kỳ sau)', 'R8-2', '2kyu', '1次', 66, 130, true, 2
where not exists (select 1 from public.exams where year_label = 'R8-2');

-- No.17
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 17, '専門土木',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>な<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>度<rt>ど</rt></ruby>とひずみの<ruby>関<rt>かん</rt></ruby><ruby>係<rt>けい</rt></ruby>を<ruby>示<rt>しめ</rt></ruby>したものであるが，<ruby>図<rt>ず</rt></ruby>の<ruby>各<rt>かく</rt></ruby><ruby>点<rt>てん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Hình dưới thể hiện quan hệ giữa ứng suất và biến dạng của vật liệu thép thông thường. Trong các mô tả về từng điểm trên hình, mô tả nào phù hợp?',
  '[{"ja": "<ruby>点<rt>てん</rt></ruby> Pは，<ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>度<rt>ど</rt></ruby>とひずみが<ruby>比<rt>ひ</rt></ruby><ruby>例<rt>れい</rt></ruby>する<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>度<rt>ど</rt></ruby>であり，<ruby>弾<rt>だん</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>度<rt>ど</rt></ruby>と<ruby>呼<rt>よ</rt></ruby>ぶ。", "vi": "Điểm P là giới hạn lớn nhất mà ứng suất và biến dạng còn tỉ lệ thuận với nhau, gọi là giới hạn đàn hồi."}, {"ja": "<ruby>点<rt>てん</rt></ruby> Eは，<ruby>弾<rt>だん</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>変<rt>へん</rt></ruby><ruby>形<rt>けい</rt></ruby>をする<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>度<rt>ど</rt></ruby>であり，<ruby>塑<rt>そ</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>度<rt>ど</rt></ruby>と<ruby>呼<rt>よ</rt></ruby>ぶ。", "vi": "Điểm E là giới hạn lớn nhất mà vật liệu còn biến dạng đàn hồi, gọi là giới hạn dẻo."}, {"ja": "<ruby>点<rt>てん</rt></ruby> $Y_U$は，<ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>度<rt>ど</rt></ruby>は<ruby>増<rt>ふ</rt></ruby>えないがひずみは<ruby>急<rt>きゅう</rt></ruby><ruby>激<rt>げき</rt></ruby>に<ruby>増<rt>ぞう</rt></ruby><ruby>加<rt>か</rt></ruby>し<ruby>始<rt>はじ</rt></ruby>める<ruby>点<rt>てん</rt></ruby>であり，<ruby>上<rt>うえ</rt></ruby><ruby>降<rt>こう</rt></ruby><ruby>伏<rt>ふく</rt></ruby><ruby>点<rt>てん</rt></ruby>と<ruby>呼<rt>よ</rt></ruby>ぶ。", "vi": "Điểm $Y_U$ là điểm mà ứng suất không tăng nhưng biến dạng bắt đầu tăng đột ngột, gọi là điểm chảy trên."}, {"ja": "<ruby>点<rt>てん</rt></ruby> Bは，<ruby>破<rt>は</rt></ruby><ruby>壊<rt>かい</rt></ruby><ruby>強<rt>つよ</rt></ruby>さを<ruby>示<rt>しめ</rt></ruby>す<ruby>点<rt>てん</rt></ruby>であり，<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>度<rt>ど</rt></ruby>の<ruby>点<rt>てん</rt></ruby>と<ruby>呼<rt>よ</rt></ruby>ぶ。", "vi": "Điểm B là điểm thể hiện cường độ phá hoại, gọi là điểm ứng suất lớn nhất."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả phù hợp.
(3) Đúng: tại điểm chảy trên $Y_U$ (上降伏点), ứng suất không tăng thêm nhưng biến dạng bắt đầu tăng nhanh; sau đó ứng suất giảm về điểm chảy dưới $Y_L$ (下降伏点).
(1) Sai: điểm P là giới hạn tỉ lệ (比例限度), không phải giới hạn đàn hồi.
(2) Sai: điểm E là giới hạn đàn hồi (弾性限度) – nếu dỡ tải trước điểm này thì thép trở về hình dạng ban đầu; không gọi là "giới hạn dẻo".
(4) Sai: điểm ứng suất lớn nhất (cường độ kéo) là điểm U; điểm B là điểm đứt (破断点).
Thứ tự trên đường cong: P (tỉ lệ) → E (đàn hồi) → $Y_U$ (chảy trên) → $Y_L$ (chảy dưới) → U (ứng suất lớn nhất) → B (đứt).
Từ vựng:
• 応力度 (おうりょくど): Ứng suất
• ひずみ: Biến dạng
• 比例限度 (ひれいげんど): Giới hạn tỉ lệ
• 弾性限度 (だんせいげんど): Giới hạn đàn hồi
• 上降伏点 (うえこうふくてん): Điểm chảy trên',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R8-2/q17.png'
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 17);

-- No.18
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 18, '専門土木',
  '<ruby>鋼<rt>こう</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>橋<rt>きょう</rt></ruby>の「<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>」と「<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>の<ruby>概<rt>がい</rt></ruby><ruby>要<rt>よう</rt></ruby>」に<ruby>関<rt>かん</rt></ruby>する<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。
［<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>］［<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>の<ruby>概<rt>がい</rt></ruby><ruby>要<rt>よう</rt></ruby>］',
  'Trong các tổ hợp "Phương pháp lắp dựng" và "Tóm tắt phương pháp" của cầu thép đường bộ dưới đây, tổ hợp nào phù hợp?
[Phương pháp lắp dựng] [Tóm tắt phương pháp]',
  '[{"ja": "<ruby>一<rt>いっ</rt></ruby><ruby>括<rt>かつ</rt></ruby><ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　…　<ruby>橋<rt>はし</rt></ruby><ruby>桁<rt>げた</rt></ruby>を<ruby>自<rt>じ</rt></ruby><ruby>走<rt>そう</rt></ruby>クレーン<ruby>車<rt>しゃ</rt></ruby>で<ruby>吊<rt>つ</rt></ruby>り<ruby>上<rt>あ</rt></ruby>げ，<ruby>仮<rt>かり</rt></ruby>の<ruby>橋<rt>きょう</rt></ruby><ruby>脚<rt>きゃく</rt></ruby>で<ruby>仮<rt>かり</rt></ruby><ruby>受<rt>う</rt></ruby>けしながら<ruby>組<rt>く</rt></ruby>み<ruby>立<rt>た</rt></ruby>てて<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby>する。", "vi": "Phương pháp lắp dựng nguyên khối … Dùng cần cẩu tự hành nâng dầm cầu, vừa đỡ tạm trên trụ tạm vừa lắp ráp để lắp dựng."}, {"ja": "<ruby>片<rt>かた</rt></ruby><ruby>持<rt>も</rt></ruby>ち<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　…　<ruby>組<rt>く</rt></ruby>み<ruby>立<rt>た</rt></ruby>てられた<ruby>橋<rt>きょう</rt></ruby><ruby>梁<rt>りょう</rt></ruby>を<ruby>台<rt>だい</rt></ruby><ruby>船<rt>せん</rt></ruby>で<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>までえい<ruby>航<rt>こう</rt></ruby>し，フローティングクレーンで<ruby>吊<rt>つ</rt></ruby>り<ruby>込<rt>こ</rt></ruby>み<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby>する。", "vi": "Phương pháp hẫng (cantilever) … Kéo cầu đã lắp ráp sẵn đến hiện trường bằng sà lan, rồi dùng cần cẩu nổi treo lắp vào vị trí."}, {"ja": "ケーブルクレーン<ruby>直<rt>じか</rt></ruby><ruby>吊<rt>づ</rt></ruby>り<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　…　<ruby>鉄<rt>てっ</rt></ruby><ruby>塔<rt>とう</rt></ruby>で<ruby>支<rt>ささ</rt></ruby>えられたケーブルクレーンで<ruby>部<rt>ぶ</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>吊<rt>つ</rt></ruby>り<ruby>込<rt>こ</rt></ruby>んで，<ruby>受<rt>うけ</rt></ruby><ruby>梁<rt>ばり</rt></ruby><ruby>上<rt>じょう</rt></ruby>で<ruby>組<rt>く</rt></ruby>み<ruby>立<rt>た</rt></ruby>てて<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby>する。", "vi": "Phương pháp treo trực tiếp bằng cáp cẩu … Dùng cáp cẩu được đỡ bởi các tháp thép để treo cấu kiện, rồi lắp ráp trên dầm đỡ để lắp dựng."}, {"ja": "ベント<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　…　<ruby>既<rt>すで</rt></ruby>に<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby>した<ruby>桁<rt>けた</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いてトラベラークレーンで<ruby>部<rt>ぶ</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>吊<rt>つ</rt></ruby>り，<ruby>張<rt>は</rt></ruby>り<ruby>出<rt>だ</rt></ruby>しながら<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby>する。", "vi": "Phương pháp trụ tạm (bent) … Dùng dầm đã lắp dựng, treo cấu kiện bằng cần cẩu di động (traveler crane) và lắp dựng vươn dần ra."}]'::jsonb,
  2,
  'Đáp án (3) là tổ hợp phù hợp.
(3) Đúng: phương pháp treo trực tiếp bằng cáp cẩu (ケーブルクレーン直吊り工法) dùng cáp căng giữa các tháp thép để treo cấu kiện, lắp ráp trên dầm đỡ; thích hợp ở thung lũng sâu, sông không đặt được trụ tạm.
(1) Sai: nội dung này là phương pháp trụ tạm (ベント工法). Lắp dựng nguyên khối (一括架設工法) là lắp ráp sẵn toàn bộ nhịp rồi nâng lên một lần bằng cần cẩu nổi hoặc xe vận chuyển lớn.
(2) Sai: nội dung này là phương pháp cần cẩu nổi (フローティングクレーン工法 – một dạng lắp dựng nguyên khối), không phải phương pháp hẫng.
(4) Sai: nội dung này là phương pháp hẫng (片持ち工法); phương pháp trụ tạm là nội dung của đáp án (1).
Từ vựng:
• 架設 (かせつ): Lắp dựng (cầu)
• 片持ち工法 (かたもちこうほう): Phương pháp hẫng
• ベント工法 (ベントこうほう): Phương pháp trụ tạm
• 台船 (だいせん): Sà lan
• 橋脚 (きょうきゃく): Trụ cầu',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 18);

-- No.19
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 19, '専門土木',
  'コンクリート<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>劣<rt>れっ</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>構<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về cơ chế xuống cấp của kết cấu bê tông, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>凍<rt>とう</rt></ruby><ruby>害<rt>がい</rt></ruby>は，コンクリートに<ruby>含<rt>ふく</rt></ruby>まれる<ruby>水<rt>すい</rt></ruby><ruby>分<rt>ぶん</rt></ruby>が<ruby>凍<rt>とう</rt></ruby><ruby>結<rt>けつ</rt></ruby>し，<ruby>氷<rt>こおり</rt></ruby>が<ruby>生<rt>せい</rt></ruby><ruby>成<rt>せい</rt></ruby>され<ruby>収<rt>しゅう</rt></ruby><ruby>縮<rt>しゅく</rt></ruby>することによってコンクリートが<ruby>破<rt>は</rt></ruby><ruby>壊<rt>かい</rt></ruby>される<ruby>現<rt>げん</rt></ruby><ruby>象<rt>しょう</rt></ruby>である。", "vi": "Hư hại do đóng băng là hiện tượng nước trong bê tông đóng băng, tạo thành băng và co lại, làm bê tông bị phá hoại."}, {"ja": "<ruby>中<rt>ちゅう</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>化<rt>か</rt></ruby>は，コンクリートのアルカリ<ruby>性<rt>せい</rt></ruby>が<ruby>空<rt>くう</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の<ruby>炭<rt>たん</rt></ruby><ruby>酸<rt>さん</rt></ruby>ガスの<ruby>侵<rt>しん</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>等<rt>とう</rt></ruby>により<ruby>失<rt>うしな</rt></ruby>われていく<ruby>現<rt>げん</rt></ruby><ruby>象<rt>しょう</rt></ruby>である。", "vi": "Cacbonat hoá là hiện tượng tính kiềm của bê tông bị mất dần do khí CO₂ trong không khí xâm nhập vào."}, {"ja": "<ruby>塩<rt>えん</rt></ruby><ruby>害<rt>がい</rt></ruby>は，コンクリート<ruby>中<rt>ちゅう</rt></ruby>の<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>腐<rt>ふ</rt></ruby><ruby>食<rt>しょく</rt></ruby>が<ruby>塩<rt>えん</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>イオンにより<ruby>促<rt>そく</rt></ruby><ruby>進<rt>しん</rt></ruby>され，コンクリートのひび<ruby>割<rt>わ</rt></ruby>れや<ruby>剥<rt>はく</rt></ruby><ruby>離<rt>り</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>引<rt>ひ</rt></ruby>き<ruby>起<rt>お</rt></ruby>こす<ruby>現<rt>げん</rt></ruby><ruby>象<rt>しょう</rt></ruby>である。", "vi": "Hư hại do muối là hiện tượng ion clorua thúc đẩy ăn mòn cốt thép trong bê tông, gây nứt và bong tróc bê tông."}, {"ja": "<ruby>骨<rt>こつ</rt></ruby><ruby>材<rt>ざい</rt></ruby>のアルカリシリカ<ruby>反<rt>はん</rt></ruby><ruby>応<rt>のう</rt></ruby>は，<ruby>骨<rt>こつ</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>のシリカ<ruby>分<rt>ぶん</rt></ruby>とセメント<ruby>中<rt>ちゅう</rt></ruby>のアルカリ<ruby>分<rt>ぶん</rt></ruby>とが<ruby>化<rt>か</rt></ruby><ruby>学<rt>がく</rt></ruby><ruby>反<rt>はん</rt></ruby><ruby>応<rt>のう</rt></ruby>を<ruby>生<rt>しょう</rt></ruby>じてコンクリートのひび<ruby>割<rt>わ</rt></ruby>れや<ruby>崩<rt>ほう</rt></ruby><ruby>壊<rt>かい</rt></ruby>を<ruby>引<rt>ひ</rt></ruby>き<ruby>起<rt>お</rt></ruby>こす<ruby>現<rt>げん</rt></ruby><ruby>象<rt>しょう</rt></ruby>である。", "vi": "Phản ứng kiềm – silic của cốt liệu là hiện tượng thành phần silic trong cốt liệu phản ứng hoá học với thành phần kiềm trong xi măng, gây nứt hoặc phá huỷ bê tông."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG phù hợp.
(1) Sai: khi nước đóng băng thì thể tích TĂNG (giãn nở khoảng 9%), chính áp lực giãn nở này làm bê tông nứt, bong tróc (scaling, pop-out); không phải do "co lại".
(2) Đúng: cacbonat hoá (中性化) – $CO_2$ phản ứng với $Ca(OH)_2$ làm giảm độ pH, mất lớp bảo vệ thụ động của cốt thép.
(3) Đúng: hư hại do muối (塩害) – ion clorua phá lớp thụ động, cốt thép gỉ và nở thể tích gây nứt, bong tróc.
(4) Đúng: phản ứng kiềm – silic (アルカリシリカ反応) tạo gel hút nước trương nở, gây nứt dạng mai rùa.
Từ vựng:
• 劣化機構 (れっかきこう): Cơ chế xuống cấp
• 凍害 (とうがい): Hư hại do đóng băng
• 中性化 (ちゅうせいか): Cacbonat hoá (trung tính hoá)
• 塩害 (えんがい): Hư hại do muối
• 剥離 (はくり): Bong tróc',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 19);

-- No.20
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 20, '専門土木',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về sông, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>において，<ruby>上<rt>じょう</rt></ruby><ruby>流<rt>りゅう</rt></ruby>から<ruby>下<rt>か</rt></ruby><ruby>流<rt>りゅう</rt></ruby>を<ruby>見<rt>み</rt></ruby>て<ruby>右<rt>みぎ</rt></ruby><ruby>側<rt>がわ</rt></ruby>を<ruby>右<rt>う</rt></ruby><ruby>岸<rt>がん</rt></ruby>，<ruby>左<rt>ひだり</rt></ruby><ruby>側<rt>がわ</rt></ruby>を<ruby>左<rt>さ</rt></ruby><ruby>岸<rt>がん</rt></ruby>という。", "vi": "Đối với sông, khi nhìn từ thượng lưu xuống hạ lưu thì bên phải gọi là bờ phải, bên trái gọi là bờ trái."}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>高<rt>たか</rt></ruby>さは，<ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby>となる<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby><ruby>高<rt>こう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>位<rt>い</rt></ruby>と<ruby>同<rt>おな</rt></ruby>じ<ruby>高<rt>たか</rt></ruby>さにすることを<ruby>基<rt>き</rt></ruby><ruby>本<rt>ほん</rt></ruby>とする。", "vi": "Chiều cao đê sông về nguyên tắc được làm bằng với mực nước lũ thiết kế làm chuẩn."}, {"ja": "<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>天<rt>てん</rt></ruby><ruby>端<rt>ば</rt></ruby>と<ruby>表<rt>おもて</rt></ruby><ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>交<rt>こう</rt></ruby><ruby>点<rt>てん</rt></ruby>を<ruby>表<rt>おもて</rt></ruby><ruby>法<rt>のり</rt></ruby><ruby>肩<rt>かた</rt></ruby>という。", "vi": "Giao điểm giữa đỉnh đê và mái đê phía sông gọi là vai mái phía sông."}, {"ja": "<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>頂<rt>ちょう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>を<ruby>天<rt>てん</rt></ruby><ruby>端<rt>ば</rt></ruby>といい，<ruby>天<rt>てん</rt></ruby><ruby>端<rt>ば</rt></ruby><ruby>幅<rt>はば</rt></ruby>は<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby><ruby>高<rt>こう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>量<rt>りょう</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>考<rt>こう</rt></ruby><ruby>慮<rt>りょ</rt></ruby>して<ruby>設<rt>せっ</rt></ruby><ruby>定<rt>てい</rt></ruby>することを<ruby>基<rt>き</rt></ruby><ruby>本<rt>ほん</rt></ruby>とする。", "vi": "Phần trên cùng của đê gọi là đỉnh đê; bề rộng đỉnh đê về nguyên tắc được xác định có xét đến lưu lượng lũ thiết kế…"}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: chiều cao đê = mực nước lũ thiết kế (計画高水位) + chiều cao dự phòng (余裕高). Nếu chỉ bằng mực nước lũ thiết kế thì sóng, dòng chảy có thể tràn qua đê.
(1) Đúng: quy ước bờ phải/bờ trái tính theo hướng nhìn xuôi dòng (từ thượng lưu xuống hạ lưu).
(3) Đúng: phía sông gọi là 表 (mặt trước), phía đất liền gọi là 裏; giao điểm đỉnh đê với mái phía sông là 表法肩.
(4) Đúng: bề rộng đỉnh đê được xác định theo lưu lượng lũ thiết kế…, đồng thời đảm bảo cho kiểm tra, phòng chống lũ.
Từ vựng:
• 堤防 (ていぼう): Đê
• 計画高水位 (けいかくこうすいい): Mực nước lũ thiết kế
• 天端 (てんば): Đỉnh (đê)
• 表法面 (おもてのりめん): Mái đê phía sông
• 右岸 (うがん): Bờ phải',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 20);

-- No.21
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 21, '専門土木',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về kè bảo vệ bờ sông, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>法<rt>のり</rt></ruby><ruby>覆<rt>おおい</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>河<rt>か</rt></ruby><ruby>岸<rt>がん</rt></ruby>の<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>を<ruby>被<rt>ひ</rt></ruby><ruby>覆<rt>ふく</rt></ruby>して<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>するために<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する。", "vi": "Lớp phủ mái (法覆工) được thi công để phủ và bảo vệ mái dốc của đê và bờ sông."}, {"ja": "<ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>天<rt>てん</rt></ruby><ruby>端<rt>ば</rt></ruby><ruby>高<rt>たか</rt></ruby>さは，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に<ruby>洗<rt>せん</rt></ruby><ruby>掘<rt>くつ</rt></ruby>に<ruby>対<rt>たい</rt></ruby>する<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>のため<ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>河<rt>か</rt></ruby><ruby>床<rt>しょう</rt></ruby><ruby>高<rt>だか</rt></ruby>と<ruby>同<rt>おな</rt></ruby>じ<ruby>高<rt>たか</rt></ruby>さで<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する。", "vi": "Cao độ đỉnh của móng kè, để bảo vệ chống xói, thông thường được thi công bằng với cao độ đáy sông trung bình."}, {"ja": "<ruby>横<rt>よこ</rt></ruby><ruby>帯<rt>おび</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>流<rt>りゅう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>向<rt>こう</rt></ruby>の<ruby>一<rt>いっ</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>間<rt>かん</rt></ruby>ごとに<ruby>設<rt>もう</rt></ruby>け，<ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>の<ruby>破<rt>は</rt></ruby><ruby>壊<rt>かい</rt></ruby>が<ruby>他<rt>た</rt></ruby>に<ruby>波<rt>は</rt></ruby><ruby>及<rt>きゅう</rt></ruby>させないために<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する。", "vi": "Dải ngang (横帯工) được bố trí theo từng đoạn nhất định dọc theo hướng dòng chảy, thi công để hư hỏng của kè không lan sang đoạn khác."}, {"ja": "<ruby>根<rt>ね</rt></ruby><ruby>固<rt>がため</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>河<rt>か</rt></ruby><ruby>床<rt>しょう</rt></ruby><ruby>洗<rt>せん</rt></ruby><ruby>掘<rt>くつ</rt></ruby>を<ruby>防<rt>ふせ</rt></ruby>ぎ，<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby>・<ruby>法<rt>のり</rt></ruby><ruby>覆<rt>おおい</rt></ruby><ruby>工<rt>こう</rt></ruby>を<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby>するために<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する。", "vi": "Kè chân (根固工) được thi công để chống xói đáy sông, bảo vệ móng kè và lớp phủ mái."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: đỉnh móng kè (護岸基礎工) phải đặt THẤP HƠN đáy sông (thường lấy theo cao độ đáy sông thấp nhất / chiều sâu xói dự kiến), để móng không bị lộ ra khi đáy sông bị xói. Đặt bằng đáy sông trung bình thì dễ bị xói hổng chân.
(1) Đúng: 法覆工 là phần chính của kè, phủ mái bằng bê tông, đá xây, thảm… để bảo vệ.
(3) Đúng: 横帯工 chia kè thành từng đoạn theo hướng dòng chảy, ngăn hư hỏng lan rộng.
(4) Đúng: 根固工 (khối bê tông, rọ đá…) đặt trước móng để chống xói đáy, bảo vệ móng và lớp phủ mái.
Từ vựng:
• 護岸 (ごがん): Kè bờ
• 法覆工 (のりおおいこう): Lớp phủ mái
• 基礎工 (きそこう): Móng kè
• 根固工 (ねがためこう): Kè chân (gia cố chân)
• 洗掘 (せんくつ): Xói',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 21);

-- No.22
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 22, '専門土木',
  '<ruby>砂<rt>さ</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby>の<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về cấu tạo đập ngăn cát (sabo), mô tả nào phù hợp?',
  '[{"ja": "<ruby>水<rt>みず</rt></ruby><ruby>抜<rt>ぬ</rt></ruby>きは，<ruby>渓<rt>けい</rt></ruby><ruby>流<rt>りゅう</rt></ruby>の<ruby>水<rt>すい</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby>を<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>とする。", "vi": "Lỗ thoát nước nhằm mục đích bảo vệ chất lượng nước của suối."}, {"ja": "<ruby>水<rt>みず</rt></ruby><ruby>通<rt>とお</rt></ruby>しは，<ruby>砂<rt>さ</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby>を<ruby>越<rt>えつ</rt></ruby><ruby>流<rt>りゅう</rt></ruby>する<ruby>流<rt>りゅう</rt></ruby><ruby>量<rt>りょう</rt></ruby>に<ruby>対<rt>たい</rt></ruby>して<ruby>十<rt>じゅう</rt></ruby><ruby>分<rt>ぶん</rt></ruby>な<ruby>大<rt>おお</rt></ruby>きさとする。", "vi": "Cửa tràn (水通し) được làm đủ lớn so với lưu lượng chảy tràn qua đập ngăn cát."}, {"ja": "<ruby>前<rt>ぜん</rt></ruby><ruby>庭<rt>てい</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>本<rt>ほん</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby>の<ruby>洗<rt>せん</rt></ruby><ruby>掘<rt>くつ</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>のために，<ruby>本<rt>ほん</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby>の<ruby>上<rt>じょう</rt></ruby><ruby>流<rt>りゅう</rt></ruby><ruby>側<rt>がわ</rt></ruby>に<ruby>設<rt>もう</rt></ruby>ける。", "vi": "Công trình bảo vệ sân trước được bố trí ở phía thượng lưu của đập chính để chống xói đập chính."}, {"ja": "<ruby>側<rt>そく</rt></ruby><ruby>壁<rt>へき</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>は，<ruby>本<rt>ほん</rt></ruby><ruby>堰<rt>えん</rt></ruby><ruby>堤<rt>てい</rt></ruby>への<ruby>土<rt>ど</rt></ruby><ruby>石<rt>せき</rt></ruby><ruby>流<rt>りゅう</rt></ruby>の<ruby>直<rt>ちょく</rt></ruby><ruby>撃<rt>げき</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するために<ruby>設<rt>もう</rt></ruby>ける。", "vi": "Kè tường bên được bố trí để ngăn dòng lũ bùn đá va trực tiếp vào đập chính."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả phù hợp.
(2) Đúng: cửa tràn (水通し) phải có mặt cắt đủ thoát lưu lượng lũ thiết kế chảy qua đập, tránh nước tràn sang hai bên vai đập gây xói.
(1) Sai: lỗ thoát nước (水抜き) dùng để dẫn dòng khi thi công và giảm áp lực nước sau khi hoàn thành, không phải để bảo vệ chất lượng nước.
(3) Sai: công trình bảo vệ sân trước (前庭保護工: đập phụ, sân tiêu năng…) đặt ở phía HẠ LƯU đập chính để chống xói chân đập do nước tràn rơi xuống.
(4) Sai: kè tường bên (側壁護岸) đặt ở hạ lưu, bảo vệ hai bờ khỏi dòng nước tràn qua đập; không phải để chặn lũ bùn đá va vào đập chính.
Từ vựng:
• 砂防堰堤 (さぼうえんてい): Đập ngăn cát (sabo)
• 水通し (みずとおし): Cửa tràn
• 水抜き (みずぬき): Lỗ thoát nước
• 前庭保護工 (ぜんていほごこう): Công trình bảo vệ sân trước
• 土石流 (どせきりゅう): Lũ bùn đá',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 22);

-- No.23
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 23, '専門土木',
  '<ruby>地<rt>じ</rt></ruby>すべり<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về công trình chống trượt lở đất, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>排<rt>はい</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>地<rt>じ</rt></ruby>すべり<ruby>脚<rt>きゃく</rt></ruby><ruby>部<rt>ぶ</rt></ruby>の<ruby>土<rt>ど</rt></ruby><ruby>塊<rt>かい</rt></ruby>を<ruby>排<rt>はい</rt></ruby><ruby>除<rt>じょ</rt></ruby>し，<ruby>地<rt>じ</rt></ruby>すべりの<ruby>滑<rt>かつ</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>力<rt>りょく</rt></ruby>を<ruby>減<rt>げん</rt></ruby><ruby>少<rt>しょう</rt></ruby>させる<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Đào bỏ đất (排土工) là phương pháp loại bỏ khối đất ở phần chân khối trượt để làm giảm lực gây trượt."}, {"ja": "<ruby>地<rt>じ</rt></ruby>すべり<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby>では，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>に<ruby>抑<rt>よく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby>，<ruby>抑<rt>よく</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>順<rt>じゅん</rt></ruby><ruby>序<rt>じょ</rt></ruby>で<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Trong công trình chống trượt lở, thông thường thi công theo thứ tự: công trình hạn chế (抑制工) trước, công trình ngăn chặn (抑止工) sau."}, {"ja": "<ruby>杭<rt>くい</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>鋼<rt>こう</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>杭<rt>くい</rt></ruby>を<ruby>地<rt>じ</rt></ruby>すべり<ruby>斜<rt>しゃ</rt></ruby><ruby>面<rt>めん</rt></ruby>に<ruby>挿<rt>そう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>して，<ruby>斜<rt>しゃ</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>を<ruby>高<rt>たか</rt></ruby>める<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Công trình cọc là phương pháp đóng/chèn cọc ống thép… vào sườn dốc trượt để tăng độ ổn định của sườn dốc."}, {"ja": "<ruby>集<rt>しゅう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>井<rt>せい</rt></ruby><ruby>工<rt>こう</rt></ruby>では，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として，<ruby>排<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby>ボーリングによって<ruby>自<rt>し</rt></ruby><ruby>然<rt>ぜん</rt></ruby><ruby>排<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Ở giếng thu nước, về nguyên tắc, thoát nước tự chảy bằng các lỗ khoan thoát nước."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG phù hợp.
(1) Sai: đào bỏ đất (排土工) là loại bỏ khối đất ở phần ĐẦU (頭部) khối trượt để giảm lực gây trượt. Phần chân khối trượt đóng vai trò chống đỡ, nên chân thì phải đắp phản áp (押え盛土工), không được đào.
(2) Đúng: thường làm công trình hạn chế (thoát nước, đào bỏ đất… làm thay đổi điều kiện tự nhiên) trước để làm chậm/dừng chuyển động, sau đó mới làm công trình ngăn chặn (cọc, neo…).
(3) Đúng: cọc (杭工) xuyên qua mặt trượt, dùng sức kháng uốn/cắt của cọc để tăng ổn định.
(4) Đúng: nước tập trung trong giếng thu nước (集水井) về nguyên tắc được thoát tự chảy ra ngoài bằng lỗ khoan thoát nước, không dùng bơm.
Từ vựng:
• 地すべり (じすべり): Trượt lở đất
• 排土工 (はいどこう): Đào bỏ đất
• 抑制工 (よくせいこう): Công trình hạn chế
• 抑止工 (よくしこう): Công trình ngăn chặn
• 集水井工 (しゅうすいせいこう): Giếng thu nước',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 23);

-- No.24
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 24, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>における<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công lớp móng (路盤) của mặt đường bê tông nhựa, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>粒<rt>りゅう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>調<rt>ちょう</rt></ruby><ruby>整<rt>せい</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>は，<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>の<ruby>分<rt>ぶん</rt></ruby><ruby>離<rt>り</rt></ruby>に<ruby>留<rt>りゅう</rt></ruby><ruby>意<rt>い</rt></ruby>し，<ruby>均<rt>きん</rt></ruby><ruby>一<rt>いつ</rt></ruby>に<ruby>敷<rt>し</rt></ruby>き<ruby>均<rt>なら</rt></ruby>し，<ruby>締<rt>し</rt></ruby>め<ruby>固<rt>かた</rt></ruby>めて<ruby>仕<rt>し</rt></ruby><ruby>上<rt>あ</rt></ruby>げる。", "vi": "Lớp móng cấp phối điều chỉnh được rải đều, chú ý tránh phân tầng vật liệu, rồi lu lèn hoàn thiện."}, {"ja": "<ruby>加<rt>か</rt></ruby><ruby>熱<rt>ねつ</rt></ruby>アスファルト<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>は，<ruby>下<rt>か</rt></ruby><ruby>層<rt>そう</rt></ruby>の<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>面<rt>めん</rt></ruby>にタックコートを<ruby>施<rt>ほどこ</rt></ruby>す<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>がある。", "vi": "Với lớp móng gia cố nhựa nóng, cần tưới nhựa dính bám (tack coat) lên mặt lớp móng phía dưới."}, {"ja": "<ruby>下<rt>か</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>には，クラッシャーラン，スラグ<ruby>等<rt>とう</rt></ruby>の<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>が<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Lớp móng dưới sử dụng các vật liệu như đá nghiền (crusher run), xỉ…"}, {"ja": "<ruby>上<rt>じょう</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>には，<ruby>粒<rt>りゅう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>調<rt>ちょう</rt></ruby><ruby>整<rt>せい</rt></ruby>したり，<ruby>瀝<rt>れき</rt></ruby><ruby>青<rt>せい</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>やセメント<ruby>等<rt>とう</rt></ruby>で<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby>した<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>が<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Lớp móng trên sử dụng vật liệu cấp phối điều chỉnh, hoặc vật liệu gia cố bằng nhựa đường, xi măng…"}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: trên mặt lớp móng dưới (không phải lớp bê tông nhựa) phải tưới nhựa thấm bám (プライムコート – prime coat) để tăng dính bám và chống thấm. Nhựa dính bám (タックコート – tack coat) dùng giữa các lớp bê tông nhựa với nhau.
(1) Đúng: lớp móng cấp phối (粒度調整路盤) phải tránh phân tầng, rải đều và lu lèn.
(3) Đúng: lớp móng dưới dùng vật liệu rẻ tại địa phương như đá nghiền, xỉ, cát sỏi.
(4) Đúng: lớp móng trên dùng cấp phối điều chỉnh hoặc gia cố nhựa/xi măng/vôi.
Từ vựng:
• 路盤 (ろばん): Lớp móng (đường)
• 粒度調整 (りゅうどちょうせい): Điều chỉnh cấp phối
• 安定処理 (あんていしょり): Gia cố
• タックコート: Nhựa dính bám (tack coat)
• 瀝青材料 (れきせいざいりょう): Vật liệu nhựa đường (bitum)',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 24);

-- No.25
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 25, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>における<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めに<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về lu lèn mặt đường bê tông nhựa, mô tả nào phù hợp?',
  '[{"ja": "<ruby>初<rt>しょ</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>の<ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に90℃<ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>とする。", "vi": "Nhiệt độ lu sơ bộ (lu lần đầu) thông thường là 90℃ trở xuống."}, {"ja": "<ruby>初<rt>しょ</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に10～12 tのタイヤローラで2 <ruby>回<rt>かい</rt></ruby>（1 <ruby>往<rt>おう</rt></ruby><ruby>復<rt>ふく</rt></ruby>）<ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>行<rt>おこな</rt></ruby>う。", "vi": "Lu sơ bộ thông thường được thực hiện khoảng 2 lượt (1 lượt đi về) bằng lu bánh lốp 10～12 t."}, {"ja": "<ruby>二<rt>に</rt></ruby><ruby>次<rt>じ</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>の<ruby>終<rt>しゅう</rt></ruby><ruby>了<rt>りょう</rt></ruby><ruby>温<rt>おん</rt></ruby><ruby>度<rt>ど</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に70～90℃とする。", "vi": "Nhiệt độ kết thúc lu thứ hai (lu chặt) thông thường là 70～90℃."}, {"ja": "<ruby>二<rt>に</rt></ruby><ruby>次<rt>じ</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>圧<rt>あつ</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に8～20 tのロードローラで<ruby>行<rt>おこな</rt></ruby>うが，<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>ローラを<ruby>用<rt>もち</rt></ruby>いることもある。", "vi": "Lu thứ hai thông thường dùng lu bánh thép 8～20 t, nhưng cũng có thể dùng lu rung."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả phù hợp.
(3) Đúng: lu thứ hai (二次転圧) kết thúc khi nhiệt độ hỗn hợp khoảng 70～90℃.
(1) Sai: nhiệt độ lu sơ bộ (初転圧) thông thường là 110～140℃, không phải 90℃ trở xuống.
(2) Sai: lu sơ bộ dùng lu bánh thép (ロードローラ) 10～12 t, khoảng 2 lượt (1 lượt đi về); không phải lu bánh lốp.
(4) Sai: lu thứ hai thông thường dùng lu bánh lốp (タイヤローラ) 8～20 t, cũng có thể dùng lu rung 6～10 t; không phải lu bánh thép.
Tóm tắt: lu sơ bộ = lu bánh thép, 110～140℃ → lu thứ hai = lu bánh lốp/lu rung, kết thúc 70～90℃ → lu hoàn thiện (仕上げ転圧) = lu bánh lốp hoặc lu bánh thép.
Từ vựng:
• 締固め (しめかため): Lu lèn, đầm nén
• 初転圧 (しょてんあつ): Lu sơ bộ (lu lần đầu)
• 二次転圧 (にじてんあつ): Lu thứ hai (lu chặt)
• タイヤローラ: Lu bánh lốp
• ロードローラ: Lu bánh thép',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 25);

-- No.26
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 26, '専門土木',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のアスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>維<rt>い</rt></ruby><ruby>持<rt>じ</rt></ruby><ruby>修<rt>しゅう</rt></ruby><ruby>繕<rt>ぜん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về duy tu, sửa chữa mặt đường bê tông nhựa, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>注<rt>ちゅう</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>路<rt>ろ</rt></ruby><ruby>面<rt>めん</rt></ruby>のひび<ruby>割<rt>わ</rt></ruby>れを<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby><ruby>等<rt>とう</rt></ruby>で<ruby>連<rt>れん</rt></ruby><ruby>結<rt>けつ</rt></ruby>し，<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>部<rt>ぶ</rt></ruby>への<ruby>雨<rt>う</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>浸<rt>しん</rt></ruby><ruby>透<rt>とう</rt></ruby>を<ruby>防<rt>ふせ</rt></ruby>ぐ。", "vi": "Phương pháp bơm (注入工法) nối các vết nứt trên mặt đường bằng cốt thép…, ngăn nước mưa… thấm vào bên trong kết cấu mặt đường."}, {"ja": "<ruby>打<rt>うち</rt></ruby><ruby>換<rt>か</rt></ruby>え<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>破<rt>は</rt></ruby><ruby>損<rt>そん</rt></ruby>が<ruby>著<rt>いちじる</rt></ruby>しい<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>や，<ruby>他<rt>た</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>による<ruby>補<rt>ほ</rt></ruby><ruby>修<rt>しゅう</rt></ruby>が<ruby>不<rt>ふ</rt></ruby><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>な<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いる。", "vi": "Phương pháp thay mới (打換え工法) được dùng khi mặt đường hư hỏng nghiêm trọng hoặc khi sửa chữa bằng phương pháp khác là không phù hợp."}, {"ja": "パッチング<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>局<rt>きょく</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>的<rt>てき</rt></ruby>なくぼみや<ruby>段<rt>だん</rt></ruby><ruby>差<rt>さ</rt></ruby>に<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>を<ruby>応<rt>おう</rt></ruby><ruby>急<rt>きゅう</rt></ruby><ruby>的<rt>てき</rt></ruby>に<ruby>充<rt>じゅう</rt></ruby><ruby>塡<rt>てん</rt></ruby>する。", "vi": "Phương pháp vá ổ gà (パッチング工法) lấp tạm thời vật liệu mặt đường vào các chỗ lún lõm hoặc chênh cao cục bộ."}, {"ja": "<ruby>切<rt>せっ</rt></ruby><ruby>削<rt>さく</rt></ruby>オーバーレイ<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>既<rt>き</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>表<rt>ひょう</rt></ruby><ruby>層<rt>そう</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>一<rt>いち</rt></ruby><ruby>部<rt>ぶ</rt></ruby>を<ruby>切<rt>せっ</rt></ruby><ruby>削<rt>さく</rt></ruby>したのちオーバーレイを<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Phương pháp cào bóc – rải lớp phủ (切削オーバーレイ工法) cào bóc một phần lớp mặt… của mặt đường hiện có rồi rải lớp phủ."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG phù hợp.
(1) Sai: phương pháp bơm/trám vết nứt (注入工法, シール材注入工法) là bơm vật liệu trám (nhũ tương nhựa, nhựa có phụ gia…) vào vết nứt để ngăn nước mưa thấm vào; không có việc dùng cốt thép nối các vết nứt.
(2) Đúng: 打換え工法 phá bỏ và làm lại toàn bộ (hoặc một phần) kết cấu mặt đường khi hư hỏng nặng.
(3) Đúng: パッチング工法 là biện pháp khẩn cấp, lấp ổ gà, chỗ lún, chênh cao cục bộ.
(4) Đúng: 切削オーバーレイ工法 cào bóc lớp mặt bị hư hỏng rồi rải lớp phủ mới, giữ được cao độ mặt đường.
Từ vựng:
• 維持修繕 (いじしゅうぜん): Duy tu, sửa chữa
• ひび割れ (ひびわれ): Vết nứt
• 打換え (うちかえ): Thay mới (làm lại)
• 切削 (せっさく): Cào bóc
• 充填 (じゅうてん): Lấp đầy',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 26);

commit;

-- Kiểm tra:
-- select question_number, category, correct_answer, image_url from public.questions
--  where exam_id = (select id from public.exams where year_label = 'R8-2') order by question_number;
