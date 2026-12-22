-- Bản dịch tiếng Anh đề R7-2 (No.1–66). Sinh bởi scripts/export_en_sql.py — sửa ở scripts/data/R7-2/en_*.json rồi xuất lại.
-- Chạy trong Supabase → SQL Editor. Chỉ thêm / ghi 3 cột tiếng Anh, không đụng dữ liệu cũ; chạy lại vẫn an toàn.

begin;

alter table public.questions add column if not exists question_en text;
alter table public.questions add column if not exists options_en jsonb;
alter table public.questions add column if not exists explanation_en text;

-- No.1
update public.questions q set
  question_en = 'Using the symbols in the schematic diagram of soil composition below, which formula correctly gives the "density of soil particles $\rho_s$"?',
  options_en = '["$\\rho_s = \\frac{m}{V}$ (total mass / total volume)", "$\\rho_s = \\frac{m_s}{V_s}$ (mass of soil particles / volume of soil particles)", "$\\rho_s = \\frac{V_v}{V_s}$ (volume of voids / volume of soil particles)", "$\\rho_s = \\frac{V_w}{V_v}$ (volume of water / volume of voids)"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Correct: the density of soil particles (土粒子の密度) is the mass of the particles only, $m_s$, divided by the volume of the particles only, $V_s$: $\rho_s = \frac{m_s}{V_s}$ (g/cm³, usually about 2.6–2.7 g/cm³).
(1) Wrong: $\frac{m}{V}$ is the wet density of soil $\rho_t$ (湿潤密度), for the whole soil including particles, water and air.
(3) Wrong: $\frac{V_v}{V_s}$ is the void ratio $e$ (間隙比), which has no unit.
(4) Wrong: $\frac{V_w}{V_v}$ (× 100) is the degree of saturation $S_r$ (飽和度).
Also remember: water content $w = \frac{m_w}{m_s} \times 100$ (%), dry density $\rho_d = \frac{m_s}{V}$.
Vocabulary:
• 土粒子 (どりゅうし): Soil particle
• 密度 (みつど): Density
• 湿潤密度 (しつじゅんみつど): Wet density
• 間隙比 (かんげきひ): Void ratio
• 模式図 (もしきず): Schematic diagram'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 1 and q.correct_answer = 1;

-- No.2
update public.questions q set
  question_en = 'Which combination of words and numbers appropriately fills blanks イ, ロ and ハ in the following text about the soil boring log?
The $N$ value is usually measured at every [イ] m of depth. It is measured for the initial penetration of [ロ] cm, and this [ハ] is the $N$ value.',
  options_en = '["イ: 0.5　ロ: 30　ハ: number of blows", "イ: 0.5　ロ: 10　ハ: settlement", "イ: 1　ロ: 30　ハ: number of blows", "イ: 1　ロ: 10　ハ: settlement"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(イ) 1 m: the standard penetration test (標準貫入試験, SPT) is usually done at every 1 m of depth; in the figure the depth column reads 1.00, 2.00, 3.00 … m.
(ロ) 30 cm: after 15 cm of preliminary driving, a 63.5 kg hammer falls freely from 76 cm, and the blows needed to drive the sampler another 30 cm are counted (shown as 7/30, 17/30, etc.; 50/12 in hard gravel means 50 blows drove it only 12 cm).
(ハ) 打撃回数: the number of blows needed for 30 cm of penetration is the $N$ value.
(1), (2), (4) Wrong: an interval of 0.5 m, a penetration of 10 cm or "settlement" does not match the definition of the $N$ value (10 cm is only the interval for recording blows at 10/20/30 cm).
Vocabulary:
• 土質柱状図 (どしつちゅうじょうず): Soil boring log
• 標準貫入試験 (ひょうじゅんかんにゅうしけん): Standard penetration test (SPT)
• 打撃回数 (だげきかいすう): Number of blows
• 貫入量 (かんにゅうりょう): Amount of penetration
• N値 (エヌち): N-value'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 2 and q.correct_answer = 2;

-- No.3
update public.questions q set
  question_en = 'Which figure is the appropriate bending moment diagram when a concentrated load $P$ acts on the simple beam shown below?
Ignore the self-weight of the beam.',
  options_en = '["Figure (1)", "Figure (2)", "Figure (3)", "Figure (4)"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Correct: for a simple beam of span $L$ with a concentrated load $P$ at midspan, the reactions are $R_A = R_B = \frac{P}{2}$. The moment at distance $x$ from the left support ($x \le \frac{L}{2}$) is $M_x = \frac{P}{2}x$ → it increases linearly from 0 at the support to $M_{max} = \frac{PL}{4}$ at midspan, then decreases symmetrically to 0. The beam sags and its bottom is in tension → positive moment, drawn below the beam axis → a triangle marked ⊕.
(1) Wrong: two stepped rectangles are the shear force diagram of this beam ($+\frac{P}{2}$ / $-\frac{P}{2}$).
(2) Wrong: a sloping line through 0 at midspan is the shear force diagram of a beam under a uniformly distributed load.
(3) Wrong: the triangular shape is right but the sign is negative; a simple beam under a downward load has no negative moment.
Vocabulary:
• 単純梁 (たんじゅんばり): Simple beam
• 集中荷重 (しゅうちゅうかじゅう): Concentrated load
• 曲げモーメント図 (まげモーメントず): Bending moment diagram
• せん断力図 (せんだんりょくず): Shear force diagram
• 自重 (じじゅう): Self-weight'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 3 and q.correct_answer = 3;

-- No.4
update public.questions q set
  question_en = 'In the figure below, forces $P_1$ and $P_2$ act around point O in the directions of the arrows. Which value of the moment of force about point O ($M_o$) is correct?
Moments about point O are positive when clockwise and negative when counterclockwise.',
  options_en = '["$M_o$ = 45 [kN・m]", "$M_o$ = 25 [kN・m]", "$M_o$ = 10 [kN・m]", "$M_o$ = 5 [kN・m]"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Correct: $M_o = 5$ kN・m.
Moment = force × lever arm (perpendicular distance from O to the line of action of the force).
• $P_1 = 5$ kN upward, 5 m to the left of O → clockwise: $+5 \times 5 = +25$ kN・m.
• $P_2 = 10$ kN upward, 2 m to the right of O → counterclockwise: $-10 \times 2 = -20$ kN・m.
$M_o = 25 - 20 = 5$ kN・m (positive → clockwise).
(1) Wrong: 45 = 25 + 20 adds both without considering the direction of rotation.
(2) Wrong: 25 counts only $P_1$.
(3) Wrong: 10 = 5 × 2 pairs a force with the wrong lever arm.
Vocabulary:
• 力のモーメント (ちからのモーメント): Moment of force
• 時計まわり (とけいまわり): Clockwise
• 反時計まわり (はんとけいまわり): Counterclockwise
• 符号 (ふごう): Sign (+/−)
• 矢印 (やじるし): Arrow'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 4 and q.correct_answer = 3;

-- No.5
update public.questions q set
  question_en = 'When the velocity of water passing through the pipe with steady flow shown below is $v_1 = 2.0$ m/s, which value of $v_2$ is appropriate?
Ignore the energy loss due to the enlargement of the cross section.',
  options_en = '["0.16 m/s", "0.32 m/s", "0.40 m/s", "0.80 m/s"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Correct: 0.32 m/s.
In steady flow the discharge is constant (continuity equation): $Q = A_1 v_1 = A_2 v_2$.
The area of a circular pipe is $A = \frac{\pi D^2}{4}$ → $v_2 = v_1 \times \frac{A_1}{A_2} = v_1 \times \left(\frac{D_1}{D_2}\right)^2$.
$v_2 = 2.0 \times \left(\frac{20}{50}\right)^2 = 2.0 \times 0.16 = 0.32$ m/s.
(1) Wrong: 0.16 is only the area ratio $\left(\frac{20}{50}\right)^2$, not multiplied by $v_1$.
(3) Wrong: 0.40 is the diameter ratio $\frac{20}{50}$ (not squared).
(4) Wrong: 0.80 = 2.0 × 0.40 uses the diameter ratio instead of the area ratio.
Vocabulary:
• 定常流 (ていじょうりゅう): Steady flow
• 流速 (りゅうそく): Flow velocity
• 流量 (りゅうりょう): Discharge, flow rate
• 断面積 (だんめんせき): Cross-sectional area
• 連続の式 (れんぞくのしき): Continuity equation'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 5 and q.correct_answer = 1;

-- No.6
update public.questions q set
  question_en = 'Which of the following statements about construction machines used for earthwork is NOT appropriate?',
  options_en = '["A motor grader is used for spreading and compacting soil.", "A scraper is used for the series of operations of excavating and loading, medium-distance hauling and spreading.", "A backhoe is used for foundation excavation, trench excavation and slope finishing.", "A bulldozer is used for clearing and grubbing and for short-distance hauling of soil."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: a motor grader (モータグレーダ) has a long blade between its axles for spreading (敷均し), shaping (整形), finishing gravel roads, cutting side ditches, etc. It is NOT a compaction machine. Compaction is done with tire rollers, vibratory rollers, road rollers, etc.
(2) Correct: a scraper (スクレーパ) digs and loads soil into its own bowl, hauls it a medium distance and spreads it: one machine does the whole sequence.
(3) Correct: a backhoe (バックホウ) digs below its standing level → suited to foundation and trench excavation and slope finishing.
(4) Correct: a bulldozer (ブルドーザ) is used for clearing and grubbing (伐開除根), pushing soil over short distances (under about 60 m) and spreading.
Vocabulary:
• 敷均し (しきならし): Spreading
• 締固め (しめかため): Compaction
• 伐開除根 (ばっかいじょこん): Clearing and grubbing
• 溝掘り (みぞぼり): Trench excavation
• 運搬 (うんぱん): Hauling'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 6 and q.correct_answer = 0;

-- No.7
update public.questions q set
  question_en = 'Which combination of slope protection "Work type" and "Main purpose" is NOT appropriate?
[Work type] [Main purpose]',
  options_en = '["Mortar spraying works: preventing collapse of a sliding soil mass", "Block masonry retaining wall works: resisting earth pressure to prevent collapse", "Strip sodding works: preventing erosion of the embankment surface", "Seed spraying works: preventing erosion by rainwater"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Wrong: mortar spraying (モルタル吹付工) covers the surface of rock slopes that weather or crack easily, to prevent weathering, erosion and rockfall (風化・侵食防止). It cannot hold a sliding soil mass; that needs ground anchors (グラウンドアンカー工), cast-in-place concrete frames, retaining walls, etc.
(2) Correct: a block masonry retaining wall (ブロック積擁壁工) resists earth pressure (土圧) and prevents the slope from collapsing.
(3) Correct: strip sodding (筋芝工) places horizontal strips of turf during filling to prevent erosion of the embankment surface.
(4) Correct: seed spraying (種子吹付工) sprays a mix of seeds, fertilizer and moisture-retaining material to grow vegetation and prevent rain erosion.
Vocabulary:
• 法面保護工 (のりめんほごこう): Slope protection works
• 吹付工 (ふきつけこう): Spraying works
• 擁壁 (ようへき): Retaining wall
• 浸食防止 (しんしょくぼうし): Erosion prevention
• 崩壊防止 (ほうかいぼうし): Collapse prevention'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 7 and q.correct_answer = 0;

-- No.8
update public.questions q set
  question_en = 'Which of the following statements about embankment construction is NOT appropriate?',
  options_en = '["When an embankment is built, it is first examined whether the foundation ground may undergo differential settlement or failure after completion.", "When an embankment is built on soft ground that does not provide trafficability for construction machines, measures by the ground freezing method are taken first.", "The spreading thickness of an embankment depends on conditions such as its purpose, the compaction machine and method, and the required degree of compaction.", "Compaction at the edges of an embankment and near slopes tends to be insufficient, so it must be done carefully."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: when soft ground lacks trafficability (トラフィカビリティー), the usual measure is surface treatment (表層処理工法): a sand mat (サンドマット), geotextiles, mixing lime or cement into the surface layer, or using crawler machines with low ground pressure. The freezing method (凍結工法) freezes the water in the soil to stop water or strengthen the ground temporarily during tunneling or deep excavation; it is very costly and is not used for machine trafficability on embankments.
