-- =====================================================================
-- Dekiru 2kyu — 令和7年度 後期 (Reiwa 7 - Kỳ sau) · R7-2 · No.61 ～ No.66
-- Nguồn: 2q-doboku-r7-koki-mondai.pdf + 2q-doboku-r7-koki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.61→3, No.62→2, No.63→1, No.64→2, No.65→3, No.66→3
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn. Không đụng đề khác.
-- INSERT: đề chỉ tạo nếu chưa có; câu chỉ thêm nếu (exam_id, question_number) chưa tồn tại.
-- Ảnh: No.62 → cần upload (extract_figures.py --exam R7-2 --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select '令和7年度 後期 (Reiwa 7 - Kỳ sau)', 'R7-2', '2kyu', '1次', 66, 130, true, 4
where not exists (select 1 from public.exams where year_label = 'R7-2');

-- No.61
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 61, '施工管理',
  '<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①〜④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもののみを<ruby>全<rt>すべ</rt></ruby>てあげている<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せ</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
①<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>は，<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>が<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>よりも，やや<ruby>上<rt>うわ</rt></ruby><ruby>回<rt>まわ</rt></ruby>る<ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby>に<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>することが<ruby>望<rt>のぞ</rt></ruby>ましい。
②<ruby>常<rt>つね</rt></ruby>に<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>の<ruby>進<rt>しん</rt></ruby><ruby>捗<rt>ちょく</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>況<rt>きょう</rt></ruby>を<ruby>全<rt>ぜん</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>員<rt>いん</rt></ruby>に<ruby>周<rt>しゅう</rt></ruby><ruby>知<rt>ち</rt></ruby><ruby>徹<rt>てっ</rt></ruby><ruby>底<rt>てい</rt></ruby>させ，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>率<rt>りつ</rt></ruby>を<ruby>高<rt>たか</rt></ruby>めるように<ruby>努<rt>ど</rt></ruby><ruby>力<rt>りょく</rt></ruby>する。
③<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>順<rt>じゅん</rt></ruby><ruby>序<rt>じょ</rt></ruby>と<ruby>実<rt>じっ</rt></ruby><ruby>行<rt>こう</rt></ruby><ruby>予<rt>よ</rt></ruby><ruby>算<rt>さん</rt></ruby>をわかりやすく<ruby>図<rt>ず</rt></ruby><ruby>表<rt>ひょう</rt></ruby><ruby>化<rt>か</rt></ruby>したものである。
④<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>と<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>に<ruby>差<rt>さ</rt></ruby>が<ruby>生<rt>しょう</rt></ruby>じた<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>には，その<ruby>原<rt>げん</rt></ruby><ruby>因<rt>いん</rt></ruby>を<ruby>追<rt>つい</rt></ruby><ruby>及<rt>きゅう</rt></ruby>して<ruby>改<rt>かい</rt></ruby><ruby>善<rt>ぜん</rt></ruby>する。',
  'Trong 4 mô tả ①～④ dưới đây về quản lý tiến độ, tổ hợp nào liệt kê ĐẦY ĐỦ và CHỈ GỒM các mô tả phù hợp?
① Trong quản lý tiến độ, nên quản lý sao cho tiến độ thực tế hơi vượt (nhanh hơn) tiến độ kế hoạch một chút.
② Luôn thông báo triệt để tình hình tiến triển của tiến độ cho toàn bộ công nhân, cố gắng nâng cao năng suất làm việc.
③ Bảng tiến độ là biểu đồ thể hiện dễ hiểu trình tự thi công và dự toán thực hiện (実行予算) của công trình.
④ Khi phát sinh chênh lệch giữa tiến độ kế hoạch và tiến độ thực tế, phải truy tìm nguyên nhân và khắc phục.',
  '[{"ja": "①②", "vi": "①②"}, {"ja": "②③", "vi": "②③"}, {"ja": "①②④", "vi": "①②④"}, {"ja": "①③④", "vi": "①③④"}]'::jsonb,
  2,
  'Đáp án (3) là tổ hợp ①②④.
① Đúng: tiến độ thực tế nên nhỉnh hơn kế hoạch một chút để có dư địa ứng phó với thời tiết xấu, sự cố…; vượt quá nhiều lại gây lãng phí, ảnh hưởng chất lượng và an toàn.
② Đúng: cho toàn bộ công nhân nắm rõ tình hình tiến độ giúp mọi người có ý thức về mục tiêu, nâng cao năng suất.
③ Sai: bảng tiến độ thể hiện trình tự thi công và THỜI GIAN (số ngày cần thiết) của từng hạng mục; dự toán thực hiện (実行予算) thuộc quản lý chi phí, không phải nội dung của bảng tiến độ.
④ Đúng: khi tiến độ thực tế lệch so với kế hoạch phải tìm nguyên nhân và có biện pháp khắc phục (tăng nhân lực, máy móc, điều chỉnh trình tự…).
→ Các mô tả phù hợp: ①②④ → đáp án (3).
Từ vựng:
• 工程管理 (こうていかんり): Quản lý tiến độ
• 実施工程 (じっしこうてい) / 計画工程 (けいかくこうてい): Tiến độ thực tế / tiến độ kế hoạch
• 進捗状況 (しんちょくじょうきょう): Tình hình tiến triển
• 実行予算 (じっこうよさん): Dự toán thực hiện (ngân sách thi công nội bộ)
• 追及 (ついきゅう): Truy tìm, truy cứu',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 61);

-- No.62
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 62, '施工管理',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>のネットワーク<ruby>式<rt>しき</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ〜ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。ただし，<ruby>図<rt>ず</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>のイベント<ruby>間<rt>かん</rt></ruby>のA〜Hは<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>，<ruby>数<rt>すう</rt></ruby><ruby>字<rt>じ</rt></ruby>は<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>日<rt>にっ</rt></ruby><ruby>数<rt>すう</rt></ruby>を<ruby>表<rt>あらわ</rt></ruby>す。
・［イ］<ruby>及<rt>およ</rt></ruby>び［ロ］は，クリティカルパス<ruby>上<rt>じょう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>である。
・<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Fの<ruby>最<rt>さい</rt></ruby><ruby>早<rt>そう</rt></ruby><ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>刻<rt>こく</rt></ruby>は，［ハ］である。
・この<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>期<rt>き</rt></ruby>は，［ニ］である。',
  'Tổ hợp từ ngữ điền vào các ô trống (イ)～(ニ) trong đoạn văn về bảng tiến độ dạng mạng (network) ở hình dưới, tổ hợp nào ĐÚNG? Biết rằng A～H giữa các sự kiện (event) là các công việc, con số là số ngày thực hiện công việc.
・[イ] và [ロ] là các công việc nằm trên đường găng (critical path).
・Thời điểm bắt đầu sớm nhất của công việc F là [ハ].
・Thời gian thi công của toàn bộ tiến độ này là [ニ].',
  '[{"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>C　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>F　ハ：10 <ruby>日<rt>にち</rt></ruby>　ニ：22 <ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "(イ) Công việc C　(ロ) Công việc F　(ハ) Ngày 10　(ニ) 22 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>C　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>F　ハ：11 <ruby>日<rt>にち</rt></ruby>　ニ：22 <ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "(イ) Công việc C　(ロ) Công việc F　(ハ) Ngày 11　(ニ) 22 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>B　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>E　ハ：11 <ruby>日<rt>にち</rt></ruby>　ニ：21 <ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "(イ) Công việc B　(ロ) Công việc E　(ハ) Ngày 11　(ニ) 21 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>B　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>E　ハ：10 <ruby>日<rt>にち</rt></ruby>　ニ：21 <ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "(イ) Công việc B　(ロ) Công việc E　(ハ) Ngày 10　(ニ) 21 ngày"}]'::jsonb,
  1,
  'Đáp án (2) là tổ hợp đúng.
Tính thời điểm sớm nhất của các sự kiện (A=5, B=5, C=6, D=7, E=7, F=7, G=8, H=4; ③→④ là công việc giả, 0 ngày): ①=5 (A); ③=5+5=10 (B); ②=5+7=12 (D); ④=max(①+C=5+6=11, ③+0=10)=11; ⑤=max(③+E=10+7=17, ④+F=11+7=18)=18; ⑥=max(⑤+H=18+4=22, ②+G=12+8=20)=22.
→ Đường găng: A→C→F→H (5+6+7+4=22 ngày).
(1) Sai: (ハ) không phải ngày 10 — F phải chờ C xong ở ngày 11 (ngày 10 chỉ là thời điểm xong B).
(2) Đúng: C và F nằm trên đường găng; F bắt đầu sớm nhất ở ngày 11; tổng tiến độ 22 ngày.
(3) Sai: B, E không thuộc đường găng (A→B→E→H chỉ 5+5+7+4=21 ngày); tổng tiến độ là 22 ngày.
(4) Sai: sai cả đường găng (B, E), thời điểm bắt đầu của F (ngày 10) và tổng tiến độ (21 ngày).
Từ vựng:
• ネットワーク式工程表 (ネットワークしきこうていひょう): Bảng tiến độ dạng mạng
• クリティカルパス: Đường găng (critical path)
• 最早開始時刻 (さいそうかいしじこく): Thời điểm bắt đầu sớm nhất
• 工期 (こうき): Thời gian thi công
• ダミー (点線の矢印): Công việc giả, 0 ngày',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R7-2/q62.png'
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 62);

