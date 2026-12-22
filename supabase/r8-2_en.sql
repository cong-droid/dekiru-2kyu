-- Bản dịch tiếng Anh đề R8-2 (No.1–66). Sinh bởi scripts/export_en_sql.py — sửa ở scripts/data/R8-2/en_*.json rồi xuất lại.
-- Chạy trong Supabase → SQL Editor. Chỉ thêm / ghi 3 cột tiếng Anh, không đụng dữ liệu cũ; chạy lại vẫn an toàn.

begin;

alter table public.questions add column if not exists question_en text;
alter table public.questions add column if not exists options_en jsonb;
alter table public.questions add column if not exists explanation_en text;

-- No.1
update public.questions q set
  question_en = 'Using the symbols in the schematic diagram of soil composition, which formula correctly gives the water content $w$ (含水比)?',
  options_en = '["$w = \\frac{m_w}{m_s} \\times 100$ (mass of water / mass of soil particles)", "$w = \\frac{m_w}{V_s} \\times 100$ (mass of water / volume of soil particles)", "$w = \\frac{V_w}{V} \\times 100$ (volume of water / total volume)", "$w = \\frac{V_w}{V_s} \\times 100$ (volume of water / volume of soil particles)"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Correct: the water content (含水比) is the ratio of the mass of water $m_w$ to the mass of dry soil particles $m_s$, in percent: $w = \frac{m_w}{m_s} \times 100$ (%).
(2) Wrong: $\frac{m_w}{V_s}$ is a mass divided by a volume (unit g/cm³), not a dimensionless ratio, so it is not the water content.
(3) Wrong: $\frac{V_w}{V} \times 100$ is the volumetric water content (体積含水率), not 含水比.
(4) Wrong: $\frac{V_w}{V_s}$ is the ratio of water volume to particle volume and does not define the water content. Other common formulas: void ratio $e = \frac{V_v}{V_s}$, degree of saturation $S_r = \frac{V_w}{V_v} \times 100$.
Vocabulary:
• 含水比 (がんすいひ): Water content
• 土粒子 (どりゅうし): Soil particle
• 間隙比 (かんげきひ): Void ratio
• 飽和度 (ほうわど): Degree of saturation
• 模式図 (もしきず): Schematic diagram'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 1 and q.correct_answer = 0;

-- No.2
update public.questions q set
  question_en = 'Which combination of words and numbers correctly fills blanks イ to ニ in the grain size classification of soil particles shown below?',
  options_en = '["イ: clay　ロ: silt　ハ: 3　ニ: 100", "イ: silt　ロ: clay　ハ: 2　ニ: 75", "イ: clay　ロ: silt　ハ: 2　ニ: 75", "イ: silt　ロ: clay　ハ: 3　ニ: 100"]'::jsonb,
  explanation_en = 'Correct answer: (3).
Grain size classification of geomaterials (地盤材料の粒度区分, Japanese Geotechnical Society):
• Clay 粘土: smaller than 0.005 mm → (イ) = clay
• Silt シルト: 0.005–0.075 mm → (ロ) = silt
• Sand 砂: 0.075–2 mm (fine 0.075–0.25, medium 0.25–0.85, coarse 0.85–2) → (ハ) = 2
• Gravel 礫: 2–75 mm (fine 2–4.75, medium 4.75–19, coarse 19–75) → (ニ) = 75
• Stone 石: larger than 75 mm (cobbles 75–300, boulders over 300)
Clay and silt together are the fine fraction (細粒分, < 0.075 mm); sand and gravel are the coarse fraction (粗粒分, 0.075–75 mm).
(1), (2), (4) Wrong: they reverse clay and silt or use the wrong limits of 3 mm and 100 mm.
Vocabulary:
• 粒度区分 (りゅうどくぶん): Grain size classification
• 粘土 (ねんど): Clay
• シルト: Silt
• 礫 (れき): Gravel
• 粒径 (りゅうけい): Particle size'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 2 and q.correct_answer = 2;

-- No.3
update public.questions q set
  question_en = 'Which shear force diagram is correct when a uniformly distributed load $w$ acts on the simple beam shown below?
Ignore the self-weight of the beam.',
  options_en = '["Figure (1)", "Figure (2)", "Figure (3)", "Figure (4)"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Correct: for a simple beam of span $L$ under a uniformly distributed load $w$, the reactions are $R_A = R_B = \frac{wL}{2}$. The shear force at distance $x$ from A is $S_x = \frac{wL}{2} - wx$ → a linear function (straight line) from $+\frac{wL}{2}$ at A, through 0 at midspan, to $-\frac{wL}{2}$ at B.
(1) Wrong: a triangle is the bending moment diagram of a beam with one concentrated load at midspan.
(2) Wrong: a parabola is the bending moment diagram of a beam under a uniformly distributed load (maximum moment $M_{max} = \frac{wL^2}{8}$ at midspan).
(3) Wrong: stepped rectangles are the shear force diagram of a beam with one concentrated load at midspan.
Vocabulary:
• 単純梁 (たんじゅんばり): Simple beam
• 等分布荷重 (とうぶんぷかじゅう): Uniformly distributed load
• せん断力図 (せんだんりょくず): Shear force diagram
• 曲げモーメント図 (まげモーメントず): Bending moment diagram
• 自重 (じじゅう): Self-weight'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 3 and q.correct_answer = 3;

-- No.4
update public.questions q set
  question_en = 'When the seesaw in the figure below is balanced, which value of the load $P_2$ at the point of effort is correct?',
  options_en = '["$P_2 = 15$ kN", "$P_2 = 20$ kN", "$P_2 = 25$ kN", "$P_2 = 30$ kN"]'::jsonb,
  explanation_en = 'Correct answer: (2).
Moment equilibrium about the fulcrum (支点): total counterclockwise moment = total clockwise moment.
• $P_1 = 10$ kN is 3 + 3 = 6 m from the fulcrum (left side)
• $P_2$ is 3 m from the fulcrum (left side)
• $P_3 = 40$ kN is 3 m from the fulcrum (right side)
$10 \times 6 + P_2 \times 3 = 40 \times 3$ → $60 + 3P_2 = 120$ → $P_2 = 20$ kN.
(Check: reaction $R = 10 + 20 + 40 = 70$ kN.)
(1), (3), (4) Wrong: they do not satisfy moment equilibrium.
Vocabulary:
• 釣り合う (つりあう): To balance
• 支点 (してん): Fulcrum, support
• 力点 (りきてん): Point of effort
• 作用点 (さようてん): Point of action
• 荷重 (かじゅう): Load'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 4 and q.correct_answer = 1;

-- No.5
update public.questions q set
  question_en = 'Which combination of "Wetted perimeter" and "Hydraulic radius" is correct for the steady-flow channel shown below?
[Wetted perimeter] [Hydraulic radius]',
  options_en = '["35 m … 0.280 m", "35 m … 3.571 m", "50 m … 0.280 m", "50 m … 3.571 m"]'::jsonb,
  explanation_en = 'Correct answer: (2).
• Wetted perimeter (潤辺) $S$: the total length of the channel walls and bed in contact with water (not including the free surface).
From left to right: left wall 5 m + horizontal step 5 m + vertical step 5 m + bed 10 m + right wall 5 + 5 = 10 m
$S = 5 + 5 + 5 + 10 + 10 = 35$ m.
• Flow cross-sectional area (流水断面積) $A$:
upper part: $(5 + 10) \times 5 = 75$ m²; lower part: $10 \times 5 = 50$ m² → $A = 125$ m².
• Hydraulic radius (径深) $R = \frac{A}{S} = \frac{125}{35} \approx 3.571$ m.
(1), (3) Wrong: 0.280 m is $\frac{S}{A} = \frac{35}{125}$ (inverted).
(3), (4) Wrong: 50 m also includes the 15 m width of the free surface in the wetted perimeter.
Vocabulary:
• 潤辺 (じゅんぺん): Wetted perimeter
• 径深 (けいしん): Hydraulic radius
• 定常流 (ていじょうりゅう): Steady flow
• 流水断面積 (りゅうすいだんめんせき): Flow cross-sectional area
• 水路 (すいろ): Water channel'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 5 and q.correct_answer = 1;

-- No.6
update public.questions q set
  question_en = 'Which combination of earthwork "Type" and "Machine used" is NOT appropriate?
[Type] [Machine used]',
  options_en = '["Clearing and grubbing … Rake dozer", "Loading … Tractor shovel", "Hauling … Belt conveyor", "Water content adjustment … Trencher"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Wrong: a trencher (トレンチャ) digs narrow, deep trenches (for pipes, cables, etc.) and is not used to adjust the water content. For water content adjustment (含水量調節), use a plow (プラウ), harrow (ハロー) or stabilizer (スタビライザ) to turn over and dry the soil, or a water sprinkler truck (散水車) when more water is needed.
(1) Correct: a rake dozer (レーキドーザ) is used for clearing, uprooting stumps and collecting roots (伐開除根; printed as 伐開徐根 in the exam).
(2) Correct: a tractor shovel (トラクターショベル) is used to load soil and materials onto trucks.
(3) Correct: a belt conveyor (ベルトコンベヤ) hauls soil continuously over short distances.
Vocabulary:
• 土工作業 (どこうさぎょう): Earthwork
• 伐開除根 (ばっかいじょこん): Clearing and grubbing
• 積込み (つみこみ): Loading
• 運搬 (うんぱん): Hauling
• 含水量調節 (がんすいりょうちょうせつ): Water content adjustment'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 6 and q.correct_answer = 3;

-- No.7
update public.questions q set
  question_en = 'Which combination of soil "Test name" and "Use of test results" is NOT appropriate?
[Test name] [Use of test results]',
  options_en = '["Soil density test by the sand replacement method … Selection of ground improvement method", "Soil compaction test using a rammer … Compaction control of soil", "Liquid limit and plastic limit test … Judging the suitability of fill material", "Unconfined compression test … Estimation of bearing capacity"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Wrong: the sand replacement method (砂置換法) measures the in-situ density of soil and is used for compaction control (checking the degree of compaction), not for selecting a ground improvement method.
(2) Correct: the compaction test (突固め試験) gives the maximum dry density and optimum water content → the reference for compaction control.
(3) Correct: the liquid and plastic limits (consistency) are used to classify soil and judge whether fill material is suitable.
(4) Correct: the unconfined compression test gives the unconfined compressive strength $q_u$ → used to estimate the bearing capacity and stability of cohesive ground.
Vocabulary:
• 砂置換法 (すなちかんほう): Sand replacement method
• 締固め (しめかため): Compaction
• 液性限界 (えきせいげんかい): Liquid limit
• 塑性限界 (そせいげんかい): Plastic limit
• 一軸圧縮試験 (いちじくあっしゅくしけん): Unconfined compression test'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 7 and q.correct_answer = 0;

-- No.8
update public.questions q set
  question_en = 'Which of the following statements about road embankment construction is NOT appropriate?',
  options_en = '["The foundation ground of an embankment is examined in advance for the risk of differential settlement or failure after completion.", "The purpose of compacting an embankment is to bring the soil into a stable state by reducing its air voids.", "Compaction control of embankments uses either the quality specification system or the method specification system; which one to apply is decided from site conditions such as the nature and scale of the work and the soil.", "When the natural water content of the fill material is outside the range of the placement water content, the air content must be adjusted."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: when the natural water content is outside the placement range, the WATER CONTENT must be adjusted (含水量調節): aerate and dry the soil or dig drainage trenches if it is too wet; sprinkle water if it is too dry. "Air content adjustment" is a concrete term and is not used for fill.
(1) Correct: the natural ground must be investigated first to avoid differential settlement or sliding failure after filling.
(2) Correct: compaction reduces air voids and increases density → the soil is stable, with less permeability and settlement.
(3) Correct: there are two control systems, chosen according to site conditions: quality specification (degree of compaction, degree of saturation, etc.) and method specification (roller type, number of passes, layer thickness).
Vocabulary:
• 盛土 (もりど): Embankment, fill
• 不同沈下 (ふどうちんか): Differential settlement
• 空気間隙 (くうきかんげき): Air voids
• 品質規定方式 (ひんしつきていほうしき): Quality specification system
• 施工含水比 (せこうがんすいひ): Placement water content'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 8 and q.correct_answer = 3;

