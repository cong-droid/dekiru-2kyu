-- =====================================================================
-- Dekiru 2kyu — 令和8年度 後期 (Reiwa 8 - Kỳ sau) · R8-2 · No.57 ～ No.66
-- Nguồn: 2q-doboku-r8-koki-mondai.pdf + 2q-doboku-r8-koki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.57→1, No.58→3, No.59→1, No.60→1, No.61→3, No.62→1, No.63→4, No.64→3, No.65→3, No.66→4
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn: đề chỉ tạo nếu chưa có,
--   câu chỉ INSERT nếu (exam_id, question_number) chưa tồn tại. Không đụng đề khác.
-- Ảnh: No.62 → cần upload (extract_figures.py --exam R8-2 --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select '令和8年度 後期 (Reiwa 8 - Kỳ sau)', 'R8-2', '2kyu', '1次', 66, 130, true, 2
where not exists (select 1 from public.exams where year_label = 'R8-2');

-- No.57
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 57, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>周<rt>しゅう</rt></ruby><ruby>辺<rt>へん</rt></ruby>の<ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về biện pháp bảo vệ môi trường xung quanh công trường xây dựng, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>待<rt>ま</rt></ruby>ち<ruby>時<rt>じ</rt></ruby>は，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>等<rt>とう</rt></ruby>のエンジンをアイドリング<ruby>状<rt>じょう</rt></ruby><ruby>態<rt>たい</rt></ruby>にしておく。", "vi": "Khi chờ việc, để động cơ của máy xây dựng… ở trạng thái chạy không tải (idling)."}, {"ja": "<ruby>土<rt>ど</rt></ruby><ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby>による<ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby><ruby>飛<rt>ひ</rt></ruby><ruby>散<rt>さん</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>については，<ruby>過<rt>か</rt></ruby><ruby>積<rt>せき</rt></ruby><ruby>載<rt>さい</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>，<ruby>荷<rt>に</rt></ruby><ruby>台<rt>だい</rt></ruby>のシート<ruby>掛<rt>が</rt></ruby>けを<ruby>励<rt>れい</rt></ruby><ruby>行<rt>こう</rt></ruby>する。", "vi": "Để chống văng rơi đất cát khi vận chuyển đất, thực hiện nghiêm việc chống chở quá tải và phủ bạt thùng xe."}, {"ja": "<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>にあたっては，<ruby>井<rt>い</rt></ruby><ruby>戸<rt>ど</rt></ruby><ruby>枯<rt>が</rt></ruby>れ，<ruby>自<rt>し</rt></ruby><ruby>然<rt>ぜん</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>等<rt>とう</rt></ruby>，<ruby>近<rt>きん</rt></ruby><ruby>隣<rt>りん</rt></ruby><ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby>への<ruby>影<rt>えい</rt></ruby><ruby>響<rt>きょう</rt></ruby>を<ruby>考<rt>こう</rt></ruby><ruby>慮<rt>りょ</rt></ruby>する。", "vi": "Khi thi công, cần xem xét ảnh hưởng tới môi trường lân cận như làm cạn giếng nước, bảo vệ sinh vật tự nhiên…"}, {"ja": "<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>周<rt>しゅう</rt></ruby><ruby>辺<rt>へん</rt></ruby>の<ruby>家<rt>か</rt></ruby><ruby>屋<rt>おく</rt></ruby>，<ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>有<rt>う</rt></ruby><ruby>無<rt>む</rt></ruby>や<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>源<rt>げん</rt></ruby>との<ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>事<rt>じ</rt></ruby><ruby>前<rt>ぜん</rt></ruby>に<ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby>する。", "vi": "Khảo sát trước sự có mặt của nhà cửa, công trình… xung quanh công trường và khoảng cách tới nguồn tiếng ồn hoặc rung động."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG phù hợp.
(1) Sai: khi chờ việc phải TẮT máy (アイドリングストップ) để giảm tiếng ồn, khí thải và tiết kiệm nhiên liệu; để máy chạy không tải là trái với biện pháp bảo vệ môi trường.
(2) Đúng: chống chở quá tải và phủ bạt thùng xe là biện pháp cơ bản chống rơi vãi, bụi đất trên đường vận chuyển.
(3) Đúng: thi công (nhất là đào, hạ mực nước ngầm) có thể gây cạn giếng, ảnh hưởng hệ sinh thái → phải xem xét trước.
(4) Đúng: khảo sát trước nhà cửa xung quanh và khoảng cách tới nguồn ồn/rung để lập biện pháp và làm căn cứ khi có khiếu nại.
Từ vựng:
• 環境保全対策 (かんきょうほぜんたいさく): Biện pháp bảo vệ môi trường
• 作業待ち (さぎょうまち): Chờ việc
• 過積載 (かせきさい): Chở quá tải
• 井戸枯れ (いどがれ): Cạn giếng
• 騒音 (そうおん): Tiếng ồn',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 57);

-- No.58
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 58, '施工管理',
  '「<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>に<ruby>係<rt>かか</rt></ruby>る<ruby>資<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>再<rt>さい</rt></ruby><ruby>資<rt>し</rt></ruby><ruby>源<rt>げん</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>等<rt>とう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>法<rt>ほう</rt></ruby><ruby>律<rt>りつ</rt></ruby>」（<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby>リサイクル<ruby>法<rt>ほう</rt></ruby>）に<ruby>定<rt>さだ</rt></ruby>められている<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>資<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>しないもの</strong>はどれか。',
  'Vật liệu nào KHÔNG thuộc "vật liệu xây dựng đặc định" được quy định trong "Luật về tái chế tài nguyên… đối với vật liệu dùng trong công trình xây dựng" (Luật Tái chế xây dựng)?',
  '[{"ja": "アスファルト・コンクリート", "vi": "Bê tông nhựa (asphalt concrete)"}, {"ja": "コンクリート", "vi": "Bê tông"}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>土<rt>ど</rt></ruby>", "vi": "Đất thải phát sinh từ xây dựng"}, {"ja": "<ruby>木<rt>もく</rt></ruby><ruby>材<rt>ざい</rt></ruby>", "vi": "Gỗ"}]'::jsonb,
  2,
  'Đáp án (3) là vật liệu KHÔNG thuộc vật liệu xây dựng đặc định.
(3) Sai (không thuộc): đất thải xây dựng (建設発生土) là tài nguyên tái sử dụng theo Luật Thúc đẩy sử dụng tài nguyên tái chế, không phải "vật liệu xây dựng đặc định" của Luật Tái chế xây dựng (nó cũng không phải chất thải).
(1) Đúng (thuộc): bê tông nhựa (アスファルト・コンクリート).
(2) Đúng (thuộc): bê tông; ngoài ra còn "bê tông và sắt" (コンクリート及び鉄から成る建設資材).
(4) Đúng (thuộc): gỗ (木材).
→ 4 loại vật liệu xây dựng đặc định: bê tông, bê tông + sắt, gỗ, bê tông nhựa.
Từ vựng:
• 建設リサイクル法 (けんせつリサイクルほう): Luật Tái chế xây dựng
• 特定建設資材 (とくていけんせつしざい): Vật liệu xây dựng đặc định
• 再資源化 (さいしげんか): Tái chế thành tài nguyên
• 建設発生土 (けんせつはっせいど): Đất thải phát sinh từ xây dựng
• 木材 (もくざい): Gỗ',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 58);

-- No.59
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 59, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby>に<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>なコーン<ruby>指<rt>し</rt></ruby><ruby>数<rt>すう</rt></ruby>の<ruby>値<rt>あたい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ～ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。
・<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>ブルドーザ（15 t <ruby>級<rt>きゅう</rt></ruby>）よりダンプトラックの<ruby>方<rt>ほう</rt></ruby>がコーン<ruby>指<rt>し</rt></ruby><ruby>数<rt>すう</rt></ruby>は［イ］。
・スクレープドーザより［ロ］の<ruby>方<rt>ほう</rt></ruby>がコーン<ruby>指<rt>し</rt></ruby><ruby>数<rt>すう</rt></ruby>は<ruby>小<rt>ちい</rt></ruby>さい。
・<ruby>自<rt>じ</rt></ruby><ruby>走<rt>そう</rt></ruby><ruby>式<rt>しき</rt></ruby>スクレーパ（<ruby>小<rt>こ</rt></ruby><ruby>型<rt>がた</rt></ruby>）より<ruby>超<rt>ちょう</rt></ruby><ruby>湿<rt>しっ</rt></ruby><ruby>地<rt>ち</rt></ruby>ブルドーザの<ruby>方<rt>ほう</rt></ruby>がコーン<ruby>指<rt>し</rt></ruby><ruby>数<rt>すう</rt></ruby>は［ハ］。
・<ruby>普<rt>ふ</rt></ruby><ruby>通<rt>つう</rt></ruby>ブルドーザ（21 t <ruby>級<rt>きゅう</rt></ruby>）より［ニ］の<ruby>方<rt>ほう</rt></ruby>がコーン<ruby>指<rt>し</rt></ruby><ruby>数<rt>すう</rt></ruby>は<ruby>大<rt>おお</rt></ruby>きい。',
  'Tổ hợp từ ngữ điền vào các ô trống (イ)～(ニ) trong đoạn văn về chỉ số cone (cone index) cần thiết cho máy xây dựng di chuyển dưới đây, tổ hợp nào phù hợp?
・So với máy ủi thường (loại 15 t) thì xe ben có chỉ số cone [イ].
・So với scrape dozer thì [ロ] có chỉ số cone nhỏ hơn.
・So với máy cạp tự hành (loại nhỏ) thì máy ủi siêu đầm lầy có chỉ số cone [ハ].
・So với máy ủi thường (loại 21 t) thì [ニ] có chỉ số cone lớn hơn.',
  '[{"ja": "イ：<ruby>大<rt>おお</rt></ruby>きい　ロ：<ruby>超<rt>ちょう</rt></ruby><ruby>湿<rt>しっ</rt></ruby><ruby>地<rt>ち</rt></ruby>ブルドーザ　ハ：<ruby>小<rt>ちい</rt></ruby>さい　ニ：ダンプトラック", "vi": "(イ) Lớn hơn　(ロ) Máy ủi siêu đầm lầy　(ハ) Nhỏ hơn　(ニ) Xe ben"}, {"ja": "イ：<ruby>大<rt>おお</rt></ruby>きい　ロ：<ruby>自<rt>じ</rt></ruby><ruby>走<rt>そう</rt></ruby><ruby>式<rt>しき</rt></ruby>スクレーパ（<ruby>小<rt>こ</rt></ruby><ruby>型<rt>がた</rt></ruby>）　ハ：<ruby>大<rt>おお</rt></ruby>きい　ニ：ダンプトラック", "vi": "(イ) Lớn hơn　(ロ) Máy cạp tự hành (loại nhỏ)　(ハ) Lớn hơn　(ニ) Xe ben"}, {"ja": "イ：<ruby>小<rt>ちい</rt></ruby>さい　ロ：<ruby>自<rt>じ</rt></ruby><ruby>走<rt>そう</rt></ruby><ruby>式<rt>しき</rt></ruby>スクレーパ（<ruby>小<rt>こ</rt></ruby><ruby>型<rt>がた</rt></ruby>）　ハ：<ruby>小<rt>ちい</rt></ruby>さい　ニ：<ruby>湿<rt>しっ</rt></ruby><ruby>地<rt>ち</rt></ruby>ブルドーザ", "vi": "(イ) Nhỏ hơn　(ロ) Máy cạp tự hành (loại nhỏ)　(ハ) Nhỏ hơn　(ニ) Máy ủi đầm lầy"}, {"ja": "イ：<ruby>小<rt>ちい</rt></ruby>さい　ロ：<ruby>超<rt>ちょう</rt></ruby><ruby>湿<rt>しっ</rt></ruby><ruby>地<rt>ち</rt></ruby>ブルドーザ　ハ：<ruby>大<rt>おお</rt></ruby>きい　ニ：<ruby>湿<rt>しっ</rt></ruby><ruby>地<rt>ち</rt></ruby>ブルドーザ", "vi": "(イ) Nhỏ hơn　(ロ) Máy ủi siêu đầm lầy　(ハ) Lớn hơn　(ニ) Máy ủi đầm lầy"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp phù hợp.
Chỉ số cone $q_c$ (kN/m²) cần thiết (tham khảo): máy ủi siêu đầm lầy ≥200, máy ủi đầm lầy ≥300, máy ủi thường 15 t ≥500, scrape dozer ≥600, máy ủi thường 21 t ≥700, máy cạp tự hành (nhỏ) ≥1000, xe ben ≥1200. Máy càng "nhẹ chân" (áp lực tiếp đất nhỏ) thì chỉ số cone yêu cầu càng nhỏ.
(1) Đúng: (イ) xe ben 1200 > máy ủi 15 t 500 → lớn hơn; (ロ) máy ủi siêu đầm lầy 200 < scrape dozer 600; (ハ) siêu đầm lầy 200 < máy cạp tự hành 1000 → nhỏ hơn; (ニ) xe ben 1200 > máy ủi 21 t 700.
(2) Sai: máy cạp tự hành (1000) không nhỏ hơn scrape dozer (600); máy ủi siêu đầm lầy không lớn hơn máy cạp tự hành.
(3) Sai: xe ben có chỉ số cone lớn hơn (không phải nhỏ hơn) máy ủi 15 t; máy ủi đầm lầy (300) nhỏ hơn máy ủi 21 t.
(4) Sai: (イ) phải là "lớn hơn", (ハ) phải là "nhỏ hơn", (ニ) máy ủi đầm lầy nhỏ hơn máy ủi 21 t.
Từ vựng:
• コーン指数 (コーンしすう): Chỉ số cone (sức chịu tải của nền cho máy di chuyển)
• 走行 (そうこう): Di chuyển, chạy
• 普通ブルドーザ (ふつうブルドーザ): Máy ủi thường
• 超湿地ブルドーザ (ちょうしっちブルドーザ): Máy ủi siêu đầm lầy
• 自走式スクレーパ (じそうしきスクレーパ): Máy cạp tự hành',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 59);

-- No.60
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 60, '施工管理',
  '<ruby>公<rt>こう</rt></ruby><ruby>共<rt>きょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>における<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>台<rt>だい</rt></ruby><ruby>帳<rt>ちょう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ～ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。
・<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>台<rt>だい</rt></ruby><ruby>帳<rt>ちょう</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>としてその［イ］を<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>提<rt>てい</rt></ruby><ruby>出<rt>しゅつ</rt></ruby>しなければならない。
・<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>台<rt>だい</rt></ruby><ruby>帳<rt>ちょう</rt></ruby>は，<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>金<rt>きん</rt></ruby><ruby>額<rt>がく</rt></ruby>［ロ］<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>しなければならない。
・<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby>は，<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>台<rt>だい</rt></ruby><ruby>帳<rt>ちょう</rt></ruby>の［ハ］ともいえ，<ruby>必<rt>かなら</rt></ruby>ず<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>しなければならない。
・［ニ］は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>関<rt>かん</rt></ruby><ruby>係<rt>けい</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>公<rt>こう</rt></ruby><ruby>衆<rt>しゅう</rt></ruby>が<ruby>見<rt>み</rt></ruby>やすい<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>に<ruby>掲<rt>かか</rt></ruby>げなくてはならない。',
  'Tổ hợp từ ngữ điền vào các ô trống (イ)～(ニ) trong đoạn văn về sổ thể chế thi công và sơ đồ hệ thống thi công trong công trình công cộng dưới đây, tổ hợp nào phù hợp?
・Về nguyên tắc, phải nộp [イ] của sổ thể chế thi công cho chủ đầu tư.
・Sổ thể chế thi công phải được lập [ロ] số tiền hợp đồng thầu phụ.
・Sơ đồ hệ thống thi công có thể coi là [ハ] của sổ thể chế thi công và bắt buộc phải lập.
・[ニ] phải được treo ở nơi những người liên quan đến công trình và công chúng dễ nhìn thấy.',
  '[{"ja": "イ：<ruby>写<rt>うつ</rt></ruby>し　ロ：にかかわらず　ハ：<ruby>要<rt>よう</rt></ruby><ruby>約<rt>やく</rt></ruby><ruby>版<rt>ばん</rt></ruby>　ニ：<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby>", "vi": "(イ) Bản sao　(ロ) Bất kể　(ハ) Bản tóm tắt　(ニ) Sơ đồ hệ thống thi công"}, {"ja": "イ：<ruby>原<rt>げん</rt></ruby><ruby>本<rt>ぽん</rt></ruby>　ロ：が<ruby>一<rt>いっ</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>額<rt>がく</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>　ハ：<ruby>詳<rt>しょう</rt></ruby><ruby>細<rt>さい</rt></ruby><ruby>版<rt>ばん</rt></ruby>　ニ：<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>台<rt>だい</rt></ruby><ruby>帳<rt>ちょう</rt></ruby>", "vi": "(イ) Bản gốc　(ロ) Khi từ mức nhất định trở lên　(ハ) Bản chi tiết　(ニ) Sổ thể chế thi công"}, {"ja": "イ：<ruby>原<rt>げん</rt></ruby><ruby>本<rt>ぽん</rt></ruby>　ロ：にかかわらず　ハ：<ruby>詳<rt>しょう</rt></ruby><ruby>細<rt>さい</rt></ruby><ruby>版<rt>ばん</rt></ruby>　ニ：<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby>", "vi": "(イ) Bản gốc　(ロ) Bất kể　(ハ) Bản chi tiết　(ニ) Sơ đồ hệ thống thi công"}, {"ja": "イ：<ruby>写<rt>うつ</rt></ruby>し　ロ：が<ruby>一<rt>いっ</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>額<rt>がく</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>　ハ：<ruby>要<rt>よう</rt></ruby><ruby>約<rt>やく</rt></ruby><ruby>版<rt>ばん</rt></ruby>　ニ：<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>台<rt>だい</rt></ruby><ruby>帳<rt>ちょう</rt></ruby>", "vi": "(イ) Bản sao　(ロ) Khi từ mức nhất định trở lên　(ハ) Bản tóm tắt　(ニ) Sổ thể chế thi công"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp phù hợp.
(1) Đúng: (イ) với công trình công cộng, nhà thầu chính phải nộp BẢN SAO (写し) sổ thể chế thi công cho chủ đầu tư; (ロ) theo Luật Thúc đẩy hợp lý hoá đấu thầu công trình công cộng, khi có thầu phụ thì phải lập sổ BẤT KỂ số tiền thầu phụ; (ハ) sơ đồ hệ thống thi công là BẢN TÓM TẮT (要約版) của sổ, thể hiện quan hệ các nhà thầu dạng cây; (ニ) SƠ ĐỒ HỆ THỐNG THI CÔNG phải treo ở nơi người liên quan và công chúng dễ nhìn thấy.
(2) Sai: nộp bản sao, không phải bản gốc; công trình công cộng không có ngưỡng số tiền; sơ đồ là bản tóm tắt; thứ phải treo là sơ đồ, không phải sổ.
(3) Sai: (イ) phải là bản sao, (ハ) phải là bản tóm tắt.
(4) Sai: (ロ) công trình công cộng phải lập bất kể số tiền; (ニ) thứ phải treo là sơ đồ hệ thống thi công.
Từ vựng:
• 施工体制台帳 (せこうたいせいだいちょう): Sổ thể chế thi công
• 施工体系図 (せこうたいけいず): Sơ đồ hệ thống thi công
• 発注者 (はっちゅうしゃ): Chủ đầu tư
• 下請金額 (したうけきんがく): Số tiền hợp đồng thầu phụ
• 要約版 (ようやくばん): Bản tóm tắt',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 60);

-- No.61
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 61, '施工管理',
  '<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>（バナナ<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>）に<ruby>関<rt>かん</rt></ruby>する①～④の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもののみを<ruby>全<rt>すべ</rt></ruby>てあげている<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せ</strong>はどれか。
①　<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>の<ruby>縦<rt>たて</rt></ruby><ruby>軸<rt>じく</rt></ruby>は<ruby>出<rt>で</rt></ruby><ruby>来<rt>き</rt></ruby><ruby>高<rt>だか</rt></ruby><ruby>比<rt>ひ</rt></ruby><ruby>率<rt>りつ</rt></ruby>で，<ruby>横<rt>よこ</rt></ruby><ruby>軸<rt>じく</rt></ruby>は<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>経<rt>けい</rt></ruby><ruby>過<rt>か</rt></ruby><ruby>比<rt>ひ</rt></ruby><ruby>率<rt>りつ</rt></ruby>である。
②　<ruby>出<rt>で</rt></ruby><ruby>来<rt>き</rt></ruby><ruby>高<rt>だか</rt></ruby><ruby>累<rt>るい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>は，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>にS <ruby>字<rt>じ</rt></ruby><ruby>型<rt>がた</rt></ruby>となる。
③　<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>が<ruby>上<rt>じょう</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>界<rt>かい</rt></ruby>を<ruby>下<rt>した</rt></ruby><ruby>回<rt>まわ</rt></ruby>り，<ruby>下<rt>か</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>界<rt>かい</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>であれば<ruby>許<rt>きょ</rt></ruby><ruby>容<rt>よう</rt></ruby><ruby>範<rt>はん</rt></ruby><ruby>囲<rt>い</rt></ruby><ruby>内<rt>ない</rt></ruby>である。
④　<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>が<ruby>下<rt>か</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>界<rt>かい</rt></ruby>を<ruby>下<rt>した</rt></ruby><ruby>回<rt>まわ</rt></ruby>るときは，<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>が<ruby>進<rt>すす</rt></ruby>み<ruby>過<rt>す</rt></ruby>ぎている。',
  'Trong các mô tả ①～④ về đường cong quản lý tiến độ (đường cong quả chuối), tổ hợp nào liệt kê ĐẦY ĐỦ và CHỈ GỒM các mô tả phù hợp?
① Trục tung của đường cong quản lý tiến độ là tỉ lệ khối lượng hoàn thành, trục hoành là tỉ lệ thời gian đã trôi qua.
② Đường cong khối lượng hoàn thành luỹ kế thường có dạng chữ S.
③ Nếu đường cong tiến độ thực tế nằm dưới giới hạn trên và từ giới hạn dưới trở lên thì nằm trong phạm vi cho phép.
④ Khi đường cong tiến độ thực tế nằm dưới giới hạn dưới thì tiến độ đang vượt quá nhanh.',
  '[{"ja": "①②", "vi": "①②"}, {"ja": "②④", "vi": "②④"}, {"ja": "①②③", "vi": "①②③"}, {"ja": "②③④", "vi": "②③④"}]'::jsonb,
  2,
  'Đáp án (3) là tổ hợp ①②③.
① Đúng: trục tung là tỉ lệ khối lượng hoàn thành (出来高比率 %), trục hoành là tỉ lệ thời gian trôi qua (時間経過比率 %).
② Đúng: đầu và cuối công trình làm chậm, giữa công trình làm nhanh → đường luỹ kế có dạng chữ S.
③ Đúng: đường thực tế nằm giữa giới hạn trên và giới hạn dưới (vùng quả chuối) là trong phạm vi cho phép.
④ Sai: nằm DƯỚI giới hạn dưới nghĩa là tiến độ bị CHẬM (遅れ) → phải đẩy nhanh; nằm trên giới hạn trên mới là quá nhanh (có thể lãng phí, kém kinh tế).
→ Các mô tả phù hợp: ①②③ → đáp án (3).
Từ vựng:
• 工程管理曲線 (こうていかんりきょくせん): Đường cong quản lý tiến độ
• 出来高 (できだか): Khối lượng hoàn thành
• 上方限界 (じょうほうげんかい): Giới hạn trên
• 下方限界 (かほうげんかい): Giới hạn dưới
• 許容範囲 (きょようはんい): Phạm vi cho phép',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 61);

-- No.62
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 62, '施工管理',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>のネットワーク<ruby>式<rt>しき</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ～ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。ただし，<ruby>図<rt>ず</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>のイベント<ruby>間<rt>かん</rt></ruby>のA～Hは<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>，<ruby>数<rt>すう</rt></ruby><ruby>字<rt>じ</rt></ruby>は<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>日<rt>にっ</rt></ruby><ruby>数<rt>すう</rt></ruby>を<ruby>表<rt>あらわ</rt></ruby>す。
・［イ］<ruby>及<rt>およ</rt></ruby>び［ロ］は，クリティカルパス<ruby>上<rt>じょう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>である。
・<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby> Fの<ruby>最<rt>さい</rt></ruby><ruby>早<rt>そう</rt></ruby><ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>刻<rt>こく</rt></ruby>は，［ハ］である。
・この<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>期<rt>き</rt></ruby>は，［ニ］である。',
  'Tổ hợp từ ngữ điền vào các ô trống (イ)～(ニ) trong đoạn văn về sơ đồ mạng tiến độ (network) ở hình dưới, tổ hợp nào ĐÚNG? Biết rằng A～H giữa các sự kiện là các công việc, con số là số ngày thực hiện.
・[イ] và [ロ] là các công việc nằm trên đường găng.
・Thời điểm bắt đầu sớm nhất của công việc F là [ハ].
・Tổng thời gian của toàn bộ tiến độ này là [ニ].',
  '[{"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby> C　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby> F　ハ：10 <ruby>日<rt>にち</rt></ruby>　ニ：21 <ruby>日<rt>にち</rt></ruby>", "vi": "(イ) Công việc C　(ロ) Công việc F　(ハ) 10 ngày　(ニ) 21 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby> C　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby> F　ハ：8 <ruby>日<rt>にち</rt></ruby>　ニ：21 <ruby>日<rt>にち</rt></ruby>", "vi": "(イ) Công việc C　(ロ) Công việc F　(ハ) 8 ngày　(ニ) 21 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby> D　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby> G　ハ：10 <ruby>日<rt>にち</rt></ruby>　ニ：20 <ruby>日<rt>にち</rt></ruby>", "vi": "(イ) Công việc D　(ロ) Công việc G　(ハ) 10 ngày　(ニ) 20 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby> D　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby> G　ハ：8 <ruby>日<rt>にち</rt></ruby>　ニ：20 <ruby>日<rt>にち</rt></ruby>", "vi": "(イ) Công việc D　(ロ) Công việc G　(ハ) 8 ngày　(ニ) 20 ngày"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp đúng.
Tính thời điểm sớm nhất của các sự kiện: ①=3 (A); ③=3+5=8 (B); ④=max(①+C=3+7=10, ③+giả 0=8)=10; ②=3+6=9 (D); ⑤=max(③+E=8+9=17, ④+F=10+8=18)=18; ⑥=max(⑤+H=18+3=21, ②+G=9+9=18)=21.
→ Đường găng: A→C→F→H (3+7+8+3=21 ngày).
(1) Đúng: C và F nằm trên đường găng; F bắt đầu sớm nhất ngày 10; tổng tiến độ 21 ngày.
(2) Sai: F không thể bắt đầu ngày 8 vì phải chờ C xong (ngày 10); ngày 8 là thời điểm xong B.
(3) Sai: D, G không thuộc đường găng (D→G chỉ 3+6+9=18 ngày, dư 3 ngày); tổng tiến độ là 21 ngày, không phải 20.
(4) Sai: sai cả (イ)(ロ)(ハ)(ニ).
Từ vựng:
• ネットワーク式工程表 (ネットワークしきこうていひょう): Sơ đồ mạng tiến độ
• クリティカルパス: Đường găng (critical path)
• 最早開始時刻 (さいそうかいしじこく): Thời điểm bắt đầu sớm nhất
• 作業日数 (さぎょうにっすう): Số ngày thực hiện công việc
• 工期 (こうき): Thời gian thi công (tiến độ)',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R8-2/q62.png'
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 62);