-- No.63
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 63, '施工管理',
  '<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>における，<ruby>墜<rt>つい</rt></ruby><ruby>落<rt>らく</rt></ruby>・<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>措<rt>そ</rt></ruby><ruby>置<rt>ち</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ〜ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
・<ruby>高<rt>たか</rt></ruby>さが2 m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>箇<rt>か</rt></ruby><ruby>所<rt>しょ</rt></ruby>で<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>において，<ruby>墜<rt>つい</rt></ruby><ruby>落<rt>らく</rt></ruby>により<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>を<ruby>及<rt>およ</rt></ruby>ぼすおそれのあるときは，［イ］を<ruby>組<rt>く</rt></ruby>み<ruby>立<rt>た</rt></ruby>てる<ruby>等<rt>とう</rt></ruby>の<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>により<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby>な［ロ］を<ruby>設<rt>もう</rt></ruby>ける。
・［イ］の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>に<ruby>応<rt>おう</rt></ruby>じて，［ハ］，［ニ］，<ruby>幅<rt>はば</rt></ruby><ruby>木<rt>き</rt></ruby>を<ruby>取<rt>とり</rt></ruby><ruby>付<rt>つ</rt></ruby>ける。',
  'Tổ hợp từ ngữ điền vào các ô trống (イ)～(ニ) trong đoạn văn dưới đây về biện pháp phòng chống ngã cao và vật rơi tại công trường, tổ hợp nào ĐÚNG theo Luật An toàn và Vệ sinh lao động?
