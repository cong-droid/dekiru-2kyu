-- =====================================================================
-- Dekiru 2kyu — 令和7年度 前期 (Reiwa 7 - Kỳ trước) · R7-1 · No.61 ～ No.66
-- Nguồn: 2q-doboku-r7-zenki-mondai.pdf + 2q-doboku-r7-zenki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.61→1, No.62→1, No.63→1, No.64→3, No.65→2, No.66→3
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn. Không đụng đề khác.
-- INSERT: đề chỉ tạo nếu chưa có; câu chỉ thêm nếu (exam_id, question_number) chưa tồn tại.
-- Ảnh: No.62 → cần upload (extract_figures.py --exam R7-1 --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select '令和7年度 前期 (Reiwa 7 - Kỳ trước)', 'R7-1', '2kyu', '1次', 66, 130, true, 3
where not exists (select 1 from public.exams where year_label = 'R7-1');

-- No.61
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 61, '施工管理',
  '<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>の<ruby>名<rt>めい</rt></ruby><ruby>称<rt>しょう</rt></ruby>と<ruby>特<rt>とく</rt></ruby><ruby>徴<rt>ちょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①〜④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもののみを<ruby>全<rt>すべ</rt></ruby>てあげている<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せ</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
①ネットワーク<ruby>式<rt>しき</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>を<ruby>系<rt>けい</rt></ruby><ruby>統<rt>とう</rt></ruby><ruby>立<rt>だ</rt></ruby>てて<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>相<rt>そう</rt></ruby><ruby>互<rt>ご</rt></ruby>の<ruby>関<rt>かん</rt></ruby><ruby>連<rt>れん</rt></ruby>，<ruby>順<rt>じゅん</rt></ruby><ruby>序<rt>じょ</rt></ruby>，<ruby>日<rt>にっ</rt></ruby><ruby>数<rt>すう</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>表<rt>あらわ</rt></ruby>した<ruby>図<rt>ず</rt></ruby><ruby>表<rt>ひょう</rt></ruby>である。
②<ruby>出<rt>で</rt></ruby><ruby>来<rt>き</rt></ruby><ruby>高<rt>だか</rt></ruby><ruby>累<rt>るい</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>出<rt>で</rt></ruby><ruby>来<rt>き</rt></ruby><ruby>高<rt>だか</rt></ruby><ruby>比<rt>ひ</rt></ruby><ruby>率<rt>りつ</rt></ruby>の<ruby>累<rt>るい</rt></ruby><ruby>計<rt>けい</rt></ruby>を<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby>で<ruby>表<rt>あらわ</rt></ruby>した<ruby>図<rt>ず</rt></ruby><ruby>表<rt>ひょう</rt></ruby>である。
③バーチャートは，<ruby>出<rt>で</rt></ruby><ruby>来<rt>き</rt></ruby><ruby>高<rt>だか</rt></ruby>を<ruby>縦<rt>たて</rt></ruby><ruby>軸<rt>じく</rt></ruby>にとり，<ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>ごとの<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>を<ruby>斜<rt>しゃ</rt></ruby><ruby>線<rt>せん</rt></ruby>で<ruby>表<rt>あらわ</rt></ruby>した<ruby>図<rt>ず</rt></ruby><ruby>表<rt>ひょう</rt></ruby>である。
④グラフ<ruby>式<rt>しき</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>は，<ruby>縦<rt>たて</rt></ruby><ruby>軸<rt>じく</rt></ruby>に<ruby>部<rt>ぶ</rt></ruby><ruby>分<rt>ぶん</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>をとり，<ruby>横<rt>よこ</rt></ruby><ruby>軸<rt>じく</rt></ruby>に<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>に<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>な<ruby>日<rt>にっ</rt></ruby><ruby>数<rt>すう</rt></ruby>を<ruby>棒<rt>ぼう</rt></ruby><ruby>線<rt>せん</rt></ruby>で<ruby>表<rt>あらわ</rt></ruby>した<ruby>図<rt>ず</rt></ruby><ruby>表<rt>ひょう</rt></ruby>である。',
  'Trong 4 mô tả ①～④ dưới đây về tên gọi và đặc điểm của các loại bảng tiến độ, tổ hợp nào liệt kê ĐẦY ĐỦ và CHỈ GỒM các mô tả phù hợp?
① Bảng tiến độ dạng mạng (network) là biểu đồ sắp xếp nội dung công trình một cách có hệ thống, thể hiện mối liên hệ giữa các công việc, trình tự, số ngày….
② Đường cong luỹ kế khối lượng hoàn thành là biểu đồ thể hiện bằng đường cong giá trị luỹ kế của tỉ lệ khối lượng hoàn thành của toàn bộ công trình.
③ Biểu đồ thanh ngang (bar chart) là biểu đồ lấy khối lượng hoàn thành làm trục tung và thể hiện tiến độ của từng hạng mục bằng đường xiên.
④ Bảng tiến độ dạng đồ thị là biểu đồ lấy các hạng mục công việc làm trục tung, trục hoành là số ngày cần thiết và thể hiện bằng các thanh ngang.',
  '[{"ja": "①②", "vi": "①②"}, {"ja": "①④", "vi": "①④"}, {"ja": "①②③", "vi": "①②③"}, {"ja": "②③④", "vi": "②③④"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp ①②.
① Đúng: bảng tiến độ dạng mạng thể hiện rõ quan hệ trước–sau giữa các công việc, trình tự và số ngày, từ đó tìm được đường găng (critical path).
② Đúng: đường cong luỹ kế khối lượng hoàn thành biểu diễn giá trị luỹ kế của tỉ lệ hoàn thành toàn công trình theo thời gian, thường có dạng chữ S.
③ Sai: "lấy khối lượng hoàn thành làm trục tung, mỗi hạng mục là một đường xiên" là đặc điểm của bảng tiến độ dạng ĐỒ THỊ (グラフ式工程表). Bar chart lấy hạng mục làm trục tung, ngày làm trục hoành, thể hiện bằng thanh ngang.
④ Sai: "trục tung là hạng mục, trục hoành là số ngày, thể hiện bằng thanh ngang" là đặc điểm của BAR CHART (バーチャート), không phải bảng tiến độ dạng đồ thị.
→ Các mô tả phù hợp: ①② → đáp án (1).
Từ vựng:
• 工程表 (こうていひょう): Bảng tiến độ
• ネットワーク式工程表 (ネットワークしきこうていひょう): Bảng tiến độ dạng mạng
• 出来高累計曲線 (できだかるいけいきょくせん): Đường cong luỹ kế khối lượng hoàn thành
• 縦軸 (たてじく) / 横軸 (よこじく): Trục tung / trục hoành
• 斜線 (しゃせん): Đường xiên',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 61);

-- No.62
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 62, '施工管理',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>のネットワーク<ruby>式<rt>しき</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ～ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。ただし，<ruby>図<rt>ず</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>のイベント<ruby>間<rt>かん</rt></ruby>のＡ〜Ｈは<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>容<rt>よう</rt></ruby>，<ruby>数<rt>すう</rt></ruby><ruby>字<rt>じ</rt></ruby>は<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>日<rt>にっ</rt></ruby><ruby>数<rt>すう</rt></ruby>を<ruby>表<rt>あらわ</rt></ruby>す。
・［イ］<ruby>及<rt>およ</rt></ruby>び［ロ］は，クリティカルパス<ruby>上<rt>じょう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>である。
・<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｆの<ruby>最<rt>さい</rt></ruby><ruby>早<rt>そう</rt></ruby><ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>刻<rt>こく</rt></ruby>は，［ハ］である。
・この<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>期<rt>き</rt></ruby>は，［ニ］である。',
  'Tổ hợp từ ngữ điền vào các ô trống (イ)～(ニ) trong đoạn văn về bảng tiến độ dạng mạng (network) ở hình dưới, tổ hợp nào ĐÚNG? Biết rằng A～H giữa các sự kiện (event) là các công việc, con số là số ngày thực hiện công việc.
・[イ] và [ロ] là các công việc nằm trên đường găng (critical path).
・Thời điểm bắt đầu sớm nhất của công việc F là [ハ].
・Thời gian thi công của toàn bộ tiến độ này là [ニ].',
  '[{"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｂ　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｅ　ハ：8<ruby>日<rt>にち</rt></ruby>　ニ：16<ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "(イ) Công việc B　(ロ) Công việc E　(ハ) Ngày 8　(ニ) 16 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｃ　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｆ　ハ：7<ruby>日<rt>にち</rt></ruby>　ニ：15<ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "(イ) Công việc C　(ロ) Công việc F　(ハ) Ngày 7　(ニ) 15 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｂ　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｅ　ハ：7<ruby>日<rt>にち</rt></ruby>　ニ：16<ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "(イ) Công việc B　(ロ) Công việc E　(ハ) Ngày 7　(ニ) 16 ngày"}, {"ja": "イ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｃ　ロ：<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>Ｆ　ハ：8<ruby>日<rt>にち</rt></ruby>　ニ：15<ruby>日<rt>にち</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "(イ) Công việc C　(ロ) Công việc F　(ハ) Ngày 8　(ニ) 15 ngày"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp đúng.
Tính thời điểm sớm nhất của các sự kiện: ①=3 (A); ③=3+5=8 (B); ④=max(①+C=3+4=7, ③+công việc giả 0=8)=8; ②=3+5=8 (D); ⑤=max(③+E=8+5=13, ④+F=8+4=12)=13; ⑥=max(⑤+H=13+3=16, ②+G=8+6=14)=16.
→ Đường găng: A→B→E→H (3+5+5+3=16 ngày).
(1) Đúng: B và E nằm trên đường găng; F phải chờ cả C (ngày 7) và B qua công việc giả (ngày 8) nên bắt đầu sớm nhất ngày 8; tổng tiến độ 16 ngày.
(2) Sai: C, F không thuộc đường găng (A→C→F→H chỉ 14 ngày); F không thể bắt đầu ngày 7 vì công việc giả ③→④ bắt F chờ B xong (ngày 8); tổng tiến độ là 16 ngày.
(3) Sai: (ハ) phải là ngày 8 (quên công việc giả ③→④ sẽ ra ngày 7).
(4) Sai: (イ)(ロ) phải là B và E; (ニ) phải là 16 ngày.
Từ vựng:
• ネットワーク式工程表 (ネットワークしきこうていひょう): Bảng tiến độ dạng mạng
• クリティカルパス: Đường găng (critical path)
• 最早開始時刻 (さいそうかいしじこく): Thời điểm bắt đầu sớm nhất
• 作業日数 (さぎょうにっすう): Số ngày thực hiện công việc
• 工期 (こうき): Thời gian thi công',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R7-1/q62.png'
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 62);

