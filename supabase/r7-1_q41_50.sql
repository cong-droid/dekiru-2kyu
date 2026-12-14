-- =====================================================================
-- Dekiru 2kyu — 令和7年度 前期 (Reiwa 7 - Kỳ trước) · R7-1 · No.41 ～ No.50
-- Nguồn: 2q-doboku-r7-zenki-mondai.pdf + 2q-doboku-r7-zenki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.41→2, No.42→3, No.43→1, No.44→3, No.45→1, No.46→1, No.47→3, No.48→3, No.49→2, No.50→3
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn. Không đụng đề khác.
-- INSERT: đề chỉ tạo nếu chưa có; câu chỉ thêm nếu (exam_id, question_number) chưa tồn tại.
-- Ảnh: No.48, No.50 → cần upload (extract_figures.py --exam R7-1 --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select '令和7年度 前期 (Reiwa 7 - Kỳ trước)', 'R7-1', '2kyu', '1次', 66, 130, true, 3
where not exists (select 1 from public.exams where year_label = 'R7-1');

-- No.41
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 41, '法規',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>監<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>職<rt>しょく</rt></ruby><ruby>務<rt>む</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  'Theo Luật Ngành Xây dựng, trong các mô tả về nhiệm vụ của kỹ sư chủ nhiệm (主任技術者) và kỹ sư giám sát (監理技術者), mô tả nào ĐÚNG?',
  '[{"ja": "<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>代<rt>だい</rt></ruby><ruby>金<rt>きん</rt></ruby>の<ruby>見<rt>み</rt></ruby><ruby>積<rt>つもり</rt></ruby><ruby>書<rt>しょ</rt></ruby>の<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>", "vi": "Lập bảng dự toán giá thầu phụ của công trình xây dựng đó"}, {"ja": "<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>の<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>", "vi": "Lập kế hoạch thi công của công trình xây dựng đó"}, {"ja": "<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby><ruby>書<rt>しょ</rt></ruby>の<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>", "vi": "Lập hợp đồng thầu phụ của công trình xây dựng đó"}, {"ja": "<ruby>当<rt>とう</rt></ruby><ruby>該<rt>がい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>資<rt>し</rt></ruby><ruby>金<rt>きん</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby>の<ruby>作<rt>さく</rt></ruby><ruby>成<rt>せい</rt></ruby>", "vi": "Lập kế hoạch tài chính (vốn) của công trình xây dựng đó"}]'::jsonb,
  1,
  'Đáp án (2) là mô tả đúng.
(2) Đúng: theo Điều 26-4 khoản 1 Luật Ngành Xây dựng (建設業法第26条の4), kỹ sư chủ nhiệm・kỹ sư giám sát phải thực hiện trung thực các việc: lập kế hoạch thi công (施工計画の作成), quản lý tiến độ (工程管理), quản lý chất lượng (品質管理), các quản lý kỹ thuật khác và chỉ đạo giám sát kỹ thuật người làm việc tại công trường.
(1) Sai: lập bảng dự toán giá thầu phụ là công việc kinh doanh・hợp đồng của doanh nghiệp, không phải nhiệm vụ kỹ thuật của 主任技術者・監理技術者.
(3) Sai: soạn hợp đồng thầu phụ cũng là việc ký kết hợp đồng của doanh nghiệp (Điều 19), không thuộc nhiệm vụ quy định ở Điều 26-4.
(4) Sai: lập kế hoạch tài chính (vốn) là việc quản lý kinh doanh, không phải quản lý kỹ thuật thi công.
Từ vựng:
• 主任技術者 (しゅにんぎじゅつしゃ): Kỹ sư chủ nhiệm
• 監理技術者 (かんりぎじゅつしゃ): Kỹ sư giám sát (quản lý kỹ thuật)
• 職務 (しょくむ): Nhiệm vụ, chức trách
• 施工計画 (せこうけいかく): Kế hoạch thi công
• 下請契約書 (したうけけいやくしょ): Hợp đồng thầu phụ',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 41);

-- No.42
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 42, '法規',
  '<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>を<strong><ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>としないもの</strong>はどれか。',
  'Trong các mô tả liên quan đến Luật Sông ngòi, việc nào KHÔNG cần giấy phép của cơ quan quản lý sông?',
  '[{"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>の<ruby>土<rt>と</rt></ruby><ruby>地<rt>ち</rt></ruby>を<ruby>利<rt>り</rt></ruby><ruby>用<rt>よう</rt></ruby>した<ruby>鉄<rt>てつ</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>橋<rt>きょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>資<rt>し</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>置<rt>おき</rt></ruby><ruby>場<rt>ば</rt></ruby>の<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>", "vi": "Đặt bãi tập kết vật tư cho công trình cầu đường sắt, sử dụng đất trong khu vực sông"}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>の<ruby>民<rt>みん</rt></ruby><ruby>有<rt>ゆう</rt></ruby><ruby>地<rt>ち</rt></ruby>に<ruby>堆<rt>たい</rt></ruby><ruby>積<rt>せき</rt></ruby>した<ruby>土<rt>ど</rt></ruby><ruby>石<rt>せき</rt></ruby>の<ruby>採<rt>さい</rt></ruby><ruby>取<rt>しゅ</rt></ruby>", "vi": "Khai thác đất đá bồi tụ trên đất tư nhân trong khu vực sông"}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>に<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>されている<ruby>水<rt>すい</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>取<rt>しゅ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>口<rt>こう</rt></ruby><ruby>付<rt>ふ</rt></ruby><ruby>近<rt>きん</rt></ruby>に<ruby>積<rt>つ</rt></ruby>もった<ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>の<ruby>排<rt>はい</rt></ruby><ruby>除<rt>じょ</rt></ruby>", "vi": "Dọn bỏ đất cát tích tụ gần cửa lấy nước cấp (nước máy) đặt trong khu vực sông"}, {"ja": "<ruby>河<rt>か</rt></ruby><ruby>川<rt>せん</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>の<ruby>上<rt>じょう</rt></ruby><ruby>空<rt>くう</rt></ruby>に<ruby>設<rt>もう</rt></ruby>けられる<ruby>送<rt>そう</rt></ruby><ruby>電<rt>でん</rt></ruby><ruby>線<rt>せん</rt></ruby>の<ruby>架<rt>か</rt></ruby><ruby>設<rt>せつ</rt></ruby>", "vi": "Lắp đặt đường dây tải điện vắt ngang không trung phía trên khu vực sông"}]'::jsonb,
  2,
  'Đáp án (3) là việc KHÔNG cần giấy phép.
(3) Đúng (không cần phép): dọn bỏ đất cát bồi lấp gần cửa lấy nước để duy trì chức năng của công trình lấy nước đã được cấp phép là việc bảo trì thông thường; Lệnh thi hành Luật Sông ngòi (河川法施行令) loại trừ việc này khỏi phạm vi phải xin phép khai thác đất đá theo Điều 25.
(1) Sai (cần phép): chiếm dụng đất trong khu vực sông (kể cả để làm bãi vật tư tạm) phải xin phép chiếm dụng đất (土地の占用の許可, Điều 24).
(2) Sai (cần phép): khai thác đất đá trong khu vực sông phải xin phép theo Điều 25 (土石等の採取の許可), kể cả trên đất tư nhân.
(4) Sai (cần phép): khoảng không phía trên khu vực sông cũng thuộc khu vực sông; đường dây điện vắt qua phải xin phép chiếm dụng (Điều 24) và phép xây dựng công trình (工作物の新築等の許可, Điều 26).
Từ vựng:
• 河川管理者 (かせんかんりしゃ): Cơ quan quản lý sông
• 河川区域 (かせんくいき): Khu vực sông
• 占用 (せんよう): Chiếm dụng
• 土石の採取 (どせきのさいしゅ): Khai thác đất đá
• 取水口 (しゅすいこう): Cửa lấy nước',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 42);

-- No.43
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 43, '法規',
  '<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả liên quan đến Luật Tiêu chuẩn Xây dựng (建築基準法), mô tả nào SAI?',
  '[{"ja": "<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>延<rt>の</rt></ruby>べ<ruby>面<rt>めん</rt></ruby><ruby>積<rt>せき</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>積<rt>せき</rt></ruby>に<ruby>対<rt>たい</rt></ruby>する<ruby>割<rt>わり</rt></ruby><ruby>合<rt>あい</rt></ruby>を<ruby>建<rt>けん</rt></ruby>ぺい<ruby>率<rt>りつ</rt></ruby>という。", "vi": "Tỉ lệ giữa tổng diện tích sàn của công trình kiến trúc so với diện tích khu đất được gọi là mật độ xây dựng (建ぺい率)."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>とは，<ruby>土<rt>と</rt></ruby><ruby>地<rt>ち</rt></ruby>に<ruby>定<rt>てい</rt></ruby><ruby>着<rt>ちゃく</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>のうち，<ruby>屋<rt>や</rt></ruby><ruby>根<rt>ね</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>柱<rt>はしら</rt></ruby><ruby>若<rt>も</rt></ruby>しくは<ruby>壁<rt>かべ</rt></ruby>を<ruby>有<rt>ゆう</rt></ruby>するもの，これに<ruby>附<rt>ふ</rt></ruby><ruby>属<rt>ぞく</rt></ruby>する<ruby>門<rt>もん</rt></ruby><ruby>若<rt>も</rt></ruby>しくは<ruby>塀<rt>へい</rt></ruby><ruby>等<rt>とう</rt></ruby>をいう。", "vi": "Công trình kiến trúc là công trình gắn cố định với đất, có mái và cột hoặc tường, kể cả cổng hoặc tường rào… gắn kèm với nó."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>築<rt>ちく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>敷<rt>しき</rt></ruby><ruby>地<rt>ち</rt></ruby>は，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>に 2 m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>接<rt>せっ</rt></ruby>していなければならない。", "vi": "Về nguyên tắc, khu đất xây dựng công trình phải tiếp giáp với đường từ 2 m trở lên."}, {"ja": "<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>とは，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>法<rt>ほう</rt></ruby>，<ruby>都<rt>と</rt></ruby><ruby>市<rt>し</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>画<rt>かく</rt></ruby><ruby>法<rt>ほう</rt></ruby>，<ruby>土<rt>と</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>画<rt>かく</rt></ruby><ruby>整<rt>せい</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>等<rt>とう</rt></ruby>による<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>で，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として，<ruby>幅<rt>ふく</rt></ruby><ruby>員<rt>いん</rt></ruby> 4 m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>でなければならない。", "vi": "Đường là đường theo Luật Đường bộ, Luật Quy hoạch Đô thị, Luật Điều chỉnh Phân lô Đất đai…, về nguyên tắc phải có bề rộng từ 4 m trở lên."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả SAI.
(1) Sai: tỉ lệ tổng diện tích sàn (延べ面積) / diện tích khu đất là hệ số sử dụng đất (容積率, Điều 52). Mật độ xây dựng (建ぺい率, Điều 53) là tỉ lệ diện tích xây dựng (建築面積 – diện tích hình chiếu bằng) / diện tích khu đất.
(2) Đúng: đúng định nghĩa 建築物 tại Điều 2 khoản 1.
(3) Đúng: nghĩa vụ tiếp giáp đường (接道義務) — khu đất phải tiếp giáp đường từ 2 m trở lên (Điều 43).
(4) Đúng: "đường" theo Điều 42 về nguyên tắc có bề rộng từ 4 m trở lên.
Từ vựng:
• 建ぺい率 (けんぺいりつ): Mật độ xây dựng
• 容積率 (ようせきりつ): Hệ số sử dụng đất
• 延べ面積 (のべめんせき): Tổng diện tích sàn
• 敷地 (しきち): Khu đất xây dựng
• 幅員 (ふくいん): Bề rộng (đường)',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 43);

-- No.44
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 44, '法規',
  '<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>の<ruby>占<rt>せん</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>に<ruby>関<rt>かん</rt></ruby>し，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>提<rt>てい</rt></ruby><ruby>出<rt>しゅつ</rt></ruby>すべき<ruby>申<rt>しん</rt></ruby><ruby>請<rt>せい</rt></ruby><ruby>書<rt>しょ</rt></ruby>に<ruby>記<rt>き</rt></ruby><ruby>載<rt>さい</rt></ruby>する<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>に<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>しないもの</strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Về giấy phép chiếm dụng đường, theo Luật Đường bộ, nội dung nào KHÔNG thuộc các mục phải ghi trong đơn xin phép nộp cho cơ quan quản lý đường?',
  '[{"ja": "<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>の<ruby>占<rt>せん</rt></ruby><ruby>用<rt>よう</rt></ruby>の<ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby>", "vi": "Mục đích chiếm dụng đường"}, {"ja": "<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>の<ruby>占<rt>せん</rt></ruby><ruby>用<rt>よう</rt></ruby>の<ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "Thời hạn chiếm dụng đường"}, {"ja": "<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>の<ruby>費<rt>ひ</rt></ruby><ruby>用<rt>よう</rt></ruby>", "vi": "Chi phí thực hiện công trình"}, {"ja": "<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby>の<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp thực hiện công trình"}]'::jsonb,
  2,
  'Đáp án (3) là nội dung KHÔNG phải ghi.
(3) Đúng (không phải ghi): chi phí thi công không thuộc nội dung đơn xin phép chiếm dụng đường.
(1)(2)(4) Sai (phải ghi): theo Điều 32 khoản 2 Luật Đường bộ (道路法第32条), đơn xin phép phải ghi: mục đích chiếm dụng, thời hạn chiếm dụng, địa điểm chiếm dụng, cấu tạo của công trình・vật thể, phương pháp thực hiện công trình, thời gian thi công, phương pháp khôi phục mặt đường.
Từ vựng:
• 占用許可 (せんようきょか): Giấy phép chiếm dụng
• 道路管理者 (どうろかんりしゃ): Cơ quan quản lý đường
• 申請書 (しんせいしょ): Đơn xin phép
• 記載事項 (きさいじこう): Nội dung phải ghi
• 工事実施の方法 (こうじじっしのほうほう): Phương pháp thực hiện công trình',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 44);

-- No.45
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 45, '法規',
  '<ruby>騒<rt>そう</rt></ruby><ruby>音<rt>おん</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>住<rt>じゅう</rt></ruby><ruby>民<rt>みん</rt></ruby>の<ruby>生<rt>せい</rt></ruby><ruby>活<rt>かつ</rt></ruby><ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby>を<ruby>保<rt>ほ</rt></ruby><ruby>全<rt>ぜん</rt></ruby>する<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>があると<ruby>認<rt>みと</rt></ruby>める<ruby>地<rt>ち</rt></ruby><ruby>域<rt>いき</rt></ruby>の<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>う<ruby>者<rt>もの</rt></ruby>として，<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  'Theo Luật Kiểm soát Tiếng ồn, người có thẩm quyền chỉ định khu vực cần bảo vệ môi trường sống của cư dân là ai? Chọn mô tả ĐÚNG.',
  '[{"ja": "<ruby>都<rt>と</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>府<rt>ふ</rt></ruby><ruby>県<rt>けん</rt></ruby><ruby>知<rt>ち</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>市<rt>し</rt></ruby><ruby>長<rt>ちょう</rt></ruby>", "vi": "Thống đốc tỉnh (都道府県知事) hoặc thị trưởng thành phố (市長)"}, {"ja": "<ruby>町<rt>ちょう</rt></ruby><ruby>村<rt>そん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>", "vi": "Trưởng thị trấn・làng (町村長)"}, {"ja": "<ruby>厚<rt>こう</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>臣<rt>じん</rt></ruby>", "vi": "Bộ trưởng Bộ Y tế, Lao động và Phúc lợi"}, {"ja": "<ruby>環<rt>かん</rt></ruby><ruby>境<rt>きょう</rt></ruby><ruby>大<rt>だい</rt></ruby><ruby>臣<rt>じん</rt></ruby>", "vi": "Bộ trưởng Bộ Môi trường"}]'::jsonb,
  0,
  'Đáp án (1) là mô tả đúng.
(1) Đúng: theo Điều 3 Luật Kiểm soát Tiếng ồn (騒音規制法第3条), Thống đốc tỉnh (trong khu vực thành phố thì là Thị trưởng 市長) chỉ định "khu vực chỉ định" (指定地域) cần bảo vệ môi trường sống của cư dân.
(2) Sai: trưởng thị trấn・làng là nơi nhận thông báo hoạt động xây dựng đặc định (Điều 14), không có quyền chỉ định khu vực.
(3) Sai: Bộ trưởng Bộ Y tế, Lao động và Phúc lợi phụ trách an toàn vệ sinh lao động, không liên quan đến chỉ định khu vực theo Luật Kiểm soát Tiếng ồn.
(4) Sai: Bộ trưởng Bộ Môi trường quy định tiêu chuẩn (基準) về tiếng ồn, nhưng không trực tiếp chỉ định khu vực.
Từ vựng:
• 騒音規制法 (そうおんきせいほう): Luật Kiểm soát Tiếng ồn
• 生活環境 (せいかつかんきょう): Môi trường sống
• 保全 (ほぜん): Bảo vệ, bảo toàn
• 指定地域 (していちいき): Khu vực chỉ định
• 都道府県知事 (とどうふけんちじ): Thống đốc tỉnh',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 45);

-- No.46
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 46, '法規',
  '<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby><ruby>規<rt>き</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>指<rt>し</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>地<rt>ち</rt></ruby><ruby>域<rt>いき</rt></ruby><ruby>内<rt>ない</rt></ruby>において<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>を<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>しようとする<ruby>者<rt>もの</rt></ruby>が，<ruby>市<rt>し</rt></ruby><ruby>町<rt>ちょう</rt></ruby><ruby>村<rt>そん</rt></ruby><ruby>長<rt>ちょう</rt></ruby>に<ruby>届<rt>とど</rt></ruby>け<ruby>出<rt>で</rt></ruby>なければならない<ruby>事<rt>じ</rt></ruby><ruby>項<rt>こう</rt></ruby>として，<strong><ruby>該<rt>がい</rt></ruby><ruby>当<rt>とう</rt></ruby>しないもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Theo Luật Kiểm soát Rung động, nội dung nào KHÔNG thuộc các mục mà người định thi công hoạt động xây dựng đặc định trong khu vực chỉ định phải thông báo cho trưởng thành phố/thị trấn/làng?',
  '[{"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby><ruby>表<rt>ひょう</rt></ruby>", "vi": "Bảng tổ chức thi công của hoạt động xây dựng đặc định"}, {"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>振<rt>しん</rt></ruby><ruby>動<rt>どう</rt></ruby>の<ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>の<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>", "vi": "Phương pháp phòng chống rung động của hoạt động xây dựng đặc định"}, {"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>，<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>，<ruby>実<rt>じっ</rt></ruby><ruby>施<rt>し</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>", "vi": "Loại, địa điểm, thời gian thực hiện và giờ làm việc của hoạt động xây dựng đặc định"}, {"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の<ruby>場<rt>ば</rt></ruby><ruby>所<rt>しょ</rt></ruby>の<ruby>付<rt>ふ</rt></ruby><ruby>近<rt>きん</rt></ruby>の<ruby>見<rt>み</rt></ruby><ruby>取<rt>とり</rt></ruby><ruby>図<rt>ず</rt></ruby>", "vi": "Sơ đồ khu vực lân cận địa điểm hoạt động xây dựng đặc định"}]'::jsonb,
  0,
  'Đáp án (1) là nội dung KHÔNG phải thông báo.
(1) Đúng (không phải thông báo): bảng tổ chức thi công (施工体制台帳・施工体系図) là hồ sơ theo Luật Ngành Xây dựng, không thuộc nội dung thông báo theo Luật Kiểm soát Rung động.
(2)(3) Sai (phải thông báo): theo Điều 14 Luật Kiểm soát Rung động (振動規制法第14条), phải thông báo trước 7 ngày: họ tên・địa chỉ, loại công trình・vật thể, loại・địa điểm・thời gian thực hiện・giờ làm việc của hoạt động xây dựng đặc định, phương pháp phòng chống rung động…
(4) Sai (phải nộp): theo Quy tắc thi hành, đơn thông báo phải kèm sơ đồ khu vực lân cận địa điểm làm việc (付近の見取図) và bảng tiến độ thi công.
Từ vựng:
• 振動規制法 (しんどうきせいほう): Luật Kiểm soát Rung động
• 特定建設作業 (とくていけんせつさぎょう): Hoạt động xây dựng đặc định
• 届出 (とどけで): Thông báo, khai báo
• 防止の方法 (ぼうしのほうほう): Phương pháp phòng chống
• 見取図 (みとりず): Sơ đồ phác thảo vị trí',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 46);

-- No.47
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 47, '法規',
  '<ruby>港<rt>こう</rt></ruby><ruby>則<rt>そく</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby><ruby>申<rt>しん</rt></ruby><ruby>請<rt>せい</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  'Theo Luật Quy tắc Cảng (港則法), trong các mô tả liên quan đến xin phép, mô tả nào ĐÚNG?',
  '[{"ja": "<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby>に<ruby>入<rt>にゅう</rt></ruby><ruby>港<rt>こう</rt></ruby>したとき<ruby>又<rt>また</rt></ruby>は<ruby>出<rt>しゅっ</rt></ruby><ruby>港<rt>こう</rt></ruby>しようとするときは，<ruby>港<rt>こう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>を<ruby>受<rt>う</rt></ruby>けなければならない。", "vi": "Tàu thuyền khi đã vào cảng đặc định hoặc khi định rời cảng phải được sự cho phép của trưởng cảng (港長)."}, {"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby><ruby>内<rt>ない</rt></ruby>において<ruby>竹<rt>ちく</rt></ruby><ruby>木<rt>ぼく</rt></ruby><ruby>材<rt>ざい</rt></ruby>を<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>から<ruby>水<rt>すい</rt></ruby><ruby>上<rt>じょう</rt></ruby>に<ruby>卸<rt>おろ</rt></ruby>そうとする<ruby>者<rt>もの</rt></ruby>は，<ruby>港<rt>こう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>に<ruby>届<rt>とど</rt></ruby>け<ruby>出<rt>で</rt></ruby>なければならない。", "vi": "Người định dỡ tre, gỗ từ tàu thuyền xuống mặt nước trong cảng đặc định phải thông báo cho trưởng cảng."}, {"ja": "<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby><ruby>内<rt>ない</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby>の<ruby>境<rt>きょう</rt></ruby><ruby>界<rt>かい</rt></ruby><ruby>附<rt>ふ</rt></ruby><ruby>近<rt>きん</rt></ruby>で<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>をしようとする<ruby>者<rt>もの</rt></ruby>は，<ruby>港<rt>こう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>の<ruby>許<rt>きょ</rt></ruby><ruby>可<rt>か</rt></ruby>を<ruby>受<rt>う</rt></ruby>けなければならない。", "vi": "Người định thi công công trình hoặc làm việc trong cảng đặc định hoặc gần ranh giới cảng đặc định phải được sự cho phép của trưởng cảng."}, {"ja": "<ruby>船<rt>せん</rt></ruby><ruby>舶<rt>ぱく</rt></ruby>は，<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>港<rt>こう</rt></ruby>において<ruby>危<rt>き</rt></ruby><ruby>険<rt>けん</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>積<rt>つみ</rt></ruby><ruby>込<rt>こみ</rt></ruby>，<ruby>積<rt>つみ</rt></ruby><ruby>替<rt>かえ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>荷<rt>に</rt></ruby><ruby>卸<rt>おろし</rt></ruby>をするには，<ruby>港<rt>こう</rt></ruby><ruby>長<rt>ちょう</rt></ruby>に<ruby>届<rt>とど</rt></ruby>け<ruby>出<rt>で</rt></ruby>なければならない。", "vi": "Tàu thuyền muốn xếp, chuyển tải hoặc dỡ hàng nguy hiểm trong cảng đặc định phải thông báo cho trưởng cảng."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả đúng.
(3) Đúng: thi công công trình hoặc làm việc trong cảng đặc định hoặc gần ranh giới cảng phải có giấy phép (許可) của trưởng cảng (Điều 31 Luật Quy tắc Cảng).
(1) Sai: khi vào cảng hoặc rời cảng đặc định, tàu thuyền chỉ phải thông báo (届出) cho trưởng cảng (Điều 4), không phải xin phép.
(2) Sai: dỡ tre, gỗ từ tàu xuống mặt nước trong cảng đặc định phải xin phép (許可) trưởng cảng (Điều 34), không chỉ thông báo.
(4) Sai: xếp, chuyển tải, dỡ hàng nguy hiểm trong cảng đặc định phải xin phép (許可) trưởng cảng (Điều 23), không chỉ thông báo.
Ghi nhớ: trong 港則法 chỉ có vào・rời cảng là "thông báo", còn lại đa số là "xin phép".
Từ vựng:
• 港則法 (こうそくほう): Luật Quy tắc Cảng
• 港長 (こうちょう): Trưởng cảng
• 特定港 (とくていこう): Cảng đặc định
• 船舶 (せんぱく): Tàu thuyền
• 危険物 (きけんぶつ): Hàng nguy hiểm',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 47);

-- No.48
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 48, '施工管理',
  '<ruby>新<rt>しん</rt></ruby><ruby>点<rt>てん</rt></ruby>Ｂの<ruby>標<rt>ひょう</rt></ruby><ruby>高<rt>こう</rt></ruby>を<ruby>求<rt>もと</rt></ruby>めるため，<ruby>既<rt>き</rt></ruby><ruby>知<rt>ち</rt></ruby><ruby>点<rt>てん</rt></ruby>Ａからトータルステーションで<ruby>新<rt>しん</rt></ruby><ruby>点<rt>てん</rt></ruby>Ｂに<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>した<ruby>反<rt>はん</rt></ruby><ruby>射<rt>しゃ</rt></ruby><ruby>鏡<rt>きょう</rt></ruby><ruby>中<rt>ちゅう</rt></ruby><ruby>心<rt>しん</rt></ruby>の<ruby>鉛<rt>えん</rt></ruby><ruby>直<rt>ちょく</rt></ruby><ruby>角<rt>かく</rt></ruby><ruby>観<rt>かん</rt></ruby><ruby>測<rt>そく</rt></ruby>と<ruby>距<rt>きょ</rt></ruby><ruby>離<rt>り</rt></ruby><ruby>測<rt>そく</rt></ruby><ruby>定<rt>てい</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>って，<ruby>下<rt>か</rt></ruby><ruby>表<rt>ひょう</rt></ruby>の<ruby>観<rt>かん</rt></ruby><ruby>測<rt>そく</rt></ruby><ruby>結<rt>けっ</rt></ruby><ruby>果<rt>か</rt></ruby>を<ruby>得<rt>え</rt></ruby>た。<ruby>新<rt>しん</rt></ruby><ruby>点<rt>てん</rt></ruby>Ｂの<ruby>標<rt>ひょう</rt></ruby><ruby>高<rt>こう</rt></ruby>として，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>は<ruby>次<rt>つぎ</rt></ruby>のうちどれか。ただし，<ruby>既<rt>き</rt></ruby><ruby>知<rt>ち</rt></ruby><ruby>点<rt>てん</rt></ruby>Ａの<ruby>標<rt>ひょう</rt></ruby><ruby>高<rt>こう</rt></ruby>は30.00 mとし，AB <ruby>両<rt>りょう</rt></ruby><ruby>点<rt>てん</rt></ruby><ruby>共<rt>とも</rt></ruby>に<ruby>偏<rt>へん</rt></ruby><ruby>心<rt>しん</rt></ruby>はなく，<ruby>球<rt>きゅう</rt></ruby><ruby>差<rt>さ</rt></ruby>と<ruby>気<rt>き</rt></ruby><ruby>差<rt>さ</rt></ruby>を<ruby>合<rt>あ</rt></ruby>わせた<ruby>両<rt>りょう</rt></ruby><ruby>差<rt>さ</rt></ruby>は<ruby>考<rt>こう</rt></ruby><ruby>慮<rt>りょ</rt></ruby>しないものとする。なお，$\sin 30^\circ = 0.5$。',
  'Để xác định cao độ của điểm mới B, từ điểm đã biết A dùng máy toàn đạc điện tử (トータルステーション) đo góc đứng và khoảng cách tới tâm gương phản xạ đặt tại điểm mới B, thu được kết quả như bảng trong hình dưới. Cao độ của điểm mới B là bao nhiêu (THÍCH HỢP)?
Biết cao độ điểm A là 30.00 m, cả hai điểm A, B không có độ lệch tâm, và không xét sai số tổng hợp (両差) do độ cong Trái Đất và khúc xạ khí quyển. $\sin 30^\circ = 0.5$.',
  '[{"ja": "119.70 m", "vi": "119.70 m"}, {"ja": "124.70 m", "vi": "124.70 m"}, {"ja": "129.70 m", "vi": "129.70 m"}, {"ja": "134.70 m", "vi": "134.70 m"}]'::jsonb,
  2,
  'Đáp án (3) là 129.70 m.
Công thức: $H_B = H_A + i_A + L_A \sin \alpha_A - f_B$.
Thay số: $H_B = 30.00 + 1.20 + 200.00 \times 0.5 - 1.50 = 30.00 + 1.20 + 100.00 - 1.50 = 129.70$ m.
(3) Đúng: 129.70 m.
(1) Sai: 119.70 m — thiếu 10 m so với kết quả đúng (tính sai chênh cao).
(2) Sai: 124.70 m — không đúng với công thức trên.
(4) Sai: 134.70 m — không đúng; lưu ý phải TRỪ chiều cao gương $f_B$ và CỘNG chiều cao máy $i_A$.
Từ vựng:
• 標高 (ひょうこう): Cao độ
• 高低角 (こうていかく): Góc đứng (góc cao)
• 斜距離 (しゃきょり): Khoảng cách nghiêng
• 器械高 (きかいだか): Chiều cao máy
• 測標高 (そくひょうだか): Chiều cao gương (tiêu đo)',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R7-1/q48.png'
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 48);

