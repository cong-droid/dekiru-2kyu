-- =====================================================================
-- Dekiru 2kyu — 令和7年度 前期 (Reiwa 7 - Kỳ trước) · R7-1 · No.51 ～ No.60
-- Nguồn: 2q-doboku-r7-zenki-mondai.pdf + 2q-doboku-r7-zenki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.51→2, No.52→4, No.53→4, No.54→3, No.55→2, No.56→2, No.57→3, No.58→2, No.59→3, No.60→4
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

-- No.51
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 51, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>における<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の「<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>名<rt>めい</rt></ruby>」と「<ruby>性<rt>せい</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>表<rt>ひょう</rt></ruby><ruby>示<rt>じ</rt></ruby>」に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。
［<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>名<rt>めい</rt></ruby>］　…　［<ruby>性<rt>せい</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>表<rt>ひょう</rt></ruby><ruby>示<rt>じ</rt></ruby>］',
  'Trong các tổ hợp "Tên máy" và "Chỉ tiêu biểu thị tính năng" của máy xây dựng dùng trong công trình xây dựng dưới đây, tổ hợp nào PHÙ HỢP?
[Tên máy]　…　[Chỉ tiêu tính năng]',
  '[{"ja": "コンクリートブレーカ　…　<ruby>動<rt>どう</rt></ruby><ruby>力<rt>りょく</rt></ruby>［kW］", "vi": "Máy phá bê tông (concrete breaker)　…　Công suất động cơ [kW]"}, {"ja": "コンクリートポンプ<ruby>車<rt>しゃ</rt></ruby>　…　<ruby>打<rt>うち</rt></ruby><ruby>込<rt>こ</rt></ruby>み<ruby>能<rt>のう</rt></ruby><ruby>力<rt>りょく</rt></ruby>［$\\mathrm{m^3/h}$］", "vi": "Xe bơm bê tông　…　Năng lực bơm đổ [m³/h]"}, {"ja": "クレーン　…　ブーム<ruby>長<rt>ちょう</rt></ruby>［m］", "vi": "Cần trục (cẩu)　…　Chiều dài cần [m]"}, {"ja": "アスファルトフィニッシャ　…　<ruby>質<rt>しつ</rt></ruby><ruby>量<rt>りょう</rt></ruby>［t］", "vi": "Máy rải bê tông nhựa (asphalt finisher)　…　Khối lượng [t]"}]'::jsonb,
  1,
  'Đáp án (2) là tổ hợp phù hợp.
(2) Đúng: tính năng của xe bơm bê tông được biểu thị bằng năng lực bơm đổ (lượng bê tông bơm được mỗi giờ, m³/h).
(1) Sai: máy phá bê tông (dạng gắn trên máy xúc hoặc cầm tay) được biểu thị bằng khối lượng [kg], không phải công suất [kW].
(3) Sai: cần trục được biểu thị bằng tải trọng nâng lớn nhất [t] (つり上げ荷重), không phải chiều dài cần.
(4) Sai: máy rải bê tông nhựa được biểu thị bằng bề rộng rải [m] (舗装幅), không phải khối lượng.
Từ vựng:
• 性能表示 (せいのうひょうじ): Chỉ tiêu biểu thị tính năng
• 打込み能力 (うちこみのうりょく): Năng lực bơm đổ (bê tông)
• つり上げ荷重 (つりあげかじゅう): Tải trọng nâng
• 舗装幅 (ほそうはば): Bề rộng rải mặt đường
• 質量 (しつりょう): Khối lượng',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 51);