(1) Correct: before filling, the foundation ground must be checked for differential settlement and sliding failure.
(3) Correct: the thickness of each layer is decided by the purpose, compaction machine, method and required degree of compaction (for roads: embankment body 路体 about 35–45 cm spread to give ≤ 30 cm compacted; subgrade 路床 about 25–30 cm spread to give ≤ 20 cm compacted).
(4) Correct: machines cannot easily reach the edges and slopes, so compaction tends to be insufficient → overfill and trim, or compact carefully with small machines.
Vocabulary:
• 盛土 (もりど): Embankment, fill
• 不同沈下 (ふどうちんか): Differential settlement
• 軟弱地盤 (なんじゃくじばん): Soft ground
• 凍結工法 (とうけつこうほう): Ground freezing method
• 敷均し厚さ (しきならしあつさ): Spreading thickness'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 8 and q.correct_answer = 1;

-- No.9
update public.questions q set
  question_en = 'Which of the following soft ground improvement methods is a loading method?',
  options_en = '["Vibroflotation method", "Deep well method", "Preloading method", "Well point method"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Correct: the preloading method (プレローディング工法) places a load (usually fill) on soft ground beforehand so that consolidation and settlement occur early and strength increases; the load is then removed and the structure is built. The surcharge method (サーチャージ工法) is also in the 載荷工法 group.
(1) Wrong: the バイブロフローテーション工法 inserts a vibrator with water jets into loose sand and compacts it while adding gravel or sand → compaction method (締固め工法).
(2) Wrong: the ディープウェル工法 pumps groundwater from deep wells → groundwater lowering method (地下水位低下工法).
(4) Wrong: the ウェルポイント工法 lowers the groundwater level with many vacuum well points → also a groundwater lowering method.
Vocabulary:
• 軟弱地盤 (なんじゃくじばん): Soft ground
• 改良工法 (かいりょうこうほう): Improvement method
• 載荷工法 (さいかこうほう): Loading method
• 圧密 (あつみつ): Consolidation
• 地下水位低下工法 (ちかすいいていかこうほう): Groundwater lowering method'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 9 and q.correct_answer = 2;

-- No.10
update public.questions q set
  question_en = 'Which of the following statements about the properties of aggregate used in concrete is NOT appropriate?',
  options_en = '["A spherical aggregate shape is better than a flat or elongated one.", "Using aggregate with a large abrasion loss improves the abrasion resistance of concrete.", "Concrete made with aggregate of high water absorption has lower resistance to frost damage.", "Grading is the degree to which large and small aggregate particles are mixed."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: a large abrasion loss (すり減り減量, Los Angeles test) means the aggregate is soft and wears easily → the abrasion resistance of the concrete DECREASES. For high abrasion resistance (pavements, spillways, channels), use aggregate with a small abrasion loss.
(1) Correct: nearly spherical (or cubic) particles make concrete easy to work with less water and mortar; flat or elongated particles reduce workability and strength.
(3) Correct: highly absorbent aggregate is usually porous; water in its pores expands when it freezes → frost damage (凍害).
(4) Correct: grading (粒度) shows the distribution of large and small particle sizes and is evaluated by sieve analysis (grading curve, fineness modulus).
Vocabulary:
• 骨材 (こつざい): Aggregate
• 粒形 (りゅうけい): Particle shape
• すり減り減量 (すりへりげんりょう): Abrasion loss
• 吸水率 (きゅうすいりつ): Water absorption
• 耐凍害性 (たいとうがいせい): Frost resistance'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 10 and q.correct_answer = 1;

-- No.11
update public.questions q set
  question_en = 'Which of the following statements about the mix proportions of concrete is appropriate?',
  options_en = '["The slump is made as large as possible within the range that allows the required construction.", "The unit water content is made as large as possible within the range that gives the required workability.", "The sand-aggregate ratio is the absolute volume ratio of fine aggregate to total aggregate, expressed as a percentage.", "The water-cement ratio is the absolute volume ratio of water to cement in concrete, expressed as a percentage."]'::jsonb,
  explanation_en = '(3) is the appropriate statement.
(3) Correct: sand-aggregate ratio s/a = absolute volume of fine aggregate ÷ absolute volume of all aggregate × 100 (%).
(1) Wrong: the slump should be as SMALL as possible within the workable range (a large slump causes segregation and needs more water).
(2) Wrong: the unit water content should be as SMALL as possible within the range that gives the required workability (more water → shrinkage, cracks, lower durability).
(4) Wrong: the water-cement ratio W/C is a MASS ratio (質量比) of water to cement, not an absolute volume ratio.
Vocabulary:
• 配合 (はいごう): Mix proportion
• 単位水量 (たんいすいりょう): Unit water content (kg/m³)
• 細骨材率 (さいこつざいりつ): Sand-aggregate ratio (s/a)
• 絶対容積 (ぜったいようせき): Absolute volume
• 水セメント比 (みずセメントひ): Water-cement ratio (W/C)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 11 and q.correct_answer = 2;

-- No.12
update public.questions q set
  question_en = 'Which of the following statements about various types of concrete is NOT appropriate?',
  options_en = '["Construction as cold weather concreting is needed when the daily mean temperature is expected to be 4 ℃ or lower.", "With mass concrete, attention must be paid to cracks accompanying temperature stress in the structure due to the alkali-silica reaction of cement.", "Under the Standard Specifications for Concrete Structures, high-strength concrete has a design strength of 50 to 100 $\\mathrm{N/mm^2}$.", "For underwater concrete, a tremie pipe or concrete pump is in principle used so that the materials do not segregate in still water."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: the thermal stress (温度応力) in mass concrete comes from the HEAT OF HYDRATION (水和熱) of cement, not from the alkali-silica reaction (ASR), which is deterioration caused by reactive aggregate that expands.
(1) Correct: cold weather concreting applies when the daily mean temperature is expected to be ≤ 4℃.
(3) Correct: the Standard Specifications treat concrete with a design strength of 50–100 N/mm² as high-strength concrete.
(4) Correct: underwater concrete is in principle placed through a tremie pipe or concrete pump in still water to avoid segregation.
Vocabulary:
• 寒中コンクリート (かんちゅうコンクリート): Cold weather concrete
• マスコンクリート: Mass concrete
• 温度応力 (おんどおうりょく): Thermal stress
• アルカリシリカ反応 (アルカリシリカはんのう): Alkali-silica reaction (ASR)
• トレミー管 (トレミーかん): Tremie pipe'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 12 and q.correct_answer = 1;

-- No.13
update public.questions q set
  question_en = 'Which of the following statements about the curing of concrete is NOT appropriate?',
  options_en = '["Regardless of the type of cement, the curing period is made shorter when the daily mean temperature is low than when it is high.", "In curing, the concrete is kept moist by sprinkling, ponding, etc.", "When there is a risk of early frost damage, curing is done by supplying heat with a jet heater, etc.", "When type B blended cement is used, the curing period is longer than when ordinary Portland cement is used."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: at low temperatures hydration is slow and strength develops slowly → the moist curing period must be LONGER (e.g. ordinary cement: about 5 days at ≥15℃, about 7 days at ≥10℃, about 9 days at ≥5℃).
(2) Correct: keeping concrete moist by sprinkling, ponding, wet mats, etc. is the basic rule of curing.
(3) Correct: when early freezing is possible, cover the concrete and supply heat (jet heater, etc.) to keep it warm.
(4) Correct: type B blended cement (blast-furnace slag, fly ash) gains early strength slowly → longer curing than ordinary cement.
Vocabulary:
• 養生 (ようじょう): Curing
• 日平均気温 (にちへいきんきおん): Daily mean temperature
• 湛水 (たんすい): Ponding
• 初期凍害 (しょきとうがい): Early frost damage
• 混合セメント (こんごうセメント): Blended cement'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 13 and q.correct_answer = 0;

-- No.14
update public.questions q set
  question_en = 'Which of the following statements about the characteristics of pile drivers for precast piles is NOT appropriate?',
  options_en = '["A vibratory hammer pushes the pile into the ground with vibration and the weight of the vibrator and pile.", "A diesel hammer strikes the pile with great force and involves noise, vibration and oil scatter.", "With a hydraulic hammer, the striking force on the pile can be adjusted by adjusting the drop height of the ram.", "A drop hammer drives the pile by dropping a hammer that weighs no more than the pile."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: with a drop hammer, the hammer must weigh AS MUCH AS OR MORE THAN the pile (usually about 1–3 times); a lighter hammer drives poorly and easily damages the pile head.
(1) Correct: a vibratory hammer reduces friction by vibration, and the pile sinks under the weight of the vibrator + pile.
(2) Correct: a diesel hammer has a large driving force but causes noise, vibration, oil scatter and smoke.
(3) Correct: the drop height of the ram of a hydraulic hammer can be adjusted → adjustable force, low noise, no oil scatter.
Vocabulary:
• 既製杭 (きせいぐい): Precast pile
• 杭打ち機 (くいうちき): Pile driver
• 打撃力 (だげきりょく): Driving force
• 落下高さ (らっかたかさ): Drop height
• ドロップハンマ: Drop hammer'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 14 and q.correct_answer = 3;

-- No.15
update public.questions q set
  question_en = 'Which of the following statements about various cast-in-place pile methods is appropriate?',
  options_en = '["In the earth drill method, a casing is set up and the hole wall below it is stabilized with bentonite slurry.", "The reverse circulation method is difficult where there is much spring water, and care is needed against oxygen deficiency, etc.", "In the shinso (deep foundation shaft) method, a casing tube is inserted into the ground and the soil inside it is excavated.", "In the all-casing method, the excavated hole is filled with water, which is sucked up to the surface together with the excavated soil."]'::jsonb,
  explanation_en = '(1) is the appropriate statement.
(1) Correct: the earth drill method sets a short casing in the surface layer (表層ケーシング) and stabilizes the deeper wall with bentonite slurry.
(2) Wrong: this describes the SHINSO method (深礎工法): workers dig in the hole, so it is difficult with much groundwater and needs care against oxygen deficiency and toxic gas. The reverse circulation method uses hydrostatic pressure and can be used where there is much water.
(3) Wrong: inserting a casing tube and excavating inside it is the ALL-CASING method (オールケーシング工法). A shinso shaft is dug by hand or small machines and held with corrugated steel plates and rings.
(4) Wrong: filling the hole with water and sucking it up with the soil is the REVERSE CIRCULATION method (リバースサーキュレーション工法).
Vocabulary:
• 場所打ち杭 (ばしょうちぐい): Cast-in-place pile
• 孔壁 (こうへき): Borehole wall
• ベントナイト泥水 (ベントナイトでいすい): Bentonite slurry
• 深礎工法 (しんそこうほう): Shinso (deep foundation shaft) method
• 酸欠 (さんけつ): Oxygen deficiency'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 15 and q.correct_answer = 0;

-- No.16
update public.questions q set
  question_en = 'Which combination of earth retaining wall "Type" and "Characteristics" is appropriate?
[Type] … [Characteristics]',
  options_en = '["Soldier piles and lagging … Highly watertight; suited to ground with a high groundwater level", "Steel sheet piles … Little deflection during excavation; easy to construct", "Diaphragm wall … Extremely rigid; suited to very deep excavation", "Column-type pile wall … Low rigidity; suited to shallow excavation"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Correct: a diaphragm wall (cast-in-place reinforced concrete) has very high rigidity and watertightness and is used for deep, large excavations.
(1) Wrong: soldier piles and lagging have gaps between the boards, so watertightness is LOW; they suit ground with a low groundwater level (or after dewatering).
(2) Wrong: steel sheet piles are watertight but not very rigid, so deflection during excavation is LARGE.
(4) Wrong: a column-type wall (soil-cement columns with H-beam cores) has HIGH rigidity and good watertightness and suits deep excavation.
Vocabulary:
• 土留め壁 (どどめへき): Earth retaining wall
• 親杭・横矢板 (おやぐい・よこやいた): Soldier piles and lagging
• 遮水性 (しゃすいせい): Watertightness
• 連続地中壁 (れんぞくちちゅうへき): Diaphragm wall
• 剛性 (ごうせい): Rigidity'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 16 and q.correct_answer = 2;

