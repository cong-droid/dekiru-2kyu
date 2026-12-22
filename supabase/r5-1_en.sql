-- Bản dịch tiếng Anh đề R5-1 (No.1–61). Sinh bởi scripts/export_en_sql.py — sửa ở scripts/data/R5-1/en_*.json rồi xuất lại.
-- Chạy trong Supabase → SQL Editor. Chỉ thêm / ghi 3 cột tiếng Anh, không đụng dữ liệu cũ; chạy lại vẫn an toàn.

begin;

alter table public.questions add column if not exists question_en text;
alter table public.questions add column if not exists options_en jsonb;
alter table public.questions add column if not exists explanation_en text;

-- No.1
update public.questions q set
  question_en = 'Which of the following statements about construction machines used for earthwork is appropriate?',
  options_en = '["A bulldozer is used for excavating and pushing soil and for short-distance hauling.", "A backhoe is mainly used to excavate places higher than the machine position.", "A tractor shovel is mainly used to excavate places higher than the machine position.", "A scraper is used for excavating and pushing soil and for short-distance hauling."]'::jsonb,
  explanation_en = '(1) is the appropriate statement.
(1) Correct: a bulldozer excavates, pushes soil (押土) and hauls it over short distances (under about 60 m); it also spreads and grades soil.
(2) Wrong: a backhoe mainly digs BELOW its standing level (pits, trenches). The machine for digging above its level is the power shovel (パワーショベル).
(3) Wrong: a tractor shovel mainly scoops soil and rock and loads it onto trucks (積込み); it is not specialized in digging above its level.
(4) Wrong: a scraper excavates, loads, hauls and spreads soil over MEDIUM to long distances; "excavating, pushing and short-distance hauling" describes a bulldozer.
Vocabulary:
• 建設機械 (けんせつきかい): Construction machinery
• 掘削 (くっさく): Excavation
• 押土 (おしど): Dozing (pushing soil)
• 短距離 (たんきょり): Short distance
• 運搬 (うんぱん): Hauling'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 1 and q.correct_answer = 0;

-- No.2
update public.questions q set
  question_en = 'Which combination of slope protection "Work type" and "Purpose" is NOT appropriate?
[Work type] [Purpose]',
  options_en = '["Seed spraying works … Resisting earth pressure to prevent collapse", "Sodding works … Preventing erosion of cut slope surfaces", "Mortar spraying works … Preventing infiltration of surface water", "Concrete pitching works … Preventing spalling of bedrock"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Wrong: 種子吹付け工 (seed spraying) is vegetation work that prevents surface erosion by rain and wind and greens the slope. Works that resist earth pressure to prevent collapse are structures such as retaining walls, cast-in-place concrete frames (現場打ちコンクリート枠工) and ground anchors.
(2) Correct: 張芝工 (sodding) covers the whole slope right after construction and prevents erosion of cut or fill slopes.
(3) Correct: モルタル吹付け工 covers easily weathered rock, keeping surface water out and preventing weathering.
(4) Correct: コンクリート張工 is used on jointed rock slopes to prevent spalling and rockfall.
Vocabulary:
• 法面保護工 (のりめんほごこう): Slope protection works
• 種子吹付け工 (しゅしふきつけこう): Seed spraying works
• 張芝工 (はりしばこう): Sodding works (full turf cover)
• 浸食防止 (しんしょくぼうし): Erosion prevention
• 崩壊防止 (ほうかいぼうし): Collapse prevention'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 2 and q.correct_answer = 0;

-- No.3
update public.questions q set
  question_en = 'Which of the following statements about embankment construction for roads is NOT appropriate?',
  options_en = '["The purpose of compacting an embankment is to secure the strength, deformation resistance and compression resistance required after completion.", "An embankment must be compacted so that the whole embankment is uniform.", "The spreading thickness of an embankment depends on conditions such as the grading of the material, soil type, construction method and required degree of compaction.", "Compaction of an embankment along the edges of structures must be done with large machines."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: next to structures (abutments, box culverts, retaining walls, etc.), large machines cannot get close and may damage the structure, so thin layers are compacted with SMALL machines such as tampers (タンパ), vibrating plates and small vibratory rollers.
(1) Correct: compaction reduces voids in the soil and secures the strength and resistance to deformation and compression required after completion.
(2) Correct: the whole embankment must be compacted evenly; a mix of dense and loose parts causes uneven settlement.
(3) Correct: the layer thickness is decided by the grading, soil type, construction method (compaction machine) and required degree of compaction.
Vocabulary:
• 盛土 (もりど): Embankment, fill
• 締固め (しめかため): Compaction
• 敷均し (しきならし): Spreading
• 構造物縁部 (こうぞうぶつえんぶ): Edge of a structure
• 圧縮抵抗 (あっしゅくていこう): Compression resistance'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 3 and q.correct_answer = 3;

-- No.4
update public.questions q set
  question_en = 'Which of the following statements about improvement methods for soft ground is NOT appropriate?',
  options_en = '["The sand mat method is one of the surface treatment methods.", "The vibroflotation method is suited to improving loose sandy ground.", "The deep mixing method is one of the compaction methods.", "The deep well method is suited to improving highly permeable ground."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: the 深層混合処理工法 mixes cement or lime with the soil in place to a great depth to form stabilized columns or blocks; it is a solidification method (固結工法), not a compaction method.
(1) Correct: a sand mat is a layer of sand spread on soft ground as an upper drainage layer and to secure trafficability for machines; it is a 表層処理工法.
(2) Correct: vibroflotation inserts a vibrator with water jets into loose sand and compacts it while adding material (締固め工法); it suits loose sandy ground.
(4) Correct: a deep well lowers the groundwater level with deep wells and pumps and suits highly permeable ground such as sand and gravel (地下水位低下工法).
Vocabulary:
• 軟弱地盤 (なんじゃくじばん): Soft ground
• 表層処理工法 (ひょうそうしょりこうほう): Surface treatment method
• 深層混合処理工法 (しんそうこんごうしょりこうほう): Deep mixing method
• 締固め工法 (しめかためこうほう): Compaction method
• 透水性 (とうすいせい): Permeability'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 4 and q.correct_answer = 2;

-- No.5
update public.questions q set
  question_en = 'Which of the following admixtures for concrete is used to reduce the temperature rise caused by the heat of hydration?',
  options_en = '["Fly ash", "Silica fume", "Air-entraining and water-reducing agent", "Superplasticizer (added to raise fluidity)"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Correct: fly ash replaces part of the cement, and its pozzolanic reaction is slow, so it lowers the heat of hydration and limits thermal cracks in mass concrete; it also improves workability and long-term strength.
(2) Wrong: silica fume is an ultrafine powder used mainly for dense, high-strength concrete, not for reducing the heat of hydration.
(3) Wrong: an AE減水剤 forms tiny air bubbles and reduces the mixing water, improving workability and freeze-thaw resistance.
(4) Wrong: a 流動化剤 is added to raise the fluidity (slump) of concrete, not to reduce the heat of hydration.
Vocabulary:
• 混和材料 (こんわざいりょう): Admixture (general term)
• 水和熱 (すいわねつ): Heat of hydration
• 温度上昇 (おんどじょうしょう): Temperature rise
• 低減 (ていげん): Reduction
• 流動化剤 (りゅうどうかざい): Superplasticizer'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 5 and q.correct_answer = 0;

-- No.6
update public.questions q set
  question_en = 'Which of the following statements about the slump test of concrete is NOT appropriate?',
  options_en = '["The slump test uses a slump cone 30 cm high.", "In the slump test, concrete is packed into the slump cone in 2 layers of nearly equal amount.", "In the slump test, each layer is rodded evenly 25 times with a tamping rod.", "The slump is measured in units of 0.5 cm."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: the concrete is packed into the cone in THREE layers of nearly equal amount, not 2.
(1) Correct: the slump cone is 30 cm high (top diameter 10 cm, bottom diameter 20 cm).
(3) Correct: each layer is rodded evenly 25 times.
(4) Correct: the slump is measured in units of 0.5 cm (the drop at the center of the concrete after the cone is lifted).
Vocabulary:
• スランプ試験 (すらんぷしけん): Slump test
• スランプコーン: Slump cone
• 突き棒 (つきぼう): Tamping rod
• 層 (そう): Layer
• 測定 (そくてい): Measurement'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 6 and q.correct_answer = 1;

-- No.7
update public.questions q set
  question_en = 'Which of the following statements about fresh concrete is NOT appropriate?',
  options_en = '["Consistency is the phenomenon in which part of the mixing water separates and rises to the concrete surface.", "Segregation resistance is the resistance to separation of the materials in concrete.", "Workability is the ease of the series of operations from transport to finishing.", "Laitance is a substance that rises to the concrete surface with water and settles there."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: part of the mixing water separating and rising to the surface is bleeding (ブリーディング). Consistency is the degree of resistance of fresh concrete to deformation and flow, governed mainly by the water content (evaluated by the slump).
(2) Correct: 材料分離抵抗性 is the property of resisting separation of coarse aggregate, mortar and water.
(3) Correct: workability is how easily concrete can be transported, placed, compacted and finished without segregation.
(4) Correct: laitance is a layer of fine matter that rises with the bleeding water and settles on the surface; it must be removed before the next layer is placed.
Vocabulary:
• フレッシュコンクリート: Fresh concrete
• 練混ぜ水 (ねりまぜみず): Mixing water
• 遊離 (ゆうり): Separation, being freed
• 材料分離抵抗性 (ざいりょうぶんりていこうせい): Resistance to segregation
• 沈殿 (ちんでん): Settling, sedimentation'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 7 and q.correct_answer = 0;

-- No.8
update public.questions q set
  question_en = 'Which of the following statements about fabrication and assembly of reinforcing bars is NOT appropriate?',
  options_en = '["In principle, reinforcing bars are bent at normal temperature.", "In principle, bent reinforcing bars are not bent back.", "Important intersections of reinforcing bars are tied together with spacers.", "If assembled reinforcing bars are to be exposed to the air for a long time, the bar surfaces are given anti-rust treatment."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: important intersections are tied with annealed wire of 0.8 mm or more in diameter (焼なまし鉄線) or suitable clips. A spacer (スペーサ) keeps the concrete cover, it does not tie bars.
