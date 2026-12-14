-- =====================================================================
-- Dekiru 2kyu — 令和7年度 後期 (Reiwa 7 - Kỳ sau) · R7-2 · No.41 ～ No.50
-- Nguồn: 2q-doboku-r7-koki-mondai.pdf + 2q-doboku-r7-koki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.41→3, No.42→4, No.43→4, No.44→3, No.45→4, No.46→1, No.47→2, No.48→1, No.49→4, No.50→1
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn. Không đụng đề khác.
-- INSERT: đề chỉ tạo nếu chưa có; câu chỉ thêm nếu (exam_id, question_number) chưa tồn tại.
-- Ảnh: No.48, No.50 → cần upload (extract_figures.py --exam R7-2 --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select '令和7年度 後期 (Reiwa 7 - Kỳ sau)', 'R7-2', '2kyu', '1次', 66, 130, true, 4
where not exists (select 1 from public.exams where year_label = 'R7-2');

-- No.41
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 41, '法規',
  '<ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>監<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>職<rt>しょく</rt></ruby><ruby>務<rt>む</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  'Trong các mô tả về nhiệm vụ của kỹ sư chủ nhiệm (主任技術者) và kỹ sư giám sát (監理技術者), theo Luật Ngành Xây dựng, mô tả nào ĐÚNG?',
  '[{"ja": "<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>資<rt>し</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>調<rt>ちょう</rt></ruby><ruby>達<rt>たつ</rt></ruby>", "vi": "Thu mua vật tư, thiết bị của công trình xây dựng đó"}, {"ja": "<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby>の<ruby>締<rt>てい</rt></ruby><ruby>結<rt>けつ</rt></ruby>", "vi": "Ký kết hợp đồng thầu phụ của công trình xây dựng đó"}, {"ja": "<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>", "vi": "Quản lý kỹ thuật thi công của công trình xây dựng đó"}, {"ja": "<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>代<rt>だい</rt></ruby><ruby>金<rt>きん</rt></ruby>の<ruby>支<rt>し</rt></ruby><ruby>払<rt>はら</rt></ruby>い", "vi": "Thanh toán tiền thầu phụ của công trình xây dựng đó"}]'::jsonb,
  2,
  'Đáp án (3) là mô tả đúng.
(3) Đúng: theo Điều 26-4 khoản 1 Luật Ngành Xây dựng (建設業法第26条の4), kỹ sư chủ nhiệm・kỹ sư giám sát phải thực hiện trung thực việc quản lý kỹ thuật thi công (施工の技術上の管理) — gồm lập kế hoạch thi công, quản lý tiến độ, quản lý chất lượng… — và chỉ đạo giám sát kỹ thuật những người làm việc tại công trường.
(1) Sai: thu mua vật tư, thiết bị là việc kinh doanh・mua bán của doanh nghiệp, không phải nhiệm vụ quản lý kỹ thuật.
(2) Sai: ký kết hợp đồng thầu phụ là hành vi hợp đồng của doanh nghiệp (Điều 19), không thuộc nhiệm vụ quy định ở Điều 26-4.
(4) Sai: thanh toán tiền thầu phụ là nghĩa vụ của nhà thầu chính với tư cách doanh nghiệp (Điều 24-3, 24-6), không phải nhiệm vụ của kỹ sư.
Từ vựng:
• 主任技術者 (しゅにんぎじゅつしゃ): Kỹ sư chủ nhiệm
• 監理技術者 (かんりぎじゅつしゃ): Kỹ sư giám sát (quản lý kỹ thuật)
• 職務 (しょくむ): Nhiệm vụ, chức trách
• 資機材の調達 (しきざいのちょうたつ): Thu mua vật tư, thiết bị
• 下請契約の締結 (したうけけいやくのていけつ): Ký kết hợp đồng thầu phụ',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 41);

-- No.42
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 42, '法規',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả liên quan đến Luật Sông ngòi (河川法), mô tả nào SAI?',
  '[{"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>法<rt>ほう</rt></ruby>の<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>には，<ruby>洪<rt>こう</rt></ruby><ruby>水<rt>ずい</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>御<rt>ぎょ</rt></ruby>と<ruby>適<rt>てき</rt></ruby><ruby>正<rt>せい</rt></ruby>な<ruby>水<rt>みず</rt></ruby><ruby>利<rt>り</rt></ruby><ruby>用<rt>よう</rt></ruby>に<ruby>加<rt>くわ</rt></ruby>えて，<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby>の<ruby>整<rt>せい</rt></ruby><ruby>備<rt>び</rt></ruby>と<ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby>が<ruby>含<rt>ふく</rt></ruby>まれる。", "vi": "Mục đích của Luật Sông ngòi, ngoài phòng chống lũ và sử dụng nước hợp lý, còn bao gồm việc cải thiện và bảo tồn môi trường sông."}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>には，ダム，<ruby>堰<rt>せき</rt></ruby>，<ruby>水<rt>すい</rt></ruby><ruby>門<rt>もん</rt></ruby>，<ruby>床<rt>とこ</rt></ruby><ruby>止<rt>ど</rt></ruby>め，<ruby>堤<rt>てい</rt></ruby><ruby>防<rt>ぼう</rt></ruby>，<ruby>護<rt>ご</rt></ruby><ruby>岸<rt>がん</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby>が<ruby>含<rt>ふく</rt></ruby>まれる。", "vi": "Sông theo Luật Sông ngòi bao gồm cả các công trình quản lý sông như đập, đập dâng (堰), cửa cống, ngưỡng đáy (床止め), đê, kè bờ…"}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby>は，<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby>を<ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby>するために<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby>した<ruby>一<rt>いっ</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby>である。", "vi": "Khu vực bảo toàn sông (河川保全区域) là khu vực nhất định do cơ quan quản lý sông chỉ định để bảo vệ các công trình quản lý sông."}, {"ja": "<ruby>二<rt>に</rt></ruby><ruby>級<rt>きゅう</rt></ruby><ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>の<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として，<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby>の<ruby>存<rt>そん</rt></ruby>する<ruby>市<rt>し</rt></ruby><ruby>町<rt>ちょう</rt></ruby><ruby>村<rt>そん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>が<ruby>行<rt>おこな</rt></ruby>う。", "vi": "Việc quản lý sông cấp 2 (二級河川), về nguyên tắc, do thị trưởng / trưởng làng nơi có con sông đó thực hiện."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả SAI.
(4) Sai: theo Điều 10 Luật Sông ngòi, sông cấp 2 do Thống đốc tỉnh (都道府県知事) quản lý. Sông cấp 1 (一級河川) do Bộ trưởng Bộ Đất đai, Hạ tầng, Giao thông và Du lịch (国土交通大臣) quản lý (Điều 9). Thị trưởng / trưởng làng quản lý sông áp dụng chuẩn (準用河川).
(1) Đúng: Điều 1 nêu mục đích là phòng chống thiên tai do lũ, cao triều…, sử dụng sông hợp lý, duy trì chức năng dòng chảy bình thường và cải thiện・bảo tồn môi trường sông (bổ sung từ sửa đổi năm 1997).
(2) Đúng: Điều 3 quy định "sông" bao gồm cả công trình quản lý sông (河川管理施設) như đập, đập dâng, cửa cống, đê, kè bờ, ngưỡng đáy…
(3) Đúng: Điều 54 — cơ quan quản lý sông chỉ định khu vực bảo toàn sông trong phạm vi nhất định (về nguyên tắc ≤ 50 m) tiếp giáp khu vực sông, để bảo vệ bờ sông hoặc công trình quản lý sông.
Từ vựng:
• 河川管理者 (かせんかんりしゃ): Cơ quan quản lý sông
• 二級河川 (にきゅうかせん): Sông cấp 2
• 河川保全区域 (かせんほぜんくいき): Khu vực bảo toàn sông
• 堤防 (ていぼう): Đê
• 護岸 (ごがん): Kè bờ',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 42);

-- No.43
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 43, '法規',
  '<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả liên quan đến Luật Tiêu chuẩn Xây dựng (建築基準法), mô tả nào SAI?',
  '[{"ja": "<ruby>容<rt>よう</rt></ruby><ruby>積<rt>せき</rt></ruby><ruby>率<rt>りつ</rt></ruby>は，<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>延<rt>の</rt></ruby>べ<ruby>面<rt>めん</rt></ruby><ruby>積<rt>せき</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>積<rt>せき</rt></ruby>に<ruby>対<rt>たい</rt></ruby>する<ruby>割<rt>わり</rt></ruby><ruby>合<rt>あい</rt></ruby>である。", "vi": "Hệ số sử dụng đất (容積率) là tỉ lệ giữa tổng diện tích sàn của công trình kiến trúc so với diện tích khu đất."}, {"ja": "<ruby>学<rt>がっ</rt></ruby><ruby>校<rt>こう</rt></ruby>は，<ruby>特<rt>とく</rt></ruby><ruby>殊<rt>しゅ</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>である。", "vi": "Trường học là công trình kiến trúc đặc thù (特殊建築物)."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>重<rt>じゅう</rt></ruby><ruby>要<rt>よう</rt></ruby>でない<ruby>間<rt>ま</rt></ruby><ruby>仕<rt>じ</rt></ruby><ruby>切<rt>きり</rt></ruby><ruby>壁<rt>かべ</rt></ruby>は，<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>主<rt>しゅ</rt></ruby><ruby>要<rt>よう</rt></ruby><ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby><ruby>部<rt>ぶ</rt></ruby>ではない。", "vi": "Tường ngăn không quan trọng về mặt kết cấu của công trình không phải là bộ phận kết cấu chủ yếu (主要構造部)."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>に<ruby>設<rt>もう</rt></ruby>ける<ruby>昇<rt>しょう</rt></ruby><ruby>降<rt>こう</rt></ruby><ruby>機<rt>き</rt></ruby>は，<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>備<rt>び</rt></ruby>ではない。", "vi": "Thang máy (昇降機) lắp đặt trong công trình kiến trúc không phải là thiết bị kiến trúc (建築設備)."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả SAI.
(4) Sai: theo Điều 2 khoản 3 Luật Tiêu chuẩn Xây dựng, thiết bị kiến trúc (建築設備) gồm các thiết bị điện, gas, cấp nước, thoát nước, thông gió, sưởi ấm, làm mát, chữa cháy, thoát khói, xử lý chất thải, thang máy (昇降機), cột thu lôi… lắp đặt trong công trình. Vậy thang máy LÀ thiết bị kiến trúc.
(1) Đúng: Điều 52 — 容積率 = tổng diện tích sàn (延べ面積) / diện tích khu đất.
(2) Đúng: Điều 2 khoản 2 — trường học, bệnh viện, nhà hát, khách sạn, nhà kho… là công trình kiến trúc đặc thù.
(3) Đúng: Điều 2 khoản 5 — bộ phận kết cấu chủ yếu là tường, cột, sàn, dầm, mái, cầu thang, nhưng loại trừ tường ngăn không quan trọng về kết cấu (構造上重要でない間仕切壁), cột phụ, cầu thang ngoài trời…
Từ vựng:
• 容積率 (ようせきりつ): Hệ số sử dụng đất
• 特殊建築物 (とくしゅけんちくぶつ): Công trình kiến trúc đặc thù
• 主要構造部 (しゅようこうぞうぶ): Bộ phận kết cấu chủ yếu
• 間仕切壁 (まじきりかべ): Tường ngăn
• 昇降機 (しょうこうき): Thang máy',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 43);

-- No.44
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 44, '法規',
  '<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>の<ruby>最<rt>さい</rt></ruby><ruby>高<rt>こう</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>度<rt>ど</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>令<rt>れい</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。ただし，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>の<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>の<ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>交<rt>こう</rt></ruby><ruby>通<rt>つう</rt></ruby>の<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby>の<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>支<rt>し</rt></ruby><ruby>障<rt>しょう</rt></ruby>がないと<ruby>認<rt>みと</rt></ruby>めて<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby>した<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>を<ruby>通<rt>つう</rt></ruby><ruby>行<rt>こう</rt></ruby>する<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>を<ruby>除<rt>のぞ</rt></ruby>く。',
  'Trong các mô tả về giá trị giới hạn tối đa của phương tiện (xe), theo Lệnh Giới hạn Phương tiện (車両制限令), mô tả nào SAI? Trừ các xe lưu thông trên tuyến đường mà cơ quan quản lý đường đã chỉ định vì thấy không gây trở ngại cho việc bảo toàn kết cấu đường và phòng ngừa nguy hiểm giao thông.',
  '[{"ja": "<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>の<ruby>幅<rt>はば</rt></ruby>は2.5 mである。", "vi": "Chiều rộng của xe là 2,5 m."}, {"ja": "<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>の<ruby>高<rt>たか</rt></ruby>さは3.8 mである。", "vi": "Chiều cao của xe là 3,8 m."}, {"ja": "<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>の<ruby>長<rt>なが</rt></ruby>さは15 mである。", "vi": "Chiều dài của xe là 15 m."}, {"ja": "<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby>の<ruby>軸<rt>じく</rt></ruby><ruby>重<rt>じゅう</rt></ruby>は10 tである。", "vi": "Tải trọng trục của xe là 10 t."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả SAI.
(3) Sai: theo Điều 3 Lệnh Giới hạn Phương tiện, chiều dài tối đa của xe là 12 m (không phải 15 m).
(1) Đúng: chiều rộng tối đa 2,5 m.
(2) Đúng: chiều cao tối đa 3,8 m (trên đường được chỉ định là 4,1 m).
(4) Đúng: tải trọng trục tối đa 10 t; ngoài ra tải trọng bánh xe 5 t, tổng trọng lượng 20 t (đường chỉ định tối đa 25 t), bán kính quay vòng nhỏ nhất 12 m.
Từ vựng:
• 車両制限令 (しゃりょうせいげんれい): Lệnh Giới hạn Phương tiện
• 最高限度 (さいこうげんど): Giới hạn tối đa
• 幅 (はば): Chiều rộng
• 軸重 (じくじゅう): Tải trọng trục
• 道路管理者 (どうろかんりしゃ): Cơ quan quản lý đường',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 44);

-- No.45
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 45, '法規',
  '<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>の<ruby>規<rt>き</rt></ruby><ruby>格<rt>かく</rt></ruby><ruby>等<rt>とう</rt></ruby>にかかわらず<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<strong><ruby>対<rt>たい</rt></ruby><ruby>象<rt>しょう</rt></ruby>とならない<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby></strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。ただし，<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>がその<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>開<rt>かい</rt></ruby><ruby>始<rt>し</rt></ruby>した<ruby>日<rt>ひ</rt></ruby>に<ruby>終<rt>お</rt></ruby>わるものを<ruby>除<rt>のぞ</rt></ruby>く。',
  'Theo Luật Kiểm soát Tiếng ồn (騒音規制法), tác nghiệp nào sau đây KHÔNG thuộc đối tượng tác nghiệp xây dựng đặc định (特定建設作業) bất kể quy cách… của máy xây dựng? Trừ các tác nghiệp kết thúc ngay trong ngày bắt đầu.',
  '[{"ja": "ブルドーザを<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Tác nghiệp sử dụng máy ủi (ブルドーザ)"}, {"ja": "<ruby>空<rt>くう</rt></ruby><ruby>気<rt>き</rt></ruby><ruby>圧<rt>あっ</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>機<rt>き</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Tác nghiệp sử dụng máy nén khí"}, {"ja": "ディーゼルハンマを<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Tác nghiệp sử dụng búa diesel (ディーゼルハンマ)"}, {"ja": "ロードローラを<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Tác nghiệp sử dụng xe lu (ロードローラ)"}]'::jsonb,
  3,
  'Đáp án (4) là tác nghiệp KHÔNG thuộc đối tượng.
(4) Đúng (không thuộc đối tượng): Lệnh thi hành Luật Kiểm soát Tiếng ồn (騒音規制法施行令 別表第2) liệt kê 8 loại tác nghiệp xây dựng đặc định; xe lu (ロードローラ) không có trong danh sách này, dù quy cách thế nào.
(1) Sai (thuộc đối tượng): tác nghiệp dùng máy ủi (công suất định mức ≥ 40 kW, trừ loại được chỉ định là ít ồn).
(2) Sai (thuộc đối tượng): tác nghiệp dùng máy nén khí (công suất động cơ ≥ 15 kW, trừ máy dùng cho máy khoan đá).
(3) Sai (thuộc đối tượng): tác nghiệp dùng máy đóng cọc・nhổ cọc như búa diesel (trừ máy đóng cọc ép tĩnh, loại dùng kèm máy khoan đất).
Từ vựng:
• 騒音規制法 (そうおんきせいほう): Luật Kiểm soát Tiếng ồn
• 特定建設作業 (とくていけんせつさぎょう): Tác nghiệp xây dựng đặc định
• 規格 (きかく): Quy cách
• 空気圧縮機 (くうきあっしゅくき): Máy nén khí
• 使用 (しよう): Sử dụng',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 45);

-- No.46
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 46, '法規',
  '<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>における<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>規<rt>き</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  'Trong các mô tả về tiêu chuẩn kiểm soát đối với tác nghiệp xây dựng đặc định (特定建設作業) trong khu vực chỉ định, theo Luật Kiểm soát Rung động (振動規制法), mô tả nào ĐÚNG?',
  '[{"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>地<rt>ち</rt></ruby>の<ruby>境<rt>きょう</rt></ruby><ruby>界<rt>かい</rt></ruby><ruby>線<rt>せん</rt></ruby>における<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>の<ruby>大<rt>おお</rt></ruby>きさは，75 dBを<ruby>超<rt>こ</rt></ruby>えてはならない。", "vi": "Độ lớn rung động tại đường ranh giới khu đất của tác nghiệp xây dựng đặc định không được vượt quá 75 dB."}, {"ja": "<ruby>夜<rt>や</rt></ruby><ruby>間<rt>かん</rt></ruby>・<ruby>深<rt>しん</rt></ruby><ruby>夜<rt>や</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>禁<rt>きん</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>帯<rt>たい</rt></ruby>は，<ruby>午<rt>ご</rt></ruby><ruby>後<rt>ご</rt></ruby>7<ruby>時<rt>じ</rt></ruby>から<ruby>翌<rt>よく</rt></ruby><ruby>日<rt>じつ</rt></ruby>の<ruby>午<rt>ご</rt></ruby><ruby>前<rt>ぜん</rt></ruby>8<ruby>時<rt>じ</rt></ruby>までである。", "vi": "Khung giờ cấm làm việc ban đêm・đêm khuya là từ 7 giờ tối đến 8 giờ sáng hôm sau."}, {"ja": "1<ruby>日<rt>にち</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>は，8<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>を<ruby>超<rt>こ</rt></ruby>えてはならない。", "vi": "Thời gian tác nghiệp trong 1 ngày không được vượt quá 8 giờ."}, {"ja": "<ruby>連<rt>れん</rt></ruby><ruby>続<rt>ぞく</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>制<rt>せい</rt></ruby><ruby>限<rt>げん</rt></ruby>は<ruby>同<rt>どう</rt></ruby><ruby>一<rt>いつ</rt></ruby>の<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>においては，<ruby>連<rt>れん</rt></ruby><ruby>続<rt>ぞく</rt></ruby>して7<ruby>日<rt>にち</rt></ruby>である。", "vi": "Giới hạn tác nghiệp liên tục tại cùng một địa điểm là 7 ngày liên tục."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả đúng.
(1) Đúng: theo Quy tắc thi hành Luật Kiểm soát Rung động (振動規制法施行規則 別表第1), độ lớn rung động tại ranh giới khu đất không được vượt quá 75 dB.
(2) Sai: khung giờ cấm là từ 7 giờ tối đến 7 giờ sáng hôm sau (khu vực số 1); khu vực số 2 là từ 10 giờ tối đến 6 giờ sáng.
(3) Sai: thời gian tác nghiệp 1 ngày không được vượt quá 10 giờ (khu vực số 1) / 14 giờ (khu vực số 2).
(4) Sai: tại cùng một địa điểm không được làm liên tục quá 6 ngày.
Từ vựng:
• 振動規制法 (しんどうきせいほう): Luật Kiểm soát Rung động
• 指定地域 (していちいき): Khu vực chỉ định
• 敷地の境界線 (しきちのきょうかいせん): Đường ranh giới khu đất
• 深夜作業 (しんやさぎょう): Làm việc đêm khuya
• 連続作業 (れんぞくさぎょう): Làm việc liên tục',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 46);

-- No.47
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 47, '法規',
  '<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>の<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>航<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>港<rt>こう</rt></ruby><ruby>則<rt>そく</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả về luồng tàu (航路) và phương pháp hành hải của tàu thuyền, theo Luật Quy tắc Cảng (港則法), mô tả nào SAI?',
  '[{"ja": "<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>内<rt>ない</rt></ruby>において，<ruby>他<rt>た</rt></ruby>の<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>と<ruby>行<rt>い</rt></ruby>き<ruby>会<rt>あ</rt></ruby>うときは，<ruby>右<rt>みぎ</rt></ruby><ruby>側<rt>がわ</rt></ruby>を<ruby>航<rt>こう</rt></ruby><ruby>行<rt>こう</rt></ruby>しなければならない。", "vi": "Khi gặp tàu khác đi ngược chiều trong luồng tàu, tàu thuyền phải đi về phía bên phải."}, {"ja": "<ruby>汽<rt>き</rt></ruby><ruby>艇<rt>てい</rt></ruby><ruby>等<rt>とう</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>外<rt>がい</rt></ruby>の<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby>を<ruby>通<rt>つう</rt></ruby><ruby>過<rt>か</rt></ruby>するときには<ruby>港<rt>こう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>の<ruby>定<rt>さだ</rt></ruby>める<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby>によらなければならない。", "vi": "Tàu thuyền không phải là thuyền máy nhỏ… (汽艇等以外の船舶) khi đi qua cảng đặc định phải đi theo luồng tàu do Giám đốc cảng (港長) quy định."}, {"ja": "<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>内<rt>ない</rt></ruby>においては，<ruby>他<rt>た</rt></ruby>の<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>を<ruby>追<rt>お</rt></ruby>い<ruby>越<rt>こ</rt></ruby>してはならない。", "vi": "Tàu thuyền không được vượt tàu khác trong luồng tàu."}, {"ja": "<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby>から<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>外<rt>がい</rt></ruby>に<ruby>出<rt>で</rt></ruby>ようとする<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>航<rt>こう</rt></ruby><ruby>路<rt>ろ</rt></ruby>を<ruby>航<rt>こう</rt></ruby><ruby>行<rt>こう</rt></ruby>する<ruby>他<rt>た</rt></ruby>の<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>の<ruby>進<rt>しん</rt></ruby><ruby>路<rt>ろ</rt></ruby>を<ruby>避<rt>さ</rt></ruby>けなければならない。", "vi": "Tàu thuyền định đi từ luồng tàu ra ngoài luồng phải tránh đường đi của tàu khác đang chạy trong luồng."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả SAI.
(2) Sai: theo Điều 11 Luật Quy tắc Cảng, tàu không phải thuyền máy nhỏ… khi ra vào hoặc đi qua cảng đặc định phải đi theo luồng tàu do Pháp lệnh của Bộ Đất đai, Hạ tầng, Giao thông và Du lịch (国土交通省令) quy định — không phải do Giám đốc cảng quy định.
(1) Đúng: Điều 13 khoản 3 — khi gặp tàu khác ngược chiều trong luồng, tàu phải đi về bên phải.
(3) Đúng: Điều 13 khoản 4 — trong luồng tàu không được vượt tàu khác.
(4) Đúng: Điều 13 khoản 1 — tàu định đi vào luồng từ ngoài luồng hoặc đi từ luồng ra ngoài phải tránh đường đi của tàu đang chạy trong luồng.
Từ vựng:
• 港則法 (こうそくほう): Luật Quy tắc Cảng
• 航路 (こうろ): Luồng tàu
• 特定港 (とくていこう): Cảng đặc định
• 港長 (こうちょう): Giám đốc cảng
• 追い越す (おいこす): Vượt qua',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 47);

-- No.48
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 48, '施工管理',
  '<ruby>新<rt>しん</rt></ruby><ruby>点<rt>てん</rt></ruby>Bの<ruby>標<rt>ひょう</rt></ruby><ruby>高<rt>こう</rt></ruby>を<ruby>求<rt>もと</rt></ruby>めるため，<ruby>新<rt>しん</rt></ruby><ruby>点<rt>てん</rt></ruby>Bからトータルステーションで<ruby>既<rt>き</rt></ruby><ruby>知<rt>ち</rt></ruby><ruby>点<rt>てん</rt></ruby>Aに<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>した<ruby>反<rt>はん</rt></ruby><ruby>射<rt>しゃ</rt></ruby><ruby>鏡<rt>きょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby><ruby>心<rt>しん</rt></ruby>の<ruby>鉛<rt>えん</rt></ruby><ruby>直<rt>ちょく</rt></ruby><ruby>角<rt>かく</rt></ruby><ruby>観<rt>かん</rt></ruby><ruby>測<rt>そく</rt></ruby>と<ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby><ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>って，<ruby>下<rt>か</rt></ruby><ruby>表<rt>ひょう</rt></ruby>の<ruby>観<rt>かん</rt></ruby><ruby>測<rt>そく</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>を<ruby>得<rt>え</rt></ruby>た。<ruby>新<rt>しん</rt></ruby><ruby>点<rt>てん</rt></ruby>Bの<ruby>標<rt>ひょう</rt></ruby><ruby>高<rt>こう</rt></ruby>として，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。ただし，<ruby>既<rt>き</rt></ruby><ruby>知<rt>ち</rt></ruby><ruby>点<rt>てん</rt></ruby>Aの<ruby>標<rt>ひょう</rt></ruby><ruby>高<rt>こう</rt></ruby>は20.00 mとし，AB <ruby>両<rt>りょう</rt></ruby><ruby>点<rt>てん</rt></ruby><ruby>共<rt>とも</rt></ruby>に<ruby>偏<rt>へん</rt></ruby><ruby>心<rt>しん</rt></ruby>はなく，<ruby>球<rt>きゅう</rt></ruby><ruby>差<rt>さ</rt></ruby>と<ruby>気<rt>き</rt></ruby><ruby>差<rt>さ</rt></ruby>を<ruby>合<rt>あ</rt></ruby>わせた<ruby>両<rt>りょう</rt></ruby><ruby>差<rt>さ</rt></ruby>は<ruby>考<rt>こう</rt></ruby><ruby>慮<rt>りょ</rt></ruby>しないものとする。なお，$\sin(-30^\circ) = -0.5$',
  'Để tìm cao độ của điểm mới B, từ điểm mới B dùng máy toàn đạc điện tử (トータルステーション) đo góc đứng và khoảng cách tới tâm gương phản xạ đặt tại điểm đã biết A, thu được kết quả đo như bảng dưới (cao độ góc $\alpha_B = -30^\circ 00'' 00''''$, khoảng cách nghiêng $L_B = 300{,}00$ m, chiều cao gương tại A $f_A = 1{,}40$ m, chiều cao máy tại B $i_B = 1{,}20$ m; xem hình dưới). Cao độ của điểm mới B là giá trị nào PHÙ HỢP? Biết cao độ điểm A là 20,00 m, cả hai điểm A, B không có độ lệch tâm, bỏ qua sai số độ cong trái đất và khúc xạ. Cho $\sin(-30^\circ) = -0.5$.',
  '[{"ja": "170.20 m", "vi": "170,20 m"}, {"ja": "175.20 m", "vi": "175,20 m"}, {"ja": "180.20 m", "vi": "180,20 m"}, {"ja": "185.20 m", "vi": "185,20 m"}]'::jsonb,
  0,
  'Đáp án (1) là 170,20 m.
Cân bằng cao độ theo hình: $H_B + i_B + L_B \sin\alpha_B = H_A + f_A$
→ $H_B = H_A + f_A - i_B - L_B \sin\alpha_B = 20.00 + 1.40 - 1.20 - 300.00 \times (-0.5)$
→ $H_B = 20.20 + 150.00 = 170.20$ m.
(1) Đúng: 170,20 m (B cao hơn A khoảng 150 m vì máy tại B nhìn xuống A với góc −30°).
(2) Sai: 175,20 m — không khớp kết quả tính.
(3) Sai: 180,20 m — không khớp kết quả tính.
(4) Sai: 185,20 m — không khớp kết quả tính.
Từ vựng:
• 標高 (ひょうこう): Cao độ
• 既知点 (きちてん): Điểm đã biết
• 高低角 (こうていかく): Góc đứng (góc cao thấp)
• 斜距離 (しゃきょり): Khoảng cách nghiêng
• 器械高 (きかいだか): Chiều cao máy',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R7-2/q48.png'
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 48);

-- No.49
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 49, '施工管理',
  '<ruby>公<rt>こう</rt></ruby><ruby>共<rt>きょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>で<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>示<rt>しめ</rt></ruby>す<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>と</rt></ruby><ruby>書<rt>しょ</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>しないもの</strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Trong công trình công cộng, tài liệu nào sau đây KHÔNG thuộc hồ sơ thiết kế (設計図書) do chủ đầu tư đưa ra?',
  '[{"ja": "<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>説<rt>せつ</rt></ruby><ruby>明<rt>めい</rt></ruby><ruby>書<rt>しょ</rt></ruby>", "vi": "Bản thuyết minh hiện trường"}, {"ja": "<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>説<rt>せつ</rt></ruby><ruby>明<rt>めい</rt></ruby>に<ruby>対<rt>たい</rt></ruby>する<ruby>質<rt>しつ</rt></ruby><ruby>問<rt>もん</rt></ruby><ruby>回<rt>かい</rt></ruby><ruby>答<rt>とう</rt></ruby><ruby>書<rt>しょ</rt></ruby>", "vi": "Văn bản trả lời câu hỏi đối với buổi thuyết minh hiện trường"}, {"ja": "<ruby>特<rt>とっ</rt></ruby><ruby>記<rt>き</rt></ruby><ruby>仕<rt>し</rt></ruby><ruby>様<rt>よう</rt></ruby><ruby>書<rt>しょ</rt></ruby>", "vi": "Chỉ dẫn kỹ thuật riêng (特記仕様書)"}, {"ja": "<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>程<rt>てい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>", "vi": "Bảng tiến độ thi công thực tế (実施工程表)"}]'::jsonb,
  3,
  'Đáp án (4) là tài liệu KHÔNG thuộc hồ sơ thiết kế.
(4) Đúng (không thuộc): theo Điều 1 Mẫu hợp đồng thầu công trình công cộng (公共工事標準請負契約約款), hồ sơ thiết kế gồm bản vẽ, chỉ dẫn kỹ thuật (仕様書), bản thuyết minh hiện trường và văn bản trả lời câu hỏi. Bảng tiến độ thi công thực tế là tài liệu do nhà thầu lập, không phải do chủ đầu tư đưa ra.
(1) Sai (thuộc): bản thuyết minh hiện trường là hồ sơ thiết kế.
(2) Sai (thuộc): văn bản trả lời câu hỏi đối với thuyết minh hiện trường là hồ sơ thiết kế.
(3) Sai (thuộc): chỉ dẫn kỹ thuật riêng (cùng chỉ dẫn kỹ thuật chung 共通仕様書) là hồ sơ thiết kế.
Từ vựng:
• 設計図書 (せっけいとしょ): Hồ sơ thiết kế
• 発注者 (はっちゅうしゃ): Chủ đầu tư
• 現場説明書 (げんばせつめいしょ): Bản thuyết minh hiện trường
• 質問回答書 (しつもんかいとうしょ): Văn bản trả lời câu hỏi
• 特記仕様書 (とっきしようしょ): Chỉ dẫn kỹ thuật riêng',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 49);

-- No.50
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 50, '施工管理',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>は<ruby>鋼<rt>こう</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>橋<rt>きょう</rt></ruby>の<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby><ruby>的<rt>てき</rt></ruby>な<ruby>構<rt>こう</rt></ruby><ruby>造<rt>ぞう</rt></ruby>を<ruby>示<rt>しめ</rt></ruby>しているが，イ〜ニの<ruby>橋<rt>はし</rt></ruby>の<ruby>部<rt>ぶ</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>名<rt>めい</rt></ruby><ruby>称<rt>しょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして<ruby>次<rt>つぎ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Hình dưới thể hiện cấu tạo thông thường của cầu đường bộ bằng thép. Tổ hợp tên gọi các cấu kiện cầu (イ)～(ニ), tổ hợp nào PHÙ HỢP?',
  '[{"ja": "イ：<ruby>対<rt>たい</rt></ruby><ruby>傾<rt>けい</rt></ruby><ruby>構<rt>こう</rt></ruby>　ロ：<ruby>支<rt>し</rt></ruby><ruby>承<rt>しょう</rt></ruby>　ハ：<ruby>主<rt>しゅ</rt></ruby><ruby>桁<rt>げた</rt></ruby>　ニ：<ruby>横<rt>よこ</rt></ruby><ruby>桁<rt>げた</rt></ruby>", "vi": "(イ) Hệ giằng ngang (対傾構)　(ロ) Gối cầu (支承)　(ハ) Dầm chủ (主桁)　(ニ) Dầm ngang (横桁)"}, {"ja": "イ：<ruby>補<rt>ほ</rt></ruby><ruby>剛<rt>ごう</rt></ruby><ruby>材<rt>ざい</rt></ruby>　ロ：<ruby>支<rt>し</rt></ruby><ruby>承<rt>しょう</rt></ruby>　ハ：<ruby>主<rt>しゅ</rt></ruby><ruby>桁<rt>げた</rt></ruby>　ニ：<ruby>横<rt>よこ</rt></ruby><ruby>桁<rt>げた</rt></ruby>", "vi": "(イ) Sườn tăng cứng (補剛材)　(ロ) Gối cầu (支承)　(ハ) Dầm chủ (主桁)　(ニ) Dầm ngang (横桁)"}, {"ja": "イ：<ruby>横<rt>よこ</rt></ruby><ruby>桁<rt>げた</rt></ruby>　ロ：<ruby>伸<rt>しん</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>置<rt>ち</rt></ruby>　ハ：<ruby>対<rt>たい</rt></ruby><ruby>傾<rt>けい</rt></ruby><ruby>構<rt>こう</rt></ruby>　ニ：<ruby>主<rt>しゅ</rt></ruby><ruby>桁<rt>げた</rt></ruby>", "vi": "(イ) Dầm ngang (横桁)　(ロ) Khe co giãn (伸縮装置)　(ハ) Hệ giằng ngang (対傾構)　(ニ) Dầm chủ (主桁)"}, {"ja": "イ：<ruby>対<rt>たい</rt></ruby><ruby>傾<rt>けい</rt></ruby><ruby>構<rt>こう</rt></ruby>　ロ：<ruby>伸<rt>しん</rt></ruby><ruby>縮<rt>しゅく</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>置<rt>ち</rt></ruby>　ハ：<ruby>補<rt>ほ</rt></ruby><ruby>剛<rt>ごう</rt></ruby><ruby>材<rt>ざい</rt></ruby>　ニ：<ruby>横<rt>よこ</rt></ruby><ruby>桁<rt>げた</rt></ruby>", "vi": "(イ) Hệ giằng ngang (対傾構)　(ロ) Khe co giãn (伸縮装置)　(ハ) Sườn tăng cứng (補剛材)　(ニ) Dầm ngang (横桁)"}]'::jsonb,
  0,
  'Đáp án (1) là tổ hợp phù hợp.
(イ) Hệ giằng ngang (対傾構): các thanh chéo bố trí trong mặt cắt ngang giữa các dầm chủ, liên kết bằng bản nút (ガセット), giữ hình dạng mặt cắt và truyền tải trọng ngang.
(ロ) Gối cầu (支承): đặt trên đỉnh trụ / mố, truyền tải trọng từ kết cấu nhịp xuống trụ và cho phép xoay・dịch chuyển.
(ハ) Dầm chủ (主桁): dầm thép lớn chạy dọc theo chiều dài cầu, đỡ bản mặt cầu, nằm phía ngoài dưới lan can tường.
(ニ) Dầm ngang (横桁): dầm chạy theo phương ngang cầu, nối các dầm chủ với nhau, ngay dưới bản mặt cầu.
(1) Đúng: đúng cả 4 tên gọi.
(2) Sai: (イ) không phải sườn tăng cứng — sườn tăng cứng là bản thép hàn đứng trên bụng dầm, không phải hệ thanh chéo.
(3) Sai: (イ) không phải dầm ngang, (ロ) không phải khe co giãn (khe co giãn nằm ở đầu nhịp trên mặt cầu), (ハ)(ニ) đảo ngược.
(4) Sai: (ロ) là gối cầu, (ハ) là dầm chủ.
Từ vựng:
• 対傾構 (たいけいこう): Hệ giằng ngang
• 支承 (ししょう): Gối cầu
• 主桁 (しゅげた): Dầm chủ
• 横桁 (よこげた): Dầm ngang
• 補剛材 (ほごうざい): Sườn tăng cứng',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R7-2/q50.png'
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 50);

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
