-- Bản dịch tiếng Anh đề R6-2 (No.1–66). Sinh bởi scripts/export_en_sql.py — sửa ở scripts/data/R6-2/en_*.json rồi xuất lại.
-- Chạy trong Supabase → SQL Editor. Chỉ thêm / ghi 3 cột tiếng Anh, không đụng dữ liệu cũ; chạy lại vẫn an toàn.

begin;

alter table public.questions add column if not exists question_en text;
alter table public.questions add column if not exists options_en jsonb;
alter table public.questions add column if not exists explanation_en text;

-- No.1
update public.questions q set
  question_en = 'Using the symbols in the schematic diagram of soil composition below, which formula correctly gives the "water content $w$"?',
  options_en = '["$w = \\frac{m_w}{m_s} \\times 100$ (mass of water / mass of soil particles)", "$w = \\frac{m_w}{V_s} \\times 100$ (mass of water / volume of soil particles)", "$w = \\frac{V_w}{V} \\times 100$ (volume of water / total volume)", "$w = \\frac{V_w}{V_s} \\times 100$ (volume of water / volume of soil particles)"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Correct: the water content (含水比) is the ratio of the mass of water $m_w$ to the mass of dry soil particles $m_s$ in %: $w = \frac{m_w}{m_s} \times 100$ (%). The denominator is the mass of soil particles, not the total mass $m$.
(2) Wrong: dividing mass by volume ($m_w / V_s$) gives a quantity in g/cm³, not the water content.
(3) Wrong: $\frac{V_w}{V} \times 100$ is the ratio of water volume to total volume (体積含水率), not the 含水比.
(4) Wrong: the water content is defined by mass, not volume. (Note: $\frac{V_v}{V_s}$ is the void ratio $e$ and $\frac{V_w}{V_v} \times 100$ is the degree of saturation $S_r$.)
Vocabulary:
• 含水比 (がんすいひ): Water content
• 土粒子 (どりゅうし): Soil particle
• 質量 (しつりょう): Mass
• 体積 (たいせき): Volume
• 模式図 (もしきず): Schematic diagram'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 1 and q.correct_answer = 0;

-- No.2
update public.questions q set
  question_en = 'Which combination of words appropriately fills イ to ニ in the grain size classification of soil particles shown below?',
  options_en = '["イ: clay　ロ: silt　ハ: gravel　ニ: sand", "イ: silt　ロ: clay　ハ: sand　ニ: gravel", "イ: clay　ロ: silt　ハ: sand　ニ: gravel", "イ: silt　ロ: clay　ハ: gravel　ニ: sand"]'::jsonb,
  explanation_en = 'Correct answer: (3).
Classification of soil particles (土粒子の粒度区分) by diameter, from small to large:
• (イ) under 0.005 mm: 粘土 (clay)
• (ロ) 0.005–0.075 mm: シルト (silt)
• (ハ) 0.075–2 mm: 砂 (sand)
• (ニ) 2–75 mm: 礫 (gravel)
• over 75 mm: 石 (stone)
(1) Wrong: sand and gravel are swapped; gravel is larger than sand.
(2), (4) Wrong: clay is finer than silt, so clay belongs in (イ) and silt in (ロ). Remember: 0.075 mm is the boundary between fine grains (clay, silt) and coarse grains (sand, gravel).
Vocabulary:
• 粒度区分 (りゅうどくぶん): Grain size classification
• 粒径 (りゅうけい): Particle size
• 粘土 (ねんど): Clay
• 礫 (れき): Gravel
• 砂 (すな): Sand'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 2 and q.correct_answer = 2;

-- No.3
update public.questions q set
  question_en = 'Which formula correctly gives the maximum bending moment $M$ produced when a concentrated load $P$ acts on the simple beam shown below? Ignore the self-weight of the beam.',
  options_en = '["$M = PL$", "$M = \\frac{PL}{2}$", "$M = \\frac{PL}{4}$", "$M = \\frac{PL}{8}$"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Correct: the load $P$ is at midspan, so the two reactions are equal: $R_A = R_B = \frac{P}{2}$. The maximum bending moment is at the load point (midspan): $M = R_A \times \frac{L}{2} = \frac{P}{2} \times \frac{L}{2} = \frac{PL}{4}$.
(1) Wrong: $PL$ is the moment at the fixed end of a cantilever of length $L$ with load $P$ at its free end.
(2) Wrong: $\frac{PL}{2}$ is twice the correct value.
(4) Wrong: $\frac{PL}{8}$ is not the result for a concentrated load at midspan (a simple beam under a uniformly distributed load $w$ has $M_{max} = \frac{wL^2}{8}$).
Vocabulary:
• 単純梁 (たんじゅんばり): Simple beam
• 集中荷重 (しゅうちゅうかじゅう): Concentrated load
• 曲げモーメント (まげモーメント): Bending moment
• 自重 (じじゅう): Self-weight
• 反力 (はんりょく): Reaction force'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 3 and q.correct_answer = 2;

-- No.4
update public.questions q set
  question_en = 'For the centroid $G$ of the inverted T-shaped cross section shown below, which formula correctly gives its height $h$ from the X axis? The density and thickness of the figure are uniform, and the figure is only an image (not to scale).',
  options_en = '["$h = \\frac{3a}{2}$", "$h = 2a$", "$h = \\frac{5a}{2}$", "$h = 3a$"]'::jsonb,
  explanation_en = 'Correct answer: (4).
Divide the figure into 2 rectangles (the bottom of the figure is a distance $a$ from the X axis):
• Lower part: width $4a$, height $2a$ → area $A_1 = 8a^2$, distance of its centroid from the X axis: $y_1 = a + a = 2a$.
• Upper part: width $a$, height $4a$ → area $A_2 = 4a^2$, distance of its centroid from the X axis: $y_2 = a + 2a + 2a = 5a$.
(4) Correct: $h = \frac{A_1 y_1 + A_2 y_2}{A_1 + A_2} = \frac{8a^2 \times 2a + 4a^2 \times 5a}{12a^2} = \frac{36a^3}{12a^2} = 3a$.
(1), (2), (3) Wrong: these values forget the distance $a$ from the X axis to the bottom of the figure or do not use an area-weighted average (for example, $2a$ is the centroid of the lower part only).
Vocabulary:
• 図心 (ずしん): Centroid
• 断面 (だんめん): Cross section
• 逆T型 (ぎゃくティーがた): Inverted T shape
• 軸 (じく): Axis
• 均一 (きんいつ): Uniform'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 4 and q.correct_answer = 3;

-- No.5
update public.questions q set
  question_en = 'Which combination of head names is appropriate for Bernoulli''s theorem for an ideal fluid shown below? The density of water is $\rho$, the gravitational acceleration is $g$, the mean velocities at sections ① and ② are $v_{1}$ and $v_{2}$, the pressures are $p_{1}$ and $p_{2}$, and the heights from a horizontal datum plane to the center of the flow at sections ① and ② are $z_{1}$ and $z_{2}$.',
  options_en = '["イ: velocity　ロ: pressure　ハ: elevation", "イ: pressure　ロ: elevation　ハ: velocity", "イ: elevation　ロ: velocity　ハ: pressure", "イ: velocity　ロ: elevation　ハ: pressure"]'::jsonb,
  explanation_en = 'Correct answer: (1).
Bernoulli''s theorem: $\frac{v^2}{2g} + \frac{p}{\rho g} + z = H_e$ (total head 全水頭, constant along the flow of an ideal fluid).
• (イ) $\frac{v_1^2}{2g}$: 速度水頭, velocity head (kinetic energy).
• (ロ) $\frac{p_1}{\rho g}$: 圧力水頭, pressure head (water rise in a piezometer tube).
• (ハ) $z_1$: 位置水頭, elevation head (height above the datum plane).
(2), (3), (4) Wrong: they give the terms the wrong names. Tip: the term with $v$ is velocity, with $p$ is pressure, and $z$ is elevation.
Vocabulary:
• 水頭 (すいとう): Head (of water)
• 完全流体 (かんぜんりゅうたい): Ideal (perfect) fluid
• 定理 (ていり): Theorem
• 基準面 (きじゅんめん): Datum plane
• 全水頭 (ぜんすいとう): Total head'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 5 and q.correct_answer = 0;

-- No.6
update public.questions q set
  question_en = 'Which combination of earthwork "Type" and "Machine used" is NOT appropriate?
[Type] [Machine used]',
  options_en = '["Spreading and grading … Motor grader", "Excavation and loading … Clamshell", "Compaction … Dragline", "Clearing and grubbing … Rake dozer"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Wrong: a ドラグライン (dragline) is an excavator used to dig below its standing level, dredge river beds, dig soft soil and collect sand and gravel; it is not used for compaction. Compaction uses rollers: road roller (ロードローラ), tire roller (タイヤローラ), vibratory roller (振動ローラ), tamping roller (タンピングローラ), etc.
(1) Correct: a モーターグレーダ spreads soil, grades the ground, trims slopes and maintains roads.
(2) Correct: a クラムシェル digs deep pits and shafts and loads soil onto trucks.
(4) Correct: a レーキドーザ (bulldozer with a rake blade) clears land and removes stumps and roots.
Vocabulary:
• 敷均し (しきならし): Spreading
• 締固め (しめかため): Compaction
• 伐開除根 (ばっかいじょこん): Clearing and grubbing
• 掘削 (くっさく): Excavation
• 積込み (つみこみ): Loading'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 6 and q.correct_answer = 2;

-- No.7
update public.questions q set
  question_en = 'Which combination of slope protection "Work type" and "Purpose" is NOT appropriate?
[Work type] [Purpose]',
  options_en = '["Seed spraying works … Preventing erosion by rainwater", "Sodding works … Preventing collapse of a sliding soil mass", "Mortar spraying works … Preventing infiltration of surface water", "Block masonry retaining wall works … Resisting earth pressure to prevent collapse"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Wrong: 張芝工 (sodding) is vegetation work that prevents rain erosion and weathering of the slope surface and reduces frost damage; it cannot resist a sliding soil mass. That requires structures such as ground anchors (グラウンドアンカー工), piles (杭工) or anchored concrete frames.
(1) Correct: 種子吹付工 sprays seeds, fertilizer and moisture-retaining material to grow vegetation and prevent rain erosion.
(3) Correct: モルタル吹付工 seals the slope with mortar, keeping surface water out and preventing weathering of rock slopes.
(4) Correct: a ブロック積擁壁工 is a wall that resists earth pressure and prevents the slope from collapsing.
Vocabulary:
• 法面保護工 (のりめんほごこう): Slope protection works
• 張芝工 (はりしばこう): Sodding works (full turf cover)
• 浸食防止 (しんしょくぼうし): Erosion prevention
• 表流水 (ひょうりゅうすい): Surface water
• 土圧 (どあつ): Earth pressure'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 7 and q.correct_answer = 1;

-- No.8
update public.questions q set
  question_en = 'Which of the following statements about the desirable conditions for embankment material is NOT appropriate?',
  options_en = '["It is well graded and does not cause harmful deformation.", "It is easy to spread and has high shear strength after compaction.", "It is highly compressible after compaction and keeps the embankment stable.", "It resists erosion by rainwater, etc. and swells little when it absorbs water."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: good fill material must have LOW compressibility (圧縮性) after compaction. If it is highly compressible, the embankment settles a lot after construction, deforming the road surface and losing stability.