・Khi làm việc ở nơi có độ cao từ 2 m trở lên mà có nguy cơ người lao động bị ngã, phải lắp đặt [ロ] an toàn bằng các biện pháp như dựng [イ].
・Tuỳ theo loại [イ], phải lắp [ハ], [ニ] và ván chắn chân (幅木).',
  '[{"ja": "イ：<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>床<rt>ゆか</rt></ruby>　ハ：<ruby>手<rt>て</rt></ruby>すり　ニ：<ruby>中<rt>なか</rt></ruby>さん", "vi": "(イ) Giàn giáo　(ロ) Sàn thao tác　(ハ) Lan can tay vịn　(ニ) Thanh giằng giữa"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>床<rt>ゆか</rt></ruby>　ロ：<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>　ハ：<ruby>囲<rt>かこ</rt></ruby>い　ニ：<ruby>中<rt>なか</rt></ruby>さん", "vi": "(イ) Sàn thao tác　(ロ) Giàn giáo　(ハ) Rào chắn　(ニ) Thanh giằng giữa"}, {"ja": "イ：<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>床<rt>ゆか</rt></ruby>　ハ：<ruby>手<rt>て</rt></ruby>すり　ニ：あて<ruby>板<rt>いた</rt></ruby>", "vi": "(イ) Giàn giáo　(ロ) Sàn thao tác　(ハ) Lan can tay vịn　(ニ) Tấm ốp (あて板)"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>床<rt>ゆか</rt></ruby>　ロ：<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>　ハ：<ruby>囲<rt>かこ</rt></ruby>い　ニ：あて<ruby>板<rt>いた</rt></ruby>", "vi": "(イ) Sàn thao tác　(ロ) Giàn giáo　(ハ) Rào chắn　(ニ) Tấm ốp (あて板)"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp đúng.
