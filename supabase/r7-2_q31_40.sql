-- =====================================================================
-- Dekiru 2kyu — 令和7年度 後期 (Reiwa 7 - Kỳ sau) · R7-2 · No.31 ～ No.40
-- Nguồn: 2q-doboku-r7-koki-mondai.pdf + 2q-doboku-r7-koki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.31→2, No.32→2, No.33→4, No.34→1, No.35→3, No.36→4, No.37→1, No.38→4, No.39→2, No.40→1
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn. Không đụng đề khác.
-- INSERT: đề chỉ tạo nếu chưa có; câu chỉ thêm nếu (exam_id, question_number) chưa tồn tại.
-- Ảnh: No.36 → cần upload (extract_figures.py --exam R7-2 --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select '令和7年度 後期 (Reiwa 7 - Kỳ sau)', 'R7-2', '2kyu', '1次', 66, 130, true, 4
where not exists (select 1 from public.exams where year_label = 'R7-2');

-- No.31
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 31, '専門土木',
  'ケーソン<ruby>式<rt>しき</rt></ruby><ruby>混<rt>こん</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>堤<rt>てい</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công đê chắn sóng hỗn hợp kiểu thùng chìm (caisson), mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>据<rt>す</rt></ruby>え<ruby>付<rt>つ</rt></ruby>けたケーソンは，すぐに<ruby>中<rt>なか</rt></ruby><ruby>詰<rt>づ</rt></ruby>めを<ruby>行<rt>おこな</rt></ruby>って，ケーソンの<ruby>質<rt>しつ</rt></ruby><ruby>量<rt>りょう</rt></ruby>を<ruby>増<rt>ま</rt></ruby>し，<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>性<rt>せい</rt></ruby>を<ruby>高<rt>たか</rt></ruby>める。", "vi": "Thùng chìm sau khi đặt xong phải được lấp vật liệu chèn bên trong ngay để tăng khối lượng của thùng chìm, nâng cao tính ổn định."}, {"ja": "ケーソンの<ruby>中<rt>なか</rt></ruby><ruby>詰<rt>づめ</rt></ruby><ruby>材<rt>ざい</rt></ruby>の<ruby>投<rt>とう</rt></ruby><ruby>入<rt>にゅう</rt></ruby>には，<ruby>一<rt>いっ</rt></ruby><ruby>般<rt>ぱん</rt></ruby>に<ruby>起<rt>き</rt></ruby><ruby>重<rt>じゅう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>船<rt>せん</rt></ruby>を<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する。", "vi": "Việc đổ vật liệu chèn vào thùng chìm thông thường dùng tàu cần cẩu nổi (起重機船)."}, {"ja": "ケーソンのそれぞれの<ruby>隔<rt>かく</rt></ruby><ruby>壁<rt>へき</rt></ruby>には，えい<ruby>航<rt>こう</rt></ruby>，<ruby>浮<rt>ふ</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<ruby>沈<rt>ちん</rt></ruby><ruby>設<rt>せつ</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>うため，<ruby>水<rt>すい</rt></ruby><ruby>位<rt>い</rt></ruby>を<ruby>調<rt>ちょう</rt></ruby><ruby>整<rt>せい</rt></ruby>しやすいように<ruby>通<rt>つう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>孔<rt>こう</rt></ruby>を<ruby>設<rt>もう</rt></ruby>ける。", "vi": "Trên mỗi vách ngăn của thùng chìm phải bố trí lỗ thông nước để dễ điều chỉnh mực nước khi lai dắt, làm nổi và đánh chìm."}, {"ja": "<ruby>中<rt>なか</rt></ruby><ruby>詰<rt>づ</rt></ruby>め<ruby>後<rt>ご</rt></ruby>は，<ruby>波<rt>なみ</rt></ruby>によって<ruby>中<rt>なか</rt></ruby><ruby>詰<rt>づめ</rt></ruby><ruby>材<rt>ざい</rt></ruby>が<ruby>洗<rt>あら</rt></ruby>い<ruby>出<rt>だ</rt></ruby>されないように，ケーソンの<ruby>蓋<rt>ふた</rt></ruby>となるコンクリートを<ruby>打<rt>だ</rt></ruby><ruby>設<rt>せつ</rt></ruby>する。", "vi": "Sau khi lấp chèn, đổ bê tông làm nắp đậy thùng chìm để vật liệu chèn không bị sóng cuốn trôi ra ngoài."}]'::jsonb,
  1,
  'Đáp án (2) là mô tả KHÔNG phù hợp.
(2) Sai: vật liệu chèn (cát, đá) thường được đổ bằng tàu chở cát/đá có gàu ngoạm (ガット船) hoặc máy đào đặt trên sà lan… Tàu cần cẩu nổi (起重機船) là thiết bị dùng để cẩu lắp, đặt thùng chìm chứ không phải phương tiện thông thường để đổ vật liệu chèn.
(1) Đúng: thùng chìm vừa đặt xong rất dễ bị sóng làm xê dịch, nên phải lấp chèn ngay để tăng trọng lượng và ổn định.
(3) Đúng: vách ngăn có lỗ thông nước (通水孔) để nước trong các ngăn cân bằng, dễ điều chỉnh mực nước khi lai dắt (えい航), làm nổi và đánh chìm (沈設).
(4) Đúng: sau khi lấp chèn, đổ bê tông nắp (蓋コンクリート) để vật liệu chèn không bị sóng hút ra.
Từ vựng:
• 混成堤 (こんせいてい): Đê chắn sóng hỗn hợp
• 中詰材 (なかづめざい): Vật liệu chèn (lấp lòng)
• 起重機船 (きじゅうきせん): Tàu cần cẩu nổi
• 隔壁 (かくへき): Vách ngăn
• 沈設 (ちんせつ): Đánh chìm, đặt chìm',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 31);

-- No.32
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 32, '専門土木',
  '<ruby>鉄<rt>てつ</rt></ruby><ruby>道<rt>どう</rt></ruby>の「<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby>の<ruby>用<rt>よう</rt></ruby><ruby>語<rt>ご</rt></ruby>」と「<ruby>説<rt>せつ</rt></ruby><ruby>明<rt>めい</rt></ruby>」に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。
［<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby>の<ruby>用<rt>よう</rt></ruby><ruby>語<rt>ご</rt></ruby>］　［<ruby>説<rt>せつ</rt></ruby><ruby>明<rt>めい</rt></ruby>］',
  'Trong các tổ hợp "Thuật ngữ đường ray" và "Giải thích" của đường sắt dưới đây, tổ hợp nào KHÔNG phù hợp?
[Thuật ngữ đường ray] [Giải thích]',
  '[{"ja": "バラスト　…　マクラギと<ruby>路<rt>ろ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>間<rt>あいだ</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いられる<ruby>砂<rt>じゃ</rt></ruby><ruby>利<rt>り</rt></ruby>，<ruby>砕<rt>さい</rt></ruby><ruby>石<rt>せき</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>粒<rt>りゅう</rt></ruby><ruby>状<rt>じょう</rt></ruby><ruby>体<rt>たい</rt></ruby>のこと", "vi": "Ba-lát (バラスト) … Vật liệu dạng hạt như sỏi, đá dăm… dùng giữa tà vẹt và nền đường"}, {"ja": "カント　…　<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>部<rt>ぶ</rt></ruby>において<ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby>の<ruby>転<rt>てん</rt></ruby><ruby>倒<rt>とう</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby>のため，<ruby>曲<rt>きょく</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>内<rt>うち</rt></ruby><ruby>側<rt>がわ</rt></ruby>のレールを<ruby>高<rt>たか</rt></ruby>くすること", "vi": "Siêu cao (カント) … Nâng cao ray phía trong đường cong để chống lật tàu ở đoạn đường cong"}, {"ja": "<ruby>分<rt>ぶん</rt></ruby><ruby>岐<rt>ぎ</rt></ruby><ruby>器<rt>き</rt></ruby>　…　<ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby>が<ruby>他<rt>た</rt></ruby>の<ruby>線<rt>せん</rt></ruby><ruby>路<rt>ろ</rt></ruby>に<ruby>移<rt>うつ</rt></ruby>るための<ruby>軌<rt>き</rt></ruby><ruby>道<rt>どう</rt></ruby><ruby>装<rt>そう</rt></ruby><ruby>置<rt>ち</rt></ruby>のこと", "vi": "Ghi (bộ chuyển hướng, 分岐器) … Thiết bị đường ray để tàu chuyển sang tuyến khác"}, {"ja": "<ruby>軌<rt>き</rt></ruby><ruby>間<rt>かん</rt></ruby>　…　レールの<ruby>頭<rt>とう</rt></ruby><ruby>部<rt>ぶ</rt></ruby><ruby>間<rt>かん</rt></ruby><ruby>隔<rt>かく</rt></ruby>が<ruby>最<rt>もっと</rt></ruby>も<ruby>狭<rt>せま</rt></ruby>い<ruby>部<rt>ぶ</rt></ruby><ruby>分<rt>ぶん</rt></ruby>の<ruby>間<rt>かん</rt></ruby><ruby>隔<rt>かく</rt></ruby>のこと", "vi": "Khổ đường (軌間) … Khoảng cách tại vị trí hẹp nhất giữa phần đầu của hai ray"}]'::jsonb,
  1,
  'Đáp án (2) là tổ hợp KHÔNG phù hợp.
(2) Sai: siêu cao (カント) là nâng ray phía NGOÀI đường cong cao hơn ray phía trong, để cân bằng lực ly tâm, chống lật tàu và giảm lực ngang lên ray ngoài. Nâng ray phía trong là ngược lại.
(1) Đúng: ba-lát là lớp sỏi, đá dăm… rải giữa tà vẹt và nền đường, phân bố tải trọng và thoát nước.
(3) Đúng: ghi (分岐器) là thiết bị đường ray giúp tàu chuyển từ tuyến này sang tuyến khác.
(4) Đúng: khổ đường (軌間) là khoảng cách ngắn nhất giữa mép trong đầu hai ray (khổ tiêu chuẩn 1.435 mm, khổ hẹp 1.067 mm).
Từ vựng:
• 軌道 (きどう): Đường ray (kết cấu tầng trên đường sắt)
• 路盤 (ろばん): Nền đường
• 曲線外側 (きょくせんそとがわ): Phía ngoài đường cong
• 分岐器 (ぶんきき): Ghi, bộ chuyển hướng
• 軌間 (きかん): Khổ đường ray',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 32);

-- No.33
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 33, '専門土木',
  '<ruby>鉄<rt>てつ</rt></ruby><ruby>道<rt>どう</rt></ruby>（<ruby>在<rt>ざい</rt></ruby><ruby>来<rt>らい</rt></ruby><ruby>線<rt>せん</rt></ruby>）の<ruby>営<rt>えい</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>及<rt>およ</rt></ruby>びこれに<ruby>近<rt>きん</rt></ruby><ruby>接<rt>せつ</rt></ruby>した<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về thi công trên tuyến đường sắt (tuyến thường) đang khai thác và công trình lân cận, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "<ruby>事<rt>じ</rt></ruby><ruby>故<rt>こ</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>止<rt>し</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>制<rt>せい</rt></ruby>の<ruby>組<rt>そ</rt></ruby><ruby>織<rt>しき</rt></ruby>づくりは，まず<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>や<ruby>保<rt>ほ</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>等<rt>とう</rt></ruby>の<ruby>部<rt>ぶ</rt></ruby><ruby>門<rt>もん</rt></ruby>ごとの<ruby>責<rt>せき</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>を<ruby>決<rt>き</rt></ruby>める。", "vi": "Khi tổ chức hệ thống phòng ngừa tai nạn, trước tiên phải xác định người chịu trách nhiệm của từng bộ phận như thi công, bảo an…"}, {"ja": "<ruby>営<rt>えい</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>線<rt>せん</rt></ruby>での<ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>のため，<ruby>所<rt>しょ</rt></ruby><ruby>要<rt>よう</rt></ruby>の<ruby>防<rt>ぼう</rt></ruby><ruby>護<rt>ご</rt></ruby><ruby>柵<rt>さく</rt></ruby>を<ruby>設<rt>もう</rt></ruby>け<ruby>定<rt>てい</rt></ruby><ruby>期<rt>き</rt></ruby><ruby>的<rt>てき</rt></ruby>に<ruby>点<rt>てん</rt></ruby><ruby>検<rt>けん</rt></ruby>する。", "vi": "Để đảm bảo an toàn trên tuyến đang khai thác, phải lắp hàng rào bảo vệ cần thiết và kiểm tra định kỳ."}, {"ja": "<ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby><ruby>見<rt>み</rt></ruby><ruby>張<rt>はり</rt></ruby><ruby>員<rt>いん</rt></ruby>は，<ruby>信<rt>しん</rt></ruby><ruby>号<rt>ごう</rt></ruby><ruby>炎<rt>えん</rt></ruby><ruby>管<rt>かん</rt></ruby>・<ruby>合<rt>あい</rt></ruby><ruby>図<rt>ず</rt></ruby><ruby>灯<rt>とう</rt></ruby>・<ruby>呼笛<rt>よびこ</rt></ruby>・<ruby>時<rt>と</rt></ruby><ruby>計<rt>けい</rt></ruby>・<ruby>時<rt>じ</rt></ruby><ruby>刻<rt>こく</rt></ruby><ruby>表<rt>ひょう</rt></ruby>・<ruby>緊<rt>きん</rt></ruby><ruby>急<rt>きゅう</rt></ruby><ruby>連<rt>れん</rt></ruby><ruby>絡<rt>らく</rt></ruby><ruby>表<rt>ひょう</rt></ruby>を<ruby>携<rt>けい</rt></ruby><ruby>帯<rt>たい</rt></ruby>する。", "vi": "Người canh tàu mang theo pháo hiệu (信号炎管), đèn tín hiệu, còi, đồng hồ, bảng giờ tàu, bảng liên lạc khẩn cấp."}, {"ja": "<ruby>複<rt>ふく</rt></ruby><ruby>線<rt>せん</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>路<rt>ろ</rt></ruby><ruby>線<rt>せん</rt></ruby>で<ruby>積<rt>つみ</rt></ruby><ruby>下<rt>お</rt></ruby>ろす<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>は，<ruby>列<rt>れっ</rt></ruby><ruby>車<rt>しゃ</rt></ruby><ruby>見<rt>み</rt></ruby><ruby>張<rt>はり</rt></ruby><ruby>員<rt>いん</rt></ruby>を<ruby>配<rt>はい</rt></ruby><ruby>置<rt>ち</rt></ruby>し<ruby>車<rt>しゃ</rt></ruby><ruby>両<rt>りょう</rt></ruby><ruby>限<rt>げん</rt></ruby><ruby>界<rt>かい</rt></ruby>をおかさないようにする。", "vi": "Khi bốc dỡ vật liệu trên tuyến từ đường đôi trở lên, bố trí người canh tàu và không để lấn vào khổ giới hạn phương tiện (車両限界)."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả KHÔNG phù hợp.
(4) Sai: khi bốc dỡ vật liệu trên tuyến đường đôi trở lên, phải bố trí người canh tàu và để vật liệu không lấn vào khổ giới hạn KIẾN TRÚC (建築限界) — là không gian tối thiểu xung quanh đường ray mà công trình, vật liệu không được xâm phạm. 車両限界 là kích thước giới hạn của bản thân toa xe, không phải giới hạn dùng cho vật liệu đặt bên đường.
(1) Đúng: tổ chức phòng ngừa tai nạn bắt đầu bằng việc phân định người chịu trách nhiệm từng bộ phận (thi công, bảo an…).
(2) Đúng: lắp hàng rào bảo vệ cần thiết giữa khu thi công và tuyến đang chạy tàu, kiểm tra định kỳ.
(3) Đúng: người canh tàu (列車見張員) phải mang pháo hiệu, đèn tín hiệu, còi, đồng hồ, bảng giờ tàu, bảng liên lạc khẩn cấp.
Từ vựng:
• 営業線 (えいぎょうせん): Tuyến đang khai thác
• 列車見張員 (れっしゃみはりいん): Người canh tàu
• 建築限界 (けんちくげんかい): Khổ giới hạn kiến trúc
• 車両限界 (しゃりょうげんかい): Khổ giới hạn phương tiện (toa xe)
• 積卸し (つみおろし): Bốc dỡ',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 33);

-- No.34
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 34, '専門土木',
  'シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。',
  'Trong các mô tả về phương pháp khiên đào (shield), mô tả nào PHÙ HỢP?',
  '[{"ja": "<ruby>土<rt>ど</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>式<rt>しき</rt></ruby>シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，カッターチャンバー<ruby>内<rt>ない</rt></ruby>に<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>を<ruby>充<rt>じゅう</rt></ruby><ruby>満<rt>まん</rt></ruby>させ，<ruby>切<rt>きり</rt></ruby><ruby>羽<rt>は</rt></ruby>の<ruby>土<rt>ど</rt></ruby><ruby>圧<rt>あつ</rt></ruby>と<ruby>平<rt>へい</rt></ruby><ruby>衡<rt>こう</rt></ruby>を<ruby>保<rt>たも</rt></ruby>つ<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp khiên đào cân bằng áp lực đất là phương pháp lấp đầy đất đào vào buồng cắt (cutter chamber) để giữ cân bằng với áp lực đất của gương đào."}, {"ja": "<ruby>土<rt>ど</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>式<rt>しき</rt></ruby>シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>と<ruby>泥<rt>でい</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>圧<rt>あつ</rt></ruby><ruby>式<rt>しき</rt></ruby>シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>の<ruby>違<rt>ちが</rt></ruby>いは，<ruby>泥<rt>でい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>処<rt>しょ</rt></ruby><ruby>理<rt>り</rt></ruby>プラントの<ruby>有<rt>う</rt></ruby><ruby>無<rt>む</rt></ruby>である。", "vi": "Sự khác nhau giữa khiên đào cân bằng áp lực đất và khiên đào áp lực bùn đất là có hay không có trạm xử lý bùn."}, {"ja": "<ruby>泥<rt>でい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>式<rt>しき</rt></ruby>シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>隔<rt>かく</rt></ruby><ruby>壁<rt>へき</rt></ruby>に<ruby>泥<rt>でい</rt></ruby><ruby>水<rt>すい</rt></ruby>を<ruby>循<rt>じゅん</rt></ruby><ruby>環<rt>かん</rt></ruby>させ<ruby>切<rt>きり</rt></ruby><ruby>羽<rt>は</rt></ruby>の<ruby>安<rt>あん</rt></ruby><ruby>定<rt>てい</rt></ruby>を<ruby>保<rt>たも</rt></ruby>ち，<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>土<rt>ど</rt></ruby><ruby>砂<rt>しゃ</rt></ruby>を<ruby>坑<rt>こう</rt></ruby><ruby>外<rt>がい</rt></ruby>までコンベヤ<ruby>輸<rt>ゆ</rt></ruby><ruby>送<rt>そう</rt></ruby>する<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>である。", "vi": "Phương pháp khiên đào dùng bùn là phương pháp tuần hoàn bùn ở vách ngăn để giữ ổn định gương đào, và vận chuyển đất đào ra ngoài hầm bằng băng tải."}, {"ja": "<ruby>泥<rt>でい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>式<rt>しき</rt></ruby>シールド<ruby>工<rt>こう</rt></ruby><ruby>法<rt>ほう</rt></ruby>は，<ruby>大<rt>おお</rt></ruby>きい<ruby>粒<rt>りゅう</rt></ruby><ruby>径<rt>けい</rt></ruby>の<ruby>礫<rt>れき</rt></ruby>の<ruby>搬<rt>はん</rt></ruby><ruby>出<rt>しゅつ</rt></ruby>に<ruby>適<rt>てき</rt></ruby>している。", "vi": "Phương pháp khiên đào dùng bùn thích hợp cho việc vận chuyển sỏi cuội có đường kính hạt lớn."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả phù hợp.
(1) Đúng: khiên đào cân bằng áp lực đất (土圧式) lấp đầy đất đào vào buồng cắt và vít tải, dùng áp lực của chính khối đất đó cân bằng với áp lực đất (và nước) ở gương đào.
(2) Sai: điểm khác giữa 土圧式 và 泥土圧式 là có trộn thêm vật liệu phụ gia (bùn sét, chất tạo bọt…) vào đất đào để tạo tính dẻo, chống thấm hay không. Cả hai đều không cần trạm xử lý bùn; trạm xử lý bùn là đặc trưng của khiên đào dùng bùn (泥水式).
(3) Sai: khiên đào dùng bùn vận chuyển đất đào ra ngoài hầm bằng đường ống dưới dạng bùn lỏng (流体輸送), không dùng băng tải.
(4) Sai: vì vận chuyển bằng đường ống, sỏi cuội lớn dễ gây tắc ống nên phải nghiền nhỏ trước; khiên đào dùng bùn không thích hợp cho đá cuội có đường kính lớn.
Từ vựng:
• 切羽 (きりは): Gương đào
• 土圧式 (どあつしき): Kiểu cân bằng áp lực đất
• 泥水式 (でいすいしき): Kiểu dùng bùn (vữa sét)
• 流体輸送 (りゅうたいゆそう): Vận chuyển bằng dòng chảy (đường ống)
• 礫 (れき): Sỏi cuội',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 34);

-- No.35
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 35, '専門土木',
  '<ruby>上<rt>じょう</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>道<rt>どう</rt></ruby>に<ruby>用<rt>もち</rt></ruby>いる<ruby>配<rt>はい</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>管<rt>かん</rt></ruby>と<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>の<ruby>特<rt>とく</rt></ruby><ruby>徴<rt>ちょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。',
  'Trong các mô tả về đặc điểm của ống phân phối nước và mối nối dùng cho cấp nước, mô tả nào KHÔNG phù hợp?',
  '[{"ja": "ポリエチレン<ruby>管<rt>かん</rt></ruby>は，<ruby>融<rt>ゆう</rt></ruby><ruby>着<rt>ちゃく</rt></ruby><ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>による<ruby>一<rt>いっ</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>化<rt>か</rt></ruby>と<ruby>管<rt>かん</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>柔<rt>じゅう</rt></ruby><ruby>軟<rt>なん</rt></ruby><ruby>性<rt>せい</rt></ruby>により<ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby><ruby>変<rt>へん</rt></ruby><ruby>動<rt>どう</rt></ruby>に<ruby>追<rt>つい</rt></ruby><ruby>従<rt>じゅう</rt></ruby>できる。", "vi": "Ống polyethylene nhờ được liên kết liền khối bằng mối nối hàn nhiệt và tính mềm dẻo của thân ống nên có thể chịu được biến dạng của nền đất."}, {"ja": "ダクタイル<ruby>鋳<rt>ちゅう</rt></ruby><ruby>鉄<rt>てつ</rt></ruby><ruby>管<rt>かん</rt></ruby>は，<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>によって，<ruby>異<rt>い</rt></ruby><ruby>形<rt>けい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>防<rt>ぼう</rt></ruby><ruby>護<rt>ご</rt></ruby>が<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>である。", "vi": "Ống gang dẻo, tuỳ theo loại mối nối, cần có biện pháp bảo vệ (neo giữ) ống đặc biệt (異形管防護)."}, {"ja": "<ruby>鋼<rt>こう</rt></ruby><ruby>管<rt>かん</rt></ruby>は，<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>の<ruby>溶<rt>よう</rt></ruby><ruby>接<rt>せつ</rt></ruby>に<ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>がかかるが，<ruby>天<rt>てん</rt></ruby><ruby>候<rt>こう</rt></ruby>に<ruby>注<rt>ちゅう</rt></ruby><ruby>意<rt>い</rt></ruby>することなく<ruby>溶<rt>よう</rt></ruby><ruby>接<rt>せつ</rt></ruby>できる。", "vi": "Ống thép tuy hàn mối nối mất thời gian nhưng có thể hàn mà không cần chú ý đến thời tiết."}, {"ja": "<ruby>硬<rt>こう</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>塩<rt>えん</rt></ruby><ruby>化<rt>か</rt></ruby>ビニル<ruby>管<rt>かん</rt></ruby>は，<ruby>接<rt>せっ</rt></ruby><ruby>着<rt>ちゃく</rt></ruby>した<ruby>継<rt>つぎ</rt></ruby><ruby>手<rt>て</rt></ruby>の<ruby>強<rt>きょう</rt></ruby><ruby>度<rt>ど</rt></ruby>や<ruby>水<rt>すい</rt></ruby><ruby>密<rt>みつ</rt></ruby><ruby>性<rt>せい</rt></ruby>に<ruby>注<rt>ちゅう</rt></ruby><ruby>意<rt>い</rt></ruby>が<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>である。", "vi": "Ống PVC cứng cần chú ý đến cường độ và độ kín nước của mối nối dán keo."}]'::jsonb,
  2,
  'Đáp án (3) là mô tả KHÔNG phù hợp.
(3) Sai: mối nối hàn của ống thép mất thời gian thi công VÀ chịu ảnh hưởng của thời tiết (mưa, gió, nhiệt độ thấp, độ ẩm cao làm giảm chất lượng mối hàn), nên phải che chắn, quản lý thời tiết khi hàn.
(1) Đúng: ống polyethylene nối bằng hàn nhiệt (融着継手) thành một khối liền, thân ống mềm → theo được chuyển vị của nền khi động đất.
(2) Đúng: ống gang dẻo với mối nối không chống tuột cần bê tông neo (異形管防護) tại các ống đặc biệt (cút, tê, côn) để chống lực đẩy của áp lực nước; mối nối chống tuột thì có thể không cần.
(4) Đúng: ống PVC cứng nối bằng keo (TS継手) cần chú ý cường độ, độ kín nước của mối nối (bôi keo đúng, chờ đủ thời gian).
Từ vựng:
• 配水管 (はいすいかん): Ống phân phối nước
• 融着継手 (ゆうちゃくつぎて): Mối nối hàn nhiệt (nóng chảy)
• ダクタイル鋳鉄管 (ダクタイルちゅうてつかん): Ống gang dẻo
• 異形管防護 (いけいかんぼうご): Bảo vệ (neo giữ) ống đặc biệt
• 水密性 (すいみつせい): Độ kín nước',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 35);

-- No.36
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 36, '専門土木',
  '<ruby>下<rt>げ</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>道<rt>どう</rt></ruby>の<ruby>剛<rt>ごう</rt></ruby><ruby>性<rt>せい</rt></ruby><ruby>管<rt>かん</rt></ruby><ruby>渠<rt>きょ</rt></ruby>を<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>する<ruby>際<rt>さい</rt></ruby>の<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の「<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>土<rt>ど</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>分<rt>ぶん</rt></ruby>」と「<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>」の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>なもの</strong>はどれか。
［<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby><ruby>地<rt>じ</rt></ruby><ruby>盤<rt>ばん</rt></ruby>の<ruby>土<rt>ど</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>分<rt>ぶん</rt></ruby>］
イ　<ruby>硬<rt>こう</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>土<rt>ど</rt></ruby>（<ruby>硬<rt>こう</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>粘<rt>ねん</rt></ruby><ruby>土<rt>ど</rt></ruby>，<ruby>礫<rt>れき</rt></ruby><ruby>混<rt>ま</rt></ruby>じり<ruby>土<rt>ど</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>礫<rt>れき</rt></ruby><ruby>混<rt>ま</rt></ruby>じり<ruby>砂<rt>すな</rt></ruby>）
ロ　<ruby>極<rt>ごく</rt></ruby><ruby>軟<rt>なん</rt></ruby><ruby>弱<rt>じゃく</rt></ruby><ruby>土<rt>ど</rt></ruby>（<ruby>非<rt>ひ</rt></ruby><ruby>常<rt>じょう</rt></ruby>に<ruby>緩<rt>ゆる</rt></ruby>いシルト<ruby>及<rt>およ</rt></ruby>び<ruby>有<rt>ゆう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>質<rt>しつ</rt></ruby><ruby>土<rt>ど</rt></ruby>）
［<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>の<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>］',
  'Khi thi công cống cứng (剛性管渠) của hệ thống thoát nước thải, tổ hợp "phân loại đất nền móng" và "loại móng" trong hình dưới, tổ hợp nào PHÙ HỢP?
[Phân loại đất nền móng]
(イ) Đất cứng (sét cứng, đất lẫn sỏi và cát lẫn sỏi)
(ロ) Đất cực yếu (bùn bụi rất rời và đất hữu cơ)
[Loại móng] (hình dưới: móng cát, móng gỗ kiểu thang, móng bê tông cốt thép)',
  '[{"ja": "イ：<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>コンクリート<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>　ロ：<ruby>砂<rt>すな</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>", "vi": "(イ) Móng bê tông cốt thép　(ロ) Móng cát"}, {"ja": "イ：はしご<ruby>胴<rt>どう</rt></ruby><ruby>木<rt>ぎ</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>　ロ：<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>コンクリート<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>", "vi": "(イ) Móng gỗ kiểu thang (はしご胴木基礎)　(ロ) Móng bê tông cốt thép"}, {"ja": "イ：はしご<ruby>胴<rt>どう</rt></ruby><ruby>木<rt>ぎ</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>　ロ：<ruby>砂<rt>すな</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>", "vi": "(イ) Móng gỗ kiểu thang (はしご胴木基礎)　(ロ) Móng cát"}, {"ja": "イ：<ruby>砂<rt>すな</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>　ロ：<ruby>鉄<rt>てっ</rt></ruby><ruby>筋<rt>きん</rt></ruby>コンクリート<ruby>基<rt>き</rt></ruby><ruby>礎<rt>そ</rt></ruby>", "vi": "(イ) Móng cát　(ロ) Móng bê tông cốt thép"}]'::jsonb,
  3,
  'Đáp án (4) là tổ hợp phù hợp.
(イ) Đất cứng (硬質土): nền đủ khả năng chịu lực nên chỉ cần móng cát (砂基礎) hoặc đá dăm để ống tựa đều.
(ロ) Đất cực yếu (極軟弱土: bùn bụi rất rời, đất hữu cơ): nền rất kém, cần móng chắc chắn như móng bê tông cốt thép (鉄筋コンクリート基礎), hoặc móng cọc.
Móng gỗ kiểu thang (はしご胴木基礎) dùng cho nền yếu (軟弱土) hoặc nơi dễ lún lệch, không phải cho đất cứng.
→ (1), (2), (3) có ít nhất một vế sai.
Từ vựng:
• 剛性管渠 (ごうせいかんきょ): Cống cứng (ống BTCT, ống sành…)
• 硬質土 (こうしつど): Đất cứng
• 極軟弱土 (ごくなんじゃくど): Đất cực yếu
• 砂基礎 (すなきそ): Móng cát
• はしご胴木基礎 (はしごどうぎきそ): Móng gỗ kiểu thang',
  'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R7-2/q36.png'
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 36);