-- No.17
update public.questions q set
  question_en = 'Which combination of "Type of steel" and "Main use" is appropriate?
[Type of steel] … [Main use]',
  options_en = '["Cast iron … Bridge bearings, expansion joints", "Pipes … Foundation piles, columns", "Steel bars … Cables of suspension and cable-stayed bridges", "Wire rods … Reinforcing bars, prestressing steel bars"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Correct: steel pipes (鋼管) are used for foundation piles (steel pipe piles), props and columns.
(1) Wrong: cast iron is brittle and weak in tension and impact; bridge bearings and expansion joints usually use CAST STEEL (鋳鋼). Cast iron is used for water pipes, manhole covers, etc.
(3) Wrong: the cables of suspension and cable-stayed bridges are made of WIRE (線材, high-strength steel wire).
(4) Wrong: reinforcing bars and prestressing bars are STEEL BARS (棒鋼).
→ The uses in (3) and (4) are swapped.
Vocabulary:
• 鋳鉄 (ちゅうてつ): Cast iron
• 支承 (ししょう): Bearing (bridge support)
• 伸縮継手 (しんしゅくつぎて): Expansion joint
• 棒鋼 (ぼうこう): Steel bar
• 線材 (せんざい): Wire rod'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 17 and q.correct_answer = 1;

-- No.18
update public.questions q set
  question_en = 'Among erection methods for steel road bridges, which is generally used at a site that crosses a road, railway, etc. and where neither the space under the girders nor anchor facilities can be used?',
  options_en = '["Bent method using a mobile crane", "Erection method using full staging", "Launching method using a launching nose", "Direct suspension method using a cable crane"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Correct: in the launching method, the girder is assembled behind the abutment and pushed out over the span with a launching nose, needing no temporary supports below and no anchors → used over roads and railways.
(1) Wrong: the bent method (ベント工法) needs temporary supports under the girder and crane access → it needs space under the girders.
(2) Wrong: full staging occupies all the space under the girders.
(4) Wrong: the cable crane method is used over valleys and deep rivers and needs anchors (アンカー) for the cables.
Vocabulary:
• 架設工法 (かせつこうほう): Erection method
• 桁下空間 (けたしたくうかん): Clearance under the girder
• ベント: Bent (temporary support)
• 送出し工法 (おくりだしこうほう): Launching method
• 手延機 (てのべき): Launching nose'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 18 and q.correct_answer = 2;

-- No.19
update public.questions q set
  question_en = 'Which combination of concrete "Deterioration mechanism" and "Deterioration factor" is NOT appropriate?
[Deterioration mechanism] … [Deterioration factor]',
  options_en = '["Fatigue … Repeated loads", "Salt damage … Chloride ions", "Chemical attack … Carbon dioxide", "Frost damage … Freeze-thaw action"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Wrong: CO₂ causes CARBONATION (中性化). Chemical attack (化学的侵食) is caused by acids, sulfates, sewage, etc. that dissolve and destroy concrete.
(1) Correct: fatigue is caused by repeated loads (e.g. bridge decks under traffic).
(2) Correct: salt damage: chloride ions penetrate and rust the reinforcement.
(4) Correct: frost damage: water in concrete repeatedly freezes and thaws, causing scaling and cracks.
Vocabulary:
• 劣化機構 (れっかきこう): Deterioration mechanism
• 塩害 (えんがい): Salt damage
• 化学的侵食 (かがくてきしんしょく): Chemical attack
• 中性化 (ちゅうせいか): Carbonation (neutralization)
• 凍結融解作用 (とうけつゆうかいさよう): Freeze-thaw action'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 19 and q.correct_answer = 2;

-- No.20
update public.questions q set
  question_en = 'Which of the following statements about rivers is NOT appropriate?',
  options_en = '["In a river, a shallow, fast-flowing part is called a pool (fuchi) and a deep, slow-flowing part is called a riffle (se).", "An open levee (kasumi-tei) is one whose levees overlap to suit the terrain, since its downstream end is open and water flows back during floods.", "The side with the flowing river water is called the river side (teigaichi), and the side protected by the levee is called the land side (teinaichi).", "As for levee slopes, the side with the river water is called the front slope, and the side protected by the levee is called the back slope."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: they are swapped. The shallow, fast part is 瀬 (せ, riffle) and the deep, slow part is 淵 (ふち, pool).
(2) Correct: an open levee is discontinuous with overlapping sections; its downstream end is open, so flood water flows back between the levees and is stored temporarily, then drains into the river as the level falls.
(3) Correct: the side with river water is 堤外地 (river side) and the protected side (houses, etc.) is 堤内地 (land side).
(4) Correct: the river-side slope is 表法面 (front slope) and the land-side slope is 裏法面 (back slope).
Vocabulary:
• 瀬 (せ): Riffle (shallow, fast-flowing part)
• 淵 (ふち): Pool (deep, slow-flowing part)
• 霞堤 (かすみてい): Open levee (kasumi-tei)
• 堤外地 / 堤内地 (ていがいち / ていないち): River side / protected land side of a levee
• 表法面 / 裏法面 (おもてのりめん / うらのりめん): River-side slope / land-side slope'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 20 and q.correct_answer = 0;

-- No.21
update public.questions q set
  question_en = 'Which of the following statements about the structure and functions of river revetments is NOT appropriate?',
  options_en = '["High-water revetments are built in rivers with a compound cross section to protect the front slope at high water.", "Low-water revetments are built to maintain the low-water channel and prevent scouring of the high-water bed, etc.", "Where the levee slope is gentle and the flow velocity is low, slope covering works are built with kenchi (wedge-shaped) blocks.", "Foot protection works are built at water-colliding fronts of swift rivers, etc. to prevent bed scour and protect the foundation works, etc."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(1) Correct: a high-water revetment (高水護岸) protects the river-side slope of the levee at flood level in a river with a compound cross section.
(2) Correct: a low-water revetment (低水護岸) stabilizes the low-water channel and prevents scouring of the high-water bed (高水敷).
(3) Wrong: kenchi blocks (間知ブロック) are used on steep slopes and where the flow is fast. Where the slope is gentle and the flow slow, flat concrete blocks (平張りコンクリートブロック) are used.
(4) Correct: foot protection (根固工) in front of the revetment toe, where swift flow hits the bank, prevents bed scour and protects the foundation.
Vocabulary:
• 護岸 (ごがん): Revetment, bank protection
• 高水敷 (こうすいじき): High-water channel (flood plain)
• 法覆工 (のりおおいこう): Slope covering works
• 間知ブロック (けんちブロック): Kenchi block
• 根固工 (ねがためこう): Foot protection works
• 水衝部 (すいしょうぶ): Part hit by the main current'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 21 and q.correct_answer = 2;

-- No.22
update public.questions q set
  question_en = 'Which of the following statements about sabo dams is NOT appropriate?',
  options_en = '["Side wall revetments are provided to prevent water falling from the overflow section from eroding the left and right banks.", "The dam foundation is usually embedded 0.5 m or more when the foundation ground is bedrock.", "The wings are built strong enough to resist the impact of flowing soil and stones, etc.", "The downstream slope of the main dam is generally about 1:0.2."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(1) Correct: side wall revetments (側壁護岸) protect both banks downstream from erosion by water falling over the spillway.
(2) Wrong: a sabo dam is usually embedded 1 m or more in bedrock (2 m or more in soil or gravel), not 0.5 m.
(3) Correct: the wings (袖) must be strong against the impact of rocks and driftwood; their tops usually rise toward the banks so that water does not overflow them.
(4) Correct: the downstream slope is usually steep, about 1 : 0.2, to reduce damage from stones falling onto the dam face.
Vocabulary:
• 砂防堰堤 (さぼうえんてい): Sabo (erosion control) dam
• 越流部 (えつりゅうぶ): Overflow section
• 根入れ (ねいれ): Embedment depth
• 袖 (そで): Dam wing
• 岩盤 (がんばん): Bedrock'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 22 and q.correct_answer = 1;

-- No.23
update public.questions q set
  question_en = 'Which of the following statements about landslide prevention works is NOT appropriate?',
  options_en = '["Control works stop or ease landslide movement by changing natural conditions such as the terrain.", "Restraint works stop part or all of the landslide movement with structures such as piles.", "Shaft works dig down a well with a cylindrical casing as earth retaining and fill it with concrete to form an unreinforced concrete pile.", "Catchment well works build a well, collect groundwater by catchment borings, etc., and in principle drain it by gravity through pipes inserted in drainage borings."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(1) Correct: 抑制工 (surface drainage, groundwater drainage, soil removal, counterweight fill, etc.) change natural conditions to stop or slow the landslide.
(2) Correct: 抑止工 (piles, anchors, shafts) use structural strength to stop part or all of the movement.
(3) Wrong: シャフト工 digs a large-diameter well (2.5–6.5 m) and fills it with REINFORCED concrete (鉄筋コンクリート) to form a large pile that resists sliding, not an unreinforced one.
(4) Correct: a catchment well gathers groundwater through catchment borings and in principle drains it by gravity through pipes in drainage borings.
Vocabulary:
• 地すべり (じすべり): Landslide
• 抑制工 (よくせいこう): Control works
• 抑止工 (よくしこう): Restraint works
• 井筒 (いづつ): Open caisson, well
• 無筋コンクリート (むきんコンクリート): Plain (unreinforced) concrete'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 23 and q.correct_answer = 2;

-- No.24
update public.questions q set
  question_en = 'Which of the following statements about base and subbase construction for asphalt road pavement is NOT appropriate?',
  options_en = '["For a lower subbase course using granular material, material with a modified CBR of 20% or more is used.", "For a lower subbase course using granular material, the standard finished thickness of one layer is 20 cm or less.", "For an upper base course using mechanically stabilized (graded) material, the standard finished thickness of one layer is 15 cm or less.", "An upper base course using lime-stabilized material is compacted in a dry state 15% or more below the optimum water content."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(1) Correct: granular material for the lower subbase course needs a modified CBR ≥ 20% (graded material for the upper base course ≥ 80%).
(2) Correct: the finished thickness of one granular lower subbase layer is ≤ 20 cm.
(3) Correct: the finished thickness of one graded upper base layer is ≤ 15 cm.
(4) Wrong: a lime-stabilized base is compacted slightly WET, at a water content a little above the optimum (lime needs water to react), not in a dry state.
Vocabulary:
• 路盤 (ろばん): Roadbed
• 下層路盤 (かそうろばん): Lower subbase course
• 上層路盤 (じょうそうろばん): Upper base course
• 修正CBR (しゅうせいシービーアール): Modified CBR
• 石灰安定処理 (せっかいあんていしょり): Lime stabilization
• 最適含水比 (さいてきがんすいひ): Optimum water content'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 24 and q.correct_answer = 3;

-- No.25
update public.questions q set
  question_en = 'Which of the following statements about asphalt paving of roads is appropriate?',
  options_en = '["The standard application rate of tack coat is generally 0.3 to 0.6 $\\ell/\\mathrm{m^2}$.", "Initial rolling is generally done with about 2 passes (1 round trip) of a 10 to 12 t tire roller.", "The initial rolling temperature is generally 90 to 100 ℃.", "Secondary rolling is generally done with an 8 to 20 t road roller, but a 6 to 10 t vibratory roller is sometimes used."]'::jsonb,
  explanation_en = '(1) is the appropriate statement.
(1) Correct: the standard rate of tack coat (asphalt emulsion) is 0.3–0.6 $\ell/\mathrm{m^2}$ (prime coat is larger: 1–2 $\ell/\mathrm{m^2}$).
(2) Wrong: initial rolling is generally done with a 10–12 t steel-wheeled ROAD ROLLER (ロードローラ), about 2 passes (1 round trip), not a tire roller.
(3) Wrong: the initial rolling temperature is generally 110–140℃; 90–100℃ is too low (secondary rolling finishes at about 70–90℃).
(4) Wrong: secondary rolling is generally done with an 8–20 t TIRE ROLLER (タイヤローラ), sometimes a 6–10 t vibratory roller, not a road roller.
Vocabulary:
• タックコート: Tack coat
• 散布量 (さんぷりょう): Application rate
• 初転圧 (しょてんあつ): Initial rolling
• 二次転圧 (にじてんあつ): Secondary rolling
• タイヤローラ: Pneumatic tire roller
• 振動ローラ (しんどうローラ): Vibratory roller'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 25 and q.correct_answer = 0;

