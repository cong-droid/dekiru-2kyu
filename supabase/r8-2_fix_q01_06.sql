-- =====================================================================
-- Dekiru 2kyu — 令和8年度 後期 (Reiwa 8 - Kỳ sau) · R8-2 · No.1 ～ No.6
-- Nguồn: 2q-doboku-r8-koki-mondai.pdf + 2q-doboku-r8-koki-seitou.pdf
-- 正答肢 (種別：土木, đánh số từ 1): No.1→1, No.2→3, No.3→4, No.4→2, No.5→2, No.6→4
-- correct_answer trong DB đánh số từ 0.
-- Chạy trong Supabase Dashboard → SQL Editor. Chạy lại nhiều lần vẫn an toàn. Không đụng đề khác.
-- UPDATE: ghi đè các câu đã có của đề (giữ nguyên id → tiến độ người dùng vẫn gắn đúng câu).
-- Ảnh: No.1, No.2, No.3, No.4, No.5 → cần upload (extract_figures.py --exam R8-2 --upload).
-- File sinh bởi scripts/export_sql.py — sửa nội dung ở file lô JSON rồi xuất lại, đừng sửa tay.
-- =====================================================================

begin;

insert into public.exams (title, year_label, grade, exam_stage, total_questions, time_limit_minutes, is_free, order_index)
select '令和8年度 後期 (Reiwa 8 - Kỳ sau)', 'R8-2', '2kyu', '1次', 66, 130, true, 2
where not exists (select 1 from public.exams where year_label = 'R8-2');

-- No.1
update public.questions q set
  category = '土木一般',
  question_ja = '<ruby>土<rt>つち</rt></ruby>の<ruby>構<rt>こう</rt></ruby><ruby>成<rt>せい</rt></ruby>を<ruby>表<rt>あらわ</rt></ruby>した<ruby>模<rt>も</rt></ruby><ruby>式<rt>しき</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>記<rt>き</rt></ruby><ruby>号<rt>ごう</rt></ruby>を<ruby>用<rt>もち</rt></ruby>いて「<ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>比<rt>ひ</rt></ruby> $w$」を<ruby>求<rt>もと</rt></ruby>める<ruby>式<rt>しき</rt></ruby>として，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  question_vi = 'Dùng các ký hiệu trong sơ đồ mô hình cấu tạo của đất, công thức nào ĐÚNG để tính "độ ẩm $w$" (含水比)?',
  options = '[{"ja": "$w = \\frac{m_w}{m_s} \\times 100$", "vi": "$w = \\frac{m_w}{m_s} \\times 100$ (khối lượng nước / khối lượng hạt đất)"}, {"ja": "$w = \\frac{m_w}{V_s} \\times 100$", "vi": "$w = \\frac{m_w}{V_s} \\times 100$ (khối lượng nước / thể tích hạt đất)"}, {"ja": "$w = \\frac{V_w}{V} \\times 100$", "vi": "$w = \\frac{V_w}{V} \\times 100$ (thể tích nước / thể tích tổng)"}, {"ja": "$w = \\frac{V_w}{V_s} \\times 100$", "vi": "$w = \\frac{V_w}{V_s} \\times 100$ (thể tích nước / thể tích hạt đất)"}]'::jsonb,
  correct_answer = 0,
  explanation_vi = 'Đáp án (1) là công thức đúng.
(1) Đúng: độ ẩm (含水比) là tỉ số giữa khối lượng nước $m_w$ và khối lượng hạt đất khô $m_s$, tính theo %: $w = \frac{m_w}{m_s} \times 100$ (%).
(2) Sai: $\frac{m_w}{V_s}$ là khối lượng chia thể tích (có đơn vị g/cm³), không phải tỉ số không thứ nguyên nên không phải độ ẩm.
(3) Sai: $\frac{V_w}{V} \times 100$ là độ ẩm theo thể tích (体積含水率), không phải 含水比.
(4) Sai: $\frac{V_w}{V_s}$ là tỉ số thể tích nước / thể tích hạt, không dùng để định nghĩa độ ẩm. Lưu ý các công thức hay gặp: hệ số rỗng $e = \frac{V_v}{V_s}$, độ bão hoà $S_r = \frac{V_w}{V_v} \times 100$.
Từ vựng:
• 含水比 (がんすいひ): Độ ẩm (theo khối lượng)
• 土粒子 (どりゅうし): Hạt đất
• 間隙比 (かんげきひ): Hệ số rỗng
• 飽和度 (ほうわど): Độ bão hoà
• 模式図 (もしきず): Sơ đồ mô hình',
  image_url = 'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R8-2/q01.png'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 1;