-- No.37
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 37, '法規',
  '<ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả về tiền lương, mô tả nào SAI theo Luật Tiêu chuẩn Lao động?',
  '[{"ja": "<ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby>とは，<ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby>，<ruby>給<rt>きゅう</rt></ruby><ruby>料<rt>りょう</rt></ruby><ruby>等<rt>とう</rt></ruby>，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby>の<ruby>対<rt>たい</rt></ruby><ruby>償<rt>しょう</rt></ruby>として<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に<ruby>支<rt>し</rt></ruby><ruby>払<rt>はら</rt></ruby>うものをいい，<ruby>賞<rt>しょう</rt></ruby><ruby>与<rt>よ</rt></ruby>はこれに<ruby>含<rt>ふく</rt></ruby>まれない。", "vi": "Tiền lương là khoản mà người sử dụng lao động trả cho người lao động như tiền công, lương… để đền bù cho lao động; tiền thưởng không nằm trong đó."}, {"ja": "<ruby>出<rt>で</rt></ruby><ruby>来<rt>き</rt></ruby><ruby>高<rt>だか</rt></ruby><ruby>払<rt>ばらい</rt></ruby><ruby>制<rt>せい</rt></ruby>その<ruby>他<rt>た</rt></ruby>の<ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>制<rt>せい</rt></ruby>で<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby>する<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>については，<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>時<rt>じ</rt></ruby><ruby>間<rt>かん</rt></ruby>に<ruby>応<rt>おう</rt></ruby>じ<ruby>一<rt>いっ</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>額<rt>がく</rt></ruby>の<ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby>の<ruby>保<rt>ほ</rt></ruby><ruby>障<rt>しょう</rt></ruby>をしなければならない。", "vi": "Đối với người lao động làm theo chế độ trả lương theo sản phẩm hoặc chế độ khoán khác, người sử dụng lao động phải bảo đảm một mức lương nhất định tương ứng với thời gian lao động."}, {"ja": "<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>女<rt>じょ</rt></ruby><ruby>性<rt>せい</rt></ruby>であることを<ruby>理<rt>り</rt></ruby><ruby>由<rt>ゆう</rt></ruby>として，<ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby>について，<ruby>男<rt>だん</rt></ruby><ruby>性<rt>せい</rt></ruby>と<ruby>差<rt>さ</rt></ruby><ruby>別<rt>べつ</rt></ruby><ruby>的<rt>てき</rt></ruby><ruby>取<rt>とり</rt></ruby><ruby>扱<rt>あつか</rt></ruby>いをしてはならない。", "vi": "Người sử dụng lao động không được đối xử phân biệt về tiền lương với nam giới vì lý do người lao động là nữ."}, {"ja": "<ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby>は，<ruby>毎<rt>まい</rt></ruby><ruby>月<rt>つき</rt></ruby><ruby>一<rt>いっ</rt></ruby><ruby>回<rt>かい</rt></ruby><ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>一<rt>いっ</rt></ruby><ruby>定<rt>てい</rt></ruby>の<ruby>期<rt>き</rt></ruby><ruby>日<rt>じつ</rt></ruby>を<ruby>定<rt>さだ</rt></ruby>めて，<ruby>通<rt>つう</rt></ruby><ruby>貨<rt>か</rt></ruby>で<ruby>直<rt>ちょく</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>に，その<ruby>全<rt>ぜん</rt></ruby><ruby>額<rt>がく</rt></ruby>を<ruby>支<rt>し</rt></ruby><ruby>払<rt>はら</rt></ruby>うことを<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>とする。", "vi": "Về nguyên tắc, tiền lương phải được trả mỗi tháng ít nhất một lần vào ngày cố định, bằng tiền tệ, trực tiếp cho người lao động và trả đủ toàn bộ."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả SAI.
