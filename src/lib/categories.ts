export interface Category {
  key: string;
  vi: string;
  desc: string;
}

export const CATEGORIES: Category[] = [
  { key: "土木一般", vi: "Kiến thức chung", desc: "Đất, bê tông, nền móng" },
  { key: "専門土木", vi: "Chuyên môn", desc: "Cầu, đê, đường, cảng, đường sắt…" },
  { key: "法規", vi: "Pháp quy", desc: "Luật lao động, xây dựng, đường bộ…" },
  { key: "施工管理", vi: "Quản lý thi công", desc: "Tiến độ, chất lượng, an toàn" },
];

export interface Subcategory {
  /** Giá trị trong cột questions.subcategory (khớp scripts/assign_subcategory.py). */
  key: string;
  vi: string;
}

/** Tiểu mục theo chuyên đề, theo thứ tự hiển thị. */
export const SUBCATEGORIES: Record<string, Subcategory[]> = {
  土木一般: [
    { key: "基礎（土質・力学・水理）", vi: "Cơ sở: đất, cơ học, thủy lực" },
    { key: "土工", vi: "Công tác đất" },
    { key: "コンクリート", vi: "Bê tông" },
    { key: "基礎工", vi: "Móng cọc, tường chắn đất" },
  ],
  専門土木: [
    { key: "鋼構造", vi: "Kết cấu thép" },
    { key: "コンクリート構造", vi: "Kết cấu bê tông" },
    { key: "河川", vi: "Sông ngòi" },
    { key: "砂防", vi: "Chống xói lở, sạt lở" },
    { key: "道路・舗装", vi: "Đường, mặt đường" },
    { key: "ダム", vi: "Đập" },
    { key: "トンネル", vi: "Hầm" },
    { key: "海岸・港湾", vi: "Bờ biển, cảng" },
    { key: "鉄道", vi: "Đường sắt" },
    { key: "シールド", vi: "Thi công khiên đào" },
    { key: "上下水道", vi: "Cấp thoát nước" },
  ],
  法規: [
    { key: "労働基準法", vi: "Luật Tiêu chuẩn lao động" },
    { key: "労働安全衛生法", vi: "Luật An toàn vệ sinh lao động" },
    { key: "建設業法", vi: "Luật Xây dựng" },
    { key: "道路法", vi: "Luật Đường bộ" },
    { key: "河川法", vi: "Luật Sông ngòi" },
    { key: "建築基準法", vi: "Luật Tiêu chuẩn xây dựng" },
    { key: "火薬類取締法", vi: "Luật Vật liệu nổ" },
    { key: "騒音・振動規制法", vi: "Luật Tiếng ồn, rung động" },
    { key: "港則法", vi: "Luật Cảng" },
  ],
  施工管理: [
    { key: "測量", vi: "Trắc địa" },
    { key: "契約・設計図", vi: "Hợp đồng, bản vẽ" },
    { key: "施工計画・建設機械", vi: "Kế hoạch thi công, máy xây dựng" },
    { key: "工程管理", vi: "Quản lý tiến độ" },
    { key: "安全管理", vi: "Quản lý an toàn" },
    { key: "品質管理", vi: "Quản lý chất lượng" },
    { key: "環境保全・リサイクル", vi: "Môi trường, tái chế" },
  ],
};

export function subcategoryVi(key: string | null | undefined): string {
  if (!key) return "";
  for (const list of Object.values(SUBCATEGORIES)) {
    const s = list.find((x) => x.key === key);
    if (s) return s.vi;
  }
  return "";
}

export function categoryVi(key: string | null | undefined): string {
  return CATEGORIES.find((c) => c.key === key)?.vi ?? "";
}
