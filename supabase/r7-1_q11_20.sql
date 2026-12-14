-- =====================================================================
-- Dekiru 2kyu — 令和7年度 前期 (Reiwa 7 - Kỳ trước) · R7-1 · No.11 ～ No.20
-- Nguồn: 2q-doboku-r7-zenki-mondai.pdf + 2q-doboku-r7-zenki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.11→1, No.12→4, No.13→1, No.14→4, No.15→1, No.16→4, No.17→4, No.18→3, No.19→2, No.20→4
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn. Không đụng đề khác.
-- INSERT: đề chỉ tạo nếu chưa có; câu chỉ thêm nếu (exam_id, question_number) chưa tồn tại.
-- Ảnh: No.16 → cần upload (extract_figures.py --exam R7-1 --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select '令和7年度 前期 (Reiwa 7 - Kỳ trước)', 'R7-1', '2kyu', '1次', 66, 130, true, 3
where not exists (select 1 from public.exams where year_label = 'R7-1');

-- No.11
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 11, '土木一般',
  'コンクリートを<ruby>棒<rt>ぼう</rt></ruby><ruby>状<rt>じょう</rt></ruby>バイブレータで<ruby>締<rt>し</rt></ruby>め<ruby>固<rt>かた</rt></ruby>める<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>の<ruby>留<rt>りゅう</rt></ruby><ruby>意<rt>い</rt></ruby><ruby>点<rt>てん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về những điểm cần lưu ý khi đầm chặt bê tông bằng đầm dùi (vibrator dạng que), mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>内<rt>ない</rt></ruby>にコンクリートの<ruby>未<rt>み</rt></ruby><ruby>充<rt>じゅう</rt></ruby><ruby>塡<rt>てん</rt></ruby><ruby>部<rt>ぶ</rt></ruby>が<ruby>生<rt>しょう</rt></ruby>じないように，コンクリート<ruby>内<rt>ない</rt></ruby>を<ruby>横<rt>よこ</rt></ruby><ruby>移<rt>い</rt></ruby><ruby>動<rt>どう</rt></ruby>させる。", "vi": "Để không sinh ra phần bê tông chưa lấp đầy trong ván khuôn, di chuyển đầm dùi theo phương ngang bên trong bê tông."}, {"ja": "<ruby>上<rt>じょう</rt></ruby><ruby>下<rt>げ</rt></ruby><ruby>層<rt>そう</rt></ruby>が<ruby>一<rt>いっ</rt></ruby><ruby>体<rt>たい</rt></ruby>となるように，<ruby>下<rt>か</rt></ruby><ruby>層<rt>そう</rt></ruby>コンクリート<ruby>中<rt>ちゅう</rt></ruby>に10 cm <ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>挿<rt>そう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>する。", "vi": "Để lớp trên và lớp dưới liên kết thành một khối, cắm đầm dùi xuống lớp bê tông bên dưới khoảng 10 cm."}, {"ja": "<ruby>挿<rt>そう</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>位<rt>い</rt></ruby><ruby>置<rt>ち</rt></ruby><ruby>一<rt>いっ</rt></ruby><ruby>箇<rt>か</rt></ruby><ruby>所<rt>しょ</rt></ruby><ruby>当<rt>あ</rt></ruby>たりの<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>は，5 <ruby>秒<rt>びょう</rt></ruby>から15 <ruby>秒<rt>びょう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>度<rt>ど</rt></ruby>とする。", "vi": "Thời gian rung tại mỗi vị trí cắm đầm khoảng từ 5 giây đến 15 giây."}, {"ja": "コンクリートに<ruby>穴<rt>あな</rt></ruby>を<ruby>残<rt>のこ</rt></ruby>さないように，ゆっくりと<ruby>引<rt>ひ</rt></ruby>き<ruby>抜<rt>ぬ</rt></ruby>く。", "vi": "Rút đầm dùi lên từ từ để không để lại lỗ trong bê tông."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG phù hợp.
(1) Sai: không được dùng đầm dùi để kéo/di chuyển bê tông theo phương ngang vì sẽ gây phân tầng (材料分離). Đầm dùi phải cắm thẳng đứng, cách đều nhau (khoảng ≤ 50 cm), còn việc đổ bê tông phải đổ gần vị trí cuối cùng.
(2) Đúng: cắm sâu vào lớp dưới khoảng 10 cm để hai lớp liền khối, tránh mạch ngừng lạnh.
(3) Đúng: thời gian rung mỗi vị trí khoảng 5～15 giây, đến khi mặt bê tông có lớp vữa nổi lên và bóng.
(4) Đúng: rút đầm từ từ để bê tông kịp lấp lại, không để lại lỗ rỗng.
Từ vựng:
• 棒状バイブレータ (ぼうじょうバイブレータ): Đầm dùi (vibrator dạng que)
• 締固め (しめかため): Đầm chặt
• 未充塡 (みじゅうてん): Chưa lấp đầy
• 横移動 (よこいどう): Di chuyển ngang
• 材料分離 (ざいりょうぶんり): Phân tầng vật liệu',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 11);

-- No.12
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 12, '土木一般',
  '<ruby>各<rt>かく</rt></ruby><ruby>種<rt>しゅ</rt></ruby>のコンクリートに<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về các loại bê tông dưới đây, mô tả nào phù hợp?',
  '[{"ja": "<ruby>寒<rt>かん</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>コンクリートとしての<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>日<rt>にち</rt></ruby><ruby>平<rt>へい</rt></ruby><ruby>均<rt>きん</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>温<rt>おん</rt></ruby>が5 ℃<ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>になると<ruby>想<rt>そう</rt></ruby><ruby>定<rt>てい</rt></ruby>されるときに<ruby>行<rt>おこな</rt></ruby>うものである。", "vi": "Thi công theo bê tông mùa lạnh được thực hiện khi dự kiến nhiệt độ trung bình ngày xuống 5℃ trở xuống."}, {"ja": "マスコンクリートでは，セメントの<ruby>水<rt>すい</rt></ruby><ruby>和<rt>わ</rt></ruby><ruby>熱<rt>ねつ</rt></ruby>による<ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby>にともなうひび<ruby>割<rt>わ</rt></ruby>れに<ruby>対<rt>たい</rt></ruby>する<ruby>注<rt>ちゅう</rt></ruby><ruby>意<rt>い</rt></ruby>が<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>である。", "vi": "Với bê tông khối lớn, cần chú ý đến nứt do ứng suất nén sinh ra bởi nhiệt thủy hóa của xi măng."}, {"ja": "<ruby>流<rt>りゅう</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>化<rt>か</rt></ruby>コンクリートは，あらかじめ<ruby>練<rt>ね</rt></ruby>り<ruby>混<rt>ま</rt></ruby>ぜられたフレッシュコンクリートに<ruby>遅<rt>ち</rt></ruby><ruby>延<rt>えん</rt></ruby><ruby>剤<rt>ざい</rt></ruby>を<ruby>添<rt>てん</rt></ruby><ruby>加<rt>か</rt></ruby>し，<ruby>流<rt>りゅう</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>増<rt>ぞう</rt></ruby><ruby>大<rt>だい</rt></ruby>させたものであり，そのスランプは<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として18 cm <ruby>以<rt>い</rt></ruby><ruby>下<rt>か</rt></ruby>とする。", "vi": "Bê tông siêu dẻo hóa (流動化コンクリート) là bê tông tươi đã trộn sẵn được thêm phụ gia chậm đông kết để tăng độ chảy, độ sụt về nguyên tắc ≤ 18 cm."}, {"ja": "<ruby>膨<rt>ぼう</rt></ruby><ruby>張<rt>ちょう</rt></ruby>コンクリートは，<ruby>膨<rt>ぼう</rt></ruby><ruby>張<rt>ちょう</rt></ruby>の<ruby>効<rt>こう</rt></ruby><ruby>果<rt>か</rt></ruby>によって<ruby>体<rt>たい</rt></ruby><ruby>積<rt>せき</rt></ruby><ruby>変<rt>へん</rt></ruby><ruby>化<rt>か</rt></ruby>によるひび<ruby>割<rt>わ</rt></ruby>れの<ruby>発<rt>はっ</rt></ruby><ruby>生<rt>せい</rt></ruby>や<ruby>拡<rt>かく</rt></ruby><ruby>大<rt>だい</rt></ruby>を<ruby>防<rt>ふせ</rt></ruby>ぐものである。", "vi": "Bê tông nở là bê tông nhờ hiệu ứng nở mà ngăn chặn sự phát sinh và mở rộng vết nứt do thay đổi thể tích."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả phù hợp.
(4) Đúng: bê tông nở (dùng phụ gia nở 膨張材) bù lại co ngót khô/co ngót nhiệt → hạn chế phát sinh và mở rộng vết nứt.
(1) Sai: theo Tiêu chuẩn thi công bê tông, thi công theo bê tông mùa lạnh khi dự kiến nhiệt độ trung bình ngày ≤ 4℃ (không phải 5℃).
(2) Sai: ở bê tông khối lớn, nhiệt thủy hóa làm chênh lệch nhiệt độ trong–ngoài và bị kiềm chế → sinh ỨNG SUẤT KÉO (引張応力) gây nứt nhiệt, không phải ứng suất nén.
(3) Sai: bê tông siêu dẻo hóa được thêm PHỤ GIA SIÊU DẺO (流動化剤), không phải phụ gia chậm đông kết (遅延剤). Độ sụt sau khi siêu dẻo hóa về nguyên tắc ≤ 18 cm là đúng.
Từ vựng:
• 寒中コンクリート (かんちゅうコンクリート): Bê tông mùa lạnh
• マスコンクリート: Bê tông khối lớn
• 水和熱 (すいわねつ): Nhiệt thủy hóa
• 流動化剤 (りゅうどうかざい): Phụ gia siêu dẻo (làm chảy)
• 膨張コンクリート (ぼうちょうコンクリート): Bê tông nở',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 12);

-- No.13
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 13, '土木一般',
  '<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>の<ruby>加<rt>か</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>たて</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về gia công và lắp dựng cốt thép, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>の<ruby>加<rt>か</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>加<rt>か</rt></ruby><ruby>熱<rt>ねつ</rt></ruby>して<ruby>行<rt>おこな</rt></ruby>うものとする。", "vi": "Gia công cốt thép được thực hiện bằng cách nung nóng."}, {"ja": "<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>どうしの<ruby>交<rt>こう</rt></ruby><ruby>点<rt>てん</rt></ruby>の<ruby>要<rt>よう</rt></ruby><ruby>所<rt>しょ</rt></ruby>は，<ruby>焼<rt>やき</rt></ruby>なまし<ruby>鉄<rt>てっ</rt></ruby><ruby>線<rt>せん</rt></ruby>で<ruby>緊<rt>きん</rt></ruby><ruby>結<rt>けつ</rt></ruby>する。", "vi": "Tại các điểm giao nhau quan trọng giữa các thanh thép, buộc chặt bằng dây thép mềm (dây kẽm ủ)."}, {"ja": "<ruby>曲<rt>ま</rt></ruby>げ<ruby>加<rt>か</rt></ruby><ruby>工<rt>こう</rt></ruby>した<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>の<ruby>曲<rt>ま</rt></ruby>げ<ruby>戻<rt>もど</rt></ruby>しは<ruby>行<rt>おこな</rt></ruby>わないものとする。", "vi": "Không được uốn thẳng lại (uốn ngược) cốt thép đã gia công uốn."}, {"ja": "<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby>に<ruby>接<rt>せっ</rt></ruby>するスペーサは，モルタル<ruby>製<rt>せい</rt></ruby>あるいはコンクリート<ruby>製<rt>せい</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Con kê tiếp xúc với ván khuôn dùng loại bằng vữa hoặc bằng bê tông."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả KHÔNG phù hợp.
(1) Sai: về nguyên tắc cốt thép phải gia công ở NHIỆT ĐỘ THƯỜNG (常温加工). Nung nóng làm thay đổi tính chất cơ học của thép.
(2) Đúng: các điểm giao nhau quan trọng buộc bằng dây thép mềm đường kính ≥ 0,8 mm để cốt thép không xê dịch khi đổ bê tông.
(3) Đúng: uốn ngược lại cốt thép đã uốn sẽ làm thép giòn, giảm cường độ → không được làm.
(4) Đúng: con kê tiếp xúc ván khuôn phải dùng loại bằng vữa hoặc bê tông (không dùng con kê thép dễ gỉ) để bảo đảm lớp bê tông bảo vệ và độ bền.
Từ vựng:
• 鉄筋 (てっきん): Cốt thép
• 加工 (かこう): Gia công
• 焼なまし鉄線 (やきなましてっせん): Dây thép mềm (dây kẽm ủ)
• 曲げ戻し (まげもどし): Uốn ngược lại
• スペーサ: Con kê',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 13);

-- No.14
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 14, '土木一般',
  '<ruby>既<rt>き</rt></ruby><ruby>製<rt>せい</rt></ruby><ruby>杭<rt>ぐい</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công cọc chế tạo sẵn, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>中<rt>なか</rt></ruby><ruby>掘<rt>ぼ</rt></ruby>り<ruby>杭<rt>ぐい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>の<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>は，<ruby>先<rt>せん</rt></ruby><ruby>端<rt>たん</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>緩<rt>ゆる</rt></ruby>みを<ruby>最<rt>さい</rt></ruby><ruby>小<rt>しょう</rt></ruby><ruby>限<rt>げん</rt></ruby>に<ruby>留<rt>とど</rt></ruby>めるように<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Việc đào trong phương pháp khoan lòng cọc (中掘り) được thực hiện sao cho độ tơi xốp của nền đất ở mũi cọc là nhỏ nhất."}, {"ja": "<ruby>中<rt>なか</rt></ruby><ruby>掘<rt>ぼ</rt></ruby>り<ruby>杭<rt>ぐい</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>打<rt>だ</rt></ruby><ruby>撃<rt>げき</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>比<rt>くら</rt></ruby>べて，<ruby>支<rt>し</rt></ruby><ruby>持<rt>じ</rt></ruby><ruby>力<rt>りょく</rt></ruby>が<ruby>低<rt>てい</rt></ruby><ruby>下<rt>か</rt></ruby>する。", "vi": "Phương pháp khoan lòng cọc có sức chịu tải thấp hơn so với phương pháp đóng cọc."}, {"ja": "<ruby>打<rt>だ</rt></ruby><ruby>撃<rt>げき</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>による<ruby>群<rt>ぐん</rt></ruby><ruby>杭<rt>ぐい</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>杭<rt>くい</rt></ruby><ruby>群<rt>ぐん</rt></ruby>の<ruby>中<rt>ちゅう</rt></ruby><ruby>央<rt>おう</rt></ruby>から<ruby>周<rt>しゅう</rt></ruby><ruby>辺<rt>へん</rt></ruby>へと<ruby>打<rt>う</rt></ruby>ち<ruby>進<rt>すす</rt></ruby>む。", "vi": "Thi công nhóm cọc bằng phương pháp đóng cọc được tiến hành từ giữa nhóm cọc ra phía ngoài."}, {"ja": "<ruby>打<rt>だ</rt></ruby><ruby>撃<rt>げき</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>で<ruby>油<rt>ゆ</rt></ruby><ruby>圧<rt>あつ</rt></ruby>ハンマを<ruby>用<rt>もち</rt></ruby>いる<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>は，<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>が<ruby>大<rt>おお</rt></ruby>きく<ruby>油<rt>あぶら</rt></ruby>の<ruby>飛<rt>ひ</rt></ruby><ruby>散<rt>さん</rt></ruby>をともなう。", "vi": "Thi công bằng búa thủy lực trong phương pháp đóng cọc gây tiếng ồn lớn và kèm theo dầu bắn tung tóe."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: búa thủy lực (油圧ハンマ) có vỏ bọc, ít tiếng ồn và KHÔNG bắn dầu ra ngoài (khác với búa diesel), nên thường được dùng ở khu dân cư.
(1) Đúng: khi khoan lòng cọc phải hạn chế tối đa làm tơi nền đất ở mũi cọc, tránh khoan sâu quá mũi cọc.
(2) Đúng: phương pháp khoan lòng cọc làm tơi đất xung quanh nên sức chịu tải thường thấp hơn phương pháp đóng cọc (cần xử lý mũi cọc như phun vữa xi măng).
(3) Đúng: đóng nhóm cọc từ giữa ra ngoài để đất được đẩy ra phía ngoài; đóng từ ngoài vào sẽ làm đất giữa bị nén chặt, cọc sau khó đóng.
Từ vựng:
• 既製杭 (きせいぐい): Cọc chế tạo sẵn
• 中掘り杭工法 (なかぼりぐいこうほう): Phương pháp khoan lòng cọc
• 打撃工法 (だげきこうほう): Phương pháp đóng cọc
• 群杭 (ぐんぐい): Nhóm cọc
• 油圧ハンマ (ゆあつハンマ): Búa thủy lực',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 14);

-- No.15
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 15, '土木一般',
  '<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby><ruby>打<rt>う</rt></ruby>ち<ruby>杭<rt>ぐい</rt></ruby>の「<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>名<rt>めい</rt></ruby>」と「<ruby>主<rt>おも</rt></ruby>な<ruby>資<rt>し</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>材<rt>ざい</rt></ruby>」に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。
［<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>名<rt>めい</rt></ruby>］［<ruby>主<rt>おも</rt></ruby>な<ruby>資<rt>し</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>材<rt>ざい</rt></ruby>］',
  'Trong các tổ hợp "Tên phương pháp" và "Vật tư・thiết bị chính" của cọc khoan nhồi dưới đây, tổ hợp nào phù hợp?
[Tên phương pháp] [Vật tư・thiết bị chính]',
  '[{"ja": "リバースサーキュレーション<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　…　スタンドパイプ", "vi": "Phương pháp tuần hoàn ngược (Reverse circulation) … Ống vách đầu cọc (standpipe)"}, {"ja": "オールケーシング<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　…　<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>液<rt>えき</rt></ruby>（ベントナイト<ruby>泥<rt>でい</rt></ruby><ruby>水<rt>すい</rt></ruby>）", "vi": "Phương pháp ống vách toàn bộ (All casing) … Dung dịch ổn định (bùn bentonite)"}, {"ja": "<ruby>深<rt>しん</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　…　ケーシングチューブ", "vi": "Phương pháp giếng móng (深礎) … Ống vách (casing tube)"}, {"ja": "アースドリル<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>　…　<ruby>土<rt>ど</rt></ruby><ruby>留<rt>どめ</rt></ruby><ruby>材<rt>ざい</rt></ruby>（ライナープレート）", "vi": "Phương pháp khoan gầu (Earth drill) … Vật liệu chắn đất (liner plate)"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp phù hợp.
(1) Đúng: phương pháp tuần hoàn ngược đặt ống vách ngắn (スタンドパイプ) ở miệng lỗ, giữ thành lỗ bằng áp lực nước tĩnh (mực nước trong lỗ cao hơn mực nước ngầm ≥ 2 m).
(2) Sai: phương pháp ống vách toàn bộ giữ thành lỗ bằng ỐNG VÁCH (ケーシングチューブ) suốt chiều sâu, không dùng dung dịch ổn định.
(3) Sai: phương pháp giếng móng (đào thủ công) giữ thành bằng TẤM LINER (ライナープレート) hoặc vòng thép, không dùng ống vách.
(4) Sai: phương pháp khoan gầu giữ thành lỗ bằng DUNG DỊCH ỔN ĐỊNH (bùn bentonite) kèm ống vách ngắn phần miệng, không dùng liner plate.
Từ vựng:
• 場所打ち杭 (ばしょうちぐい): Cọc khoan nhồi
• リバースサーキュレーション工法 (こうほう): Phương pháp tuần hoàn ngược
• オールケーシング工法: Phương pháp ống vách toàn bộ
• 深礎工法 (しんそこうほう): Phương pháp giếng móng (đào tay)
• 安定液 (あんていえき): Dung dịch ổn định (giữ thành)',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 15);

-- No.16
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 16, '土木一般',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>土<rt>ど</rt></ruby><ruby>留<rt>ど</rt></ruby>め<ruby>工<rt>こう</rt></ruby>のイ，ロの<ruby>部<rt>ぶ</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>名<rt>めい</rt></ruby><ruby>称<rt>しょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Tổ hợp tên gọi các cấu kiện (イ), (ロ) của hệ chắn đất trong hình dưới, tổ hợp nào phù hợp?',
  '[{"ja": "イ：<ruby>切<rt>き</rt></ruby>りばり　ロ：<ruby>火<rt>ひ</rt></ruby><ruby>打<rt>う</rt></ruby>ち", "vi": "(イ) Thanh chống ngang (切りばり)　(ロ) Thanh chống góc (火打ち)"}, {"ja": "イ：<ruby>腹<rt>はら</rt></ruby>おこし　ロ：<ruby>切<rt>き</rt></ruby>りばり", "vi": "(イ) Thanh dầm biên (腹おこし)　(ロ) Thanh chống ngang (切りばり)"}, {"ja": "イ：<ruby>火<rt>ひ</rt></ruby><ruby>打<rt>う</rt></ruby>ち　ロ：<ruby>腹<rt>はら</rt></ruby>おこし", "vi": "(イ) Thanh chống góc (火打ち)　(ロ) Thanh dầm biên (腹おこし)"}, {"ja": "イ：<ruby>腹<rt>はら</rt></ruby>おこし　ロ：<ruby>火<rt>ひ</rt></ruby><ruby>打<rt>う</rt></ruby>ち", "vi": "(イ) Thanh dầm biên (腹おこし)　(ロ) Thanh chống góc (火打ち)"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp phù hợp.
(イ) = 腹おこし (thanh dầm biên / waler): thanh nằm ngang chạy dọc sát mặt trong tường cừ, nhận áp lực đất từ cừ rồi truyền sang thanh chống.
(ロ) = 火打ち (thanh chống góc): thanh xiên đặt ở góc hố đào, nối hai dầm biên vuông góc với nhau (hoặc dầm biên với thanh chống ngang) để giữ góc.
切りばり (thanh chống ngang) là thanh băng ngang qua hố đào, chống hai bên tường lại với nhau, không phải (イ) hay (ロ).
→ (1), (2), (3) có ít nhất một vế sai.
Từ vựng:
• 土留め工 (どどめこう): Hệ chắn đất (tường chống hố đào)
• 腹おこし (はらおこし): Thanh dầm biên (waler)
• 火打ち (ひうち): Thanh chống góc
• 切りばり (きりばり): Thanh chống ngang
• 部材 (ぶざい): Cấu kiện',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R7-1/q16.png'
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 16);