-- No.52
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 52, '施工管理',
  '<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>のための<ruby>事<rt>じ</rt></ruby><ruby>前<rt>ぜん</rt></ruby><ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về khảo sát trước (事前調査) để lập kế hoạch thi công dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>資<rt>し</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>輸<rt>ゆ</rt></ruby><ruby>送<rt>そう</rt></ruby>，<ruby>用<rt>よう</rt></ruby><ruby>地<rt>ち</rt></ruby>の<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>のため，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>況<rt>きょう</rt></ruby>，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>地<rt>ち</rt></ruby>，<ruby>事<rt>じ</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>所<rt>しょ</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để vận chuyển vật tư thiết bị và xác nhận mặt bằng, tiến hành khảo sát tình trạng đường sá, đất dùng cho công trình, đất làm văn phòng công trường…"}, {"ja": "<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>自<rt>し</rt></ruby><ruby>然<rt>ぜん</rt></ruby><ruby>条<rt>じょう</rt></ruby><ruby>件<rt>けん</rt></ruby>の<ruby>把<rt>は</rt></ruby><ruby>握<rt>あく</rt></ruby>のため，<ruby>地<rt>ち</rt></ruby><ruby>質<rt>しつ</rt></ruby>，<ruby>地<rt>ち</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>水<rt>すい</rt></ruby>，<ruby>湧<rt>ゆう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để nắm điều kiện tự nhiên của công trường, tiến hành khảo sát địa chất, nước ngầm, nước rỉ (nước phun ra)…"}, {"ja": "<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>数<rt>すう</rt></ruby><ruby>量<rt>りょう</rt></ruby>の<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>のため，<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>仕<rt>し</rt></ruby><ruby>様<rt>よう</rt></ruby><ruby>書<rt>しょ</rt></ruby>の<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>と<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>との<ruby>整<rt>せい</rt></ruby><ruby>合<rt>ごう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để xác nhận khối lượng công việc, tiến hành khảo sát sự phù hợp giữa nội dung bản vẽ thiết kế, bản chỉ dẫn kỹ thuật với hiện trường."}, {"ja": "<ruby>近<rt>きん</rt></ruby><ruby>隣<rt>りん</rt></ruby><ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby>の<ruby>把<rt>は</rt></ruby><ruby>握<rt>あく</rt></ruby>のため，<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>周<rt>しゅう</rt></ruby><ruby>辺<rt>へん</rt></ruby>の<ruby>状<rt>じょう</rt></ruby><ruby>況<rt>きょう</rt></ruby>，<ruby>近<rt>きん</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby>，<ruby>労<rt>ろう</rt></ruby><ruby>務<rt>む</rt></ruby>の<ruby>供<rt>きょう</rt></ruby><ruby>給<rt>きゅう</rt></ruby><ruby>元<rt>もと</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>調<rt>ちょう</rt></ruby><ruby>査<rt>さ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để nắm môi trường lân cận, tiến hành khảo sát tình hình xung quanh công trường, các công trình lân cận, nguồn cung cấp nhân công…"}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: "nguồn cung cấp nhân công" (労務の供給元) là hạng mục khảo sát phục vụ kế hoạch điều phối (調達計画: nhân công, vật tư, máy móc), không phải để nắm môi trường lân cận. Khảo sát môi trường lân cận gồm: tình hình xung quanh, công trình lân cận, giao thông, nhà dân, nguồn gây ồn/rung…
(1) Đúng: đường vận chuyển, đất công trình, đất văn phòng là khảo sát để vận chuyển vật tư và xác nhận mặt bằng.
(2) Đúng: địa chất, nước ngầm, nước rỉ là điều kiện tự nhiên của công trường.
(3) Đúng: đối chiếu bản vẽ thiết kế, bản chỉ dẫn với hiện trường để xác nhận khối lượng công việc.
(Ghi chú: trong đề in Furigana của 近接 là "きんりん", app sửa thành cách đọc đúng "きんせつ".)
Từ vựng:
• 事前調査 (じぜんちょうさ): Khảo sát trước
• 自然条件 (しぜんじょうけん): Điều kiện tự nhiên
• 湧水 (ゆうすい): Nước rỉ, nước phun ra
• 仕様書 (しようしょ): Bản chỉ dẫn kỹ thuật
• 労務の供給元 (ろうむのきょうきゅうもと): Nguồn cung cấp nhân công',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 52);

-- No.53
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 53, '施工管理',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するための<ruby>措<rt>そ</rt></ruby><ruby>置<rt>ち</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả về biện pháp phòng ngừa nguy hiểm cho người lao động dưới đây, mô tả nào SAI theo Luật An toàn vệ sinh lao động?',
  '[{"ja": "ジャッキ<ruby>式<rt>しき</rt></ruby>つり<ruby>上<rt>あ</rt></ruby>げ<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いた<ruby>荷<rt>に</rt></ruby>のつり<ruby>上<rt>あ</rt></ruby>げ，つり<ruby>下<rt>さ</rt></ruby>げ<ruby>等<rt>とう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>帽<rt>ぼう</rt></ruby>を<ruby>着<rt>ちゃく</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Khi làm các công việc nâng, hạ hàng… bằng máy nâng kiểu kích (jack), phải đội mũ bảo hộ."}, {"ja": "<ruby>高<rt>たか</rt></ruby>さ2 mの<ruby>箇<rt>か</rt></ruby><ruby>所<rt>しょ</rt></ruby>で<ruby>墜<rt>つい</rt></ruby><ruby>落<rt>らく</rt></ruby>の<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>がある<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>であって<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>床<rt>ゆか</rt></ruby>を<ruby>設<rt>もう</rt></ruby>けることが<ruby>困<rt>こん</rt></ruby><ruby>難<rt>なん</rt></ruby>なときは，<ruby>防<rt>ぼう</rt></ruby><ruby>網<rt>もう</rt></ruby>を<ruby>張<rt>は</rt></ruby>り，<ruby>要<rt>よう</rt></ruby><ruby>求<rt>きゅう</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>墜<rt>つい</rt></ruby><ruby>落<rt>らく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>器<rt>き</rt></ruby><ruby>具<rt>ぐ</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Khi làm việc ở nơi cao 2 m có nguy cơ rơi ngã mà khó bố trí sàn thao tác, phải căng lưới chống rơi và sử dụng dụng cụ chống rơi đạt tính năng yêu cầu."}, {"ja": "<ruby>明<rt>あか</rt></ruby>り<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，<ruby>物<rt>ぶっ</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>飛<rt>ひ</rt></ruby><ruby>来<rt>らい</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby>による<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するため，<ruby>保<rt>ほ</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>帽<rt>ぼう</rt></ruby>を<ruby>着<rt>ちゃく</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Khi đào hở (đào lộ thiên), để phòng nguy hiểm do vật bay tới hoặc rơi xuống, phải đội mũ bảo hộ."}, {"ja": "<ruby>高<rt>たか</rt></ruby>さ1.5 mの<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>の<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>た</rt></ruby>て，<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うときは，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>要<rt>よう</rt></ruby><ruby>求<rt>きゅう</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>墜<rt>つい</rt></ruby><ruby>落<rt>らく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>器<rt>き</rt></ruby><ruby>具<rt>ぐ</rt></ruby>を<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby>に<ruby>取<rt>と</rt></ruby>り<ruby>付<rt>つ</rt></ruby>けるための<ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>設<rt>もう</rt></ruby>け，かつ，<ruby>要<rt>よう</rt></ruby><ruby>求<rt>きゅう</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>墜<rt>つい</rt></ruby><ruby>落<rt>らく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>器<rt>き</rt></ruby><ruby>具<rt>ぐ</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Khi lắp dựng, tháo dỡ… giàn giáo có kết cấu cao 1,5 m, về nguyên tắc phải bố trí thiết bị để móc an toàn dụng cụ chống rơi và phải sử dụng dụng cụ chống rơi đạt tính năng yêu cầu."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả SAI.