-- No.63
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 63, '施工管理',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ～ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。
・<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>た</rt></ruby>て<ruby>等<rt>とう</rt></ruby>［イ］に，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>，<ruby>要<rt>よう</rt></ruby><ruby>求<rt>きゅう</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>墜<rt>つい</rt></ruby><ruby>落<rt>らく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>器<rt>き</rt></ruby><ruby>具<rt>ぐ</rt></ruby><ruby>等<rt>とう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>帽<rt>ぼう</rt></ruby>の<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>況<rt>きょう</rt></ruby>について<ruby>監<rt>かん</rt></ruby><ruby>視<rt>し</rt></ruby>させなければならない。
・<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>を<ruby>組<rt>く</rt></ruby>み<ruby>立<rt>た</rt></ruby>てるときは，［ロ］を<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>し，かつ，この［ロ］により<ruby>組<rt>く</rt></ruby>み<ruby>立<rt>た</rt></ruby>てなければならない。
・<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，コンクリートの<ruby>打<rt>だ</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，［ハ］に，<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>を［ニ］しなければならない。',
  'Theo Luật An toàn và Vệ sinh lao động, tổ hợp từ ngữ điền vào các ô trống (イ)～(ニ) trong đoạn văn về quản lý an toàn hệ đà giáo chống đỡ ván khuôn dưới đây, tổ hợp nào ĐÚNG?