(1) Correct: well-graded soil (mixed large and small grains) compacts easily and deforms little.
(2) Correct: being easy to spread and compact, with high shear strength after compaction, is a basic condition.
(4) Correct: good erosion resistance and little swelling make the embankment durable and stable.
Vocabulary:
• 盛土材料 (もりどざいりょう): Fill material
• 粒度配合 (りゅうどはいごう): Grading
• せん断強度 (せんだんきょうど): Shear strength
• 圧縮性 (あっしゅくせい): Compressibility
• 膨潤性 (ぼうじゅんせい): Swelling property'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 8 and q.correct_answer = 2;

-- No.9
update public.questions q set
  question_en = 'Which of the following soft ground countermeasure methods is a compaction method?',
  options_en = '["Vibroflotation method", "Lime pile method", "Sand drain method", "Counterweight fill method"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Correct: the バイブロフローテーション工法 inserts a vibrator with water jets into loose sand and compacts it by vibration while adding sand or gravel → 締固め工法 (the same group as sand compaction piles, サンドコンパクションパイル).
(2) Wrong: the 石灰パイル工法 uses quicklime piles that absorb water and react chemically to strengthen the soil → 固結工法 (solidification).
(3) Wrong: the サンドドレーン工法 makes vertical sand drains to speed up consolidation → 圧密・排水工法 (バーチカルドレーン).
(4) Wrong: the 押え盛土工法 adds fill at the toe of an embankment to increase sliding resistance → counterweight fill method, not compaction.
Vocabulary:
• 軟弱地盤 (なんじゃくじばん): Soft ground
• 対策工法 (たいさくこうほう): Countermeasure method
• 締固め工法 (しめかためこうほう): Compaction method
• 石灰 (せっかい): Lime
• 押え盛土 (おさえもりど): Counterweight fill'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 9 and q.correct_answer = 0;

-- No.10
update public.questions q set
  question_en = 'Which of the following statements about admixtures used in concrete is NOT appropriate?',
  options_en = '["A water-reducing agent raises the fluidity of concrete without increasing the unit water content.", "Ground granulated blast-furnace slag can suppress cracks caused by shrinkage of concrete.", "Concrete with fly ash can have improved heat generation and durability.", "Concrete with an air-entraining (AE) agent has better resistance to frost damage."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: 高炉スラグ微粉末 improves long-term strength, watertightness and chemical resistance and limits the alkali-aggregate reaction, but it does not suppress shrinkage cracks; with a high replacement ratio, autogenous shrinkage tends to increase. An expansive additive (膨張材) is used to limit shrinkage cracks.
(1) Correct: a 減水剤 disperses cement particles, so concrete is more fluid with the same unit water content (or needs less water for the same slump).
(3) Correct: フライアッシュ lowers the heat of hydration and improves workability, long-term strength, watertightness and durability.
(4) Correct: an AE剤 forms tiny, evenly distributed air bubbles that relieve freezing pressure and improve freeze-thaw resistance (耐凍害性).
Vocabulary:
• 混和材料 (こんわざいりょう): Admixture (general term)
• 減水剤 (げんすいざい): Water-reducing agent
• 高炉スラグ微粉末 (こうろスラグびふんまつ): Ground granulated blast-furnace slag
• 単位水量 (たんいすいりょう): Unit water content (kg/m³)
• 耐凍害性 (たいとうがいせい): Frost resistance'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 10 and q.correct_answer = 1;

-- No.11
update public.questions q set
  question_en = 'Which of the following statements about the slump test of concrete is appropriate?',
  options_en = '["The slump test uses a slump cone 50 cm high.", "The slump is expressed in units of 0.5 cm.", "In the slump test, the height of the center of the concrete from the flat plate is measured.", "The slump is one of the indicators of the amount of bleeding of concrete."]'::jsonb,
  explanation_en = '(2) is the appropriate statement.
(2) Correct: under JIS A 1101, the slump is measured and recorded in units of 0.5 cm.
(1) Wrong: the slump cone (スランプコーン) is 30 cm high (20 cm bottom and 10 cm top diameter), not 50 cm.
(3) Wrong: the slump is the drop (下がり) of the center of the concrete from the original cone height of 30 cm, not its height from the base plate.
(4) Wrong: the slump indicates the consistency/workability (コンシステンシー, ワーカビリティー) of fresh concrete, not the amount of bleeding, which is measured by a separate bleeding test.
Vocabulary:
• スランプ試験 (スランプしけん): Slump test
• スランプコーン: Slump cone
• 平板 (へいばん): Flat plate
• 単位 (たんい): Unit
• 指標 (しひょう): Index, indicator'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 11 and q.correct_answer = 1;

-- No.12
update public.questions q set
  question_en = 'Which of the following statements about various types of concrete is appropriate?',
  options_en = '["Expansive concrete prevents cracks from forming or growing by using concrete mixed with a water-reducing agent.", "Construction as cold weather concreting is carried out when the daily minimum temperature is expected to be 4℃ or lower.", "With mass concrete, attention must be paid to cracks accompanying temperature changes in the structure due to the alkali-aggregate reaction of cement.", "For underwater concrete, a tremie pipe or concrete pump is in principle used so that the materials do not segregate in still water."]'::jsonb,
  explanation_en = '(4) is the appropriate statement.
(4) Correct: underwater concrete must be placed in still water without falling freely through the water; a tremie pipe (トレミー管) or concrete pump is in principle used, with its end kept in the placed concrete to avoid segregation.
(1) Wrong: expansive concrete uses an expansive additive (膨張材), not a water-reducing agent, to compensate for shrinkage and limit cracks.
(2) Wrong: cold weather concreting applies when the daily MEAN temperature (日平均気温) is expected to be 4℃ or lower, not the daily minimum.
(3) Wrong: in mass concrete, beware of cracks from thermal stress caused by the heat of hydration of cement (セメントの水和熱), not the alkali-aggregate reaction.
Vocabulary:
• 膨張コンクリート (ぼうちょうコンクリート): Expansive concrete
• 寒中コンクリート (かんちゅうコンクリート): Cold weather concrete
• マスコンクリート: Mass concrete
• 水中コンクリート (すいちゅうコンクリート): Underwater concrete
• 材料分離 (ざいりょうぶんり): Segregation'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 12 and q.correct_answer = 3;

-- No.13
update public.questions q set
  question_en = 'Which of the following statements about the curing of concrete is NOT appropriate?',
  options_en = '["During curing, concrete is protected from expected harmful effects such as vibration.", "The moist curing period of blended cement is made shorter than that of ordinary Portland cement.", "The lower the outside temperature, the longer the moist curing period is made.", "To keep concrete moist, sprinkling, curing mats, etc. are used."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: blended cement (such as type B blast-furnace slag cement) gains early strength more slowly, so its moist curing period must be LONGER than that of ordinary Portland cement. For example, at a daily mean temperature of 15℃ or higher: ordinary cement 5 days, type B blended cement 7 days, high-early-strength cement 3 days.
(1) Correct: during curing, protect concrete from vibration, impact and excessive loads.
(3) Correct: the lower the temperature, the slower the hydration, so moist curing must be longer.
(4) Correct: sprinkling, curing mats, wet burlap, curing membranes, etc. are common ways to keep concrete moist.
Vocabulary:
• 養生 (ようじょう): Curing
• 湿潤養生 (しつじゅんようじょう): Moist curing
• 混合セメント (こんごうセメント): Blended cement
• 普通ポルトランドセメント (ふつうポルトランドセメント): Ordinary Portland cement
• 散水 (さんすい): Water sprinkling'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 13 and q.correct_answer = 1;

-- No.14
update public.questions q set
  question_en = 'Which of the following statements about the characteristics of pile drivers for precast piles is NOT appropriate?',
  options_en = '["A vibratory hammer pushes the pile into the ground with vibration and the weight of the vibrator and pile.", "A drop hammer drives the pile by dropping a hammer of suitable weight.", "A hydraulic hammer has low noise and no oil scatter, and its striking force during driving can be adjusted.", "A diesel hammer has no noise, vibration or oil scatter, and its striking force is large."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: a ディーゼルハンマ (diesel hammer) has a large driving force and high efficiency but causes loud noise, strong vibration, oil scatter and smoke, so it is now rarely used in urban areas.
(1) Correct: a バイブロハンマ (vibratory hammer) vibrates the pile to reduce soil friction and sinks it by the weight of the vibrator and pile.
(2) Correct: a ドロップハンマ (drop hammer) is raised and dropped freely; its weight must suit the pile.
(3) Correct: a 油圧ハンマ (hydraulic hammer) is quiet, scatters no oil, and its drop height and thus striking force can be adjusted.
Vocabulary:
• 既製杭 (きせいぐい): Precast pile
• 杭打ち機 (くいうちき): Pile driver
• 打撃力 (だげきりょく): Driving force
• 騒音 (そうおん): Noise
• 飛散 (ひさん): Scattering'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 14 and q.correct_answer = 3;

-- No.15
update public.questions q set
  question_en = 'Which combination of cast-in-place concrete pile "Method" and "Main equipment/material" is NOT appropriate?
[Method] [Main equipment/material]',
  options_en = '["Reverse circulation method … Stand pipe", "Earth drill method … Casing", "Shinso (deep foundation shaft) method … Earth retaining material (liner plate)", "All-casing method … Stabilizing fluid (bentonite slurry)"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Wrong: the オールケーシング工法 presses casing tubes (ケーシングチューブ) over the full length of the hole to hold the wall and excavates inside with a hammer grab (ハンマーグラブ); it uses no bentonite. Stabilizing fluid (安定液) is the main material of the earth drill method (アースドリル工法).
(1) Correct: the リバースサーキュレーション工法 sets a short pipe (スタンドパイプ) at the top and keeps the water in the hole about 2 m or more above the groundwater level to hold the wall by hydrostatic pressure.
(2) Correct: the アースドリル工法 uses a short casing in the surface layer (表層ケーシング) with stabilizing fluid.
(3) Correct: the 深礎工法 digs by hand or machine and holds the wall with corrugated steel plates (ライナープレート).
Vocabulary:
• 場所打ち杭 (ばしょうちぐい): Cast-in-place pile
• 安定液 (あんていえき): Stabilizing fluid (bentonite)
• 深礎工法 (しんそこうほう): Shinso (deep foundation shaft) method
• 土留め材 (どどめざい): Earth retaining material
• 泥水 (でいすい): Slurry'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 15 and q.correct_answer = 3;

-- No.16
update public.questions q set
  question_en = 'Which of the following statements about earth retaining works is NOT appropriate?',
  options_en = '["The self-supporting earth retaining method uses supports.", "The anchor type earth retaining method uses tension members.", "Heaving is a phenomenon in which the excavation bottom swells up when soft clay ground is excavated.", "Boiling is a phenomenon in which sand spouts up when sandy ground is excavated below the groundwater level."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: the 自立式土留め工法 (self-supporting type) does NOT use supports (支保工 such as struts and wales); it resists earth pressure by the embedded part of the wall below the excavation bottom (根入れ). The type with struts is the 切梁式土留め工法.