(4) Sai: nghĩa vụ bố trí thiết bị móc và sử dụng dụng cụ chống rơi khi lắp dựng/tháo dỡ giàn giáo theo Quy tắc ATVSLĐ áp dụng cho giàn giáo có kết cấu cao từ 2 m trở lên, không phải 1,5 m.
(1) Đúng: công việc nâng/hạ hàng bằng máy nâng kiểu kích phải đội mũ bảo hộ.
(2) Đúng: nơi cao từ 2 m trở lên có nguy cơ rơi ngã, nếu khó bố trí sàn thao tác thì phải căng lưới chống rơi, cho dùng dụng cụ chống rơi (Điều 518).
(3) Đúng: công việc đào hở phải đội mũ bảo hộ để phòng vật bay/rơi (Điều 366).
Từ vựng:
• 墜落 (ついらく): Rơi ngã (từ trên cao)
• 作業床 (さぎょうゆか): Sàn thao tác
• 防網 (ぼうもう): Lưới chống rơi
• 要求性能墜落制止用器具 (ようきゅうせいのうついらくせいしようきぐ): Dụng cụ chống rơi đạt tính năng yêu cầu (dây an toàn)
• 保護帽 (ほごぼう): Mũ bảo hộ',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 53);

-- No.54
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 54, '施工管理',
  '<ruby>高<rt>たか</rt></ruby>さ5 m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>のコンクリート<ruby>造<rt>ぞう</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>伴<rt>ともな</rt></ruby>う<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するため<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>行<rt>おこな</rt></ruby>うべき<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả về những việc người sử dụng lao động (事業者) phải thực hiện để phòng ngừa nguy hiểm khi phá dỡ công trình bằng bê tông cao từ 5 m trở lên, mô tả nào SAI theo Luật An toàn vệ sinh lao động?',
  '[{"ja": "<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>には，<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby><ruby>係<rt>けい</rt></ruby>する<ruby>者<rt>もの</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>外<rt>がい</rt></ruby>の<ruby>立<rt>たち</rt></ruby><ruby>入<rt>い</rt></ruby>りを<ruby>禁<rt>きん</rt></ruby><ruby>止<rt>し</rt></ruby>する。", "vi": "Cấm người không liên quan đến công việc đó vào khu vực đang phá dỡ."}, {"ja": "<ruby>器<rt>き</rt></ruby><ruby>具<rt>ぐ</rt></ruby>，<ruby>工<rt>こう</rt></ruby><ruby>具<rt>ぐ</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>上<rt>あ</rt></ruby>げ，<ruby>又<rt>また</rt></ruby>は<ruby>下<rt>おろ</rt></ruby>すときは，つり<ruby>綱<rt>つな</rt></ruby>，つり<ruby>袋<rt>ぶくろ</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>させる。", "vi": "Khi kéo lên hoặc hạ xuống dụng cụ, đồ nghề…, cho người lao động sử dụng dây treo, túi treo…"}, {"ja": "<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>を<ruby>決<rt>けっ</rt></ruby><ruby>定<rt>てい</rt></ruby>し，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>直<rt>ちょく</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>指<rt>し</rt></ruby><ruby>揮<rt>き</rt></ruby>する。", "vi": "Quyết định phương pháp làm việc và bố trí người lao động, trực tiếp chỉ huy công việc."}, {"ja": "<ruby>強<rt>きょう</rt></ruby><ruby>風<rt>ふう</rt></ruby>，<ruby>大<rt>おお</rt></ruby><ruby>雨<rt>あめ</rt></ruby><ruby>等<rt>とう</rt></ruby><ruby>悪<rt>あく</rt></ruby><ruby>天<rt>てん</rt></ruby><ruby>候<rt>こう</rt></ruby>のため，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>について<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>が<ruby>予<rt>よ</rt></ruby><ruby>想<rt>そう</rt></ruby>されるときは，<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>中<rt>ちゅう</rt></ruby><ruby>止<rt>し</rt></ruby>する。", "vi": "Khi dự báo có nguy hiểm trong việc thực hiện công việc do thời tiết xấu như gió mạnh, mưa to…, dừng công việc đó."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả SAI.