-- No.2
update public.questions q set
  category = '土木一般',
  question_ja = '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>土<rt>ど</rt></ruby><ruby>粒<rt>りゅう</rt></ruby><ruby>子<rt>し</rt></ruby>の<ruby>粒<rt>りゅう</rt></ruby><ruby>度<rt>ど</rt></ruby><ruby>区<rt>く</rt></ruby><ruby>分<rt>ぶん</rt></ruby>の［　］のイ～ニに<ruby>当<rt>あ</rt></ruby>てはまる<ruby>語<rt>ご</rt></ruby><ruby>句<rt>く</rt></ruby>と<ruby>数<rt>すう</rt></ruby><ruby>値<rt>ち</rt></ruby>の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  question_vi = 'Tổ hợp từ ngữ và số liệu điền vào các ô trống (イ)～(ニ) trong sơ đồ phân loại cỡ hạt đất dưới đây, tổ hợp nào ĐÚNG?',
  options = '[{"ja": "イ：<ruby>粘<rt>ねん</rt></ruby><ruby>土<rt>ど</rt></ruby>　ロ：シルト　ハ：3　ニ：100", "vi": "(イ) Sét　(ロ) Bụi (silt)　(ハ) 3　(ニ) 100"}, {"ja": "イ：シルト　ロ：<ruby>粘<rt>ねん</rt></ruby><ruby>土<rt>ど</rt></ruby>　ハ：2　ニ：75", "vi": "(イ) Bụi (silt)　(ロ) Sét　(ハ) 2　(ニ) 75"}, {"ja": "イ：<ruby>粘<rt>ねん</rt></ruby><ruby>土<rt>ど</rt></ruby>　ロ：シルト　ハ：2　ニ：75", "vi": "(イ) Sét　(ロ) Bụi (silt)　(ハ) 2　(ニ) 75"}, {"ja": "イ：シルト　ロ：<ruby>粘<rt>ねん</rt></ruby><ruby>土<rt>ど</rt></ruby>　ハ：3　ニ：100", "vi": "(イ) Bụi (silt)　(ロ) Sét　(ハ) 3　(ニ) 100"}]'::jsonb,
  correct_answer = 2,
  explanation_vi = 'Đáp án (3) là tổ hợp đúng.
Phân loại cỡ hạt đất (地盤材料の粒度区分, Hội Địa kỹ thuật Nhật Bản):
• Sét 粘土: nhỏ hơn 0.005 mm → (イ) = 粘土
• Bụi シルト: 0.005 ～ 0.075 mm → (ロ) = シルト
• Cát 砂: 0.075 ～ 2 mm (cát mịn 0.075～0.25, cát trung 0.25～0.85, cát thô 0.85～2) → (ハ) = 2
• Sỏi 礫: 2 ～ 75 mm (sỏi nhỏ 2～4.75, sỏi trung 4.75～19, sỏi thô 19～75) → (ニ) = 75
• Đá 石: lớn hơn 75 mm (đá thô 75～300, đá tảng trên 300)
Sét và bụi gộp lại là phần hạt mịn (細粒分, < 0.075 mm); cát và sỏi là phần hạt thô (粗粒分, 0.075～75 mm).
(1), (2), (4) Sai: đảo thứ tự sét/bụi hoặc dùng sai mốc 3 mm, 100 mm.
Từ vựng:
• 粒度区分 (りゅうどくぶん): Phân loại cỡ hạt
• 粘土 (ねんど): Sét
• シルト: Bụi (silt)
• 礫 (れき): Sỏi
• 粒径 (りゅうけい): Đường kính hạt',
  image_url = 'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R8-2/q02.png'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 2;

-- No.3
update public.questions q set
  category = '土木一般',
  question_ja = '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>単<rt>たん</rt></ruby><ruby>純<rt>じゅん</rt></ruby><ruby>梁<rt>ばり</rt></ruby>に<ruby>等<rt>とう</rt></ruby><ruby>分<rt>ぶん</rt></ruby><ruby>布<rt>ぷ</rt></ruby><ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby> $w$ が<ruby>作<rt>さ</rt></ruby><ruby>用<rt>よう</rt></ruby>した<ruby>場<rt>ば</rt></ruby><ruby>合<rt>あい</rt></ruby>のせん<ruby>断<rt>だん</rt></ruby><ruby>力<rt>りょく</rt></ruby><ruby>図<rt>ず</rt></ruby>として，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。
