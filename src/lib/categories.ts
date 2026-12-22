import type { Lang } from "./i18n";

export interface Category {
  key: string;
  vi: string;
  en: string;
  desc: Record<Lang, string>;
}

export const CATEGORIES: Category[] = [
  { key: "土木一般", vi: "Kiến thức chung", en: "General civil engineering", desc: { vi: "Đất, bê tông, nền móng", en: "Soil, concrete, foundations" } },
  { key: "専門土木", vi: "Chuyên môn", en: "Specialized works", desc: { vi: "Cầu, đê, đường, cảng, đường sắt…", en: "Bridges, levees, roads, ports, railways…" } },
  { key: "法規", vi: "Pháp quy", en: "Laws & regulations", desc: { vi: "Luật lao động, xây dựng, đường bộ…", en: "Labor, construction, road laws…" } },
  { key: "施工管理", vi: "Quản lý thi công", en: "Construction management", desc: { vi: "Tiến độ, chất lượng, an toàn", en: "Schedule, quality, safety" } },
];

export interface Subcategory {
  /** Giá trị trong cột questions.subcategory (khớp scripts/assign_subcategory.py). */
  key: string;
  vi: string;
  en: string;
}

/** Tiểu mục theo chuyên đề, theo thứ tự hiển thị. */
export const SUBCATEGORIES: Record<string, Subcategory[]> = {
  土木一般: [
    { key: "基礎（土質・力学・水理）", vi: "Cơ sở: đất, cơ học, thủy lực", en: "Basics: soil, mechanics, hydraulics" },
    { key: "土工", vi: "Công tác đất", en: "Earthworks" },
    { key: "コンクリート", vi: "Bê tông", en: "Concrete" },
    { key: "基礎工", vi: "Móng cọc, tường chắn đất", en: "Pile foundations, earth retaining" },
  ],
  専門土木: [
    { key: "鋼構造", vi: "Kết cấu thép", en: "Steel structures" },
    { key: "コンクリート構造", vi: "Kết cấu bê tông", en: "Concrete structures" },
    { key: "河川", vi: "Sông ngòi", en: "Rivers" },
    { key: "砂防", vi: "Chống xói lở, sạt lở", en: "Erosion & landslide control" },
    { key: "道路・舗装", vi: "Đường, mặt đường", en: "Roads & pavement" },
    { key: "ダム", vi: "Đập", en: "Dams" },
    { key: "トンネル", vi: "Hầm", en: "Tunnels" },
    { key: "海岸・港湾", vi: "Bờ biển, cảng", en: "Coasts & harbors" },
    { key: "鉄道", vi: "Đường sắt", en: "Railways" },
    { key: "シールド", vi: "Thi công khiên đào", en: "Shield tunneling" },
    { key: "上下水道", vi: "Cấp thoát nước", en: "Water supply & sewerage" },
  ],
  法規: [
    { key: "労働基準法", vi: "Luật Tiêu chuẩn lao động", en: "Labor Standards Act" },
    { key: "労働安全衛生法", vi: "Luật An toàn vệ sinh lao động", en: "Industrial Safety and Health Act" },
    { key: "建設業法", vi: "Luật Xây dựng", en: "Construction Business Act" },
    { key: "道路法", vi: "Luật Đường bộ", en: "Road Act" },
    { key: "河川法", vi: "Luật Sông ngòi", en: "River Act" },
    { key: "建築基準法", vi: "Luật Tiêu chuẩn xây dựng", en: "Building Standards Act" },
    { key: "火薬類取締法", vi: "Luật Vật liệu nổ", en: "Explosives Control Act" },
    { key: "騒音・振動規制法", vi: "Luật Tiếng ồn, rung động", en: "Noise & Vibration Regulation Acts" },
    { key: "港則法", vi: "Luật Cảng", en: "Port Regulations Act" },
  ],
  施工管理: [
    { key: "測量", vi: "Trắc địa", en: "Surveying" },
    { key: "契約・設計図", vi: "Hợp đồng, bản vẽ", en: "Contracts & drawings" },
    { key: "施工計画・建設機械", vi: "Kế hoạch thi công, máy xây dựng", en: "Construction planning & machinery" },
    { key: "工程管理", vi: "Quản lý tiến độ", en: "Schedule control" },
    { key: "安全管理", vi: "Quản lý an toàn", en: "Safety control" },
    { key: "品質管理", vi: "Quản lý chất lượng", en: "Quality control" },
    { key: "環境保全・リサイクル", vi: "Môi trường, tái chế", en: "Environment & recycling" },
  ],
};

export function subcategoryName(key: string | null | undefined, lang: Lang): string {
  if (!key) return "";
  for (const list of Object.values(SUBCATEGORIES)) {
    const s = list.find((x) => x.key === key);
    if (s) return s[lang];
  }
  return "";
}

export function categoryName(key: string | null | undefined, lang: Lang): string {
  return CATEGORIES.find((c) => c.key === key)?.[lang] ?? "";
}