(1) Correct: bars are in principle cold bent at normal temperature; heating can change the properties of the steel.
(2) Correct: bending back a bent bar lowers its quality, so in principle it is not done.
(4) Correct: if assembled bars are left outdoors for a long time, their surfaces need anti-rust treatment (protective coating, cement paste, etc.).
Vocabulary:
• 鉄筋 (てっきん): Reinforcing bar
• 加工 (かこう): Processing, fabrication
• 組立 (くみたて): Assembly
• 緊結 (きんけつ): Tying, fastening
• 防錆処理 (ぼうせいしょり): Rust-proofing'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 8 and q.correct_answer = 2;

-- No.9
update public.questions q set
  question_en = 'Which of the following statements about the construction of precast piles by the driving method is NOT appropriate?',
  options_en = '["For a pile group, it is better to drive from the perimeter of the group towards the center.", "The noise and vibration during construction are greater than with the inner excavation pile method.", "Piles are driven into the ground with a drop hammer, hydraulic hammer, etc.", "For driving, it is better to do trial driving, check the pile center position and angle, and then move on to full driving."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: if a pile group is driven from the outside in, the soil in the middle is compressed and the center piles are hard to drive. Drive from the CENTER outward (or from one side to the other).
(2) Correct: driving causes more noise and vibration than the 中掘り杭工法.
(3) Correct: piles are driven with a drop hammer, hydraulic hammer, etc.
(4) Correct: trial driving before full driving checks the pile center, angle and ground conditions.
Vocabulary:
• 打撃工法 (だげきこうほう): Driving method
• 既製杭 (きせいぐい): Precast pile
• 群杭 (ぐんくい): Pile group
• 騒音 (そうおん): Noise
• 振動 (しんどう): Vibration'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 9 and q.correct_answer = 0;

-- No.10
update public.questions q set
  question_en = 'Which combination of cast-in-place concrete pile "Method" and "Main equipment/material" is NOT appropriate?
[Method] [Main equipment/material]',
  options_en = '["Reverse circulation method … Bentonite slurry, casing", "Earth drill method … Casing, drilling bucket", "Shinso (deep foundation shaft) method … Rock drill, earth retaining material", "All-casing method … Casing tube, hammer grab"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Wrong: the reverse circulation method uses a stand pipe (スタンドパイプ) at the top of the hole and a rotary bit (回転ビット), and holds the wall with the pressure of CLEAR WATER (kept about 2 m or more above the groundwater level); the soil is sucked up with the water. It does not use bentonite slurry or a full-length casing.
(2) Correct: the earth drill method uses a short casing at the top, a drilling bucket and stabilizing fluid (bentonite).
(3) Correct: the shinso method digs by hand or machine, with a rock drill for rock and earth retaining material (liner plates, steel rings).
(4) Correct: the all-casing method holds the hole with casing tubes over its full length and excavates inside with a hammer grab.
Vocabulary:
• 場所打ち杭 (ばしょうちぐい): Cast-in-place pile
• ベントナイト水 (べんとないとすい): Bentonite slurry
• 深礎工法 (しんそこうほう): Shinso (deep foundation shaft) method
• 削岩機 (さくがんき): Rock drill
• 土留材 (どどめざい): Earth retaining material'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 10 and q.correct_answer = 0;

-- No.11
update public.questions q set
  question_en = 'Which of the following statements about earth retaining works is NOT appropriate?',
  options_en = '["The self-supporting earth retaining method needs no supports.", "Some strut type earth retaining methods use intermediate piles or corner braces.", "Heaving is a phenomenon in which sand spouts up when sandy ground is excavated below the groundwater level.", "Piping is a phenomenon in which boiling occurs in the shape of a pipe through weak parts of sandy soil."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: sand spouting up when sandy ground is excavated below the groundwater level is boiling (ボイリング). Heaving (ヒービング) occurs in SOFT CLAY: the weight of the soil behind the wall pushes the soil at the excavation bottom up.
(1) Correct: a self-supporting wall resists earth pressure only by its embedment, without supports (支保工); it suits shallow excavation.
(2) Correct: the strut type (切梁式) uses wales, struts, intermediate piles (中間杭) and corner braces (火打ち梁).
(4) Correct: in piping, water flows through weak parts of sandy soil and forms pipe-shaped paths where the sand boils.
Vocabulary:
• 土留め (どどめ): Earth retaining
• 支保工 (しほこう): Shoring, support
• 切梁 (きりばり): Strut
• 火打ち梁 (ひうちばり): Corner brace beam
• 砂質地盤 (さしつじばん): Sandy ground'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 11 and q.correct_answer = 2;

-- No.12
update public.questions q set
  question_en = 'The figure below shows the relationship between stress and strain for typical steel. Which of the following statements is NOT appropriate?',
  options_en = '["Point P is the maximum limit at which stress and strain are proportional.", "Point $Y_{U}$ is the maximum limit of elastic deformation.", "Point U is the point of maximum stress.", "Point B is the failure point."]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Wrong: the maximum limit of elastic deformation is point E (elastic limit, 弾性限度). Point $Y_{U}$ is the upper yield point (上降伏点).
(1) Correct: point P is the proportional limit (比例限度); up to here, stress is proportional to strain.
(3) Correct: point U is the point of maximum stress, corresponding to the tensile strength.
(4) Correct: point B is the failure point, where the steel breaks.
Vocabulary:
• 応力度 (おうりょくど): Stress (intensity)
• 比例限度 (ひれいげんど): Proportional limit
• 弾性限度 (だんせいげんど): Elastic limit
• 上降伏点 (じょうこうふくてん): Upper yield point
• 破壊点 (はかいてん): Failure point'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 12 and q.correct_answer = 1;

-- No.13
update public.questions q set
  question_en = 'Which of the following statements about welded joints of steel is appropriate?',
  options_en = '["Weld defects occur easily at the start and end of a groove weld, so a member called a scallop is provided there.", "When welding, the area near the weld line is kept wet.", "In fillet welding, back gouging is in principle carried out.", "After welding is finished, end tabs are removed by gas cutting and the marks are finished with a grinder."]'::jsonb,
  explanation_en = '(4) is the appropriate statement.
(4) Correct: end tabs are temporary pieces that move the defects at the start and end of a weld outside the member; after welding, they are gas cut and ground smooth.
(1) Wrong: the pieces placed at the start and end of a weld are end tabs (エンドタブ). A scallop is a fan-shaped cutout that keeps weld lines from crossing.
(2) Wrong: the weld area must be DRY; moisture causes blowholes and hydrogen cracking.
(3) Wrong: 裏はつり (back gouging) applies to full-penetration groove welds welded from both sides, not to fillet welds.
Vocabulary:
• 溶接 (ようせつ): Welding
• 開先溶接 (かいさきようせつ): Groove welding
• すみ肉溶接 (すみにくようせつ): Fillet welding
• 溶接欠陥 (ようせつけっかん): Weld defect
• 裏はつり (うらはつり): Back gouging'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 13 and q.correct_answer = 3;

-- No.14
update public.questions q set
  question_en = 'Which of the following statements about measures to improve the durability of concrete structures is appropriate?',
  options_en = '["As a measure against salt damage, the water-cement ratio is made as large as possible.", "As a measure against salt damage, an expansive additive is used.", "As a measure against frost damage, aggregate with high water absorption is used.", "As a measure against frost damage, an air-entraining and water-reducing agent is used."]'::jsonb,
  explanation_en = '(4) is the appropriate statement.
(4) Correct: an AE減水剤 forms tiny, evenly distributed air bubbles that relieve the expansion pressure of freezing water, and it also reduces the water content.
(1) Wrong: against salt damage, the water-cement ratio must be as SMALL as possible, so that the concrete is dense and chloride ions penetrate slowly.
(2) Wrong: an expansive additive reduces shrinkage cracks; it is not a main measure against salt damage (blast-furnace slag cement and thicker cover are usual).
(3) Wrong: aggregate with LOW water absorption must be used; highly absorbent aggregate breaks easily when it freezes.
Vocabulary:
• 耐久性 (たいきゅうせい): Durability
• 塩害 (えんがい): Salt damage
• 凍害 (とうがい): Frost damage
• 吸水率 (きゅうすいりつ): Water absorption
• AE減水剤 (エーイーげんすいざい): AE water-reducing agent'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 14 and q.correct_answer = 3;

-- No.15
update public.questions q set
  question_en = 'Which of the following statements about the construction of river levees is NOT appropriate?',
  options_en = '["In widening a levee, steps (benches) are cut to improve the bond with the old levee.", "When a levee is set back, the old levee is removed immediately after the new levee is completed.", "In widening a levee, fill is generally added to the back slope of the old levee.", "During embankment construction, a crossfall is provided across the levee body so that rainwater does not pond on or seep into it."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: a new levee needs time to settle and stabilize and for its turf to grow, so the old levee is NOT removed immediately; it is usually kept for some time (about 3 years).
(1) Correct: benching (段切り) bonds the new soil firmly to the old levee and prevents sliding at the contact surface.
(3) Correct: widening is usually done on the land side (裏法面) so that the flood flow section is not reduced.
(4) Correct: a crossfall drains rainwater quickly during construction.
Vocabulary:
• 腹付け (はらづけ): Levee widening (adding fill to the slope)
• 段切り (だんぎり): Bench cutting (into a slope)
• 引堤 (ひきてい): Setback levee
• 裏法面 (うらのりめん): Land-side slope face
• 勾配 (こうばい): Gradient, slope'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 15 and q.correct_answer = 1;

-- No.16
update public.questions q set
  question_en = 'Which of the following statements about the construction of river revetments is appropriate?',
  options_en = '["Foot protection works are built where the current strikes, etc. to prevent bed scour and protect the foundation works, etc.", "High-water revetments are built in rivers with a single cross section to protect the front slope at high water.", "The top of the revetment foundation is built higher than the planned river bed to protect it from scour.", "Where the levee slope is gentle and the flow velocity is low, slope covering works are built with masonry blocks (kenchi blocks)."]'::jsonb,
  explanation_en = '(1) is the appropriate statement.
(1) Correct: 根固工 in front of the revetment foundation prevent bed scour where the current strikes and keep the foundation and slope covering stable.
(2) Wrong: high-water revetments are used in rivers with a COMPOUND cross section (複断面) to protect the levee slope above the high-water bed during floods. In a single cross section, a levee revetment (堤防護岸) is used.
(3) Wrong: the top of the foundation must be LOWER than the planned river bed (allowing for the scour depth) so that it is not undermined.
(4) Wrong: gentle slopes with slow flow use flat blocks or connected blocks (平板ブロック); 間知ブロック are for steep slopes with fast flow.
Vocabulary:
• 護岸 (ごがん): Revetment, bank protection
• 根固工 (ねがためこう): Foot protection works
• 洗掘 (せんくつ): Scouring
• 天端 (てんば): Crown (top)
• 法覆工 (のりおおいこう): Slope covering works'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 16 and q.correct_answer = 0;

