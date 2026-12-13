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

export function categoryVi(key: string | null | undefined): string {
  return CATEGORIES.find((c) => c.key === key)?.vi ?? "";
}