-- No.17
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 17, '専門土木',
  '<ruby>土<rt>ど</rt></ruby><ruby>木<rt>ぼく</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>として<ruby>用<rt>もち</rt></ruby>いられる<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>力<rt>りき</rt></ruby><ruby>学<rt>がく</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>質<rt>しつ</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về tính chất cơ học của vật liệu thép dùng làm vật liệu xây dựng công trình, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>は，<ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>度<rt>ど</rt></ruby>が<ruby>弾<rt>だん</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>度<rt>ど</rt></ruby>に<ruby>達<rt>たっ</rt></ruby>するまでは<ruby>弾<rt>だん</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>示<rt>しめ</rt></ruby>す。", "vi": "Thép thể hiện tính đàn hồi cho đến khi ứng suất đạt giới hạn đàn hồi."}, {"ja": "<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>は，<ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>度<rt>ど</rt></ruby>が<ruby>弾<rt>だん</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>度<rt>ど</rt></ruby>を<ruby>超<rt>こ</rt></ruby>えると<ruby>塑<rt>そ</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>示<rt>しめ</rt></ruby>す。", "vi": "Khi ứng suất vượt quá giới hạn đàn hồi, thép thể hiện tính dẻo."}, {"ja": "<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>は，<ruby>塑<rt>そ</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>領<rt>りょう</rt></ruby><ruby>域<rt>いき</rt></ruby>では，<ruby>応<rt>おう</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>度<rt>ど</rt></ruby>をゼロに<ruby>戻<rt>もど</rt></ruby>してもひずみが<ruby>残<rt>のこ</rt></ruby>る。", "vi": "Trong vùng dẻo, dù đưa ứng suất về 0 thì biến dạng vẫn còn lại."}, {"ja": "<ruby>鋼<rt>こう</rt></ruby><ruby>材<rt>ざい</rt></ruby>は，<ruby>永<rt>えい</rt></ruby><ruby>久<rt>きゅう</rt></ruby>ひずみが<ruby>生<rt>しょう</rt></ruby>じない<ruby>塑<rt>そ</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>領<rt>りょう</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>で<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>される。", "vi": "Thép được sử dụng trong vùng dẻo, nơi không phát sinh biến dạng dư."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: thép kết cấu được sử dụng trong VÙNG ĐÀN HỒI (弾性領域), nơi không phát sinh biến dạng dư (vĩnh cửu). Vùng dẻo chính là vùng có biến dạng dư nên câu tự mâu thuẫn.