-- No.63
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 63, '施工管理',
  '<ruby>高<rt>たか</rt></ruby>さ2m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>（<ruby>一<rt>ひと</rt></ruby><ruby>側<rt>かわ</rt></ruby><ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>及<rt>およ</rt></ruby>びつり<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>を<ruby>除<rt>のぞ</rt></ruby>く）の<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ～ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>数<rt>すう</rt></ruby><ruby>値<rt>ち</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
・<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>床<rt>ゆか</rt></ruby><ruby>材<rt>ざい</rt></ruby>が<ruby>転<rt>てん</rt></ruby><ruby>位<rt>い</rt></ruby>し<ruby>脱<rt>だつ</rt></ruby><ruby>落<rt>らく</rt></ruby>しないように<ruby>取<rt>と</rt></ruby>り<ruby>付<rt>つ</rt></ruby>ける<ruby>支<rt>し</rt></ruby><ruby>持<rt>じ</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>数<rt>かず</rt></ruby>は，［イ］<ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>とする。
・<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>床<rt>ゆか</rt></ruby>の<ruby>幅<rt>はば</rt></ruby>は，［ロ］cm <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>とする。
・<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>床<rt>ゆか</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>間<rt>かん</rt></ruby>の<ruby>隙<rt>すき</rt></ruby><ruby>間<rt>ま</rt></ruby>は，［ハ］cm <ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>とする。
・<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>床<rt>ゆか</rt></ruby>より<ruby>物<rt>ぶっ</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>落<rt>らっ</rt></ruby><ruby>下<rt>か</rt></ruby>のおそれがあるときに<ruby>設<rt>もう</rt></ruby>ける<ruby>幅<rt>はば</rt></ruby><ruby>木<rt>き</rt></ruby>の<ruby>高<rt>たか</rt></ruby>さは，［ニ］cm <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>とする。',
  'Theo Luật An toàn và Vệ sinh lao động, tổ hợp con số điền vào các ô trống (イ)～(ニ) trong đoạn văn về an toàn của giàn giáo cao từ 2 m trở lên (trừ giàn giáo một hàng cột và giàn giáo treo) dưới đây, tổ hợp nào ĐÚNG?