(1) Sai: Điều 11 Luật Tiêu chuẩn Lao động định nghĩa tiền lương là 「賃金、給料、手当、賞与その他名称の如何を問わず」 — bất kể tên gọi là tiền công, lương, phụ cấp, TIỀN THƯỞNG… miễn là khoản người sử dụng lao động trả cho người lao động để đền bù cho lao động. Vậy tiền thưởng (賞与) có nằm trong tiền lương.
(2) Đúng: Điều 27 — với lao động trả theo sản phẩm, khoán, người sử dụng lao động phải bảo đảm một mức lương nhất định tương ứng thời gian làm việc.
(3) Đúng: Điều 4 — nguyên tắc trả lương bình đẳng nam nữ, cấm phân biệt về tiền lương vì lý do là nữ.
(4) Đúng: Điều 24 — 5 nguyên tắc trả lương: bằng tiền tệ, trực tiếp, trả đủ, mỗi tháng ít nhất 1 lần, vào ngày cố định.
Từ vựng:
• 賃金 (ちんぎん): Tiền lương
• 賞与 (しょうよ): Tiền thưởng
• 対償 (たいしょう): Khoản đền bù (đối giá)
• 出来高払制 (できだかばらいせい): Chế độ trả lương theo sản phẩm
• 差別的取扱い (さべつてきとりあつかい): Đối xử phân biệt',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 37);