ただし，<ruby>梁<rt>はり</rt></ruby>の<ruby>自<rt>じ</rt></ruby><ruby>重<rt>じゅう</rt></ruby>は<ruby>考<rt>こう</rt></ruby><ruby>慮<rt>りょ</rt></ruby>しないものとする。',
  question_vi = 'Biểu đồ lực cắt khi tải trọng phân bố đều $w$ tác dụng lên dầm đơn giản trong hình dưới, biểu đồ nào ĐÚNG?
Biết rằng không xét trọng lượng bản thân của dầm.',
  options = '[{"ja": "<ruby>図<rt>ず</rt></ruby>⑴", "vi": "Hình (1): tam giác dương, lớn nhất ở giữa nhịp"}, {"ja": "<ruby>図<rt>ず</rt></ruby>⑵", "vi": "Hình (2): đường cong parabol dương, lớn nhất ở giữa nhịp"}, {"ja": "<ruby>図<rt>ず</rt></ruby>⑶", "vi": "Hình (3): hai hình chữ nhật, dương nửa trái và âm nửa phải"}, {"ja": "<ruby>図<rt>ず</rt></ruby>⑷", "vi": "Hình (4): đường thẳng chéo từ dương ở A xuống âm ở B, bằng 0 ở giữa nhịp"}]'::jsonb,
  correct_answer = 3,
  explanation_vi = 'Đáp án (4) là biểu đồ đúng.
(4) Đúng: với dầm đơn giản nhịp $L$ chịu tải phân bố đều $w$, phản lực $R_A = R_B = \frac{wL}{2}$. Lực cắt tại mặt cắt cách A một đoạn $x$: $S_x = \frac{wL}{2} - wx$ → biến thiên bậc nhất (đường thẳng), từ $+\frac{wL}{2}$ tại A, bằng 0 ở giữa nhịp, đến $-\frac{wL}{2}$ tại B.
(1) Sai: tam giác là biểu đồ mô men uốn của dầm chịu một tải tập trung ở giữa nhịp.
(2) Sai: parabol là biểu đồ mô men uốn của dầm chịu tải phân bố đều (mô men lớn nhất $M_{max} = \frac{wL^2}{8}$ ở giữa nhịp).
(3) Sai: dạng bậc thang hình chữ nhật là biểu đồ lực cắt của dầm chịu một tải tập trung ở giữa nhịp.
Từ vựng:
• 単純梁 (たんじゅんばり): Dầm đơn giản
• 等分布荷重 (とうぶんぷかじゅう): Tải trọng phân bố đều
• せん断力図 (せんだんりょくず): Biểu đồ lực cắt
• 曲げモーメント図 (まげモーメントず): Biểu đồ mô men uốn
• 自重 (じじゅう): Trọng lượng bản thân',
  image_url = 'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R8-2/q03.png'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 3;

-- No.4
update public.questions q set
  category = '土木一般',
  question_ja = '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>においてシーソーが<ruby>釣<rt>つ</rt></ruby>り<ruby>合<rt>あ</rt></ruby>うとき，<ruby>力<rt>りき</rt></ruby><ruby>点<rt>てん</rt></ruby>の<ruby>荷<rt>か</rt></ruby><ruby>重<rt>じゅう</rt></ruby> $P_2$ として，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。',
  question_vi = 'Trong hình dưới, khi chiếc bập bênh cân bằng, tải trọng $P_2$ tại điểm đặt lực bằng bao nhiêu?',
  options = '[{"ja": "$P_2 = 15$ kN", "vi": "$P_2 = 15$ kN"}, {"ja": "$P_2 = 20$ kN", "vi": "$P_2 = 20$ kN"}, {"ja": "$P_2 = 25$ kN", "vi": "$P_2 = 25$ kN"}, {"ja": "$P_2 = 30$ kN", "vi": "$P_2 = 30$ kN"}]'::jsonb,
  correct_answer = 1,
  explanation_vi = 'Đáp án (2) $P_2 = 20$ kN là đúng.