(3) Sai: "quyết định phương pháp làm việc, bố trí người lao động và trực tiếp chỉ huy công việc" là nhiệm vụ của trưởng nhóm tác nghiệp (コンクリート造の工作物の解体等作業主任者, Quy tắc ATVSLĐ Điều 517-18), không phải việc người sử dụng lao động phải làm theo Điều 517-15.
(1) Đúng: cấm người không liên quan vào khu vực phá dỡ (Điều 517-15).
(2) Đúng: khi nâng/hạ dụng cụ phải cho dùng dây treo, túi treo (Điều 517-15).
(4) Đúng: gió mạnh, mưa to… dự báo nguy hiểm thì phải dừng công việc (Điều 517-15).
Từ vựng:
• 解体作業 (かいたいさぎょう): Công việc phá dỡ
• 立入禁止 (たちいりきんし): Cấm vào
• つり袋 (つりぶくろ): Túi treo
• 作業主任者 (さぎょうしゅにんしゃ): Trưởng nhóm tác nghiệp (người chủ nhiệm công việc)
• 悪天候 (あくてんこう): Thời tiết xấu',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 54);

-- No.55
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 55, '施工管理',
  'アスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>特<rt>とく</rt></ruby><ruby>性<rt>せい</rt></ruby>と<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về đặc tính chất lượng và phương pháp thí nghiệm của mặt đường bê tông nhựa dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "アスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>の<ruby>粒<rt>りゅう</rt></ruby><ruby>度<rt>ど</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>するためには，ふるい<ruby>分<rt>わ</rt></ruby>け<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để xác nhận thành phần hạt của vật liệu mặt đường bê tông nhựa, tiến hành thí nghiệm phân tích sàng."}, {"ja": "アスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>路<rt>ろ</rt></ruby><ruby>床<rt>しょう</rt></ruby>の<ruby>強<rt>つよ</rt></ruby>さを<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>するためには，<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để xác nhận cường độ của nền đường (路床) làm mặt đường bê tông nhựa, tiến hành thí nghiệm đầm nén."}, {"ja": "アスファルト<ruby>量<rt>りょう</rt></ruby>と<ruby>合<rt>ごう</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>粒<rt>りゅう</rt></ruby><ruby>度<rt>ど</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>するためには，アスファルト<ruby>抽<rt>ちゅう</rt></ruby><ruby>出<rt>しゅつ</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để xác nhận hàm lượng nhựa và thành phần hạt tổng hợp, tiến hành thí nghiệm chiết nhựa (asphalt extraction)."}, {"ja": "<ruby>加<rt>か</rt></ruby><ruby>熱<rt>ねつ</rt></ruby>アスファルト<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>するためには，マーシャル<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Để xác nhận độ ổn định của hỗn hợp bê tông nhựa nóng, tiến hành thí nghiệm độ ổn định Marshall."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: cường độ (sức chịu tải) của nền đường được xác nhận bằng thí nghiệm CBR (hoặc thí nghiệm bàn nén – 平板載荷試験). Thí nghiệm đầm nén dùng để tìm độ ẩm tối ưu và khối lượng thể tích khô lớn nhất.
(1) Đúng: thành phần hạt (粒度) của vật liệu xác nhận bằng thí nghiệm phân tích sàng.
(3) Đúng: thí nghiệm chiết nhựa tách nhựa ra để xác định hàm lượng nhựa và thành phần hạt tổng hợp của cốt liệu.
(4) Đúng: độ ổn định của hỗn hợp bê tông nhựa nóng xác nhận bằng thí nghiệm độ ổn định Marshall.
Từ vựng:
• 粒度 (りゅうど): Thành phần hạt
• ふるい分け試験 (ふるいわけしけん): Thí nghiệm phân tích sàng
• 路床 (ろしょう): Nền đường (lớp đất dưới móng)
• 締固め試験 (しめかためしけん): Thí nghiệm đầm nén
• 抽出試験 (ちゅうしゅつしけん): Thí nghiệm chiết (tách nhựa)',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 55);