-- No.38
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 38, '法規',
  '<ruby>災<rt>さい</rt></ruby><ruby>害<rt>がい</rt></ruby><ruby>補<rt>ほ</rt></ruby><ruby>償<rt>しょう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>基<rt>き</rt></ruby><ruby>準<rt>じゅん</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  'Trong các mô tả về bồi thường tai nạn lao động, mô tả nào ĐÚNG theo Luật Tiêu chuẩn Lao động?',
  '[{"ja": "<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>疾<rt>しっ</rt></ruby><ruby>病<rt>ぺい</rt></ruby>による<ruby>療<rt>りょう</rt></ruby><ruby>養<rt>よう</rt></ruby>のため，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby>することができないために<ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby>を<ruby>受<rt>う</rt></ruby>けない<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>賃<rt>ちん</rt></ruby><ruby>金<rt>ぎん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>額<rt>がく</rt></ruby>を<ruby>補<rt>ほ</rt></ruby><ruby>償<rt>しょう</rt></ruby>しなければならない。", "vi": "Khi người lao động không thể làm việc do phải điều trị bệnh nghề nghiệp và vì thế không nhận được lương, người sử dụng lao động phải bồi thường toàn bộ tiền lương của người lao động."}, {"ja": "<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>負<rt>ふ</rt></ruby><ruby>傷<rt>しょう</rt></ruby>した<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>，<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>な<ruby>療<rt>りょう</rt></ruby><ruby>養<rt>よう</rt></ruby><ruby>費<rt>ひ</rt></ruby><ruby>用<rt>よう</rt></ruby>の<ruby>一<rt>いち</rt></ruby><ruby>部<rt>ぶ</rt></ruby>を<ruby>補<rt>ほ</rt></ruby><ruby>助<rt>じょ</rt></ruby>しなければならない。", "vi": "Khi người lao động bị thương do công việc, người sử dụng lao động phải hỗ trợ một phần chi phí điều trị cần thiết."}, {"ja": "<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>負<rt>ふ</rt></ruby><ruby>傷<rt>しょう</rt></ruby>し<ruby>治<rt>なお</rt></ruby>った<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>に，その<ruby>身体<rt>しんたい</rt></ruby>に<ruby>障<rt>しょう</rt></ruby><ruby>害<rt>がい</rt></ruby>が<ruby>残<rt>のこ</rt></ruby>ったときは，<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，その<ruby>障<rt>しょう</rt></ruby><ruby>害<rt>がい</rt></ruby>が<ruby>重<rt>じゅう</rt></ruby><ruby>度<rt>ど</rt></ruby>な<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>に<ruby>限<rt>かぎ</rt></ruby>って，<ruby>障<rt>しょう</rt></ruby><ruby>害<rt>がい</rt></ruby><ruby>補<rt>ほ</rt></ruby><ruby>償<rt>しょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Khi người lao động bị thương do công việc, sau khi lành nhưng cơ thể còn để lại thương tật, người sử dụng lao động chỉ phải bồi thường thương tật trong trường hợp thương tật nặng."}, {"ja": "<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>が<ruby>業<rt>ぎょう</rt></ruby><ruby>務<rt>む</rt></ruby><ruby>上<rt>じょう</rt></ruby><ruby>死<rt>し</rt></ruby><ruby>亡<rt>ぼう</rt></ruby>した<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>において，<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>遺<rt>い</rt></ruby><ruby>族<rt>ぞく</rt></ruby>に<ruby>対<rt>たい</rt></ruby>して，<ruby>遺<rt>い</rt></ruby><ruby>族<rt>ぞく</rt></ruby><ruby>補<rt>ほ</rt></ruby><ruby>償<rt>しょう</rt></ruby>を<ruby>行<rt>おこな</rt></ruby>わなければならない。", "vi": "Khi người lao động tử vong do công việc, người sử dụng lao động phải bồi thường cho thân nhân (遺族補償)."}]'::jsonb,
  3,
  'Đáp án (4) là mô tả ĐÚNG.
