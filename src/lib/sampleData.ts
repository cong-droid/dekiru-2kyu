import type { EnglishText, Exam, Question } from "./types";

/**
 * Dữ liệu mẫu — chỉ dùng khi chưa đọc được Supabase (chưa cấp quyền / bảng trống).
 * Không phải đề thi thật.
 */
export const SAMPLE_EXAM: Exam = {
  id: "sample",
  title: "Đề mẫu (demo)",
  year_label: "Mẫu",
  total_questions: 5,
};

export const SAMPLE_QUESTIONS: Question[] = [
  {
    id: "s1",
    exam_id: "sample",
    question_number: 1,
    category: "土木一般",
    question_ja:
      "フレッシュコンクリートの<ruby>軟<rt>やわ</rt></ruby>らかさ（コンシステンシー）を<ruby>調<rt>しら</rt></ruby>べる<ruby>試験<rt>しけん</rt></ruby>として、<ruby>適当<rt>てきとう</rt></ruby>なものはどれか。",
    question_vi: "Thí nghiệm nào dùng để kiểm tra độ dẻo (độ sệt) của bê tông tươi?",
    options: [
      { ja: "スランプ<ruby>試験<rt>しけん</rt></ruby>", vi: "Thí nghiệm độ sụt" },
      { ja: "<ruby>圧縮強度<rt>あっしゅくきょうど</rt></ruby><ruby>試験<rt>しけん</rt></ruby>", vi: "Thí nghiệm cường độ nén" },
      { ja: "<ruby>平板載荷<rt>へいばんさいか</rt></ruby><ruby>試験<rt>しけん</rt></ruby>", vi: "Thí nghiệm bàn nén" },
      { ja: "CBR<ruby>試験<rt>しけん</rt></ruby>", vi: "Thí nghiệm CBR" },
    ],
    correct_answer: 1,
    explanation_vi:
      "Thí nghiệm độ sụt (スランプ試験) đo độ sụt của khối bê tông tươi sau khi rút côn, phản ánh độ dẻo/độ sệt. Cường độ nén đo trên mẫu đã đông cứng; bàn nén và CBR là thí nghiệm cho nền đất.",
    image_url: null,
  },
  {
    id: "s2",
    exam_id: "sample",
    question_number: 2,
    category: "土木一般",
    question_ja:
      "<ruby>標準貫入試験<rt>ひょうじゅんかんにゅうしけん</rt></ruby>によって<ruby>求<rt>もと</rt></ruby>められるものはどれか。",
    question_vi: "Thí nghiệm xuyên tiêu chuẩn (SPT) cho ra giá trị nào?",
    options: [
      { ja: "N<ruby>値<rt>ち</rt></ruby>", vi: "Giá trị N" },
      { ja: "CBR", vi: "Chỉ số CBR" },
      { ja: "コーン<ruby>指数<rt>しすう</rt></ruby>", vi: "Chỉ số xuyên côn" },
      { ja: "<ruby>地盤係数<rt>じばんけいすう</rt></ruby>", vi: "Hệ số nền" },
    ],
    correct_answer: 1,
    explanation_vi:
      "SPT đếm số nhát búa (63,5 kg, rơi 76 cm) để đóng ống mẫu xuyên 30 cm — đó là giá trị N, dùng đánh giá độ chặt/độ cứng của đất.",
    image_url: null,
  },
  {
    id: "s3",
    exam_id: "sample",
    question_number: 3,
    category: "専門土木",
    question_ja:
      "<ruby>鋼橋<rt>こうきょう</rt></ruby>の<ruby>高力<rt>こうりょく</rt></ruby>ボルトの<ruby>締付<rt>しめつ</rt></ruby>けの<ruby>順序<rt>じゅんじょ</rt></ruby>として、<ruby>適当<rt>てきとう</rt></ruby>なものはどれか。",
    question_vi: "Thứ tự siết bu lông cường độ cao ở cầu thép, phương án nào phù hợp?",
    options: [
      { ja: "<ruby>継手<rt>つぎて</rt></ruby>の<ruby>中央部<rt>ちゅうおうぶ</rt></ruby>から<ruby>端部<rt>たんぶ</rt></ruby>に<ruby>向<rt>む</rt></ruby>かって<ruby>締<rt>し</rt></ruby>め<ruby>付<rt>つ</rt></ruby>ける。", vi: "Siết từ giữa mối nối ra hai đầu." },
      { ja: "<ruby>継手<rt>つぎて</rt></ruby>の<ruby>端部<rt>たんぶ</rt></ruby>から<ruby>中央部<rt>ちゅうおうぶ</rt></ruby>に<ruby>向<rt>む</rt></ruby>かって<ruby>締<rt>し</rt></ruby>め<ruby>付<rt>つ</rt></ruby>ける。", vi: "Siết từ hai đầu vào giữa mối nối." },
      { ja: "<ruby>片側<rt>かたがわ</rt></ruby>の<ruby>端部<rt>たんぶ</rt></ruby>から<ruby>順<rt>じゅん</rt></ruby>に<ruby>締<rt>し</rt></ruby>め<ruby>付<rt>つ</rt></ruby>ける。", vi: "Siết lần lượt từ một đầu." },
      { ja: "<ruby>順序<rt>じゅんじょ</rt></ruby>は<ruby>問<rt>と</rt></ruby>わない。", vi: "Không quan trọng thứ tự." },
    ],
    correct_answer: 1,
    explanation_vi:
      "Siết từ giữa mối nối ra ngoài giúp bản nối áp sát đều, không bị phồng/khe hở dồn vào giữa. Siết từ đầu vào giữa dễ làm bản nối bị vênh.",
    image_url: null,
  },
  {
    id: "s4",
    exam_id: "sample",
    question_number: 4,
    category: "法規",
    question_ja:
      "<ruby>労働安全衛生法<rt>ろうどうあんぜんえいせいほう</rt></ruby>上、<ruby>墜落<rt>ついらく</rt></ruby>により<ruby>危険<rt>きけん</rt></ruby>を<ruby>及<rt>およ</rt></ruby>ぼすおそれのあるとき、<ruby>作業床<rt>さぎょうゆか</rt></ruby>を<ruby>設<rt>もう</rt></ruby>けなければならない<ruby>高<rt>たか</rt></ruby>さはどれか。",
    question_vi:
      "Theo Luật An toàn Vệ sinh Lao động, khi có nguy cơ rơi ngã thì phải lắp sàn thao tác ở độ cao từ bao nhiêu trở lên?",
    options: [
      { ja: "1.5m<ruby>以上<rt>いじょう</rt></ruby>", vi: "Từ 1,5 m" },
      { ja: "2m<ruby>以上<rt>いじょう</rt></ruby>", vi: "Từ 2 m" },
      { ja: "3m<ruby>以上<rt>いじょう</rt></ruby>", vi: "Từ 3 m" },
      { ja: "5m<ruby>以上<rt>いじょう</rt></ruby>", vi: "Từ 5 m" },
    ],
    correct_answer: 2,
    explanation_vi:
      "Mốc 2 m là “con số vàng” của an toàn cao độ: làm việc ở nơi cao từ 2 m trở lên có nguy cơ rơi ngã thì phải có sàn thao tác (作業床); không làm được sàn thì phải có lưới chống rơi, dây an toàn…",
    image_url: null,
  },
  {
    id: "s5",
    exam_id: "sample",
    question_number: 5,
    category: "施工管理",
    question_ja:
      "<ruby>作業<rt>さぎょう</rt></ruby>の<ruby>相互関係<rt>そうごかんけい</rt></ruby>が<ruby>明確<rt>めいかく</rt></ruby>で、クリティカルパスを<ruby>把握<rt>はあく</rt></ruby>しやすい<ruby>工程表<rt>こうていひょう</rt></ruby>はどれか。",
    question_vi: "Loại biểu đồ tiến độ nào thể hiện rõ quan hệ giữa các công việc và dễ nắm được đường găng?",
    options: [
      { ja: "<ruby>横線式工程表<rt>よこせんしきこうていひょう</rt></ruby>（バーチャート）", vi: "Biểu đồ ngang (Gantt / bar chart)" },
      { ja: "ネットワーク<ruby>式工程表<rt>しきこうていひょう</rt></ruby>", vi: "Sơ đồ mạng (network)" },
      { ja: "<ruby>斜線式工程表<rt>しゃせんしきこうていひょう</rt></ruby>", vi: "Biểu đồ xiên" },
      { ja: "<ruby>出来高累計曲線<rt>できだかるいけいきょくせん</rt></ruby>", vi: "Đường cong khối lượng tích luỹ (S-curve)" },
    ],
    correct_answer: 2,
    explanation_vi:
      "Sơ đồ mạng (ネットワーク式) thể hiện thứ tự trước–sau giữa các công việc nên tìm được đường găng (クリティカルパス). Biểu đồ ngang dễ đọc nhưng không thể hiện rõ quan hệ phụ thuộc.",
    image_url: null,
  },
];