-- No.9
update public.questions q set
  question_en = 'Which of the following improvement methods for soft ground is a surface treatment method?',
  options_en = '["Excavation and replacement method", "Sand mat method", "Deep well method", "Deep mixing method"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Correct: the sand mat method (サンドマット) spreads a sand layer 0.5–1.2 m thick over soft ground as an upper drainage layer and to let construction machines travel (trafficability) → a surface treatment method.
(1) Wrong: the excavation and replacement method (掘削置換工法) is a replacement method (置換工法).
(3) Wrong: the deep well method (ディープウェル) lowers the groundwater level → a groundwater lowering method (地下水位低下工法).
(4) Wrong: the deep mixing method (深層混合処理) mixes cement or lime with deep soil → a solidification method (固結工法).
Other surface treatment methods: laying geotextiles (敷設材工法), surface mixing with lime or cement (表層混合処理), surface drainage trenches (表層排水).
Vocabulary:
• 軟弱地盤 (なんじゃくじばん): Soft ground
• 表層処理工法 (ひょうそうしょりこうほう): Surface treatment method
• 置換 (ちかん): Replacement
• 深層混合処理 (しんそうこんごうしょり): Deep mixing
• 固結工法 (こけつこうほう): Solidification method'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 9 and q.correct_answer = 1;

-- No.10
update public.questions q set
  question_en = 'Which of the following concrete mineral admixtures can reduce cracking caused by shrinkage?',
  options_en = '["Ground granulated blast-furnace slag", "Expansive additive", "Fly ash", "Silica fume"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Correct: an expansive additive (膨張材) causes expansion during hardening, which compensates for drying shrinkage → fewer shrinkage cracks.
(1) Wrong: ground granulated blast-furnace slag (高炉スラグ微粉末) mainly improves long-term durability, watertightness and resistance to salt penetration and alkali-silica reaction; it is not intended for reducing shrinkage.
(3) Wrong: fly ash (フライアッシュ) improves workability, reduces the heat of hydration and increases long-term strength.
(4) Wrong: silica fume (シリカフューム) is used to make very dense, high-strength concrete.
Vocabulary:
• 混和材 (こんわざい): Mineral admixture (used in large amounts and counted in the mix volume)
• 収縮 (しゅうしゅく): Shrinkage
• 膨張材 (ぼうちょうざい): Expansive additive
• 高炉スラグ微粉末 (こうろスラグびふんまつ): Ground granulated blast-furnace slag
• 低減 (ていげん): Reduction'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 10 and q.correct_answer = 1;

-- No.11
update public.questions q set
  question_en = 'Which of the following statements about transporting and placing concrete is NOT appropriate?',
  options_en = '["Transporting concrete within the site in a bucket by crane is not likely to cause segregation.", "Measures against weather such as rain and strong wind are prepared.", "Before placing, the arrangement of reinforcement and formwork and their cleanliness are checked.", "Water that has collected in the formwork before placing is left as it is."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: water standing in the formwork must be removed before placing, because it locally raises the water-cement ratio, which reduces strength and causes segregation.
(1) Correct: a bucket (バケット) hung from a crane shakes the concrete little and causes little segregation; it is a recommended method.
(2) Correct: protection against rain, wind, etc. must be prepared because the weather directly affects concrete quality.
(3) Correct: before placing, check the position of reinforcement and formwork and remove debris, sawdust, etc.
Vocabulary:
• 運搬 (うんぱん): Hauling
• 打込み (うちこみ): Placing concrete
• 材料分離 (ざいりょうぶんり): Segregation
• 型枠 (かたわく): Formwork
• 清掃 (せいそう): Cleaning'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 11 and q.correct_answer = 3;

-- No.12
update public.questions q set
  question_en = 'Which of the following statements about various types of concrete is appropriate?',
  options_en = '["Cold weather concreting is required when the daily mean temperature is expected to be 5℃ or lower.", "In the Standard Specifications for Concrete Structures, high-strength concrete has a design strength of $200 \\sim 300\\ \\mathrm{N/mm^2}$.", "In principle, underwater concrete is placed with a tremie pipe or concrete pump so that the materials do not segregate in still water.", "With mass concrete, attention must be paid to cracks accompanying thermal stress in the structure caused by the alkali-silica reaction of cement."]'::jsonb,
  explanation_en = '(3) is the appropriate statement.
(3) Correct: underwater concrete must be placed in still water, in principle with a tremie pipe (トレミー管) or concrete pump; the pipe end is always kept embedded in the concrete to avoid segregation and washing out of cement.
(1) Wrong: cold weather concreting (寒中コンクリート) applies when the daily mean temperature is expected to be 4℃ or lower, not 5℃.
(2) Wrong: in the Standard Specifications, high-strength concrete has a design strength of about $50 \sim 100\ \mathrm{N/mm^2}$; $200 \sim 300\ \mathrm{N/mm^2}$ is far too large.
(4) Wrong: thermal stress in mass concrete (マスコンクリート) is caused by the heat of hydration (水和熱) of cement, not by the alkali-silica reaction.
Vocabulary:
• 寒中コンクリート (かんちゅうコンクリート): Cold weather concrete
• 設計基準強度 (せっけいきじゅんきょうど): Design strength
• 水中コンクリート (すいちゅうコンクリート): Underwater concrete
• マスコンクリート: Mass concrete
• 水和熱 (すいわねつ): Heat of hydration'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 12 and q.correct_answer = 2;

-- No.13
update public.questions q set
  question_en = 'Which of the following statements about curing concrete is NOT appropriate?',
  options_en = '["The moist curing period for blended cement is made shorter than that for high-early-strength Portland cement.", "During the curing period, the concrete is protected so that no harmful stress or deformation is applied to it.", "In cold weather, heat is supplied with heaters, etc. to keep the concrete at a suitable temperature.", "In hot weather, water is sprinkled to release heat and keep the concrete at a suitable temperature."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: blended cement (blast-furnace slag cement, fly ash cement, etc.) gains strength slowly, so moist curing must be LONGER. Reference periods (daily mean temperature ≥ 15℃): 3 days for high-early-strength cement, 5 days for ordinary Portland cement, 7 days for type B blended cement.
(2) Correct: during curing, avoid vibration, impact and loading that would harm the concrete.
(3) Correct: in cold weather, keep the concrete warm and supply heat so that it does not freeze early.
(4) Correct: in hot weather, sprinkle water and provide shade to lower the temperature and keep the surface moist.
Vocabulary:
• 養生 (ようじょう): Curing
• 湿潤養生 (しつじゅんようじょう): Moist curing
• 混合セメント (こんごうセメント): Blended cement
• 早強ポルトランドセメント (そうきょうポルトランドセメント): High-early-strength Portland cement
• 給熱 (きゅうねつ): Supplying heat'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 13 and q.correct_answer = 0;

-- No.14
update public.questions q set
  question_en = 'Which of the following statements about the construction of precast piles is NOT appropriate?',
  options_en = '["With a hydraulic hammer, the drop height of the ram can be freely adjusted by hydraulic pressure, and noise during driving can be reduced.", "A vibratory hammer pushes the pile into the ground by vibration and the weight of the vibrator and pile.", "The press-in method pushes the pile into the ground using hydraulic jacks, etc.", "The preboring method sinks the precast pile while the soil inside it is excavated with an earth auger."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: "excavating inside the hollow pile with an auger while sinking it" describes the inner excavation method (中掘り工法). In the preboring method (プレボーリング工法), a hole is first drilled with an earth auger, pile tip and shaft grout is injected, and then the pile is set into the hole.
(1) Correct: a hydraulic hammer (油圧ハンマ) has an adjustable drop height and a soundproof cover, so it is quieter and scatters less oil than a diesel hammer.
(2) Correct: a vibratory hammer (バイブロハンマ) reduces friction by vibration, and the pile sinks under the weight of the vibrator and pile.
(3) Correct: the press-in method (圧入) uses hydraulic jacks and produces almost no noise or vibration.
Vocabulary:
• 既製杭 (きせいぐい): Precast pile
• 油圧ハンマ (ゆあつハンマ): Hydraulic hammer
• 圧入 (あつにゅう): Pressing in
• 中掘り工法 (なかぼりこうほう): Inner excavation (nakabori) method
• 貫入 (かんにゅう): Penetration, sinking'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 14 and q.correct_answer = 3;

-- No.15
update public.questions q set
  question_en = 'Which of the following statements about the construction of cast-in-place piles is appropriate?',
  options_en = '["The reverse circulation method excavates with a hammer grab while a casing tube is inserted to protect the borehole wall.", "The all-casing method excavates with a drilling bucket while a casing is inserted to protect the borehole wall.", "The shinso (deep foundation shaft) method excavates by hand or machine, digging only as far as the wall can stand by itself and then installing earth retaining.", "The earth drill method excavates with a drilling machine while protecting the borehole wall with hydrostatic pressure."]'::jsonb,
  explanation_en = '(3) is the appropriate statement.
(3) Correct: the shinso method (深礎工法) digs in short stages that can stand unsupported, installs earth retaining (corrugated steel, steel rings, etc.) and continues by hand or machine.
(1) Wrong: the reverse circulation method (リバースサーキュレーション) protects the wall with hydrostatic pressure (water in the hole at least 2 m above groundwater) and excavates with a rotating bit, sucking soil and water up through the drill pipe. "Casing + hammer grab" describes the all-casing method.
(2) Wrong: the all-casing method (オールケーシング) excavates with a hammer grab (ハンマーグラブ), not a drilling bucket.
(4) Wrong: the earth drill method (アースドリル) protects the wall with stabilizing fluid (bentonite, etc.) and excavates with a drilling bucket (ドリリングバケット). "Hydrostatic pressure" is a feature of the reverse circulation method.
Vocabulary:
• 場所打ち杭 (ばしょうちぐい): Cast-in-place pile
• 孔壁 (こうへき): Borehole wall
• 静水圧 (せいすいあつ): Hydrostatic pressure
• 安定液 (あんていえき): Stabilizing fluid (bentonite)
• 深礎工法 (しんそこうほう): Shinso (deep foundation shaft) method'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 15 and q.correct_answer = 2;

-- No.16
update public.questions q set
  question_en = 'Which combination of member names for イ and ロ of the earth retaining works in the figure below is appropriate?',
  options_en = '["イ: corner brace　ロ: wale", "イ: strut　ロ: wale", "イ: wale　ロ: strut", "イ: strut　ロ: corner brace"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(イ) = 切りばり (strut): a horizontal member across the excavation that props the two retaining walls apart and carries compression.
(ロ) = 腹おこし (wale): a horizontal member along the inner face of the sheet piles that receives earth pressure from them and transfers it to the struts.
火打ち (corner brace) is a diagonal member at the corner of the excavation or where a wale meets a strut; it is neither (イ) nor (ロ).
→ (1), (3) and (4) each contain at least one wrong name.
Other members: 矢板 (sheet pile), 中間杭 (intermediate pile supporting the struts), 親杭 (soldier pile).
Vocabulary:
• 土留め工 (どどめこう): Earth retaining works
• 切りばり (きりばり): Strut
• 腹おこし (はらおこし): Wale
• 火打ち (ひうち): Corner brace
• 部材 (ぶざい): Member'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 16 and q.correct_answer = 1;

-- No.17
update public.questions q set
  question_en = 'The figure below shows the relationship between stress and strain for ordinary steel. Which statement about the points in the figure is appropriate?',
  options_en = '["Point P is the maximum limit at which stress and strain are proportional, and is called the elastic limit.", "Point E is the maximum limit of elastic deformation, and is called the plastic limit.", "Point $Y_U$ is the point where strain begins to increase rapidly without an increase in stress, and is called the upper yield point.", "Point B shows the failure strength, and is called the point of maximum stress."]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Correct: at the upper yield point $Y_U$ (上降伏点), stress stops increasing but strain begins to increase rapidly; the stress then falls to the lower yield point $Y_L$ (下降伏点).