(4) Đúng: Điều 79 Luật Tiêu chuẩn Lao động — khi người lao động chết do công việc, người sử dụng lao động phải bồi thường cho thân nhân (遺族補償) bằng 1.000 ngày lương bình quân.
(1) Sai: Điều 76 — bồi thường nghỉ việc (休業補償) bằng 60/100 (60%) lương bình quân, không phải toàn bộ tiền lương.
(2) Sai: Điều 75 — người sử dụng lao động phải tự thực hiện việc điều trị cần thiết hoặc chịu TOÀN BỘ chi phí điều trị cần thiết (療養補償), không phải chỉ hỗ trợ một phần.
(3) Sai: Điều 77 — khi còn thương tật sau khi lành, phải bồi thường thương tật (障害補償) theo mức độ thương tật (theo bảng cấp độ), không chỉ giới hạn ở thương tật nặng.
Từ vựng:
• 災害補償 (さいがいほしょう): Bồi thường tai nạn lao động
• 療養補償 (りょうようほしょう): Bồi thường điều trị
• 休業補償 (きゅうぎょうほしょう): Bồi thường nghỉ việc
• 障害補償 (しょうがいほしょう): Bồi thường thương tật
• 遺族補償 (いぞくほしょう): Bồi thường cho thân nhân',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 38);