(2) Correct: the アンカー式土留め工法 holds the wall with ground anchors (tension bars/cables) fixed in stable ground behind it.
(3) Correct: ヒービング occurs in soft clay when the weight of the soil behind the wall exceeds the bearing capacity below the bottom, which swells up.
(4) Correct: ボイリング occurs in sand below the groundwater level: upward water pressure makes sand boil up with water at the bottom.
Vocabulary:
• 土留め (どどめ): Earth retaining
• 支保工 (しほこう): Shoring, support
• 引張材 (ひっぱりざい): Tension member
• 掘削底面 (くっさくていめん): Excavation bottom
• 地下水位 (ちかすいい): Groundwater level'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 16 and q.correct_answer = 0;

-- No.17
update public.questions q set
  question_en = 'Which of the following statements about steel is NOT appropriate?',
  options_en = '["Cast steel and forged steel are used for expansion joints of bridges, etc.", "Welded steel pipes are used for foundation piles, columns, etc.", "Prestressing steel bars are used as tendons of prestressed concrete.", "Wire cables made of bundled hard steel wire rods are used for tying reinforcing bars and for gabions."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: high-strength cables (from 硬鋼線材) are used for suspension and cable-stayed bridges. Tying reinforcing bars and making gabions needs soft, flexible wire made of mild steel (軟鋼線材), such as annealed wire (なまし鉄線) for rebar.
(1) Correct: cast and forged steel can form complex, strong parts, so they are used for expansion joints and bearings.
(2) Correct: welded steel pipes are widely used for steel pipe piles and columns.
(3) Correct: prestressing steel bars have high strength and are used to prestress concrete.
Vocabulary:
• 鋳鋼 (ちゅうこう): Cast steel
• 鍛鋼 (たんこう): Forged steel
• 溶接鋼管 (ようせつこうかん): Welded steel pipe
• 緊張材 (きんちょうざい): Tendon
• 蛇かご (じゃかご): Gabion'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 17 and q.correct_answer = 3;

-- No.18
update public.questions q set
  question_en = 'Which of the following statements about erection methods for steel road bridges is appropriate?',
  options_en = '["The direct suspension method using a cable crane lifts bridge girders with a cable crane supported by steel towers and is suited to erection in urban areas.", "The bent method using a truck crane sets up structures of steel pipes and shapes called bents as temporary piers during erection and is suited to erection over deep valleys.", "The one-lift erection method using a floating crane uses a crane vessel and is suited to places with deep water and strong currents.", "The cantilever method using a traveler crane erects members by cantilevering while lifting them with the crane and is suited to truss bridges where the space under the girders cannot be used."]'::jsonb,
  explanation_en = '(4) is the appropriate statement.
(4) Correct: cantilever erection extends members from the erected part without supports below, so it is used for truss bridges when the space under the bridge cannot be used.
(1) Wrong: a cable crane needs anchorages and tall towers and is used over deep valleys where bents cannot be set up; in urban areas, truck cranes with bents are usual.
(2) Wrong: the bent method sets supports on the ground, so it suits flat sites where the space under the girders can be used; over a deep valley the bents would be too tall and uneconomical.
(3) Wrong: a crane vessel needs sufficiently deep but calm water with a weak current; a strong current makes it hard to hold position.
Vocabulary:
• 架設工法 (かせつこうほう): Erection method
• 橋桁 (はしげた): Bridge girder
• 仮の橋脚 (かりのきょうきゃく): Temporary pier
• 起重機船 (きじゅうきせん): Floating crane
• 片持ち式 (かたもちしき): Cantilever type'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 18 and q.correct_answer = 3;

-- No.19
update public.questions q set
  question_en = 'Which of the following concrete terms is NOT a deterioration mechanism?',
  options_en = '["Alkali-silica reaction", "Frost damage", "Cold joint", "Fatigue"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Not a mechanism: a cold joint is a construction defect: the next layer is placed after the previous one has begun to set, so the two layers do not become one.
(1) A mechanism: reactive silica in aggregate reacts with alkali in cement and forms an expanding gel that cracks the concrete.
(2) A mechanism: water in concrete repeatedly freezes and thaws, causing cracks and scaling.
(4) A mechanism: many repeated loads gradually enlarge cracks.
Vocabulary:
• 劣化機構 (れっかきこう): Deterioration mechanism
• 凍害 (とうがい): Frost damage
• 疲労 (ひろう): Fatigue
• 反応 (はんのう): Reaction
• 該当 (がいとう): Corresponding, applicable'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 19 and q.correct_answer = 2;

-- No.20
update public.questions q set
  question_en = 'Which of the following statements about rivers is appropriate?',
  options_en = '["In a river, looking downstream from upstream, the right side is called the right bank and the left side the left bank.", "A separation levee (sewari-tei) is one whose levees overlap to suit the terrain to prevent flooding, since its downstream end is open and water flows back during floods.", "The side with the flowing river water is called the land side (teinaichi), and the side protected by the levee is called the river side (teigaichi).", "As for river levee slopes, the side with the river water is called the back slope, and the side protected by the levee is called the front slope."]'::jsonb,
  explanation_en = '(1) is the appropriate statement.
(1) Correct: facing downstream, the right-hand side is the 右岸 and the left-hand side is the 左岸.
(2) Wrong: this describes an open levee (霞堤). A 背割堤 is built between two rivers at a confluence to separate them and move the confluence downstream.
(3) Wrong: it is reversed: the protected side (where people live) is the 堤内地, and the river side is the 堤外地.
(4) Wrong: it is reversed: the river-side slope is the 表法面 and the protected-side slope is the 裏法面.
Vocabulary:
• 右岸 (うがん): Right bank
• 堤内地 (ていないち): Protected inland side of a levee
• 堤外地 (ていがいち): River side of a levee
• 法面 (のりめん): Slope face
• 霞堤 (かすみてい): Open levee (kasumi-tei)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 20 and q.correct_answer = 0;

-- No.21
update public.questions q set
  question_en = 'Which of the following statements about river revetments is NOT appropriate?',
  options_en = '["Foot protection works are built to prevent bed scour and protect the foundation works, etc.", "Where the slope is gentle and the flow velocity is low, slope covering works are built with flat blocks.", "High-water revetments are built in rivers with a single cross section to protect the slope at high water.", "Low-water revetments are built to maintain the low-water channel and prevent scouring of the high-water bed, etc."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: a 高水護岸 protects the levee slope above the high-water bed in a river with a COMPOUND cross section (複断面). A river with a single cross section uses a one-piece levee revetment (堤防護岸).
(1) Correct: 根固工 in front of the revetment toe hold the river bed and protect the 基礎工.
(2) Correct: flat blocks can be used on gentle slopes with slow flow; steep slopes and fast flow need masonry blocks or stone.
(4) Correct: a 低水護岸 stabilizes the main channel and prevents erosion at the edge of the high-water bed (高水敷).
Vocabulary:
• 根固工 (ねがためこう): Foot protection works
• 法覆工 (のりおおいこう): Slope covering works
• 単断面 (たんだんめん): Single cross section
• 高水敷 (こうすいじき): High-water channel (flood plain)
• 洗掘 (せんくつ): Scouring'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 21 and q.correct_answer = 2;

-- No.22
update public.questions q set
  question_en = 'Which is the appropriate general construction sequence when the sabo dam shown below is built on a deposit of sand and gravel?',
  options_en = '["ニ → ロ → ハ・ホ → イ", "ロ → ニ → ハ・ホ → イ", "ニ → ロ → イ → ハ・ホ", "ロ → イ → ハ・ホ → ニ"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Correct: on sand and gravel: foundation of the main dam → sub-dam → side wall revetments and apron → upper part of the main dam. The energy-dissipating parts are finished before the main dam is raised, to avoid scouring at its foot.
(1) Wrong: the sub-dam is not built first; the foundation of the main dam comes first.
(3) Wrong: the first two steps are in the wrong order, and raising the main dam before the apron and side walls exist exposes its foot to scouring.
(4) Wrong: leaving the sub-dam to the end and raising the main dam too early are both unsafe.
Vocabulary:
• 砂防堰堤 (さぼうえんてい): Sabo (erosion control) dam
• 本堰堤 (ほんえんてい): Main dam
• 副堰堤 (ふくえんてい): Sub-dam
• 側壁護岸 (そくへきごがん): Side wall revetment
• 水叩き (みずたたき): Apron'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 22 and q.correct_answer = 1;

-- No.23
update public.questions q set
  question_en = 'Which of the following statements about landslide prevention works is NOT appropriate?',
  options_en = '["In landslide prevention, control works are generally carried out first, followed by restraint works.", "Control works include channel works and soil removal works; restraint works include pile works and shaft works.", "Horizontal boring works aim at draining groundwater and are classified as control works.", "Catchment well works install a well casing (caisson) to drain groundwater and are classified as restraint works."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: a catchment well also only drains groundwater, so it is 抑制工 (control works), not 抑止工 (restraint works).
(1) Correct: 抑制工 first reduce the causes of sliding; once the landslide is fairly stable, 抑止工 are built.
(2) Correct: 抑制工 change the terrain and groundwater conditions; 抑止工 hold the landslide directly with structures.
(3) Correct: horizontal boring lowers the groundwater level, so it is 抑制工.
Vocabulary:
• 地すべり (じすべり): Landslide
• 抑制工 (よくせいこう): Control works
• 抑止工 (よくしこう): Restraint works
• 集水井工 (しゅうすいせいこう): Drainage well works
• 排土工 (はいどこう): Soil removal works'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 23 and q.correct_answer = 3;

-- No.24
update public.questions q set
  question_en = 'Which of the following statements about base and subbase construction for asphalt road pavement is appropriate?',
  options_en = '["A lime-stabilized base is best compacted slightly drier than the optimum water content.", "Materials such as crusher run and slag are used for the lower subbase course.", "For a cement-stabilized base, it is important to compact the material after it has hardened sufficiently.", "For a mechanically stabilized (graded) base, attention is paid to segregation, and bituminous material is spread evenly, compacted and finished."]'::jsonb,
  explanation_en = '(2) is the appropriate statement.
(2) Correct: the lower subbase course uses inexpensive, locally available material such as crusher run, slag, sand and gravel.
(1) Wrong: a lime-stabilized base should be compacted slightly WETTER than the optimum water content.
(3) Wrong: compaction must be finished before the cement hardens.
(4) Wrong: a graded base uses granular material with adjusted grading, not bituminous material.
Vocabulary:
• 路盤 (ろばん): Roadbed
• 下層路盤 (かそうろばん): Lower subbase course
• 最適含水比 (さいてきがんすいひ): Optimum water content
• 粒度調整 (りゅうどちょうせい): Grading adjustment
• 締固め (しめかため): Compaction'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 24 and q.correct_answer = 1;

-- No.25
update public.questions q set
  question_en = 'Which of the following statements about compaction of asphalt road pavement is appropriate?',
  options_en = '["The initial rolling temperature is generally 70 to 90℃.", "The finishing temperature of secondary rolling is generally 110 to 140℃.", "If the rolling temperature is too high, hair cracks or deformation may occur.", "Compaction is done in the order of initial rolling, secondary rolling, joint rolling and finish rolling."]'::jsonb,
  explanation_en = '(3) is the appropriate statement.