-- No.17
update public.questions q set
  question_en = 'Which of the following statements about sabo dams is NOT appropriate?',
  options_en = '["The wings do not let floods overflow and are made strong against the impact of debris, etc. flowing down.", "When the foundation ground is bedrock, the dam foundation is usually embedded 0.5 m or more.", "Front apron protection works are structures that prevent scouring of the area in front of the dam by water falling over the main dam.", "The downstream slope of the main dam body is generally about 1:0.2."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: in bedrock, the embedment is usually 1 m or more; in sand and gravel, usually 2 m or more.
(1) Correct: the wings are designed so that floods do not overflow them and to withstand the impact of rocks and driftwood.
(3) Correct: 前庭保護工 (sub-dam, apron, etc.) prevent the falling water from scouring the foot of the dam.
(4) Correct: the downstream slope is steep, about 1:0.2, so that falling debris does not hit the dam face.
Vocabulary:
• 砂防えん堤 (さぼうえんてい): Sabo dam
• 袖 (そで): Dam wing
• 根入れ (ねいれ): Embedment depth
• 前庭保護工 (ぜんていほごこう): Front apron protection works
• 岩盤 (がんばん): Bedrock'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 17 and q.correct_answer = 1;

-- No.18
update public.questions q set
  question_en = 'Which of the following statements about landslide prevention works is appropriate?',
  options_en = '["Pile works in principle insert piles in the slope at the head of the moving landslide block to raise the stability of the slope.", "Catchment well works collect groundwater with a well and drainage borings, etc., and in principle drain it by pump.", "Horizontal boring works drill towards the aquifer, based on groundwater surveys, etc., to remove groundwater.", "Soil removal works remove the unstable soil mass at the toe of the landslide to reduce the sliding force of the soil mass."]'::jsonb,
  explanation_en = '(3) is the appropriate statement.
(3) Correct: horizontal borings into the aquifer lower the groundwater level and reduce pore water pressure.
(1) Wrong: piles are usually placed from the middle to the lower part of the landslide block, where good resistance is obtained, not at the head.
(2) Wrong: water in a catchment well is in principle drained by GRAVITY through drainage borings, not by pump.
(4) Wrong: soil is removed at the HEAD of the landslide to reduce the sliding force; the toe needs a counterweight fill (押え盛土).
Vocabulary:
• 地すべり (じすべり): Landslide
• 杭工 (くいこう): Pile works
• 集水井工 (しゅうすいせいこう): Drainage well works
• 帯水層 (たいすいそう): Aquifer
• 排土工 (はいどこう): Soil removal works'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 18 and q.correct_answer = 2;

-- No.19
update public.questions q set
  question_en = 'Which of the following statements about the construction of the upper base course for asphalt road pavement is NOT appropriate?',
  options_en = '["For a mechanically stabilized (graded) base, the standard finished thickness of one layer is 15 cm or less.", "Hot asphalt-stabilized base material is generally spread with a motor grader.", "For a cement-stabilized base, the standard finished thickness of one layer is 10 to 20 cm.", "Lime-stabilized base material is compacted slightly wetter than the optimum water content."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: hot asphalt-stabilized material is usually spread with an asphalt finisher (アスファルトフィニッシャ), not a motor grader.
(1) Correct: a graded base has a finished thickness of 15 cm or less per layer (up to 20 cm with a vibratory roller).
(3) Correct: a cement-stabilized base has a finished thickness of 10–20 cm per layer.
(4) Correct: a lime-stabilized base is best compacted slightly wetter than the optimum water content.
Vocabulary:
• 上層路盤 (じょうそうろばん): Upper base course
• 粒度調整 (りゅうどちょうせい): Grading adjustment
• 敷均し (しきならし): Spreading
• 石灰安定処理 (せっかいあんていしょり): Lime stabilization
• 最適含水比 (さいてきがんすいひ): Optimum water content'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 19 and q.correct_answer = 1;

-- No.20
update public.questions q set
  question_en = 'Which of the following statements about laying asphalt mixture for asphalt road pavement is NOT appropriate?',
  options_en = '["When the air temperature is 5℃ or lower, work is done after confirming that the specified degree of compaction can be obtained.", "The temperature of the mixture during spreading is generally kept from falling below 110℃.", "The initial rolling temperature is generally 90 to 100℃.", "After rolling, the road is generally opened to traffic once the pavement surface temperature is 50℃ or lower."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: the initial rolling (初転圧) temperature is generally 110–140℃. 70–90℃ is the temperature at which secondary rolling finishes.
(1) Correct: at 5℃ or lower, the mixture cools fast, so first confirm that the specified compaction can be reached.
(2) Correct: the spreading temperature is generally not below 110℃.
(4) Correct: opening at 50℃ or lower prevents early rutting.
Vocabulary:
• 混合物 (こんごうぶつ): Mixture
• 初転圧 (しょてんあつ): Initial rolling
• 締固め度 (しめかためど): Degree of compaction
• 下回る (したまわる): To fall below
• 交通開放 (こうつうかいほう): Opening to traffic'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 20 and q.correct_answer = 2;

-- No.21
update public.questions q set
  question_en = 'Which of the following statements about damage to asphalt road pavement is NOT appropriate?',
  options_en = '["Settlement rutting is caused by settlement of the subgrade and subbase.", "Linear cracks are long longitudinal or transverse cracks that occur at pavement joints.", "Alligator (tortoise-shell) cracks are caused by reduced bearing capacity of the subgrade and subbase.", "Flow rutting is unevenness in the longitudinal direction of the road with a relatively long wavelength."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: flow rutting is a depression across the road (TRANSVERSE direction) along the wheel paths, caused by plastic flow of the asphalt mixture at high temperature. Long-wavelength unevenness along the road is longitudinal unevenness (縦断方向の凹凸).
(1) Correct: when the subgrade and subbase settle, the wheel paths sink.
(2) Correct: linear cracks run along or across the road, often at construction joints.
(3) Correct: alligator cracks show that the bearing capacity of the subgrade/subbase has dropped (or that the pavement is fatigued).
Vocabulary:
• 破損 (はそん): Damage
• わだち掘れ (わだちぼれ): Rutting
• ひび割れ (ひびわれ): Crack
• 亀甲状 (きっこうじょう): Alligator pattern
• 支持力 (しじりょく): Bearing capacity'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 21 and q.correct_answer = 3;

-- No.22
update public.questions q set
  question_en = 'Which of the following statements about concrete road pavement is NOT appropriate?',
  options_en = '["Ordinary concrete pavement expands and contracts with temperature changes, so it needs joints.", "Concrete pavement supports traffic loads mainly by the tensile resistance of concrete.", "Ordinary concrete pavement needs a long curing period and partial repair is difficult.", "Concrete pavement is more durable than asphalt pavement."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: the concrete slab supports traffic loads mainly by its BENDING resistance (曲げ抵抗); it is therefore called rigid pavement (剛性舗装).
(1) Correct: joints are needed to limit thermal cracks.
(3) Correct: the concrete must reach sufficient strength first, and once hard it is difficult to repair locally.
(4) Correct: it lasts longer than asphalt pavement and ruts little.
Vocabulary:
• 舗装 (ほそう): Pavement
• 目地 (めじ): Joint
• 曲げ抵抗 (まげていこう): Bending resistance
• 養生期間 (ようじょうきかん): Curing period
• 耐久性 (たいきゅうせい): Durability'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 22 and q.correct_answer = 1;

-- No.23
update public.questions q set
  question_en = 'Which of the following statements about dam construction is NOT appropriate?',
  options_en = '["River diversion works divert the river flow during construction so that the main dam works can be done reliably and easily.", "For excavating the foundation of the main dam, the breaker method by blasting, which can cope with mass excavation, is generally used.", "For foundation treatment of a concrete gravity dam, consolidation grouting and curtain grouting are generally carried out.", "In the RCD method, concrete is generally hauled by dump truck, spread by bulldozer and compacted with vibratory rollers, etc."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: mass excavation of the foundation generally uses the bench cut method (ベンチカット工法) with blasting. A breaker is a mechanical method, not blasting, and does not suit mass excavation.
(1) Correct: 転流工 (river diversion) keeps the work area dry.
(3) Correct: consolidation grouting improves the shallow foundation, and curtain grouting forms a cutoff against seepage.
(4) Correct: RCD uses very stiff concrete hauled by dump truck, spread by bulldozer and compacted by vibratory roller.
Vocabulary:
• 転流工 (てんりゅうこう): River diversion works
• 迂回 (うかい): Detour, diversion
• 掘削 (くっさく): Excavation
• 爆破掘削 (ばくはくっさく): Excavation by blasting
• 基礎処理 (きそしょり): Foundation treatment'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 23 and q.correct_answer = 1;

-- No.24
update public.questions q set
  question_en = 'Which of the following statements about supports in the mountain tunneling method is NOT appropriate?',
  options_en = '["Rock bolts fix loosened rock to unloosened ground and prevent it from falling, etc.", "Shotcrete is sprayed so as to remove the unevenness of the ground surface.", "Supports are installed to prevent rock and soil from collapsing and to ensure safe work.", "Steel arch supports are erected before the primary shotcrete is applied."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: steel arch supports are erected AFTER the primary shotcrete (一次吹付け); more shotcrete is then applied to make them one unit.
(1) Correct: rock bolts "hang" loosened rock from the intact ground.
(2) Correct: a smooth shotcrete surface avoids stress concentration and helps the installation of the waterproofing sheet.
(3) Correct: this is the basic purpose of tunnel supports.
Vocabulary:
• 支保工 (しほこう): Shoring, support
• 地山 (じやま): Natural ground
• 吹付けコンクリート (ふきつけコンクリート): Shotcrete
• 凹凸 (おうとつ): Unevenness
• 建て込む (たてこむ): To erect in position'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 24 and q.correct_answer = 3;