Theo Quy tắc An toàn và Vệ sinh lao động (労働安全衛生規則) Điều 518: khi làm việc ở nơi cao từ 2 m trở lên có nguy cơ ngã, phải dựng GIÀN GIÁO (足場) v.v. để lắp đặt SÀN THAO TÁC (作業床). Theo Điều 563, tuỳ loại giàn giáo, sàn thao tác của giàn giáo phải có các thiết bị chống ngã/chống rơi như LAN CAN (手すり), THANH GIẰNG GIỮA (中さん), ván chắn chân (幅木).
(1) Đúng: (イ) giàn giáo, (ロ) sàn thao tác, (ハ) tay vịn, (ニ) thanh giằng giữa.
(2) Sai: đảo ngược (イ)(ロ) — dựng giàn giáo để tạo sàn thao tác, không phải ngược lại; "rào chắn" (囲い) là biện pháp cho lỗ mở/mép sàn (Điều 519), không phải bộ phận của giàn giáo.
(3) Sai: (ニ) "あて板" (tấm ốp/tấm đệm) không phải thiết bị chống ngã gắn trên giàn giáo; đúng là thanh giằng giữa.
(4) Sai: sai cả (イ)(ロ)(ハ)(ニ).
Từ vựng:
• 墜落 (ついらく): Ngã từ trên cao
• 足場 (あしば): Giàn giáo
• 作業床 (さぎょうゆか): Sàn thao tác
• 手すり (てすり) / 中さん (なかさん): Lan can tay vịn / thanh giằng giữa
• 幅木 (はばき): Ván chắn chân',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 63);

-- No.64
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 64, '施工管理',
  '<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いた<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>において，<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>行<rt>おこな</rt></ruby>うべき<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の
①〜④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>正<rt>ただ</rt></ruby>しいものの<ruby>数<rt>かず</rt></ruby></strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
①<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>転<rt>てん</rt></ruby><ruby>倒<rt>とう</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>転<rt>てん</rt></ruby><ruby>落<rt>らく</rt></ruby>の<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>が<ruby>予<rt>よ</rt></ruby><ruby>想<rt>そう</rt></ruby>される<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>においては，<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>要<rt>よう</rt></ruby><ruby>求<rt>きゅう</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>墜<rt>つい</rt></ruby><ruby>落<rt>らく</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>器<rt>き</rt></ruby><ruby>具<rt>ぐ</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>させるように<ruby>努<rt>つと</rt></ruby>めなければならない。
②<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>席<rt>せき</rt></ruby>を<ruby>離<rt>はな</rt></ruby>れる<ruby>際<rt>さい</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>機<rt>き</rt></ruby>を<ruby>止<rt>と</rt></ruby>める，<ruby>又<rt>また</rt></ruby>は，<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby>ブレーキをかける<ruby>等<rt>とう</rt></ruby>の<ruby>措<rt>そ</rt></ruby><ruby>置<rt>ち</rt></ruby>を<ruby>講<rt>こう</rt></ruby>じさせなければならない。
③<ruby>岩<rt>がん</rt></ruby><ruby>石<rt>せき</rt></ruby>の<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby><ruby>等<rt>とう</rt></ruby>により<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>が<ruby>生<rt>しょう</rt></ruby>ずるおそれがある<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>で<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>堅<rt>けん</rt></ruby><ruby>固<rt>ご</rt></ruby>なヘッドガードを<ruby>装<rt>そう</rt></ruby><ruby>備<rt>び</rt></ruby>しなければならない。
④<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>修<rt>しゅう</rt></ruby><ruby>理<rt>り</rt></ruby>やアタッチメントの<ruby>装<rt>そう</rt></ruby><ruby>着<rt>ちゃく</rt></ruby>や<ruby>取<rt>と</rt></ruby>り<ruby>外<rt>はず</rt></ruby>しを<ruby>行<rt>おこな</rt></ruby>う<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>指<rt>し</rt></ruby><ruby>揮<rt>き</rt></ruby><ruby>者<rt>しゃ</rt></ruby>を<ruby>定<rt>さだ</rt></ruby>め，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>手<rt>て</rt></ruby><ruby>順<rt>じゅん</rt></ruby>を<ruby>決<rt>き</rt></ruby>めさせると<ruby>共<rt>とも</rt></ruby>に，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>指<rt>し</rt></ruby><ruby>揮<rt>き</rt></ruby><ruby>等<rt>とう</rt></ruby>をさせなければならない。',
  'Trong 4 mô tả ①～④ dưới đây về những việc người sử dụng lao động phải thực hiện khi làm việc bằng máy xây dựng loại xe (車両系建設機械), theo Luật An toàn và Vệ sinh lao động, SỐ mô tả ĐÚNG là bao nhiêu?