・Số vật đỡ để gắn tấm sàn giàn giáo sao cho tấm sàn không bị xê dịch, rơi tuột là từ [イ] trở lên.
・Chiều rộng sàn thao tác của giàn giáo là từ [ロ] cm trở lên.
・Khe hở giữa các tấm sàn giàn giáo là [ハ] cm trở xuống.
・Khi có nguy cơ vật rơi từ sàn thao tác, chiều cao tấm chắn chân (幅木) phải lắp là từ [ニ] cm trở lên.',
  '[{"ja": "イ：2　ロ：40　ハ：3　ニ：10", "vi": "(イ) 2　(ロ) 40　(ハ) 3　(ニ) 10"}, {"ja": "イ：3　ロ：30　ハ：5　ニ：10", "vi": "(イ) 3　(ロ) 30　(ハ) 5　(ニ) 10"}, {"ja": "イ：3　ロ：40　ハ：3　ニ：5", "vi": "(イ) 3　(ロ) 40　(ハ) 3　(ニ) 5"}, {"ja": "イ：2　ロ：30　ハ：5　ニ：5", "vi": "(イ) 2　(ロ) 30　(ハ) 5　(ニ) 5"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp đúng.
Theo Quy tắc An toàn Vệ sinh lao động (労働安全衛生規則) Điều 563, sàn thao tác của giàn giáo cao từ 2 m trở lên phải:
• rộng từ 40 cm trở lên, khe hở giữa các tấm sàn từ 3 cm trở xuống;
• tấm sàn được gắn vào từ 2 vật đỡ trở lên để không xê dịch, rơi tuột;
• khi có nguy cơ vật rơi: lắp tấm chắn chân (幅木) cao từ 10 cm trở lên, lưới chắn hoặc tấm lưới (メッシュシート)….
(1) Đúng: 2 – 40 – 3 – 10.
(2) Sai: vật đỡ từ 2 trở lên (không phải 3); chiều rộng 40 cm (không phải 30); khe hở 3 cm (không phải 5).
(3) Sai: (イ) là 2; tấm chắn chân cao từ 10 cm (không phải 5).
(4) Sai: chiều rộng 40 cm, khe hở 3 cm, tấm chắn chân 10 cm.
Từ vựng:
• 足場 (あしば): Giàn giáo
• 作業床 (さぎょうゆか): Sàn thao tác
• 床材 (ゆかざい): Tấm sàn
• 隙間 (すきま): Khe hở
• 幅木 (はばき): Tấm chắn chân (chống vật rơi)',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 63);

