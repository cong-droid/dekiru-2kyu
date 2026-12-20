"""Gán tiểu mục (questions.subcategory) cho các đề đã nạp, theo từ khoá trong đề bài.

Đọc đề bài từ scripts/output/<đề>/draft.json (không chạy lại parse_exam.py), gán đúng 1 tiểu mục cho mỗi câu
theo chuyên đề (category) + từ khoá, rồi xuất supabase/subcategory.sql để chạy tay trong SQL Editor.

    scripts/.venv/Scripts/python scripts/assign_subcategory.py            # kiểm tra + xuất SQL
    scripts/.venv/Scripts/python scripts/assign_subcategory.py --list     # in từng câu → tiểu mục để soát

Câu nào không khớp luật nào → báo lỗi, không xuất SQL. Danh sách tiểu mục phải khớp src/lib/categories.ts.
Đề mới: thêm vào EXAMS, chạy lại, rồi chạy file SQL (UPDATE theo year_label + question_number, chạy lại an toàn).
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
EXAMS = ["R8-1", "R8-2", "R7-1", "R7-2", "R6-1", "R6-2", "R5-1", "R5-2"]
OUT = ROOT / "supabase" / "subcategory.sql"

# Đề có No.1–5 là phần 基礎 (土質・力学・水理) — cách chia từ R6 (xem src/lib/examSections.ts).
BASICS_1_5 = {"R8-1", "R8-2", "R7-1", "R7-2", "R6-1", "R6-2"}

# (tiểu mục, từ khoá…) — xét theo thứ tự, luật đầu tiên khớp thắng.
RULES: dict[str, list[tuple[str, list[str]]]] = {
    "土木一般": [
        ("基礎工", ["杭", "土留め", "土留"]),
        ("コンクリート", ["コンクリート", "混和", "骨材", "鉄筋", "スランプ", "型枠"]),
        ("土工", ["土工", "法面", "盛土", "軟弱地盤", "地盤改良", "固結", "土質試験", "建設機械", "締固め"]),
    ],
    "専門土木": [
        ("鋼構造", ["鋼材", "鋼道路橋", "鋼橋", "高力ボルト", "溶接"]),
        ("道路・舗装", ["道路", "舗装"]),
        ("鉄道", ["鉄道", "軌道"]),
        ("シールド", ["シールド"]),
        ("上下水道", ["上水道", "下水道", "配水管"]),
        ("海岸・港湾", ["海岸", "港湾", "浚渫", "ケーソン", "防波堤", "消波"]),
        ("河川", ["河川", "堤防", "護岸"]),
        ("砂防", ["砂防", "地すべり", "急傾斜"]),
        ("ダム", ["ダム"]),
        ("トンネル", ["トンネル"]),
        ("コンクリート構造", ["コンクリート"]),
    ],
    "法規": [
        ("労働安全衛生法", ["労働安全衛生法", "作業主任者", "特別の教育"]),
        ("労働基準法", ["労働基準法", "賃金", "就業規則", "年少者", "災害補償"]),
        ("建設業法", ["建設業法", "主任技術者"]),
        ("騒音・振動規制法", ["騒音規制法", "振動規制法"]),
        ("火薬類取締法", ["火薬"]),
        ("港則法", ["港則法", "港長", "航路", "船舶"]),
        ("河川法", ["河川法", "河川"]),
        ("建築基準法", ["建築"]),
        ("道路法", ["道路", "車両制限令", "車両の最高限度"]),
    ],
    "施工管理": [
        ("品質管理", ["管理図", "ヒストグラム"]),
        ("工程管理", ["工程表", "工程管理", "ネットワーク"]),
        ("安全管理", ["労働安全衛生法", "車両系建設機械", "クレーン", "足場", "作業床", "保護帽", "型枠支保工",
                   "解体", "墜落", "危険を防止", "安全衛生", "安全管理"]),
        ("環境保全・リサイクル", ["騒音", "振動", "環境保全", "再資源化", "リサイクル"]),
        ("品質管理", ["品質", "管理図", "ヒストグラム", "レディーミクスト"]),
        ("測量", ["測量", "標高", "トータルステーション", "TS", "水準"]),
        ("契約・設計図", ["契約", "設計図書", "施工体制", "擁壁", "橋"]),
        ("施工計画・建設機械", ["施工計画", "事前調査", "建設機械", "仮設", "コーン指数", "作業効率", "ダンプトラック"]),
    ],
}

# Ghi đè tay khi luật từ khoá không đủ: {(đề, số câu): tiểu mục}
OVERRIDES: dict[tuple[str, int], str] = {}


def plain(html: str) -> str:
    s = re.sub(r"<rt>.*?</rt>|<rp>.*?</rp>|<[^>]+>", "", html or "")
    return re.sub(r"\s+", "", s)


def classify(exam: str, no: int, category: str, text: str) -> str | None:
    if (exam, no) in OVERRIDES:
        return OVERRIDES[(exam, no)]
    if category == "土木一般" and exam in BASICS_1_5 and no <= 5:
        return "基礎（土質・力学・水理）"
    # Đề bài dài (có đoạn văn điền ［　］) dễ chứa từ khoá của nhóm khác: chủ đề nằm ở đầu câu.
    if category == "施工管理" and any(w in text[:12] for w in ("施工計画", "仮設")):
        return "施工計画・建設機械"
    for sub, words in RULES.get(category, []):
        if any(w in text for w in words):
            return sub
    return None


def lit(s: str) -> str:
    return "'" + s.replace("'", "''") + "'"


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--list", action="store_true", help="in từng câu và tiểu mục được gán")
    args = ap.parse_args()

    assigned: dict[str, dict[int, str]] = {}
    missing: list[str] = []
    counts: Counter[tuple[str, str]] = Counter()
    for exam in EXAMS:
        draft = json.loads((ROOT / "scripts" / "output" / exam / "draft.json").read_text(encoding="utf-8"))
        assigned[exam] = {}
        for key, q in sorted(draft.items(), key=lambda kv: int(kv[0])):
            no = int(q.get("question_number") or key)
            cat = q.get("category") or ""
            text = plain(q.get("question_ja", ""))
            sub = classify(exam, no, cat, text)
            if args.list:
                print(f"{exam} 問{no:>2} {cat:<4} {sub or '✗ ???':<14} {text[:48]}")
            if not sub:
                missing.append(f"{exam} 問{no} ({cat}): {text[:60]}")
                continue
            assigned[exam][no] = sub
            counts[(cat, sub)] += 1

    print("\nSố câu theo tiểu mục:")
    for cat in RULES:
        subs = [(s, n) for (c, s), n in counts.items() if c == cat]
        print(f"  {cat}: " + " · ".join(f"{s} {n}" for s, n in sorted(subs, key=lambda x: -x[1])))
    if missing:
        print(f"\n✗ {len(missing)} câu chưa gán được tiểu mục:")
        for m in missing:
            print("   ", m)
        return 1

    lines = [
        "-- Tiểu mục cho từng câu hỏi (IMPROVEMENTS Mục 15). Sinh bởi scripts/assign_subcategory.py — không sửa tay.",
        "-- Chạy trong Supabase SQL Editor. Thêm cột mới questions.subcategory (không đổi cột cũ); chạy lại nhiều lần vẫn an toàn.",
        "",
        "alter table public.questions add column if not exists subcategory text;",
        "create index if not exists questions_category_subcategory_idx on public.questions (category, subcategory);",
        "",
    ]
    for exam in EXAMS:
        by_sub: dict[str, list[int]] = defaultdict(list)
        for no, sub in assigned[exam].items():
            by_sub[sub].append(no)
        lines.append(f"-- {exam}: {len(assigned[exam])} câu")
        for sub, nos in by_sub.items():
            lines.append(
                f"update public.questions q set subcategory = {lit(sub)} from public.exams e "
                f"where q.exam_id = e.id and e.year_label = {lit(exam)} "
                f"and q.question_number in ({', '.join(map(str, sorted(nos)))});"
            )
        lines.append("")
    lines += [
        "-- Kiểm tra: câu chưa có tiểu mục (mong đợi 0 dòng)",
        "-- select e.year_label, q.question_number, q.category from public.questions q join public.exams e on e.id = q.exam_id",
        "--  where q.subcategory is null order by 1, 2;",
        "",
        "notify pgrst, 'reload schema';",
        "",
    ]
    OUT.write_text("\n".join(lines), encoding="utf-8")
    total = sum(len(v) for v in assigned.values())
    print(f"\n✓ {total} câu / {len(EXAMS)} đề → {OUT.relative_to(ROOT)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