-- No.56
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 56, '施工管理',
  '<ruby>呼<rt>よ</rt></ruby>び<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>21，スランプ12 cmと<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby>したレディーミクストコンクリート（JIS A 5308）の<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>について，<ruby>各<rt>かく</rt></ruby><ruby>項<rt>こう</rt></ruby><ruby>目<rt>もく</rt></ruby>の<ruby>判<rt>はん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby>を<strong><ruby>満<rt>まん</rt></ruby><ruby>足<rt>ぞく</rt></ruby>しないもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Đối với kết quả thí nghiệm bê tông trộn sẵn (JIS A 5308) chỉ định cường độ danh định 21, độ sụt 12 cm, kết quả nào dưới đây KHÔNG thỏa mãn tiêu chuẩn đánh giá của từng hạng mục?',
  '[{"ja": "<ruby>塩<rt>えん</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>イオン<ruby>量<rt>りょう</rt></ruby>の<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>は，0.1 $\\mathrm{kg/m^3}$ であった。", "vi": "Kết quả thí nghiệm hàm lượng ion clorua là 0,1 kg/m³."}, {"ja": "スランプ<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>の<ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>は，15.0 cmであった。", "vi": "Kết quả thí nghiệm độ sụt là 15,0 cm."}, {"ja": "3 <ruby>回<rt>かい</rt></ruby>の<ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>の<ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>値<rt>ち</rt></ruby>は，21.5 $\\mathrm{N/mm^2}$ であった。", "vi": "Giá trị trung bình của kết quả thí nghiệm cường độ nén 3 lần là 21,5 N/mm²."}, {"ja": "1 <ruby>回<rt>かい</rt></ruby>の<ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>は，20.5 $\\mathrm{N/mm^2}$ であった。", "vi": "Kết quả thí nghiệm cường độ nén 1 lần là 20,5 N/mm²."}]'::jsonb,
  1,
  'Đáp án (2) là kết quả KHÔNG thỏa mãn.
(2) Sai (không đạt): độ sụt chỉ định 12 cm (thuộc khoảng 8–18 cm) có sai số cho phép ±2,5 cm → phải nằm trong 9,5–14,5 cm; 15,0 cm vượt giới hạn.
(1) Đúng (đạt): hàm lượng ion clorua phải ≤ 0,30 kg/m³; 0,1 kg/m³ đạt.
(3) Đúng (đạt): trung bình 3 lần thử phải ≥ cường độ danh định 21 N/mm²; 21,5 đạt.
(4) Đúng (đạt): kết quả 1 lần thử phải ≥ 85% cường độ danh định = 0,85 × 21 = 17,85 N/mm²; 20,5 đạt.
Từ vựng:
• 呼び強度 (よびきょうど): Cường độ danh định
• レディーミクストコンクリート: Bê tông trộn sẵn (bê tông thương phẩm)
• 塩化物イオン量 (えんかぶつイオンりょう): Hàm lượng ion clorua
• 圧縮強度 (あっしゅくきょうど): Cường độ nén
• 判定基準 (はんていきじゅん): Tiêu chuẩn đánh giá',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 56);