(1) Đúng: dưới giới hạn đàn hồi, bỏ tải thì thép trở về hình dạng ban đầu (đàn hồi).
(2) Đúng: vượt giới hạn đàn hồi (qua điểm chảy) thép chuyển sang trạng thái dẻo.
(3) Đúng: trong vùng dẻo, dỡ tải về 0 vẫn còn biến dạng dư (永久ひずみ).
Từ vựng:
• 鋼材 (こうざい): Vật liệu thép
• 弾性限度 (だんせいげんど): Giới hạn đàn hồi
• 塑性 (そせい): Tính dẻo
• ひずみ: Biến dạng
• 永久ひずみ (えいきゅうひずみ): Biến dạng dư (vĩnh cửu)',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 17);

-- No.18
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 18, '専門土木',
  '<ruby>鋼<rt>こう</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>橋<rt>きょう</rt></ruby>における<ruby>高<rt>こう</rt></ruby><ruby>力<rt>りょく</rt></ruby>ボルトに<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về bu lông cường độ cao ở cầu thép đường bộ, mô tả nào phù hợp?',
  '[{"ja": "<ruby>高<rt>こう</rt></ruby><ruby>力<rt>りょく</rt></ruby>ボルトの<ruby>締<rt>しめ</rt></ruby><ruby>付<rt>つ</rt></ruby>けは，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>としてボルト<ruby>頭<rt>とう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>を<ruby>回<rt>まわ</rt></ruby>して<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Việc siết bu lông cường độ cao về nguyên tắc được thực hiện bằng cách xoay đầu bu lông."}, {"ja": "<ruby>高<rt>こう</rt></ruby><ruby>力<rt>りょく</rt></ruby>ボルトの<ruby>締<rt>しめ</rt></ruby><ruby>付<rt>つ</rt></ruby>けは，<ruby>連<rt>れん</rt></ruby><ruby>結<rt>けつ</rt></ruby><ruby>板<rt>ばん</rt></ruby>の<ruby>端<rt>たん</rt></ruby><ruby>部<rt>ぶ</rt></ruby>ボルトから<ruby>順<rt>じゅん</rt></ruby><ruby>次<rt>じ</rt></ruby><ruby>中<rt>ちゅう</rt></ruby><ruby>央<rt>おう</rt></ruby>のボルトに<ruby>向<rt>む</rt></ruby>かって<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Việc siết bu lông cường độ cao được thực hiện tuần tự từ các bu lông ở đầu mép bản nối hướng vào các bu lông ở giữa."}, {"ja": "トルシア<ruby>形<rt>がた</rt></ruby><ruby>高<rt>こう</rt></ruby><ruby>力<rt>りょく</rt></ruby>ボルトの<ruby>締<rt>しめ</rt></ruby><ruby>付<rt>つ</rt></ruby>けは，<ruby>本<rt>ほん</rt></ruby><ruby>締<rt>じ</rt></ruby>めに<ruby>専<rt>せん</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>締<rt>しめ</rt></ruby><ruby>付<rt>つ</rt></ruby>け<ruby>機<rt>き</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>して<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Việc siết bu lông cường độ cao kiểu tự cắt (torshear) được thực hiện bằng máy siết chuyên dụng ở lần siết chính."}, {"ja": "トルシア<ruby>形<rt>がた</rt></ruby><ruby>高<rt>こう</rt></ruby><ruby>力<rt>りょく</rt></ruby>ボルトの<ruby>締<rt>しめ</rt></ruby><ruby>付<rt>つ</rt></ruby>け<ruby>完<rt>かん</rt></ruby><ruby>了<rt>りょう</rt></ruby><ruby>後<rt>ご</rt></ruby>の<ruby>検<rt>けん</rt></ruby><ruby>査<rt>さ</rt></ruby>は，<ruby>半<rt>はん</rt></ruby><ruby>数<rt>すう</rt></ruby>についてピンテールの<ruby>切<rt>せつ</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>確<rt>かく</rt></ruby><ruby>認<rt>にん</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Kiểm tra sau khi siết xong bu lông kiểu tự cắt được thực hiện bằng cách xác nhận đuôi chốt (pintail) đã đứt ở một nửa số bu lông."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả phù hợp.