-- No.26
update public.questions q set
  question_en = 'Which of the following statements about maintenance and repair methods for asphalt road pavement is NOT appropriate?',
  options_en = '["The injection method fills ruts in the pavement surface with sealing material.", "The patching method fills local depressions, bumps, etc. with paving material as an emergency measure.", "The cutting method cuts off raised parts, etc. of the road surface to eliminate unevenness and level differences.", "The overlay method applies tack coat to the existing pavement and lays asphalt mixture, etc. on top."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: the 注入工法 injects material (grout, asphalt, etc.) into voids under the slab or pavement to fill them and prevent settlement. Filling cracks with sealant is the crack sealing method (シール材注入工法 / ひび割れ充塡); ruts are treated by cutting, overlay, etc.
(2) Correct: patching is a temporary repair of potholes, dents and local level differences with paving material.
(3) Correct: cutting removes raised parts to eliminate unevenness and level differences.
(4) Correct: an overlay applies tack coat to the old surface and adds a layer of asphalt mixture.
Vocabulary:
• 維持修繕 (いじしゅうぜん): Maintenance and repair
• わだち掘れ (わだちぼれ): Rutting
• 充塡 (じゅうてん): Filling
• 切削 (せっさく): Milling, cutting
• 不陸 (ふりく): Surface irregularity'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 26 and q.correct_answer = 0;

-- No.27
update public.questions q set
  question_en = 'Which of the following statements about the characteristics of concrete road pavement is appropriate?',
  options_en = '["Concrete pavement is more flexible than asphalt pavement.", "Concrete pavement uses concrete that is easy to place and shrinks a lot during curing.", "Concrete pavement generally needs no joints because it expands and contracts with temperature changes.", "Concrete pavement is often used in tunnels, on steep slopes, etc."]'::jsonb,
  explanation_en = '(4) is the appropriate statement.
(1) Wrong: concrete pavement is a rigid pavement that deflects little; asphalt pavement is the flexible one.
(2) Wrong: stiff concrete (low slump) with little shrinkage is used; large shrinkage would cause cracks.
(3) Wrong: precisely because it expands and contracts with temperature, joints (contraction and expansion joints) are needed.
(4) Correct: concrete pavement is durable, bright and wear-resistant, so it is often used in tunnels and on steep slopes.
Vocabulary:
• コンクリート舗装 (コンクリートほそう): Concrete pavement
• たわみ性 (たわみせい): Flexibility
• 養生 (ようじょう): Curing
• 収縮 (しゅうしゅく): Shrinkage
• 目地 (めじ): Joint'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 27 and q.correct_answer = 3;

-- No.28
update public.questions q set
  question_en = 'Which of the following statements about dams is NOT appropriate?',
  options_en = '["Preparatory works of a dam project are carried out before the main dam works and include construction roads, spoil banks, etc.", "River diversion works divert the river flow during the construction period so that the main dam works can be carried out reliably.", "Grouting is the most common foundation treatment method, used to reinforce weak parts of the foundation rock of a dam.", "RCD concrete is extremely stiff concrete with a large unit cement content that limits the heat of hydration and prevents cracks."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(1) Correct: preparatory works include construction roads, spoil banks, power and water supply, plants, etc. before the dam body is built.
(2) Correct: river diversion (diversion tunnel, cofferdam, etc.) keeps the river out of the work area during construction.
(3) Correct: grouting (グラウチング) is the most common foundation treatment; it strengthens and seals weak parts of the rock.
(4) Wrong: RCD concrete is extremely stiff concrete with a SMALL unit cement content, which lowers the heat of hydration and limits cracks; more cement would raise the heat.
Vocabulary:
• 準備工 (じゅんびこう): Preparatory works
• 転流工 (てんりゅうこう): River diversion works
• 基礎処理 (きそしょり): Foundation treatment
• 単位セメント量 (たんいセメントりょう): Unit cement content (kg/m³)
• 水和熱 (すいわねつ): Heat of hydration
• 超硬練り (ちょうかたねり): Extremely dry (zero-slump) mix'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 28 and q.correct_answer = 3;

-- No.29
update public.questions q set
  question_en = 'Which of the following statements about excavation in the mountain tunneling method is NOT appropriate?',
  options_en = '["The advancing drift method divides the tunnel cross section into several small sections and gradually enlarges them.", "The bench cut method excavates the full tunnel cross section at once.", "Drill and blast excavation drills holes in the ground, loads them with explosives such as dynamite and blasts the ground loose.", "Mechanical excavation excavates rock with full-face excavators or partial-face machines such as boom headers."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(1) Correct: the advancing drift method excavates small drifts first and then enlarges them; it is used in poor ground.
(2) Wrong: the ベンチカット工法 divides the section into an upper part (top heading) and lower part (bench) and excavates them in stages. Excavating the whole section at once is the full-face method (全断面工法).
(3) Correct: drill and blast = drill holes, load explosives, blast the rock.
(4) Correct: mechanical excavation uses full-face machines (TBM) or partial-face machines such as boom headers.
Vocabulary:
• 山岳工法 (さんがくこうほう): Mountain tunneling method
• 導坑 (どうこう): Pilot heading
• ベンチカット工法 (ベンチカットこうほう): Bench cut method
• 全断面 (ぜんだんめん): Full face, full section
• 発破 (はっぱ): Blasting'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 29 and q.correct_answer = 1;

-- No.30
update public.questions q set
  question_en = 'Which of the following statements about the characteristics of coastal levee types is NOT appropriate?',
  options_en = '["The sloping type suits relatively soft ground where soil for the levee body is not easily obtained.", "The gently sloping type suits cases where a wide site is available or the levee is used for a bathing beach, etc.", "The upright type suits relatively good ground where land for the levee is not easily obtained.", "The composite type suits cases where the water is rather deep and the ground is relatively soft."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: the sloping type (傾斜型) suits relatively soft ground where soil for the levee body is EASILY obtained (it needs much soil and land).
(2) Correct: the gently sloping type (緩傾斜型) needs much land and suits wide sites or use as a bathing beach or recreation area.
(3) Correct: the upright type (直立型) takes little land but concentrates the load, so it needs relatively good ground.
(4) Correct: the composite type (混成型: an upright wall on a sloping mound) suits rather deep water and relatively soft ground.
Vocabulary:
• 海岸堤防 (かいがんていぼう): Coastal levee
• 傾斜型 (けいしゃがた): Sloping type
• 緩傾斜型 (かんけいしゃがた): Gently sloping type
• 直立型 (ちょくりつがた): Upright type
• 混成型 (こんせいがた): Composite type
• 堤防用地 (ていぼうようち): Land for a levee'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 30 and q.correct_answer = 0;

-- No.31
update public.questions q set
  question_en = 'Which of the following statements about the construction of caisson-type composite breakwaters is NOT appropriate?',
  options_en = '["An installed caisson is filled immediately to increase its mass and stability.", "A floating crane is generally used to place the filling material in a caisson.", "The partition walls of a caisson have water passage holes so that the water level can be easily adjusted for towing, refloating and sinking.", "After filling, concrete that serves as a lid is placed on the caisson so that waves do not wash out the filling material."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: filling material (sand, stone) is usually placed by a grab-equipped carrier (ガット船) or an excavator on a barge, etc. A floating crane (起重機船) is used to lift and set caissons, not usually to place filling.
(1) Correct: a newly set caisson is easily moved by waves, so it is filled at once to add weight and stability.
(3) Correct: water passage holes (通水孔) in the partition walls balance the water between compartments and make it easy to adjust when towing (えい航), refloating and sinking (沈設).
(4) Correct: after filling, lid concrete (蓋コンクリート) is placed so that waves do not suck out the filling.
Vocabulary:
• 混成堤 (こんせいてい): Composite breakwater
• 中詰材 (なかづめざい): Filling material
• 起重機船 (きじゅうきせん): Floating crane
• 隔壁 (かくへき): Partition wall, bulkhead
• 沈設 (ちんせつ): Sinking into place'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 31 and q.correct_answer = 1;

-- No.32
update public.questions q set
  question_en = 'Which combination of railway "Track term" and "Explanation" is NOT appropriate?
[Track term] [Explanation]',
  options_en = '["Ballast … Granular material such as gravel or crushed stone used between sleepers and the roadbed", "Cant … Raising the rail on the inner side of a curve to prevent trains from overturning", "Turnout … A track device that lets trains move to another line", "Gauge … The distance between the rail heads at the narrowest part"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Wrong: cant (カント) raises the OUTER rail of a curve above the inner one to balance the centrifugal force, prevent overturning and reduce the lateral force on the outer rail. Raising the inner rail is the reverse.
(1) Correct: ballast is gravel or crushed stone between the sleepers and roadbed that spreads the load and drains water.
(3) Correct: a turnout (分岐器) guides trains from one track to another.
(4) Correct: gauge (軌間) is the shortest distance between the inner faces of the two rail heads (standard gauge 1,435 mm, narrow gauge 1,067 mm).
Vocabulary:
• 軌道 (きどう): Track
• 路盤 (ろばん): Roadbed
• 曲線外側 (きょくせんそとがわ): Outer side of a curve
• 分岐器 (ぶんきき): Turnout
• 軌間 (きかん): Track gauge'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 32 and q.correct_answer = 1;

-- No.33
update public.questions q set
  question_en = 'Which of the following statements about work on or close to operating railway lines (conventional lines) is NOT appropriate?',
  options_en = '["In building an accident prevention system, the persons in charge of each section, such as construction and safety, are decided first.", "To ensure safety on the operating line, the necessary protective fences are installed and inspected regularly.", "The train lookout carries signal flares, a signal lamp, a whistle, a watch, a timetable and an emergency contact list.", "When loading or unloading on a line with two or more tracks, a train lookout is posted so that the vehicle gauge is not infringed."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: when loading or unloading on a line with two or more tracks, a lookout is posted and materials must not enter the STRUCTURE gauge (建築限界), the minimum clear space around the track that structures and materials must not enter. The 車両限界 is the size limit of the vehicles themselves, not the limit for materials beside the track.
(1) Correct: an accident prevention system starts by deciding the person in charge of each section (construction, safety, etc.).
(2) Correct: necessary protective fences are placed between the work area and the operating line and inspected regularly.
(3) Correct: the train lookout (列車見張員) must carry flares, a signal lamp, whistle, watch, timetable and emergency contact list.
Vocabulary:
• 営業線 (えいぎょうせん): Operating line
• 列車見張員 (れっしゃみはりいん): Train lookout
• 建築限界 (けんちくげんかい): Construction (structure) gauge
• 車両限界 (しゃりょうげんかい): Vehicle gauge
• 積卸し (つみおろし): Loading and unloading'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 33 and q.correct_answer = 3;

-- No.34
update public.questions q set
  question_en = 'Which of the following statements about the shield tunneling method is appropriate?',
  options_en = '["The earth pressure balance shield method fills the cutter chamber with excavated soil to keep balance with the earth pressure at the face.", "The difference between the earth pressure and mud pressure balance shield methods is whether there is a slurry treatment plant.", "The slurry shield method circulates slurry in the bulkhead to keep the face stable and carries the excavated soil out of the tunnel by conveyor.", "The slurry shield method is suited to removing gravel of large particle size."]'::jsonb,
  explanation_en = '(1) is the appropriate statement.
(1) Correct: the earth pressure balance shield (土圧式) fills the cutter chamber and screw conveyor with excavated soil, whose pressure balances the earth (and water) pressure at the face.
(2) Wrong: the difference between 土圧式 and 泥土圧式 is whether an additive (clay slurry, foam, etc.) is mixed into the soil to make it plastic and watertight. Neither needs a slurry treatment plant, which is a feature of the slurry shield (泥水式).
(3) Wrong: the slurry shield transports excavated soil out through pipes as slurry (流体輸送), not by conveyor.
(4) Wrong: because of pipe transport, large gravel blocks the pipes and must be crushed first; the slurry shield is not suited to large cobbles.
Vocabulary:
• 切羽 (きりは): Tunnel face
• 土圧式 (どあつしき): Earth pressure balance type
• 泥水式 (でいすいしき): Slurry type
• 流体輸送 (りゅうたいゆそう): Fluid transport
• 礫 (れき): Gravel'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 34 and q.correct_answer = 0;