(1) Wrong: point P is the proportional limit (比例限度), not the elastic limit.
(2) Wrong: point E is the elastic limit (弾性限度): if unloaded before this point, the steel returns to its original shape; it is not called the "plastic limit".
(4) Wrong: the point of maximum stress (tensile strength) is point U; point B is the breaking point (破断点).
Order along the curve: P (proportional) → E (elastic) → $Y_U$ (upper yield) → $Y_L$ (lower yield) → U (maximum stress) → B (break).
Vocabulary:
• 応力度 (おうりょくど): Stress (intensity)
• ひずみ: Strain
• 比例限度 (ひれいげんど): Proportional limit
• 弾性限度 (だんせいげんど): Elastic limit
• 上降伏点 (うえこうふくてん): Upper yield point'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 17 and q.correct_answer = 2;

-- No.18
update public.questions q set
  question_en = 'Which combination of steel road bridge "Erection method" and "Outline" is appropriate?
[Erection method] [Outline]',
  options_en = '["Lump (one-piece) erection method … Bridge girders are lifted by mobile cranes and assembled while temporarily supported on temporary piers.", "Cantilever erection method … The assembled bridge is towed to the site on a barge and lifted into place by a floating crane.", "Cable crane direct hanging method … Members are lifted by a cable crane supported by steel towers and assembled on receiving beams.", "Bent erection method … Members are lifted by a traveler crane using the girders already erected, extending the bridge outward."]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Correct: the cable crane direct hanging method (ケーブルクレーン直吊り工法) uses cables stretched between steel towers to hang members, which are assembled on receiving beams; it suits deep valleys and rivers where temporary piers cannot be built.
(1) Wrong: this describes the bent method (ベント工法). In lump erection (一括架設工法), the whole span is assembled beforehand and lifted at once by a floating crane or large transporter.
(2) Wrong: this describes the floating crane method (フローティングクレーン工法, a type of lump erection), not the cantilever method.
(4) Wrong: this describes the cantilever method (片持ち工法); the bent method is the content of (1).
Vocabulary:
• 架設 (かせつ): Erection
• 片持ち工法 (かたもちこうほう): Cantilever erection method
• ベント工法 (ベントこうほう): Bent (temporary support) erection method
• 台船 (だいせん): Barge
• 橋脚 (きょうきゃく): Bridge pier'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 18 and q.correct_answer = 2;

-- No.19
update public.questions q set
  question_en = 'Which of the following statements about the deterioration mechanisms of concrete structures is NOT appropriate?',
  options_en = '["Frost damage is a phenomenon in which water in the concrete freezes and the ice formed contracts, destroying the concrete.", "Carbonation is a phenomenon in which concrete loses its alkalinity through the penetration of carbon dioxide from the air, etc.", "Salt damage is a phenomenon in which corrosion of steel in concrete is accelerated by chloride ions, causing cracking, spalling, etc. of the concrete.", "Alkali-silica reaction of aggregate is a phenomenon in which silica in the aggregate reacts chemically with alkali in the cement, causing cracking or disintegration of the concrete."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: when water freezes, its volume INCREASES (by about 9%), and this expansion pressure cracks and spalls the concrete (scaling, pop-outs); it is not caused by contraction.
(2) Correct: carbonation (中性化): $CO_2$ reacts with $Ca(OH)_2$, lowering the pH and destroying the passive film on the reinforcement.
(3) Correct: salt damage (塩害): chloride ions break the passive film; the steel rusts and expands, causing cracks and spalling.
(4) Correct: the alkali-silica reaction (アルカリシリカ反応) forms a gel that absorbs water and swells, causing map cracking.
Vocabulary:
• 劣化機構 (れっかきこう): Deterioration mechanism
• 凍害 (とうがい): Frost damage
• 中性化 (ちゅうせいか): Carbonation (neutralization)
• 塩害 (えんがい): Salt damage
• 剥離 (はくり): Spalling, delamination'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 19 and q.correct_answer = 0;

-- No.20
update public.questions q set
  question_en = 'Which of the following statements about rivers is NOT appropriate?',
  options_en = '["Looking from upstream to downstream, the right side of a river is called the right bank and the left side the left bank.", "In principle, the height of a river levee is made equal to the design high water level used as the standard.", "The intersection of the levee crown and the river-side slope is called the river-side shoulder.", "The top of a levee is called the crown; its width is basically set in consideration of the design high water discharge, etc."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: levee height = design high water level (計画高水位) + freeboard (余裕高). If it were only equal to the design high water level, waves and flow could overtop the levee.
(1) Correct: right and left banks are defined looking downstream.
(3) Correct: the river side is called 表 (front) and the land side 裏 (back); the point where the crown meets the river-side slope is 表法肩.
(4) Correct: the crown width is set according to the design high water discharge, etc., and also allows for inspection and flood fighting.
Vocabulary:
• 堤防 (ていぼう): Levee
• 計画高水位 (けいかくこうすいい): Design high water level
• 天端 (てんば): Crown (top)
• 表法面 (おもてのりめん): River-side slope face
• 右岸 (うがん): Right bank'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 20 and q.correct_answer = 1;

-- No.21
update public.questions q set
  question_en = 'Which of the following statements about river revetments is NOT appropriate?',
  options_en = '["Slope covering works are built to cover and protect the slopes of levees and river banks.", "The top of revetment foundation works is generally built at the same height as the mean river bed for protection against scouring.", "Transverse belt works are installed at regular intervals along the flow direction so that damage to the revetment does not spread.", "Foot protection works are built to prevent scouring of the river bed and protect the foundation and slope covering works."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: the top of the revetment foundation (護岸基礎工) must be placed BELOW the river bed (usually based on the deepest bed level or expected scour depth) so that it is not exposed when the bed is scoured. At the mean bed level it is easily undermined.
(1) Correct: 法覆工 is the main part of a revetment and covers the slope with concrete, masonry, mats, etc.
(3) Correct: 横帯工 divides the revetment into sections along the flow and stops damage from spreading.
(4) Correct: 根固工 (concrete blocks, gabions, etc.) is placed in front of the foundation to prevent bed scour and protect the foundation and slope covering.
Vocabulary:
• 護岸 (ごがん): Revetment, bank protection
• 法覆工 (のりおおいこう): Slope covering works
• 基礎工 (きそこう): Foundation works
• 根固工 (ねがためこう): Foot protection works
• 洗掘 (せんくつ): Scouring'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 21 and q.correct_answer = 1;

-- No.22
update public.questions q set
  question_en = 'Which of the following statements about the structure of sabo dams is appropriate?',
  options_en = '["Drainage holes are intended to preserve the water quality of the mountain stream.", "The spillway is made large enough for the discharge that overflows the sabo dam.", "Front apron protection works are provided on the upstream side of the main dam to prevent scouring of the main dam.", "Side wall revetments are provided to prevent debris flow from directly hitting the main dam."]'::jsonb,
  explanation_en = '(2) is the appropriate statement.
(2) Correct: the spillway (水通し) must have a section large enough for the design flood discharge, so that water does not flow over the dam wings and cause scouring.
(1) Wrong: drainage holes (水抜き) divert the stream during construction and reduce water pressure after completion; they are not for water quality.
(3) Wrong: front apron protection works (前庭保護工: sub-dam, apron, etc.) are on the DOWNSTREAM side of the main dam and prevent scouring of the dam toe by falling water.
(4) Wrong: side wall revetments (側壁護岸) are downstream and protect both banks from the water overflowing the dam; they do not stop debris flow from hitting the main dam.
Vocabulary:
• 砂防堰堤 (さぼうえんてい): Sabo (erosion control) dam
• 水通し (みずとおし): Spillway (overflow section)
• 水抜き (みずぬき): Drainage hole
• 前庭保護工 (ぜんていほごこう): Front apron protection works
• 土石流 (どせきりゅう): Debris flow'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 22 and q.correct_answer = 1;

-- No.23
update public.questions q set
  question_en = 'Which of the following statements about landslide prevention works is NOT appropriate?',
  options_en = '["Soil removal works remove the soil mass at the foot of the landslide to reduce its driving force.", "In landslide prevention, control works are generally carried out first and restraint works after them.", "Pile works insert steel pipe piles, etc. into the landslide slope to increase its stability.", "In drainage well works, water is in principle drained naturally through drainage boreholes."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: soil removal works (排土工) remove soil at the HEAD (頭部) of the landslide to reduce the driving force. The foot resists the sliding, so it should be loaded with counterweight fill (押え盛土工), not excavated.
(2) Correct: control works (drainage, soil removal, etc., which change natural conditions) are usually done first to slow or stop movement, followed by restraint works (piles, anchors, etc.).
(3) Correct: piles (杭工) pass through the slip surface and add stability with their bending and shear resistance.
(4) Correct: water collected in a drainage well (集水井) is in principle drained by gravity through drainage boreholes, without pumping.
Vocabulary:
• 地すべり (じすべり): Landslide
• 排土工 (はいどこう): Soil removal works
• 抑制工 (よくせいこう): Control works
• 抑止工 (よくしこう): Restraint works
• 集水井工 (しゅうすいせいこう): Drainage well works'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 23 and q.correct_answer = 0;

-- No.24
update public.questions q set
  question_en = 'Which of the following statements about the construction of subbase/base courses for asphalt road pavement is NOT appropriate?',
  options_en = '["A mechanically stabilized (graded) base course is finished by spreading evenly and compacting, taking care to avoid segregation.", "For a hot asphalt-stabilized base course, tack coat must be applied to the surface of the subbase below.", "Materials such as crusher-run and slag are used for the lower subbase course.", "Graded materials, or materials stabilized with bituminous material, cement, etc., are used for the upper base course."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: on a subbase (not an asphalt mixture layer), PRIME COAT (プライムコート) must be applied to improve bonding and waterproofing. Tack coat (タックコート) is used between layers of asphalt mixture.
(1) Correct: with a graded base course (粒度調整路盤), avoid segregation, spread evenly and compact.
(3) Correct: the lower subbase uses inexpensive local materials such as crushed stone, slag and gravel.
(4) Correct: the upper base course uses grading-adjusted material or material stabilized with asphalt, cement or lime.
Vocabulary:
• 路盤 (ろばん): Roadbed
• 粒度調整 (りゅうどちょうせい): Grading adjustment
• 安定処理 (あんていしょり): Stabilization
• タックコート: Tack coat
• 瀝青材料 (れきせいざいりょう): Bituminous material'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 24 and q.correct_answer = 1;

-- No.25
update public.questions q set
  question_en = 'Which of the following statements about compaction of asphalt road pavement is appropriate?',
  options_en = '["The temperature of initial rolling is generally 90℃ or lower.", "Initial rolling is generally done with a 10–12 t pneumatic tire roller in about 2 passes (one round trip).", "The temperature at the end of secondary rolling is generally 70–90℃.", "Secondary rolling is generally done with an 8–20 t road roller, but a vibratory roller may also be used."]'::jsonb,
  explanation_en = '(3) is the appropriate statement.
(3) Correct: secondary rolling (二次転圧) ends when the mixture is at about 70–90℃.
(1) Wrong: the initial rolling (初転圧) temperature is generally 110–140℃, not 90℃ or lower.
(2) Wrong: initial rolling uses a 10–12 t road roller (ロードローラ, steel drums) for about 2 passes (one round trip), not a pneumatic tire roller.
(4) Wrong: secondary rolling generally uses an 8–20 t pneumatic tire roller (タイヤローラ), or a 6–10 t vibratory roller, not a road roller.
Summary: initial = road roller, 110–140℃ → secondary = tire/vibratory roller, ending at 70–90℃ → finish (仕上げ転圧) = tire roller or road roller.
Vocabulary:
• 締固め (しめかため): Compaction
• 初転圧 (しょてんあつ): Initial rolling
• 二次転圧 (にじてんあつ): Secondary rolling
• タイヤローラ: Pneumatic tire roller
• ロードローラ: Road roller'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 25 and q.correct_answer = 2;

-- No.26
update public.questions q set
  question_en = 'Which of the following statements about the maintenance and repair of asphalt road pavement is NOT appropriate?',
  options_en = '["The injection method connects cracks in the road surface with reinforcing bars, etc. to prevent rainwater, etc. from penetrating the pavement.", "The reconstruction method is used when the pavement is severely damaged or repair by other methods is unsuitable.", "The patching method fills local depressions and steps with paving material as an emergency measure.", "The milling and overlay method cuts away part of the surface course, etc. of the existing pavement and then lays an overlay."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: the injection method (注入工法, シール材注入工法) injects sealing material (asphalt emulsion, modified asphalt, etc.) into cracks to keep rainwater out; reinforcing bars are not used to connect cracks.