(3) Đúng: bu lông tự cắt (トルシア形) được siết chính bằng máy siết chuyên dụng; khi đạt lực siết quy định thì đuôi chốt (pintail) bị xoắn đứt.
(1) Sai: về nguyên tắc phải xoay ĐAI ỐC (ナット) để siết, không xoay đầu bu lông (xoay đầu bu lông làm lệch hệ số mômen xoắn).
(2) Sai: phải siết từ GIỮA bản nối ra hai đầu mép, để bản nối áp sát, không bị cong vênh.
(4) Sai: phải kiểm tra việc đứt đuôi chốt bằng mắt cho TOÀN BỘ bu lông, không phải một nửa.
Từ vựng:
• 高力ボルト (こうりょくボルト): Bu lông cường độ cao
• 締付け (しめつけ): Siết
• 連結板 (れんけつばん): Bản nối
• トルシア形 (がた): Kiểu tự cắt (torshear)
• 本締め (ほんじめ): Siết chính (lần siết cuối)',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 18);

-- No.19
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 19, '専門土木',
  'コンクリート<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>耐<rt>たい</rt></ruby><ruby>久<rt>きゅう</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>向<rt>こう</rt></ruby><ruby>上<rt>じょう</rt></ruby>させる<ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về biện pháp nâng cao độ bền lâu của kết cấu bê tông, mô tả nào phù hợp?',
  '[{"ja": "<ruby>凍<rt>とう</rt></ruby><ruby>害<rt>がい</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>として，<ruby>膨<rt>ぼう</rt></ruby><ruby>張<rt>ちょう</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Làm biện pháp chống hư hại do đóng băng, sử dụng phụ gia nở."}, {"ja": "<ruby>中<rt>ちゅう</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>として，<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>のかぶりをできるだけ<ruby>大<rt>おお</rt></ruby>きくする。", "vi": "Làm biện pháp chống cacbonat hóa, tăng chiều dày lớp bê tông bảo vệ cốt thép càng lớn càng tốt."}, {"ja": "<ruby>塩<rt>えん</rt></ruby><ruby>害<rt>がい</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>として，<ruby>水<rt>みず</rt></ruby>セメント<ruby>比<rt>ひ</rt></ruby>をできるだけ<ruby>大<rt>おお</rt></ruby>きくする。", "vi": "Làm biện pháp chống hư hại do muối, tăng tỷ lệ nước/xi măng càng lớn càng tốt."}, {"ja": "アルカリシリカ<ruby>反<rt>はん</rt></ruby><ruby>応<rt>のう</rt></ruby><ruby>対<rt>たい</rt></ruby><ruby>策<rt>さく</rt></ruby>として，<ruby>流<rt>りゅう</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>化<rt>か</rt></ruby><ruby>剤<rt>ざい</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Làm biện pháp chống phản ứng kiềm-silic, sử dụng phụ gia siêu dẻo."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả phù hợp.