(3) Correct: a mixture that is too hot is still soft and easily pushed around, causing hair cracks and deformation.
(1) Wrong: initial rolling is usually done at 110–140℃.
(2) Wrong: secondary rolling usually finishes at 70–90℃.
(4) Wrong: the correct order is joint rolling (継目転圧) → initial rolling → secondary rolling → finish rolling.
Vocabulary:
• 初転圧 (しょてんあつ): Initial rolling
• 二次転圧 (にじてんあつ): Secondary rolling
• 継目転圧 (つぎめてんあつ): Joint rolling
• 仕上げ転圧 (しあげてんあつ): Finish rolling
• 変形 (へんけい): Deformation'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 25 and q.correct_answer = 2;

-- No.26
update public.questions q set
  question_en = 'Which of the following statements about various repair methods for asphalt road pavement is appropriate?',
  options_en = '["The cutting method removes raised parts, etc. to eliminate level differences and unevenness on the road surface.", "The patching method fills cracks in the road surface with sealing material.", "The overlay method removes a defective part or all of the pavement and lays new pavement.", "The replacement method lays a layer of asphalt mixture, etc. on top of the existing pavement."]'::jsonb,
  explanation_en = '(1) is the appropriate statement.
(1) Correct: the 切削工法 planes off raised parts to level the road surface.
(2) Wrong: filling cracks with sealant is the シール材注入工法; パッチング patches potholes and local dents.
(3) Wrong: this describes the 打換え工法.
(4) Wrong: this describes the オーバーレイ工法.
Vocabulary:
• 切削 (せっさく): Milling, cutting
• 段差 (だんさ): Step, level difference
• 打換え (うちかえ): Reconstruction (full replacement)
• 既設舗装 (きせつほそう): Existing pavement
• ひび割れ (ひびわれ): Crack'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 26 and q.correct_answer = 0;

-- No.27
update public.questions q set
  question_en = 'Which of the following statements about points to note in constructing concrete road pavement is NOT appropriate?',
  options_en = '["When concrete is placed, it is spread evenly into every corner and compacted with a finisher or flat-plate vibrator, etc.", "In the final finishing of placed concrete, the surface is roughened with a broom, brush, etc. before the water sheen on the surface disappears.", "The transverse joints of concrete pavement include expansion joints and dummy joints that accommodate contraction.", "After surface finishing, the slab is protected from drying and opened to traffic after reaching the specified strength."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: roughening must be done AFTER the water sheen has disappeared; if done too early, the texture collapses and the surface is weak.
(1) Correct: concrete must be spread evenly and well compacted to avoid voids and segregation.
(3) Correct: transverse joints are 膨張目地 (expansion) and dummy contraction joints.
(4) Correct: keep the slab moist and open to traffic only when it is strong enough.
Vocabulary:
• 打込み (うちこみ): Placing concrete
• 水光り (みずびかり): Water sheen on the surface
• 粗面仕上げ (そめんしあげ): Rough surface finishing
• 目地 (めじ): Joint
• 交通開放 (こうつうかいほう): Opening to traffic'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 27 and q.correct_answer = 1;

-- No.28
update public.questions q set
  question_en = 'Which of the following statements about dams is appropriate?',
  options_en = '["In the RCD method, which places RCD concrete, the heat of hydration is large and curing by pipe cooling is common.", "For river diversion in dam construction, the diversion tunnel method is often used on Japanese rivers, which are relatively narrow and have small flows.", "A concrete gravity dam supports the water pressure by transferring most of it to the bedrock on both banks.", "A central core type rockfill dam generally uses semi-pervious soil material such as sand, gravel or rock for the core in the center of the dam body."]'::jsonb,
  explanation_en = '(2) is the appropriate statement.
(2) Correct: on narrow rivers with small flows, diverting the river through a tunnel in the bank is common.
(1) Wrong: RCD concrete has little cement and a low heat of hydration, so pipe cooling is usually unnecessary.
(3) Wrong: transferring the load to both banks describes an arch dam (アーチ式); a gravity dam resists by its own weight.
(4) Wrong: the core must be impervious material (遮水性, clay); semi-pervious material is used for the filter zones.
Vocabulary:
• 転流工 (てんりゅうこう): River diversion works
• 仮排水トンネル (かりはいすいトンネル): Temporary diversion tunnel
• 水和発熱 (すいわはつねつ): Heat generated by hydration
• 重力式 (じゅうりょくしき): Gravity type
• 堤体 (ていたい): Dam (levee) body'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 28 and q.correct_answer = 1;

-- No.29
update public.questions q set
  question_en = 'Which of the following statements about tunnel excavation in the mountain tunneling method is NOT appropriate?',
  options_en = '["The full-face method excavates the full tunnel cross section at once.", "The bench cut method generally divides the tunnel cross section into an upper half and lower half for excavation.", "Mechanical excavation has the drawback of much overbreak.", "Drill and blast excavation has the drawback of loud noise and strong vibration."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: mechanical excavation gives a neat face with little overbreak and little disturbance to the ground; much overbreak is a drawback of blasting.
(1) Correct: the 全断面工法 is used in stable ground or small tunnels.
(2) Correct: dividing into upper and lower halves helps keep the face stable.
(4) Correct: blasting causes loud noise and strong vibration.
Vocabulary:
• 山岳工法 (さんがくこうほう): Mountain tunneling method
• 全断面 (ぜんだんめん): Full face, full section
• 余掘り (よぼり): Overbreak
• 発破 (はっぱ): Blasting
• 短所 (たんしょ): Disadvantage'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 29 and q.correct_answer = 2;

-- No.30
update public.questions q set
  question_en = 'The figure below shows the structure of a sloping coastal levee. Which combination of structure names for イ to ハ is appropriate?',
  options_en = '["イ: Foundation works　ロ: Foot protection works　ハ: Front slope covering works", "イ: Foot protection works　ロ: Foundation works　ハ: Wave return wall", "イ: Foundation works　ロ: Foot protection works　ハ: Wave return wall", "イ: Foot protection works　ロ: Foundation works　ハ: Front slope covering works"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Correct: (イ) the stones placed in front of the toe are 根固工; (ロ) the concrete block with sheet piles that supports the slope is 基礎工; (ハ) the curved part at the top is the 波返し工.
(1) Wrong: (イ) and (ロ) are swapped, and (ハ) at the crest is a wave return wall, not a slope covering.
(3) Wrong: (イ) and (ロ) are swapped.
(4) Wrong: (ハ) is not the 表法被覆工, which is the sloping face on the sea side.
Vocabulary:
• 海岸堤防 (かいがんていぼう): Coastal levee
• 根固工 (ねがためこう): Foot protection works
• 基礎工 (きそこう): Foundation works
• 波返し工 (なみがえしこう): Wave return wall
• 表法被覆工 (おもてのりひふくこう): Front slope covering works'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 30 and q.correct_answer = 1;

-- No.31
update public.questions q set
  question_en = 'Which of the following statements about the construction of caisson-type composite breakwaters is NOT appropriate?',
  options_en = '["If the sea is always calm and a large floating crane can be used, a launched caisson can be towed to the installation site and installed.", "When the bottom of the caisson nears the installation surface, water filling is stopped temporarily, divers determine the exact position, and water is filled again to set it correctly.", "An installed caisson is generally filled inside with filling material using a floating crane to increase its mass and stability.", "After the caisson has been filled, concrete that serves as a lid is placed so that waves do not wash out the filling material."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: filling material (sand, stone) is usually placed by a vessel with a grab bucket (ガット船), not a floating crane, and must be placed immediately after installation.
(1) Correct: when the sea is calm, the caisson can be towed and installed right after launching.
(2) Correct: pausing the filling to adjust the position before sinking further is the correct procedure.
(4) Correct: the lid concrete (蓋コンクリート) keeps waves from washing out the filling.
Vocabulary:
• 混成堤 (こんせいてい): Composite breakwater
• 進水 (しんすい): Launching (into water)
• 据付け (すえつけ): Installation
• 中詰め材 (なかづめざい): Filling material
• 潜水士 (せんすいし): Diver'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 31 and q.correct_answer = 2;

-- No.32
update public.questions q set
  question_en = 'Which combination of railway "Track term" and "Explanation" is NOT appropriate?
[Track term] [Explanation]',
  options_en = '["Transition curve … A special alignment that gently connects a straight line and a circular curve, or two curves, so that vehicles run smoothly", "Cant … Lowering the outer rail to prevent a vehicle from overturning outward due to centrifugal force on a curve", "Ballasted track … Track in which ballast is laid on the roadbed and rails fixed to sleepers are laid on top", "Slack … The amount by which the gauge of a curve is widened inward so that vehicles run smoothly on the curve"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Wrong: カント RAISES the outer rail (it does not lower it) to balance the centrifugal force.
(1) Correct: a 緩和曲線 lets the radius and cant change gradually.
(3) Correct: this is the usual structure of ballasted track.
(4) Correct: スラック widens the gauge by moving the inner rail of the curve.
Vocabulary:
• 軌道 (きどう): Track
• 緩和曲線 (かんわきょくせん): Transition curve
• 遠心力 (えんしんりょく): Centrifugal force
• 軌間 (きかん): Track gauge
• 敷設 (ふせつ): Laying (track)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 32 and q.correct_answer = 1;

-- No.33
update public.questions q set
  question_en = 'Which of the following statements about work on or close to operating railway lines is NOT appropriate?',
  options_en = '["The safety manager consults with the work supervisor, instructs the person responsible for accident prevention and ensures safe train operation.", "Work with heavy machines must be carried out while avoiding contact from the approach of a train until it has passed completely.", "In a signal section, short circuits caused by metal such as crowbars, spanners and steel tapes are prevented.", "The train lookout must carry signal flares, a signal lamp, a whistle, a watch, a timetable and an emergency contact list."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: from the approach of a train until it has passed completely, work with heavy machines must be STOPPED; it must not continue while avoiding contact.
(1) Correct: the 保安管理者 coordinates and gives instructions to keep train operation safe.
(3) Correct: metal bridging the two rails short-circuits the track circuit and causes wrong signals.
(4) Correct: these are the items a lookout must carry.
Vocabulary:
• 営業線 (えいぎょうせん): Operating line
• 近接工事 (きんせつこうじ): Work in close proximity
• 列車見張員 (れっしゃみはりいん): Train lookout
• 接触 (せっしょく): Contact, collision
• 携帯 (けいたい): Carrying (on the person)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 33 and q.correct_answer = 1;

-- No.34
update public.questions q set
  question_en = 'Which of the following statements about the shield tunneling method is NOT appropriate?',
  options_en = '["The earth pressure balance shield method advances while keeping the earth pressure at the face and the excavated soil in balance.", "The earth pressure balance shield method removes soil with a screw conveyor.", "The slurry shield method circulates slurry inside the bulkhead at the face to keep the face stable.", "The slurry shield method carries the excavated soil out of the tunnel by belt conveyor."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: the 泥水式 transports soil mixed in slurry through pipes (hydraulic pumping, 流体輸送), not by belt conveyor.