-- No.25
update public.questions q set
  question_en = 'Which of the following statements about wave-dissipating works with concrete armor units for coastal levees is NOT appropriate?',
  options_en = '["Concrete armor units reduce wave energy as the waves pass between the blocks.", "Concrete armor units are often used for coastal erosion control as well as for wave-dissipating works of coastal levees.", "Uniform placement arranges the blocks regularly, looks neat and is stable, and the blocks can be set without trouble even if the leveled rubble surface is uneven.", "Randomly placed blocks settle each time they receive high waves in stormy weather, gradually interlock better and become stable."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: uniform placement (層積み) needs a FLAT leveled rubble surface; on an uneven surface the blocks are hard to set correctly. Random placement (乱積み) is less affected by unevenness.
(1) Correct: waves lose energy as they pass through the gaps between the blocks.
(2) Correct: armor units are also used for detached breakwaters, groins, etc. to control coastal erosion.
(4) Correct: random placement is less stable at first, but the blocks settle and interlock under repeated waves.
Vocabulary:
• 消波工 (しょうはこう): Wave-dissipating works
• 異形 (いけい): Irregular shape
• 層積み (そうづみ): Layered placement
• 乱積み (らんづみ): Random placement
• 捨石 (すていし): Rubble stone'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 25 and q.correct_answer = 2;

-- No.26
update public.questions q set
  question_en = 'Which of the following statements about grab dredging is appropriate?',
  options_en = '["A grab dredger cannot be used for dredging in front of structures such as quay walls or in narrow places.", "The standard fleet for a non-self-propelled grab dredger consists of 2 vessels: the grab dredger and a hopper barge.", "Overdredging is necessary to finish the planned dredging area to a constant water depth.", "An echo sounder cannot be used for the as-built survey after dredging."]'::jsonb,
  explanation_en = '(3) is the appropriate statement.
(3) Correct: a grab bucket does not leave a perfectly flat bottom, so extra dredging (余掘り) is needed for the whole area to reach the planned depth.
(1) Wrong: a grab dredger is well suited to dredging in front of quay walls and in narrow places.
(2) Wrong: a non-self-propelled fleet also needs a tugboat (引船), an anchor handling boat, etc., not just 2 vessels.
(4) Wrong: an echo sounder (音響測深機) is normally used for the survey after dredging.
Vocabulary:
• 浚渫 (しゅんせつ): Dredging
• 非航式 (ひこうしき): Non-self-propelled type
• 土運船 (どうんせん): Soil barge
• 余掘り (よぼり): Overbreak
• 音響測深機 (おんきょうそくしんき): Echo sounder'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 26 and q.correct_answer = 2;

-- No.27
update public.questions q set
  question_en = 'Which of the following statements about points to note in constructing the track bed and roadbed in railway works is NOT appropriate?',
  options_en = '["A ballast track bed is inexpensive and easy to build and maintain, but the track needs regular adjustment and repair.", "For a ballast track bed, crushed stone with good wear resistance and a small unit weight and angle of shear resistance is selected.", "The roadbed supports the track; it must be strong enough and have suitable elasticity, and drainage must be considered.", "Depending on the material used, roadbeds include reinforced roadbeds of graded crushed stone and earth roadbeds of good soil."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: ballast must have a LARGE unit weight and angle of shear resistance (internal friction) so that the track is stable.
(1) Correct: a ballast track bed is cheap and easy to maintain but deforms easily, so it needs regular adjustment.
(3) Correct: the roadbed must be strong enough, suitably elastic and well drained.
(4) Correct: there are reinforced roadbeds (強化路盤) and earth roadbeds (土路盤).
Vocabulary:
• 道床 (どうしょう): Ballast bed
• 軌道 (きどう): Track
• 耐摩耗性 (たいまもうせい): Wear resistance
• せん断抵抗角 (せんだんていこうかく): Angle of shear resistance
• 強化路盤 (きょうかろばん): Reinforced roadbed'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 27 and q.correct_answer = 1;

-- No.28
update public.questions q set
  question_en = 'Which of the following statements about the safety organization for work on or close to operating railway lines (conventional lines) is NOT appropriate?',
  options_en = '["A dedicated train lookout must be assigned to each work site.", "A dedicated work supervisor must be assigned full-time to each work site.", "A dedicated person responsible for track work must be assigned to each work site.", "A dedicated track work supervisor must be assigned full-time to each work site."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: a dedicated 軌道作業責任者 (person responsible for track work) is assigned to each WORK GROUP (作業集団ごと), not to each work site.
(1) Correct: a dedicated train lookout is assigned to each work site.
(2) Correct: a dedicated 工事管理者 is assigned full-time to each work site.
(4) Correct: a dedicated 軌道工事管理者 is also assigned full-time to each work site.
Vocabulary:
• 営業線 (えいぎょうせん): Operating line
• 列車見張員 (れっしゃみはりいん): Train lookout
• 専任 (せんにん): Dedicated, full-time
• 軌道作業責任者 (きどうさぎょうせきにんしゃ): Person responsible for track work
• 常時配置 (じょうじはいち): Stationed at all times'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 28 and q.correct_answer = 2;

-- No.29
update public.questions q set
  question_en = 'Which of the following statements about the shield tunneling method is NOT appropriate?',
  options_en = '["The shield tunneling method is used for sewer works, subway works, etc. in cities where the open-cut method is difficult.", "After the shield advances, mortar, etc. is injected around the outside of the segments to prevent loosening and settlement of the ground.", "The hood section of the shield has the cutting machinery that excavates the tunnel.", "In a closed-type shield, the girder section and tail section are separated by a bulkhead."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: a closed-type shield has the bulkhead (隔壁) between the HOOD section (フード部) and the GIRDER section (ガーダー部), forming a chamber for soil or slurry at the face.
(1) Correct: the shield method suits cities because the road surface is not opened up.
(2) Correct: backfill grouting (裏込め注入) fills the gap behind the lining and prevents settlement.
(3) Correct: the hood section is at the face, where the cutting mechanism is placed.
Vocabulary:
• 開削工法 (かいさくこうほう): Cut-and-cover method
• 掘進 (くっしん): Driving, advancing (a tunnel)
• セグメント: Segment (tunnel lining)
• 隔壁 (かくへき): Partition wall, bulkhead
• 密閉型 (みっぺいがた): Closed type'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 29 and q.correct_answer = 3;

-- No.30
update public.questions q set
  question_en = 'Which of the following statements about laying water supply pipes is appropriate?',
  options_en = '["When steel pipes are transported, they are supported at the unpainted parts of the pipe ends with padding in between.", "Pipes are in principle laid from high places to low places.", "Ductile iron pipes are installed with the marks showing the pipe diameter and year facing down.", "As a standard, both straight cast iron pipes and fittings are cut with a cutting machine."]'::jsonb,
  explanation_en = '(1) is the appropriate statement.
(1) Correct: supporting the unpainted pipe ends with padding avoids damaging the coating.
(2) Wrong: pipes are in principle laid from LOW places to high places.
(3) Wrong: the marks for the diameter and year of manufacture must face UP so that they can be checked.
(4) Wrong: only straight pipes are cut with a cutting machine; fittings (異形管) must not be cut.
Vocabulary:
• 布設 (ふせつ): Laying (pipes)
• 非塗装部分 (ひとそうぶぶん): Unpainted part
• 当て材 (あてざい): Padding material
• ダクタイル鋳鉄管 (ダクタイルちゅうてつかん): Ductile iron pipe
• 異形管 (いけいかん): Fitting (special pipe)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 30 and q.correct_answer = 0;

-- No.31
update public.questions q set
  question_en = 'Which combination of joint names for イ to ハ of the centrifugal reinforced concrete sewer pipes (Hume pipes) shown below is appropriate?',
  options_en = '["イ: Collar joint　ロ: Rebated joint (inro joint)　ハ: Socket joint", "イ: Rebated joint (inro joint)　ロ: Socket joint　ハ: Collar joint", "イ: Socket joint　ロ: Collar joint　ハ: Rebated joint (inro joint)", "イ: Rebated joint (inro joint)　ロ: Collar joint　ハ: Socket joint"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Correct: (イ) the two pipe ends are stepped and fit into each other → いんろう; (ロ) a short ring wraps the outside of the joint → カラー; (ハ) one flared pipe end receives the end of the other pipe → ソケット.
(1) Wrong: (イ) has no collar outside, and (ロ) is not a rebated joint.
(2) Wrong: (ロ) has no flared end, so it is not a socket joint; (ハ) is not a collar joint.
(3) Wrong: (イ) is not a socket joint, and (ハ) is not a rebated joint.
Vocabulary:
• 遠心力鉄筋コンクリート管 (えんしんりょくてっきんコンクリートかん): Centrifugal reinforced concrete pipe
• 継手 (つぎて): Joint
• いんろう継手 (いんろうつぎて): Spigot-and-socket (inro) joint
• ソケット継手 (ソケットつぎて): Socket joint
• 目地 (めじ): Joint'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 31 and q.correct_answer = 3;

-- No.32
update public.questions q set
  question_en = 'Under the Labor Standards Act, which of the following statements about wages is INCORRECT?',
  options_en = '["Wages mean everything that an employer pays to a worker as compensation for labor.", "A person with parental authority over a minor, or the minor''s guardian, may receive the minor''s wages on their behalf.", "Minimum standards for wages are governed by the Minimum Wages Act.", "In principle, wages must be paid in currency, directly to the worker and in full."]'::jsonb,
  explanation_en = '(2) is the INCORRECT statement.
(2) Wrong: under Art. 59 of the Labor Standards Act, a minor may claim wages independently; a person with parental authority (親権者) or a guardian (後見人) must NOT receive the minor''s wages on their behalf.
(1) Correct: Art. 11 defines wages as everything (whether called wage, allowance, bonus, etc.) paid by the employer to the worker as compensation for labor (労働の対償).
(3) Correct: Art. 28: minimum wage standards are governed by the Minimum Wages Act.
(4) Correct: Art. 24, the 5 principles of wage payment: in currency (通貨払い), directly (直接払い), in full (全額払い), at least once a month, on a fixed date.
Vocabulary:
• 賃金 (ちんぎん): Wages
• 対償 (たいしょう): Remuneration
• 親権者 (しんけんしゃ): Person with parental authority
• 後見人 (こうけんにん): Guardian
• 通貨 (つうか): Currency'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 32 and q.correct_answer = 1;

-- No.33
update public.questions q set
  question_en = 'Under the Labor Standards Act, which of the following statements about accident compensation is INCORRECT?',
  options_en = '["When a worker falls ill in the course of duty, the employer must subsidize part of the necessary medical treatment costs.", "The right to receive compensation when a worker is injured or falls ill in the course of duty must not be seized.", "When a worker injured in the course of duty has recovered but a physical disability remains, the employer must pay disability compensation according to its degree.", "When a worker dies in the course of duty, the employer must pay compensation to the surviving family."]'::jsonb,
  explanation_en = '(1) is the INCORRECT statement.
