-- =====================================================================
-- Dekiru 2kyu — 令和8年度 後期 (Reiwa 8 - Kỳ sau) · R8-2 · No.47 ～ No.56
-- Nguồn: 2q-doboku-r8-koki-mondai.pdf + 2q-doboku-r8-koki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.47→3, No.48→3, No.49→3, No.50→3, No.51→4, No.52→2, No.53→3, No.54→1, No.55→4, No.56→4
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn: đề chỉ tạo nếu chưa có,
--   câu chỉ INSERT nếu (exam_id, question_number) chưa tồn tại. Không đụng đề khác.
-- Ảnh: No.48, No.50 → cần upload (extract_figures.py --exam R8-2 --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select '令和8年度 後期 (Reiwa 8 - Kỳ sau)', 'R8-2', '2kyu', '1次', 66, 130, true, 2
where not exists (select 1 from public.exams where year_label = 'R8-2');

-- No.47
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 47, '法規',
  '<ruby>港<rt>こう</rt></ruby><ruby>則<rt>そく</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>の<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>航<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Theo Luật Cảng biển (港則法), trong các mô tả về luồng tàu và cách điều khiển tàu thuyền, mô tả nào SAI?',
  '[{"ja": "<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>内<rt>ない</rt></ruby>においては，<ruby>並<rt>へい</rt></ruby><ruby>列<rt>れつ</rt></ruby>して<ruby>航<rt>こう</rt></ruby><ruby>行<rt>こう</rt></ruby>してはならない。", "vi": "Trong luồng tàu, tàu thuyền không được đi song song (hàng ngang) với nhau."}, {"ja": "<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>港<rt>こう</rt></ruby><ruby>内<rt>ない</rt></ruby>においては，<ruby>防<rt>ぼう</rt></ruby><ruby>波<rt>は</rt></ruby><ruby>堤<rt>てい</rt></ruby>，ふとうその<ruby>他<rt>た</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>突<rt>とっ</rt></ruby><ruby>端<rt>たん</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>停<rt>てい</rt></ruby><ruby>泊<rt>はく</rt></ruby><ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>を<ruby>右<rt>う</rt></ruby>げんに<ruby>見<rt>み</rt></ruby>て<ruby>航<rt>こう</rt></ruby><ruby>行<rt>こう</rt></ruby>するときはできるだけこれに<ruby>近<rt>ちか</rt></ruby><ruby>寄<rt>よ</rt></ruby>り，<ruby>航<rt>こう</rt></ruby><ruby>行<rt>こう</rt></ruby>しなければならない。", "vi": "Trong phạm vi cảng, khi tàu thuyền đi mà để đầu mút đê chắn sóng, bến cảng hoặc công trình khác, hay tàu đang neo đậu ở phía mạn phải thì phải đi càng sát chúng càng tốt."}, {"ja": "<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>内<rt>ない</rt></ruby>において，<ruby>他<rt>た</rt></ruby>の<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>と<ruby>行<rt>い</rt></ruby>き<ruby>会<rt>あ</rt></ruby>うときは，<ruby>左<rt>ひだり</rt></ruby><ruby>側<rt>がわ</rt></ruby>を<ruby>航<rt>こう</rt></ruby><ruby>行<rt>こう</rt></ruby>しなければならない。", "vi": "Trong luồng tàu, khi gặp tàu thuyền khác đi ngược chiều thì phải đi về phía bên trái."}, {"ja": "<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>外<rt>がい</rt></ruby>から<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby>に<ruby>入<rt>はい</rt></ruby>り，<ruby>又<rt>また</rt></ruby>は<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby>から<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>外<rt>がい</rt></ruby>に<ruby>出<rt>で</rt></ruby>ようとする<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby>を<ruby>航<rt>こう</rt></ruby><ruby>行<rt>こう</rt></ruby>する<ruby>他<rt>た</rt></ruby>の<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>の<ruby>進<rt>しん</rt></ruby><ruby>路<rt>ろ</rt></ruby>を<ruby>避<rt>さ</rt></ruby>けなければならない。", "vi": "Tàu thuyền đi từ ngoài vào luồng tàu, hoặc từ luồng tàu đi ra ngoài, phải tránh đường đi của các tàu thuyền khác đang đi trong luồng tàu."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả SAI.
(3) Sai: theo 港則法, khi gặp tàu khác đi ngược chiều trong luồng tàu thì phải đi về phía BÊN PHẢI (右側航行), không phải bên trái.
(1) Đúng: trong luồng tàu cấm đi song song (並列航行の禁止).
(2) Đúng: khi để đầu đê chắn sóng, bến hay tàu neo ở mạn phải thì đi sát vào chúng (右小回り); ngược lại khi để ở mạn trái thì đi tránh xa ra (左大回り).
(4) Đúng: tàu đi vào hoặc đi ra khỏi luồng phải nhường đường cho tàu đang đi trong luồng (航路航行船優先).
Từ vựng:
• 港則法 (こうそくほう): Luật Cảng biển (quy tắc trong cảng)
• 航路 (こうろ): Luồng tàu
• 並列 (へいれつ): Song song, dàn hàng ngang
• 右げん (うげん): Mạn phải (của tàu)
• 行き会う (いきあう): Gặp nhau (đi ngược chiều)',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 47);

-- No.48
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 48, '施工管理',
  '<ruby>新<rt>しん</rt></ruby><ruby>点<rt>てん</rt></ruby>Bの<ruby>標<rt>ひょう</rt></ruby><ruby>高<rt>こう</rt></ruby>を<ruby>求<rt>もと</rt></ruby>めるため，<ruby>既<rt>き</rt></ruby><ruby>知<rt>ち</rt></ruby><ruby>点<rt>てん</rt></ruby>AからTS（トータルステーション）で<ruby>新<rt>しん</rt></ruby><ruby>点<rt>てん</rt></ruby>Bに<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>した<ruby>反<rt>はん</rt></ruby><ruby>射<rt>しゃ</rt></ruby><ruby>鏡<rt>きょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby><ruby>心<rt>しん</rt></ruby>の<ruby>鉛<rt>えん</rt></ruby><ruby>直<rt>ちょく</rt></ruby><ruby>角<rt>かく</rt></ruby><ruby>観<rt>かん</rt></ruby><ruby>測<rt>そく</rt></ruby>と<ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby><ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>って，<ruby>下<rt>か</rt></ruby><ruby>表<rt>ひょう</rt></ruby>の<ruby>観<rt>かん</rt></ruby><ruby>測<rt>そく</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>を<ruby>得<rt>え</rt></ruby>た。<ruby>新<rt>しん</rt></ruby><ruby>点<rt>てん</rt></ruby>Bの<ruby>標<rt>ひょう</rt></ruby><ruby>高<rt>こう</rt></ruby>として，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。
ただし，<ruby>既<rt>き</rt></ruby><ruby>知<rt>ち</rt></ruby><ruby>点<rt>てん</rt></ruby>Aの<ruby>標<rt>ひょう</rt></ruby><ruby>高<rt>こう</rt></ruby>は40.00 mとし，AB <ruby>両<rt>りょう</rt></ruby><ruby>点<rt>てん</rt></ruby>ともに<ruby>偏<rt>へん</rt></ruby><ruby>心<rt>しん</rt></ruby>はなく，<ruby>球<rt>きゅう</rt></ruby><ruby>差<rt>さ</rt></ruby>と<ruby>気<rt>き</rt></ruby><ruby>差<rt>さ</rt></ruby>を<ruby>合<rt>あ</rt></ruby>わせた<ruby>両<rt>りょう</rt></ruby><ruby>差<rt>さ</rt></ruby>は<ruby>考<rt>こう</rt></ruby><ruby>慮<rt>りょ</rt></ruby>しないものとする。なお，$\sin 30^\circ = 0.5$',
  'Để xác định cao độ của điểm mới B, từ điểm đã biết A người ta dùng máy toàn đạc TS (total station) đo góc đứng và khoảng cách tới tâm gương phản xạ đặt tại điểm mới B, thu được kết quả đo như bảng và hình dưới. Cao độ của điểm mới B là bao nhiêu (chọn đáp án ĐÚNG)?
Biết cao độ điểm A là 40,00 m, cả hai điểm A, B đều không có độ lệch tâm, bỏ qua sai số tổng hợp do độ cong Trái Đất và khúc xạ khí quyển (両差). Cho $\sin 30^\circ = 0.5$.',
  '[{"ja": "187.20 m", "vi": "187,20 m"}, {"ja": "189.80 m", "vi": "189,80 m"}, {"ja": "190.20 m", "vi": "190,20 m"}, {"ja": "192.80 m", "vi": "192,80 m"}]'::jsonb,
  2,
  'Đáp án (3) là đáp án đúng: 190,20 m.
Công thức: $H_B = H_A + i_A + L_A \sin\alpha_A - f_B$
$= 40.00 + 1.50 + 300.00 \times 0.5 - 1.30 = 190.20$ m.
(1) Sai: 187,20 m – kết quả khi trừ cả chiều cao máy và chiều cao gương (40,00 − 1,50 + 150,00 − 1,30).
(2) Sai: 189,80 m – kết quả khi đảo dấu, trừ $i_A$ và cộng $f_B$ (40,00 − 1,50 + 150,00 + 1,30).
(3) Đúng: 40,00 + 1,50 + 150,00 − 1,30 = 190,20 m.
(4) Sai: 192,80 m – kết quả khi cộng cả $i_A$ và $f_B$ (40,00 + 1,50 + 150,00 + 1,30).
Ghi nhớ: chênh cao đo được = $L \sin\alpha$ là từ tâm máy (cao $i_A$ trên A) đến tâm gương (cao $f_B$ trên B), nên cộng chiều cao máy, trừ chiều cao gương.
Từ vựng:
• 標高 (ひょうこう): Cao độ
• 既知点 (きちてん): Điểm đã biết (mốc)
• 高低角 (こうていかく): Góc đứng (góc cao thấp)
• 斜距離 (しゃきょり): Khoảng cách nghiêng
• 器械高 (きかいだか): Chiều cao máy
• 測標高 (そくひょうだか): Chiều cao gương (tiêu đo)',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R8-2/q48.png'
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 48);