-- No.64
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 64, '施工管理',
  '<ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby>クレーンを<ruby>用<rt>もち</rt></ruby>いた<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>において，<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>行<rt>おこな</rt></ruby>うべき<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ～ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，クレーン<ruby>等<rt>とう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>則<rt>そく</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
・<ruby>強<rt>きょう</rt></ruby><ruby>風<rt>ふう</rt></ruby>のため，<ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby>クレーンの<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>について<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>が<ruby>予<rt>よ</rt></ruby><ruby>想<rt>そう</rt></ruby>されるときは，<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を［イ］しなければならない。
・<ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby>クレーンの<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>及<rt>およ</rt></ruby>び［ロ］<ruby>者<rt>しゃ</rt></ruby>が<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby>クレーンの<ruby>定<rt>てい</rt></ruby><ruby>格<rt>かく</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>を<ruby>常<rt>じょう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>知<rt>し</rt></ruby>ることができるよう，<ruby>表<rt>ひょう</rt></ruby><ruby>示<rt>じ</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>措<rt>そ</rt></ruby><ruby>置<rt>ち</rt></ruby>を<ruby>講<rt>こう</rt></ruby>じなければならない。
・<ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby>クレーンの<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>においては，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として［ハ］を<ruby>行<rt>おこな</rt></ruby>う<ruby>者<rt>もの</rt></ruby>を<ruby>指<rt>し</rt></ruby><ruby>名<rt>めい</rt></ruby>しなければならない。
・<ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby>クレーンの<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>を，<ruby>荷<rt>に</rt></ruby>をつったままで［ニ］から<ruby>離<rt>はな</rt></ruby>れさせてはならない。',
  'Theo Quy tắc an toàn cần trục…, tổ hợp từ ngữ điền vào các ô trống (イ)～(ニ) trong đoạn văn về những việc người sử dụng lao động phải làm khi thi công bằng cần trục di động dưới đây, tổ hợp nào ĐÚNG?