・Người sử dụng lao động phải cho [イ] về lắp dựng… hệ đà giáo ván khuôn giám sát tình trạng sử dụng dụng cụ chống rơi (đai an toàn) và mũ bảo hộ trong khi làm việc.
・Khi lắp dựng hệ đà giáo ván khuôn, người sử dụng lao động phải lập [ロ] và lắp dựng theo [ロ] đó.
・Khi đổ bê tông, người sử dụng lao động phải [ニ] hệ đà giáo ván khuôn [ハ].',
  '[{"ja": "イ：<ruby>監<rt>かん</rt></ruby><ruby>視<rt>し</rt></ruby><ruby>員<rt>いん</rt></ruby>　ロ：<ruby>仕<rt>し</rt></ruby><ruby>様<rt>よう</rt></ruby><ruby>書<rt>しょ</rt></ruby>　ハ：その<ruby>日<rt>ひ</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>する<ruby>前<rt>まえ</rt></ruby>　ニ：<ruby>清<rt>せい</rt></ruby><ruby>掃<rt>そう</rt></ruby>", "vi": "(イ) Người giám sát　(ロ) Bản thuyết minh kỹ thuật (仕様書)　(ハ) Trước khi làm việc trong ngày đó　(ニ) Vệ sinh"}, {"ja": "イ：<ruby>監<rt>かん</rt></ruby><ruby>視<rt>し</rt></ruby><ruby>員<rt>いん</rt></ruby>　ロ：<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>たて</rt></ruby><ruby>図<rt>ず</rt></ruby>　ハ：<ruby>前<rt>ぜん</rt></ruby><ruby>日<rt>じつ</rt></ruby>まで　ニ：<ruby>点<rt>てん</rt></ruby><ruby>検<rt>けん</rt></ruby>", "vi": "(イ) Người giám sát　(ロ) Bản vẽ lắp dựng (組立図)　(ハ) Trước ngày hôm trước　(ニ) Kiểm tra"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ロ：<ruby>仕<rt>し</rt></ruby><ruby>様<rt>よう</rt></ruby><ruby>書<rt>しょ</rt></ruby>　ハ：<ruby>前<rt>ぜん</rt></ruby><ruby>日<rt>じつ</rt></ruby>まで　ニ：<ruby>清<rt>せい</rt></ruby><ruby>掃<rt>そう</rt></ruby>", "vi": "(イ) Người chủ nhiệm tác nghiệp　(ロ) Bản thuyết minh kỹ thuật (仕様書)　(ハ) Trước ngày hôm trước　(ニ) Vệ sinh"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>　ロ：<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>たて</rt></ruby><ruby>図<rt>ず</rt></ruby>　ハ：その<ruby>日<rt>ひ</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>する<ruby>前<rt>まえ</rt></ruby>　ニ：<ruby>点<rt>てん</rt></ruby><ruby>検<rt>けん</rt></ruby>", "vi": "(イ) Người chủ nhiệm tác nghiệp　(ロ) Bản vẽ lắp dựng (組立図)　(ハ) Trước khi làm việc trong ngày đó　(ニ) Kiểm tra"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp đúng.