① Ở nơi dự đoán có nguy cơ máy bị lật hoặc rơi, phải cố gắng cho người lái sử dụng dụng cụ chống rơi đạt tính năng yêu cầu (dây đai an toàn toàn thân).
② Khi người lái rời ghế lái, phải cho người lái thực hiện các biện pháp như dừng động cơ, hoặc kéo phanh hành trình.
③ Khi làm việc ở nơi có nguy cơ gây nguy hiểm cho người lao động do đá rơi v.v., phải trang bị mái che bảo vệ đầu (ヘッドガード) chắc chắn.
④ Khi sửa chữa máy, lắp hoặc tháo thiết bị công tác (attachment), phải chỉ định người chỉ huy công việc, cho người đó quyết định trình tự thao tác và chỉ huy công việc.',
  '[{"ja": "1つ", "vi": "1 mô tả"}, {"ja": "2つ", "vi": "2 mô tả"}, {"ja": "3つ", "vi": "3 mô tả"}, {"ja": "4つ", "vi": "4 mô tả"}]'::jsonb,
  1,
  'Đáp án (2) là 2 mô tả đúng (③④).
① Sai: theo Quy tắc An toàn và Vệ sinh lao động Điều 157-2, ở nơi có nguy cơ máy bị lật/rơi phải dùng máy có kết cấu bảo vệ khi lật (転倒時保護構造) và cố gắng cho người lái thắt DÂY AN TOÀN GHẾ NGỒI (シートベルト). "要求性能墜落制止用器具" là dụng cụ chống ngã khi làm việc trên cao, không phải biện pháp cho người lái máy.
② Sai: theo Điều 160, khi rời ghế lái phải hạ gầu, lưỡi ủi… xuống mặt đất, dừng động cơ VÀ kéo phanh hành trình (phải làm cả hai), không phải "hoặc".
③ Đúng: Điều 153 — nơi có nguy cơ đá rơi v.v. phải trang bị ヘッドガード chắc chắn cho máy.
④ Đúng: Điều 165 — khi sửa chữa hoặc lắp/tháo attachment phải chỉ định người chỉ huy công việc, quyết định trình tự và chỉ huy công việc.
→ Số mô tả đúng: 2 → đáp án (2).
Từ vựng:
• 車両系建設機械 (しゃりょうけいけんせつきかい): Máy xây dựng loại xe
• 転倒 (てんとう) / 転落 (てんらく): Lật / rơi xuống
• 原動機 (げんどうき): Động cơ
• 作業指揮者 (さぎょうしきしゃ): Người chỉ huy công việc
• 装着 (そうちゃく) / 取り外し (とりはずし): Lắp vào / tháo ra',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 64);

-- No.65
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 65, '施工管理',
  '<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる$\bar{x}$-R <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①〜④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもののみを<ruby>全<rt>すべ</rt></ruby>てあげている<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せ</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