(1) Wrong: under Art. 75 (療養補償), the employer must provide the necessary medical treatment at its own expense or bear ALL the necessary costs, not just "subsidize part" of them.
(2) Correct: Art. 83, paragraph 2: the right to compensation must not be transferred or seized (差し押さえ).
(3) Correct: Art. 77: disability compensation (障害補償) according to the degree of disability remaining after recovery.
(4) Correct: Art. 79: compensation to the surviving family (遺族補償) when a worker dies in the course of duty.
Vocabulary:
• 災害補償 (さいがいほしょう): Accident compensation
• 療養 (りょうよう): Medical treatment
• 疾病 (しっぺい): Illness
• 差し押さえ (さしおさえ): Seizure
• 遺族 (いぞく): Surviving family'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 33 and q.correct_answer = 0;

-- No.34
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which of the following does NOT require the employer to appoint an operations chief who has completed a skill training course?',
  options_en = '["Erecting the superstructure of a concrete bridge 3 m in height", "Assembling or dismantling formwork supports", "Excavation of natural ground with an excavation face 2 m or more in height", "Installing or removing struts or wales of earth retaining supports"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Not required: under Art. 6 of the Enforcement Order, erecting, dismantling or modifying the superstructure of a concrete bridge requires a 作業主任者 only when its height is 5 m or more or the span is 30 m or more. A height of 3 m is outside this.
(2) Required: assembling or dismantling formwork supports (型枠支保工) → 型枠支保工の組立て等作業主任者.
(3) Required: excavating natural ground with a face 2 m or more high → 地山の掘削作業主任者.
(4) Required: installing or removing struts and wales of earth retaining supports (土止め支保工) → 土止め支保工作業主任者.
Vocabulary:
• 作業主任者 (さぎょうしゅにんしゃ): Operations chief
• 技能講習 (ぎのうこうしゅう): Skill training course
• 型枠支保工 (かたわくしほこう): Formwork shoring
• 地山 (じやま): Natural ground
• 腹起こし (はらおこし): Wale'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 34 and q.correct_answer = 0;

-- No.35
update public.questions q set
  question_en = 'Which of the following statements about the Construction Business Act is INCORRECT?',
  options_en = '["A constructor must endeavor to train and secure workers for construction work and to secure other construction techniques.", "When concluding a contract, a constructor makes an estimate with a breakdown of material costs, labor costs, etc. for each type of work.", "Construction business means the business of undertaking the completion of construction work, whether as a prime contractor, subcontractor or under any other name.", "When carrying out contracted work, a constructor must assign a chief engineer in charge of the accounting management of the construction work."]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Wrong: under Art. 26 and Art. 26-4, the chief engineer (主任技術者) is in charge of the TECHNICAL management (技術上の管理) of the work (construction plan, schedule and quality control, technical guidance, etc.), not of accounting management (経理上の管理).
(1) Correct: Art. 25-27: a constructor must endeavor to train and secure workers and construction techniques.
(2) Correct: Art. 20, paragraph 1: estimates are made with a breakdown of material costs, labor costs, etc. for each type of work.
(3) Correct: Art. 2, paragraph 2: definition of construction business.
Vocabulary:
• 主任技術者 (しゅにんぎじゅつしゃ): Chief engineer
• 請負契約 (うけおいけいやく): Contract for work
• 見積り (みつもり): Estimate, quotation
• 元請 (もとうけ): Prime contractor
• 下請 (したうけ): Subcontractor'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 35 and q.correct_answer = 3;

-- No.36
update public.questions q set
  question_en = 'When a structure, object or facility is to be installed on a road and the road is to be used continuously, which of the following must be stated in the application submitted for permission from the road administrator?',
  options_en = '["Construction system chart", "Construction business license number", "Name of the chief engineer", "Method of carrying out the work"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Correct: Art. 32, paragraph 2 of the Road Act (道路法) requires the application for road occupancy to state the purpose, period and place of occupancy, the structure of the object or facility, the method of carrying out the work (工事実施の方法), the time of the work and the method of restoring the road.
(1) Wrong: the 施工体系図 is a requirement of the Construction Business Act, not an item of the road occupancy application.
(2) Wrong: the construction business license number is not a required item.
(3) Wrong: the name of the chief engineer is not a required item.
Vocabulary:
• 道路管理者 (どうろかんりしゃ): Road administrator
• 占用 (せんよう): Occupancy
• 申請書 (しんせいしょ): Application form
• 工作物 (こうさくぶつ): Structure
• 施工体系図 (せこうたいけいず): Construction system chart'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 36 and q.correct_answer = 3;

-- No.37
update public.questions q set
  question_en = 'Which of the following statements about the River Act is INCORRECT?',
  options_en = '["In principle, the rivers administered by prefectural governors include rivers under mutatis mutandis application (junyo rivers) in addition to class B rivers.", "The river area includes the area between the levees and the area of land that is the site of river administration facilities.", "A river under the River Act includes river administration facilities such as dams, weirs, sluice gates, groundsills, levees and revetments.", "The purposes of the River Act include improving and conserving the river environment in addition to flood control and water use."]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Wrong: class A rivers (一級河川) are administered by the Minister of Land, Infrastructure, Transport and Tourism, and class B rivers (二級河川) by prefectural governors, but 準用河川 are administered by the mayors of municipalities (市町村長) (Art. 100).
(2) Correct: Art. 6: the river area includes the land where water flows continuously, the area between the levees (堤外地) and the sites of river administration facilities.
(3) Correct: Art. 3: rivers include river administration facilities (dams, weirs, sluice gates, levees, revetments, groundsills, etc.).
(4) Correct: Art. 1: the purposes are preventing flood damage, proper use of river water, and improving and conserving the river environment (added in 1997).
Vocabulary:
• 河川区域 (かせんくいき): River area
• 準用河川 (じゅんようかせん): River to which the River Act applies mutatis mutandis
• 堤防 (ていぼう): Levee
• 護岸 (ごがん): Revetment, bank protection
• 河川管理施設 (かせんかんりしせつ): River management facility'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 37 and q.correct_answer = 0;

-- No.38
update public.questions q set
  question_en = 'Under the Building Standards Act, which of the following is NOT building equipment?',
  options_en = '["Chimney", "Drainage equipment", "Stairs", "Heating and cooling equipment"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Not included: stairs (階段) are a principal building part (主要構造部, Art. 2, item 5), not building equipment.
(1), (2), (4) Included: Art. 2, item 3 of the Building Standards Act defines 建築設備 as equipment installed in a building for electricity, gas, water supply, drainage (排水), ventilation, heating, cooling (冷暖房), fire extinguishing, smoke exhaust or sewage treatment (浄化槽), as well as chimneys (煙突), elevators and lightning rods (避雷針).
Vocabulary:
• 建築設備 (けんちくせつび): Building equipment
• 煙突 (えんとつ): Chimney
• 排水 (はいすい): Drainage
• 階段 (かいだん): Stairs
• 冷暖房 (れいだんぼう): Heating and cooling'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 38 and q.correct_answer = 2;

-- No.39
update public.questions q set
  question_en = 'Under the Explosives Control Act, which of the following statements about the handling of explosives is INCORRECT?',
  options_en = '["When a person who handles explosives loses, or has stolen, explosives they own or possess, a transfer permit, an acquisition permit or a transport certificate, they must report this to the prefectural governor without delay.", "A person who intends to set up or relocate an explosives magazine or change its equipment must, in principle, obtain permission from the prefectural governor.", "A person who intends to transfer or acquire explosives must, in principle, obtain permission from the prefectural governor.", "A person who intends to dispose of explosives must, in principle, obtain permission from the prefectural governor as specified by Ordinance of the Ministry of Economy, Trade and Industry."]'::jsonb,
  explanation_en = '(1) is the INCORRECT statement.
(1) Wrong: under Art. 46, the loss or theft of explosives, transfer/acquisition permits or transport certificates must be reported without delay to a POLICE OFFICER (警察官) or COAST GUARD OFFICER (海上保安官), not the prefectural governor.
(2) Correct: Art. 12: building or relocating a magazine or changing its equipment requires permission from the prefectural governor.
(3) Correct: Art. 17: transferring or acquiring explosives requires permission from the prefectural governor.
(4) Correct: Art. 27: disposing of explosives requires permission from the prefectural governor as specified by Ordinance of the Ministry of Economy, Trade and Industry.
Vocabulary:
• 火薬類 (かやくるい): Explosives
• 火薬庫 (かやくこ): Explosives magazine
• 紛失 (ふんしつ): Loss
• 盗取 (とうしゅ): Theft
• 廃棄 (はいき): Disposal'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 39 and q.correct_answer = 0;

-- No.40
update public.questions q set
  question_en = 'Under the Noise Regulation Act, who designates the areas where the living environment of residents needs to be protected?',
  options_en = '["The Minister of the Environment", "The Minister of Land, Infrastructure, Transport and Tourism", "The mayor of a town or village", "The prefectural governor or the mayor of a city"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Correct: Art. 3 of the Noise Regulation Act: the prefectural governor (都道府県知事), or the mayor (市長) for a city, designates the areas where residents must be protected from noise (指定地域).
(1) Wrong: the Minister of the Environment sets the noise standards but does not designate the areas.
(2) Wrong: the Minister of Land, Infrastructure, Transport and Tourism has no such authority.
(3) Wrong: the mayor of a town or village (町村長) receives notifications of 特定建設作業 but does not designate the areas.
Vocabulary:
• 騒音規制法 (そうおんきせいほう): Noise Regulation Act
• 生活環境 (せいかつかんきょう): Living environment
• 保全 (ほぜん): Conservation
• 指定 (してい): Designation
• 都道府県知事 (とどうふけんちじ): Prefectural governor'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 40 and q.correct_answer = 3;

-- No.41
update public.questions q set
  question_en = 'Under the Vibration Regulation Act, which of the following is NOT an item to be notified by a person who intends to carry out specified construction work in a designated area?',
  options_en = '["A sketch map of the vicinity of the specified construction work site", "The period of the specified construction work", "The method of preventing vibration from the specified construction work", "The construction organization table of the specified construction work site"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Not included: the construction organization table (施工体制表) is not an item to be notified under the Vibration Regulation Act.