(4) Đúng: (イ) phải cho NGƯỜI CHỦ NHIỆM TÁC NGHIỆP lắp dựng đà giáo ván khuôn (型枠支保工の組立て等作業主任者) giám sát việc dùng dụng cụ chống rơi và mũ bảo hộ; (ロ) phải lập BẢN VẼ LẮP DỰNG (組立図) và lắp theo bản vẽ đó; (ハ)(ニ) khi đổ bê tông phải KIỂM TRA (点検) hệ đà giáo TRƯỚC KHI BẮT ĐẦU LÀM VIỆC TRONG NGÀY ĐÓ (その日の作業開始前), có bất thường thì sửa ngay.
(1) Sai: người giám sát là 作業主任者 chứ không phải "giám sát viên"; tài liệu phải lập là 組立図; việc phải làm là kiểm tra chứ không phải vệ sinh.
(2) Sai: (イ) phải là 作業主任者; (ハ) kiểm tra vào ngày đổ, trước khi làm việc, không phải "đến ngày hôm trước".
(3) Sai: (ロ) phải là 組立図, (ハ) phải là trước khi làm việc trong ngày, (ニ) phải là kiểm tra.
Từ vựng:
• 型枠支保工 (かたわくしほこう): Hệ đà giáo chống đỡ ván khuôn
• 作業主任者 (さぎょうしゅにんしゃ): Người chủ nhiệm tác nghiệp
• 組立図 (くみたてず): Bản vẽ lắp dựng
• 打設 (だせつ): Đổ (bê tông)
• 点検 (てんけん): Kiểm tra',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 63);