(1) Correct: the 土圧式 fills the chamber with excavated soil to resist the pressure at the face.
(2) Correct: the screw conveyor removes soil and also adjusts the chamber pressure.
(3) Correct: pressurized slurry keeps the face from collapsing.
Vocabulary:
• 切羽 (きりは): Tunnel face
• 掘進 (くっしん): Driving, advancing (a tunnel)
• 隔壁 (かくへき): Partition wall, bulkhead
• 泥水 (でいすい): Slurry
• 坑外 (こうがい): Outside the tunnel'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 34 and q.correct_answer = 3;

-- No.35
update public.questions q set
  question_en = 'Which of the following statements about the characteristics of water distribution pipes and joints is NOT appropriate?',
  options_en = '["Ductile iron pipes need no thrust protection at fittings, whatever the type of joint.", "Steel pipes can cope with ground movement because welded joints make the pipes one unit.", "For rigid PVC pipes, attention is paid to the strength and watertightness of the bonded joints.", "For polyethylene pipes, making fusion joints is difficult in rain and in ground with spring water."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: except with restrained joints (離脱防止継手), ductile iron pipes need 異形管防護 (concrete thrust blocks) at bends, tees, etc. to prevent joints from pulling apart under unbalanced forces.
(2) Correct: welds make the pipeline one piece, and its ductility lets it withstand ground deformation.
(3) Correct: bonded joints depend on workmanship, so attention is needed.
(4) Correct: heat fusion needs dry surfaces, so it is difficult in rain or water.
Vocabulary:
• 配水管 (はいすいかん): Distribution pipe
• 継手 (つぎて): Joint
• 異形管 (いけいかん): Fitting (special pipe)
• 融着 (ゆうちゃく): Fusion
• 水密性 (すいみつせい): Watertightness'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 35 and q.correct_answer = 0;

-- No.36
update public.questions q set
  question_en = 'Which combination of "Ground classification (typical soil)" and "Type of foundation" for constructing rigid sewer pipes is NOT appropriate?
[Ground classification (typical soil)] [Type of foundation]',
  options_en = '["Hard soil (hard clay, gravelly soil and gravelly sand) … Crushed stone foundation", "Ordinary soil (sand, loam and sandy clay) … Sleeper foundation", "Soft soil (silt and organic soil) … Concrete foundation", "Extremely soft soil (very loose silt and organic soil) … Sand foundation"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Wrong: extremely soft soil needs a stiff foundation such as はしご胴木 (ladder sleeper), a frame foundation (鳥居基礎) or reinforced concrete; a sand foundation cannot support the pipe.
(1) Correct: a crushed stone or sand foundation can be used on hard soil.
(2) Correct: a sleeper, sand or crushed stone foundation can be used on ordinary soil.
(3) Correct: soft soil needs a concrete or ladder sleeper (はしご胴木) foundation.
Vocabulary:
• 管渠 (かんきょ): Sewer pipe, conduit
• 剛性管 (ごうせいかん): Rigid pipe
• 地盤 (じばん): Ground
• 砕石基礎 (さいせききそ): Crushed stone bedding
• 極軟弱土 (ごくなんじゃくど): Extremely soft soil'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 36 and q.correct_answer = 3;

-- No.37
update public.questions q set
  question_en = 'Under the Labor Standards Act, which of the following statements about working hours and days off is INCORRECT?',
  options_en = '["In principle, an employer must not have a worker work more than 48 hours a week, excluding breaks.", "In principle, an employer must give a worker at least one day off every week.", "In principle, an employer must not have a worker work more than 8 hours a day, excluding breaks, on each day of the week.", "Even with an agreement with the labor union, an employer must not, in principle, extend working hours by more than 45 hours a month."]'::jsonb,
  explanation_en = '(1) is the INCORRECT statement.
(1) Wrong: under Art. 32 of the Labor Standards Act, statutory working hours (法定労働時間) are limited to 40 hours a week (excluding breaks), not 48 hours.
(2) Correct: Art. 35 requires at least 1 day off a week (or 4 days in 4 weeks).
(3) Correct: Art. 32, paragraph 2: no more than 8 hours a day, excluding breaks.
(4) Correct: overtime under an Article 36 agreement (36協定) is in principle limited to 45 hours a month and 360 hours a year.
Vocabulary:
• 休憩時間 (きゅうけいじかん): Break time
• 休日 (きゅうじつ): Holiday, day off
• 労働組合 (ろうどうくみあい): Labor union
• 協定 (きょうてい): Agreement
• 延長 (えんちょう): Extension'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 37 and q.correct_answer = 0;

-- No.38
update public.questions q set
  question_en = 'Under the Labor Standards Act, which of the following statements about the employment of minors is INCORRECT?',
  options_en = '["For a person under 18 years of age, an employer must keep a family register certificate proving their age at the workplace.", "In principle, an employer must not employ a child until the day the child reaches 15 years of age.", "An employer must not have a person under 18 years of age handle prescribed heavy objects.", "In principle, an employer must not have a person under 18 years of age work between 10 p.m. and 5 a.m."]'::jsonb,
  explanation_en = '(2) is the INCORRECT statement.
(2) Wrong: under Art. 56, a child must not be employed until the first March 31 after the child''s 15th birthday (that is, until the end of junior high school), not just "until the day the child reaches 15".
(1) Correct: Art. 57: a family register certificate proving the age of a person under 18 must be kept at the workplace.
(3) Correct: Art. 62: persons under 18 must not do dangerous work such as handling loads above the prescribed weight.
(4) Correct: Art. 61: in principle, night work (22:00–5:00) is prohibited for persons under 18.
Vocabulary:
• 年少者 (ねんしょうしゃ): Minor (under 18)
• 児童 (じどう): Child
• 戸籍証明書 (こせきしょうめいしょ): Family register certificate
• 重量物 (じゅうりょうぶつ): Heavy object
• 満〜歳 (まん〜さい): ... full years of age'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 38 and q.correct_answer = 1;

-- No.39
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which of the following does NOT require the appointment of an operations chief?',
  options_en = '["Excavation of natural ground with an excavation face 2 m or more in height", "Placing concrete road pavement", "Installing or removing struts or wales of earth retaining supports", "Demolition or destruction of a concrete structure 5 m or more in height"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Not required: placing concrete pavement is not on the list of work requiring an operations chief under Art. 14 of the Act and Art. 6 of the Enforcement Order.
(1) Required: excavating natural ground with a face 2 m or more high needs a 地山の掘削作業主任者.
(3) Required: installing or removing 切梁・腹起し of earth retaining supports needs a 土止め支保工作業主任者.
(4) Required: demolishing a concrete structure 5 m or more high needs a コンクリート造の工作物の解体等作業主任者.
Vocabulary:
• 作業主任者 (さぎょうしゅにんしゃ): Operations chief
• 選任 (せんにん): Appointment
• 地山 (じやま): Natural ground
• 土止め支保工 (どどめしほこう): Earth retaining support
• 解体 (かいたい): Demolition'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 39 and q.correct_answer = 1;

-- No.40
update public.questions q set
  question_en = 'Which of the following statements about the Construction Business Act is INCORRECT?',
  options_en = '["Except those who undertake only minor construction works, everyone who intends to operate a construction business must obtain a license from the Minister of Land, Infrastructure, Transport and Tourism.", "Construction business means the business of undertaking the completion of construction work, whether as a prime contractor, subcontractor or under any other name.", "When deciding the work methods, etc. needed to carry out the contracted work, the prime contractor must hear the opinions of the subcontractors in advance.", "The construction system chart shows how the work is divided among the subcontractors and, once prepared, must be displayed in an easily visible place at the site."]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Wrong: under Art. 3, an operator with business offices in 2 or more prefectures needs a license from the Minister of Land, Infrastructure, Transport and Tourism; with offices in only 1 prefecture, from the Prefectural Governor (都道府県知事). Not "everyone" needs the Minister''s license.
(2) Correct: this is the definition of construction business in Art. 2.
(3) Correct: Art. 24-2: the prime contractor must hear the subcontractors'' opinions before deciding work methods, etc.
(4) Correct: Art. 24-8: the construction system chart (施工体系図) must be displayed in an easily visible place at the site.
Vocabulary:
• 許可 (きょか): Permission
• 国土交通大臣 (こくどこうつうだいじん): Minister of Land, Infrastructure, Transport and Tourism
• 元請負人 (もとうけおいにん): Prime contractor
• 下請負人 (したうけおいにん): Subcontractor
• 施工体系図 (せこうたいけいず): Construction system chart'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 40 and q.correct_answer = 0;

-- No.41
update public.questions q set
  question_en = 'Which of the following statements about the duties of the chief engineer and supervising engineer at a construction site under the Construction Business Act is INCORRECT?',
  options_en = '["They must prepare the construction plan.", "They must carry out schedule control and quality control.", "They must prepare the subcontract documents.", "They must give technical guidance and supervision to those engaged in the construction."]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Wrong: preparing subcontract documents is a contracting task of the company, not a technical duty of the 主任技術者 or 監理技術者.
(1), (2), (4) Correct: under Art. 26-4, the 主任技術者 and 監理技術者 must prepare the construction plan, carry out schedule control, quality control and other technical management, and give technical guidance and supervision to those engaged in the construction to ensure proper work.
Vocabulary:
• 主任技術者 (しゅにんぎじゅつしゃ): Chief engineer
• 監理技術者 (かんりぎじゅつしゃ): Supervising engineer
• 職務 (しょくむ): Duties
• 下請契約書 (したうけけいやくしょ): Subcontract document
• 指導監督 (しどうかんとく): Guidance and supervision'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 41 and q.correct_answer = 2;

-- No.42
update public.questions q set
  question_en = 'Under the River Act, which of the following does NOT require the permission of the river administrator?',
  options_en = '["Installing a tunnel crossing underground in the river area", "Felling bamboo and trees on privately owned land in the river area", "Setting up a temporary storage yard for excavated soil for new road bridge works in the river area", "Removing sediment accumulated near the outlet of a sewage treatment facility installed in the river area"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) No permission needed: removing sediment near the outlet of a permitted facility is ordinary maintenance and does not require permission for excavation or occupancy.
(1) Permission needed: Art. 24 (land occupancy) and Art. 26 (construction of structures) apply to the space both above and below the river area.
(2) Permission needed: Art. 27: felling bamboo or trees in a river area requires permission, even on private land.
(3) Permission needed: a temporary soil yard is land occupancy / a change of land shape (Art. 24, 27) and requires permission.
Vocabulary:
• 河川管理者 (かせんかんりしゃ): River administrator
• 河川区域 (かせんくいき): River area
• 竹木 (ちくぼく): Bamboo and trees
• 仮置場 (かりおきば): Temporary storage yard
• 堆積土砂 (たいせきどしゃ): Accumulated sediment'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 42 and q.correct_answer = 3;

-- No.43
update public.questions q set
  question_en = 'Which of the following statements about the Building Standards Act is INCORRECT?',
  options_en = '["Construction (kenchiku) means newly building, extending, rebuilding or relocating a building.", "A road is in principle one with a width of 3 m or more.", "The building coverage ratio is the ratio of the building area to the site area.", "In principle, a building site must abut on a road for 2 m or more."]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Wrong: under Art. 42, a "road" is in principle 4 m or more wide (6 m in some designated areas), not 3 m.