(2) Correct: 打換え工法 removes and rebuilds all or part of the pavement structure when damage is severe.
(3) Correct: パッチング工法 is an emergency measure that fills potholes, depressions and local steps.
(4) Correct: 切削オーバーレイ工法 mills off the damaged surface course and lays a new one, keeping the road surface level.
Vocabulary:
• 維持修繕 (いじしゅうぜん): Maintenance and repair
• ひび割れ (ひびわれ): Crack
• 打換え (うちかえ): Reconstruction (full replacement)
• 切削 (せっさく): Milling, cutting
• 充填 (じゅうてん): Filling'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 26 and q.correct_answer = 0;

-- No.27
update public.questions q set
  question_en = 'Which of the following statements about the construction of ordinary concrete road pavement is NOT appropriate?',
  options_en = '["Concrete is generally spread with a spreader.", "Transverse joints are provided in the lane direction so that the concrete slab can cope with temperature changes.", "Concrete is generally compacted with a finisher or a plate vibrator, etc.", "The concrete surface is finished in the order: rough finishing, flat finishing, rough-texture finishing."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(1) Correct: concrete unloaded from dump trucks is spread to an even thickness with a spreader (スプレッダ).
(2) Wrong: transverse joints (横目地) run PERPENDICULAR to the lane (across the road) so that the slab can expand and contract with temperature. Joints in the lane direction are longitudinal joints (縦目地).
(3) Correct: compaction uses a finisher (フィニッシャ) or plate vibrator (平板振動機), with internal vibrators near the formwork.
(4) Correct: the finishing order is 荒仕上げ (rough) → 平坦仕上げ (flat) → 粗面仕上げ (textured, for skid resistance).
Vocabulary:
• 横目地 (よこめじ): Transverse joint
• 縦目地 (たてめじ): Longitudinal joint
• 敷均し (しきならし): Spreading
• 締固め (しめかため): Compaction
• 粗面仕上げ (そめんしあげ): Rough surface finishing'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 27 and q.correct_answer = 1;

-- No.28
update public.questions q set
  question_en = 'Which of the following statements about the construction of concrete dams is NOT appropriate?',
  options_en = '["River diversion works divert the river flow during the construction period so that the dam body can be built reliably and easily.", "For foundation excavation, the bench cut method is generally used because it causes little damage to the foundation rock and suits large-scale excavation.", "Foundation treatment generally includes consolidation grouting and curtain grouting, which reinforce weak parts of the foundation rock and improve its watertightness.", "Besides the block method, dam body works include the RCD method, in which extremely dry concrete with a low unit water content is compacted with pneumatic tire rollers."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(1) Correct: 転流工 leads the river around the site (diversion tunnel, cofferdam, etc.) so that the foundation pit stays dry.
(2) Correct: dam foundations are usually excavated by the bench cut method (ベンチカット工法), with careful finishing near the rock surface to avoid damaging the foundation.
(3) Correct: コンソリデーショングラウチング reinforces weak, shallow rock; カーテングラウチング forms a watertight curtain under the dam.
(4) Wrong: the RCD (Roller Compacted Dam-concrete) method spreads extremely dry concrete with bulldozers and compacts it with VIBRATORY ROLLERS (振動ローラ), not pneumatic tire rollers.
Vocabulary:
• 転流工 (てんりゅうこう): River diversion works
• 基礎掘削 (きそくっさく): Foundation excavation
• 基礎処理 (きそしょり): Foundation treatment
• 堤体 (ていたい): Dam (levee) body
• 振動ローラ (しんどうローラ): Vibratory roller'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 28 and q.correct_answer = 3;

-- No.29
update public.questions q set
  question_en = 'Which of the following statements about points to note for lining concrete in the mountain tunneling method is NOT appropriate?',
  options_en = '["The end formwork for lining concrete must be able to withstand the pressure of the concrete.", "Lining concrete is generally placed before the displacement of the ground has converged.", "Lining concrete is transported so that it can be placed within the specified time after mixing.", "After placing, lining concrete is cured for a suitable period while keeping the temperature and humidity needed for hardening."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(1) Correct: the end formwork (つま型枠) must be stiff enough for fresh concrete pressure, to prevent bulging and mortar leakage.
(2) Wrong: in NATM, lining concrete is in principle placed AFTER the displacement of the ground has converged (変位が収束した後), so that the lining does not carry loads from ground deformation.
(3) Correct: concrete must be delivered so that it can be placed within the specified time after mixing, to avoid loss of quality.
(4) Correct: curing keeps suitable temperature and humidity for the necessary period.
Vocabulary:
• 覆工 (ふっこう): Tunnel lining
• 山岳工法 (さんがくこうほう): Mountain tunneling method
• 地山 (じやま): Natural ground
• 変位 (へんい): Displacement
• 収束 (しゅうそく): Convergence'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 29 and q.correct_answer = 1;

-- No.30
update public.questions q set
  question_en = 'The figure below shows the structure of a sloping coastal levee. Which combination of names for イ to ニ is appropriate?',
  options_en = '["イ: wave return wall　ロ: foundation works　ハ: front slope covering works　ニ: foot protection works", "イ: front slope covering works　ロ: foot protection works　ハ: wave return wall　ニ: foundation works", "イ: front slope covering works　ロ: wave return wall　ハ: foundation works　ニ: foot protection works", "イ: wave return wall　ロ: front slope covering works　ハ: foot protection works　ニ: foundation works"]'::jsonb,
  explanation_en = 'Correct answer: (4).
Reading the figure from top to bottom:
• (イ) at the crown, curved toward the sea → 波返し工 (wave return wall): stops waves from overtopping.
• (ロ) the covering on the sea-side slope → 表法被覆工 (front slope covering works): protects the levee body.
• (ハ) stones or concrete blocks placed in front of the toe → 根固工 (foot protection works): prevents scouring of the toe.
• (ニ) the concrete block at the foot of the slope with sheet piles below → 基礎工 (foundation works): supports the slope covering.
(1), (2), (3) Wrong: they mix up the positions of the parts.
Vocabulary:
• 海岸堤防 (かいがんていぼう): Coastal levee
• 波返し工 (なみがえしこう): Wave return wall
• 表法被覆工 (おもてのりひふくこう): Front slope covering works
• 根固工 (ねがためこう): Foot protection works
• 基礎工 (きそこう): Foundation works'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 30 and q.correct_answer = 3;

-- No.31
update public.questions q set
  question_en = 'Which of the following statements about the construction of caisson-type composite breakwaters is NOT appropriate?',
  options_en = '["When the bottom of the caisson comes close to the installation surface, water filling is stopped temporarily, divers determine the exact position, and water filling is resumed to set the caisson correctly.", "As soon as the caisson has been installed, it must be filled inside to increase its stability.", "Soil and sand, rubble, concrete, prepacked concrete, etc. are used as caisson filling material.", "After the caisson has been filled, lid concrete is placed to increase the rigidity of the caisson."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(1) Correct: a caisson is lowered by filling it with water; just before it touches down, filling is stopped, divers adjust the position, and filling is resumed to set it accurately.
(2) Correct: after installation the caisson must be filled at once to add weight so that waves do not move it.
(3) Correct: filling materials include soil and sand, rubble, concrete, prepacked concrete (プレパックドコンクリート), etc.
(4) Wrong: lid concrete (蓋コンクリート) is placed to PREVENT THE FILLING FROM BEING WASHED OUT by waves (中詰め材の流出防止), not to increase the rigidity of the caisson.
Vocabulary:
• ケーソン: Caisson
• 混成堤 (こんせいてい): Composite breakwater
• 中詰め (なかづめ): Filling (inside a caisson)
• 据付け (すえつけ): Installation
• 注水 (ちゅうすい): Water filling'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 31 and q.correct_answer = 3;

-- No.32
update public.questions q set
  question_en = 'Which combination of railway "Track term" and "Explanation" is NOT appropriate?',
  options_en = '["Transition curve: a special alignment that smoothly connects a straight line and a circular curve, or two curves", "Track gauge: the distance between the heads of the two rails where it is narrowest", "Slab track: a type of labor-saving track that uses precast concrete slabs", "Roadbed (路盤): the part that directly supports the subgrade (路床)"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(1) Correct: 緩和曲線 connects a straight section to a circular curve (or two curves) so that curvature and cant change gradually.
(2) Correct: 軌間 (track gauge) is the shortest distance between the inner faces of the two rail heads.
(3) Correct: スラブ軌道 is a low-maintenance track (省力化軌道) with rails on precast concrete slabs instead of ballast.
(4) Wrong: 路盤 is the part that directly supports the TRACK (軌道: rails, sleepers, ballast) and transmits loads to the 路床. From top to bottom: 軌道 → 路盤 → 路床, so the 路盤 lies on the 路床 and does not "support" it.
Vocabulary:
• 軌道 (きどう): Track
• 緩和曲線 (かんわきょくせん): Transition curve
• 軌間 (きかん): Track gauge
• 路盤 (ろばん): Roadbed
• 路床 (ろしょう): Subgrade (about 1 m of soil directly below the pavement)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 32 and q.correct_answer = 3;

-- No.33
update public.questions q set
  question_en = 'Which of the following statements about works on or near operating railway lines (conventional lines) is NOT appropriate?',
  options_en = '["When loading and unloading on lines with two or more tracks, a train lookout is posted and materials are placed so as not to intrude on the vehicle gauge.", "The safety manager consults with the construction supervisor, guides the person responsible for accident prevention, and ensures safe train operation.", "To ensure safety on operating lines, the necessary protective fences are installed and inspected regularly.", "Work with heavy machinery is suspended from the approach of a train until it has completely passed."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: when loading and unloading on lines with two or more tracks, a train lookout (列車見張員) is posted and materials must not intrude on the CONSTRUCTION GAUGE (建築限界), not the 車両限界. The construction gauge is the space that structures and materials must not enter; the vehicle gauge is the maximum size of the rolling stock itself.
(2) Correct: the 保安管理者 works with the 工事指揮者 and guides the 事故防止責任者 to ensure safe train operation.
(3) Correct: necessary protective fences are installed and inspected regularly.
(4) Correct: heavy machinery must stop working from the approach of a train until it has completely passed.
Vocabulary:
• 営業線 (えいぎょうせん): Operating line
• 列車見張員 (れっしゃみはりいん): Train lookout
• 建築限界 (けんちくげんかい): Construction (structure) gauge
• 車両限界 (しゃりょうげんかい): Vehicle gauge
• 防護柵 (ぼうごさく): Protective fence'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 33 and q.correct_answer = 0;

-- No.34
update public.questions q set
  question_en = 'Which of the following statements about the shield tunneling method is NOT appropriate?',
  options_en = '["The slurry shield method transports the excavated soil out of the tunnel by belt conveyor.", "The muddy soil pressure shield method keeps the face stable with the pressure of muddy soil into which additives have been injected.", "A shield machine is equipped with a machine that cuts the ground, jacks that push the shield forward, etc.", "Segments are installed promptly, accurately and firmly after excavation is completed."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: a slurry shield (泥水式) mixes excavated soil with slurry and carries it out by PUMPING THROUGH PIPES (流体輸送); the soil is then separated in a treatment plant. Belt conveyors or muck cars are typical of earth pressure shields (土圧式).
(2) Correct: the 泥土圧式 mixes additives into the excavated soil to make plastic, flowing mud whose pressure balances the face.
(3) Correct: a shield machine has a cutter head (カッターヘッド), shield jacks (シールドジャッキ), a segment erector, etc.
(4) Correct: segments must be installed quickly, accurately and firmly right after each excavation cycle.
Vocabulary:
• 泥水式 (でいすいしき): Slurry type
• 泥土圧式 (でいどあつしき): Muddy soil pressure type
• 切羽 (きりは): Tunnel face
• 掘進 (くっしん): Driving, advancing (a tunnel)
• 添加剤 (てんかざい): Additive'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 34 and q.correct_answer = 0;

-- No.35
update public.questions q set
  question_en = 'Which combination of facility names correctly fills blanks イ to ハ in the text and figure below about general water supply facilities?