-- No.49
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 49, '施工管理',
  '<ruby>公<rt>こう</rt></ruby><ruby>共<rt>きょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>で<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>示<rt>しめ</rt></ruby>す<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>と</rt></ruby><ruby>書<rt>しょ</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>しないもの</strong>はどれか。',
  'Trong công trình công cộng, tài liệu nào KHÔNG thuộc hồ sơ thiết kế (設計図書) do chủ đầu tư đưa ra?',
  '[{"ja": "<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>説<rt>せつ</rt></ruby><ruby>明<rt>めい</rt></ruby><ruby>書<rt>しょ</rt></ruby>", "vi": "Bản thuyết minh hiện trường"}, {"ja": "<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>説<rt>せつ</rt></ruby><ruby>明<rt>めい</rt></ruby>に<ruby>対<rt>たい</rt></ruby>する<ruby>質<rt>しつ</rt></ruby><ruby>問<rt>もん</rt></ruby><ruby>回<rt>かい</rt></ruby><ruby>答<rt>とう</rt></ruby><ruby>書<rt>しょ</rt></ruby>", "vi": "Văn bản trả lời câu hỏi về buổi thuyết minh hiện trường"}, {"ja": "<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby><ruby>書<rt>しょ</rt></ruby>", "vi": "Bản kế hoạch thi công"}, {"ja": "<ruby>特<rt>とっ</rt></ruby><ruby>記<rt>き</rt></ruby><ruby>仕<rt>し</rt></ruby><ruby>様<rt>よう</rt></ruby><ruby>書<rt>しょ</rt></ruby>", "vi": "Chỉ dẫn kỹ thuật riêng (特記仕様書)"}]'::jsonb,
  2,
  'Đáp án (3) là tài liệu KHÔNG thuộc hồ sơ thiết kế.