-- No.64
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 64, '施工管理',
  'クレーン<ruby>等<rt>とう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>則<rt>そく</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby>クレーンを<ruby>用<rt>もち</rt></ruby>いた<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>において，<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>行<rt>おこな</rt></ruby>うべき<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する①～④の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>正<rt>ただ</rt></ruby>しいものの<ruby>数<rt>かず</rt></ruby></strong>はどれか。
①　<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>および<ruby>玉<rt>たま</rt></ruby><ruby>掛<rt>が</rt></ruby>け<ruby>者<rt>しゃ</rt></ruby>が<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby>クレーンの<ruby>吊<rt>つ</rt></ruby>り<ruby>荷<rt>に</rt></ruby>の<ruby>重<rt>じゅう</rt></ruby><ruby>心<rt>しん</rt></ruby>を<ruby>常<rt>じょう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>知<rt>し</rt></ruby>ることができるよう，<ruby>表<rt>ひょう</rt></ruby><ruby>示<rt>じ</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>措<rt>そ</rt></ruby><ruby>置<rt>ち</rt></ruby>を<ruby>講<rt>こう</rt></ruby>じなければならない。
②　アウトリガーを<ruby>有<rt>ゆう</rt></ruby>する<ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby>クレーンを<ruby>用<rt>もち</rt></ruby>いて<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>としてアウトリガーを<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>限<rt>げん</rt></ruby>に<ruby>張<rt>は</rt></ruby>り<ruby>出<rt>だ</rt></ruby>さなければならない。
③　<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>従<rt>じゅう</rt></ruby><ruby>事<rt>じ</rt></ruby>する<ruby>者<rt>しゃ</rt></ruby>が<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby>クレーンの<ruby>上<rt>じょう</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>旋<rt>せん</rt></ruby><ruby>回<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby>と<ruby>接<rt>せっ</rt></ruby><ruby>触<rt>しょく</rt></ruby>するおそれのある<ruby>箇<rt>か</rt></ruby><ruby>所<rt>しょ</rt></ruby>に<ruby>立<rt>た</rt></ruby>ち<ruby>入<rt>い</rt></ruby>ることを<ruby>禁<rt>きん</rt></ruby><ruby>止<rt>し</rt></ruby>しなければならない。
④　<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>，<ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby>クレーンの<ruby>転<rt>てん</rt></ruby><ruby>倒<rt>とう</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するための<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>係<rt>かか</rt></ruby>る<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>指<rt>し</rt></ruby><ruby>揮<rt>き</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>統<rt>とう</rt></ruby>を<ruby>定<rt>さだ</rt></ruby>め，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby><ruby>前<rt>まえ</rt></ruby>に，<ruby>関<rt>かん</rt></ruby><ruby>係<rt>けい</rt></ruby><ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>周<rt>しゅう</rt></ruby><ruby>知<rt>ち</rt></ruby>させなければならない。',
  'Theo Quy tắc an toàn cần trục…, trong các mô tả ①～④ về những việc người sử dụng lao động phải làm khi thi công bằng cần trục di động, có bao nhiêu mô tả ĐÚNG?