・Raw water taken from the source is conveyed to [イ] and purified to meet the specified water quality standards.
・The purified water is sent to [ロ], from which it is pumped under pressure to the neighborhood of each user or facility and supplied individually through [ハ].',
  options_en = '["イ: the distribution reservoir　ロ: the water purification plant　ハ: transmission pipes", "イ: the water purification plant　ロ: the distribution reservoir　ハ: service pipes", "イ: the water purification plant　ロ: the distribution reservoir　ハ: transmission pipes", "イ: the distribution reservoir　ロ: the water purification plant　ハ: service pipes"]'::jsonb,
  explanation_en = 'Correct answer: (2).
Order of a water supply system: 取水 (intake) → 導水 (raw water conveyance) → 浄水 (purification) → 送水 (transmission) → 配水 (distribution) → 給水 (service to users).
• (イ) Raw water is conveyed to the 浄水場 (water purification plant); in the figure, the settling and filter basins.
• (ロ) Purified water is pumped by the 送水ポンプ to the 配水池 (distribution reservoir); in the figure, the tanks inside the dashed circle.
• (ハ) From the distribution pipes (配水管), water enters each house or building through 給水管 (service pipes).
(1), (4) Wrong: they swap 浄水場 and 配水池.
(3) Wrong: 送水管 carries purified water from the plant to the reservoir, not to individual users.
Vocabulary:
• 上水道 (じょうすいどう): Water supply
• 浄水場 (じょうすいじょう): Water purification plant
• 配水池 (はいすいち): Distribution reservoir
• 給水管 (きゅうすいかん): Service pipe
• 導水 (どうすい): Raw water conveyance'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 35 and q.correct_answer = 1;

-- No.36
update public.questions q set
  question_en = 'Which of the following statements about joining methods for sewer pipes is NOT appropriate?',
  options_en = '["Invert joining connects pipes so that the heights of their inner bottoms match.", "Center line joining makes the heights of the water surfaces in the pipes match at the joint.", "Stepped (drop) joining connects pipes on particularly steep terrain, etc., taking the manhole spacing, etc. into account.", "Stair joining is used for cast-in-place concrete sewers built by the cut-and-cover method."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(1) Correct: 管底接合 matches the levels of the inner bottoms of the pipes; it needs less excavation, but the upstream water level may be backed up.
(2) Wrong: 管中心接合 makes the CENTER LINES of the pipes match. The method that matches the water surface levels is 水面接合 (water surface joining).
(3) Correct: 段差接合 is used on steep terrain and makes a drop at the manhole, considering manhole spacing.
(4) Correct: 階段接合 (a stepped invert) is used for large cast-in-place concrete sewers built by cut-and-cover.
Vocabulary:
• 管渠 (かんきょ): Sewer pipe, conduit
• 接合 (せつごう): Joining, connection
• 管底 (かんてい): Pipe invert
• 水面接合 (すいめんせつごう): Water surface connection
• 開削工法 (かいさくこうほう): Cut-and-cover method'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 36 and q.correct_answer = 1;

-- No.37
update public.questions q set
  question_en = 'Under the Labor Standards Act, which of the following is INCORRECT as a matter that an employer who regularly employs 10 or more workers must always state in the rules of employment?',
  options_en = '["Matters concerning the starting and finishing times of work", "Matters concerning break time", "Matters concerning the method of payment of wages (excluding extraordinary wages, etc.)", "Matters concerning the term of the labor contract"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Wrong: the term of the labor contract must be stated clearly in writing when the contract is made (労働条件の明示, Labor Standards Act, Art. 15); it is not a mandatory item of the rules of employment.
(1) Correct: starting and finishing times are a mandatory item (絶対的必要記載事項, Art. 89, item 1).
(2) Correct: breaks, days off and leave are also in Art. 89, item 1.
(3) Correct: how wages are decided, calculated and paid, the closing and payment dates, and pay raises are mandatory (Art. 89, item 2). Matters concerning resignation (including grounds for dismissal) are also mandatory.
Vocabulary:
• 就業規則 (しゅうぎょうきそく): Rules of employment
• 始業及び終業の時刻 (しぎょうおよびしゅうぎょうのじこく): Starting and finishing times of work
• 休憩時間 (きゅうけいじかん): Break time
• 賃金 (ちんぎん): Wages
• 労働契約 (ろうどうけいやく): Labor contract'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 37 and q.correct_answer = 3;

-- No.38
update public.questions q set
  question_en = 'Under the Labor Standards Act, which of the following statements about the employment of minors is INCORRECT?',
  options_en = '["In principle, an employer must not employ a child until the first March 31 after the day the child reaches 15 years of age has ended.", "An employer must not employ a person under 18 years of age between 9 p.m. and 6 a.m.", "For persons under 18 years of age, an employer must keep a family register certificate proving their age at the workplace.", "An employer must not have a person under 18 years of age work underground."]'::jsonb,
  explanation_en = '(2) is the INCORRECT statement.
(2) Wrong: night work (深夜業) by persons under 18 is prohibited from 10 p.m. (午後10時) to 5 a.m. (午前5時) (Labor Standards Act, Art. 61), not from 9 p.m. to 6 a.m.
(1) Correct: minimum working age: a child must not be employed until the end of the first March 31 after turning 15, i.e. until finishing junior high school (Art. 56).
(3) Correct: a family register certificate (戸籍証明書) proving the age of workers under 18 must be kept at the workplace (Art. 57).
(4) Correct: persons under 18 must not work underground (坑内労働) (Art. 63).
Vocabulary:
• 年少者 (ねんしょうしゃ): Minor (under 18)
• 児童 (じどう): Child
• 深夜業 (しんやぎょう): Night work (22:00 to 5:00)
• 戸籍証明書 (こせきしょうめいしょ): Family register certificate
• 坑内 (こうない): Inside a pit or tunnel (underground)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 38 and q.correct_answer = 1;

-- No.39
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which of the following is INCORRECT as work that an employer may have done only under an operations chief who has completed a skill training course?',
  options_en = '["Excavation of natural ground with an excavation face 5 m or more in height", "Erection or modification of a concrete bridge superstructure 5 m or more in height", "Installation or removal of struts or wales of earth retaining supports", "Assembly or dismantling of formwork shoring"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Wrong: a 地山の掘削作業主任者 must be assigned when the excavation face is 2 m or more in height (Enforcement Order of the Industrial Safety and Health Act, Art. 6), not 5 m.
(2) Correct: a コンクリート橋架設等作業主任者 is required for concrete bridges 5 m or more in height or with a span of 30 m or more.
(3) Correct: a 土止め支保工作業主任者 is required for installing or removing struts and wales.
(4) Correct: a 型枠支保工の組立て等作業主任者 is required for assembling or dismantling formwork shoring.
Remember the thresholds: "2 m" (excavation, etc.) and "5 m" (scaffolds, steel structures, concrete bridges, etc.).
Vocabulary:
• 作業主任者 (さぎょうしゅにんしゃ): Operations chief
• 技能講習 (ぎのうこうしゅう): Skill training course
• 地山の掘削 (じやまのくっさく): Excavation of natural ground
• 土止め支保工 (どどめしほこう): Earth retaining support
• 型枠支保工 (かたわくしほこう): Formwork shoring'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 39 and q.correct_answer = 0;

-- No.40
update public.questions q set
  question_en = 'Under the Construction Business Act, which of the following statements about construction business licenses, contracts for construction work and securing construction technology is INCORRECT?',
  options_en = '["Except for those who undertake only minor construction work, everyone who intends to operate a construction business must obtain a license from the Minister of Land, Infrastructure, Transport and Tourism.", "When concluding a construction contract, a construction business operator must prepare an estimate showing the breakdown of material costs, labor costs, etc. for each type of work.", "A specified construction business operator that receives an order directly from the client must assign a supervising engineer when the subcontract amount is equal to or more than the amount set by Cabinet Order.", "Persons engaged in construction work must follow the guidance given by the chief engineer or supervising engineer as part of their duties."]'::jsonb,
  explanation_en = '(1) is the INCORRECT statement.
(1) Wrong: under Art. 3 of the Construction Business Act, a business with offices in two or more prefectures obtains its license from the Minister (国土交通大臣); a business with offices in only one prefecture obtains it from the Prefectural Governor (都道府県知事). It is not true that everyone applies to the Minister.
(2) Correct: Art. 20: the estimate should show the breakdown of materials, labor, etc. for each type of work.
(3) Correct: Art. 26: a specified operator contracted directly by the client must assign a 監理技術者 when total subcontracts reach the amount set by Cabinet Order (below it, a 主任技術者).
(4) Correct: Art. 26-4: persons engaged in the work must follow the guidance of the 主任技術者/監理技術者.
Vocabulary:
• 建設業許可 (けんせつぎょうきょか): Construction business license
• 軽微な建設工事 (けいびなけんせつこうじ): Minor construction work
• 国土交通大臣 (こくどこうつうだいじん): Minister of Land, Infrastructure, Transport and Tourism
• 見積り (みつもり): Estimate, quotation
• 監理技術者 (かんりぎじゅつしゃ): Supervising engineer'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 40 and q.correct_answer = 0;

-- No.41
update public.questions q set
  question_en = 'Under the Construction Business Act, which of the following statements about the duties of the chief engineer and supervising engineer at a construction site is CORRECT?',
  options_en = '["They must prepare the subcontract documents for the construction work.", "They must carry out schedule control of the construction work.", "They must prepare the estimate of subcontract prices for the construction work.", "They must pay the price of the construction work."]'::jsonb,
  explanation_en = '(2) is the CORRECT statement.
(2) Correct: under Art. 26-4 of the Construction Business Act, the duties of the 主任技術者 and 監理技術者 are preparing the construction plan (施工計画の作成), schedule control (工程管理), quality control (品質管理), other technical management and technical guidance of the workers.
(1) Wrong: preparing subcontract documents is a contracting task of the company, not a technical duty.
(3) Wrong: estimating subcontract prices is a business/contract task, not a duty of the chief engineer.
(4) Wrong: paying for the work is the company''s job (finance department), not a duty of the chief engineer.
Vocabulary:
• 主任技術者 (しゅにんぎじゅつしゃ): Chief engineer
• 職務 (しょくむ): Duties
• 工程管理 (こうていかんり): Schedule control
• 下請契約 (したうけけいやく): Subcontract
• 品質管理 (ひんしつかんり): Quality control'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 41 and q.correct_answer = 1;

-- No.42
update public.questions q set
  question_en = 'Under the River Act, which of the following statements about rivers is CORRECT?',
  options_en = '["Rivers under the River Act do not include river management facilities such as dams, weirs, sluice gates, levees, revetments and groundsills.", "In principle, class B rivers are managed by the mayor of the municipality where the river is located.", "A river area includes the area between the levees and the river conservation area on the protected land side.", "A river conservation area is a certain area designated by the river administrator to conserve river management facilities."]'::jsonb,
  explanation_en = '(4) is the CORRECT statement.
(4) Correct: under Art. 54 of the River Act, a 河川保全区域 is an area next to the river area (normally within 50 m) designated by the river administrator to conserve the banks or river management facilities.
(1) Wrong: under Art. 3, "rivers" in this Act INCLUDE river management facilities such as dams, weirs, sluice gates, levees, revetments and groundsills.
(2) Wrong: class B rivers (二級河川) are managed by the Prefectural Governor (都道府県知事) (Art. 10). Class A rivers are managed by the Minister; municipal mayors manage rivers to which the Act applies mutatis mutandis (準用河川).
(3) Wrong: the 河川区域 consists of the channel, the land between the levees and the land of river management facilities; the 河川保全区域 lies OUTSIDE it.
Vocabulary:
• 河川管理施設 (かせんかんりしせつ): River management facility
• 二級河川 (にきゅうかせん): Class B river
• 河川区域 (かせんくいき): River area
• 河川保全区域 (かせんほぜんくいき): River conservation area
• 堤内地 (ていないち): Protected inland side of a levee'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 42 and q.correct_answer = 3;

-- No.43
update public.questions q set
  question_en = 'Under the Building Standards Act, which combination of numbers correctly fills blanks イ and ロ in the following text about building sites and roads?