-- No.35
update public.questions q set
  question_en = 'Which of the following statements about the characteristics of water distribution pipes and joints is NOT appropriate?',
  options_en = '["Polyethylene pipes can follow ground movement thanks to integration by fusion joints and the flexibility of the pipe.", "Ductile iron pipes need thrust protection at fittings, depending on the type of joint.", "For steel pipes, welding the joints takes time, but they can be welded without paying attention to the weather.", "For rigid PVC pipes, attention must be paid to the strength and watertightness of the bonded joints."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: welding steel pipe joints takes time AND is affected by the weather (rain, wind, low temperature and high humidity lower weld quality), so shelter and weather control are needed.
(1) Correct: fusion joints (融着継手) make polyethylene pipes one unit, and the flexible pipe follows ground movement in an earthquake.
(2) Correct: ductile iron pipes with non-restrained joints need concrete thrust protection (異形管防護) at fittings (bends, tees, reducers) against water pressure; restrained joints may not need it.
(4) Correct: the bonded joints (TS継手) of rigid PVC pipes need care for strength and watertightness (apply adhesive properly and allow enough time).
Vocabulary:
• 配水管 (はいすいかん): Distribution pipe
• 融着継手 (ゆうちゃくつぎて): Fusion joint
• ダクタイル鋳鉄管 (ダクタイルちゅうてつかん): Ductile iron pipe
• 異形管防護 (いけいかんぼうご): Protection of pipe fittings
• 水密性 (すいみつせい): Watertightness'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 35 and q.correct_answer = 2;

-- No.36
update public.questions q set
  question_en = 'Which combination of "Soil classification of the foundation ground" and "Type of foundation" shown in the figure below is appropriate for constructing rigid sewer pipes?
[Soil classification of the foundation ground]
イ: Hard soil (hard clay, gravelly soil and gravelly sand)
ロ: Extremely soft soil (very loose silt and organic soil)
[Type of foundation]',
  options_en = '["イ: Reinforced concrete foundation　ロ: Sand foundation", "イ: Ladder sleeper foundation　ロ: Reinforced concrete foundation", "イ: Ladder sleeper foundation　ロ: Sand foundation", "イ: Sand foundation　ロ: Reinforced concrete foundation"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(イ) Hard soil (硬質土): the ground can bear the load, so a sand (砂基礎) or crushed stone foundation is enough to support the pipe evenly.
(ロ) Extremely soft soil (極軟弱土: very loose silt, organic soil): the ground is very poor and needs a solid foundation such as a reinforced concrete (鉄筋コンクリート基礎) or pile foundation.
A ladder sleeper foundation (はしご胴木基礎) is for soft soil (軟弱土) or places with uneven settlement, not for hard soil.
→ (1), (2) and (3) each contain at least one wrong item.
Vocabulary:
• 剛性管渠 (ごうせいかんきょ): Rigid pipe
• 硬質土 (こうしつど): Hard soil
• 極軟弱土 (ごくなんじゃくど): Extremely soft soil
• 砂基礎 (すなきそ): Sand bedding
• はしご胴木基礎 (はしごどうぎきそ): Ladder-type timber foundation'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 36 and q.correct_answer = 3;

-- No.37
update public.questions q set
  question_en = 'Under the Labor Standards Act, which of the following statements about wages is INCORRECT?',
  options_en = '["Wages mean what an employer pays a worker as compensation for work, such as wages and salaries, and do not include bonuses.", "For a worker employed under a piece-rate or other contract system, the employer must guarantee a certain amount of wages according to working hours.", "An employer must not treat a woman differently from a man in wages because she is a woman.", "In principle, wages are paid in currency, directly to the worker and in full, at least once a month on a fixed date."]'::jsonb,
  explanation_en = '(1) is the INCORRECT statement.
(1) Wrong: Art. 11 of the Labor Standards Act defines wages as 「賃金、給料、手当、賞与その他名称の如何を問わず」: wages, salaries, allowances, BONUSES or anything else, under whatever name, that the employer pays the worker as compensation for work. Bonuses (賞与) are therefore included.
(2) Correct: Art. 27: for piece-rate or contract work, the employer must guarantee a certain wage according to working hours.
(3) Correct: Art. 4: equal pay for men and women; wage discrimination because the worker is a woman is prohibited.
(4) Correct: Art. 24: the 5 principles of wage payment: in currency, directly, in full, at least once a month, on a fixed date.
Vocabulary:
• 賃金 (ちんぎん): Wages
• 賞与 (しょうよ): Bonus
• 対償 (たいしょう): Remuneration
• 出来高払制 (できだかばらいせい): Piece-rate system
• 差別的取扱い (さべつてきとりあつかい): Discriminatory treatment'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 37 and q.correct_answer = 0;

-- No.38
update public.questions q set
  question_en = 'Under the Labor Standards Act, which of the following statements about accident compensation is CORRECT?',
  options_en = '["When a worker receives no wages because they cannot work while under medical treatment for an occupational illness, the employer must compensate the full amount of the wages.", "When a worker is injured in the course of work, the employer must subsidize part of the necessary medical expenses.", "When a worker injured in the course of work is cured but a disability remains, the employer must pay disability compensation only if the disability is severe.", "When a worker dies in the course of work, the employer must pay compensation to the surviving family."]'::jsonb,
  explanation_en = '(4) is the CORRECT statement.
(4) Correct: Art. 79 of the Labor Standards Act: when a worker dies in the course of work, the employer must pay the surviving family compensation (遺族補償) equal to 1,000 days of average wages.
(1) Wrong: Art. 76: compensation for absence from work (休業補償) is 60/100 (60%) of the average wage, not the full wage.
(2) Wrong: Art. 75: the employer must provide the necessary treatment or bear ALL of its cost (療養補償), not just part.
(3) Wrong: Art. 77: if a disability remains after recovery, disability compensation (障害補償) is paid according to its degree (by grade), not only for severe cases.
Vocabulary:
• 災害補償 (さいがいほしょう): Accident compensation
• 療養補償 (りょうようほしょう): Medical compensation
• 休業補償 (きゅうぎょうほしょう): Absence compensation
• 障害補償 (しょうがいほしょう): Disability compensation
• 遺族補償 (いぞくほしょう): Compensation for surviving family'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 38 and q.correct_answer = 3;

-- No.39
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which of the following does NOT require the appointment of an operations chief?',
  options_en = '["Assembly or dismantling of formwork shoring", "Curing of concrete road pavement", "Excavation of natural ground with an excavation face 2 m or more in height", "Demolition or destruction of a concrete structure 5 m or more in height"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Not required: curing concrete pavement is not on the list of work requiring an 作業主任者 (Industrial Safety and Health Act, Art. 14; Enforcement Order, Art. 6).
(1) Required: assembling or dismantling formwork shoring (Enforcement Order, Art. 6, item 14) → 型枠支保工の組立て等作業主任者.
(3) Required: excavating natural ground with a face 2 m or more high (Art. 6, item 9) → 地山の掘削作業主任者.
(4) Required: demolishing a concrete structure 5 m or more high (Art. 6, item 15-5) → コンクリート造の工作物の解体等作業主任者.
An operations chief is appointed from those who hold a license or have completed a skill training course (技能講習).
Vocabulary:
• 作業主任者 (さぎょうしゅにんしゃ): Operations chief
• 選任 (せんにん): Appointment
• 型枠支保工 (かたわくしほこう): Formwork shoring
• 地山 (じやま): Natural ground
• 養生 (ようじょう): Curing'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 39 and q.correct_answer = 1;

-- No.40
update public.questions q set
  question_en = 'Which of the following statements about the Construction Business Act is INCORRECT?',
  options_en = '["A specified construction business operator that receives an order directly from the client must assign a supervising engineer to manage the technical aspects of construction regardless of the subcontract amount.", "For important construction works on public facilities, etc. specified by Cabinet Order, a full-time chief engineer or supervising engineer must be assigned to each site.", "In principle, a construction business operator must not subcontract the whole of its contracted work to another party in one lump, whatever the method.", "A construction business operator must endeavor to secure construction technology, including developing and securing people to carry on construction work."]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Wrong: under Art. 26, paragraph 2 of the Construction Business Act, a specified operator contracted directly by the client must assign a supervising engineer (監理技術者) only when total subcontracts reach the amount set by Cabinet Order (currently 50 million yen; 80 million yen for general building works, since February 2025). Below that, a chief engineer (主任技術者) is enough. "Regardless of the subcontract amount" is wrong.
(2) Correct: Art. 26, paragraph 3: important public works at or above a set contract amount (45 million yen; 90 million yen for general building works) need a full-time (専任) chief or supervising engineer at each site.
(3) Correct: Art. 22: lump-sum subcontracting (一括下請負) is prohibited by any method (exception: with the client''s prior written consent, except for apartment buildings and public works).
(4) Correct: Art. 25-27, paragraph 1: contractors must endeavor to train and secure successors (担い手) and secure construction technology.
Vocabulary:
• 特定建設業者 (とくていけんせつぎょうしゃ): Specified construction business operator
• 監理技術者 (かんりぎじゅつしゃ): Supervising engineer
• 下請代金 (したうけだいきん): Subcontract price
• 一括下請負 (いっかつしたうけおい): Blanket subcontracting
• 担い手 (にないて): Workforce, successors'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 40 and q.correct_answer = 0;

-- No.41
update public.questions q set
  question_en = 'Under the Construction Business Act, which of the following is CORRECT as a duty of the chief engineer and supervising engineer?',
  options_en = '["Procuring materials and equipment for the construction work", "Concluding subcontracts for the construction work", "Technical management of the execution of the construction work", "Paying subcontractors for the construction work"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Correct: under Art. 26-4, paragraph 1 of the Construction Business Act (建設業法第26条の4), the chief and supervising engineers must faithfully carry out the technical management of construction (施工の技術上の管理), such as preparing the construction plan, schedule control and quality control, and give technical guidance and supervision to workers at the site.
(1) Wrong: procuring materials and equipment is a business/purchasing task of the company, not technical management.
(2) Wrong: concluding subcontracts is a contracting act of the company (Art. 19), not a duty under Art. 26-4.
(4) Wrong: paying subcontractors is an obligation of the prime contractor as a company (Art. 24-3, 24-6), not a duty of the engineers.
Vocabulary:
• 主任技術者 (しゅにんぎじゅつしゃ): Chief engineer
• 監理技術者 (かんりぎじゅつしゃ): Supervising engineer
• 職務 (しょくむ): Duties
• 資機材の調達 (しきざいのちょうたつ): Procurement of materials and equipment
• 下請契約の締結 (したうけけいやくのていけつ): Conclusion of a subcontract'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 41 and q.correct_answer = 2;

-- No.42
update public.questions q set
  question_en = 'Which of the following statements about the River Act is INCORRECT?',
  options_en = '["The purposes of the River Act include flood control and proper water use as well as the improvement and conservation of the river environment.", "Rivers under the River Act include river management facilities such as dams, weirs, sluice gates, groundsills, levees and revetments.", "A river conservation zone is a certain area designated by the river administrator to preserve river management facilities.", "In principle, a Class B river is managed by the mayor of the municipality where the river is located."]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Wrong: under Art. 10 of the River Act, a Class B river is managed by the Prefectural Governor (都道府県知事). A Class A river (一級河川) is managed by the Minister of Land, Infrastructure, Transport and Tourism (国土交通大臣) (Art. 9). Municipal mayors manage locally designated rivers (準用河川).