・Khi dự báo có nguy hiểm trong việc thực hiện công việc bằng cần trục di động do gió mạnh, phải [イ] công việc đó.
・Phải có biện pháp như hiển thị… để người vận hành cần trục di động và người [ロ] luôn biết được tải trọng định mức của cần trục đó.
・Khi làm việc bằng cần trục di động, về nguyên tắc phải chỉ định người thực hiện [ハ].
・Không được để người vận hành cần trục di động rời khỏi [ニ] khi vẫn đang treo tải.',
  '[{"ja": "イ：<ruby>中<rt>ちゅう</rt></ruby><ruby>止<rt>し</rt></ruby>　ロ：<ruby>合<rt>あい</rt></ruby><ruby>図<rt>ず</rt></ruby>　ハ：<ruby>監<rt>かん</rt></ruby><ruby>視<rt>し</rt></ruby>　ニ：<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>", "vi": "(イ) Dừng　(ロ) Ra tín hiệu　(ハ) Giám sát　(ニ) Vị trí vận hành"}, {"ja": "イ：<ruby>注<rt>ちゅう</rt></ruby><ruby>意<rt>い</rt></ruby>して<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>　ロ：<ruby>合<rt>あい</rt></ruby><ruby>図<rt>ず</rt></ruby>　ハ：<ruby>監<rt>かん</rt></ruby><ruby>視<rt>し</rt></ruby>　ニ：<ruby>旋<rt>せん</rt></ruby><ruby>回<rt>かい</rt></ruby><ruby>範<rt>はん</rt></ruby><ruby>囲<rt>い</rt></ruby>", "vi": "(イ) Thực hiện một cách thận trọng　(ロ) Ra tín hiệu　(ハ) Giám sát　(ニ) Phạm vi quay"}, {"ja": "イ：<ruby>中<rt>ちゅう</rt></ruby><ruby>止<rt>し</rt></ruby>　ロ：<ruby>玉<rt>たま</rt></ruby><ruby>掛<rt>が</rt></ruby>け　ハ：<ruby>合<rt>あい</rt></ruby><ruby>図<rt>ず</rt></ruby>　ニ：<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby>", "vi": "(イ) Dừng　(ロ) Móc cáp　(ハ) Ra tín hiệu　(ニ) Vị trí vận hành"}, {"ja": "イ：<ruby>注<rt>ちゅう</rt></ruby><ruby>意<rt>い</rt></ruby>して<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>　ロ：<ruby>玉<rt>たま</rt></ruby><ruby>掛<rt>が</rt></ruby>け　ハ：<ruby>合<rt>あい</rt></ruby><ruby>図<rt>ず</rt></ruby>　ニ：<ruby>旋<rt>せん</rt></ruby><ruby>回<rt>かい</rt></ruby><ruby>範<rt>はん</rt></ruby><ruby>囲<rt>い</rt></ruby>", "vi": "(イ) Thực hiện một cách thận trọng　(ロ) Móc cáp　(ハ) Ra tín hiệu　(ニ) Phạm vi quay"}]'::jsonb,
  2,
  'Đáp án (3) là tổ hợp đúng.