(3) Đúng (là đáp án): bản kế hoạch thi công (施工計画書) do NHÀ THẦU lập và nộp cho giám sát của chủ đầu tư, không phải tài liệu chủ đầu tư đưa ra.
(1) Sai (thuộc 設計図書): bản thuyết minh hiện trường do chủ đầu tư phát hành.
(2) Sai (thuộc 設計図書): văn bản trả lời câu hỏi về thuyết minh hiện trường.
(4) Sai (thuộc 設計図書): chỉ dẫn kỹ thuật riêng.
Theo hợp đồng thi công công trình công cộng (公共工事標準請負契約約款), 設計図書 gồm: bản vẽ (図面), chỉ dẫn kỹ thuật (仕様書: 共通仕様書 + 特記仕様書), thuyết minh hiện trường (現場説明書) và văn bản trả lời câu hỏi (質問回答書).
Từ vựng:
• 設計図書 (せっけいとしょ): Hồ sơ thiết kế
• 発注者 (はっちゅうしゃ): Chủ đầu tư (bên đặt hàng)
• 現場説明書 (げんばせつめいしょ): Bản thuyết minh hiện trường
• 質問回答書 (しつもんかいとうしょ): Văn bản trả lời câu hỏi
• 特記仕様書 (とっきしようしょ): Chỉ dẫn kỹ thuật riêng',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 49);

-- No.50
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 50, '施工管理',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>は<ruby>鋼<rt>こう</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>橋<rt>きょう</rt></ruby>の<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>な<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>を<ruby>示<rt>しめ</rt></ruby>しているが，イ～ニの<ruby>橋<rt>はし</rt></ruby>の<ruby>部<rt>ぶ</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>名<rt>めい</rt></ruby><ruby>称<rt>しょう</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Hình dưới thể hiện cấu tạo thông thường của cầu đường bộ bằng thép. Tổ hợp tên gọi các cấu kiện (イ)～(ニ) của cầu, tổ hợp nào PHÙ HỢP?',
  '[{"ja": "イ：<ruby>対<rt>たい</rt></ruby><ruby>傾<rt>けい</rt></ruby><ruby>構<rt>こう</rt></ruby>　ロ：<ruby>下<rt>した</rt></ruby>フランジ　ハ：<ruby>補<rt>ほ</rt></ruby><ruby>剛<rt>ごう</rt></ruby><ruby>材<rt>ざい</rt></ruby>　ニ：<ruby>横<rt>よこ</rt></ruby><ruby>桁<rt>げた</rt></ruby>", "vi": "(イ) Hệ liên kết ngang (対傾構)　(ロ) Bản cánh dưới　(ハ) Sườn tăng cứng　(ニ) Dầm ngang"}, {"ja": "イ：<ruby>補<rt>ほ</rt></ruby><ruby>剛<rt>ごう</rt></ruby><ruby>材<rt>ざい</rt></ruby>　ロ：<ruby>支<rt>し</rt></ruby><ruby>承<rt>しょう</rt></ruby>　ハ：<ruby>主<rt>しゅ</rt></ruby><ruby>桁<rt>げた</rt></ruby>　ニ：<ruby>上<rt>じょう</rt></ruby><ruby>弦<rt>げん</rt></ruby><ruby>材<rt>ざい</rt></ruby>", "vi": "(イ) Sườn tăng cứng　(ロ) Gối cầu　(ハ) Dầm chủ　(ニ) Thanh biên trên"}, {"ja": "イ：<ruby>対<rt>たい</rt></ruby><ruby>傾<rt>けい</rt></ruby><ruby>構<rt>こう</rt></ruby>　ロ：<ruby>支<rt>し</rt></ruby><ruby>承<rt>しょう</rt></ruby>　ハ：<ruby>主<rt>しゅ</rt></ruby><ruby>桁<rt>げた</rt></ruby>　ニ：<ruby>上<rt>じょう</rt></ruby><ruby>弦<rt>げん</rt></ruby><ruby>材<rt>ざい</rt></ruby>", "vi": "(イ) Hệ liên kết ngang (対傾構)　(ロ) Gối cầu　(ハ) Dầm chủ　(ニ) Thanh biên trên"}, {"ja": "イ：<ruby>横<rt>よこ</rt></ruby><ruby>桁<rt>げた</rt></ruby>　ロ：<ruby>下<rt>した</rt></ruby>フランジ　ハ：<ruby>対<rt>たい</rt></ruby><ruby>傾<rt>けい</rt></ruby><ruby>構<rt>こう</rt></ruby>　ニ：<ruby>主<rt>しゅ</rt></ruby><ruby>桁<rt>げた</rt></ruby>", "vi": "(イ) Dầm ngang　(ロ) Bản cánh dưới　(ハ) Hệ liên kết ngang (対傾構)　(ニ) Dầm chủ"}]'::jsonb,
  2,
  'Đáp án (3) là tổ hợp phù hợp.