-- No.49
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 49, '施工管理',
  '<ruby>公<rt>こう</rt></ruby><ruby>共<rt>きょう</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>契<rt>けい</rt></ruby><ruby>約<rt>やく</rt></ruby><ruby>約<rt>やっ</rt></ruby><ruby>款<rt>かん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả liên quan đến Điều khoản hợp đồng thầu tiêu chuẩn cho công trình công cộng (公共工事標準請負契約約款), mô tả nào SAI?',
  '[{"ja": "<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>と</rt></ruby><ruby>書<rt>しょ</rt></ruby>とは，<ruby>図<rt>ず</rt></ruby><ruby>面<rt>めん</rt></ruby>，<ruby>仕<rt>し</rt></ruby><ruby>様<rt>よう</rt></ruby><ruby>書<rt>しょ</rt></ruby>，<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>説<rt>せつ</rt></ruby><ruby>明<rt>めい</rt></ruby><ruby>書<rt>しょ</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby><ruby>説<rt>せつ</rt></ruby><ruby>明<rt>めい</rt></ruby>に<ruby>対<rt>たい</rt></ruby>する<ruby>質<rt>しつ</rt></ruby><ruby>問<rt>もん</rt></ruby><ruby>回<rt>かい</rt></ruby><ruby>答<rt>とう</rt></ruby><ruby>書<rt>しょ</rt></ruby>をいう。", "vi": "Hồ sơ thiết kế (設計図書) là bản vẽ, chỉ dẫn kỹ thuật (仕様書), bản thuyết minh hiện trường và bản trả lời câu hỏi về thuyết minh hiện trường."}, {"ja": "<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>材<rt>ざい</rt></ruby><ruby>料<rt>りょう</rt></ruby>の<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby>については，<ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>と</rt></ruby><ruby>書<rt>しょ</rt></ruby>にその<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby>が<ruby>明<rt>めい</rt></ruby><ruby>示<rt>じ</rt></ruby>されていない<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は，<ruby>上<rt>じょう</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>品<rt>ひん</rt></ruby><ruby>質<rt>しつ</rt></ruby>を<ruby>有<rt>ゆう</rt></ruby>するものでなければならない。", "vi": "Về chất lượng vật liệu thi công, nếu hồ sơ thiết kế không ghi rõ chất lượng thì phải là vật liệu có chất lượng loại tốt nhất (上等)."}, {"ja": "<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>地<rt>ち</rt></ruby>その<ruby>他<rt>た</rt></ruby><ruby>設<rt>せっ</rt></ruby><ruby>計<rt>けい</rt></ruby><ruby>図<rt>と</rt></ruby><ruby>書<rt>しょ</rt></ruby>において<ruby>定<rt>さだ</rt></ruby>められた<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>な<ruby>用<rt>よう</rt></ruby><ruby>地<rt>ち</rt></ruby>を<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>とする<ruby>日<rt>ひ</rt></ruby>までに<ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>しなければならない。", "vi": "Bên đặt hàng phải đảm bảo đất dùng cho công trình và các khu đất cần thiết cho thi công đã quy định trong hồ sơ thiết kế trước ngày cần dùng cho thi công."}, {"ja": "<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>完<rt>かん</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>検<rt>けん</rt></ruby><ruby>査<rt>さ</rt></ruby>において，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>目<rt>もく</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>を<ruby>最<rt>さい</rt></ruby><ruby>小<rt>しょう</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>破<rt>は</rt></ruby><ruby>壊<rt>かい</rt></ruby>して<ruby>検<rt>けん</rt></ruby><ruby>査<rt>さ</rt></ruby>することができる。", "vi": "Khi kiểm tra hoàn thành công trình, bên đặt hàng có thể phá huỷ ở mức tối thiểu đối tượng công trình để kiểm tra."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả SAI.