①<ruby>各<rt>かく</rt></ruby><ruby>組<rt>くみ</rt></ruby>ごとのデータの<ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>値<rt>ち</rt></ruby> $\bar{x}$ を<ruby>計<rt>けい</rt></ruby><ruby>算<rt>さん</rt></ruby>する。
②<ruby>各<rt>かく</rt></ruby><ruby>組<rt>くみ</rt></ruby>についてデータの<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby>と<ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby>との<ruby>差<rt>さ</rt></ruby>Rを<ruby>計<rt>けい</rt></ruby><ruby>算<rt>さん</rt></ruby>する。
③<ruby>方<rt>ほう</rt></ruby><ruby>眼<rt>がん</rt></ruby><ruby>紙<rt>し</rt></ruby>または<ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>な<ruby>用<rt>よう</rt></ruby><ruby>紙<rt>し</rt></ruby>に，<ruby>左<rt>ひだり</rt></ruby><ruby>端<rt>はし</rt></ruby>に $\bar{x}$ とRを<ruby>縦<rt>たて</rt></ruby>に<ruby>目<rt>め</rt></ruby><ruby>盛<rt>も</rt></ruby>り，<ruby>横<rt>よこ</rt></ruby>に<ruby>組<rt>くみ</rt></ruby>の<ruby>番<rt>ばん</rt></ruby><ruby>号<rt>ごう</rt></ruby>を<ruby>目<rt>め</rt></ruby><ruby>盛<rt>も</rt></ruby>る。
④<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>線<rt>せん</rt></ruby>として，<ruby>中<rt>ちゅう</rt></ruby><ruby>心<rt>しん</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>上<rt>じょう</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>界<rt>かい</rt></ruby>（UCL）・<ruby>下<rt>か</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>界<rt>かい</rt></ruby>（LCL）の<ruby>計<rt>けい</rt></ruby><ruby>算<rt>さん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。',
  'Trong 4 mô tả ①～④ dưới đây về cách lập biểu đồ kiểm soát x̄-R dùng trong quản lý chất lượng, tổ hợp nào liệt kê ĐẦY ĐỦ và CHỈ GỒM các mô tả phù hợp?
① Tính giá trị trung bình x̄ của dữ liệu trong từng nhóm.
② Với từng nhóm, tính hiệu R giữa giá trị lớn nhất và giá trị trung bình của dữ liệu.
③ Trên giấy kẻ ô hoặc giấy thích hợp, chia vạch x̄ và R theo trục đứng ở mép trái, chia vạch số thứ tự nhóm theo trục ngang.
④ Tính toán các đường kiểm soát gồm đường trung tâm, giới hạn kiểm soát trên (UCL) và giới hạn kiểm soát dưới (LCL).',
  '[{"ja": "①②", "vi": "①②"}, {"ja": "③④", "vi": "③④"}, {"ja": "①③④", "vi": "①③④"}, {"ja": "②③④", "vi": "②③④"}]'::jsonb,
  2,
  'Đáp án (3) là tổ hợp ①③④.
① Đúng: bước đầu tiên là tính giá trị trung bình x̄ của mỗi nhóm (mỗi nhóm thường gồm n = 4～5 số liệu).
② Sai: R (範囲, khoảng biến thiên) là hiệu giữa giá trị LỚN NHẤT và giá trị NHỎ NHẤT trong nhóm, không phải hiệu giữa giá trị lớn nhất và giá trị trung bình.
③ Đúng: trục tung ở mép trái ghi thang x̄ và R, trục hoành ghi số thứ tự nhóm.
④ Đúng: tính các đường kiểm soát — đường trung tâm (CL), giới hạn kiểm soát trên UCL và dưới LCL — rồi vẽ lên biểu đồ.
→ Các mô tả phù hợp: ①③④ → đáp án (3).
Từ vựng:
• 管理図 (かんりず): Biểu đồ kiểm soát
• 平均値 (へいきんち): Giá trị trung bình
• 範囲 (はんい) R: Khoảng biến thiên (max − min)
• 上方管理限界 (じょうほうかんりげんかい): Giới hạn kiểm soát trên (UCL)
• 中心線 (ちゅうしんせん): Đường trung tâm',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 65);

-- No.66
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 66, '施工管理',
  '<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めにおける<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①〜④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもののみを<ruby>全<rt>すべ</rt></ruby>てあげている<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せ</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