(3) Đúng: (イ) gió mạnh gây nguy hiểm → phải DỪNG (中止) công việc (Quy tắc an toàn cần trục Điều 74-3); (ロ) phải hiển thị… để người vận hành và người MÓC CÁP (玉掛け) luôn biết tải trọng định mức (Điều 70-2); (ハ) phải định ra tín hiệu thống nhất và chỉ định người RA TÍN HIỆU (合図), trừ khi người vận hành làm việc một mình (Điều 71); (ニ) không được để người vận hành rời VỊ TRÍ VẬN HÀNH (運転位置) khi đang treo tải (Điều 75).
(1) Sai: (ロ) là người móc cáp; (ハ) là người ra tín hiệu, không phải "giám sát".
(2) Sai: gió mạnh nguy hiểm thì phải dừng, không phải "làm cẩn thận"; (ニ) là vị trí vận hành, không phải phạm vi quay.
(4) Sai: (イ) phải là dừng; (ニ) phải là vị trí vận hành.
Từ vựng:
• 移動式クレーン (いどうしきクレーン): Cần trục di động
• 強風 (きょうふう): Gió mạnh
• 定格荷重 (ていかくかじゅう): Tải trọng định mức
• 玉掛け (たまがけ): Móc cáp (buộc móc tải)
• 合図 (あいず): Tín hiệu (ra hiệu)',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 64);

-- No.65
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 65, '施工管理',
  '<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる$\bar{x}$-R <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①〜④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもののみを<ruby>全<rt>すべ</rt></ruby>てあげている<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せ</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
①$\bar{x}$ <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>は，<ruby>組<rt>くみ</rt></ruby>ごとの<ruby>分<rt>ぶん</rt></ruby><ruby>布<rt>ぷ</rt></ruby>の<ruby>幅<rt>はば</rt></ruby>によって<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>のばらつきの<ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>を<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>する<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>である。
②R <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>は，<ruby>組<rt>くみ</rt></ruby>ごとの<ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>値<rt>ち</rt></ruby>によって<ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>値<rt>ち</rt></ruby>の<ruby>変<rt>へん</rt></ruby><ruby>動<rt>どう</rt></ruby>を<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>する<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>である。
③$\bar{x}$-R <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>は，$\bar{x}$ <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>とR <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>を<ruby>併<rt>へい</rt></ruby><ruby>用<rt>よう</rt></ruby>した<ruby>折<rt>お</rt></ruby>れ<ruby>線<rt>せん</rt></ruby>グラフの<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>である。
④$\bar{x}$-R <ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>は，<ruby>各<rt>かく</rt></ruby><ruby>組<rt>くみ</rt></ruby>の<ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>値<rt>ち</rt></ruby>の<ruby>変<rt>へん</rt></ruby><ruby>動<rt>どう</rt></ruby>とばらつきの<ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>を<ruby>同<rt>どう</rt></ruby><ruby>時<rt>じ</rt></ruby>に<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>する<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>図<rt>ず</rt></ruby>である。',
  'Trong 4 mô tả ①～④ dưới đây về biểu đồ kiểm soát $\bar{x}$-R dùng trong quản lý chất lượng, tổ hợp nào liệt kê ĐẦY ĐỦ và CHỈ GỒM các mô tả phù hợp?