(1) Correct: this is the definition of "建築" in Art. 2, item 13.
(3) Correct: Art. 53: 建ぺい率 = building area / site area.
(4) Correct: Art. 43 (obligation to abut on a road): the site must abut on a road for 2 m or more.
Vocabulary:
• 建築物 (けんちくぶつ): Building
• 幅員 (ふくいん): Width (of a road)
• 建ぺい率 (けんぺいりつ): Building coverage ratio
• 敷地 (しきち): Site
• 移転 (いてん): Relocation'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 43 and q.correct_answer = 1;

-- No.44
update public.questions q set
  question_en = 'Under the Road Act, which method must NOT be used when a road occupant excavates a road?',
  options_en = '["Pit excavation", "Trench excavation", "Undercut excavation (eguri-bori)", "Pipe jacking method"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Prohibited: under Art. 13 of the Enforcement Order of the Road Act, a road must be excavated by pit excavation, trench excavation or a similar method; "undercut excavation" (えぐり掘) must not be used, because digging sideways under the road makes the surface above cave in.
(1) Allowed: つぼ掘 is a permitted method.
(2) Allowed: 溝掘 is a permitted method.
(4) Allowed: the 推進工法 (jacking pipes without open excavation) is also used.
Vocabulary:
• 道路占用者 (どうろせんようしゃ): Road occupant
• 掘削 (くっさく): Excavation
• つぼ掘 (つぼほり): Pit digging
• 溝掘 (みぞほり): Trench digging
• 推進工法 (すいしんこうほう): Pipe jacking method'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 44 and q.correct_answer = 2;

-- No.45
update public.questions q set
  question_en = 'Under the Noise Regulation Act, which of the following construction machines is NOT subject to regulation as specified construction work? Exclude work that finishes on the day it starts.',
  options_en = '["Pavement breaker", "Diesel hammer", "Backhoe", "Rock drill"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Not subject: the 舗装版破砕機 is subject to the Vibration Regulation Act (振動規制法) but is not on the list of 特定建設作業 of the Noise Regulation Act.
(2) Subject: a diesel hammer is a pile driver (くい打機) and is subject to the Noise Regulation Act.
(3) Subject: a バックホゥ (output 80 kW or more, except designated low-noise types) is subject to it.
(4) Subject: work using a さく岩機 is subject to it.
Vocabulary:
• 騒音規制法 (そうおんきせいほう): Noise Regulation Act
• 特定建設作業 (とくていけんせつさぎょう): Specified construction work
• 舗装版破砕機 (ほそうばんはさいき): Pavement breaker
• さく岩機 (さくがんき): Rock drill
• 建設機械 (けんせつきかい): Construction machinery'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 45 and q.correct_answer = 0;

-- No.46
update public.questions q set
  question_en = 'Under the Vibration Regulation Act, which of the following is specified construction work when carried out in a designated area? Exclude work that finishes on the day it starts; the maximum distance between two points in one day does not exceed 50 m.',
  options_en = '["Work using a hydraulic pile extractor", "Work using a giant breaker", "Work using a bulldozer", "Work using a road cutter (milling machine)"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Correct: work using a breaker (ブレーカー, except hand-held) is 特定建設作業 under the Vibration Regulation Act; a ジャイアントブレーカ is a breaker mounted on an excavator, so it is included.
(1) Wrong: pile extractors (くい抜機) are subject to it, but hydraulic types (油圧式) are excluded.
(3) Wrong: bulldozers are not on the list of the Vibration Regulation Act (only of the Noise Regulation Act).
(4) Wrong: road cutters are not on the list.
Remember the 4 groups of the Vibration Regulation Act: pile drivers/extractors (except もんけん, press-in types and hydraulic extractors), demolition with a steel ball, pavement breakers, and breakers ブレーカー (except hand-held).
Vocabulary:
• 振動規制法 (しんどうきせいほう): Vibration Regulation Act
• 指定地域 (していちいき): Designated area
• 油圧式杭抜機 (ゆあつしきくいぬきき): Hydraulic pile extractor
• 路面切削機 (ろめんせっさくき): Road surface milling machine
• 最大移動距離 (さいだいいどうきょり): Maximum distance moved'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 46 and q.correct_answer = 1;

-- No.47
update public.questions q set
  question_en = 'Under the Act on Port Regulations, which of the following statements about passages and navigation is INCORRECT?',
  options_en = '["When a vessel meets another vessel in a passage, it must navigate on the right side.", "A vessel entering a passage from outside or leaving a passage must keep out of the way of other vessels navigating in the passage.", "In principle, a vessel must not anchor or release a towed vessel in a passage.", "When a vessel in port navigates with the end of a breakwater, wharf or other structure, or an anchored vessel, on its starboard side, it must keep as far away from it as possible."]'::jsonb,
  explanation_en = '(4) is the INCORRECT statement.
(4) Wrong: under Art. 17, when the end of a breakwater, wharf, etc. or an anchored vessel is on the starboard side, the vessel must keep as CLOSE to it as possible (できるだけこれに近寄って航行); it keeps away (遠ざかって) when it is on the port side.
(1) Correct: Art. 13: when meeting another vessel in a passage, keep to the right.
(2) Correct: Art. 13: a vessel entering or leaving a passage must keep out of the way of vessels navigating in it.
(3) Correct: Art. 12: in principle, anchoring or releasing a towed vessel in a passage is prohibited.
Vocabulary:
• 航路 (こうろ): Fairway, passage
• 船舶 (せんぱく): Vessel
• 投びょう (とうびょう): Anchoring
• えい航 (えいこう): Towing
• 右げん (うげん): Starboard side'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 47 and q.correct_answer = 3;

-- No.48
update public.questions q set
  question_en = 'A traverse survey gave the results in the table below. The closing error is 0.008 m. Which is the closing ratio? The closing ratio is rounded down to three significant figures, discarding the fourth and below.',
  options_en = '["1/28100", "1/28300", "1/29500", "1/29700"]'::jsonb,
  explanation_en = 'Correct answer: (3).
Formula: closing ratio = closing error / total length of the lines $= \frac{0.008}{236.770} = \frac{1}{29596}$. Discarding the 4th significant figure and below of 29596 gives 29500, that is, 1/29500.
(1) Wrong: 1/28100 does not match 236.770 / 0.008 = 29596.
(2) Wrong: 1/28300 does not match either; the closing error of 0.008 m is given, so just divide the total length 236.770 m by 0.008.
(3) Correct: 236.770 / 0.008 = 29596.25; discarding the 4th figure and below leaves 29500.
(4) Wrong: 1/29700 is not the result of rounding down 29596 (rounding down cannot raise it to 29700).
Vocabulary:
• 閉合誤差 (へいごうごさ): Error of closure
• 閉合比 (へいごうひ): Ratio of closure
• 緯距 (いきょ): Latitude (north-south component)
• 経距 (けいきょ): Departure (east-west component)
• 方位角 (ほういかく): Azimuth'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 48 and q.correct_answer = 2;

-- No.49
update public.questions q set
  question_en = 'Which of the following is NOT part of the design documents presented by the client in public works?',
  options_en = '["Design drawings", "Quantity calculation sheets", "Working budget document", "Site explanation document"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Not included: the working budget (実行予算書) is an internal document prepared by the CONTRACTOR for cost control, not a document presented by the client.
(1) Included: design drawings (設計図面) are a basic part of the 設計図書.
(2) Included: this question treats the quantity calculation sheets (数量計算書) as documents presented by the client with the design documents.
(4) Included: the site explanation document (現場説明書) issued by the client is part of the 設計図書.
Vocabulary:
• 設計図書 (せっけいとしょ): Design documents
• 発注者 (はっちゅうしゃ): Client, ordering party
• 実行予算 (じっこうよさん): Working budget
• 現場説明書 (げんばせつめいしょ): Site explanation document'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 49 and q.correct_answer = 2;

-- No.50
update public.questions q set
  question_en = 'The figure below shows the general structure of a bridge. Which combination of names for bridge lengths イ to ニ is appropriate?',
  options_en = '["イ: bridge length　ロ: girder length　ハ: span length　ニ: clear span", "イ: girder length　ロ: bridge length　ハ: span length　ニ: clear span", "イ: girder length　ロ: bridge length　ハ: clear span　ニ: span length", "イ: bridge length　ロ: girder length　ハ: clear span　ニ: span length"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Correct: (イ) 橋長 is the whole length of the bridge between the front faces of the parapets (パラペット) of the two abutments; (ロ) 桁長 is the length of one girder; (ハ) 支間長 is the distance between the centers of the bearings; (ニ) 径間長 is the clear distance between the front faces of the piers/abutments.
(2) Wrong: 橋長 and 桁長 are swapped ((イ) should be 橋長).
(3) Wrong: both (イ)–(ロ) and (ハ)–(ニ) are swapped.
(4) Wrong: (ハ) is measured between bearing centers, so it is the 支間長, and (ニ) is the 径間長.
Vocabulary:
• 橋長 (きょうちょう): Bridge length
• 桁長 (けたちょう): Girder length
• 支間長 (しかんちょう): Span length (between bearing centers)
• 径間長 (けいかんちょう): Clear span length
• 支承 (ししょう): Bearing (bridge support)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 50 and q.correct_answer = 0;

-- No.51
update public.questions q set
  question_en = 'Which of the following statements about construction machines is NOT appropriate?',
  options_en = '["A tire roller can change its contact pressure by adjusting the tire air pressure; for compacting crushed stone, etc., the air pressure is reduced.", "A scraper can do the series of operations of excavating and loading soil, medium-distance hauling and spreading.", "A drill jumbo has rock drills mounted on a mobile carriage and is used for drilling.", "A scrape dozer has the functions of both a bulldozer and a scraper and is used in confined places and on soft ground."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: crushed stone needs high contact pressure, so the air pressure must be INCREASED; reducing it (low contact pressure) suits cohesive and soft soil.
(2) Correct: a scraper digs, loads, hauls a medium distance and spreads soil in one cycle.
(3) Correct: a drill jumbo drills blast holes and bolt holes, mainly in tunneling.
(4) Correct: a scrape dozer can work in confined sites and on soft ground where ordinary scrapers cannot easily enter.
Vocabulary:
• 締固め (しめかため): Compaction
• 接地圧 (せっちあつ): Ground contact pressure
• 砕石 (さいせき): Crushed stone
• 削岩機 (さくがんき): Rock drill
• 軟弱地盤 (なんじゃくじばん): Soft ground'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 51 and q.correct_answer = 0;

-- No.52
update public.questions q set
  question_en = 'Which of the following statements about preparing a construction plan is NOT appropriate?',
  options_en = '["The environmental conservation plan mainly involves taking sufficient measures against pollution problems, effects on traffic, etc.", "The procurement plan mainly involves preparing the labor plan, material plan and machinery plan and making a working budget based on them.", "The quality control plan mainly involves planning to stay within the standard values based on the design documents so that the required quality is met.", "The temporary facility plan mainly involves structural calculations according to the purpose and period of use, and planning the installation, maintenance, removal and cleanup of temporary facilities."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(1) Correct: the environmental conservation plan sets measures against pollution, noise and traffic effects.