(1) Correct: Art. 1 states the purposes: preventing disasters from floods, storm surges, etc., proper use of rivers, maintaining the normal functions of the flow, and improving and conserving the river environment (added in the 1997 amendment).
(2) Correct: Art. 3: "river" includes river management facilities (河川管理施設) such as dams, weirs, sluice gates, levees, revetments and groundsills.
(3) Correct: Art. 54: the river administrator designates a river conservation zone within a certain range (in principle ≤ 50 m) next to the river area to preserve the banks or river management facilities.
Vocabulary:
• 河川管理者 (かせんかんりしゃ): River administrator
• 二級河川 (にきゅうかせん): Class B river
• 河川保全区域 (かせんほぜんくいき): River conservation area
• 堤防 (ていぼう): Levee
• 護岸 (ごがん): Revetment, bank protection'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 42 and q.correct_answer = 3;

-- No.43
update public.questions q set
  question_en = 'Which of the following statements about the Building Standards Act is INCORRECT?',
  options_en = '["The floor area ratio is the ratio of the total floor area of a building to the site area.", "A school is a special building.", "A partition wall that is not structurally important is not a principal structural part of a building.", "An elevator installed in a building is not building equipment."]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Wrong: under Art. 2, item 3 of the Building Standards Act, building equipment (建築設備) includes electricity, gas, water supply, drainage, ventilation, heating, cooling, fire extinguishing, smoke exhaust and waste treatment equipment, elevators (昇降機), lightning rods, etc. An elevator therefore IS building equipment.
(1) Correct: Art. 52: 容積率 = total floor area (延べ面積) / site area.
(2) Correct: Art. 2, item 2: schools, hospitals, theaters, hotels, warehouses, etc. are special buildings.
(3) Correct: Art. 2, item 5: principal structural parts are walls, columns, floors, beams, roofs and stairs, but not partition walls that are not structurally important (構造上重要でない間仕切壁), secondary columns, outdoor stairs, etc.
Vocabulary:
• 容積率 (ようせきりつ): Floor area ratio (FAR)
• 特殊建築物 (とくしゅけんちくぶつ): Special building
• 主要構造部 (しゅようこうぞうぶ): Principal structural parts
• 間仕切壁 (まじきりかべ): Partition wall
• 昇降機 (しょうこうき): Elevator'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 43 and q.correct_answer = 3;

-- No.44
update public.questions q set
  question_en = 'Under the Vehicle Restriction Order, which of the following statements about the maximum limits for vehicles is INCORRECT? Exclude vehicles traveling on roads designated by the road administrator as posing no problem for preserving the road structure and preventing traffic danger.',
  options_en = '["The vehicle width is 2.5 m.", "The vehicle height is 3.8 m.", "The vehicle length is 15 m.", "The vehicle axle load is 10 t."]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Wrong: under Art. 3 of the Vehicle Restriction Order, the maximum vehicle length is 12 m (not 15 m).
(1) Correct: the maximum width is 2.5 m.
(2) Correct: the maximum height is 3.8 m (4.1 m on designated roads).
(4) Correct: the maximum axle load is 10 t; also wheel load 5 t, gross weight 20 t (up to 25 t on designated roads) and minimum turning radius 12 m.
Vocabulary:
• 車両制限令 (しゃりょうせいげんれい): Vehicle Restriction Ordinance
• 最高限度 (さいこうげんど): Maximum limit
• 幅 (はば): Width
• 軸重 (じくじゅう): Axle load
• 道路管理者 (どうろかんりしゃ): Road administrator'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 44 and q.correct_answer = 2;

-- No.45
update public.questions q set
  question_en = 'Under the Noise Regulation Act, which of the following is NOT subject to regulation as specified construction work, regardless of the specifications, etc. of the construction machine? Exclude work that finishes on the day it starts.',
  options_en = '["Work using a bulldozer", "Work using an air compressor", "Work using a diesel hammer", "Work using a road roller"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Not subject: the Enforcement Order of the Noise Regulation Act (騒音規制法施行令 別表第2) lists 8 types of specified construction work; the road roller (ロードローラ) is not on the list, whatever its specifications.
(1) Subject: work using a bulldozer (rated output ≥ 40 kW, except designated low-noise types).
(2) Subject: work using an air compressor (motor output ≥ 15 kW, except for rock drills).
(3) Subject: work using a pile driver or extractor such as a diesel hammer (except press-in pile drivers and those used together with an earth auger).
Vocabulary:
• 騒音規制法 (そうおんきせいほう): Noise Regulation Act
• 特定建設作業 (とくていけんせつさぎょう): Specified construction work
• 規格 (きかく): Standard, specification
• 空気圧縮機 (くうきあっしゅくき): Air compressor
• 使用 (しよう): Use'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 45 and q.correct_answer = 3;

-- No.46
update public.questions q set
  question_en = 'Under the Vibration Regulation Act, which of the following statements about the regulatory standards for specified construction work in a designated area is CORRECT?',
  options_en = '["The vibration level at the boundary line of the site of specified construction work must not exceed 75 dB.", "The hours when night-time and late-night work is prohibited are from 7 p.m. to 8 a.m. the next day.", "Working hours per day must not exceed 8 hours.", "Continuous work at the same place is limited to 7 consecutive days."]'::jsonb,
  explanation_en = '(1) is the CORRECT statement.
(1) Correct: under the Enforcement Regulations of the Vibration Regulation Act (振動規制法施行規則 別表第1), the vibration level at the site boundary must not exceed 75 dB.
(2) Wrong: the prohibited hours are from 7 p.m. to 7 a.m. the next day (Zone 1) or from 10 p.m. to 6 a.m. (Zone 2).
(3) Wrong: working time per day must not exceed 10 hours (Zone 1) / 14 hours (Zone 2).
(4) Wrong: work at the same place must not exceed 6 consecutive days.
Vocabulary:
• 振動規制法 (しんどうきせいほう): Vibration Regulation Act
• 指定地域 (していちいき): Designated area
• 敷地の境界線 (しきちのきょうかいせん): Site boundary line
• 深夜作業 (しんやさぎょう): Late-night work
• 連続作業 (れんぞくさぎょう): Continuous work'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 46 and q.correct_answer = 0;

-- No.47
update public.questions q set
  question_en = 'Under the Act on Port Regulations, which of the following statements about the routes and navigation of vessels is INCORRECT?',
  options_en = '["When a vessel meets another vessel in a passage, it must navigate on the right side.", "Vessels other than small powered craft, etc. must follow the passages set by the Captain of the Port when passing through a specified port.", "A vessel must not overtake another vessel in a passage.", "A vessel leaving a passage must keep out of the way of other vessels navigating in the passage."]'::jsonb,
  explanation_en = '(2) is the INCORRECT statement.
(2) Wrong: under Art. 11 of the Act on Port Regulations, vessels other than small powered craft, etc. must use the passages set by Order of the Ministry of Land, Infrastructure, Transport and Tourism (国土交通省令) when entering, leaving or passing through a specified port, not passages set by the Captain of the Port.
(1) Correct: Art. 13, paragraph 3: a vessel meeting another in a passage must keep to the right side.
(3) Correct: Art. 13, paragraph 4: vessels must not overtake in a passage.
(4) Correct: Art. 13, paragraph 1: a vessel entering or leaving a passage must keep out of the way of vessels navigating in it.
Vocabulary:
• 港則法 (こうそくほう): Act on Port Regulations
• 航路 (こうろ): Fairway, passage
• 特定港 (とくていこう): Specified port
• 港長 (こうちょう): Captain of the Port
• 追い越す (おいこす): To overtake'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 47 and q.correct_answer = 1;

-- No.48
update public.questions q set
  question_en = 'To find the elevation of new point B, a total station at new point B was used to measure the vertical angle and distance to the center of a reflector set up at known point A, giving the results in the table below. Which elevation of new point B is appropriate? The elevation of known point A is 20.00 m, there is no eccentricity at A or B, and the combined correction for curvature and refraction is ignored. Note that $\sin(-30^\circ) = -0.5$.',
  options_en = '["170.20 m", "175.20 m", "180.20 m", "185.20 m"]'::jsonb,
  explanation_en = 'Correct answer: (1).
Balance of heights in the figure: $H_B + i_B + L_B \sin\alpha_B = H_A + f_A$
→ $H_B = H_A + f_A - i_B - L_B \sin\alpha_B = 20.00 + 1.40 - 1.20 - 300.00 \times (-0.5)$
→ $H_B = 20.20 + 150.00 = 170.20$ m.
(1) Correct: 170.20 m (B is about 150 m higher than A, because the instrument at B looks down at A at −30°).
(2) Wrong: 175.20 m does not match the calculation.
(3) Wrong: 180.20 m does not match the calculation.
(4) Wrong: 185.20 m does not match the calculation.
Vocabulary:
• 標高 (ひょうこう): Elevation
• 既知点 (きちてん): Known point
• 高低角 (こうていかく): Vertical angle
• 斜距離 (しゃきょり): Slope distance
• 器械高 (きかいだか): Instrument height'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 48 and q.correct_answer = 0;

-- No.49
update public.questions q set
  question_en = 'Which of the following is NOT part of the design documents presented by the client in public works?',
  options_en = '["Site explanation document", "Written answers to questions on the site explanation", "Special specifications", "Actual work schedule chart"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Not included: under Art. 1 of the Standard Terms and Conditions for Public Works Contracts (公共工事標準請負契約約款), design documents are the drawings, specifications (仕様書), site explanation document and written answers to questions. The actual work schedule chart is prepared by the contractor, not presented by the client.
(1) Included: the site explanation document is a design document.
(2) Included: the written answers to questions on the site explanation are a design document.
(3) Included: the special specifications (like the common specifications, 共通仕様書) are a design document.
Vocabulary:
• 設計図書 (せっけいとしょ): Design documents
• 発注者 (はっちゅうしゃ): Client, ordering party
• 現場説明書 (げんばせつめいしょ): Site explanation document
• 質問回答書 (しつもんかいとうしょ): Written answers to questions
• 特記仕様書 (とっきしようしょ): Special specifications'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 49 and q.correct_answer = 3;

-- No.50
update public.questions q set
  question_en = 'The figure below shows the general structure of a steel road bridge. Which combination of names for bridge members イ to ニ is appropriate?',
  options_en = '["イ: Sway bracing　ロ: Bearing　ハ: Main girder　ニ: Cross beam", "イ: Stiffener　ロ: Bearing　ハ: Main girder　ニ: Cross beam", "イ: Cross beam　ロ: Expansion joint　ハ: Sway bracing　ニ: Main girder", "イ: Sway bracing　ロ: Expansion joint　ハ: Stiffener　ニ: Cross beam"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(イ) Sway bracing (対傾構): diagonal members in the cross section between main girders, joined by gusset plates (ガセット), that keep the shape of the section and transfer lateral loads.
(ロ) Bearing (支承): on top of the pier/abutment; transfers loads from the superstructure and allows rotation and movement.
(ハ) Main girder (主桁): the large steel girder along the length of the bridge that supports the deck, on the outer side below the parapet.
(ニ) Cross beam (横桁): a beam across the bridge that connects the main girders just under the deck.
(1) Correct: all 4 names are right.
(2) Wrong: (イ) is not a stiffener; a stiffener is a plate welded upright on the girder web, not diagonal members.
(3) Wrong: (イ) is not a cross beam, (ロ) is not an expansion joint (which is at the end of the span on the deck), and (ハ)(ニ) are wrong.
(4) Wrong: (ロ) is a bearing and (ハ) is a main girder.
Vocabulary:
• 対傾構 (たいけいこう): Cross frame, sway bracing
• 支承 (ししょう): Bearing (bridge support)
• 主桁 (しゅげた): Main girder
• 横桁 (よこげた): Cross beam
• 補剛材 (ほごうざい): Stiffener'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 50 and q.correct_answer = 0;

-- No.51
update public.questions q set
  question_en = 'Which of the following statements about the characteristics of construction machines is NOT appropriate?',
  options_en = '["A floating crane has crane equipment mounted on a barge and is used for bridge erection at sea, etc.", "An asphalt finisher is used for rolling asphalt mixture in road paving works.", "A drill jumbo has several rock drills mounted on a mobile carriage and is used for excavating large tunnel cross sections.", "A trailer is a road haulage machine used to carry heavy loads such as steel, piles and construction machines; there are semi-trailers and full trailers."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: an asphalt finisher spreads and levels (敷均し) asphalt mixture; its screed gives only initial compaction. Rolling (転圧) is done by road rollers (ロードローラ) and tire rollers (タイヤローラ).