/** Bản tiếng Anh của các câu mẫu, theo id. */
export const SAMPLE_EN: Record<string, EnglishText> = {
  s1: {
    question: "Which test is used to check the softness (consistency) of fresh concrete?",
    options: ["Slump test", "Compressive strength test", "Plate loading test", "CBR test"],
    explanation:
      "The slump test (スランプ試験) measures how far fresh concrete settles after the cone is lifted, which shows its consistency. Compressive strength is measured on hardened specimens; the plate loading and CBR tests are for ground and subgrade.",
  },
  s2: {
    question: "Which value is obtained from the standard penetration test (SPT)?",
    options: ["N-value", "CBR", "Cone index", "Coefficient of subgrade reaction"],
    explanation:
      "The SPT counts the hammer blows (63.5 kg, 76 cm drop) needed to drive the sampler 30 cm. That count is the N-value, used to judge how dense or stiff the soil is.",
  },
  s3: {
    question: "Which tightening order is appropriate for high-strength bolts on a steel bridge?",
    options: [
      "Tighten from the center of the joint toward the ends.",
      "Tighten from the ends of the joint toward the center.",
      "Tighten in order starting from one end.",
      "The order does not matter.",
    ],
    explanation:
      "Tightening from the center outward brings the splice plates into even contact, with no bulge or gap trapped in the middle. Working from the ends inward tends to warp the plates.",
  },
  s4: {
    question:
      "Under the Industrial Safety and Health Act, from what height must a work platform be provided when there is a risk of falling?",
    options: ["1.5 m or higher", "2 m or higher", "3 m or higher", "5 m or higher"],
    explanation:
      "2 m is the key figure for work at height: where there is a risk of falling at 2 m or higher, a work platform (作業床) is required. If a platform is not feasible, use safety nets, fall-arrest harnesses, etc.",
  },
  s5: {
    question: "Which schedule chart clearly shows the relationships between activities and makes the critical path easy to identify?",
    options: ["Bar chart (Gantt chart)", "Network diagram", "Diagonal-line chart", "Cumulative progress curve (S-curve)"],
    explanation:
      "A network diagram (ネットワーク式) shows which activities come before and after others, so the critical path (クリティカルパス) can be found. A bar chart is easy to read but does not show dependencies clearly.",
  },
};