①<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>を<ruby>水<rt>すい</rt></ruby><ruby>平<rt>へい</rt></ruby>に<ruby>敷<rt>し</rt></ruby>くことと，<ruby>均<rt>きん</rt></ruby><ruby>等<rt>とう</rt></ruby>に<ruby>締<rt>し</rt></ruby>め<ruby>固<rt>かた</rt></ruby>めることが<ruby>大<rt>たい</rt></ruby><ruby>切<rt>せつ</rt></ruby>である。
②<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>が<ruby>最<rt>もっと</rt></ruby>もよく<ruby>締<rt>し</rt></ruby>まる<ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>を<ruby>最<rt>さい</rt></ruby><ruby>適<rt>てき</rt></ruby><ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>といい，このときに<ruby>得<rt>え</rt></ruby>られる<ruby>乾<rt>かん</rt></ruby><ruby>燥<rt>そう</rt></ruby><ruby>密<rt>みつ</rt></ruby><ruby>度<rt>ど</rt></ruby>のことを<ruby>最<rt>さい</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>乾<rt>かん</rt></ruby><ruby>燥<rt>そう</rt></ruby><ruby>密<rt>みつ</rt></ruby><ruby>度<rt>ど</rt></ruby>という。
③<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>は，<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>重<rt>じゅう</rt></ruby><ruby>量<rt>りょう</rt></ruby>や<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>，<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>仕<rt>し</rt></ruby><ruby>様<rt>よう</rt></ruby><ruby>書<rt>しょ</rt></ruby>に<ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby>する<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。
④ICT <ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>での<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>生<rt>せい</rt></ruby><ruby>産<rt>さん</rt></ruby><ruby>性<rt>せい</rt></ruby>の<ruby>向<rt>こう</rt></ruby><ruby>上<rt>じょう</rt></ruby>や<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>性<rt>せい</rt></ruby>の<ruby>向<rt>こう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>働<rt>はたら</rt></ruby>き<ruby>方<rt>かた</rt></ruby><ruby>改<rt>かい</rt></ruby><ruby>革<rt>かく</rt></ruby>への<ruby>対<rt>たい</rt></ruby><ruby>応<rt>おう</rt></ruby>と<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby>の<ruby>向<rt>こう</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>等<rt>とう</rt></ruby>が<ruby>期<rt>き</rt></ruby><ruby>待<rt>たい</rt></ruby>されている。',
  'Trong 4 mô tả ①～④ dưới đây về quản lý chất lượng trong công tác đầm nén đất đắp, tổ hợp nào liệt kê ĐẦY ĐỦ và CHỈ GỒM các mô tả phù hợp?
① Trong thi công đất đắp, điều quan trọng là rải vật liệu đắp nằm ngang và đầm nén đồng đều.
② Độ ẩm mà tại đó đất đắp được đầm chặt nhất gọi là độ ẩm tối ưu, và khối lượng thể tích khô đạt được lúc đó gọi là khối lượng thể tích khô lớn nhất.
③ Phương thức quy định phương pháp thi công là phương pháp quy định trong chỉ dẫn kỹ thuật về trọng lượng máy đầm, thời gian đầm nén, loại vật liệu đắp v.v.
④ Thi công bằng máy xây dựng ICT được kỳ vọng nâng cao năng suất, nâng cao an toàn, đáp ứng cải cách cách làm việc và nâng cao chất lượng.',
  '[{"ja": "①②", "vi": "①②"}, {"ja": "③④", "vi": "③④"}, {"ja": "①②④", "vi": "①②④"}, {"ja": "①③④", "vi": "①③④"}]'::jsonb,
  2,
  'Đáp án (3) là tổ hợp ①②④.
① Đúng: đất đắp phải được rải thành từng lớp nằm ngang với chiều dày đều và đầm nén đồng đều thì mới đạt chất lượng ổn định.
② Đúng: đúng định nghĩa độ ẩm tối ưu (最適含水比) và khối lượng thể tích khô lớn nhất (最大乾燥密度) trên đường cong đầm nén.
③ Sai: phương thức quy định phương pháp thi công (工法規定方式) quy định trong chỉ dẫn kỹ thuật LOẠI MÁY ĐẦM, SỐ LƯỢT ĐẦM, CHIỀU DÀY RẢI MỖI LỚP…; không quy định trọng lượng máy, thời gian đầm hay loại vật liệu như đề nêu.
④ Đúng: ICT施工 (máy điều khiển bằng GNSS, khảo sát 3D…) được kỳ vọng nâng cao năng suất, an toàn, chất lượng và đáp ứng cải cách cách làm việc.
→ Các mô tả phù hợp: ①②④ → đáp án (3).
Từ vựng:
• 締固め (しめかため): Đầm nén
• 最適含水比 (さいてきがんすいひ): Độ ẩm tối ưu
• 最大乾燥密度 (さいだいかんそうみつど): Khối lượng thể tích khô lớn nhất
• 工法規定方式 (こうほうきていほうしき): Phương thức quy định phương pháp thi công
• 仕様書 (しようしょ): Chỉ dẫn kỹ thuật',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 66);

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