Lấy cân bằng mô men quanh điểm tựa (支点): tổng mô men quay trái = tổng mô men quay phải.
• $P_1 = 10$ kN cách điểm tựa 3 + 3 = 6 m (bên trái)
• $P_2$ cách điểm tựa 3 m (bên trái)
• $P_3 = 40$ kN cách điểm tựa 3 m (bên phải)
$10 \times 6 + P_2 \times 3 = 40 \times 3$ → $60 + 3P_2 = 120$ → $P_2 = 20$ kN.
(Kiểm tra: phản lực $R = 10 + 20 + 40 = 70$ kN.)
(1), (3), (4) Sai: không thoả điều kiện cân bằng mô men.
Từ vựng:
• 釣り合う (つりあう): Cân bằng
• 支点 (してん): Điểm tựa
• 力点 (りきてん): Điểm đặt lực
• 作用点 (さようてん): Điểm tác dụng
• 荷重 (かじゅう): Tải trọng',
  image_url = 'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R8-2/q04.png'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 4;

-- No.5
update public.questions q set
  category = '土木一般',
  question_ja = '<ruby>下<rt>か</rt></ruby><ruby>図<rt>ず</rt></ruby>の<ruby>定<rt>てい</rt></ruby><ruby>常<rt>じょう</rt></ruby><ruby>流<rt>りゅう</rt></ruby>の<ruby>流<rt>なが</rt></ruby>れの<ruby>水<rt>すい</rt></ruby><ruby>路<rt>ろ</rt></ruby>における「<ruby>潤<rt>じゅん</rt></ruby><ruby>辺<rt>ぺん</rt></ruby>」と「<ruby>径<rt>けい</rt></ruby><ruby>深<rt>しん</rt></ruby>」の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せとして，<strong><ruby>正<rt>ただ</rt></ruby>しいもの</strong>はどれか。
［<ruby>潤<rt>じゅん</rt></ruby><ruby>辺<rt>ぺん</rt></ruby>］［<ruby>径<rt>けい</rt></ruby><ruby>深<rt>しん</rt></ruby>］',
  question_vi = 'Trong kênh dẫn nước có dòng chảy ổn định như hình dưới, tổ hợp "chu vi ướt" và "bán kính thuỷ lực" nào ĐÚNG?
[Chu vi ướt] [Bán kính thuỷ lực]',
  options = '[{"ja": "35 m　…　0.280 m", "vi": "35 m … 0.280 m"}, {"ja": "35 m　…　3.571 m", "vi": "35 m … 3.571 m"}, {"ja": "50 m　…　0.280 m", "vi": "50 m … 0.280 m"}, {"ja": "50 m　…　3.571 m", "vi": "50 m … 3.571 m"}]'::jsonb,
  correct_answer = 1,
  explanation_vi = 'Đáp án (2) là tổ hợp đúng.
• Chu vi ướt (潤辺) $S$: tổng chiều dài thành và đáy kênh tiếp xúc với nước (không tính mặt thoáng).
Đi từ trái sang phải: thành trái 5 m + bậc ngang 5 m + bậc đứng 5 m + đáy 10 m + thành phải 5 + 5 = 10 m
$S = 5 + 5 + 5 + 10 + 10 = 35$ m.
• Diện tích mặt cắt ướt (流水断面積) $A$:
phần trên: $(5 + 10) \times 5 = 75$ m²; phần dưới: $10 \times 5 = 50$ m² → $A = 125$ m².
• Bán kính thuỷ lực (径深) $R = \frac{A}{S} = \frac{125}{35} \approx 3.571$ m.
(1), (3) Sai: 0.280 m là $\frac{S}{A} = \frac{35}{125}$ (lấy ngược).
(3), (4) Sai: 50 m là đã cộng cả bề rộng mặt thoáng 15 m vào chu vi ướt.
Từ vựng:
• 潤辺 (じゅんぺん): Chu vi ướt
• 径深 (けいしん): Bán kính thuỷ lực
• 定常流 (ていじょうりゅう): Dòng chảy ổn định
• 流水断面積 (りゅうすいだんめんせき): Diện tích mặt cắt ướt
• 水路 (すいろ): Kênh dẫn nước',
  image_url = 'https://jacycfdbfgyjcnrlijmz.supabase.co/storage/v1/object/public/question-images/R8-2/q05.png'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 5;