(2) Sai: theo Điều 13 khoản 1 của Điều khoản hợp đồng (約款第13条), nếu hồ sơ thiết kế không ghi rõ chất lượng thì vật liệu phải có chất lượng trung bình (中等の品質), không phải chất lượng loại tốt nhất (上等).
(1) Đúng: định nghĩa 設計図書 tại Điều 1 gồm bản vẽ, chỉ dẫn kỹ thuật, bản thuyết minh hiện trường và bản trả lời câu hỏi.
(3) Đúng: nghĩa vụ đảm bảo đất thi công của bên đặt hàng (工事用地の確保, Điều 16).
(4) Đúng: khi kiểm tra hoàn thành, nếu cần thiết bên đặt hàng có thể phá huỷ ở mức tối thiểu để kiểm tra (Điều 32 khoản 2); chi phí kiểm tra・khôi phục do bên nhận thầu chịu.
Từ vựng:
• 請負契約約款 (うけおいけいやくやっかん): Điều khoản hợp đồng thầu
• 設計図書 (せっけいとしょ): Hồ sơ thiết kế
• 発注者 (はっちゅうしゃ): Bên đặt hàng (chủ đầu tư)
• 工事用地 (こうじようち): Đất dùng cho thi công
• 完成検査 (かんせいけんさ): Kiểm tra hoàn thành',
  NULL
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 49);