・In principle, a road in a city planning area means one with a width of [イ] m or more, and a building site must in principle abut on a road for [ロ] m or more.',
  options_en = '["イ: 3　ロ: 2", "イ: 3　ロ: 4", "イ: 4　ロ: 2", "イ: 4　ロ: 4"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(イ) = 4 m: under Art. 42 of the Building Standards Act, a "road" is 4 m or more wide (6 m in areas designated by the authorities). Existing roads narrower than 4 m may be treated as roads under Art. 42, paragraph 2 ("paragraph 2 roads", with setback).
(ロ) = 2 m: under Art. 43 (obligation to abut on a road, 接道義務), a building site must abut on a road for 2 m or more.
→ (1), (2) and (4) each contain at least one wrong number.
Vocabulary:
• 敷地 (しきち): Site
• 都市計画区域 (としけいかくくいき): City planning area
• 幅員 (ふくいん): Width (of a road)
• 接道義務 (せつどうぎむ): Obligation to abut on a road
• 建築物 (けんちくぶつ): Building'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 43 and q.correct_answer = 2;

-- No.44
update public.questions q set
  question_en = 'Under the Vehicle Restriction Ordinance, which of the following statements about the maximum limits for vehicles is CORRECT?
Exclude vehicles traveling on roads designated by the road administrator as causing no problem for preserving the road structure and preventing traffic danger.',
  options_en = '["The width of a vehicle is 3.8 m.", "The wheel load of a vehicle is 5 t.", "The gross weight of a vehicle is 30 t.", "The length of a vehicle is 15 m."]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Correct: under Art. 3 of the Ordinance, the maximum wheel load (輪荷重) is 5 t.
(1) Wrong: the maximum width is 2.5 m. 3.8 m is the maximum height (4.1 m on designated roads).
(3) Wrong: the maximum gross weight is 20 t (up to 25 t on expressways and designated roads), not 30 t.
(4) Wrong: the maximum length is 12 m.
Other values: axle load (軸重) 10 t, minimum turning radius 12 m.
Vocabulary:
• 車両制限令 (しゃりょうせいげんれい): Vehicle Restriction Ordinance
• 最高限度 (さいこうげんど): Maximum limit
• 輪荷重 (りんかじゅう): Wheel load
• 総重量 (そうじゅうりょう): Gross weight
• 道路管理者 (どうろかんりしゃ): Road administrator'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 44 and q.correct_answer = 1;

-- No.45
update public.questions q set
  question_en = 'Under the Noise Regulation Act, which of the following is NOT an item that a person who intends to carry out specified construction work in a designated area must submit to the municipal mayor before starting work?',
  options_en = '["Construction system chart of the specified construction work", "Method of preventing noise from the specified construction work", "Work schedule of the specified construction work", "Sketch map of the vicinity of the place of the specified construction work"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Not an item: the 施工体系図 (chart of the contractors) is a document under the Construction Business Act (建設業法) that must be posted at the site; it is not part of the notification under the Noise Regulation Act.
(2) Required: the method of preventing noise is an item of the notification under Art. 14 of the Noise Regulation Act.
(3) Required: the work schedule (showing the period of the specified work) is attached to the notification.
(4) Required: a sketch map of the vicinity is attached to the notification.
The notification also states the name and address of the person, the type of work, the type of specified construction work, the place and period, working hours, etc. Deadline: at least 7 days before the start.
Vocabulary:
• 特定建設作業 (とくていけんせつさぎょう): Specified construction work
• 指定地域 (していちいき): Designated area
• 届け出 (とどけで): Notification
• 施工体系図 (せこうたいけいず): Construction system chart
• 見取図 (みとりず): Sketch map'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 45 and q.correct_answer = 0;

-- No.46
update public.questions q set
  question_en = 'Under the Noise Regulation Act, which work is NOT subject to the rules on specified construction work, regardless of the specifications of the machine?
Exclude work that finishes on the day it starts.',
  options_en = '["Work using a backhoe", "Work using a bulldozer", "Work using a rock drill", "Work using a press-in pile driver/extractor"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Not subject: under the Enforcement Order of the Noise Regulation Act, work using pile drivers (except hand rammers もんけん), pile extractors or pile driver/extractors is specified work, BUT press-in types (圧入式) are excluded because they are quiet → they are never subject, whatever their specifications.
(1) Subject: backhoes with a rated output of 80 kW or more (except low-noise types designated by the Minister of the Environment).
(2) Subject: bulldozers with a rated output of 40 kW or more (except low-noise types).
(3) Subject: work using a rock drill (さく岩機) (for moving work, when the maximum distance between two points in one day is 50 m or less).
"Regardless of the specifications" means never subject in any case → only (4).
Vocabulary:
• 騒音規制法 (そうおんきせいほう): Noise Regulation Act
• 規格 (きかく): Standard, specification
• さく岩機 (さくがんき): Rock drill
• 圧入式杭打杭抜機 (あつにゅうしきくいうちくいぬきき): Press-in pile driver/extractor
• 対象 (たいしょう): Subject, target'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 46 and q.correct_answer = 3;

-- No.47
update public.questions q set
  question_en = 'Under the Act on Port Regulations, which of the following statements about vessels'' passages and navigation methods is INCORRECT?',
  options_en = '["Vessels must not navigate side by side in a passage.", "When a vessel in a port navigates with the end of a breakwater, wharf or other structure, or an anchored vessel, on its starboard side, it must keep as close to it as possible.", "When a vessel meets another vessel in a passage, it must navigate on the left side.", "A vessel entering a passage from outside or leaving a passage must keep out of the way of other vessels navigating in the passage."]'::jsonb,
  explanation_en = '(3) is the INCORRECT statement.
(3) Wrong: under the 港則法, when meeting another vessel in a passage, a vessel must keep to the RIGHT side (右側航行), not the left.
(1) Correct: navigating side by side in a passage is prohibited (並列航行の禁止).
(2) Correct: with a breakwater end, wharf or anchored vessel on the starboard side, pass close to it (右小回り); with it on the port side, keep well away (左大回り).
(4) Correct: a vessel entering or leaving a passage must give way to vessels navigating in it (航路航行船優先).
Vocabulary:
• 港則法 (こうそくほう): Act on Port Regulations
• 航路 (こうろ): Fairway, passage
• 並列 (へいれつ): Side by side, abreast
• 右げん (うげん): Starboard side
• 行き会う (いきあう): To meet (from opposite directions)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 47 and q.correct_answer = 2;

-- No.48
update public.questions q set
  question_en = 'To find the elevation of new point B, a total station (TS) at known point A was used to measure the vertical angle and distance to the center of a reflector set up at new point B, giving the results in the table below. Which elevation of new point B is correct?
The elevation of known point A is 40.00 m, there is no eccentricity at A or B, and the combined correction for curvature and refraction is ignored. Note that $\sin 30^\circ = 0.5$.',
  options_en = '["187.20 m", "189.80 m", "190.20 m", "192.80 m"]'::jsonb,
  explanation_en = 'Correct answer: (3).
Formula: $H_B = H_A + i_A + L_A \sin\alpha_A - f_B$
$= 40.00 + 1.50 + 300.00 \times 0.5 - 1.30 = 190.20$ m.
(1) Wrong: 187.20 m subtracts both the instrument height and the reflector height (40.00 − 1.50 + 150.00 − 1.30).
(2) Wrong: 189.80 m reverses the signs, subtracting $i_A$ and adding $f_B$ (40.00 − 1.50 + 150.00 + 1.30).
(3) Correct: 40.00 + 1.50 + 150.00 − 1.30 = 190.20 m.
(4) Wrong: 192.80 m adds both $i_A$ and $f_B$ (40.00 + 1.50 + 150.00 + 1.30).
Remember: the measured height difference $L \sin\alpha$ runs from the instrument center ($i_A$ above A) to the reflector center ($f_B$ above B), so add the instrument height and subtract the reflector height.
Vocabulary:
• 標高 (ひょうこう): Elevation
• 既知点 (きちてん): Known point
• 高低角 (こうていかく): Vertical angle
• 斜距離 (しゃきょり): Slope distance
• 器械高 (きかいだか): Instrument height
• 測標高 (そくひょうだか): Reflector (target) height'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 48 and q.correct_answer = 2;

-- No.49
update public.questions q set
  question_en = 'Which of the following is NOT one of the design documents that the client presents in public works?',
  options_en = '["Site explanation document", "Written answers to questions on the site explanation", "Construction plan document", "Special specifications"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Not a design document: the construction plan document (施工計画書) is prepared by the CONTRACTOR and submitted to the client''s supervisor; it is not presented by the client.
(1) Design document (設計図書): the site explanation document is issued by the client.
(2) Design document (設計図書): written answers to questions on the site explanation.
(4) Design document (設計図書): special specifications.
Under the Standard Terms and Conditions for Public Works Contracts (公共工事標準請負契約約款), the 設計図書 are: drawings (図面), specifications (仕様書: 共通仕様書 + 特記仕様書), the site explanation document (現場説明書) and written answers to questions (質問回答書).
Vocabulary:
• 設計図書 (せっけいとしょ): Design documents
• 発注者 (はっちゅうしゃ): Client, ordering party
• 現場説明書 (げんばせつめいしょ): Site explanation document
• 質問回答書 (しつもんかいとうしょ): Written answers to questions
• 特記仕様書 (とっきしようしょ): Special specifications'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 49 and q.correct_answer = 2;

-- No.50
update public.questions q set
  question_en = 'The figure below shows the general structure of a steel road bridge. Which combination of names for members イ to ニ is appropriate?',
  options_en = '["イ: cross frame　ロ: lower flange　ハ: stiffener　ニ: cross beam", "イ: stiffener　ロ: bearing　ハ: main girder　ニ: upper chord", "イ: cross frame　ロ: bearing　ハ: main girder　ニ: upper chord", "イ: cross beam　ロ: lower flange　ハ: cross frame　ニ: main girder"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(イ) = 対傾構 (cross frame): X- or V-shaped diagonal members between the main girders that keep the cross section from distorting.
(ロ) = 支承 (bearing): placed on top of the pier or abutment; it transmits loads from the superstructure and allows movement and rotation.
(ハ) = 主桁 (main girder): the steel girder along the bridge that supports the deck and is the main load-carrying member.
(ニ) = 上弦材 (upper chord): the upper horizontal member of the cross frame (対傾構).
(1) Wrong: (ロ) is not the lower flange, (ハ) is not a stiffener and (ニ) is not a cross beam.
(2) Wrong: (イ) is the 対傾構, not a stiffener (補剛材, a vertical plate welded to the girder web).
(3) Correct: all four are right.
(4) Wrong: (イ) is not a cross beam, (ロ) is not the lower flange, and (ハ) is the main girder, not the 対傾構.
Other members in the figure: 床版 (deck slab), 壁高欄 (concrete barrier), 地覆 (curb), 橋脚 (pier), ガセット (gusset plate).
Vocabulary:
• 鋼道路橋 (こうどうろきょう): Steel road bridge
• 対傾構 (たいけいこう): Cross frame, sway bracing
• 支承 (ししょう): Bearing (bridge support)
• 主桁 (しゅげた): Main girder
• 上弦材 (じょうげんざい): Upper chord
• 補剛材 (ほごうざい): Stiffener'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 50 and q.correct_answer = 2;

-- No.51
update public.questions q set
  question_en = 'Which of the following statements about the characteristics of construction machines is NOT appropriate?',
  options_en = '["A rough terrain crane is driven and operated from the same cab; it has large tires and all-wheel drive, so it can travel on rough ground and maneuvers well in narrow places.", "A trailer is an on-road hauling machine used to carry heavy loads such as steel, piles and construction machines; there are semi-trailers and full trailers.", "An asphalt finisher is used for spreading hot asphalt mixture, etc. in road paving.", "A tunnel boring machine continuously cuts or crushes rock with a rotating cutter, breaking down the full tunnel section in divided parts."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: a TBM excavates the ENTIRE tunnel section at once with its rotating cutter head (全断面掘削); it does not divide the section. Excavating part by part is typical of partial-face machines (自由断面掘削機, roadheaders) or bench excavation.