(1) Correct: a floating crane is a crane on a barge, used to erect bridge girders and marine structures.
(3) Correct: a drill jumbo carries several rock drills on a mobile carriage and drills blast holes for large tunnel sections.
(4) Correct: trailers carry heavy loads such as steel, piles and construction machines; there are semi-trailers and full trailers.
Vocabulary:
• 台船 (だいせん): Barge
• 敷均し (しきならし): Spreading
• 転圧 (てんあつ): Rolling compaction
• さく岩機 (さくがんき): Rock drill
• 路上運搬機械 (ろじょううんぱんきかい): On-road hauling machine'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 51 and q.correct_answer = 1;

-- No.52
update public.questions q set
  question_en = 'Which of the following statements about preparing a construction plan for construction works is NOT appropriate?',
  options_en = '["The temporary facility plan mainly involves structural calculations according to the purpose and period of use, and a plan covering installation, maintenance and removal of temporary facilities.", "The environmental conservation plan mainly involves measures against pollution problems, effects on traffic, etc.", "The procurement plan mainly involves preparing the labor plan, safety and health plan and machinery plan.", "The quality control plan mainly involves planning to stay within the standard values based on the design documents so that the required quality is met."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: the procurement plan consists of the labor plan (労務計画), machinery plan (機械計画) and material plan (資材計画). The safety and health plan (安全衛生計画) belongs to the management plan (管理計画).
(1) Correct: the temporary facility plan includes structural calculations according to purpose and period, and covers installation, maintenance and removal.
(2) Correct: the environmental conservation plan sets measures against pollution (noise, vibration, wastewater, etc.) and traffic effects.
(4) Correct: the quality control plan keeps quality within the standard values of the design documents.
Vocabulary:
• 仮設備計画 (かせつびけいかく): Temporary facility plan
• 調達計画 (ちょうたつけいかく): Procurement plan
• 労務計画 (ろうむけいかく): Labor plan
• 安全衛生計画 (あんぜんえいせいけいかく): Safety and health plan
• 規格値 (きかくち): Specification value'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 52 and q.correct_answer = 2;

-- No.53
update public.questions q set
  question_en = 'Which of the following statements about the use of hard hats is NOT appropriate?',
  options_en = '["Use a hard hat that shows the manufacturer''s name, year and month of manufacture, etc. in a visible place.", "A hard hat must not be altered or processed at one''s own discretion, nor have parts removed.", "Use a hard hat with the headband properly adjusted and the chin strap firmly fastened.", "A hard hat can be used even after a strong impact if there is nothing abnormal in its appearance."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: a hard hat that has taken a strong impact may be damaged inside (shell, shock-absorbing liner) even if it looks normal, so it must be replaced and not used again.
(1) Correct: use a hat showing the manufacturer, date of manufacture, etc. (a type-approved product).
(2) Correct: altering, processing or removing parts lowers the protective performance and is prohibited.
(3) Correct: adjust the headband and fasten the chin strap so that the hat does not come off on impact.
Vocabulary:
• 保護帽 (ほごぼう): Hard hat
• 製造年月 (せいぞうねんげつ): Date of manufacture
• 改造 (かいぞう): Remaking, remodeling
• あごひも: Chin strap
• 衝撃 (しょうげき): Impact'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 53 and q.correct_answer = 3;

-- No.54
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which of the following statements about what an employer must do to prevent dangers in demolishing concrete structures 5 m or more in height is INCORRECT?',
  options_en = '["The work plan must state the method and order of work, the types and capacities of the machines used, etc.", "When danger is expected because of bad weather such as strong wind or heavy rain, the work must be stopped.", "When demolition machines are used, no one other than the operations chief may enter places where flying objects, etc. may cause danger.", "When pulling down exterior walls, columns, etc., fixed signals must be decided and made known to the workers concerned."]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Wrong: under the Ordinance on Industrial Safety and Health (第171条の6), when demolition machines are used, no worker other than the OPERATOR (運転者) may enter places where flying objects, etc. may cause danger. Even the operations chief must not enter.
(1) Correct: the work plan must state the method and order of work, the types and capacities of machines, and measures to prevent danger (第517条の14).
(2) Correct: work must stop when bad weather (strong wind, heavy rain, heavy snow, etc.) is expected to cause danger (第517条の15).
(4) Correct: when pulling down exterior walls, columns, etc., fixed signals must be set and made known to the workers concerned (第517条の16).
Vocabulary:
• 解体 (かいたい): Demolition
• 作業計画 (さぎょうけいかく): Work plan
• 悪天候 (あくてんこう): Bad weather
• 作業主任者 (さぎょうしゅにんしゃ): Operations chief
• 引倒し (ひきたおし): Pulling down'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 54 and q.correct_answer = 2;

-- No.55
update public.questions q set
  question_en = 'Which combination of "Work type and quality characteristic" and "Checking method" in the quality control of civil engineering works is NOT appropriate?
[Work type and quality characteristic] … [Checking method]',
  options_en = '["Base course works: optimum water content of base material … Soil compaction test using a rammer", "Asphalt pavement works: stability of asphalt mixture … Marshall stability test", "Earthwork: bearing capacity … Soil density test using an RI meter", "Concrete works: aggregate grading … Sieve analysis test"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Wrong: an RI (radioisotope) meter measures soil density and water content in place to control the degree of compaction (締固め度), not bearing capacity. Bearing capacity is checked by the plate loading test (平板載荷試験) or CBR test.
(1) Correct: the optimum water content is found by the soil compaction test with a rammer.
(2) Correct: the stability of asphalt mixture is found by the Marshall stability test.
(4) Correct: aggregate grading is found by sieve analysis.
Vocabulary:
• 品質特性 (ひんしつとくせい): Quality characteristic
• 最適含水比 (さいてきがんすいひ): Optimum water content
• 支持力 (しじりょく): Bearing capacity
• 平板載荷試験 (へいばんさいかしけん): Plate loading test
• ふるい分け試験 (ふるいわけしけん): Sieve analysis test'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 55 and q.correct_answer = 2;

-- No.56
update public.questions q set
  question_en = 'Which of the following statements about the compressive strength test of ready-mixed concrete (JIS A 5308) is NOT appropriate?',
  options_en = '["The compressive strength test is generally performed at an age of 28 days.", "The result of one compressive strength test is 85% or more of the nominal strength value.", "The average of five compressive strength test results is equal to or more than the nominal strength value.", "The compressive strength test is performed even if the slump and air content are within tolerance."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: under JIS A 5308, the average of 3 test results (not 5) must be equal to or more than the nominal strength value.
(1) Correct: the compressive strength test is usually done at 28 days (unless otherwise specified).
(2) Correct: each test result must be ≥ 85% of the nominal strength value.
(4) Correct: slump, air content and strength are independent items; strength must be tested even if slump and air pass.
Vocabulary:
• 圧縮強度 (あっしゅくきょうど): Compressive strength
• 材齢 (ざいれい): Age (of concrete)
• 呼び強度 (よびきょうど): Nominal strength
• 平均値 (へいきんち): Mean value
• 空気量 (くうきりょう): Air content'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 56 and q.correct_answer = 2;

-- No.57
update public.questions q set
  question_en = 'Which of the following statements about noise and vibration in construction works is NOT appropriate?',
  options_en = '["Avoid shaking soil off the blade, bucket, etc. of construction machines as far as possible.", "Wheeled construction machines generally produce lower noise and vibration levels than crawler machines.", "When selecting earthmoving machines, choose an undercarriage structure that generates little vibration through interaction between the machine and ground, because vibration differs with the structure.", "When loading excavated soil onto a truck, etc. with a backhoe, etc., raise the drop height and work smoothly."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: when loading soil onto a truck, keep the drop height LOW (落下高を低く) and work gently to reduce noise and vibration as the soil lands in the bed.
(1) Correct: shaking off soil stuck to the blade or bucket causes loud noise and vibration and should be avoided.
(2) Correct: wheeled machines are generally quieter and vibrate less than crawler machines.
(3) Correct: choose an undercarriage structure that generates little vibration.
Vocabulary:
• 騒音 (そうおん): Noise
• 振動 (しんどう): Vibration
• 履帯式 (りたいしき): Crawler type
• 車輪式 (しゃりんしき): Wheel type
• 落下高 (らっかだか): Drop height'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 57 and q.correct_answer = 3;

-- No.58
update public.questions q set
  question_en = 'Which of the following is NOT a specified construction material under the Act on Recycling of Construction-Related Materials (Construction Recycling Act)?',
  options_en = '["Scrap metal", "Wood", "Concrete", "Asphalt concrete"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Not included: scrap metal is not a specified construction material. The Construction Recycling Act (Enforcement Order, Art. 1) specifies 4 types: concrete; materials made of concrete and iron; wood; asphalt concrete.
(2) Included: wood is a specified construction material.
(3) Included: concrete is a specified construction material.
(4) Included: asphalt concrete is a specified construction material.
Vocabulary:
• 特定建設資材 (とくていけんせつしざい): Specified construction materials
• 再資源化 (さいしげんか): Recycling
• 金属くず (きんぞくくず): Metal scrap
• 木材 (もくざい): Wood, timber
• 建設リサイクル法 (けんせつリサイクルほう): Construction Recycling Act'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 58 and q.correct_answer = 0;

-- No.59
update public.questions q set
  question_en = 'Which combination of words appropriately fills blanks イ to ニ in the following text about the travel of construction machines?
・The cone index needed for a construction machine to travel is smaller for a [ロ] than for a [イ], and larger for a [ハ] than for a [イ].
・In [ニ], kneading by the travel of construction machines greatly lowers the strength of the soil, and travel may become impossible.',
  options_en = '["イ: swamp bulldozer　ロ: ordinary bulldozer　ハ: dump truck　ニ: cohesive soil", "イ: dump truck　ロ: swamp bulldozer　ハ: ordinary bulldozer　ニ: sandy soil", "イ: ordinary bulldozer　ロ: dump truck　ハ: swamp bulldozer　ニ: sandy soil", "イ: ordinary bulldozer　ロ: swamp bulldozer　ハ: dump truck　ニ: cohesive soil"]'::jsonb,
  explanation_en = 'Correct answer: (4).
・The cone index needed for travel (trafficability) increases in this order: swamp bulldozer (about 200 kN/m² or more) < ordinary bulldozer (about 500) < dump truck (about 1,200). With (イ) = ordinary bulldozer, (ロ) smaller = swamp bulldozer and (ハ) larger = dump truck.
・In cohesive soil (粘性土), repeated machine travel kneads the soil, its strength drops sharply and machines may be unable to travel → (ニ) = cohesive soil.
(1) Wrong: a swamp bulldozer (イ) needs the smallest cone index, so (ロ) cannot be smaller.
(2) Wrong: a dump truck (イ) needs the largest cone index, so (ハ) cannot be larger; sandy soil does not lose much strength by kneading.
(3) Wrong: a dump truck needs a larger (not smaller) index than an ordinary bulldozer; (ニ) is cohesive soil.
Vocabulary:
• コーン指数 (コーンしすう): Cone index
• 湿地ブルドーザ (しっちブルドーザ): Swamp bulldozer
• こね返し (こねかえし): Remolding (kneading) of soil
• 粘性土 (ねんせいど): Cohesive soil
• 砂質土 (さしつど): Sandy soil'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 59 and q.correct_answer = 3;

-- No.60
update public.questions q set
  question_en = 'Which combination of words appropriately fills blanks イ to ニ in the following text about preparing a construction plan?
・[イ] mainly involves studying the contract conditions and design documents and surveying the site.
・[ロ] mainly consists of the work plan and schedule plan.
・[ハ] mainly consists of plans for direct and indirect temporary works.
・[ニ] mainly consists of the safety and health plan and the working budget.',
  options_en = '["イ: The construction technology plan　ロ: The procurement plan　ハ: The environmental conservation plan　ニ: The schedule plan", "イ: The preliminary survey　ロ: The construction technology plan　ハ: The environmental conservation plan　ニ: The management plan", "イ: The construction technology plan　ロ: The procurement plan　ハ: The temporary facility plan　ニ: The schedule plan", "イ: The preliminary survey　ロ: The construction technology plan　ハ: The temporary facility plan　ニ: The management plan"]'::jsonb,
  explanation_en = 'Correct answer: (4).