① Phải có biện pháp như hiển thị… để người vận hành và người móc cáp luôn biết được trọng tâm của vật treo trên cần trục di động đó.
② Khi làm việc bằng cần trục di động có chân chống (outrigger), về nguyên tắc phải duỗi chân chống ra tối đa.
③ Khi làm việc, phải cấm người lao động đi vào những chỗ có nguy cơ va chạm với phần thân quay phía trên của cần trục di động.
④ Phải định ra phương pháp làm việc, biện pháp chống lật cần trục di động, bố trí người lao động và hệ thống chỉ huy, rồi phổ biến cho người lao động liên quan trước khi bắt đầu làm việc.',
  '[{"ja": "1つ", "vi": "1 mô tả"}, {"ja": "2つ", "vi": "2 mô tả"}, {"ja": "3つ", "vi": "3 mô tả"}, {"ja": "4つ", "vi": "4 mô tả"}]'::jsonb,
  2,
  'Đáp án (3): có 3 mô tả đúng (②③④).
① Sai: quy tắc yêu cầu hiển thị để người vận hành và người móc cáp luôn biết TẢI TRỌNG ĐỊNH MỨC (定格荷重) của cần trục (theo góc nghiêng và chiều dài cần), không phải "trọng tâm của vật treo".
② Đúng: với cần trục có chân chống, về nguyên tắc phải duỗi chân chống ra tối đa (最大限に張り出す) để chống lật.
③ Đúng: phải cấm vào vùng có nguy cơ va chạm với thân quay phía trên (上部旋回体).
④ Đúng: phải định trước phương pháp làm việc, biện pháp chống lật, bố trí nhân lực và hệ thống chỉ huy, rồi phổ biến cho người liên quan trước khi bắt đầu.
→ Số mô tả đúng là 3 → đáp án (3).
Từ vựng:
• 移動式クレーン (いどうしきクレーン): Cần trục di động
• 玉掛け (たまがけ): Móc cáp (buộc móc tải)
• 定格荷重 (ていかくかじゅう): Tải trọng định mức
• 上部旋回体 (じょうぶせんかいたい): Thân quay phía trên
• 転倒 (てんとう): Lật đổ',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 64);