(1), (2), (3) Included: under Art. 14, at least 7 days before the start, the mayor of the municipality must be notified of the name and address, the purpose of the works, the type of work, the place and period (実施期間), the vibration prevention measures (振動防止対策の方法), etc., with a sketch map of the vicinity of the site (見取り図) and the work schedule attached.
Vocabulary:
• 振動規制法 (しんどうきせいほう): Vibration Regulation Act
• 特定建設作業 (とくていけんせつさぎょう): Specified construction work
• 見取り図 (みとりず): Sketch map
• 実施期間 (じっしきかん): Implementation period
• 届け出 (とどけで): Notification'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 41 and q.correct_answer = 3;

-- No.42
update public.questions q set
  question_en = 'Under the Act on Port Regulations, which of the following statements about applications for permission is INCORRECT?',
  options_en = '["A vessel that intends to transport dangerous goods in a specified port or near its boundary must obtain permission from the Captain of the Port.", "A vessel that intends to load, transship or unload dangerous goods in a specified port must notify the Captain of the Port.", "A person who intends to repair a vessel other than a small vessel (kitei, etc.) in a specified port must notify the Captain of the Port.", "A person who intends to carry out construction or other work in a specified port or near its boundary must obtain permission from the Captain of the Port."]'::jsonb,
  explanation_en = '(2) is the INCORRECT statement.
(2) Wrong: under Art. 22, loading (積込), transshipping (積替) or unloading (荷卸) dangerous goods in a specified port requires PERMISSION (許可) from the Captain of the Port, not just notification (届出).
(1) Correct: Art. 22: transporting dangerous goods in a specified port or near its boundary requires permission from the Captain of the Port.
(3) Correct: Art. 25: repairing or laying up (係船) a vessel other than a small vessel in a specified port only requires notification.
(4) Correct: Art. 31: construction or other work in a specified port or near its boundary requires permission from the Captain of the Port.
Vocabulary:
• 港長 (こうちょう): Captain of the Port
• 特定港 (とくていこう): Specified port
• 危険物 (きけんぶつ): Dangerous goods
• 荷卸 (におろし): Unloading
• 修繕 (しゅうぜん): Repair'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 42 and q.correct_answer = 1;

-- No.43
update public.questions q set
  question_en = 'In the closed traverse survey results in the table below, when the azimuth of line AB is 182°50′39″, which is the azimuth of line BC?',
  options_en = '["102°51′5″", "102°53′7″", "102°55′10″", "102°57′13″"]'::jsonb,
  explanation_en = 'Correct answer: (4).
Check the angular closure: the interior angles of a pentagon total (5 − 2) × 180° = 540°. The sum of the 5 observed angles is 115°54′38″ + 100°6′34″ + 112°33′39″ + 108°45′25″ + 102°39′44″ = 540°0′0″ → no angular error, so the observed angles are used as they are.
Azimuth of BA (reverse of AB) = 182°50′39″ − 180° = 2°50′39″ (almost north).
At B, turning clockwise from the direction BA by the interior angle ∠B = 100°6′34″ gives the direction BC:
Azimuth of BC = 2°50′39″ + 100°6′34″ = 102°57′13″.
(4) Correct: 102°57′13″.
(1), (2), (3) Wrong: 102°51′5″, 102°53′7″ and 102°55′10″ come from calculation errors (mistakes in adding or subtracting minutes and seconds, or needless angle corrections).
Vocabulary:
• 閉合トラバース (へいごうトラバース): Closed traverse
• 方位角 (ほういかく): Azimuth
• 観測角 (かんそくかく): Observed angle
• 測線 (そくせん): Survey line
• 磁北 (じほく): Magnetic north'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 43 and q.correct_answer = 3;

-- No.44
update public.questions q set
  question_en = 'Which of the following statements about the Standard Terms and Conditions of Contract for Public Works is INCORRECT?',
  options_en = '["Design documents mean the drawings, specifications, contract document, site explanation document and written answers to questions on the site explanation.", "The site representative is the responsible person who performs duties on behalf of the company that concluded the contract.", "The site representative, supervising engineer, etc. and specialist engineer may be the same person.", "In the completion inspection, the client may destroy the work object to the minimum extent for inspection."]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Wrong: under Art. 1 of the standard terms, the 設計図書 are the drawings (図面), specifications (仕様書), site explanation document (現場説明書) and written answers to questions (質問回答書). The contract document (契約書) is NOT part of the design documents.
(2) Correct: the 現場代理人 is stationed at the site and runs and manages it on behalf of the contractor.
(3) Correct: Art. 10 allows the 現場代理人, 監理技術者等 and 専門技術者 to be the same person.
(4) Correct: when necessary, the client may, after giving the contractor the reason, destroy the work to the minimum extent for inspection (at the contractor''s expense).
Vocabulary:
• 約款 (やっかん): Terms and conditions
• 設計図書 (せっけいとしょ): Design documents
• 現場代理人 (げんばだいりにん): Site representative
• 兼ねる (かねる): To serve concurrently
• 完成検査 (かんせいけんさ): Completion inspection'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 44 and q.correct_answer = 0;

-- No.45
update public.questions q set
  question_en = 'The figure below is a cross section of a standard block masonry retaining wall. In which of the following do both combinations of part name and symbol match?',
  options_en = '["Vertical height of the wall: L1, backfill concrete: N1", "Vertical height of the wall: L2, backfill concrete: N2", "Vertical height of the wall: L1, backfill material: N1", "Vertical height of the wall: L2, backfill material: N2"]'::jsonb,
  explanation_en = 'Correct answer: (3).
• 直高 (vertical height) is the vertical distance from the top of the wall to its bottom (top of the foundation), that is, L1, including the embedded part (根入れ). L2 only reaches the ground surface in front of the wall, so it is not the 直高.
• Behind the blocks is a thin layer of backfill concrete (裏込めコンクリート): N2. The wider outer layer of crushed stone or rubble (裏込め材) for drainage is N1.
(3) Correct: L1 = 直高, N1 = 裏込め材.
(1) Wrong: N1 is the backfill material, not the backfill concrete.
(2) Wrong: L2 is not the 直高 (although N2 is the backfill concrete).
(4) Wrong: L2 is not the 直高, and N2 is the backfill concrete, not the backfill material.
Vocabulary:
• 擁壁 (ようへき): Retaining wall
• 直高 (ちょくだか): Vertical height
• 裏込めコンクリート (うらごめコンクリート): Backfill concrete
• 裏込め材 (うらごめざい): Backfill material
• 断面図 (だんめんず): Cross-section drawing'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 45 and q.correct_answer = 2;

-- No.46
update public.questions q set
  question_en = 'Which combination of construction machine "Machine name" and "Performance indication" is appropriate?
[Machine name] [Performance indication]',
  options_en = '["Backhoe … Bucket mass (kg)", "Dump truck … Vehicle weight (t)", "Crane … Boom length (m)", "Bulldozer … Mass (t)"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Correct: a bulldozer is rated by its machine mass (t), e.g. a 21 t bulldozer.
(1) Wrong: a backhoe is rated by its bucket capacity (バケット容量, m³), e.g. 0.8 m³.
(2) Wrong: a dump truck is rated by its maximum payload (最大積載量, t), e.g. a 10 t truck.
(3) Wrong: a crane is rated by its maximum lifting load (最大つり上げ荷重, t).
Vocabulary:
• 性能表示 (せいのうひょうじ): Performance indication
• バケット容量 (バケットようりょう): Bucket capacity
• 最大積載量 (さいだいせきさいりょう): Maximum loading capacity
• 最大つり上げ荷重 (さいだいつりあげかじゅう): Maximum lifting load
• 質量 (しつりょう): Mass'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 46 and q.correct_answer = 3;

-- No.47
update public.questions q set
  question_en = 'Which of the following statements about preliminary surveys for preparing a construction plan is NOT appropriate?',
  options_en = '["To understand the neighboring environment, the surroundings of the site, nearby facilities, traffic volume, etc. are surveyed.", "To understand the contents of the work, the site office land, design documents, specifications, etc. are surveyed.", "To understand the natural conditions of the site, the geology, groundwater, spring water, etc. are surveyed.", "To understand labor, materials and equipment, the supply of labor, sources of materials and equipment, etc. are surveyed."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: the contents of the work (工事内容) are understood from the design documents, specifications and contract conditions. Land for the site office (現場事務所用地) belongs to the survey of site conditions (現場条件) / temporary facilities, not to the contents of the work.
(1) Correct: the survey of the neighboring environment covers the surroundings, nearby facilities and traffic.
(3) Correct: natural conditions include the geology, groundwater, spring water, weather, etc.
(4) Correct: the supply of labor and the sources of materials and equipment are surveyed.
Vocabulary:
• 事前調査 (じぜんちょうさ): Preliminary survey
• 施工計画 (せこうけいかく): Construction plan
• 現場事務所 (げんばじむしょ): Site office
• 湧水 (ゆうすい): Spring water, inflow
• 調達 (ちょうたつ): Procurement'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 47 and q.correct_answer = 1;

-- No.48
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which of the following statements about measures to prevent dangers to workers is INCORRECT?',
  options_en = '["When erecting a steel bridge with a span of 20 m or more, hard hats are worn to prevent dangers from flying or falling objects.", "During open excavation, hard hats are worn to prevent dangers from flying or falling objects.", "When it is difficult to provide a work platform for work at a place 2 m or more in height with a risk of falling, a safety net is stretched and fall-arrest equipment meeting performance requirements is used.", "When assembling or dismantling suspended or cantilever scaffolds, etc., facilities for safely attaching fall-arrest equipment meeting performance requirements are in principle provided, and the equipment is used."]'::jsonb,
  explanation_en = '(1) is the INCORRECT statement.
(1) Wrong: the duty to wear hard hats when erecting a steel bridge applies to a height of 5 m or more or a span (支間) of 30 m or more (Art. 517-10 of the Ordinance on Industrial Safety and Health), not 20 m.
(2) Correct: during open excavation, workers must wear hard hats against falling objects.
(3) Correct: where a work platform is difficult to provide at a height of 2 m or more → stretch a safety net (防網) and use fall-arrest equipment.
(4) Correct: when assembling or dismantling suspended or cantilever scaffolds, attachment facilities must be provided and fall-arrest equipment used.
Vocabulary:
• 支間 (しかん): Span (between supports)
• 保護帽 (ほごぼう): Hard hat
• 明り掘削 (あかりくっさく): Open excavation
• 墜落制止用器具 (ついらくせいしようきぐ): Fall-arrest equipment
• 防網 (ぼうもう): Safety net'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 48 and q.correct_answer = 0;