-- No.57
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 57, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>周<rt>しゅう</rt></ruby><ruby>辺<rt>へん</rt></ruby>の<ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về biện pháp bảo vệ môi trường xung quanh công trường xây dựng dưới đây, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby><ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>の<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby><ruby>速<rt>そく</rt></ruby><ruby>度<rt>ど</rt></ruby>は，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>付<rt>ふ</rt></ruby><ruby>近<rt>きん</rt></ruby>の<ruby>状<rt>じょう</rt></ruby><ruby>況<rt>きょう</rt></ruby>によって<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>に<ruby>応<rt>おう</rt></ruby>じ<ruby>制<rt>せい</rt></ruby><ruby>限<rt>げん</rt></ruby>を<ruby>加<rt>くわ</rt></ruby>える<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>い，<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>や<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>する。", "vi": "Tốc độ chạy của xe vận chuyển được lập kế hoạch hạn chế khi cần tùy theo tình trạng đường sá và khu vực lân cận, để phòng ngừa tiếng ồn và rung động."}, {"ja": "ブルドーザで<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>押<rt>おし</rt></ruby><ruby>土<rt>ど</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>の，<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>や<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>の<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>として，<ruby>無<rt>む</rt></ruby><ruby>理<rt>り</rt></ruby>な<ruby>負<rt>ふ</rt></ruby><ruby>荷<rt>か</rt></ruby>をかけないようにし，<ruby>後<rt>こう</rt></ruby><ruby>進<rt>しん</rt></ruby><ruby>時<rt>じ</rt></ruby>の<ruby>高<rt>こう</rt></ruby><ruby>速<rt>そく</rt></ruby><ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby>を<ruby>避<rt>さ</rt></ruby>けて，ていねいに<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby>しなければならない。", "vi": "Biện pháp chống ồn và rung khi dùng máy ủi đào, đẩy đất: không cho máy chịu tải quá sức, tránh chạy lùi tốc độ cao, phải vận hành cẩn thận."}, {"ja": "<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>の<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>には，<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>源<rt>げん</rt></ruby>での<ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>，<ruby>伝<rt>でん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby><ruby>経<rt>けい</rt></ruby><ruby>路<rt>ろ</rt></ruby>での<ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>，<ruby>受<rt>じゅ</rt></ruby><ruby>音<rt>おん</rt></ruby><ruby>点<rt>てん</rt></ruby>での<ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>があるが，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>では<ruby>受<rt>じゅ</rt></ruby><ruby>音<rt>おん</rt></ruby><ruby>点<rt>てん</rt></ruby>での<ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>が<ruby>広<rt>ひろ</rt></ruby>く<ruby>行<rt>おこな</rt></ruby>われる。", "vi": "Phương pháp chống ồn gồm biện pháp tại nguồn phát sinh, trên đường truyền và tại điểm tiếp nhận âm; trong công trình xây dựng, biện pháp tại điểm tiếp nhận âm được áp dụng rộng rãi."}, {"ja": "<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>や<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>の<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>では，<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>や<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>の<ruby>絶<rt>ぜっ</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>値<rt>ち</rt></ruby>を<ruby>下<rt>さ</rt></ruby>げること<ruby>及<rt>およ</rt></ruby>び<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>の<ruby>短<rt>たん</rt></ruby><ruby>縮<rt>しゅく</rt></ruby>を<ruby>検<rt>けん</rt></ruby><ruby>討<rt>とう</rt></ruby>する。", "vi": "Trong biện pháp chống ồn và rung, xem xét giảm giá trị tuyệt đối của tiếng ồn, rung động và rút ngắn thời gian phát sinh."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả KHÔNG phù hợp.
(3) Sai: trong công trình xây dựng, biện pháp tại điểm tiếp nhận âm (nhà dân xung quanh: cách âm cửa sổ…) thường không khả thi; cơ bản là biện pháp tại nguồn phát sinh (dùng máy ít ồn, ít rung, chọn phương pháp thi công) và trên đường truyền (tường chắn âm…).
(1) Đúng: hạn chế tốc độ xe vận chuyển tùy tình trạng đường, khu vực để giảm ồn/rung.
(2) Đúng: máy ủi không chịu tải quá sức, tránh lùi tốc độ cao, vận hành cẩn thận để giảm ồn/rung.
(4) Đúng: giảm giá trị tuyệt đối của ồn/rung và rút ngắn thời gian phát sinh là hai hướng cơ bản.
Từ vựng:
• 環境保全対策 (かんきょうほぜんたいさく): Biện pháp bảo vệ môi trường
• 押土 (おしど): Đẩy đất (bằng máy ủi)
• 発生源 (はっせいげん): Nguồn phát sinh
• 伝搬経路 (でんぱんけいろ): Đường truyền (âm, rung)
• 受音点 (じゅおんてん): Điểm tiếp nhận âm',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 57);

-- No.58
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 58, '施工管理',
  '「<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>に<ruby>係<rt>かか</rt></ruby>る<ruby>資<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>再<rt>さい</rt></ruby><ruby>資<rt>し</rt></ruby><ruby>源<rt>げん</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>等<rt>とう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>法<rt>ほう</rt></ruby><ruby>律<rt>りつ</rt></ruby>」（<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby>リサイクル<ruby>法<rt>ほう</rt></ruby>）に<ruby>定<rt>さだ</rt></ruby>められている<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>資<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>するもの</strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Vật liệu nào dưới đây THUỘC "vật liệu xây dựng đặc định" được quy định trong "Luật về tái chế tài nguyên… đối với vật liệu dùng trong công trình xây dựng" (Luật Tái chế xây dựng)?',
  '[{"ja": "<ruby>廃<rt>はい</rt></ruby>プラスチック", "vi": "Nhựa (plastic) thải"}, {"ja": "アスファルト・コンクリート", "vi": "Bê tông nhựa (asphalt concrete)"}, {"ja": "ゴムくず", "vi": "Cao su phế liệu"}, {"ja": "<ruby>廃<rt>はい</rt></ruby><ruby>油<rt>ゆ</rt></ruby>", "vi": "Dầu thải"}]'::jsonb,
  1,
  'Đáp án (2) là vật liệu thuộc vật liệu xây dựng đặc định.