① Biểu đồ $\bar{x}$ là biểu đồ kiểm soát sự thay đổi độ phân tán của quá trình bằng độ rộng phân bố của từng nhóm.
② Biểu đồ R là biểu đồ kiểm soát sự biến động của giá trị trung bình bằng giá trị trung bình của từng nhóm.
③ Biểu đồ $\bar{x}$-R là biểu đồ kiểm soát dạng đường gấp khúc dùng kết hợp biểu đồ $\bar{x}$ và biểu đồ R.
④ Biểu đồ $\bar{x}$-R là biểu đồ kiểm soát đồng thời sự biến động giá trị trung bình và sự thay đổi độ phân tán của từng nhóm.',
  '[{"ja": "①②", "vi": "①②"}, {"ja": "③④", "vi": "③④"}, {"ja": "①②③", "vi": "①②③"}, {"ja": "②③④", "vi": "②③④"}]'::jsonb,
  1,
  'Đáp án (2) là tổ hợp ③④.
① Sai: biểu đồ $\bar{x}$ kiểm soát sự biến động của GIÁ TRỊ TRUNG BÌNH qua trung bình của từng nhóm; mô tả "độ rộng phân bố → độ phân tán" là của biểu đồ R (bị đảo).
② Sai: biểu đồ R kiểm soát ĐỘ PHÂN TÁN qua khoảng biến thiên $R = x_{max} - x_{min}$ của từng nhóm; mô tả "giá trị trung bình" là của biểu đồ $\bar{x}$.
③ Đúng: biểu đồ $\bar{x}$-R là biểu đồ đường gấp khúc dùng kết hợp biểu đồ $\bar{x}$ (trên) và biểu đồ R (dưới).
④ Đúng: nhờ kết hợp, biểu đồ $\bar{x}$-R theo dõi cùng lúc sự biến động trung bình và sự thay đổi độ phân tán của quá trình.
→ Các mô tả phù hợp: ③④ → đáp án (2).
Từ vựng:
• 管理図 (かんりず): Biểu đồ kiểm soát
• 平均値 (へいきんち): Giá trị trung bình
• ばらつき: Độ phân tán
• 併用 (へいよう): Dùng kết hợp
• 折れ線グラフ (おれせんグラフ): Biểu đồ đường gấp khúc',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 65);

-- No.66
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 66, '施工管理',
  '<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めにおける<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>下<rt>か</rt></ruby><ruby>記<rt>き</rt></ruby>の①〜④の4つの<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもののみを<ruby>全<rt>すべ</rt></ruby>てあげている<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せ</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。