(2) Đúng: cacbonat hóa tiến dần từ bề mặt vào trong; lớp bảo vệ dày giúp kéo dài thời gian đến khi cacbonat hóa tới cốt thép → chống gỉ cốt thép.
(1) Sai: chống hư hại do đóng băng phải dùng PHỤ GIA TẠO BỌT KHÍ (AE剤) để có bọt khí nhỏ hấp thụ áp lực đóng băng, không phải phụ gia nở.
(3) Sai: chống hư hại do muối phải giảm tỷ lệ nước/xi măng (bê tông đặc chắc), tăng lớp bảo vệ; W/C lớn làm ion clorua dễ thấm vào.
(4) Sai: chống phản ứng kiềm-silic phải dùng cốt liệu vô hại, xi măng hỗn hợp (xi măng xỉ lò cao, tro bay), hoặc khống chế tổng lượng kiềm ≤ 3,0 kg/m³; phụ gia siêu dẻo không có tác dụng này.
Từ vựng:
• 耐久性 (たいきゅうせい): Độ bền lâu
• 凍害 (とうがい): Hư hại do đóng băng
• 中性化 (ちゅうせいか): Cacbonat hóa (trung tính hóa)
• 塩害 (えんがい): Hư hại do muối
• かぶり: Lớp bê tông bảo vệ',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 19);