-- No.6
update public.questions q set
  category = '土木一般',
  question_ja = '<ruby>土<rt>ど</rt></ruby><ruby>工<rt>こう</rt></ruby><ruby>作<rt>さ</rt></ruby><ruby>業<rt>ぎょう</rt></ruby>の「<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>」と「<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>」の<ruby>組<rt>くみ</rt></ruby><ruby>合<rt>あわ</rt></ruby>せのうち，<strong><ruby>適<rt>てき</rt></ruby><ruby>当<rt>とう</rt></ruby>でないもの</strong>はどれか。
［<ruby>種<rt>しゅ</rt></ruby><ruby>類<rt>るい</rt></ruby>］［<ruby>使<rt>し</rt></ruby><ruby>用<rt>よう</rt></ruby><ruby>機<rt>き</rt></ruby><ruby>械<rt>かい</rt></ruby>］',
  question_vi = 'Trong các tổ hợp giữa "loại công tác đất" và "máy sử dụng", tổ hợp nào KHÔNG phù hợp?
[Loại công tác] [Máy sử dụng]',
  options = '[{"ja": "<ruby>伐<rt>ばっ</rt></ruby><ruby>開<rt>かい</rt></ruby><ruby>徐<rt>じょ</rt></ruby><ruby>根<rt>こん</rt></ruby>　…　レーキドーザ", "vi": "Phát quang, nhổ gốc cây … Máy ủi lưỡi cào (rake dozer)"}, {"ja": "<ruby>積<rt>つみ</rt></ruby><ruby>込<rt>こ</rt></ruby>み　…　トラクターショベル", "vi": "Xúc đất lên xe … Máy xúc lật (tractor shovel)"}, {"ja": "<ruby>運<rt>うん</rt></ruby><ruby>搬<rt>ぱん</rt></ruby>　…　ベルトコンベヤ", "vi": "Vận chuyển … Băng tải (belt conveyor)"}, {"ja": "<ruby>含<rt>がん</rt></ruby><ruby>水<rt>すい</rt></ruby><ruby>量<rt>りょう</rt></ruby><ruby>調<rt>ちょう</rt></ruby><ruby>節<rt>せつ</rt></ruby>　…　トレンチャ", "vi": "Điều chỉnh độ ẩm … Máy đào rãnh (trencher)"}]'::jsonb,
  correct_answer = 3,
  explanation_vi = 'Đáp án (4) là tổ hợp KHÔNG phù hợp.
(4) Sai: máy đào rãnh (トレンチャ) dùng để đào rãnh hẹp, sâu (đặt ống, cáp…), không dùng để điều chỉnh độ ẩm. Điều chỉnh độ ẩm (含水量調節) dùng máy cày xới (プラウ), bừa (ハロー), máy trộn ổn định (スタビライザ) để phơi/xới làm khô, hoặc xe tưới nước (散水車) khi cần tăng độ ẩm.
(1) Đúng: máy ủi gắn lưỡi cào (レーキドーザ) dùng để phát quang, nhổ gốc cây, gom rễ cây (伐開除根; trong đề in là 伐開徐根).
(2) Đúng: máy xúc lật (トラクターショベル) dùng để xúc đất, vật liệu lên xe tải.
(3) Đúng: băng tải (ベルトコンベヤ) dùng để vận chuyển đất liên tục cự ly ngắn.
Từ vựng:
• 土工作業 (どこうさぎょう): Công tác đất
• 伐開除根 (ばっかいじょこん): Phát quang, nhổ gốc
• 積込み (つみこみ): Xúc lên xe
• 運搬 (うんぱん): Vận chuyển
• 含水量調節 (がんすいりょうちょうせつ): Điều chỉnh độ ẩm',
  image_url = NULL
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 6;

-- Chuẩn hoá xuống dòng CRLF → LF cho đề R8-2
update public.questions q set
  question_ja = replace(q.question_ja, chr(13), ''),
  question_vi = replace(q.question_vi, chr(13), ''),
  explanation_vi = replace(q.explanation_vi, chr(13), ''),
  options = (select jsonb_agg(jsonb_build_object('ja', replace(o->>'ja', chr(13), ''),
                                                 'vi', replace(o->>'vi', chr(13), '')) order by i)
             from jsonb_array_elements(q.options) with ordinality t(o, i))
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and jsonb_typeof(q.options) = 'array';

commit;

-- Kiểm tra:
-- select question_number, category, correct_answer, image_url from public.questions
--  where exam_id = (select id from public.exams where year_label = 'R8-2') order by question_number;