-- No.39
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 39, '法規',
  '<ruby>労<rt>ろう</rt></ruby><ruby>働<rt>どう</rt></ruby><ruby>安<rt>あん</rt></ruby><ruby>全<rt>ぜん</rt></ruby><ruby>衛<rt>えい</rt></ruby><ruby>生<rt>せい</rt></ruby><ruby>法<rt>ほう</rt></ruby><ruby>上<rt>じょう</rt></ruby>，<strong><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>者<rt>しゃ</rt></ruby>の<ruby>選<rt>せん</rt></ruby><ruby>任<rt>にん</rt></ruby>を<ruby>必<rt>ひつ</rt></ruby><ruby>要<rt>よう</rt></ruby>としない<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby></strong>は，<ruby>次<rt>つぎ</rt></ruby>のうちどれか。',
  'Theo Luật An toàn Vệ sinh Lao động, công việc nào dưới đây KHÔNG cần tuyển chọn người chỉ huy tác nghiệp (作業主任者)?',
  '[{"ja": "<ruby>型<rt>かた</rt></ruby><ruby>枠<rt>わく</rt></ruby><ruby>支<rt>し</rt></ruby><ruby>保<rt>ほ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>立<rt>た</rt></ruby>て<ruby>又<rt>また</rt></ruby>は<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc lắp dựng hoặc tháo dỡ hệ đà giáo chống cốp pha"}, {"ja": "<ruby>道<rt>どう</rt></ruby><ruby>路<rt>ろ</rt></ruby>のコンクリート<ruby>舗<rt>ほ</rt></ruby><ruby>装<rt>そう</rt></ruby>の<ruby>養<rt>よう</rt></ruby><ruby>生<rt>じょう</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc bảo dưỡng mặt đường bê tông"}, {"ja": "<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby><ruby>面<rt>めん</rt></ruby>の<ruby>高<rt>たか</rt></ruby>さが 2 m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>となる<ruby>地<rt>じ</rt></ruby><ruby>山<rt>やま</rt></ruby>の<ruby>掘<rt>くっ</rt></ruby><ruby>削<rt>さく</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc đào đất tự nhiên có chiều cao mặt đào từ 2 m trở lên"}, {"ja": "<ruby>高<rt>たか</rt></ruby>さが 5 m <ruby>以<rt>い</rt></ruby><ruby>上<rt>じょう</rt></ruby>のコンクリート<ruby>造<rt>ぞう</rt></ruby>の<ruby>工<rt>こう</rt></ruby><ruby>作<rt>さく</rt></ruby><ruby>物<rt>ぶつ</rt></ruby>の<ruby>解<rt>かい</rt></ruby><ruby>体<rt>たい</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>破<rt>は</rt></ruby><ruby>壊<rt>かい</rt></ruby>の<ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>", "vi": "Công việc phá dỡ hoặc phá huỷ công trình bê tông có chiều cao từ 5 m trở lên"}]'::jsonb,
  1,
  'Đáp án (2) là công việc KHÔNG cần người chỉ huy tác nghiệp.