-- No.49
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which of the following statements about what an employer must do to prevent dangers in demolishing concrete structures 5 m or more in height is INCORRECT?',
  options_en = '["When danger is expected in carrying out the work because of bad weather such as strong wind, heavy rain or heavy snow, the work must be stopped.", "When pulling down exterior walls, columns, etc., fixed signals must be decided and made known to the workers concerned.", "When raising or lowering equipment, tools, etc., workers must be made to use lifting ropes, lifting bags, etc.", "Within the work area, an area that workers other than those concerned are permitted to enter must be clearly marked."]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Wrong: Art. 517-15 of the Ordinance on Industrial Safety and Health requires PROHIBITING entry (立入りを禁止) of workers other than those concerned into the work area, not marking an area they may enter.
(1) Correct: when bad weather causes danger, the work must be stopped.
(2) Correct: for pulling down walls and columns, signals must be set and made known to the workers concerned.
(3) Correct: tools must be raised and lowered with lifting ropes or bags so that they do not fall.
Vocabulary:
• 解体 (かいたい): Demolition
• 工作物 (こうさくぶつ): Structure
• 悪天候 (あくてんこう): Bad weather
• 引倒し (ひきたおし): Pulling down
• 立入り禁止 (たちいりきんし): No entry'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 49 and q.correct_answer = 3;

-- No.50
update public.questions q set
  question_en = 'Which combination of "Work type / quality characteristic" and "Test method" in quality control of construction works is NOT appropriate?
[Work type / quality characteristic] [Test method]',
  options_en = '["Earthwork / degree of compaction of embankment … Dry density measurement with an RI gauge", "Asphalt paving / stability … Evenness test", "Concrete work / grading of concrete aggregate … Sieve analysis test", "Earthwork / optimum water content … Soil compaction test by tamping"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Wrong: the stability (安定度) of an asphalt mixture is determined by the Marshall stability test (マーシャル安定度試験). The evenness test (平坦性試験) checks the evenness of the road surface.
(1) Correct: the degree of compaction is checked from the dry density measured with an RI (radioisotope) gauge.
(3) Correct: the grading of aggregate is determined by a sieve analysis test.
(4) Correct: the optimum water content is determined by the soil compaction test (突固め試験, similar to the Proctor test).
Vocabulary:
• 品質特性 (ひんしつとくせい): Quality characteristic
• 締固め度 (しめかためど): Degree of compaction
• 安定度 (あんていど): Stability
• 平坦性 (へいたんせい): Flatness
• 最適含水比 (さいてきがんすいひ): Optimum water content'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 50 and q.correct_answer = 1;

-- No.51
update public.questions q set
  question_en = 'Which of the following statements about the quality control of ready-mixed concrete (JIS A 5308) is NOT appropriate?',
  options_en = '["The upper limit of the slump allowed in the test results of concrete with a slump of 12 cm is 14.5 cm.", "The lower limit of the air content allowed in the test results of concrete with an air content of 5.0% is 3.5%.", "The quality control items are the mass, slump, air content and chloride content.", "The quality inspection of ready-mixed concrete is done at the unloading point."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: the quality inspection items of JIS A 5308 are the STRENGTH (強度), slump (or slump flow), air content and chloride content. Mass (質量) is not an inspection item.
(1) Correct: the tolerance for slumps of 8–18 cm is ±2.5 cm → 12 + 2.5 = 14.5 cm.
(2) Correct: the tolerance for the air content is ±1.5% → 5.0 − 1.5 = 3.5%.
(4) Correct: ready-mixed concrete is inspected at the unloading point (荷卸し地点).
Vocabulary:
• レディーミクストコンクリート: Ready-mixed concrete
• スランプ: Slump
• 空気量 (くうきりょう): Air content
• 塩化物含有量 (えんかぶつがんゆうりょう): Chloride content
• 荷卸し地点 (におろしちてん): Unloading point'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 51 and q.correct_answer = 2;

-- No.52
update public.questions q set
  question_en = 'Which of the following statements about environmental conservation measures in construction works is appropriate?',
  options_en = '["As measures against noise and vibration, lowering their absolute values and extending the period of occurrence are considered.", "As a measure against dust from earthwork such as land development, covering with asphalt is common.", "Noise can be controlled at the source, along the propagation path or at the receiving point; in construction works, measures at the receiving point are widely used.", "To prevent noise and vibration from haulage vehicles, the travel speed is limited as needed according to the road and its surroundings."]'::jsonb,
  explanation_en = '(4) is the appropriate statement.
(4) Correct: limiting the speed of haulage vehicles according to the road and neighborhood reduces noise and vibration.
(1) Wrong: the absolute values should be lowered and the period of occurrence SHORTENED (短縮), not extended.
(2) Wrong: dust from earthwork is usually controlled by sprinkling water (散水), sheets, turf, etc.; covering with asphalt is not common.
(3) Wrong: in construction works, measures at the SOURCE (発生源対策: low-noise machines and methods) are the most widely used.
Vocabulary:
• 環境保全 (かんきょうほぜん): Environmental conservation
• 騒音 (そうおん): Noise
• 振動 (しんどう): Vibration
• 発生源 (はっせいげん): Source
• 受音点 (じゅおんてん): Sound receiving point'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 52 and q.correct_answer = 3;

-- No.53
update public.questions q set
  question_en = 'Which of the following is a specified construction material under the Act on Recycling of Construction-Related Materials (Construction Recycling Act)?',
  options_en = '["Soil generated by construction", "Waste plastic", "Concrete", "Glass"]'::jsonb,
  explanation_en = 'Correct answer: (3).
The 4 types of specified construction materials under the Act are: concrete; materials made of concrete and iron; wood; asphalt concrete.
(3) Correct: concrete is a specified construction material.
(1) Wrong: soil generated by construction (建設発生土) is not waste or a specified construction material (it is a reusable resource under the Act on the Promotion of Effective Utilization of Resources).
(2) Wrong: waste plastic is not one of the 4 types.
(4) Wrong: glass is not one of the 4 types.
Vocabulary:
• 特定建設資材 (とくていけんせつしざい): Specified construction materials
• 再資源化 (さいしげんか): Recycling
• 建設発生土 (けんせつはっせいど): Soil generated by construction
• 廃プラスチック (はいプラスチック): Waste plastic
• 建設リサイクル法 (けんせつリサイクルほう): Construction Recycling Act'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 53 and q.correct_answer = 2;

-- No.54
update public.questions q set
  question_en = 'Under the Construction Business Act, how many of the four statements ① to ④ about the construction system ledger and construction system chart in public works are correct?
① When a constructor that has received an order for public works concludes a subcontract, it must prepare a construction system ledger regardless of the amount and submit a copy to the subcontractor.
② The construction system chart must be kept for 20 years from the delivery of the object of the construction work.
③ The prepared construction system chart must be displayed in a place easily visible to those concerned with the work and to the public.
④ When a subcontractor subcontracts its work further, it must notify the client of the name, etc. of the sub-subcontractor to be entered in the construction system ledger.',
  options_en = '["One", "Two", "Three", "Four"]'::jsonb,
  explanation_en = 'Correct answer: (1).
Only 1 statement (③) is correct.
① Wrong: in public works, a ledger must be prepared for any subcontract regardless of the amount, but the copy is submitted to the CLIENT (発注者), not to the subcontractor.
② Wrong: the construction system chart is one of the business documents to be kept for 10 years from delivery, not 20 years.
③ Correct: in public works, the construction system chart must be displayed where those concerned and the public can easily see it.
④ Wrong: a subcontractor that subcontracts further must notify the prime contractor that prepared the ledger (元請の特定建設業者), not the client.
Vocabulary:
• 施工体制台帳 (せこうたいせいだいちょう): Construction system ledger
• 施工体系図 (せこうたいけいず): Construction system chart
• 下請負人 (したうけおいにん): Subcontractor
• 再下請 (さいしたうけ): Sub-subcontracting
• 保存 (ほぞん): Preservation'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 54 and q.correct_answer = 0;

-- No.55
update public.questions q set
  question_en = 'Which combination of values correctly fills blanks [イ] to [ニ] in the formula below for the hourly working capacity (natural ground volume) Q ($\mathrm{m^3}$/h) when soil (cohesive soil) is hauled by dump truck?
・Hourly working capacity of the dump truck Q ($\mathrm{m^3}$/h)
$$Q = \frac{\text{［イ］} \times \text{［ロ］} \times E}{\text{［ハ］}} \times 60 = \text{［ニ］}\ \mathrm{m^3/h}$$
q: load per trip (7 $\mathrm{m^3}$)
f: soil volume conversion factor = 1/L (soil volume change ratio L = 1.25)
E: working efficiency (0.9)
Cm: cycle time (24 minutes)',
  options_en = '["イ: 24　ロ: 1.25　ハ: 7　ニ: 231.4", "イ: 7　ロ: 0.8　ハ: 24　ニ: 12.6", "イ: 24　ロ: 0.8　ハ: 7　ニ: 148.1", "イ: 7　ロ: 1.25　ハ: 24　ニ: 19.7"]'::jsonb,
  explanation_en = 'Correct answer: (2).
Hourly capacity of a dump truck: $Q = \frac{q \times f \times E}{C_m} \times 60$.
(イ) = q = 7 $\mathrm{m^3}$.
(ロ) = f = 1/L = 1/1.25 = 0.8 (converts the loose soil on the truck to the natural ground volume).
(ハ) = Cm = 24 minutes (the cycle time is the denominator; × 60 converts minutes to hours).
(ニ) = $\frac{7 \times 0.8 \times 0.9}{24} \times 60 = \frac{5.04}{24} \times 60 = 12.6\ \mathrm{m^3/h}$.
(1), (3) Wrong: Cm = 24 is in the numerator and q = 7 in the denominator, which is the wrong way round.
(4) Wrong: it uses f = L = 1.25 instead of 1/L → 7 × 1.25 × 0.9 / 24 × 60 ≈ 19.7, which is wrong.
Vocabulary:
• 作業量 (さぎょうりょう): Amount of work, output
• 地山土量 (じやまどりょう): Bank (natural ground) volume
• 積載量 (せきさいりょう): Load volume
• 土量換算係数 (どりょうかんさんけいすう): Soil volume conversion factor
• サイクルタイム: Cycle time'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 55 and q.correct_answer = 1;