・(イ) Preliminary survey (事前調査): study of contract conditions and design documents, site survey.
・(ロ) Construction technology plan (施工技術計画): work plan, schedule plan.
・(ハ) Temporary facility plan (仮設備計画): direct temporary works (construction roads, scaffolds, etc.) and indirect ones (office, warehouse, etc.).
・(ニ) Management plan (管理計画): safety and health, quality, environment, working budget, etc.
(1) Wrong: (イ) is not the construction technology plan; the procurement plan covers labor, machines and materials; temporary works are not part of environmental conservation; the schedule plan does not include safety and health or the budget.
(2) Wrong: (ハ) direct/indirect temporary works belong to the temporary facility plan, not environmental conservation.
(3) Wrong: (イ), (ロ) and (ニ) are all wrong.
Vocabulary:
• 事前調査 (じぜんちょうさ): Preliminary survey
• 施工技術計画 (せこうぎじゅつけいかく): Construction technology plan
• 直接仮設工事 (ちょくせつかせつこうじ): Direct temporary works
• 間接仮設工事 (かんせつかせつこうじ): Indirect temporary works
• 実行予算 (じっこうよさん): Working budget'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 60 and q.correct_answer = 3;

-- No.61
update public.questions q set
  question_en = 'Which combination lists ALL and ONLY the appropriate statements among ① to ④ about schedule control?
① It is desirable to control the schedule so that actual progress is slightly ahead of planned progress.
② Always make the progress of the work known to all workers and strive to raise work efficiency.
③ A schedule chart presents the construction sequence and working budget in an easy-to-understand chart.
④ When a difference arises between planned and actual progress, find the cause and make improvements.',
  options_en = '["①②", "②③", "①②④", "①③④"]'::jsonb,
  explanation_en = 'Correct answer: (3).
① Correct: actual progress should be slightly ahead of the plan to leave room for bad weather, trouble, etc.; being far ahead causes waste and affects quality and safety.
② Correct: letting all workers know the progress makes them aware of the goal and raises productivity.
③ Wrong: a schedule chart shows the construction sequence and TIME (required days) of each work item; the working budget (実行予算) belongs to cost control.
④ Correct: when actual progress differs from the plan, find the cause and take measures (more workers or machines, change of sequence, etc.).
→ Appropriate statements: ①②④ → answer (3).
Vocabulary:
• 工程管理 (こうていかんり): Schedule control
• 実施工程 (じっしこうてい) / 計画工程 (けいかくこうてい): Actual progress / planned progress
• 進捗状況 (しんちょくじょうきょう): State of progress
• 実行予算 (じっこうよさん): Working budget
• 追及 (ついきゅう): Pursuit, investigation'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 61 and q.correct_answer = 2;

-- No.62
update public.questions q set
  question_en = 'Which combination of words correctly fills blanks イ to ニ in the following text about the network diagram below? In the figure, A to H between events are activities and the numbers are durations in days.
・[イ] and [ロ] are activities on the critical path.
・The earliest start time of activity F is [ハ].
・The total duration of this schedule is [ニ].',
  options_en = '["イ: activity C　ロ: activity F　ハ: day 10　ニ: 22 days", "イ: activity C　ロ: activity F　ハ: day 11　ニ: 22 days", "イ: activity B　ロ: activity E　ハ: day 11　ニ: 21 days", "イ: activity B　ロ: activity E　ハ: day 10　ニ: 21 days"]'::jsonb,
  explanation_en = 'Correct answer: (2).
Earliest time of each event (A=5, B=5, C=6, D=7, E=7, F=7, G=8, H=4; ③→④ is a dummy, 0 days): ①=5 (A); ③=5+5=10 (B); ②=5+7=12 (D); ④=max(①+C=5+6=11, ③+0=10)=11; ⑤=max(③+E=10+7=17, ④+F=11+7=18)=18; ⑥=max(⑤+H=18+4=22, ②+G=12+8=20)=22.
→ Critical path: A→C→F→H (5+6+7+4=22 days).
(1) Wrong: (ハ) is not day 10; F must wait for C, which ends on day 11 (day 10 is only when B ends).
(2) Correct: C and F are on the critical path; F starts on day 11 at the earliest; the total duration is 22 days.
(3) Wrong: B and E are not on the critical path (A→B→E→H is only 5+5+7+4=21 days); the total is 22 days.
(4) Wrong: the critical path (B, E), start of F (day 10) and total duration (21 days) are all wrong.
Vocabulary:
• ネットワーク式工程表 (ネットワークしきこうていひょう): Network diagram
• クリティカルパス: Critical path
• 最早開始時刻 (さいそうかいしじこく): Earliest start time
• 工期 (こうき): Construction period, duration
• ダミー (点線の矢印): Dummy activity, 0 days'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 62 and q.correct_answer = 1;

-- No.63
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which combination of words correctly fills blanks イ to ニ in the following text about measures to prevent falls at a construction site?
・When work is done at a height of 2 m or more and workers may be endangered by falling, a safe [ロ] is provided by assembling a [イ] or other methods.
・A [ハ], a [ニ] and a toe board are attached according to the type of [イ].',
  options_en = '["イ: scaffold　ロ: work platform　ハ: handrail　ニ: midrail", "イ: work platform　ロ: scaffold　ハ: enclosure　ニ: midrail", "イ: scaffold　ロ: work platform　ハ: handrail　ニ: backing plate", "イ: work platform　ロ: scaffold　ハ: enclosure　ニ: backing plate"]'::jsonb,
  explanation_en = 'Correct answer: (1).
Under Art. 518 of the Ordinance on Industrial Safety and Health (労働安全衛生規則), where there is a risk of falling at a height of 2 m or more, a SCAFFOLD (足場), etc. must be assembled to provide a WORK PLATFORM (作業床). Under Art. 563, depending on the type of scaffold, the platform must have fall prevention equipment such as a HANDRAIL (手すり), MIDRAIL (中さん) and toe board (幅木).
(1) Correct: (イ) scaffold, (ロ) work platform, (ハ) handrail, (ニ) midrail.
(2) Wrong: (イ)(ロ) are reversed: a scaffold is assembled to provide a work platform; an "enclosure" (囲い) is a measure for openings and platform edges (Art. 519), not part of a scaffold.
(3) Wrong: (ニ) "あて板" (backing plate) is not fall prevention equipment; the correct word is midrail.
(4) Wrong: (イ), (ロ), (ハ) and (ニ) are all wrong.
Vocabulary:
• 墜落 (ついらく): Fall (from a height)
• 足場 (あしば): Scaffold
• 作業床 (さぎょうゆか): Work platform
• 手すり (てすり) / 中さん (なかさん): Handrail / mid-rail
• 幅木 (はばき): Toe board'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 63 and q.correct_answer = 0;

-- No.64
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, how many of the four statements ① to ④ about what an employer must do for work using vehicle-type construction machines are correct?
① Where a vehicle-type construction machine may overturn or fall, the employer must endeavor to have the operator use fall-arrest equipment meeting performance requirements.
② When the operator leaves the driver''s seat, the employer must have them take measures such as stopping the engine or applying the travel brake.
③ When working where falling rocks, etc. may endanger workers, the machine must be equipped with a sturdy head guard.
④ When repairing a machine or attaching or removing an attachment, a work supervisor must be appointed to decide the work procedure and direct the work.',
  options_en = '["One", "Two", "Three", "Four"]'::jsonb,
  explanation_en = 'Correct answer: (2).
Two statements are correct (③④).
① Wrong: under Art. 157-2 of the Ordinance on Industrial Safety and Health, where a machine may overturn or fall, use one with a rollover protective structure (転倒時保護構造) and endeavor to have the operator wear a SEAT BELT (シートベルト). "要求性能墜落制止用器具" is for work at height, not for machine operators.
② Wrong: under Art. 160, when leaving the seat, the operator must lower the bucket, blade, etc. to the ground, stop the engine AND apply the travel brake (both), not "or".
③ Correct: Art. 153: where rocks, etc. may fall, the machine must have a sturdy ヘッドガード.
④ Correct: Art. 165: when repairing a machine or changing attachments, a work supervisor must be appointed to decide the procedure and direct the work.
→ Number of correct statements: 2 → answer (2).
Vocabulary:
• 車両系建設機械 (しゃりょうけいけんせつきかい): Vehicle-type construction machine
• 転倒 (てんとう) / 転落 (てんらく): Overturning / falling
• 原動機 (げんどうき): Engine, prime mover
• 作業指揮者 (さぎょうしきしゃ): Work supervisor
• 装着 (そうちゃく) / 取り外し (とりはずし): Attaching / detaching'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 64 and q.correct_answer = 1;

-- No.65
update public.questions q set
  question_en = 'Which combination lists ALL and ONLY the appropriate statements among ① to ④ about preparing the $\bar{x}$-R control chart used in quality control?
① Calculate the mean value $\bar{x}$ of the data of each group.
② Calculate R, the difference between the maximum and the mean of the data of each group.
③ On graph paper or other suitable paper, mark the vertical scale of $\bar{x}$ and R at the left edge and the group numbers horizontally.
④ Calculate the center line, upper control limit (UCL) and lower control limit (LCL) as control lines.',
  options_en = '["①②", "③④", "①③④", "②③④"]'::jsonb,
  explanation_en = 'Correct answer: (3).
① Correct: the first step is to calculate the mean x̄ of each group (usually n = 4–5 data per group).
② Wrong: R (範囲, range) is the difference between the MAXIMUM and MINIMUM in the group, not between the maximum and the mean.
③ Correct: the vertical axis at the left edge shows the scales of x̄ and R, and the horizontal axis shows the group numbers.
④ Correct: calculate the control lines (center line CL, upper control limit UCL and lower control limit LCL) and draw them on the chart.
→ Appropriate statements: ①③④ → answer (3).
Vocabulary:
• 管理図 (かんりず): Control chart
• 平均値 (へいきんち): Mean value
• 範囲 (はんい) R: Range R (max − min)
• 上方管理限界 (じょうほうかんりげんかい): Upper control limit (UCL)
• 中心線 (ちゅうしんせん): Center line'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 65 and q.correct_answer = 2;

-- No.66
update public.questions q set
  question_en = 'Which combination lists ALL and ONLY the appropriate statements among ① to ④ about quality control of embankment compaction?
① In embankment construction, it is important to spread the fill material horizontally and compact it uniformly.
② The water content at which an embankment is compacted best is called the optimum water content, and the dry density obtained then is called the maximum dry density.
③ The method specification system specifies the weight of the compaction machine, compaction time, type of fill material, etc. in the specifications.
④ Construction with ICT construction machines is expected to improve productivity and safety, support work style reform, improve quality, etc.',
  options_en = '["①②", "③④", "①②④", "①③④"]'::jsonb,
  explanation_en = 'Correct answer: (3).
① Correct: fill must be spread in horizontal layers of even thickness and compacted uniformly for stable quality.
② Correct: this is the definition of the optimum water content (最適含水比) and maximum dry density (最大乾燥密度) on the compaction curve.
③ Wrong: the method specification system (工法規定方式) specifies the TYPE OF COMPACTION MACHINE, NUMBER OF PASSES, SPREADING THICKNESS, etc., not the machine weight, compaction time or type of fill material as stated here.
④ Correct: ICT施工 (GNSS-controlled machines, 3D surveying, etc.) is expected to raise productivity, safety and quality and support work style reform.
→ Appropriate statements: ①②④ → answer (3).
Vocabulary:
• 締固め (しめかため): Compaction
• 最適含水比 (さいてきがんすいひ): Optimum water content
• 最大乾燥密度 (さいだいかんそうみつど): Maximum dry density
• 工法規定方式 (こうほうきていほうしき): Method specification system
• 仕様書 (しようしょ): Specifications'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-2' and q.question_number = 66 and q.correct_answer = 2;

commit;

-- Báo cho API biết cột mới
notify pgrst, 'reload schema';

-- Kiểm tra: phải ra 66
select count(*) as da_dich from public.questions q join public.exams e on e.id = q.exam_id
where e.year_label = 'R7-2' and q.question_en is not null;