(2) Không cần: bảo dưỡng mặt đường bê tông không nằm trong danh mục công việc phải bố trí 作業主任者 (Điều 14 Luật ATVSLĐ, Điều 6 Lệnh thi hành).
(1) Cần: lắp dựng・tháo dỡ đà giáo chống cốp pha (Điều 6 khoản 14 Lệnh thi hành) → 型枠支保工の組立て等作業主任者.
(3) Cần: đào đất tự nhiên có chiều cao mặt đào từ 2 m trở lên (Điều 6 khoản 9) → 地山の掘削作業主任者.
(4) Cần: phá dỡ công trình bê tông cao từ 5 m trở lên (Điều 6 khoản 15-5) → コンクリート造の工作物の解体等作業主任者.
Người chỉ huy tác nghiệp được tuyển chọn từ người có chứng chỉ hoặc đã hoàn thành khoá đào tạo kỹ năng (技能講習).
Từ vựng:
• 作業主任者 (さぎょうしゅにんしゃ): Người chỉ huy tác nghiệp
• 選任 (せんにん): Tuyển chọn, bổ nhiệm
• 型枠支保工 (かたわくしほこう): Hệ đà giáo chống cốp pha
• 地山 (じやま): Đất tự nhiên (nguyên thổ)
• 養生 (ようじょう): Bảo dưỡng',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 39);

-- No.40
insert into public.questions
  (exam_id, question_number, category, question_ja, question_vi, options, correct_answer, explanation_vi, image_url)