-- No.65
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 65, '施工管理',
  '<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる$\bar{x}$-R <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する①～④の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもののみを<ruby>全<rt>すべ</rt></ruby>てあげている<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せ</strong>はどれか。
①　$\bar{x}$ <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby>を<ruby>各<rt>かく</rt></ruby><ruby>組<rt>くみ</rt></ruby>ごとのデータの<ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>値<rt>ち</rt></ruby>で<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>する。
②　R <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>のばらつきを<ruby>各<rt>かく</rt></ruby><ruby>組<rt>くみ</rt></ruby>ごとのデータの<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby>・<ruby>最<rt>さい</rt></ruby><ruby>小<rt>しょう</rt></ruby>の<ruby>差<rt>さ</rt></ruby>で<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>する。
③　$\bar{x}$ <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>とR <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>を<ruby>併<rt>へい</rt></ruby><ruby>用<rt>よう</rt></ruby>したものが$\bar{x}$-R <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>である。
④　$\bar{x}$-R <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>線<rt>せん</rt></ruby>として，バナナカーブ<ruby>及<rt>およ</rt></ruby>び<ruby>上<rt>じょう</rt></ruby><ruby>方<rt>ほう</rt></ruby>・<ruby>下<rt>か</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>界<rt>かい</rt></ruby>がある。',
  'Trong các mô tả ①～④ về biểu đồ kiểm soát $\bar{x}$-R dùng trong quản lý chất lượng, tổ hợp nào liệt kê ĐẦY ĐỦ và CHỈ GỒM các mô tả phù hợp?