-- No.50
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 50, '施工管理',
  '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>は<ruby>切<rt>きり</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>法<rt>のり</rt></ruby><ruby>面<rt>めん</rt></ruby>に<ruby>設<rt>せっ</rt></ruby><ruby>置<rt>ち</rt></ruby>した<ruby>標<rt>ひょう</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>的<rt>てき</rt></ruby>なもたれ<ruby>式<rt>しき</rt></ruby><ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby>の<ruby>断<rt>だん</rt></ruby><ruby>面<rt>めん</rt></ruby><ruby>図<rt>ず</rt></ruby>を<ruby>示<rt>しめ</rt></ruby>しているが，もたれ<ruby>式<rt>しき</rt></ruby><ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby><ruby>各<rt>かく</rt></ruby><ruby>部<rt>ぶ</rt></ruby>の<ruby>名<rt>めい</rt></ruby><ruby>称<rt>しょう</rt></ruby>と<ruby>記<rt>き</rt></ruby><ruby>号<rt>ごう</rt></ruby>の<ruby>表<rt>ひょう</rt></ruby><ruby>記<rt>き</rt></ruby>として<ruby>次<rt>つぎ</rt></ruby>のうち，2つとも<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Hình dưới là mặt cắt tiêu chuẩn của tường chắn kiểu tựa (もたれ式擁壁) đặt tại mái taluy đào. Trong các cách ghi tên và ký hiệu các bộ phận của tường chắn kiểu tựa, phương án nào THÍCH HỢP cả 2?',
  '[{"ja": "<ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby><ruby>高<rt>だか</rt></ruby>　H1，つま<ruby>先<rt>さき</rt></ruby><ruby>版<rt>ばん</rt></ruby>　B2", "vi": "Chiều cao tường chắn H1, bản mũi (つま先版) B2"}, {"ja": "<ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby><ruby>高<rt>だか</rt></ruby>　H2，<ruby>底<rt>てい</rt></ruby><ruby>版<rt>ばん</rt></ruby>かかと　B1", "vi": "Chiều cao tường chắn H2, gót bản đáy (底版かかと) B1"}, {"ja": "<ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby><ruby>高<rt>だか</rt></ruby>　H1，<ruby>底<rt>てい</rt></ruby><ruby>版<rt>ばん</rt></ruby>かかと　B2", "vi": "Chiều cao tường chắn H1, gót bản đáy (底版かかと) B2"}, {"ja": "<ruby>擁<rt>よう</rt></ruby><ruby>壁<rt>へき</rt></ruby><ruby>高<rt>だか</rt></ruby>　H2，つま<ruby>先<rt>さき</rt></ruby><ruby>版<rt>ばん</rt></ruby>　B1", "vi": "Chiều cao tường chắn H2, bản mũi (つま先版) B1"}]'::jsonb,
  2,
  'Đáp án (3) là phương án đúng cả 2.
(3) Đúng: chiều cao tường chắn (擁壁高) là H1 — đo từ đáy móng (bản đáy) đến đỉnh tường, không phải từ mặt đất phía trước. Phần B2 (vòng tròn ở phía sau, phía đất đắp/地山) là gót bản đáy (底版かかと).
(1) Sai: H1 đúng, nhưng B2 là gót bản đáy (phía sau), không phải bản mũi.
(2) Sai: H2 chỉ là chiều cao lộ ra từ mặt đất phía trước đến đỉnh, không phải chiều cao tường chắn; B1 ở phía trước là bản mũi, không phải gót.
(4) Sai: B1 là bản mũi (đúng), nhưng H2 không phải chiều cao tường chắn.
Từ vựng:
• もたれ式擁壁 (もたれしきようへき): Tường chắn kiểu tựa
• 擁壁高 (ようへきだか): Chiều cao tường chắn
• つま先版 (つまさきばん): Bản mũi (phần nhô ra phía trước)
• 底版かかと (ていばんかかと): Gót bản đáy (phần nhô ra phía sau)
• 裏込め材 (うらごめざい): Vật liệu đắp sau lưng tường',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R7-1/q50.png'
from public.exams e
where e.year_label = 'R7-1'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 50);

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