-- No.20
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 20, '専門土木',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công đê sông, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>旧<rt>きゅう</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>を<ruby>撤<rt>てっ</rt></ruby><ruby>去<rt>きょ</rt></ruby>する<ruby>際<rt>さい</rt></ruby>は，<ruby>新<rt>しん</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>が<ruby>十<rt>じゅう</rt></ruby><ruby>分<rt>ぶん</rt></ruby>に<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>した<ruby>後<rt>あと</rt></ruby>に<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>する。", "vi": "Khi dỡ bỏ đê cũ, thực hiện sau khi nền của đê mới đã ổn định đầy đủ."}, {"ja": "<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>拡<rt>かく</rt></ruby><ruby>幅<rt>ふく</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>の<ruby>腹<rt>はら</rt></ruby><ruby>付<rt>づ</rt></ruby>けは，できるだけ<ruby>旧<rt>きゅう</rt></ruby><ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>裏<rt>うら</rt></ruby><ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>に<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Khi thi công mở rộng đê, việc đắp áp (腹付け) nên thực hiện vào mái phía trong (mái phía đất liền) của đê cũ càng nhiều càng tốt."}, {"ja": "<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>において<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>が<ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby>な<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は，<ruby>緩<rt>かん</rt></ruby><ruby>速<rt>そく</rt></ruby><ruby>載<rt>さい</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>や<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>改<rt>かい</rt></ruby><ruby>良<rt>りょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Trong thi công đê, khi nền móng là nền đất yếu thì áp dụng phương pháp gia tải chậm hoặc phương pháp cải tạo nền…"}, {"ja": "<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>は，<ruby>堤<rt>てい</rt></ruby><ruby>体<rt>たい</rt></ruby>への<ruby>雨<rt>う</rt></ruby><ruby>水<rt>すい</rt></ruby>の<ruby>滞<rt>たい</rt></ruby><ruby>水<rt>すい</rt></ruby>や<ruby>浸<rt>しん</rt></ruby><ruby>透<rt>とう</rt></ruby>が<ruby>生<rt>しょう</rt></ruby>じないよう<ruby>堤<rt>てい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>縦<rt>じゅう</rt></ruby><ruby>断<rt>だん</rt></ruby><ruby>方<rt>ほう</rt></ruby><ruby>向<rt>こう</rt></ruby>に<ruby>勾<rt>こう</rt></ruby><ruby>配<rt>ばい</rt></ruby>を<ruby>設<rt>もう</rt></ruby>ける。", "vi": "Trong quá trình thi công đê, tạo độ dốc theo phương dọc thân đê để nước mưa không đọng lại hay thấm vào thân đê."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: để thoát nước mưa, không cho đọng và thấm vào thân đê, phải tạo độ dốc theo PHƯƠNG NGANG (堤体横断方向), khoảng 4～5%, để nước chảy ra mái đê; dốc theo phương dọc không thoát nước nhanh được.
(1) Đúng: đê cũ chỉ được dỡ bỏ khi đê mới và nền của nó đã ổn định, bảo đảm chức năng chống lũ liên tục.
(2) Đúng: mở rộng đê thường đắp áp vào mái phía đất liền (裏法面) của đê cũ, vì mái phía sông là mặt chịu nước, đắp vào đó dễ tạo mặt yếu.
(3) Đúng: nền yếu thì đắp từng lớp chậm (緩速載荷工法) hoặc cải tạo nền để tránh trượt, lún lớn.
Từ vựng:
• 河川堤防 (かせんていぼう): Đê sông
• 腹付け (はらづけ): Đắp áp (mở rộng đê bằng cách đắp thêm vào mái)
• 裏法面 (うらのりめん): Mái phía đất liền
• 緩速載荷工法 (かんそくさいかこうほう): Phương pháp gia tải chậm
• 横断方向 (おうだんほうこう): Phương ngang (mặt cắt ngang)',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 20);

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