①<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>は，<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>機<rt>き</rt></ruby><ruby>種<rt>しゅ</rt></ruby>や<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>回<rt>かい</rt></ruby><ruby>数<rt>すう</rt></ruby>，<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>し<ruby>厚<rt>あつ</rt></ruby>さ<ruby>等<rt>とう</rt></ruby>を<ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby>する<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。
②<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>式<rt>しき</rt></ruby>は，<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby>を<ruby>仕<rt>し</rt></ruby><ruby>様<rt>よう</rt></ruby><ruby>書<rt>しょ</rt></ruby>に<ruby>明<rt>めい</rt></ruby><ruby>示<rt>じ</rt></ruby>し，<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めの<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>を<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>任<rt>まか</rt></ruby>せる<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。
③ICT <ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>での<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>生<rt>せい</rt></ruby><ruby>産<rt>さん</rt></ruby><ruby>性<rt>せい</rt></ruby>の<ruby>向<rt>こう</rt></ruby><ruby>上<rt>じょう</rt></ruby>や<ruby>働<rt>はたら</rt></ruby>き<ruby>方<rt>かた</rt></ruby><ruby>改<rt>かい</rt></ruby><ruby>革<rt>かく</rt></ruby>への<ruby>対<rt>たい</rt></ruby><ruby>応<rt>おう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby>の<ruby>向<rt>こう</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>等<rt>とう</rt></ruby>が<ruby>期<rt>き</rt></ruby><ruby>待<rt>たい</rt></ruby>されている。
④<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>めは，<ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>や<ruby>土<rt>つち</rt></ruby>の<ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>の<ruby>増<rt>ぞう</rt></ruby><ruby>加<rt>か</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>とし，<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>な<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>特<rt>とく</rt></ruby><ruby>性<rt>せい</rt></ruby>が<ruby>得<rt>え</rt></ruby>られるように<ruby>行<rt>おこな</rt></ruby>う。',
  'Trong 4 mô tả ①～④ dưới đây về quản lý chất lượng đầm nén nền đắp, tổ hợp nào liệt kê ĐẦY ĐỦ và CHỈ GỒM các mô tả phù hợp?
① Phương thức quy định phương pháp thi công là phương pháp quy định loại máy đầm, số lượt đầm, chiều dày rải san vật liệu đắp….
② Phương thức quy định chất lượng là phương pháp ghi rõ chất lượng nền đắp trong bản chỉ dẫn kỹ thuật (仕様書) và giao phương pháp đầm nén cho nhà thầu thi công.
③ Thi công bằng máy xây dựng ICT được kỳ vọng nâng cao năng suất, đáp ứng cải cách cách thức làm việc và nâng cao chất lượng….
④ Đầm nén nền đắp được thực hiện với mục đích ổn định mái dốc, làm tăng độ ẩm của đất… sao cho đạt được đặc tính cường độ cần thiết.',
  '[{"ja": "①②", "vi": "①②"}, {"ja": "③④", "vi": "③④"}, {"ja": "①②③", "vi": "①②③"}, {"ja": "②③④", "vi": "②③④"}]'::jsonb,
  2,
  'Đáp án (3) là tổ hợp ①②③.
① Đúng: phương thức quy định phương pháp (工法規定方式) quy định loại máy đầm, số lượt đầm, chiều dày lớp rải…; được dùng khi khó kiểm tra chất lượng trực tiếp.
② Đúng: phương thức quy định chất lượng (品質規定方式) ghi rõ yêu cầu chất lượng (độ chặt, độ bão hoà…) trong 仕様書, còn cách đầm do nhà thầu tự chọn.
③ Đúng: máy xây dựng ICT (điều khiển bằng GNSS, quản lý số lượt lu…) được kỳ vọng tăng năng suất, hỗ trợ cải cách cách làm việc và nâng cao chất lượng.
④ Sai: đầm nén nhằm ổn định mái dốc, tăng sức chịu tải, giảm độ rỗng và tính thấm, hạn chế lún và sự thay đổi độ ẩm do thấm nước — KHÔNG phải để "tăng độ ẩm của đất".
→ Các mô tả phù hợp: ①②③ → đáp án (3).
Từ vựng:
• 締固め (しめかため): Đầm nén
• 工法規定方式 (こうほうきていほうしき): Phương thức quy định phương pháp thi công
• 品質規定方式 (ひんしつきていほうしき): Phương thức quy định chất lượng
• 敷均し (しきならし): Rải san
• 含水比 (がんすいひ): Độ ẩm',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 66);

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