(イ) = 対傾構 (hệ liên kết ngang/khung chéo): các thanh chéo hình chữ X/V nối giữa các dầm chủ, giữ cho mặt cắt ngang không bị vặn méo.
(ロ) = 支承 (gối cầu): đặt trên đỉnh trụ/mố, truyền tải trọng từ kết cấu nhịp xuống trụ và cho phép chuyển vị, xoay.
(ハ) = 主桁 (dầm chủ): dầm thép chạy dọc cầu, đỡ bản mặt cầu, là cấu kiện chịu lực chính.
(ニ) = 上弦材 (thanh biên trên): thanh nằm ngang phía trên của hệ liên kết ngang (対傾構).
(1) Sai: (ロ) không phải bản cánh dưới, (ハ) không phải sườn tăng cứng, (ニ) không phải dầm ngang.
(2) Sai: (イ) là 対傾構, không phải sườn tăng cứng (補剛材 là tấm thép đứng hàn vào bản bụng dầm).
(3) Đúng: cả 4 vế đều đúng.
(4) Sai: (イ) không phải dầm ngang, (ロ) không phải bản cánh dưới, (ハ) là dầm chủ chứ không phải 対傾構.
Các cấu kiện khác trong hình: 床版 (bản mặt cầu), 壁高欄 (lan can tường), 地覆 (gờ chắn bánh), 橋脚 (trụ cầu), ガセット (bản nút).
Từ vựng:
• 鋼道路橋 (こうどうろきょう): Cầu đường bộ bằng thép
• 対傾構 (たいけいこう): Hệ liên kết ngang (khung chống vặn)
• 支承 (ししょう): Gối cầu
• 主桁 (しゅげた): Dầm chủ
• 上弦材 (じょうげんざい): Thanh biên trên
• 補剛材 (ほごうざい): Sườn tăng cứng',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R8-2/q50.png'
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 50);