(1) Correct: a ラフテレーンクレーン has one cab for driving and crane work, large tires, four-wheel drive and four-wheel steering → it can travel on poor ground and turns well in narrow places.
(2) Correct: a トレーラー carries heavy loads; there are semi-trailers (part of the load rests on the tractor) and full trailers.
(3) Correct: an アスファルトフィニッシャ receives the mixture from dump trucks, spreads it, pre-compacts it and levels it with a screed.
Vocabulary:
• 建設機械 (けんせつきかい): Construction machinery
• 全輪駆動 (ぜんりんくどう): All-wheel drive
• 敷均し (しきならし): Spreading
• 切削 (せっさく): Milling, cutting
• 全断面 (ぜんだんめん): Full face, full section'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 51 and q.correct_answer = 3;

-- No.52
update public.questions q set
  question_en = 'Which of the following statements about points to note in preparing a construction plan is NOT appropriate?',
  options_en = '["The construction plan must secure the quality required by the client and give top priority to safety.", "The schedule presented by the client is the best one, and it is important to make the construction plan on that schedule.", "It is important to refer to similar past works and also to try new methods and improvements.", "Do not make only one plan; consider alternatives, compare them and try to adopt the best one."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: the client''s schedule is not necessarily the best. The contractor should study the most economical schedule within the contract period (including possible shortening) based on its own ability and technology.
(1) Correct: the construction plan must meet the required quality and give priority to safety.
(3) Correct: refer to experience from similar works and also apply new technology and improvements.
(4) Correct: prepare several alternatives (代替案), compare them and choose the best.
Vocabulary:
• 施工計画 (せこうけいかく): Construction plan
• 要求品質 (ようきゅうひんしつ): Required quality
• 工程 (こうてい): Progress, schedule
• 代替案 (だいたいあん): Alternative plan
• 比較検討 (ひかくけんとう): Comparative study'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 52 and q.correct_answer = 1;

-- No.53
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which of the following statements about the measures an employer must take for work platforms on scaffolds 2 m or more in height (excluding suspended scaffolds) is INCORRECT?',
  options_en = '["In principle, mid-rails installed at open edges of the work platform must be 35 cm to 50 cm in height.", "The width of the work platform is 40 cm or more.", "The gap between floor boards is 5 cm or less.", "In principle, handrails installed at open edges of the work platform must be 85 cm or more in height."]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Wrong: the gap between floor boards must be 3 cm or less (床材間の隙間は3 cm以下), not 5 cm.
(1) Correct: the mid-rail (中さん) is 35–50 cm high.
(2) Correct: the work platform is at least 40 cm wide.
(4) Correct: the handrail (手すり) is at least 85 cm high.
Also: the gap between the floor boards and uprights is less than 12 cm; toe boards (幅木) are at least 10 cm high where objects may fall.
Vocabulary:
• 足場 (あしば): Scaffold
• 作業床 (さぎょうゆか): Work platform
• 中さん (なかさん): Mid-rail
• 手すり (てすり): Handrail
• 隙間 (すきま): Gap'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 53 and q.correct_answer = 2;

-- No.54
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which of the following statements about what an employer must do to prevent dangers in demolishing concrete structures 5 m or more in height is INCORRECT?',
  options_en = '["When danger is expected because of bad weather such as strong wind, heavy rain or heavy snow, the work plan must be reconfirmed and the work done under the direction of the operations chief.", "The work plan must show the work method and sequence, the type and capacity of the machines to be used, etc.", "When raising or lowering equipment, tools, etc., workers are made to use suspension ropes, hanging bags, etc.", "Persons other than those involved in the work are prohibited from entering the area where demolition is carried out."]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Wrong: when bad weather (strong wind, heavy rain, heavy snow, etc.) is expected to cause danger, the work must be STOPPED (作業を中止); it may not continue even under the direction of the operations chief.
(2) Correct: the work plan must show the method, sequence, type and capacity of machines and measures to prevent danger.
(3) Correct: tools must be raised and lowered with suspension ropes or bags, never thrown.
(4) Correct: unrelated persons must not enter the demolition area.
Also: demolishing concrete structures 5 m or more in height requires an operations chief (コンクリート造の工作物の解体等作業主任者).
Vocabulary:
• 解体 (かいたい): Demolition
• 悪天候 (あくてんこう): Bad weather
• 作業主任者 (さぎょうしゅにんしゃ): Operations chief
• つり綱 (つりづな): Suspension rope
• 立入禁止 (たちいりきんし): No entry'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 54 and q.correct_answer = 0;

-- No.55
update public.questions q set
  question_en = 'Which combination of "Work type / quality characteristic" and "Test method" in construction quality control is appropriate?
[Work type / quality characteristic] [Test method]',
  options_en = '["Asphalt paving / stability … Plate loading test", "Asphalt paving / pavement density … CBR test", "Earthwork / degree of compaction of embankment … Sieve analysis test", "Earthwork / optimum water content … Soil compaction test using a rammer"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Correct: the compaction test (突固めによる土の締固め試験) gives the compaction curve → the optimum water content $w_{opt}$ and maximum dry density.
(1) Wrong: the stability (安定度) of asphalt mixture is found by the Marshall test (マーシャル安定度試験). The plate loading test (平板載荷試験) gives the coefficient of subgrade reaction K.
(2) Wrong: pavement density is measured on core samples (切取りコア). The CBR test evaluates the bearing capacity of the subgrade.
(3) Wrong: the degree of compaction is found by the sand replacement method (砂置換法) or a nuclear gauge (RI計器). Sieve analysis (ふるい分け試験) gives the grain size distribution.
Vocabulary:
• 品質特性 (ひんしつとくせい): Quality characteristic
• 安定度 (あんていど): Stability
• 平板載荷試験 (へいばんさいかしけん): Plate loading test
• 最適含水比 (さいてきがんすいひ): Optimum water content
• 突固め (つきかため): Tamping (rammer compaction)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 55 and q.correct_answer = 3;

-- No.56
update public.questions q set
  question_en = 'Which of the following statements about the quality control of ready-mixed concrete (JIS A 5308) is NOT appropriate?',
  options_en = '["The acceptance inspection of ready-mixed concrete is carried out at the time of unloading.", "When ready-mixed concrete is purchased, the type of concrete, type of cement, etc. are specified.", "The result of one compressive strength test is 85% or more of the nominal strength specified by the purchaser.", "There are three quality control items: compressive strength, slump or slump flow, and air content."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: under JIS A 5308 there are 4 quality items: strength (強度), slump or slump flow (スランプ／スランプフロー), air content (空気量) and chloride content (塩化物含有量). The statement omits the chloride content.
(1) Correct: the acceptance inspection is done at the unloading point (荷卸し地点).
(2) Correct: the purchaser specifies the type of concrete, nominal strength, slump, maximum aggregate size, type of cement, etc.
(3) Correct: each test ≥ 85% of the nominal strength; the average of 3 tests ≥ the nominal strength.
Vocabulary:
• レディーミクストコンクリート: Ready-mixed concrete
• 受入れ検査 (うけいれけんさ): Acceptance inspection
• 荷卸し (におろし): Unloading
• 呼び強度 (よびきょうど): Nominal strength
• 塩化物含有量 (えんかぶつがんゆうりょう): Chloride content'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 56 and q.correct_answer = 3;

-- No.57
update public.questions q set
  question_en = 'Which of the following statements about environmental conservation measures around construction sites is NOT appropriate?',
  options_en = '["While waiting for work, the engines of construction machines, etc. are kept idling.", "To prevent soil from scattering during hauling, prevent overloading and always cover the load bed with a sheet.", "During construction, consider effects on the neighboring environment, such as wells drying up and the protection of wildlife.", "The presence of houses, facilities, etc. around the site and their distance from noise or vibration sources are surveyed in advance."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: while waiting for work, engines must be STOPPED (アイドリングストップ) to reduce noise and exhaust gas and save fuel; leaving them idling goes against environmental conservation.
(2) Correct: preventing overloading and covering the load with a sheet are the basic measures against spillage and dust on haul roads.
(3) Correct: construction (especially excavation and groundwater lowering) may dry up wells and affect ecosystems → consider this in advance.
(4) Correct: a prior survey of nearby houses and their distance from noise/vibration sources helps in planning measures and serves as evidence in case of complaints.
Vocabulary:
• 環境保全対策 (かんきょうほぜんたいさく): Environmental conservation measures
• 作業待ち (さぎょうまち): Waiting for work
• 過積載 (かせきさい): Overloading
• 井戸枯れ (いどがれ): Well drying up
• 騒音 (そうおん): Noise'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 57 and q.correct_answer = 0;

-- No.58
update public.questions q set
  question_en = 'Which of the following is NOT a specified construction material under the Act on Recycling of Construction-Related Materials (Construction Recycling Act)?',
  options_en = '["Asphalt concrete", "Concrete", "Soil generated by construction", "Wood"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Not included: soil generated by construction (建設発生土) is a reusable resource under the Act on the Promotion of Effective Utilization of Resources, not a "specified construction material" under the Construction Recycling Act (nor is it waste).
(1) Included: asphalt concrete (アスファルト・コンクリート).
(2) Included: concrete; construction materials made of concrete and iron (コンクリート及び鉄から成る建設資材) are also included.
(4) Included: wood (木材).
→ The 4 specified construction materials: concrete, concrete + iron, wood, asphalt concrete.
Vocabulary:
• 建設リサイクル法 (けんせつリサイクルほう): Construction Recycling Act
• 特定建設資材 (とくていけんせつしざい): Specified construction materials
• 再資源化 (さいしげんか): Recycling
• 建設発生土 (けんせつはっせいど): Soil generated by construction
• 木材 (もくざい): Wood, timber'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 58 and q.correct_answer = 2;

-- No.59
update public.questions q set
  question_en = 'Which combination of words correctly fills blanks イ to ニ in the following text about the cone index needed for construction machines to travel?
・The cone index for a dump truck is [イ] than that for an ordinary bulldozer (15 t class).
・The cone index for [ロ] is smaller than that for a scrape dozer.
・The cone index for an extra-swamp bulldozer is [ハ] than that for a motor scraper (small).
・The cone index for [ニ] is larger than that for an ordinary bulldozer (21 t class).',
  options_en = '["イ: larger　ロ: an extra-swamp bulldozer　ハ: smaller　ニ: a dump truck", "イ: larger　ロ: a motor scraper (small)　ハ: larger　ニ: a dump truck", "イ: smaller　ロ: a motor scraper (small)　ハ: smaller　ニ: a swamp bulldozer", "イ: smaller　ロ: an extra-swamp bulldozer　ハ: larger　ニ: a swamp bulldozer"]'::jsonb,
  explanation_en = 'Correct answer: (1).
Required cone index $q_c$ (kN/m², for reference): extra-swamp bulldozer ≥ 200, swamp bulldozer ≥ 300, ordinary bulldozer 15 t ≥ 500, scrape dozer ≥ 600, ordinary bulldozer 21 t ≥ 700, motor scraper (small) ≥ 1000, dump truck ≥ 1200. The lower the ground contact pressure of a machine, the smaller the cone index it needs.
(1) Correct: (イ) dump truck 1200 > 15 t bulldozer 500 → larger; (ロ) extra-swamp bulldozer 200 < scrape dozer 600; (ハ) extra-swamp 200 < motor scraper 1000 → smaller; (ニ) dump truck 1200 > 21 t bulldozer 700.
(2) Wrong: the motor scraper (1000) is not smaller than the scrape dozer (600); the extra-swamp bulldozer is not larger than the motor scraper.
(3) Wrong: a dump truck needs a larger (not smaller) cone index than a 15 t bulldozer; a swamp bulldozer (300) is smaller than a 21 t bulldozer.
(4) Wrong: (イ) should be "larger", (ハ) should be "smaller", and in (ニ) a swamp bulldozer is smaller than a 21 t bulldozer.
Vocabulary:
• コーン指数 (コーンしすう): Cone index
• 走行 (そうこう): Traveling
• 普通ブルドーザ (ふつうブルドーザ): Ordinary bulldozer
• 超湿地ブルドーザ (ちょうしっちブルドーザ): Extra-swamp bulldozer
• 自走式スクレーパ (じそうしきスクレーパ): Motor scraper'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 59 and q.correct_answer = 0;

-- No.60
update public.questions q set
  question_en = 'Which combination of words correctly fills blanks イ to ニ in the following text about the construction system ledger and construction system chart in public works?