(2) Đúng (thuộc): bê tông nhựa (アスファルト・コンクリート) là một trong 4 loại vật liệu xây dựng đặc định.
(1) Sai (không thuộc): nhựa thải là chất thải công nghiệp nhưng không phải vật liệu xây dựng đặc định.
(3) Sai (không thuộc): cao su phế liệu không phải vật liệu xây dựng đặc định.
(4) Sai (không thuộc): dầu thải không phải vật liệu xây dựng đặc định.
→ 4 loại vật liệu xây dựng đặc định (Lệnh thi hành Luật Tái chế xây dựng Điều 1): bê tông, bê tông + sắt, gỗ, bê tông nhựa.
Từ vựng:
• 建設リサイクル法 (けんせつリサイクルほう): Luật Tái chế xây dựng
• 特定建設資材 (とくていけんせつしざい): Vật liệu xây dựng đặc định
• 再資源化 (さいしげんか): Tái chế thành tài nguyên
• 廃プラスチック (はいプラスチック): Nhựa thải
• 廃油 (はいゆ): Dầu thải',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 58);

-- No.59
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 59, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する①〜④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なものの<ruby>数<rt>かず</rt></ruby></strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
①ワーカビリティーとは，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby><ruby>性<rt>せい</rt></ruby>をいい，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>にはコーン<ruby>指<rt>し</rt></ruby><ruby>数<rt>すう</rt></ruby>で<ruby>判<rt>はん</rt></ruby><ruby>断<rt>だん</rt></ruby>される。
②リッパビリティーとは，<ruby>大<rt>おお</rt></ruby><ruby>型<rt>がた</rt></ruby>ブルドーザに<ruby>装<rt>そう</rt></ruby><ruby>着<rt>ちゃく</rt></ruby>されたリッパによって<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>できる<ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby>をいう。
③<ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>力<rt>りょく</rt></ruby>は，<ruby>単<rt>たん</rt></ruby><ruby>独<rt>どく</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>組<rt>く</rt></ruby>み<ruby>合<rt>あ</rt></ruby>わされた<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>当<rt>あ</rt></ruby>たりの<ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>量<rt>りょう</rt></ruby>で<ruby>表<rt>あらわ</rt></ruby>す。
④ダンプトラックの<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>効<rt>こう</rt></ruby><ruby>率<rt>りつ</rt></ruby>は，<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby><ruby>路<rt>ろ</rt></ruby>の<ruby>沿<rt>えん</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>条<rt>じょう</rt></ruby><ruby>件<rt>けん</rt></ruby>，<ruby>路<rt>ろ</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>態<rt>たい</rt></ruby>，<ruby>昼<rt>ちゅう</rt></ruby><ruby>夜<rt>や</rt></ruby>の<ruby>別<rt>べつ</rt></ruby><ruby>等<rt>とう</rt></ruby>で<ruby>変<rt>か</rt></ruby>わる。',
  'Trong 4 mô tả ①～④ về công việc của máy xây dựng dưới đây, SỐ mô tả phù hợp là bao nhiêu?
① Workability là khả năng di chuyển của máy xây dựng, thường được đánh giá bằng chỉ số cone.
② Rippability là mức độ có thể làm việc bằng răng xới (ripper) lắp trên máy ủi cỡ lớn.
③ Năng lực làm việc của máy làm đất được biểu thị bằng khối lượng công việc trung bình mỗi giờ của máy đơn lẻ hoặc tổ hợp máy.
④ Hiệu suất làm việc của xe ben thay đổi theo điều kiện dọc tuyến đường vận chuyển, tình trạng mặt đường, ban ngày hay ban đêm…',
  '[{"ja": "1つ", "vi": "1 mô tả"}, {"ja": "2つ", "vi": "2 mô tả"}, {"ja": "3つ", "vi": "3 mô tả"}, {"ja": "4つ", "vi": "4 mô tả"}]'::jsonb,
  2,
  'Đáp án (3): có 3 mô tả phù hợp (②, ③, ④).
① Sai: khả năng di chuyển của máy xây dựng trên nền đất là "trafficability" (トラフィカビリティー), đánh giá bằng chỉ số cone. "Workability" (ワーカビリティー) là tính dễ thi công của bê tông tươi.
② Đúng: rippability là mức độ đất đá có thể xới được bằng ripper lắp sau máy ủi cỡ lớn (đánh giá qua tốc độ sóng đàn hồi).
③ Đúng: năng lực làm việc của máy làm đất biểu thị bằng khối lượng công việc trung bình mỗi giờ (m³/h) của máy đơn lẻ hoặc tổ hợp.
④ Đúng: hiệu suất xe ben phụ thuộc điều kiện dọc tuyến, mặt đường, ngày/đêm…
→ Số mô tả phù hợp = 3 → (3).
Từ vựng:
• トラフィカビリティー: Khả năng di chuyển của máy trên nền đất
• コーン指数 (コーンしすう): Chỉ số cone
• リッパ: Răng xới (ripper)
• 作業能力 (さぎょうのうりょく): Năng lực làm việc
• 作業効率 (さぎょうこうりつ): Hiệu suất làm việc',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 59);