-- No.51
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 51, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>特<rt>とく</rt></ruby><ruby>徴<rt>ちょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về đặc điểm của máy xây dựng, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "ラフテレーンクレーンは，<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby>とクレーン<ruby>操<rt>そう</rt></ruby><ruby>作<rt>さ</rt></ruby>を<ruby>同<rt>おな</rt></ruby>じ<ruby>運<rt>うん</rt></ruby><ruby>転<rt>てん</rt></ruby><ruby>席<rt>せき</rt></ruby>で<ruby>行<rt>おこな</rt></ruby>い，<ruby>大<rt>おお</rt></ruby><ruby>型<rt>がた</rt></ruby>タイヤを<ruby>装<rt>そう</rt></ruby><ruby>備<rt>び</rt></ruby>し<ruby>全<rt>ぜん</rt></ruby><ruby>輪<rt>りん</rt></ruby><ruby>駆<rt>く</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>式<rt>しき</rt></ruby>のため<ruby>不<rt>ふ</rt></ruby><ruby>整<rt>せい</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>等<rt>とう</rt></ruby>でも<ruby>走<rt>そう</rt></ruby><ruby>行<rt>こう</rt></ruby>ができるほか，<ruby>狭<rt>せま</rt></ruby>い<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>での<ruby>機<rt>き</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>性<rt>せい</rt></ruby>にも<ruby>優<rt>すぐ</rt></ruby>れている。", "vi": "Cần cẩu địa hình (rough terrain crane) điều khiển việc di chuyển và thao tác cẩu từ cùng một cabin, trang bị lốp cỡ lớn và dẫn động tất cả các bánh nên có thể di chuyển cả trên nền không bằng phẳng, đồng thời cơ động tốt ở nơi chật hẹp."}, {"ja": "トレーラーは，<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>や<ruby>杭<rt>くい</rt></ruby><ruby>材<rt>ざい</rt></ruby>，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>など<ruby>質<rt>しつ</rt></ruby><ruby>量<rt>りょう</rt></ruby>の<ruby>大<rt>おお</rt></ruby>きな<ruby>荷<rt>に</rt></ruby><ruby>物<rt>もつ</rt></ruby>を<ruby>運<rt>はこ</rt></ruby>ぶのに<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>される<ruby>路<rt>ろ</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>で，セミトレーラーとフルトレーラーがある。", "vi": "Rơ-moóc (trailer) là máy vận chuyển trên đường bộ dùng để chở hàng hoá có khối lượng lớn như thép, cọc, máy xây dựng; có loại sơ-mi rơ-moóc (semi trailer) và rơ-moóc toàn phần (full trailer)."}, {"ja": "アスファルトフィニッシャは，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>において，<ruby>加<rt>か</rt></ruby><ruby>熱<rt>ねつ</rt></ruby>アスファルト<ruby>混<rt>こん</rt></ruby><ruby>合<rt>ごう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>均<rt>なら</rt></ruby>し<ruby>等<rt>とう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる。", "vi": "Máy rải bê tông nhựa (asphalt finisher) dùng trong thi công mặt đường để rải và san phẳng hỗn hợp bê tông nhựa nóng."}, {"ja": "トンネルボーリングマシンは，<ruby>回<rt>かい</rt></ruby><ruby>転<rt>てん</rt></ruby>カッターで<ruby>岩<rt>がん</rt></ruby><ruby>石<rt>せき</rt></ruby>を<ruby>連<rt>れん</rt></ruby><ruby>続<rt>ぞく</rt></ruby><ruby>的<rt>てき</rt></ruby>に<ruby>切<rt>せっ</rt></ruby><ruby>削<rt>さく</rt></ruby>あるいは<ruby>破<rt>は</rt></ruby><ruby>砕<rt>さい</rt></ruby>して，トンネルの<ruby>全<rt>ぜん</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby>を<ruby>分<rt>ぶん</rt></ruby><ruby>割<rt>かつ</rt></ruby>しながら<ruby>切<rt>き</rt></ruby>り<ruby>崩<rt>くず</rt></ruby>すものである。", "vi": "Máy đào hầm TBM (tunnel boring machine) dùng dao cắt quay để cắt hoặc phá vỡ đá liên tục, đào tiết diện hầm bằng cách chia toàn bộ tiết diện thành nhiều phần."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: TBM dùng đầu cắt quay đào TOÀN BỘ tiết diện hầm cùng một lúc (全断面掘削), không chia nhỏ tiết diện. Chia tiết diện để đào từng phần là đặc trưng của máy đào từng phần (自由断面掘削機 – road header) hoặc phương pháp đào chia bậc.
(1) Đúng: ラフテレーンクレーン có 1 cabin cho cả lái và cẩu, lốp lớn, dẫn động 4 bánh (4WD) và lái 4 bánh → đi được nền xấu, xoay trở tốt nơi hẹp.
(2) Đúng: トレーラー chở vật nặng, gồm sơ-mi rơ-moóc (một phần tải trọng đặt lên đầu kéo) và rơ-moóc toàn phần.
(3) Đúng: アスファルトフィニッシャ nhận hỗn hợp từ xe ben, rải và đầm sơ bộ, san phẳng bằng tấm là (screed).
Từ vựng:
• 建設機械 (けんせつきかい): Máy xây dựng
• 全輪駆動 (ぜんりんくどう): Dẫn động tất cả các bánh
• 敷均し (しきならし): Rải và san phẳng
• 切削 (せっさく): Cắt gọt
• 全断面 (ぜんだんめん): Toàn bộ tiết diện',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 51);

-- No.52
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 52, '施工管理',
  '<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>の<ruby>留<rt>りゅう</rt></ruby><ruby>意<rt>い</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về những điểm cần lưu ý khi lập kế hoạch thi công, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>要<rt>よう</rt></ruby><ruby>求<rt>きゅう</rt></ruby><ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby>を<ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>すると<ruby>共<rt>とも</rt></ruby>に，<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby>を<ruby>最<rt>さい</rt></ruby><ruby>優<rt>ゆう</rt></ruby><ruby>先<rt>せん</rt></ruby>にした<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>とする。", "vi": "Lập kế hoạch thi công vừa đảm bảo chất lượng chủ đầu tư yêu cầu, vừa đặt an toàn lên hàng đầu."}, {"ja": "<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>から<ruby>示<rt>しめ</rt></ruby>された<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>が<ruby>最<rt>さい</rt></ruby><ruby>適<rt>てき</rt></ruby>であり，その<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby>で<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>を<ruby>立<rt>た</rt></ruby>てることが<ruby>大<rt>たい</rt></ruby><ruby>切<rt>せつ</rt></ruby>である。", "vi": "Tiến độ do chủ đầu tư đưa ra là tối ưu, nên điều quan trọng là lập kế hoạch thi công theo đúng tiến độ đó."}, {"ja": "<ruby>過<rt>か</rt></ruby><ruby>去<rt>こ</rt></ruby>の<ruby>同<rt>どう</rt></ruby><ruby>種<rt>しゅ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>を<ruby>参<rt>さん</rt></ruby><ruby>考<rt>こう</rt></ruby>にすると<ruby>共<rt>とも</rt></ruby>に，<ruby>新<rt>あたら</rt></ruby>しい<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>や<ruby>改<rt>かい</rt></ruby><ruby>良<rt>りょう</rt></ruby>を<ruby>試<rt>こころ</rt></ruby>みることが<ruby>大<rt>たい</rt></ruby><ruby>切<rt>せつ</rt></ruby>である。", "vi": "Điều quan trọng là vừa tham khảo các công trình cùng loại đã làm trước đây, vừa thử áp dụng phương pháp mới và cải tiến."}, {"ja": "<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>は<ruby>一<rt>ひと</rt></ruby>つのみでなく，<ruby>代<rt>だい</rt></ruby><ruby>替<rt>たい</rt></ruby><ruby>案<rt>あん</rt></ruby>を<ruby>考<rt>かんが</rt></ruby>えて<ruby>比<rt>ひ</rt></ruby><ruby>較<rt>かく</rt></ruby><ruby>検<rt>けん</rt></ruby><ruby>討<rt>とう</rt></ruby>し<ruby>最<rt>さい</rt></ruby><ruby>良<rt>りょう</rt></ruby>の<ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>を<ruby>採<rt>さい</rt></ruby><ruby>用<rt>よう</rt></ruby>することに<ruby>努<rt>つと</rt></ruby>める。", "vi": "Không chỉ lập một kế hoạch duy nhất mà cần nghĩ ra các phương án thay thế, so sánh và chọn kế hoạch tốt nhất."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: tiến độ chủ đầu tư đưa ra chưa chắc đã là tối ưu. Nhà thầu cần tự nghiên cứu, xem xét tiến độ kinh tế nhất trong phạm vi thời hạn hợp đồng (bao gồm cả khả năng rút ngắn) dựa trên năng lực, kỹ thuật của mình.
(1) Đúng: kế hoạch thi công phải đáp ứng chất lượng yêu cầu và ưu tiên an toàn.
(3) Đúng: tham khảo kinh nghiệm công trình tương tự, đồng thời áp dụng công nghệ mới, cải tiến.
(4) Đúng: lập nhiều phương án (代替案), so sánh rồi chọn phương án tối ưu.
Từ vựng:
• 施工計画 (せこうけいかく): Kế hoạch thi công
• 要求品質 (ようきゅうひんしつ): Chất lượng yêu cầu
• 工程 (こうてい): Tiến độ
• 代替案 (だいたいあん): Phương án thay thế
• 比較検討 (ひかくけんとう): So sánh, xem xét',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 52);

-- No.53
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 53, '施工管理',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>高<rt>たか</rt></ruby>さ2 m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>（つり<ruby>足<rt>あし</rt></ruby><ruby>場<rt>ば</rt></ruby>を<ruby>除<rt>のぞ</rt></ruby>く）に<ruby>設<rt>もう</rt></ruby>ける<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>床<rt>ゆか</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>講<rt>こう</rt></ruby>じなければならない<ruby>措<rt>そ</rt></ruby><ruby>置<rt>ち</rt></ruby>として，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Theo Luật An toàn và Vệ sinh lao động (労働安全衛生法), trong các mô tả về sàn thao tác đặt trên giàn giáo cao từ 2 m trở lên (trừ giàn giáo treo), biện pháp nào mà người sử dụng lao động phải thực hiện là SAI?',
  '[{"ja": "<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>床<rt>ゆか</rt></ruby>の<ruby>端<rt>たん</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>開<rt>かい</rt></ruby><ruby>口<rt>こう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>に<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>する<ruby>中<rt>なか</rt></ruby>さんは，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として35 cm <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby> 50 cm <ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>の<ruby>高<rt>たか</rt></ruby>さのものを<ruby>設<rt>もう</rt></ruby>けなければならない。", "vi": "Thanh giằng giữa (中さん) đặt ở mép hở của sàn thao tác, về nguyên tắc phải có chiều cao từ 35 cm đến 50 cm."}, {"ja": "<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>床<rt>ゆか</rt></ruby>の<ruby>幅<rt>はば</rt></ruby>は，40 cm <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>とする。", "vi": "Chiều rộng sàn thao tác từ 40 cm trở lên."}, {"ja": "<ruby>床<rt>ゆか</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>間<rt>かん</rt></ruby>の<ruby>隙<rt>すき</rt></ruby><ruby>間<rt>ま</rt></ruby>は，5 cm <ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>とする。", "vi": "Khe hở giữa các tấm sàn từ 5 cm trở xuống."}, {"ja": "<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>床<rt>ゆか</rt></ruby>の<ruby>端<rt>たん</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>開<rt>かい</rt></ruby><ruby>口<rt>こう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>に<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>する<ruby>手<rt>て</rt></ruby>すりは，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として85 cm <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>高<rt>たか</rt></ruby>さのものを<ruby>設<rt>もう</rt></ruby>けなければならない。", "vi": "Lan can (tay vịn) đặt ở mép hở của sàn thao tác, về nguyên tắc phải có chiều cao từ 85 cm trở lên."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả SAI.
(3) Sai: khe hở giữa các tấm sàn phải từ 3 cm trở xuống (床材間の隙間は3 cm以下), không phải 5 cm.
(1) Đúng: thanh giằng giữa (中さん) cao 35～50 cm.
(2) Đúng: chiều rộng sàn thao tác ≥ 40 cm.
(4) Đúng: lan can (手すり) cao ≥ 85 cm.
Ngoài ra: khe hở giữa sàn thao tác và kết cấu ≤ 12 cm; tấm chắn chân (幅木) cao ≥ 10 cm khi có nguy cơ rơi vật.
Từ vựng:
• 足場 (あしば): Giàn giáo
• 作業床 (さぎょうゆか): Sàn thao tác
• 中さん (なかさん): Thanh giằng giữa (lan can giữa)
• 手すり (てすり): Lan can, tay vịn
• 隙間 (すきま): Khe hở',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 53);

-- No.54
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 54, '施工管理',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>高<rt>たか</rt></ruby>さ5 m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>のコンクリート<ruby>造<rt>ぞう</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>伴<rt>ともな</rt></ruby>う<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>を<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>するために，<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>行<rt>おこな</rt></ruby>うべき<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Theo Luật An toàn và Vệ sinh lao động (労働安全衛生法), trong các mô tả về những việc người sử dụng lao động phải thực hiện để phòng ngừa nguy hiểm khi phá dỡ công trình bê tông cao từ 5 m trở lên, mô tả nào SAI?',
  '[{"ja": "<ruby>強<rt>きょう</rt></ruby><ruby>風<rt>ふう</rt></ruby>，<ruby>大<rt>おお</rt></ruby><ruby>雨<rt>あめ</rt></ruby>，<ruby>大<rt>おお</rt></ruby><ruby>雪<rt>ゆき</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>悪<rt>あく</rt></ruby><ruby>天<rt>てん</rt></ruby><ruby>候<rt>こう</rt></ruby>のため，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>について<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>が<ruby>予<rt>よ</rt></ruby><ruby>想<rt>そう</rt></ruby>されるときは，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>を<ruby>再<rt>さい</rt></ruby><ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>し，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>指<rt>し</rt></ruby><ruby>揮<rt>き</rt></ruby>に<ruby>基<rt>もと</rt></ruby>づき<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わせなければならない。", "vi": "Khi dự báo có nguy hiểm trong việc thực hiện công việc do thời tiết xấu như gió mạnh, mưa to, tuyết dày…, phải kiểm tra lại kế hoạch thi công và cho tiến hành công việc dưới sự chỉ huy của người phụ trách công việc (作業主任者)."}, {"ja": "<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>には，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>順<rt>じゅん</rt></ruby><ruby>序<rt>じょ</rt></ruby><ruby>並<rt>なら</rt></ruby>びに<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>能<rt>のう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>等<rt>とう</rt></ruby>が<ruby>示<rt>しめ</rt></ruby>されていなければならない。", "vi": "Kế hoạch công việc phải thể hiện phương pháp và trình tự công việc, cũng như chủng loại và năng lực của máy móc… sử dụng."}, {"ja": "<ruby>器<rt>き</rt></ruby><ruby>具<rt>ぐ</rt></ruby>，<ruby>工<rt>こう</rt></ruby><ruby>具<rt>ぐ</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>上<rt>あ</rt></ruby>げ，<ruby>又<rt>また</rt></ruby>は<ruby>下<rt>お</rt></ruby>ろすときは，つり<ruby>綱<rt>つな</rt></ruby>，つり<ruby>袋<rt>ぶくろ</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>させる。", "vi": "Khi nâng lên hoặc hạ xuống dụng cụ, công cụ…, phải cho người lao động sử dụng dây treo, túi treo…."}, {"ja": "<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>には，<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby><ruby>係<rt>けい</rt></ruby>する<ruby>者<rt>しゃ</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>外<rt>がい</rt></ruby>の<ruby>者<rt>しゃ</rt></ruby>の<ruby>立<rt>た</rt></ruby>ち<ruby>入<rt>い</rt></ruby>りを<ruby>禁<rt>きん</rt></ruby><ruby>止<rt>し</rt></ruby>させる。", "vi": "Cấm những người không liên quan đến công việc đi vào khu vực đang tiến hành phá dỡ."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả SAI.
(1) Sai: khi thời tiết xấu (gió mạnh, mưa to, tuyết dày…) và dự báo có nguy hiểm thì phải ĐÌNH CHỈ công việc (作業を中止), không được tiếp tục dù có người phụ trách chỉ huy.
(2) Đúng: kế hoạch công việc phải ghi phương pháp, trình tự, loại và năng lực máy móc, biện pháp phòng ngừa nguy hiểm.
(3) Đúng: nâng/hạ dụng cụ phải dùng dây treo, túi treo, không được ném.
(4) Đúng: cấm người không liên quan vào khu vực phá dỡ.
Ngoài ra: công việc phá dỡ công trình bê tông cao ≥ 5 m phải chọn người phụ trách công việc (コンクリート造の工作物の解体等作業主任者).
Từ vựng:
• 解体 (かいたい): Phá dỡ
• 悪天候 (あくてんこう): Thời tiết xấu
• 作業主任者 (さぎょうしゅにんしゃ): Người phụ trách công việc
• つり綱 (つりづな): Dây treo
• 立入禁止 (たちいりきんし): Cấm vào',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 54);

-- No.55
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 55, '施工管理',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>における「<ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>・<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>特<rt>とく</rt></ruby><ruby>性<rt>せい</rt></ruby>」と「<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>」の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。
［<ruby>工<rt>こう</rt></ruby><ruby>種<rt>しゅ</rt></ruby>・<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>特<rt>とく</rt></ruby><ruby>性<rt>せい</rt></ruby>］［<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>］',
  'Trong quản lý chất lượng công trình xây dựng, tổ hợp "Hạng mục công việc・Đặc tính chất lượng" và "Phương pháp thí nghiệm" nào PHÙ HỢP?
[Hạng mục・Đặc tính chất lượng] [Phương pháp thí nghiệm]',
  '[{"ja": "アスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>工<rt>こう</rt></ruby>・<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby>　…　<ruby>平<rt>へい</rt></ruby><ruby>板<rt>ばん</rt></ruby><ruby>載<rt>さい</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>", "vi": "Mặt đường bê tông nhựa・Độ ổn định … Thí nghiệm bàn nén (nén tấm phẳng)"}, {"ja": "アスファルト<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>工<rt>こう</rt></ruby>・<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>密<rt>みつ</rt></ruby><ruby>度<rt>ど</rt></ruby>　…　CBR <ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>", "vi": "Mặt đường bê tông nhựa・Độ chặt của mặt đường … Thí nghiệm CBR"}, {"ja": "<ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby>・<ruby>盛<rt>もり</rt></ruby><ruby>土<rt>ど</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>度<rt>ど</rt></ruby>　…　ふるい<ruby>分<rt>わ</rt></ruby>け<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>", "vi": "Công tác đất・Độ chặt của nền đắp … Thí nghiệm phân tích thành phần hạt (sàng)"}, {"ja": "<ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby>・<ruby>最<rt>さい</rt></ruby><ruby>適<rt>てき</rt></ruby><ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby>　…　<ruby>突<rt>つき</rt></ruby><ruby>固<rt>かた</rt></ruby>めによる<ruby>土<rt>つち</rt></ruby>の<ruby>締<rt>しめ</rt></ruby><ruby>固<rt>かた</rt></ruby>め<ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby>", "vi": "Công tác đất・Độ ẩm tối ưu … Thí nghiệm đầm nén đất (bằng chày đầm)"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp phù hợp.
(4) Đúng: thí nghiệm đầm nén (突固めによる土の締固め試験) vẽ đường cong đầm nén → cho độ ẩm tối ưu $w_{opt}$ và khối lượng thể tích khô lớn nhất.
(1) Sai: độ ổn định (安定度) của bê tông nhựa được xác định bằng thí nghiệm Marshall (マーシャル安定度試験). Thí nghiệm bàn nén (平板載荷試験) xác định hệ số nền K của nền/móng đường.
(2) Sai: độ chặt mặt đường xác định bằng lấy mẫu khoan (切取りコア) để đo khối lượng thể tích. Thí nghiệm CBR dùng để đánh giá sức chịu tải nền đường.
(3) Sai: độ chặt nền đắp xác định bằng thí nghiệm rót cát (砂置換法) hoặc phương pháp phóng xạ (RI計器). Thí nghiệm sàng (ふるい分け試験) xác định thành phần cỡ hạt.
Từ vựng:
• 品質特性 (ひんしつとくせい): Đặc tính chất lượng
• 安定度 (あんていど): Độ ổn định
• 平板載荷試験 (へいばんさいかしけん): Thí nghiệm bàn nén
• 最適含水比 (さいてきがんすいひ): Độ ẩm tối ưu
• 突固め (つきかため): Đầm nén (bằng chày)',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 55);

-- No.56
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 56, '施工管理',
  'レディーミクストコンクリート（JIS A 5308）の<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về quản lý chất lượng bê tông trộn sẵn (JIS A 5308), mô tả nào KHÔNG phù hợp?',
  '[{"ja": "レディーミクストコンクリートの<ruby>受<rt>うけ</rt></ruby><ruby>入<rt>い</rt></ruby>れ<ruby>検<rt>けん</rt></ruby><ruby>査<rt>さ</rt></ruby>は，<ruby>荷<rt>に</rt></ruby><ruby>卸<rt>おろ</rt></ruby>し<ruby>時<rt>じ</rt></ruby>に<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Kiểm tra nghiệm thu bê tông trộn sẵn được thực hiện tại thời điểm dỡ hàng (xả bê tông)."}, {"ja": "レディーミクストコンクリートを<ruby>購<rt>こう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>する<ruby>際<rt>さい</rt></ruby>は，コンクリートやセメントの<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby>する。", "vi": "Khi mua bê tông trộn sẵn, bên mua chỉ định loại bê tông, loại xi măng…."}, {"ja": "1 <ruby>回<rt>かい</rt></ruby>の<ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>試<rt>し</rt></ruby><ruby>験<rt>けん</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>は，<ruby>購<rt>こう</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby>した<ruby>呼<rt>よ</rt></ruby>び<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>の<ruby>値<rt>あたい</rt></ruby>の85％<ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>であること。", "vi": "Kết quả mỗi lần thí nghiệm cường độ nén phải đạt từ 85% trở lên so với cường độ danh định do bên mua chỉ định."}, {"ja": "<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>の<ruby>項<rt>こう</rt></ruby><ruby>目<rt>もく</rt></ruby>は，<ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>，スランプ<ruby>又<rt>また</rt></ruby>はスランプフロー，<ruby>空<rt>くう</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>量<rt>りょう</rt></ruby>の3つである。", "vi": "Các hạng mục quản lý chất lượng gồm 3 hạng mục: cường độ nén, độ sụt hoặc độ chảy xoè, hàm lượng khí."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: theo JIS A 5308, các hạng mục chất lượng gồm 4 hạng mục: cường độ (強度), độ sụt hoặc độ chảy xoè (スランプ／スランプフロー), hàm lượng khí (空気量) và hàm lượng clorua (塩化物含有量). Mô tả thiếu hàm lượng clorua.
(1) Đúng: kiểm tra nghiệm thu thực hiện tại điểm dỡ hàng (荷卸し地点).
(2) Đúng: bên mua chỉ định loại bê tông, cường độ danh định, độ sụt, kích thước cốt liệu lớn nhất, loại xi măng….
(3) Đúng: mỗi lần thí nghiệm ≥ 85% cường độ danh định; trung bình 3 lần ≥ cường độ danh định.
Từ vựng:
• レディーミクストコンクリート: Bê tông trộn sẵn (bê tông thương phẩm)
• 受入れ検査 (うけいれけんさ): Kiểm tra nghiệm thu
• 荷卸し (におろし): Dỡ hàng
• 呼び強度 (よびきょうど): Cường độ danh định
• 塩化物含有量 (えんかぶつがんゆうりょう): Hàm lượng clorua',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 56);

commit;

-- Kiểm tra:
-- select question_number, category, correct_answer, image_url from public.questions
--  where exam_id = (select id from public.exams where year_label = 'R8-2') order by question_number;