-- No.56
update public.questions q set
  question_en = 'Which combination lists ALL and ONLY the appropriate statements among ① to ④ about schedule charts used for schedule control?
① Curve-type schedule charts include the bar chart, graph-type schedule chart and cumulative progress curve.
② As in Figure 1, a bar chart has the number of days on the vertical axis and shows the distance needed for the work on the horizontal axis with bars.
③ As in Figure 2, a graph-type schedule chart has the completed work or work volume ratio on the vertical axis and the number of days on the horizontal axis, and shows the progress of each work type with diagonal lines.
④ As in Figure 3, a cumulative progress curve has the progress ratio on the vertical axis and the construction period on the horizontal axis, and shows the cumulative progress ratio of the whole work with a curve.',
  options_en = '["①②", "②③", "③④", "①④"]'::jsonb,
  explanation_en = 'Correct answer: (3).
① Wrong: a bar chart (バーチャート) is a bar-type chart, not a curve-type one. Curve-type charts include the graph-type schedule chart (グラフ式工程表), cumulative progress curve (出来高累計曲線) and banana curve (バナナ曲線).
② Wrong: Figure 1 (days on the vertical axis, distance on the horizontal axis) is a diagonal-line schedule chart (斜線式工程表), used for linear works such as roads and tunnels. A bar chart has the work types on the vertical axis and the number of days on the horizontal axis.
③ Correct: in a graph-type chart, the vertical axis is the progress ratio, the horizontal axis is days, and each work type is a diagonal line.
④ Correct: a cumulative progress curve is ideally S-shaped (S字カーブ).
Vocabulary:
• 工程表 (こうていひょう): Schedule chart
• 出来高 (できだか): Work completed (output)
• 累計曲線 (るいけいきょくせん): Cumulative curve
• 縦軸 (たてじく): Vertical axis
• 横軸 (よこじく): Horizontal axis'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 56 and q.correct_answer = 2;

-- No.57
update public.questions q set
  question_en = 'Which combination of words correctly fills blanks [イ] to [ニ] in the following text about the network diagram below? In the figure, A to G between events are activities and the numbers are durations in days.
・[イ] and [ロ] are activities on the critical path.
・Even if activity F is delayed by [ハ], the total duration is not affected.
・The total duration of this schedule is [ニ].',
  options_en = '["イ: activity C　ロ: activity D　ハ: 1 day　ニ: 23 days", "イ: activity C　ロ: activity E　ハ: 1 day　ニ: 23 days", "イ: activity B　ロ: activity E　ハ: 2 days　ニ: 22 days", "イ: activity B　ロ: activity D　ハ: 2 days　ニ: 22 days"]'::jsonb,
  explanation_en = 'Correct answer: (2).
Earliest start time of each event:
• ① = A = 5
• ② = 5 + B(5) = 10
• ③ = max(5 + C(6) = 11, ② through the dummy = 10) = 11
• ④ = 11 + F(7) = 18
• ⑤ = max(10 + D(4) = 14, 11 + E(8) = 19, ④ through the dummy = 18) = 19
• ⑥ = 19 + G(4) = 23
Critical path: A → C → E → G = 5 + 6 + 8 + 4 = 23 days → (イ) C, (ロ) E, (ニ) 23 days.
Activity F: path A→C→F→G = 5 + 6 + 7 + 4 = 22 days → float of F = 23 − 22 = 1 day → (ハ) 1 day.
(1) Wrong: D is not on the critical path (path A→B→D→G is only 18 days).
(3), (4) Wrong: B is not on the critical path, and the total duration is 23 days.
Vocabulary:
• ネットワーク式工程表 (ネットワークしきこうていひょう): Network diagram
• クリティカルパス: Critical path
• 作業日数 (さぎょうにっすう): Activity duration (days)
• 遅延 (ちえん): Delay
• 工期 (こうき): Construction period, duration'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 57 and q.correct_answer = 1;

-- No.58
update public.questions q set
  question_en = 'How many of the four statements ① to ④ about formwork supports are appropriate?
① When formwork supports are assembled, an assembly drawing must be prepared and the supports must be assembled according to it.
② Materials used for formwork supports that have severe damage, deformation or corrosion must be repaired before use.
③ Formwork supports must have a strong structure suited to the shape of the formwork, the concrete placing method, etc.
④ Formwork support work must be directly supervised by the operations chief for assembly, etc. of formwork supports.',
  options_en = '["One", "Two", "Three", "Four"]'::jsonb,
  explanation_en = 'Correct answer: (3).
3 statements (①, ③, ④) are appropriate.
① Correct: the Ordinance on Industrial Safety and Health requires an assembly drawing (組立図) and assembly according to it.
② Wrong: materials with severe damage, deformation or corrosion MUST NOT BE USED (使用してはならない), not repaired and used.
③ Correct: supports must have a strong structure suited to the formwork shape and the concrete placing method.
④ Correct: the operations chief (作業主任者) decides the work method and directly supervises the work.
Vocabulary:
• 型枠支保工 (かたわくしほこう): Formwork shoring
• 組立図 (くみたてず): Assembly drawing
• 損傷 (そんしょう): Damage
• 腐食 (ふしょく): Corrosion
• 作業主任者 (さぎょうしゅにんしゃ): Operations chief'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 58 and q.correct_answer = 2;

-- No.59
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, how many of the four statements ① to ④ about what an employer must do for work using vehicle-type construction machines are correct?
① When work is done where falling rocks, etc. may endanger workers, the employer must have them use machines fitted with a strong head guard.
② Where overturning or falling may endanger the operator, the employer must endeavor not to use vehicle-type construction machines other than those with a roll-over protective structure and seat belt.
③ When a machine is repaired or an attachment is fitted or removed, the employer must appoint a work leader and have them decide the work procedure and direct the work, etc.
④ When a boom or arm is raised and repairs, etc. are done under it, the employer must have the work leader use safety props, safety blocks, etc. to prevent danger from sudden lowering.',
  options_en = '["One", "Two", "Three", "Four"]'::jsonb,
  explanation_en = 'Correct answer: (3).
3 statements (①, ②, ③) are correct.
① Correct: where rocks may fall, machines with a strong head guard (ヘッドガード) must be used.
② Correct: where overturning is possible, the employer must endeavor (努めなければならない) to use only machines with a roll-over protective structure (ROPS) and seat belt.
③ Correct: for repairs and fitting or removing attachments, a work leader must be appointed to decide the procedure and direct the work.
④ Wrong: it is the WORKERS doing the work under the boom (作業に従事する労働者) who must be made to use safety props, safety blocks, etc., not the work leader.
Vocabulary:
• 車両系建設機械 (しゃりょうけいけんせつきかい): Vehicle-type construction machine
• 転倒時保護構造 (てんとうじほごこうぞう): Roll-over protective structure (ROPS)
• 作業指揮者 (さぎょうしきしゃ): Work supervisor
• 安全支柱 (あんぜんしちゅう): Safety support post
• 装着 (そうちゃく): Attaching, wearing'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 59 and q.correct_answer = 2;

-- No.60
update public.questions q set
  question_en = 'How many of the four statements ① to ④ about the $\bar{x}$-R control chart are appropriate?
① The $\bar{x}$-R control chart is a chart made by setting limit lines, based on statistical facts, as a guide to the range of variation.
② When data plotted on the $\bar{x}$-R control chart fall outside the control limit lines, an abnormality in the process is suspected.
③ The $\bar{x}$-R control chart is usually shown as a continuous bar graph.
④ In construction works, the $\bar{x}$-R control chart is often used for discrete values (count data) measured as continuous quantities.',
  options_en = '["One", "Two", "Three", "Four"]'::jsonb,
  explanation_en = 'Correct answer: (2).
2 statements (①, ②) are appropriate.
① Correct: the control chart is based on statistics, with a center line and upper/lower control limits as a guide to the range of variation.
② Correct: a point outside the control limits → suspect an abnormality in the process and look for the cause.
③ Wrong: the $\bar{x}$-R chart is a LINE graph (折れ線グラフ) connecting points, not a bar graph (a continuous bar graph is a histogram).
④ Wrong: continuous quantities (strength, thickness, slump, etc.) are measured values (計量値), not count values (計数値). The $\bar{x}$-R chart is used for 計量値.
Vocabulary:
• 管理図 (かんりず): Control chart
• 管理限界線 (かんりげんかいせん): Control limit line
• ばらつき: Variation, scatter
• 計量値 (けいりょうち): Variable (measured) data
• 計数値 (けいすうち): Attribute (counted) data'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 60 and q.correct_answer = 1;

-- No.61
update public.questions q set
  question_en = 'Which combination lists ALL and ONLY the appropriate statements among ① to ④ about quality control of embankment compaction?
① The quality specification system specifies the degree of compaction, etc. of the embankment.
② The effect and characteristics of embankment compaction do not change with the soil type, water content or construction method.
③ The water content at which an embankment is compacted best is the one that gives the maximum dry density, called the maximum water content.
④ Methods of measuring the dry density of soil include the sand replacement method and methods using an RI gauge.',
  options_en = '["①④", "②③", "①②④", "②③④"]'::jsonb,
  explanation_en = 'Correct answer: (1).
① Correct: the 品質規定方式 specifies the quality to be achieved, such as the degree of compaction, degree of saturation and air void ratio (the 工法規定方式 specifies the type of machine, number of passes, etc.).
② Wrong: the effect of compaction varies greatly with the soil type, water content and construction method.
③ Wrong: the water content that gives the maximum dry density is the OPTIMUM water content (最適含水比), not the maximum water content.
④ Correct: the field dry density is measured by the sand replacement method (砂置換法) or with an RI gauge.
Vocabulary:
• 品質規定方式 (ひんしつきていほうしき): Quality specification system
• 最大乾燥密度 (さいだいかんそうみつど): Maximum dry density
• 最適含水比 (さいてきがんすいひ): Optimum water content
• 砂置換法 (すなちかんほう): Sand replacement method
• 締固め (しめかため): Compaction'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-1' and q.question_number = 61 and q.correct_answer = 0;

commit;

-- Báo cho API biết cột mới
notify pgrst, 'reload schema';

-- Kiểm tra: phải ra 61
select count(*) as da_dich from public.questions q join public.exams e on e.id = q.exam_id
where e.year_label = 'R5-1' and q.question_en is not null;