select e.id, 40, '法規',
  '<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>法<rt>ほう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>次<rt>つぎ</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>述<rt>じゅつ</rt></ruby>のうち，<strong><ruby>誤<rt>あやま</rt></ruby>っているもの</strong>はどれか。',
  'Trong các mô tả về Luật Ngành Xây dựng, mô tả nào SAI?',
  '[{"ja": "<ruby>発<rt>はっ</rt></ruby><ruby>注<rt>ちゅう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>から<ruby>直<rt>ちょく</rt></ruby><ruby>接<rt>せつ</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>を<ruby>請<rt>う</rt></ruby>け<ruby>負<rt>お</rt></ruby>った<ruby>特<rt>とく</rt></ruby><ruby>定<rt>てい</rt></ruby><ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>下<rt>した</rt></ruby><ruby>請<rt>うけ</rt></ruby><ruby>負<rt>おい</rt></ruby><ruby>代<rt>だい</rt></ruby><ruby>金<rt>きん</rt></ruby>の<ruby>額<rt>がく</rt></ruby>にかかわらず，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby>の<ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>上<rt>じょう</rt></ruby>の<ruby>管<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby>をつかさどる<ruby>監<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby>を<ruby>置<rt>お</rt></ruby>かなければならない。", "vi": "Nhà thầu xây dựng đặc định nhận thầu trực tiếp công trình xây dựng từ chủ đầu tư, bất kể giá trị hợp đồng thầu phụ, đều phải bố trí kỹ sư giám sát (監理技術者) phụ trách quản lý kỹ thuật thi công công trình."}, {"ja": "<ruby>公<rt>こう</rt></ruby><ruby>共<rt>きょう</rt></ruby><ruby>性<rt>せい</rt></ruby>のある<ruby>施<rt>し</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>等<rt>とう</rt></ruby>に<ruby>関<rt>かん</rt></ruby>する<ruby>重<rt>じゅう</rt></ruby><ruby>要<rt>よう</rt></ruby>な<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>で<ruby>政<rt>せい</rt></ruby><ruby>令<rt>れい</rt></ruby>で<ruby>定<rt>さだ</rt></ruby>めるものについては，<ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby><ruby>現<rt>げん</rt></ruby><ruby>場<rt>ば</rt></ruby>ごとに<ruby>専<rt>せん</rt></ruby><ruby>任<rt>にん</rt></ruby>の<ruby>主<rt>しゅ</rt></ruby><ruby>任<rt>にん</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby><ruby>又<rt>また</rt></ruby>は<ruby>監<rt>かん</rt></ruby><ruby>理<rt>り</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby><ruby>者<rt>しゃ</rt></ruby>を<ruby>置<rt>お</rt></ruby>かなければならない。", "vi": "Đối với công trình xây dựng quan trọng liên quan đến công trình có tính công cộng… do Lệnh thi hành quy định, phải bố trí kỹ sư chủ nhiệm hoặc kỹ sư giám sát chuyên trách tại từng công trường."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，その<ruby>請<rt>う</rt></ruby>け<ruby>負<rt>お</rt></ruby>った<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>を，いかなる<ruby>方<rt>ほう</rt></ruby><ruby>法<rt>ほう</rt></ruby>をもってするかを<ruby>問<rt>と</rt></ruby>わず，<ruby>原<rt>げん</rt></ruby><ruby>則<rt>そく</rt></ruby>として<ruby>一<rt>いっ</rt></ruby><ruby>括<rt>かつ</rt></ruby>して<ruby>他<rt>た</rt></ruby><ruby>人<rt>にん</rt></ruby>に<ruby>請<rt>う</rt></ruby>け<ruby>負<rt>お</rt></ruby>わせてはならない。", "vi": "Về nguyên tắc, nhà thầu xây dựng không được giao khoán lại toàn bộ (một lần) công trình mình đã nhận thầu cho người khác, bất kể bằng phương thức nào."}, {"ja": "<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby><ruby>者<rt>しゃ</rt></ruby>は，<ruby>建<rt>けん</rt></ruby><ruby>設<rt>せつ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>事<rt>じ</rt></ruby>の<ruby>担<rt>にな</rt></ruby>い<ruby>手<rt>て</rt></ruby>の<ruby>育<rt>いく</rt></ruby><ruby>成<rt>せい</rt></ruby><ruby>及<rt>およ</rt></ruby>び<ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>その<ruby>他<rt>た</rt></ruby>の<ruby>施<rt>せ</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>技<rt>ぎ</rt></ruby><ruby>術<rt>じゅつ</rt></ruby>の<ruby>確<rt>かく</rt></ruby><ruby>保<rt>ほ</rt></ruby>に<ruby>努<rt>つと</rt></ruby>めなければならない。", "vi": "Nhà thầu xây dựng phải nỗ lực đào tạo, bảo đảm lực lượng kế cận của ngành xây dựng và bảo đảm kỹ thuật thi công khác."}]'::jsonb,
  0,
  'Đáp án (1) là mô tả SAI.
(1) Sai: theo Điều 26 khoản 2 Luật Ngành Xây dựng, nhà thầu đặc định nhận thầu trực tiếp từ chủ đầu tư chỉ phải bố trí kỹ sư giám sát (監理技術者) khi tổng giá trị hợp đồng thầu phụ từ mức do Lệnh thi hành quy định trở lên (hiện nay 5.000 万円, công trình xây dựng nhà tổng hợp 8.000 万円 — từ 2/2025). Dưới mức đó chỉ cần kỹ sư chủ nhiệm (主任技術者). "Bất kể giá trị hợp đồng thầu phụ" là sai.
(2) Đúng: Điều 26 khoản 3 — công trình quan trọng có tính công cộng với giá trị hợp đồng từ mức quy định trở lên (4.500 万円, xây dựng nhà tổng hợp 9.000 万円) phải bố trí kỹ sư chủ nhiệm/giám sát chuyên trách (専任) tại từng công trường.
(3) Đúng: Điều 22 — cấm giao khoán lại toàn bộ (一括下請負) bằng bất kỳ phương thức nào (ngoại lệ: có văn bản đồng ý trước của chủ đầu tư, trừ công trình nhà ở chung cư và công trình công cộng).
(4) Đúng: Điều 25-27 khoản 1 — nhà thầu phải nỗ lực đào tạo, bảo đảm lực lượng kế cận (担い手) và bảo đảm kỹ thuật thi công.
Từ vựng:
• 特定建設業者 (とくていけんせつぎょうしゃ): Nhà thầu xây dựng đặc định
• 監理技術者 (かんりぎじゅつしゃ): Kỹ sư giám sát (quản lý kỹ thuật)
• 下請代金 (したうけだいきん): Giá trị hợp đồng thầu phụ
• 一括下請負 (いっかつしたうけおい): Giao khoán lại toàn bộ
• 担い手 (にないて): Lực lượng kế cận, người gánh vác',
  NULL
from public.exams e
where e.year_label = 'R7-2'
  and not exists (select 1 from public.questions q where q.exam_id = e.id and q.question_number = 40);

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