(2) Wrong: the procurement plan (調達計画) covers labor, materials and machines (and subcontracting and transport); making the working budget (実行予算) belongs to the management plan, not the procurement plan.
(3) Correct: the quality control plan keeps results within the standard values of the 設計図書.
(4) Correct: the temporary facility plan needs structural calculations and also covers removal and site restoration.
Vocabulary:
• 施工計画 (せこうけいかく): Construction plan
• 調達計画 (ちょうたつけいかく): Procurement plan
• 労務計画 (ろうむけいかく): Labor plan
• 規格値 (きかくち): Specification value
• 仮設備 (かりせつび): Temporary facilities'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 52 and q.correct_answer = 1;

-- No.53
update public.questions q set
  question_en = 'Which of the following statements about the use of hard hats is NOT appropriate?',
  options_en = '["Use a hard hat with the headband properly adjusted and the chin strap firmly fastened.", "Use a hard hat that shows the manufacturer''s name, year and month of manufacture, etc. in a visible place.", "A hard hat must not be altered or processed at one''s own discretion, nor have parts removed.", "A hard hat can be used even after a strong impact if there is nothing abnormal in its appearance."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(1) Correct: the headband must fit and the chin strap must be tight so that the hat does not come off in a fall or impact.
(2) Correct: the hat must meet the standard and show the manufacturer, date of manufacture and type.
(3) Correct: making holes, painting or changing parts lowers the protective performance.
(4) Wrong: a hat that has taken a strong impact must NOT be used again even if it looks undamaged, because its shock-absorbing performance has dropped.
Vocabulary:
• 保護帽 (ほごぼう): Hard hat
• 衝撃 (しょうげき): Impact
• 改造 (かいぞう): Remaking, remodeling
• 外観 (がいかん): Appearance'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 53 and q.correct_answer = 3;

-- No.54
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which of the following statements about what an employer must do to prevent dangers in demolishing concrete structures 5 m or more in height is INCORRECT?',
  options_en = '["When pulling down exterior walls, columns, etc., fixed signals must be decided and made known to the workers concerned.", "When demolition machines are used, no worker other than the operator may enter places where flying objects, etc. may endanger workers.", "When danger is expected because of bad weather such as strong wind or heavy rain, the work plan must be rechecked and the work carried out under the direction of the operations chief.", "The work plan must state the method and order of work, the types and capacities of the machines used, etc."]'::jsonb,
  explanation_en = 'Correct answer: (3).
(1) Correct: Art. 517-16 of the Ordinance on Industrial Safety and Health (労働安全衛生規則) requires signals for pulling down to be set and made known to workers.
(2) Correct: Art. 171-6: no one other than the operator may enter places with a risk of flying objects.
(3) Wrong: under Art. 517-15, item 2, when bad weather (strong wind, heavy rain, heavy snow) causes danger, the work must be STOPPED, not continued under the direction of the 作業主任者.
(4) Correct: Art. 517-14: the plan includes the method, order, machines (type, capacity) and measures against collapse and falling (no-entry areas, bracing).
Vocabulary:
• 解体作業 (かいたいさぎょう): Demolition work
• 工作物 (こうさくぶつ): Structure
• 引倒し (ひきたおし): Pulling down
• 合図 (あいず): Signal
• 作業主任者 (さぎょうしゅにんしゃ): Operations chief'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 54 and q.correct_answer = 2;

-- No.55
update public.questions q set
  question_en = 'Which of the following statements about the quality characteristics and test methods of asphalt pavement is NOT appropriate?',
  options_en = '["To examine the hardness of asphalt, a penetration test is performed.", "To check evenness, an evenness test is performed.", "To examine the ductility of asphalt, a ductility test is performed.", "To judge the strength of the subgrade, a standard penetration test is performed."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(1) Correct: the 針入度試験 measures the hardness of asphalt (the deeper the needle, the softer the asphalt).
(2) Correct: evenness is measured by the 平坦性試験 (e.g. with a 3 m profilometer).
(3) Correct: the 伸度試験 measures how far asphalt stretches (ductility).
(4) Wrong: subgrade strength for pavement design is judged by the CBR test; the 標準貫入試験 (SPT) is for deep soil investigation ($N$ value).
Vocabulary:
• 針入度 (しんにゅうど): Penetration
• 伸度 (しんど): Ductility
• 平坦性 (へいたんせい): Flatness
• 路床 (ろしょう): Subgrade (about 1 m of soil directly below the pavement)
• 舗装 (ほそう): Pavement'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 55 and q.correct_answer = 3;

-- No.56
update public.questions q set
  question_en = 'JIS A 5308 ready-mixed concrete was specified with a nominal strength of 24 and a slump of 12 cm. Which test result does NOT satisfy the judgment criteria?',
  options_en = '["The chloride ion content was 0.8 $\\mathrm{kg/m^3}$.", "The slump was 13.0 cm.", "The air content was 4.5%.", "The average of three compressive strength tests was 25.0 $\\mathrm{N/mm^2}$."]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Not satisfied: the chloride ion content must be ≤ 0.30 $\mathrm{kg/m^3}$, so 0.8 $\mathrm{kg/m^3}$ exceeds the limit.
(2) Satisfied: for a specified slump of 12 cm, the tolerance is ±2.5 cm, i.e. 9.5–14.5 cm; 13.0 cm passes.
(3) Satisfied: the air content of ordinary concrete is 4.5±1.5%.
(4) Satisfied: the average of 3 tests must be ≥ the nominal strength of 24 $\mathrm{N/mm^2}$ (and each test ≥ 85% = 20.4 $\mathrm{N/mm^2}$); 25.0 passes.
Vocabulary:
• 呼び強度 (よびきょうど): Nominal strength
• 塩化物イオン含有量 (えんかぶつイオンがんゆうりょう): Chloride ion content
• 空気量 (くうきりょう): Air content
• 判定基準 (はんていきじゅん): Judgment criteria'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 56 and q.correct_answer = 0;

-- No.57
update public.questions q set
  question_en = 'Which of the following statements about noise and vibration measures in construction works is NOT appropriate?',
  options_en = '["As measures against noise and vibration, shortening the period of occurrence is considered as well as reducing their magnitude.", "When loading excavated soil onto a dump truck with a backhoe, etc., raise the drop height so that the soil is released smoothly.", "While waiting for work, stop the engines of construction machines as far as possible so that noise and vibration are not produced.", "Construction machines are thoroughly inspected and maintained so that poor maintenance does not cause noise and vibration."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(1) Correct: reducing both the level and the duration of noise and vibration is effective.
(2) Wrong: the higher the drop, the louder the impact noise and vibration (and the more dust); the drop height must be LOWERED.
(3) Correct: stop the engine when not working (アイドリングストップ).
(4) Correct: well-maintained machines make less noise and vibration.
Vocabulary:
• 騒音 (そうおん): Noise
• 振動 (しんどう): Vibration
• 落下高 (らっかだか): Drop height
• 整備不良 (せいびふりょう): Poor maintenance'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 57 and q.correct_answer = 1;

-- No.58
update public.questions q set
  question_en = 'Which of the following is NOT a specified construction material under the Act on Recycling of Construction-Related Materials (Construction Recycling Act)?',
  options_en = '["Waste plastics", "Wood", "Construction materials made of concrete and iron", "Asphalt concrete"]'::jsonb,
  explanation_en = 'Correct answer: (1).
The 4 types of 特定建設資材 under the Enforcement Order are: concrete; materials made of concrete and iron; wood; asphalt concrete.
(1) Not included: 廃プラスチック類 are not one of the 4 types.
(2) Included: wood (木材) is a 特定建設資材.
(3) Included: materials made of concrete and iron are 特定建設資材.
(4) Included: asphalt concrete (アスファルト・コンクリート) is a 特定建設資材.
Vocabulary:
• 特定建設資材 (とくていけんせつしざい): Specified construction materials
• 再資源化 (さいしげんか): Recycling
• 廃プラスチック類 (はいプラスチックるい): Waste plastics
• 該当 (がいとう): Corresponding, applicable'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 58 and q.correct_answer = 0;

-- No.59
update public.questions q set
  question_en = 'Which combination of words appropriately fills blanks [イ] to [ニ] in the following text about the cone index needed for the travel of construction machines?
・The cone index of a dump truck is [イ] than that of a towed scraper (small).
・The cone index of a [ロ] is smaller than that of a scrape dozer.
・The cone index of an extra-swamp bulldozer is [ハ] than that of a self-propelled scraper (small).
・The cone index of a [ニ] is larger than that of an ordinary bulldozer (21 t class).',
  options_en = '["イ: larger　ロ: extra-swamp bulldozer　ハ: smaller　ニ: dump truck", "イ: smaller　ロ: self-propelled scraper (small)　ハ: larger　ニ: dump truck", "イ: larger　ロ: self-propelled scraper (small)　ハ: smaller　ニ: swamp bulldozer", "イ: smaller　ロ: extra-swamp bulldozer　ハ: larger　ニ: swamp bulldozer"]'::jsonb,
  explanation_en = 'Correct answer: (1).
Reference minimum cone index ($\mathrm{kN/m^2}$): extra-swamp bulldozer 200; swamp bulldozer 300; scrape dozer 600; ordinary bulldozer, 21 t class 700; small towed scraper 700; small self-propelled scraper 1,000; dump truck 1,200.
(1) Correct: the dump truck (1,200) is larger than the towed scraper (700); the extra-swamp bulldozer (200) is smaller than the scrape dozer (600) and self-propelled scraper (1,000); the dump truck is larger than the 21 t bulldozer.
(2) Wrong: (イ) a dump truck needs a larger index; (ロ) a self-propelled scraper needs a larger one than a scrape dozer; (ハ) must be smaller.
(3) Wrong: (ロ) a self-propelled scraper is not smaller than a scrape dozer; (ニ) a swamp bulldozer (300) is smaller than a 21 t bulldozer.
(4) Wrong: (イ) and (ハ) are reversed; (ニ) a swamp bulldozer is smaller than a 21 t bulldozer.
Vocabulary:
• コーン指数 (コーンしすう): Cone index
• 走行 (そうこう): Traveling
• 被けん引式 (ひけんいんしき): Towed type
• 自走式 (じそうしき): Self-propelled type
• 超湿地 (ちょうしっち): Extra-soft swamp'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 59 and q.correct_answer = 0;

-- No.60
update public.questions q set
  question_en = 'Which combination of words appropriately fills blanks [イ] to [ニ] in the following text about the working capacity and efficiency of construction machines used for earthwork?
・The working capacity of construction machines is expressed as the average amount of work [イ] of a single machine or a combined group of machines.
・The working efficiency of a bulldozer is [ロ] for sand than for rock blocks and boulders.
・The working capacity of a combined series of operations is determined by the machine with the [ハ] working capacity in the combination.
・The working efficiency of construction machines is affected by weather conditions, terrain, [ニ], etc.',
  options_en = '["イ: per area　ロ: larger　ハ: largest　ニ: the number of workers", "イ: per hour　ロ: smaller　ハ: largest　ニ: the size of the work area", "イ: per hour　ロ: larger　ハ: smallest　ニ: the size of the work area", "イ: per area　ロ: smaller　ハ: smallest　ニ: the number of workers"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(1) Wrong: (イ) must be per hour; (ハ) must be smallest; (ニ) must be the size of the work area.