・In principle, [イ] of the construction system ledger must be submitted to the client.
・The construction system ledger must be prepared [ロ].
・The construction system chart can be called [ハ] of the construction system ledger and must always be prepared.
・[ニ] must be posted where it is easily seen by the persons involved in the work and the public.',
  options_en = '["イ: a copy　ロ: regardless of the subcontract amount　ハ: a summary version　ニ: the construction system chart", "イ: the original　ロ: when the subcontract amount is a certain amount or more　ハ: a detailed version　ニ: the construction system ledger", "イ: the original　ロ: regardless of the subcontract amount　ハ: a detailed version　ニ: the construction system chart", "イ: a copy　ロ: when the subcontract amount is a certain amount or more　ハ: a summary version　ニ: the construction system ledger"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Correct: (イ) in public works, the prime contractor must submit a COPY (写し) of the ledger to the client; (ロ) under the Act for Promoting Proper Tendering and Contracting for Public Works, when there are subcontracts the ledger must be prepared REGARDLESS of the amount; (ハ) the chart is a SUMMARY (要約版) of the ledger showing the contractors as a tree; (ニ) the CHART must be posted where the persons involved and the public can easily see it.
(2) Wrong: a copy is submitted, not the original; public works have no amount threshold; the chart is a summary; and what must be posted is the chart, not the ledger.
(3) Wrong: (イ) should be a copy and (ハ) a summary.
(4) Wrong: (ロ) in public works the ledger is prepared regardless of the amount; (ニ) the chart must be posted.
Vocabulary:
• 施工体制台帳 (せこうたいせいだいちょう): Construction system ledger
• 施工体系図 (せこうたいけいず): Construction system chart
• 発注者 (はっちゅうしゃ): Client, ordering party
• 下請金額 (したうけきんがく): Subcontract amount
• 要約版 (ようやくばん): Summary version'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 60 and q.correct_answer = 0;

-- No.61
update public.questions q set
  question_en = 'Which combination lists ALL and ONLY the appropriate statements among ① to ④ about the schedule control curve (banana curve)?
① In a schedule control curve, the vertical axis is the progress ratio and the horizontal axis is the elapsed time ratio.
② The cumulative progress curve is generally S-shaped.
③ If the actual progress curve is below the upper limit and at or above the lower limit, it is within the allowable range.
④ When the actual progress curve falls below the lower limit, the work is progressing too fast.',
  options_en = '["①②", "②④", "①②③", "②③④"]'::jsonb,
  explanation_en = 'Correct answer: (3).
① Correct: the vertical axis is the progress ratio (出来高比率, %) and the horizontal axis is the elapsed time ratio (時間経過比率, %).
② Correct: work is slow at the beginning and end and fast in the middle → the cumulative curve is S-shaped.
③ Correct: an actual curve between the upper and lower limits (inside the banana) is within the allowable range.
④ Wrong: BELOW the lower limit means the work is DELAYED (遅れ) → it must be sped up; above the upper limit means it is too fast (possibly wasteful and uneconomical).
→ Appropriate statements: ①②③ → answer (3).
Vocabulary:
• 工程管理曲線 (こうていかんりきょくせん): Schedule control curve
• 出来高 (できだか): Work completed (output)
• 上方限界 (じょうほうげんかい): Upper limit
• 下方限界 (かほうげんかい): Lower limit
• 許容範囲 (きょようはんい): Allowable range'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 61 and q.correct_answer = 2;

-- No.62
update public.questions q set
  question_en = 'Which combination of words correctly fills blanks イ to ニ in the following text about the network diagram below? In the figure, A to H between events are activities and the numbers are durations in days.
・[イ] and [ロ] are activities on the critical path.
・The earliest start time of activity F is [ハ].
・The total duration of this schedule is [ニ].',
  options_en = '["イ: activity C　ロ: activity F　ハ: 10 days　ニ: 21 days", "イ: activity C　ロ: activity F　ハ: 8 days　ニ: 21 days", "イ: activity D　ロ: activity G　ハ: 10 days　ニ: 20 days", "イ: activity D　ロ: activity G　ハ: 8 days　ニ: 20 days"]'::jsonb,
  explanation_en = 'Correct answer: (1).
Earliest time of each event: ①=3 (A); ③=3+5=8 (B); ④=max(①+C=3+7=10, ③+dummy 0=8)=10; ②=3+6=9 (D); ⑤=max(③+E=8+9=17, ④+F=10+8=18)=18; ⑥=max(⑤+H=18+3=21, ②+G=9+9=18)=21.
→ Critical path: A→C→F→H (3+7+8+3=21 days).
(1) Correct: C and F are on the critical path; F can start on day 10 at the earliest; the total duration is 21 days.
(2) Wrong: F cannot start on day 8 because it must wait for C to finish (day 10); day 8 is when B finishes.
(3) Wrong: D and G are not on the critical path (A→D→G is only 3+6+9=18 days, 3 days of float); the total duration is 21 days, not 20.
(4) Wrong: (イ), (ロ), (ハ) and (ニ) are all wrong.
Vocabulary:
• ネットワーク式工程表 (ネットワークしきこうていひょう): Network diagram
• クリティカルパス: Critical path
• 最早開始時刻 (さいそうかいしじこく): Earliest start time
• 作業日数 (さぎょうにっすう): Activity duration (days)
• 工期 (こうき): Construction period, duration'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 62 and q.correct_answer = 0;

-- No.63
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which combination of words correctly fills blanks イ to ニ in the following text about the safety management of formwork shoring?
・The employer must have the [イ] for formwork shoring assembly, etc. monitor the use of fall-arrest equipment, etc. and hard hats during work.
・When assembling formwork shoring, the employer must prepare [ロ] and assemble the shoring according to it.
・When concrete is placed, the employer must carry out [ニ] of the formwork shoring [ハ].',
  options_en = '["イ: watchman　ロ: specifications　ハ: before work that day　ニ: cleaning", "イ: watchman　ロ: an assembly drawing　ハ: by the previous day　ニ: inspection", "イ: operations chief　ロ: specifications　ハ: by the previous day　ニ: cleaning", "イ: operations chief　ロ: an assembly drawing　ハ: before work that day　ニ: inspection"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Correct: (イ) the OPERATIONS CHIEF (型枠支保工の組立て等作業主任者) must monitor the use of fall-arrest equipment and hard hats; (ロ) an ASSEMBLY DRAWING (組立図) must be prepared and followed; (ハ)(ニ) when placing concrete, the shoring must be INSPECTED (点検) BEFORE STARTING WORK THAT DAY (その日の作業開始前), and any abnormality repaired immediately.
(1) Wrong: the monitoring is done by the 作業主任者, not a "watchman"; the document is a 組立図; and what is required is inspection, not cleaning.
(2) Wrong: (イ) should be the 作業主任者; (ハ) the inspection is on the day of placing, before work, not "by the previous day".
(3) Wrong: (ロ) should be a 組立図, (ハ) before work that day, and (ニ) inspection.
Vocabulary:
• 型枠支保工 (かたわくしほこう): Formwork shoring
• 作業主任者 (さぎょうしゅにんしゃ): Operations chief
• 組立図 (くみたてず): Assembly drawing
• 打設 (だせつ): Placing (concrete)
• 点検 (てんけん): Inspection'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 63 and q.correct_answer = 3;

-- No.64
update public.questions q set
  question_en = 'Under the Safety Ordinance for Cranes, how many of statements ① to ④ about what an employer must do for work using a mobile crane are correct?
① Indications, etc. must be provided so that the operator and slinger can always know the center of gravity of the load suspended from the mobile crane.
② When working with a mobile crane that has outriggers, the outriggers must in principle be fully extended.
③ During work, entry to places where workers may come into contact with the upper rotating structure of the mobile crane must be prohibited.
④ The work method, the method of preventing the mobile crane from overturning, the assignment of workers and the chain of command must be decided and made known to the workers concerned before work starts.',
  options_en = '["One", "Two", "Three", "Four"]'::jsonb,
  explanation_en = 'Correct answer: (3).
Three statements are correct (②③④).
① Wrong: the ordinance requires indications so that the operator and slinger always know the RATED LOAD (定格荷重) of the crane (according to boom angle and length), not the "center of gravity of the load".
② Correct: outriggers must in principle be fully extended (最大限に張り出す) to prevent overturning.
③ Correct: entry to places where workers could be hit by the upper rotating structure (上部旋回体) must be prohibited.
④ Correct: the work method, measures against overturning, assignment of workers and chain of command must be decided and made known before work starts.
→ The number of correct statements is 3 → answer (3).
Vocabulary:
• 移動式クレーン (いどうしきクレーン): Mobile crane
• 玉掛け (たまがけ): Slinging
• 定格荷重 (ていかくかじゅう): Rated load
• 上部旋回体 (じょうぶせんかいたい): Upper rotating structure
• 転倒 (てんとう): Overturning'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 64 and q.correct_answer = 2;

-- No.65
update public.questions q set
  question_en = 'Which combination lists ALL and ONLY the appropriate statements among ① to ④ about the $\bar{x}$-R control chart used in quality control?
① The $\bar{x}$ control chart controls the process mean by the mean value of the data of each group.
② The R control chart controls process variation by the difference between the maximum and minimum data of each group.
③ The $\bar{x}$-R control chart combines the $\bar{x}$ control chart and the R control chart.
④ The control lines of the $\bar{x}$-R control chart are the banana curve and the upper and lower control limits.',
  options_en = '["①②", "③④", "①②③", "②③④"]'::jsonb,
  explanation_en = 'Correct answer: (3).
① Correct: the $\bar{x}$ chart follows changes in the process mean through the mean of each group (組).
② Correct: the R chart follows variation through the range $R = x_{max} - x_{min}$ of each group.
③ Correct: using the $\bar{x}$ chart and R chart together gives the $\bar{x}$-R chart.
④ Wrong: the control lines of the $\bar{x}$-R chart are the center line (CL) and the upper (UCL) and lower (LCL) control limits; the "banana curve" is a tool for SCHEDULE control, not quality control.
→ Appropriate statements: ①②③ → answer (3).
Vocabulary:
• 管理図 (かんりず): Control chart
• 工程平均 (こうていへいきん): Process mean
• ばらつき: Variation, scatter
• 併用 (へいよう): Combined use
• 管理限界 (かんりげんかい): Control limit'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 65 and q.correct_answer = 2;

-- No.66
update public.questions q set
  question_en = 'Which combination lists ALL and ONLY the appropriate statements among ① to ④ about quality control of embankment compaction?
① In embankment construction, it is important to spread the fill material horizontally and compact it evenly.
② The effect and characteristics of embankment compaction do not change with soil type, water content or construction method.
③ The method specification system specifies the type of compaction machine, number of passes, spreading thickness, etc.
④ Construction with ICT construction machines is expected to improve productivity, safety, quality, etc.',
  options_en = '["①②", "③④", "①②④", "①③④"]'::jsonb,
  explanation_en = 'Correct answer: (4).
① Correct: spreading in horizontal layers of even thickness and compacting evenly is the basic principle for a uniform embankment.
② Wrong: the effect of compaction CHANGES greatly with soil type, water content (densest near the optimum water content) and construction method (machine type, number of passes).
③ Correct: the method specification system (工法規定方式) specifies the compaction machine, number of passes, layer thickness, etc., unlike the quality specification system (degree of compaction, degree of saturation, etc.).
④ Correct: ICT machines (computer control, GNSS, etc.) improve productivity, safety and quality (e.g. counting roller passes with GNSS).
→ Appropriate statements: ①③④ → answer (4).
Vocabulary:
• 締固め (しめかため): Compaction
• 敷均し (しきならし): Spreading
• 含水比 (がんすいひ): Water content
• 工法規定方式 (こうほうきていほうしき): Method specification system
• 生産性 (せいさんせい): Productivity'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-2' and q.question_number = 66 and q.correct_answer = 3;

commit;

-- Báo cho API biết cột mới
notify pgrst, 'reload schema';

-- Kiểm tra: phải ra 66
select count(*) as da_dich from public.questions q join public.exams e on e.id = q.exam_id
where e.year_label = 'R8-2' and q.question_en is not null;
