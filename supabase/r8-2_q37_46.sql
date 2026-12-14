-- =====================================================================
-- Dekiru 2kyu — 令和8年度 後期 (Reiwa 8 - Kỳ sau) · R8-2 · No.37 ～ No.46
-- Nguồn: 2q-doboku-r8-koki-mondai.pdf + 2q-doboku-r8-koki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.37→4, No.38→2, No.39→1, No.40→1, No.41→2, No.42→4, No.43→3, No.44→2, No.45→1, No.46→4
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn: đề chỉ tạo nếu chưa có,
--   câu chỉ INSERT nếu (exam_id, question_number) chưa tồn tại. Không đụng đề khác.
-- Ảnh: — → cần upload (extract_figures.py --exam R8-2 --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select '令和8年度 後期 (Reiwa 8 - Kỳ sau)', 'R8-2', '2kyu', '1次', 66, 130, true, 2
where not exists (select 1 from public.exams where year_label = 'R8-2');

-- No.37
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 37, '法規',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>常<rt>じょう</rt></ruby><ruby>時<rt>じ</rt></ruby> 10 <ruby>人<rt>にん</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が，<ruby>就<rt>しゅう</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>則<rt>そく</rt></ruby>に<ruby>必<rt>かなら</rt></ruby>ず<ruby>記<rt>き</rt></ruby><ruby>載<rt>さい</rt></ruby>しなければならない<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Theo Luật Tiêu chuẩn Lao động, trong các nội dung mà người sử dụng lao động thường xuyên sử dụng từ 10 người lao động trở lên BẮT BUỘC phải ghi trong nội quy lao động, nội dung nào SAI?',
  '[{"ja": "<ruby>始<rt>し</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>終<rt>しゅう</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>時<rt>じ</rt></ruby><ruby>刻<rt>こく</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>", "vi": "Nội dung liên quan đến giờ bắt đầu và giờ kết thúc công việc"}, {"ja": "<ruby>休<rt>きゅう</rt></ruby><ruby>憩<rt>けい</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>", "vi": "Nội dung liên quan đến thời gian nghỉ giải lao"}, {"ja": "<ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby>（<ruby>臨<rt>りん</rt></ruby><ruby>時<rt>じ</rt></ruby>の<ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby><ruby>等<rt>とう</rt></ruby>を<ruby>除<rt>のぞ</rt></ruby>く）の<ruby>支<rt>し</rt></ruby><ruby>払<rt>はらい</rt></ruby>の<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>", "vi": "Nội dung liên quan đến phương thức trả lương (trừ tiền lương tạm thời…)"}, {"ja": "<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby>の<ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>", "vi": "Nội dung liên quan đến thời hạn của hợp đồng lao động"}]'::jsonb,
  3,
  'Đáp án (4) là nội dung SAI.
(4) Sai: thời hạn hợp đồng lao động là điều phải nêu rõ bằng văn bản khi ký hợp đồng (労働条件の明示, Điều 15 Luật Tiêu chuẩn Lao động), không thuộc nội dung bắt buộc của nội quy lao động.
(1) Đúng: giờ bắt đầu・kết thúc công việc là nội dung bắt buộc ghi (絶対的必要記載事項, Điều 89 khoản 1).
(2) Đúng: thời gian nghỉ giải lao, ngày nghỉ, kỳ nghỉ phép cũng thuộc khoản 1 Điều 89.
(3) Đúng: cách quyết định・tính・trả lương, ngày chốt và kỳ trả lương, tăng lương là nội dung bắt buộc (khoản 2 Điều 89). Ngoài ra còn nội dung về nghỉ việc (kể cả lý do sa thải).
Từ vựng:
• 就業規則 (しゅうぎょうきそく): Nội quy lao động
• 始業及び終業の時刻 (しぎょうおよびしゅうぎょうのじこく): Giờ bắt đầu và kết thúc công việc
• 休憩時間 (きゅうけいじかん): Thời gian nghỉ giải lao
• 賃金 (ちんぎん): Tiền lương
• 労働契約 (ろうどうけいやく): Hợp đồng lao động',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 37);

-- No.38
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 38, '法規',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>年<rt>ねん</rt></ruby><ruby>少<rt>しょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>就<rt>しゅう</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Theo Luật Tiêu chuẩn Lao động, trong các mô tả về việc sử dụng lao động vị thành niên, mô tả nào SAI?',
  '[{"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として，<ruby>児<rt>じ</rt></ruby><ruby>童<rt>どう</rt></ruby>が<ruby>満<rt>まん</rt></ruby> 15 <ruby>歳<rt>さい</rt></ruby>に<ruby>達<rt>たっ</rt></ruby>した<ruby>日<rt>ひ</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>後<rt>ご</rt></ruby>の<ruby>最<rt>さい</rt></ruby><ruby>初<rt>しょ</rt></ruby>の 3 <ruby>月<rt>がつ</rt></ruby> 31 <ruby>日<rt>にち</rt></ruby>が<ruby>終<rt>しゅう</rt></ruby><ruby>了<rt>りょう</rt></ruby>するまで，これを<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>してはならない。", "vi": "Về nguyên tắc, người sử dụng lao động không được sử dụng trẻ em cho đến khi kết thúc ngày 31 tháng 3 đầu tiên sau ngày trẻ đủ 15 tuổi."}, {"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>満<rt>まん</rt></ruby> 18 <ruby>歳<rt>さい</rt></ruby>に<ruby>満<rt>み</rt></ruby>たない<ruby>者<rt>しゃ</rt></ruby>を<ruby>午<rt>ご</rt></ruby><ruby>後<rt>ご</rt></ruby> 9 <ruby>時<rt>じ</rt></ruby>から<ruby>午<rt>ご</rt></ruby><ruby>前<rt>ぜん</rt></ruby> 6 <ruby>時<rt>じ</rt></ruby>までの<ruby>間<rt>あいだ</rt></ruby>に<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>してはならない。", "vi": "Người sử dụng lao động không được sử dụng người chưa đủ 18 tuổi trong khoảng từ 9 giờ tối đến 6 giờ sáng."}, {"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>満<rt>まん</rt></ruby> 18 <ruby>歳<rt>さい</rt></ruby>に<ruby>満<rt>み</rt></ruby>たない<ruby>者<rt>しゃ</rt></ruby>について，その<ruby>年<rt>ねん</rt></ruby><ruby>齢<rt>れい</rt></ruby>を<ruby>証<rt>しょう</rt></ruby><ruby>明<rt>めい</rt></ruby>する<ruby>戸<rt>こ</rt></ruby><ruby>籍<rt>せき</rt></ruby><ruby>証<rt>しょう</rt></ruby><ruby>明<rt>めい</rt></ruby><ruby>書<rt>しょ</rt></ruby>を<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>場<rt>じょう</rt></ruby>に<ruby>備<rt>そな</rt></ruby>え<ruby>付<rt>つ</rt></ruby>けなければならない。", "vi": "Đối với người chưa đủ 18 tuổi, người sử dụng lao động phải lưu giữ tại nơi làm việc giấy chứng nhận hộ tịch chứng minh tuổi của người đó."}, {"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>満<rt>まん</rt></ruby> 18 <ruby>歳<rt>さい</rt></ruby>に<ruby>満<rt>み</rt></ruby>たない<ruby>者<rt>しゃ</rt></ruby>を<ruby>坑<rt>こう</rt></ruby><ruby>内<rt>ない</rt></ruby>で<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby>させてはならない。", "vi": "Người sử dụng lao động không được để người chưa đủ 18 tuổi làm việc trong hầm lò (坑内)."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả SAI.
(2) Sai: cấm làm việc ban đêm (深夜業) đối với người chưa đủ 18 tuổi là trong khoảng từ 10 giờ tối (午後10時) đến 5 giờ sáng (午前5時) (Điều 61 Luật Tiêu chuẩn Lao động), không phải 9 giờ tối～6 giờ sáng.
(1) Đúng: tuổi lao động tối thiểu — không được sử dụng trẻ em cho đến hết ngày 31/3 đầu tiên sau khi đủ 15 tuổi (tức là đến khi học xong cấp THCS) (Điều 56).
(3) Đúng: phải lưu giữ giấy chứng nhận hộ tịch (戸籍証明書) chứng minh tuổi của người dưới 18 tuổi tại nơi làm việc (Điều 57).
(4) Đúng: cấm người dưới 18 tuổi làm việc trong hầm lò (坑内労働) (Điều 63).
Từ vựng:
• 年少者 (ねんしょうしゃ): Người vị thành niên (dưới 18 tuổi)
• 児童 (じどう): Trẻ em
• 深夜業 (しんやぎょう): Làm việc ban đêm (22h～5h)
• 戸籍証明書 (こせきしょうめいしょ): Giấy chứng nhận hộ tịch
• 坑内 (こうない): Trong hầm lò, trong mỏ',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 38);

-- No.39
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 39, '法規',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>技<rt>ぎ</rt></ruby><ruby>能<rt>のう</rt></ruby><ruby>講<rt>こう</rt></ruby><ruby>習<rt>しゅう</rt></ruby>を<ruby>修<rt>しゅう</rt></ruby><ruby>了<rt>りょう</rt></ruby>した<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>でなければ，<ruby>事<rt>じ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>就<rt>しゅう</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>させてはならない<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Theo Luật An toàn Vệ sinh Lao động, trong các mô tả về công việc mà người sử dụng lao động không được cho làm nếu không có trưởng nhóm công việc (作業主任者) đã hoàn thành khoá đào tạo kỹ năng, mô tả nào SAI?',
  '[{"ja": "<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>高<rt>たか</rt></ruby>さが 5 m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>となる<ruby>地<rt>じ</rt></ruby><ruby>山<rt>やま</rt></ruby>の<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc đào đất tự nhiên có chiều cao mặt đào từ 5 m trở lên"}, {"ja": "コンクリート<ruby>造<rt>ぞう</rt></ruby>で，その<ruby>高<rt>たか</rt></ruby>さが 5 m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>ある<ruby>橋<rt>きょう</rt></ruby><ruby>梁<rt>りょう</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>の<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>変<rt>へん</rt></ruby><ruby>更<rt>こう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc lắp dựng hoặc thay đổi kết cấu phần trên của cầu bằng bê tông có chiều cao từ 5 m trở lên"}, {"ja": "<ruby>土<rt>ど</rt></ruby><ruby>止<rt>ど</rt></ruby>め<ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>切<rt>き</rt></ruby>りばり<ruby>又<rt>また</rt></ruby>は<ruby>腹<rt>はら</rt></ruby><ruby>起<rt>お</rt></ruby>こしの<ruby>取<rt>とり</rt></ruby><ruby>付<rt>つ</rt></ruby>け<ruby>又<rt>また</rt></ruby>は<ruby>取<rt>と</rt></ruby>り<ruby>外<rt>はず</rt></ruby>しの<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc lắp đặt hoặc tháo dỡ thanh chống ngang (切りばり) hoặc thanh dầm biên (腹起こし) của hệ chống đỡ chắn đất"}, {"ja": "<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>た</rt></ruby>て<ruby>又<rt>また</rt></ruby>は<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc lắp dựng hoặc tháo dỡ hệ cây chống ván khuôn"}]'::jsonb,
  0,
  'Đáp án (1) là mô tả SAI.
(1) Sai: phải bố trí 地山の掘削作業主任者 khi chiều cao mặt đào từ 2 m trở lên (Điều 6 Lệnh thi hành Luật An toàn Vệ sinh Lao động), không phải 5 m.
(2) Đúng: コンクリート橋架設等作業主任者 cần cho cầu bê tông có chiều cao từ 5 m trở lên hoặc nhịp từ 30 m trở lên.
(3) Đúng: 土止め支保工作業主任者 cần cho việc lắp đặt/tháo dỡ thanh chống ngang, thanh dầm biên.
(4) Đúng: 型枠支保工の組立て等作業主任者 cần cho việc lắp dựng/tháo dỡ cây chống ván khuôn.
Ghi nhớ: các mốc "2 m" (đào đất, chắn đất…), "5 m" (giàn giáo, kết cấu thép, cầu bê tông…).
Từ vựng:
• 作業主任者 (さぎょうしゅにんしゃ): Trưởng nhóm (chủ nhiệm) công việc
• 技能講習 (ぎのうこうしゅう): Khoá đào tạo kỹ năng
• 地山の掘削 (じやまのくっさく): Đào đất tự nhiên
• 土止め支保工 (どどめしほこう): Hệ chống đỡ chắn đất
• 型枠支保工 (かたわくしほこう): Hệ cây chống ván khuôn',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 39);

-- No.40
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 40, '法規',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby>の<ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Theo Luật Xây dựng (建設業法), trong các mô tả về giấy phép kinh doanh xây dựng, hợp đồng nhận thầu công trình xây dựng và đảm bảo kỹ thuật thi công, mô tả nào SAI?',
  '[{"ja": "<ruby>軽<rt>けい</rt></ruby><ruby>微<rt>び</rt></ruby>な<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>のみを<ruby>請<rt>う</rt></ruby>け<ruby>負<rt>お</rt></ruby>うことを<ruby>営<rt>えい</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>とする<ruby>者<rt>しゃ</rt></ruby>を<ruby>除<rt>のぞ</rt></ruby>き，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>営<rt>いとな</rt></ruby>もうとする<ruby>者<rt>しゃ</rt></ruby>は，すべて<ruby>国<rt>こく</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>交<rt>こう</rt></ruby><ruby>通<rt>つう</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>臣<rt>じん</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>を<ruby>受<rt>う</rt></ruby>けなければならない。", "vi": "Trừ người chỉ kinh doanh nhận thầu công trình xây dựng quy mô nhỏ, tất cả những ai muốn kinh doanh xây dựng đều phải được Bộ trưởng Bộ Đất đai, Hạ tầng, Giao thông và Du lịch cấp phép."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby>を<ruby>締<rt>てい</rt></ruby><ruby>結<rt>けつ</rt></ruby>するに<ruby>際<rt>さい</rt></ruby>して，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>別<rt>べつ</rt></ruby>ごとの<ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby><ruby>費<rt>ひ</rt></ruby>，<ruby>労<rt>ろう</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>費<rt>ひ</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>内<rt>うち</rt></ruby><ruby>訳<rt>わけ</rt></ruby>を<ruby>明<rt>あき</rt></ruby>らかにして<ruby>見<rt>み</rt></ruby><ruby>積<rt>つも</rt></ruby>りを<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Khi ký hợp đồng nhận thầu công trình xây dựng, nhà thầu xây dựng phải lập dự toán làm rõ chi tiết chi phí vật liệu, chi phí nhân công… theo từng hạng mục công việc."}, {"ja": "<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>から<ruby>直<rt>ちょく</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>を<ruby>請<rt>う</rt></ruby>け<ruby>負<rt>お</rt></ruby>った<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby>の<ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>代<rt>だい</rt></ruby><ruby>金<rt>きん</rt></ruby><ruby>額<rt>がく</rt></ruby>が<ruby>政<rt>せい</rt></ruby><ruby>令<rt>れい</rt></ruby>で<ruby>定<rt>さだ</rt></ruby>める<ruby>金<rt>きん</rt></ruby><ruby>額<rt>がく</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>になる<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>においては，<ruby>監<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby>を<ruby>置<rt>お</rt></ruby>かなければならない。", "vi": "Nhà thầu xây dựng đặc định (特定建設業者) nhận thầu trực tiếp từ chủ đầu tư, nếu tổng giá trị hợp đồng thầu phụ từ mức do chính lệnh quy định trở lên thì phải bố trí kỹ sư giám sát (監理技術者)."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>従<rt>じゅう</rt></ruby><ruby>事<rt>じ</rt></ruby>する<ruby>者<rt>しゃ</rt></ruby>は，<ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>監<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby>がその<ruby>職<rt>しょく</rt></ruby><ruby>務<rt>む</rt></ruby>として<ruby>行<rt>おこな</rt></ruby>う<ruby>指<rt>し</rt></ruby><ruby>導<rt>どう</rt></ruby>に<ruby>従<rt>したが</rt></ruby>わなければならない。", "vi": "Người làm việc trong thi công công trình xây dựng phải tuân theo sự chỉ đạo mà kỹ sư chủ nhiệm hoặc kỹ sư giám sát thực hiện trong phạm vi chức trách của mình."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả SAI.
(1) Sai: theo Điều 3 Luật Xây dựng, nếu có văn phòng kinh doanh ở từ 2 tỉnh (都道府県) trở lên thì xin phép Bộ trưởng Bộ Đất đai, Hạ tầng, Giao thông và Du lịch (国土交通大臣); nếu chỉ có văn phòng trong 1 tỉnh thì xin phép Thống đốc tỉnh (都道府県知事). Không phải "tất cả đều xin phép Bộ trưởng".
(2) Đúng: Điều 20 — khi ký hợp đồng phải cố gắng lập dự toán ghi rõ chi tiết chi phí vật liệu, nhân công… theo từng hạng mục.
(3) Đúng: Điều 26 — nhà thầu đặc định nhận thầu trực tiếp, tổng giá trị thầu phụ từ mức chính lệnh quy định trở lên phải bố trí 監理技術者 (dưới mức đó thì bố trí 主任技術者).
(4) Đúng: Điều 26-4 — người làm việc trong thi công phải tuân theo chỉ đạo của 主任技術者/監理技術者.
Từ vựng:
• 建設業許可 (けんせつぎょうきょか): Giấy phép kinh doanh xây dựng
• 軽微な建設工事 (けいびなけんせつこうじ): Công trình xây dựng quy mô nhỏ
• 国土交通大臣 (こくどこうつうだいじん): Bộ trưởng Bộ Đất đai, Hạ tầng, Giao thông và Du lịch
• 見積り (みつもり): Dự toán, báo giá
• 監理技術者 (かんりぎじゅつしゃ): Kỹ sư giám sát (kỹ sư quản lý)',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 40);

-- No.41
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 41, '法規',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>における<ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>監<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>職<rt>しょく</rt></ruby><ruby>務<rt>む</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  'Theo Luật Xây dựng, trong các mô tả về chức trách của kỹ sư chủ nhiệm (主任技術者) và kỹ sư giám sát (監理技術者) tại công trường, mô tả nào ĐÚNG?',
  '[{"ja": "<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby><ruby>書<rt>しょ</rt></ruby>の<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Phải lập hợp đồng thầu phụ của công trình xây dựng đó."}, {"ja": "<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Phải thực hiện quản lý tiến độ của công trình xây dựng đó."}, {"ja": "<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>代<rt>だい</rt></ruby><ruby>金<rt>きん</rt></ruby>の<ruby>見<rt>み</rt></ruby><ruby>積<rt>つもり</rt></ruby><ruby>書<rt>しょ</rt></ruby>の<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Phải lập bảng dự toán giá thầu phụ của công trình xây dựng đó."}, {"ja": "<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>代<rt>だい</rt></ruby><ruby>金<rt>きん</rt></ruby>の<ruby>支<rt>し</rt></ruby><ruby>払<rt>はら</rt></ruby>いを<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Phải thực hiện việc thanh toán tiền công trình của công trình xây dựng đó."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả ĐÚNG.
(2) Đúng: theo Điều 26-4 Luật Xây dựng, chức trách của 主任技術者・監理技術者 là lập kế hoạch thi công (施工計画の作成), quản lý tiến độ (工程管理), quản lý chất lượng (品質管理), các quản lý kỹ thuật khác và chỉ đạo kỹ thuật cho người thi công.
(1) Sai: lập hợp đồng thầu phụ là công việc ký kết hợp đồng của doanh nghiệp, không phải chức trách kỹ thuật.
(3) Sai: lập dự toán giá thầu phụ là công việc kinh doanh/hợp đồng, không phải chức trách của kỹ sư chủ nhiệm.
(4) Sai: thanh toán tiền công trình là việc của doanh nghiệp (bộ phận tài chính), không phải chức trách của kỹ sư chủ nhiệm.
Từ vựng:
• 主任技術者 (しゅにんぎじゅつしゃ): Kỹ sư chủ nhiệm (kỹ thuật viên chủ nhiệm)
• 職務 (しょくむ): Chức trách, nhiệm vụ
• 工程管理 (こうていかんり): Quản lý tiến độ
• 下請契約 (したうけけいやく): Hợp đồng thầu phụ
• 品質管理 (ひんしつかんり): Quản lý chất lượng',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 41);

-- No.42
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 42, '法規',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  'Trong các mô tả về Luật Sông ngòi (河川法), mô tả nào ĐÚNG?',
  '[{"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>には，ダム，<ruby>堰<rt>せき</rt></ruby>，<ruby>水<rt>すい</rt></ruby><ruby>門<rt>もん</rt></ruby>，<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>，<ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby>，<ruby>床<rt>とこ</rt></ruby><ruby>止<rt>ど</rt></ruby>め<ruby>等<rt>とう</rt></ruby>の<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby>は<ruby>含<rt>ふく</rt></ruby>まれない。", "vi": "Sông theo Luật Sông ngòi không bao gồm các công trình quản lý sông như đập, đập dâng, cửa cống, đê, kè bờ, ngưỡng đáy…"}, {"ja": "<ruby>二<rt>に</rt></ruby><ruby>級<rt>きゅう</rt></ruby><ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>の<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として，<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>の<ruby>存<rt>そん</rt></ruby>する<ruby>市<rt>し</rt></ruby><ruby>町<rt>ちょう</rt></ruby><ruby>村<rt>そん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>が<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Về nguyên tắc, sông cấp 2 do thị trưởng/trưởng làng (市町村長) nơi có con sông đó quản lý."}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby>には，<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>に<ruby>挟<rt>はさ</rt></ruby>まれた<ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby>と<ruby>堤<rt>てい</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>側<rt>がわ</rt></ruby>の<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby>が<ruby>含<rt>ふく</rt></ruby>まれる。", "vi": "Khu vực sông (河川区域) bao gồm khu vực kẹp giữa hai đê và khu vực bảo vệ sông (河川保全区域) phía trong đê (phía đất được bảo vệ)."}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby>は，<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby>を<ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby>するために，<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby>した<ruby>一<rt>いっ</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby>をいう。", "vi": "Khu vực bảo vệ sông là khu vực nhất định do cơ quan quản lý sông chỉ định nhằm bảo vệ các công trình quản lý sông."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả ĐÚNG.
(4) Đúng: theo Điều 54 Luật Sông ngòi, 河川保全区域 là khu vực tiếp giáp với khu vực sông (thường trong phạm vi 50 m) do cơ quan quản lý sông chỉ định để bảo vệ bờ sông hoặc công trình quản lý sông.
(1) Sai: theo Điều 3, "sông" theo luật này BAO GỒM cả các công trình quản lý sông như đập, đập dâng, cống, đê, kè, ngưỡng đáy…
(2) Sai: sông cấp 2 (二級河川) do Thống đốc tỉnh (都道府県知事) quản lý (Điều 10). Sông cấp 1 do Bộ trưởng Bộ Đất đai… quản lý; 市町村長 quản lý sông chuẩn áp dụng (準用河川).
(3) Sai: 河川区域 gồm phần lòng sông có nước chảy, khu vực giữa hai đê (bãi sông) và khu đất có công trình quản lý sông; 河川保全区域 nằm NGOÀI khu vực sông, không thuộc 河川区域.
Từ vựng:
• 河川管理施設 (かせんかんりしせつ): Công trình quản lý sông
• 二級河川 (にきゅうかせん): Sông cấp 2
• 河川区域 (かせんくいき): Khu vực sông
• 河川保全区域 (かせんほぜんくいき): Khu vực bảo vệ sông
• 堤内地 (ていないち): Phía trong đê (phía đất được bảo vệ)',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 42);

-- No.43
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 43, '法規',
  '<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>地<rt>ち</rt></ruby>と<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>文<rt>ぶん</rt></ruby><ruby>章<rt>しょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby>の［　］のイ，ロに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>数<rt>すう</rt></ruby><ruby>値<rt>ち</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。
・<ruby>都<rt>と</rt></ruby><ruby>市<rt>し</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>の<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>幅<rt>ふく</rt></ruby><ruby>員<rt>いん</rt></ruby>［イ］m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>のものをいい，<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>地<rt>ち</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>に［ロ］m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>接<rt>せっ</rt></ruby>しなければならない。',
  'Theo Luật Tiêu chuẩn Xây dựng (建築基準法), tổ hợp số điền vào ô trống (イ), (ロ) trong đoạn văn dưới đây về khu đất xây dựng và đường, tổ hợp nào ĐÚNG?
・Đường trong khu vực quy hoạch đô thị, về nguyên tắc, là đường có bề rộng từ [イ] m trở lên; khu đất xây dựng công trình, về nguyên tắc, phải tiếp giáp với đường từ [ロ] m trở lên.',
  '[{"ja": "イ：3　ロ：2", "vi": "(イ) 3　(ロ) 2"}, {"ja": "イ：3　ロ：4", "vi": "(イ) 3　(ロ) 4"}, {"ja": "イ：4　ロ：2", "vi": "(イ) 4　(ロ) 2"}, {"ja": "イ：4　ロ：4", "vi": "(イ) 4　(ロ) 4"}]'::jsonb,
  2,
  'Đáp án (3) là tổ hợp ĐÚNG: (イ) 4, (ロ) 2.
(イ) = 4 m: theo Điều 42 Luật Tiêu chuẩn Xây dựng, "đường" là đường có bề rộng từ 4 m trở lên (ở khu vực do cơ quan hành chính chỉ định có thể là 6 m). Đường hẹp dưới 4 m có sẵn từ trước được coi là đường theo khoản 2 Điều 42 ("đường khoản 2", phải lùi ranh setback).
(ロ) = 2 m: theo Điều 43 (nghĩa vụ tiếp giáp đường, 接道義務), khu đất xây dựng phải tiếp giáp với đường từ 2 m trở lên.
→ (1), (2), (4) có ít nhất một số sai.
Từ vựng:
• 敷地 (しきち): Khu đất xây dựng
• 都市計画区域 (としけいかくくいき): Khu vực quy hoạch đô thị
• 幅員 (ふくいん): Bề rộng (đường)
• 接道義務 (せつどうぎむ): Nghĩa vụ tiếp giáp đường
• 建築物 (けんちくぶつ): Công trình kiến trúc',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 43);

-- No.44
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 44, '法規',
  '<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>令<rt>れい</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>の<ruby>最<rt>さい</rt></ruby><ruby>高<rt>こう</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>度<rt>ど</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。
ただし，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>の<ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>交<rt>こう</rt></ruby><ruby>通<rt>つう</rt></ruby>の<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>の<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>支<rt>し</rt></ruby><ruby>障<rt>しょう</rt></ruby>がないと<ruby>認<rt>みと</rt></ruby>めて<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby>した<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>を<ruby>通<rt>つう</rt></ruby><ruby>行<rt>こう</rt></ruby>する<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>を<ruby>除<rt>のぞ</rt></ruby>く。',
  'Theo Lệnh Hạn chế Xe (車両制限令), trong các mô tả về giới hạn tối đa của xe, mô tả nào ĐÚNG?
Tuy nhiên, loại trừ xe lưu thông trên đường mà cơ quan quản lý đường đã chỉ định vì xét thấy không gây trở ngại cho việc bảo vệ kết cấu đường và phòng ngừa nguy hiểm giao thông.',
  '[{"ja": "<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>の<ruby>幅<rt>はば</rt></ruby>は，3.8 mである。", "vi": "Chiều rộng của xe là 3,8 m."}, {"ja": "<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>の<ruby>輪<rt>りん</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby>は，5 tである。", "vi": "Tải trọng bánh xe của xe là 5 t."}, {"ja": "<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>の<ruby>総<rt>そう</rt></ruby><ruby>重<rt>じゅう</rt></ruby><ruby>量<rt>りょう</rt></ruby>は，30 tである。", "vi": "Tổng trọng lượng của xe là 30 t."}, {"ja": "<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>の<ruby>長<rt>なが</rt></ruby>さは，15 mである。", "vi": "Chiều dài của xe là 15 m."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả ĐÚNG.
(2) Đúng: theo Điều 3 Lệnh Hạn chế Xe, tải trọng bánh xe (輪荷重) tối đa là 5 t.
(1) Sai: chiều rộng tối đa là 2,5 m. 3,8 m là chiều cao tối đa (đường được chỉ định là 4,1 m).
(3) Sai: tổng trọng lượng tối đa là 20 t (trên đường cao tốc, đường được chỉ định có thể đến 25 t), không phải 30 t.
(4) Sai: chiều dài tối đa là 12 m.
Các giá trị khác: tải trọng trục (軸重) 10 t, bán kính quay vòng nhỏ nhất 12 m.
Từ vựng:
• 車両制限令 (しゃりょうせいげんれい): Lệnh Hạn chế Xe
• 最高限度 (さいこうげんど): Giới hạn tối đa
• 輪荷重 (りんかじゅう): Tải trọng bánh xe
• 総重量 (そうじゅうりょう): Tổng trọng lượng
• 道路管理者 (どうろかんりしゃ): Cơ quan quản lý đường',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 44);

-- No.45
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 45, '法規',
  '<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>において<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>しようとする<ruby>者<rt>しゃ</rt></ruby>が，<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby><ruby>前<rt>まえ</rt></ruby>に<ruby>市<rt>し</rt></ruby><ruby>町<rt>ちょう</rt></ruby><ruby>村<rt>そん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>に<ruby>届<rt>とど</rt></ruby>け<ruby>出<rt>で</rt></ruby>なければならない<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>として，<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>しないもの</strong>はどれか。',
  'Theo Luật Kiểm soát Tiếng ồn (騒音規制法), trong các nội dung mà người định thực hiện công việc xây dựng đặc định (特定建設作業) trong khu vực chỉ định phải báo cáo cho thị trưởng/trưởng làng (市町村長) trước khi bắt đầu, nội dung nào KHÔNG thuộc?',
  '[{"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>系<rt>けい</rt></ruby><ruby>図<rt>ず</rt></ruby>", "vi": "Sơ đồ hệ thống thi công (施工体系図) của công việc xây dựng đặc định"}, {"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby>の<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>の<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Biện pháp phòng chống tiếng ồn của công việc xây dựng đặc định"}, {"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>", "vi": "Bảng tiến độ thi công của công việc xây dựng đặc định"}, {"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>の<ruby>附<rt>ふ</rt></ruby><ruby>近<rt>きん</rt></ruby>の<ruby>見<rt>み</rt></ruby><ruby>取<rt>とり</rt></ruby><ruby>図<rt>ず</rt></ruby>", "vi": "Sơ đồ khu vực lân cận nơi thực hiện công việc xây dựng đặc định"}]'::jsonb,
  0,
  'Đáp án (1) là nội dung KHÔNG thuộc.
(1) Không thuộc: 施工体系図 (sơ đồ hệ thống các nhà thầu) là tài liệu theo Luật Xây dựng (建設業法), phải dán tại công trường, không phải nội dung báo cáo theo Luật Kiểm soát Tiếng ồn.
(2) Thuộc: biện pháp phòng chống tiếng ồn là mục báo cáo theo Điều 14 Luật Kiểm soát Tiếng ồn.
(3) Thuộc: bảng tiến độ thi công (ghi rõ thời gian thực hiện công việc đặc định) là tài liệu đính kèm báo cáo.
(4) Thuộc: sơ đồ khu vực lân cận nơi thi công là tài liệu đính kèm báo cáo.
Ngoài ra phải báo cáo: họ tên/địa chỉ người báo cáo, loại công trình, loại công việc đặc định, địa điểm và thời gian thực hiện, giờ làm việc… Thời hạn: chậm nhất 7 ngày trước khi bắt đầu.
Từ vựng:
• 特定建設作業 (とくていけんせつさぎょう): Công việc xây dựng đặc định
• 指定地域 (していちいき): Khu vực chỉ định
• 届け出 (とどけで): Báo cáo, khai báo
• 施工体系図 (せこうたいけいず): Sơ đồ hệ thống thi công
• 見取図 (みとりず): Sơ đồ phác hoạ (sơ đồ vị trí)',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 45);

-- No.46
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 46, '法規',
  '<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>規<rt>き</rt></ruby><ruby>格<rt>かく</rt></ruby><ruby>等<rt>とう</rt></ruby>にかかわらず<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<strong><ruby>対<rt>たい</rt></ruby><ruby>象<rt>しょう</rt></ruby>とならない<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby></strong>はどれか。
ただし，<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>がその<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby>した<ruby>日<rt>ひ</rt></ruby>に<ruby>終<rt>お</rt></ruby>わるものを<ruby>除<rt>のぞ</rt></ruby>く。',
  'Theo Luật Kiểm soát Tiếng ồn, công việc nào KHÔNG thuộc đối tượng công việc xây dựng đặc định bất kể quy cách… của máy xây dựng?
Tuy nhiên, loại trừ công việc kết thúc ngay trong ngày bắt đầu công việc đó.',
  '[{"ja": "バックホウを<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc sử dụng máy đào gầu nghịch (backhoe)"}, {"ja": "ブルドーザを<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc sử dụng máy ủi (bulldozer)"}, {"ja": "さく<ruby>岩<rt>がん</rt></ruby><ruby>機<rt>き</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc sử dụng máy khoan đá"}, {"ja": "<ruby>圧<rt>あつ</rt></ruby><ruby>入<rt>にゅう</rt></ruby><ruby>式<rt>しき</rt></ruby><ruby>杭<rt>くい</rt></ruby><ruby>打<rt>うち</rt></ruby><ruby>杭<rt>くい</rt></ruby><ruby>抜<rt>ぬき</rt></ruby><ruby>機<rt>き</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc sử dụng máy ép cọc/nhổ cọc kiểu ép tĩnh (圧入式)"}]'::jsonb,
  3,
  'Đáp án (4) là công việc KHÔNG thuộc đối tượng.
(4) Đúng (không thuộc): theo Lệnh thi hành Luật Kiểm soát Tiếng ồn, công việc dùng máy đóng cọc (trừ もんけん), máy nhổ cọc, máy đóng nhổ cọc là công việc đặc định, NHƯNG loại trừ máy kiểu ép tĩnh (圧入式) vì ít ồn → máy ép cọc luôn không thuộc đối tượng, bất kể quy cách.
(1) Sai: máy đào gầu nghịch có công suất định mức từ 80 kW trở lên (trừ loại tiếng ồn thấp do Bộ trưởng Bộ Môi trường chỉ định) là đối tượng.
(2) Sai: máy ủi có công suất định mức từ 40 kW trở lên (trừ loại tiếng ồn thấp) là đối tượng.
(3) Sai: công việc dùng máy khoan đá (さく岩機) là đối tượng (với công việc di chuyển, khoảng cách giữa 2 điểm xa nhất trong 1 ngày không quá 50 m).
Câu hỏi "bất kể quy cách" nghĩa là trường hợp nào cũng không thuộc → chỉ có (4).
Từ vựng:
• 騒音規制法 (そうおんきせいほう): Luật Kiểm soát Tiếng ồn
• 規格 (きかく): Quy cách, tiêu chuẩn
• さく岩機 (さくがんき): Máy khoan đá
• 圧入式杭打杭抜機 (あつにゅうしきくいうちくいぬきき): Máy ép/nhổ cọc kiểu ép tĩnh
• 対象 (たいしょう): Đối tượng',
  NULL
from public.exams e
where e.year_label = 'R8-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 46);

commit;

-- Kiểm tra:
-- select question_number, category, correct_answer, image_url from public.questions
--  where exam_id = (select id from public.exams where year_label = 'R8-2') order by question_number;