(2) Wrong: (ロ) sand is easy to push, so efficiency is larger; (ハ) the capacity of the series is set by the machine with the smallest capacity.
(3) Correct: capacity = average work per hour; efficiency is higher for sand than for boulders; the weakest machine is the "bottleneck"; the size of the work area affects efficiency.
(4) Wrong: (イ) must be per hour; (ロ) must be larger; (ニ) must be the size of the work area.
Vocabulary:
• 作業能力 (さぎょうのうりょく): Working capacity
• 作業効率 (さぎょうこうりつ): Working efficiency
• 岩塊 (がんかい): Rock block
• 玉石 (たまいし): Cobble
• 時間当たり (じかんあたり): Per hour'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 60 and q.correct_answer = 2;

-- No.61
update public.questions q set
  question_en = 'Which combination lists ALL and ONLY the appropriate statements among ① to ④ about the types and characteristics of schedule charts?
① A Gantt chart has the partial works on the vertical axis and shows the days needed for each work on the horizontal axis with bars.
② A cumulative progress curve shows the cumulative progress ratio of the whole work with a curve.
③ A graph-type schedule chart shows the progress of each work type with diagonal lines.
④ A bar chart systematically clarifies the contents of the work and shows the relationships and order between activities and the timing of construction.',
  options_en = '["①②", "①④", "②③", "③④"]'::jsonb,
  explanation_en = 'Correct answer: (3).
① Wrong: the horizontal axis of a Gantt chart is the completion ratio (%); the chart showing the number of days is the bar chart.
② Correct: the 出来高累計曲線 shows the cumulative progress in % over time.
③ Correct: the グラフ式工程表 draws the progress of each work with diagonal lines.
④ Wrong: showing the relationships and order between activities is a feature of the network diagram (ネットワーク式工程表).
(1) Wrong: it contains ① (wrong).
(2) Wrong: ① and ④ are both wrong.
(3) Correct: ② and ③ are both appropriate.
(4) Wrong: it contains ④ (wrong).
Vocabulary:
• 工程表 (こうていひょう): Schedule chart
• ガントチャート: Gantt chart
• 出来高 (できだか): Work completed (output)
• 棒線 (ぼうせん): Bar line
• 斜線 (しゃせん): Diagonal line'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 61 and q.correct_answer = 2;

-- No.62
update public.questions q set
  question_en = 'Which combination of words correctly fills blanks [イ] to [ニ] in the following text about the network diagram below? In the figure, A to H between events are activities and the numbers are durations in days.
・[イ] and [ロ] are activities on the critical path.
・The earliest start time of activity H is [ハ].
・The total duration of this schedule is [ニ].',
  options_en = '["イ: activity C　ロ: activity F　ハ: day 18　ニ: 22 days", "イ: activity C　ロ: activity F　ハ: day 20　ニ: 22 days", "イ: activity B　ロ: activity E　ハ: day 18　ニ: 23 days", "イ: activity B　ロ: activity E　ハ: day 20　ニ: 23 days"]'::jsonb,
  explanation_en = 'Correct answer: (4).
Earliest times: event ① = 5; ③ = 5+7 = 12; ② = 5+4 = 9; ④ = max(5+6 = 11, 12 through the dummy) = 12; ⑤ = max(12+8 = 20, 12+7 = 19) = 20; ⑥ = max(20+3 = 23, 9+12 = 21) = 23.
Critical path: A → B → E → H (5+7+8+3 = 23 days).
(1) Wrong: C and F are not on the critical path; H starts on day 20 at the earliest, and the total is 23 days.
(2) Wrong: C and F are not critical; the total is not 22 days.
(3) Wrong: H cannot start on day 18 because E ends on day 20 at the earliest.
(4) Correct: B and E are critical, H starts on day 20 at the earliest, and the total is 23 days.
Vocabulary:
• ネットワーク式工程表 (ネットワークしきこうていひょう): Network diagram
• クリティカルパス: Critical path
• 最早開始時刻 (さいそうかいしじこく): Earliest start time
• 工期 (こうき): Construction period, duration'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 62 and q.correct_answer = 3;

-- No.63
update public.questions q set
  question_en = 'Under the Ordinance on Industrial Safety and Health, which combination of words appropriately fills blanks [イ] to [ニ] in the following text about preventing falls at the edges and openings of work platforms?
・At the edges, openings, etc. of work platforms 2 m or more in height where workers may be endangered by falling, [イ], [ロ], covers, etc. are installed.
・When installing [イ], etc. is extremely difficult, [ハ] to ensure safety and workers are made to use [ニ].
・[ニ], etc. and their attachment facilities, etc. are inspected for abnormalities as needed.',
  options_en = '["イ: enclosures　ロ: handrails　ハ: a safety net is stretched　ニ: fall-arrest equipment meeting performance requirements", "イ: scaffolds　ロ: midrails　ハ: access equipment is installed　ニ: ladders", "イ: enclosures　ロ: handrails　ハ: access equipment is installed　ニ: fall-arrest equipment meeting performance requirements", "イ: scaffolds　ロ: midrails　ハ: a safety net is stretched　ニ: ladders"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Correct: Art. 519, paragraph 1 requires 囲い, 手すり, 覆い, etc.; paragraph 2 says that when these are difficult to install, 防網を張り (stretch a safety net) and have workers use 要求性能墜落制止用器具; Art. 521, paragraph 2 requires the equipment and attachment facilities to be inspected as needed.
(2) Wrong: Art. 519 does not require scaffolds or midrails; access equipment and ladders are not fall prevention measures at platform edges.
(3) Wrong: (ハ) must be stretching a safety net, not installing access equipment.
(4) Wrong: (イ) and (ロ) must be enclosures and handrails; (ニ) is not ladders.
Vocabulary:
• 墜落 (ついらく): Fall (from a height)
• 開口部 (かいこうぶ): Opening
• 囲い (かこい): Enclosure, guard
• 防網 (ぼうもう): Safety net
• 要求性能墜落制止用器具 (ようきゅうせいのうついらくせいしようきぐ): Fall-arrest equipment meeting performance requirements'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 63 and q.correct_answer = 0;

-- No.64
update public.questions q set
  question_en = 'Under the Ordinance on Industrial Safety and Health, how many of the four statements ① to ④ about what an employer must do for work using vehicle-type construction machines are correct?
① When the operator leaves the operating position, the employer must have them lower the bucket or other work equipment to the ground, stop the engine and apply the travel brake.
② When a guide is posted for operation, fixed signals must be decided and given, and the operator must follow them.
③ When working with a vehicle-type construction machine, the functions of the brakes and clutch must be inspected before work starts that day.
④ When working with a vehicle-type construction machine, the employer must not let workers ride anywhere other than the passenger seats.',
  options_en = '["One", "Two", "Three", "Four"]'::jsonb,
  explanation_en = 'Correct answer: (4).
① Correct: Art. 160 of the Ordinance on Industrial Safety and Health (lower the work equipment, stop the engine and apply the brake to prevent runaway).
② Correct: Art. 159 (signals must be set, and the operator must follow them).
③ Correct: Art. 170 (inspect the brakes and clutch before starting work that day).
④ Correct: Art. 162 (no riding outside the seats).
(1) Wrong: the number of correct statements is not 1.
(2) Wrong: the number of correct statements is not 2.
(3) Wrong: the number of correct statements is not 3.
(4) Correct: ①②③④ are all correct.
Vocabulary:
• 車両系建設機械 (しゃりょうけいけんせつきかい): Vehicle-type construction machine
• 誘導者 (ゆうどうしゃ): Guide, signal person
• 原動機 (げんどうき): Engine, prime mover
• 点検 (てんけん): Inspection
• 乗車席 (じょうしゃせき): Riding seat'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 64 and q.correct_answer = 3;

-- No.65
update public.questions q set
  question_en = 'Which combination lists ALL and ONLY the appropriate statements among ① to ④ about preparing an $\bar{x}$−R control chart?
① Calculate the mean value $\bar{x}$ of the samples of each group, and R, the difference between the maximum measured value and the mean of each group.
② The center line values of the $\bar{x}$ chart and R chart are the medians of $\bar{x}$ and R respectively.
③ Calculate the upper and lower control limit lines of the $\bar{x}$ chart and R chart with their respective control limit formulas.
④ Enter the center lines, control limit lines and the calculated $\bar{x}$ and R on control chart paper.',
  options_en = '["①②", "①③", "②④", "③④"]'::jsonb,
  explanation_en = 'Correct answer: (4).
① Wrong: R is the range = maximum − MINIMUM in the group.
② Wrong: the center line is the MEAN of the $\bar{x}$ values ($\bar{\bar{x}}$) and of the R values ($\bar{R}$), not the median.
③ Correct: UCL and LCL are calculated by formulas, e.g. $\bar{\bar{x}} \pm A_2\bar{R}$ for the $\bar{x}$ chart and $D_4\bar{R}$, $D_3\bar{R}$ for the R chart.
④ Correct: draw the center and limit lines, then plot the points of $\bar{x}$ and R on the chart.
(1) Wrong: ① and ② are both wrong.
(2) Wrong: it contains ① (wrong).
(3) Wrong: it contains ② (wrong).
(4) Correct: ③ and ④ are both appropriate.
Vocabulary:
• 管理図 (かんりず): Control chart
• 平均値 (へいきんち): Mean value
• 中心線 (ちゅうしんせん): Center line
• 管理限界線 (かんりげんかいせん): Control limit line
• 中央値 (ちゅうおうち): Median'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 65 and q.correct_answer = 3;

-- No.66
update public.questions q set
  question_en = 'Which combination lists ALL and ONLY the appropriate statements among ① to ④ about quality control of embankment compaction?
① Construction with ICT construction machines is expected to improve productivity, support work style reform and be used for quality control, etc.
② An embankment is compacted to obtain the required strength characteristics, such as slope stability and higher bearing capacity of the soil.
③ In the method specification system, the type of compaction machine, number of passes, spreading thickness of the fill material, etc. are specified.
④ In the quality specification system, the client decides the compaction method and instructs the contractor.',
  options_en = '["①②", "③④", "①②③", "②③④"]'::jsonb,
  explanation_en = 'Correct answer: (3).
① Correct: ICT construction raises productivity, saves labor and supports quality control.
② Correct: compaction aims at slope stability, bearing capacity and less settlement.
③ Correct: the 工法規定方式 specifies the compaction machine, number of passes and layer thickness.
④ Wrong: in the 品質規定方式, the documents specify the QUALITY to be achieved (degree of compaction, etc.) and the contractor chooses the method.
(1) Wrong: ③ (also appropriate) is missing.
(2) Wrong: it contains ④ (wrong) and lacks ① and ②.
(3) Correct: ①②③ are all appropriate.
(4) Wrong: it contains ④ (wrong) and lacks ①.
Vocabulary:
• 盛土 (もりど): Embankment, fill
• 締固め (しめかため): Compaction
• 工法規定方式 (こうほうきていほうしき): Method specification system
• 品質規定方式 (ひんしつきていほうしき): Quality specification system
• 敷均し厚さ (しきならしあつさ): Spreading thickness'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-2' and q.question_number = 66 and q.correct_answer = 2;

commit;

-- Báo cho API biết cột mới
notify pgrst, 'reload schema';

-- Kiểm tra: phải ra 66
select count(*) as da_dich from public.questions q join public.exams e on e.id = q.exam_id
where e.year_label = 'R6-2' and q.question_en is not null;