① Biểu đồ $\bar{x}$ kiểm soát giá trị trung bình của quá trình bằng giá trị trung bình dữ liệu của từng nhóm.
② Biểu đồ R kiểm soát độ phân tán của quá trình bằng hiệu giữa giá trị lớn nhất và nhỏ nhất của dữ liệu từng nhóm.
③ Biểu đồ kết hợp biểu đồ $\bar{x}$ và biểu đồ R là biểu đồ $\bar{x}$-R.
④ Các đường kiểm soát của biểu đồ $\bar{x}$-R gồm đường cong quả chuối và các giới hạn kiểm soát trên・dưới.',
  '[{"ja": "①②", "vi": "①②"}, {"ja": "③④", "vi": "③④"}, {"ja": "①②③", "vi": "①②③"}, {"ja": "②③④", "vi": "②③④"}]'::jsonb,
  2,
  'Đáp án (3) là tổ hợp ①②③.
① Đúng: biểu đồ $\bar{x}$ theo dõi sự thay đổi giá trị trung bình của quá trình qua trung bình của từng nhóm (組).
② Đúng: biểu đồ R theo dõi độ phân tán qua khoảng biến thiên $R = x_{max} - x_{min}$ của từng nhóm.
③ Đúng: dùng đồng thời biểu đồ $\bar{x}$ và biểu đồ R gọi là biểu đồ $\bar{x}$-R.
④ Sai: đường kiểm soát của biểu đồ $\bar{x}$-R là đường trung tâm (CL) và giới hạn kiểm soát trên (UCL)・dưới (LCL); "đường cong quả chuối" là công cụ quản lý TIẾN ĐỘ, không phải quản lý chất lượng.
→ Các mô tả phù hợp: ①②③ → đáp án (3).
Từ vựng:
• 管理図 (かんりず): Biểu đồ kiểm soát
• 工程平均 (こうていへいきん): Giá trị trung bình của quá trình
• ばらつき: Độ phân tán
• 併用 (へいよう): Dùng kết hợp
• 管理限界 (かんりげんかい): Giới hạn kiểm soát',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 65);

-- No.66
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 66, '施工管理',
  '<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めにおける<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する①～④の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもののみを<ruby>全<rt>すべ</rt></ruby>てあげている<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せ</strong>はどれか。
①　<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>を<ruby>水<rt>すい</rt></ruby><ruby>平<rt>へい</rt></ruby>に<ruby>敷<rt>し</rt></ruby>くことと，<ruby>均<rt>きん</rt></ruby><ruby>等<rt>とう</rt></ruby>に<ruby>締<rt>し</rt></ruby>め<ruby>固<rt>かた</rt></ruby>めることが<ruby>大<rt>たい</rt></ruby><ruby>切<rt>せつ</rt></ruby>である。
②　<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めの<ruby>効<rt>こう</rt></ruby><ruby>果<rt>か</rt></ruby>や<ruby>特<rt>とく</rt></ruby><ruby>性<rt>せい</rt></ruby>は，<ruby>土<rt>つち</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>や<ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>，<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>によって<ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>しない。
③　<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>は，<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>機<rt>き</rt></ruby><ruby>種<rt>しゅ</rt></ruby>や<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>回<rt>かい</rt></ruby><ruby>数<rt>すう</rt></ruby>，<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>し<ruby>厚<rt>あつ</rt></ruby>さ<ruby>等<rt>とう</rt></ruby>を<ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby>する<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。
④　ICT <ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>での<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>生<rt>せい</rt></ruby><ruby>産<rt>さん</rt></ruby><ruby>性<rt>せい</rt></ruby>の<ruby>向<rt>こう</rt></ruby><ruby>上<rt>じょう</rt></ruby>や<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>性<rt>せい</rt></ruby>の<ruby>向<rt>こう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby>の<ruby>向<rt>こう</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>等<rt>とう</rt></ruby>が<ruby>期<rt>き</rt></ruby><ruby>待<rt>たい</rt></ruby>されている。',
  'Trong các mô tả ①～④ về quản lý chất lượng đầm nén nền đắp, tổ hợp nào liệt kê ĐẦY ĐỦ và CHỈ GỒM các mô tả phù hợp?
① Khi thi công nền đắp, điều quan trọng là rải vật liệu đắp nằm ngang và đầm nén đồng đều.
② Hiệu quả và đặc tính của việc đầm nén nền đắp không thay đổi theo loại đất, độ ẩm hay phương pháp thi công.
③ Phương thức quy định phương pháp thi công là phương pháp quy định loại máy đầm, số lượt đầm, chiều dày lớp rải….
④ Thi công bằng máy xây dựng ICT được kỳ vọng nâng cao năng suất, nâng cao an toàn, nâng cao chất lượng….',
  '[{"ja": "①②", "vi": "①②"}, {"ja": "③④", "vi": "③④"}, {"ja": "①②④", "vi": "①②④"}, {"ja": "①③④", "vi": "①③④"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp ①③④.
① Đúng: rải vật liệu thành lớp nằm ngang, chiều dày đều và đầm đồng đều là nguyên tắc cơ bản để nền đắp đồng nhất.
② Sai: hiệu quả đầm nén THAY ĐỔI rất nhiều theo loại đất, độ ẩm (gần độ ẩm tối ưu thì đầm chặt nhất) và phương pháp thi công (loại máy, số lượt lu).
③ Đúng: phương thức quy định phương pháp (工法規定方式) quy định loại máy đầm, số lượt đầm, chiều dày lớp rải…; khác với phương thức quy định chất lượng (độ chặt, độ bão hoà…).
④ Đúng: máy xây dựng ICT (điều khiển bằng máy tính, GNSS…) giúp tăng năng suất, an toàn và chất lượng (ví dụ quản lý số lượt lu bằng GNSS).
→ Các mô tả phù hợp: ①③④ → đáp án (4).
Từ vựng:
• 締固め (しめかため): Đầm nén
• 敷均し (しきならし): Rải san
• 含水比 (がんすいひ): Độ ẩm
• 工法規定方式 (こうほうきていほうしき): Phương thức quy định phương pháp thi công
• 生産性 (せいさんせい): Năng suất',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 66);

commit;

-- Kiểm tra:
-- select question_number, category, correct_answer, image_url from public.questions
--  where exam_id = (select id from public.exams where year_label = 'R8-2') order by question_number;