-- No.60
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 60, '施工管理',
  '<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>の<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ～ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
・<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>は，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>，［イ］が<ruby>主<rt>おも</rt></ruby>な<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>である。
・<ruby>仮<rt>かり</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>は，［ロ］，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>所<rt>しょ</rt></ruby>が<ruby>主<rt>おも</rt></ruby>な<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>である。
・<ruby>調<rt>ちょう</rt></ruby><ruby>達<rt>たつ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>は，［ハ］，<ruby>資<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>が<ruby>主<rt>おも</rt></ruby>な<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>である。
・<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>は，<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>，［ニ］が<ruby>主<rt>おも</rt></ruby>な<ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>である。',
  'Tổ hợp từ ngữ điền vào các ô trống (イ)～(ニ) trong đoạn văn về việc lập kế hoạch thi công dưới đây, tổ hợp nào phù hợp?
・Kế hoạch kỹ thuật thi công có nội dung chính là kế hoạch tác nghiệp và [イ].
・Kế hoạch công trình tạm có nội dung chính là [ロ] và văn phòng công trường.
・Kế hoạch điều phối (調達計画) có nội dung chính là [ハ] và kế hoạch vật tư.
・Kế hoạch quản lý có nội dung chính là kế hoạch quản lý chất lượng và [ニ].',
  '[{"ja": "イ：<ruby>労<rt>ろう</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>　ロ：<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>　ハ：<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>　ニ：<ruby>直<rt>ちょく</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>仮<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>", "vi": "(イ) Kế hoạch nhân công　(ロ) Đường công vụ　(ハ) Kế hoạch an toàn vệ sinh　(ニ) Kế hoạch công trình tạm trực tiếp"}, {"ja": "イ：<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>　ロ：<ruby>資<rt>し</rt></ruby><ruby>金<rt>きん</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>　ハ：<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>　ニ：<ruby>直<rt>ちょく</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>仮<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>", "vi": "(イ) Kế hoạch tiến độ　(ロ) Kế hoạch vốn　(ハ) Kế hoạch máy móc　(ニ) Kế hoạch công trình tạm trực tiếp"}, {"ja": "イ：<ruby>労<rt>ろう</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>　ロ：<ruby>資<rt>し</rt></ruby><ruby>金<rt>きん</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>　ハ：<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>　ニ：<ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>", "vi": "(イ) Kế hoạch nhân công　(ロ) Kế hoạch vốn　(ハ) Kế hoạch an toàn vệ sinh　(ニ) Kế hoạch bảo vệ môi trường"}, {"ja": "イ：<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>　ロ：<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>　ハ：<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>　ニ：<ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>", "vi": "(イ) Kế hoạch tiến độ　(ロ) Đường công vụ　(ハ) Kế hoạch máy móc　(ニ) Kế hoạch bảo vệ môi trường"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp phù hợp.
Phân loại kế hoạch thi công:
・Kế hoạch kỹ thuật thi công (施工技術計画): kế hoạch tác nghiệp, (イ) kế hoạch tiến độ (工程計画).
・Kế hoạch công trình tạm (仮設備計画): (ロ) đường công vụ (工事用道路), văn phòng công trường, bãi vật liệu… (công trình tạm trực tiếp/gián tiếp).
・Kế hoạch điều phối (調達計画): kế hoạch nhân công, (ハ) kế hoạch máy móc (機械計画), kế hoạch vật tư.
・Kế hoạch quản lý (管理計画): kế hoạch quản lý chất lượng, (ニ) kế hoạch bảo vệ môi trường (環境保全計画), kế hoạch an toàn vệ sinh…
(4) Đúng: (イ) tiến độ, (ロ) đường công vụ, (ハ) máy móc, (ニ) bảo vệ môi trường – khớp phân loại trên.
(1) Sai: kế hoạch nhân công thuộc kế hoạch điều phối, không thuộc kế hoạch kỹ thuật; an toàn vệ sinh thuộc kế hoạch quản lý; công trình tạm trực tiếp thuộc kế hoạch công trình tạm.
(2) Sai: kế hoạch vốn (資金計画) không thuộc kế hoạch công trình tạm; (ニ) công trình tạm trực tiếp không thuộc kế hoạch quản lý.
(3) Sai: (イ) nhân công, (ロ) vốn, (ハ) an toàn vệ sinh đều đặt sai nhóm.
Từ vựng:
• 施工技術計画 (せこうぎじゅつけいかく): Kế hoạch kỹ thuật thi công
• 仮設備計画 (かりせつびけいかく): Kế hoạch công trình tạm
• 調達計画 (ちょうたつけいかく): Kế hoạch điều phối (nhân công, máy, vật tư)
• 工程計画 (こうていけいかく): Kế hoạch tiến độ
• 環境保全計画 (かんきょうほぜんけいかく): Kế hoạch bảo vệ môi trường',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 60);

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
