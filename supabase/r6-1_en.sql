-- Bản dịch tiếng Anh đề R6-1 (No.1–66). Sinh bởi scripts/export_en_sql.py — sửa ở scripts/data/R6-1/en_*.json rồi xuất lại.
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
(2) Correct: the density of soil particles (土粒子の密度) is the mass of the particles only, $m_s$, divided by the volume of the particles only, $V_s$: $\rho_s = \frac{m_s}{V_s}$ (usually about 2.6–2.7 g/cm³).
(1) Wrong: $\frac{m}{V}$ is the wet density $\rho_t$ (湿潤密度) of the whole soil including particles, water and air (in the figure $m_a = 0$, so $m = m_w + m_s$).
(3) Wrong: $\frac{V_v}{V_s}$ is the void ratio $e$ (間隙比), which has no unit.
(4) Wrong: $\frac{V_w}{V_v}$ (× 100) is the degree of saturation $S_r$ (飽和度).
Also remember: water content $w = \frac{m_w}{m_s} \times 100$ (%), dry density $\rho_d = \frac{m_s}{V}$.
Vocabulary:
• 土粒子 (どりゅうし): Soil particle
• 密度 (みつど): Density
• 模式図 (もしきず): Schematic diagram
• 間隙比 (かんげきひ): Void ratio
• 飽和度 (ほうわど): Degree of saturation'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 1 and q.correct_answer = 1;

-- No.2
update public.questions q set
  question_en = 'Which combination of words appropriately fills blanks イ and ロ in the following text about the grain size accumulation curves shown below?
Compared with the soil of curve Ⓐ, the soil of curve Ⓑ has a [イ] proportion of silt and a [ロ] proportion of gravel.',
  options_en = '["イ: larger　ロ: larger", "イ: larger　ロ: smaller", "イ: smaller　ロ: larger", "イ: smaller　ロ: smaller"]'::jsonb,
  explanation_en = 'Correct answer: (1).
How to read it: the vertical axis is the percentage of mass passing (通過質量百分率) and the horizontal axis is the grain size (log scale). Size ranges: silt (シルト) 0.005–0.075 mm, sand 0.075–2 mm, gravel (礫) 2–75 mm.
(イ) Larger: at about 0.075–0.1 mm, about 8–10 % of Ⓑ has already passed (fines of 0.005 mm or more, mainly silt), while Ⓐ is almost 0 % → Ⓑ has more silt.
(ロ) Larger: at 2 mm, 100 % of Ⓐ has passed (no gravel) but only about 55 % of Ⓑ → about 45 % is gravel → Ⓑ has more gravel.
(2), (3), (4) Wrong: each has at least one "smaller", which contradicts the graph. Overall, Ⓑ is a well-graded soil (wide range of sizes, gentle curve) and Ⓐ is a poorly graded sand (uniform sizes, steep curve).
Vocabulary:
• 粒径加積曲線 (りゅうけいかせききょくせん): Grain size accumulation curve
• 通過質量百分率 (つうかしつりょうひゃくぶんりつ): Percentage passing by mass
• 粒径 (りゅうけい): Particle size
• 礫 (れき): Gravel
• 割合 (わりあい): Proportion, ratio'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 2 and q.correct_answer = 0;

-- No.3
update public.questions q set
  question_en = 'Which of the following statements about finding the bending moment produced when a concentrated load P acts on the simple beam shown below is NOT appropriate?
Ignore the self-weight of the beam.',
  options_en = '["The force equilibrium condition defined first is $\\Sigma M = 0$.", "The reactions at both supports are found from the concentrated load P by the ratio of the distance to each support to the span length.", "The maximum bending moment is found from the support reactions or the concentrated load P and the distance from point C to each support.", "The bending moment diagram of this beam is shown as an upper rectangle with supports A and B as its base."]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Wrong: for a simple beam with a concentrated load P at midspan C, the bending moment is 0 at supports A and B and increases linearly to its maximum at C → the diagram is a TRIANGLE (peak at C), not a rectangle.
(1) Correct: to find the reactions, first set the sum of moments about one support to 0 ($\Sigma M = 0$), together with $\Sigma V = 0$.
(2) Correct: $R_A = P \times \frac{b}{L}$, $R_B = P \times \frac{a}{L}$ (a, b are the distances from the load to supports A and B). Here the load is at midspan, so $R_A = R_B = \frac{P}{2}$.
(3) Correct: the maximum moment is at C: $M_{max} = R_A \times \frac{L}{2} = \frac{P}{2} \times \frac{L}{2} = \frac{PL}{4}$.
Vocabulary:
• 単純梁 (たんじゅんばり): Simple beam
• 集中荷重 (しゅうちゅうかじゅう): Concentrated load
• 曲げモーメント (まげモーメント): Bending moment
• 反力 (はんりょく): Reaction force
• 支点 (してん): Fulcrum, support'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 3 and q.correct_answer = 3;

-- No.4
update public.questions q set
  question_en = 'Which of the following statements about the centroid G of the inverted T-shaped cross section shown below is NOT appropriate?
The density and thickness of the figure are uniform.',
  options_en = '["The centroid G is the center of gravity of the figure.", "To find the centroid G, the figure is divided into suitable shapes for calculation.", "If the cross section is a rectangle, the intersection of its diagonals is the centroid.", "The centroid G is the intersection of the orthogonal axes for which the second moments of area about the x and y axes are both 0."]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Wrong: the centroid G is the intersection of the two orthogonal axes about which the FIRST moment of area (断面一次モーメント) is 0. The second moment of area (断面二次モーメント) is the sum of $y^2 \, dA$, so it is always positive and never 0.
(1) Correct: when density and thickness are uniform, the centroid coincides with the center of gravity (重心).
(2) Correct: divide the inverted T into 2 rectangles and calculate $y_G = \frac{\Sigma A_i y_i}{\Sigma A_i}$ (likewise for $x_G$).
(3) Correct: the centroid of a rectangle is the intersection of its two diagonals.
Vocabulary:
• 図心 (ずしん): Centroid
• 重心 (じゅうしん): Center of gravity
• 断面二次モーメント (だんめんにじモーメント): Moment of inertia of area
• 対角線 (たいかくせん): Diagonal
• 分割 (ぶんかつ): Division'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 4 and q.correct_answer = 3;

-- No.5
update public.questions q set
  question_en = 'Which formula correctly gives the discharge Q for water depth H and width B in the channel with steady flow shown below?
The mean velocity $v$ is found by Manning''s formula, n is the roughness coefficient and I is the hydraulic gradient.',
  options_en = '["$Q = \\frac{1}{n} \\times BH \\times \\left(\\frac{BH}{2H+B}\\right)^{\\frac{2}{3}} \\times I^{\\frac{1}{2}}$", "$Q = n \\times BH \\times \\left(\\frac{BH}{2H+B}\\right)^{\\frac{2}{3}} \\times I^{\\frac{1}{2}}$", "$Q = \\frac{1}{n} \\times BH \\times \\left(\\frac{2H+B}{BH}\\right)^{\\frac{2}{3}} \\times I^{\\frac{1}{2}}$", "$Q = n \\times BH \\times \\left(\\frac{2H+B}{BH}\\right)^{\\frac{2}{3}} \\times I^{\\frac{1}{2}}$"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Correct: discharge $Q = A \times v$. The flow area is $A = BH$; the wetted perimeter (潤辺) is $S = 2H + B$ (two sides and the bottom); the hydraulic radius is $R = \frac{A}{S} = \frac{BH}{2H+B}$. Manning''s formula: $v = \frac{1}{n} R^{\frac{2}{3}} I^{\frac{1}{2}}$ → $Q = \frac{1}{n} \times BH \times \left(\frac{BH}{2H+B}\right)^{\frac{2}{3}} \times I^{\frac{1}{2}}$.
(2) Wrong: the roughness coefficient n is in the denominator ($\frac{1}{n}$), not a multiplier.
(3) Wrong: the hydraulic radius is inverted ($\frac{S}{A}$ instead of $\frac{A}{S}$).
(4) Wrong: it multiplies by n and also inverts the hydraulic radius.
Vocabulary:
• 流量 (りゅうりょう): Discharge, flow rate
• 平均流速 (へいきんりゅうそく): Mean flow velocity
• 粗度係数 (そどけいすう): Roughness coefficient
• 動水勾配 (どうすいこうばい): Hydraulic gradient
• 径深 (けいしん): Hydraulic radius'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 5 and q.correct_answer = 0;

-- No.6
update public.questions q set
  question_en = 'Which of the following statements about machines used to compact soil is NOT appropriate?',
  options_en = '["A tire roller can change the contact pressure of its tires.", "A vibratory roller can obtain a compaction force greater than its own weight.", "A tamping roller is used for compaction in confined places.", "A tandem roller is mainly used for finish rolling."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: a tamping roller (タンピングローラ) has many projections on its drum and is a large machine for compacting cohesive soil and soil with rock over wide areas (dams, embankments). In confined places, use a rammer (ランマ) or plate compactor (振動コンパクタ, タンパ).
(1) Correct: a tire roller changes its contact pressure by adjusting the tire pressure and ballast (バラスト).
(2) Correct: a vibratory roller uses vibration to obtain a force greater than its own weight and is effective on sandy and gravelly soil.
(4) Correct: a tandem roller (2 steel drums) is mainly used for finish rolling of asphalt pavement and roadbeds.
Vocabulary:
• 締固め (しめかため): Compaction
• 接地圧 (せっちあつ): Ground contact pressure
• 振動ローラ (しんどうローラ): Vibratory roller
• 転圧 (てんあつ): Rolling compaction
• 仕上げ (しあげ): Finishing'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 6 and q.correct_answer = 2;

-- No.7
update public.questions q set
  question_en = 'Which combination of slope protection "Work type" and "Purpose" is NOT appropriate?',
  options_en = '["Seed spraying works … Preventing erosion by rainwater", "Strip sodding works … Preventing erosion of the embankment surface", "Concrete pitching works … Preventing rock from flaking off the bedrock", "Block masonry retaining wall works … Preventing infiltration of surface water"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Wrong: a block masonry retaining wall is a structure that bears earth pressure; its purpose is to resist it and prevent collapse (土圧に対抗して崩壊を防止). Preventing infiltration of surface water is the purpose of concrete pitching, mortar/concrete spraying (モルタル・コンクリート吹付工), slope drains, etc.
(1) Correct: seed spraying covers the whole surface with vegetation, prevents rain erosion and reduces weathering.
(2) Correct: strip sodding (strips of turf laid between fill layers) is used on embankment slopes to prevent surface erosion.
(3) Correct: concrete pitching is used on jointed rock slopes to prevent flaking, rockfall and weathering.
Vocabulary:
• 法面保護工 (のりめんほごこう): Slope protection works
• 浸食防止 (しんしょくぼうし): Erosion prevention
• 擁壁 (ようへき): Retaining wall
• 表流水 (ひょうりゅうすい): Surface water
• 浸透防止 (しんとうぼうし): Seepage prevention'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 7 and q.correct_answer = 3;

-- No.8
update public.questions q set
  question_en = 'Which of the following statements about embankment construction is NOT appropriate?',
  options_en = '["An embankment is an earth structure with unstable elements, but careful construction can make it a homogeneous structure with excellent stability.", "When the topsoil of the foundation ground is humus, etc. that may adversely affect the embankment, it must be stripped to the necessary depth beforehand and replaced with good-quality material.", "When the natural water content of the fill material is within the range of the placement water content, the water content must be adjusted during spreading.", "The spreading thickness depends on conditions such as the purpose of the embankment, fill material, compaction machine and method, and required degree of compaction."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: if the natural water content is ALREADY within the placement range, NO adjustment is needed. Adjust it during spreading only when it is outside the range: aerate to dry soil that is too wet (曝気乾燥) or sprinkle water on soil that is too dry (散水).
(1) Correct: an embankment tends to be unstable, but careful work (thin layers, thorough compaction) makes it homogeneous and stable.
(2) Correct: humus and organic topsoil cause settlement and sliding, so it is stripped and replaced with good material.
(4) Correct: the spreading thickness depends on the purpose, material, machine, method and required degree of compaction (road embankments usually ≤ 30 cm after compaction).
Vocabulary:
• 盛土 (もりど): Embankment, fill
• 腐植土 (ふしょくど): Humus soil
• 自然含水比 (しぜんがんすいひ): Natural water content
• 施工含水比 (せこうがんすいひ): Placement water content
• 敷均し (しきならし): Spreading'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 8 and q.correct_answer = 2;

-- No.9
update public.questions q set
  question_en = 'Which of the following statements about solidification methods used for ground improvement is NOT appropriate?',
  options_en = '["In the chemical grouting method, water quality must be monitored to prevent groundwater pollution by the grout.", "The chemical grouting method injects chemicals to reduce the permeability of the ground.", "The deep mixing method includes a mechanical mixing type that mixes a stabilizer with soft soil in the ground.", "The deep mixing method involves large settlement and gives high strength in a short time."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: the deep mixing method (深層混合処理工法) mixes cement or lime with soft soil to form improved columns, so settlement is SMALL (it effectively limits settlement) and high strength is gained in a short time. "Large settlement" is wrong.
(1) Correct: the provisional guidelines for chemical grouting require monitoring of groundwater quality (observation wells) before, during and after the work.
(2) Correct: chemicals (e.g. water glass) are injected into soil voids to lower permeability (cut off water) and raise strength.
(3) Correct: deep mixing has a mechanical mixing type (機械攪拌方式) with blades and a high-pressure jet mixing type (高圧噴射攪拌方式).
Vocabulary:
• 固結工法 (こけつこうほう): Solidification method
• 薬液注入工法 (やくえきちゅうにゅうこうほう): Chemical grouting method
• 深層混合処理工法 (しんそうこんごうしょりこうほう): Deep mixing method
• 透水性 (とうすいせい): Permeability
• 沈下量 (ちんかりょう): Amount of settlement'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 9 and q.correct_answer = 3;

-- No.10
update public.questions q set
  question_en = 'Which of the following statements about cement used in concrete is NOT appropriate?',
  options_en = '["The larger the specific surface area of cement, the more slowly the hydration reaction proceeds.", "The strength of cement is related to the strength of concrete.", "High-early-strength Portland cement is suited to prestressed concrete works.", "Low-heat Portland cement is suited to mass concrete works."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: a large specific surface area (比表面積) means fine cement particles with a large contact area with water → hydration proceeds FAST and early strength is high (but with more heat and shrinkage).
(2) Correct: the strength of cement (セメントの強さ) directly affects the strength of concrete.
(3) Correct: high-early-strength cement (早強) gains strength early and shortens curing; it is used for prestressed concrete, winter work and urgent works.
(4) Correct: low-heat cement (低熱) has a low heat of hydration and limits thermal cracks in mass concrete.
Vocabulary:
• 比表面積 (ひひょうめんせき): Specific surface area
• 水和反応 (すいわはんのう): Hydration reaction
• 早強ポルトランドセメント (そうきょうポルトランドセメント): High-early-strength Portland cement
• 低熱ポルトランドセメント (ていねつポルトランドセメント): Low-heat Portland cement
• マスコンクリート: Mass concrete'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 10 and q.correct_answer = 0;

-- No.11
update public.questions q set
  question_en = 'Which of the following statements about the compaction of concrete is NOT appropriate?',
  options_en = '["The insertion spacing of an internal (rod-type) vibrator is generally 50 cm or less.", "The insertion time of an internal vibrator at one point is generally 30 seconds or more.", "When concrete is placed in layers, the internal vibrator is inserted about 10 cm into the lower layer so that the two layers become one.", "The volume of concrete that one internal vibrator can compact is 4 to 8 $\\mathrm{m^3}$ per hour for general structures."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: the vibration time at each point is generally 5 to 15 seconds; it is enough when mortar rises and the surface shines. Too long causes segregation and bleeding (coarse aggregate sinks).
(1) Correct: the spacing is generally ≤ 50 cm so that the effective zones overlap.
(3) Correct: insert it about 10 cm into the lower layer to unite the layers and avoid a cold joint (コールドジョイント).
(4) Correct: one vibrator compacts about 4–8 $\mathrm{m^3}$/hour in general structures → used to calculate how many are needed.
Vocabulary:
• 棒状バイブレータ (ぼうじょうバイブレータ): Internal (rod-type) vibrator
• 挿入間隔 (そうにゅうかんかく): Insertion interval
• 挿入時間 (そうにゅうじかん): Insertion time
• 打ち重ねる (うちかさねる): To place a layer on top of another
• 下層 (かそう): Lower layer'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 11 and q.correct_answer = 1;

-- No.12
update public.questions q set
  question_en = 'Which of the following statements about various types of concrete is NOT appropriate?',
  options_en = '["Construction as hot weather concreting is carried out when the daily mean temperature is expected to exceed 25 ℃.", "Expansive concrete uses the effect of expansion to prevent cracks caused by volume change from forming or growing.", "Superplasticized (flowing) concrete is premixed fresh concrete to which a water-reducing agent is added to increase its fluidity.", "With mass concrete, attention must be paid to cracks accompanying temperature stress due to the heat of hydration of cement."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: superplasticized concrete (流動化コンクリート) is premixed base concrete to which a SUPERPLASTICIZER (流動化剤) is added and mixed to increase fluidity, not a water-reducing agent (減水剤, which is mixed in at the plant to reduce water).
(1) Correct: under the Standard Specifications, hot weather concreting (暑中コンクリート) applies when the daily mean temperature is expected to exceed 25 ℃.
(2) Correct: expansive concrete uses an expansive additive (膨張材) to compensate for shrinkage and reduce cracks.
(4) Correct: mass concrete gets hot inside; the temperature difference creates thermal stress → cracks; use low-heat cement, cooling, etc.
Vocabulary:
• 暑中コンクリート (しょちゅうコンクリート): Hot weather concrete
• 膨張コンクリート (ぼうちょうコンクリート): Expansive concrete
• 流動化コンクリート (りゅうどうかコンクリート): Superplasticized (flowing) concrete
• 減水剤 (げんすいざい): Water-reducing agent
• 温度応力 (おんどおうりょく): Thermal stress'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 12 and q.correct_answer = 2;

-- No.13
update public.questions q set
  question_en = 'Which of the following statements about placing concrete is NOT appropriate?',
  options_en = '["Placed concrete must not be moved sideways inside the formwork.", "Except at planned construction joints, concrete must be placed continuously until placing is completed.", "Before placing concrete, measures against rain, strong wind, etc. must be prepared.", "When formwork in contact with concrete absorbs water, the water-cement ratio increases, so the formwork must not be moistened."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: dry formwork absorbs water from the concrete (the surface then lacks water for hydration and quality suffers). Formwork that may absorb water must therefore be MOISTENED before placing (型枠を湿らせておく).
(1) Correct: moving concrete sideways with a vibrator, etc. causes segregation; place it directly at its final position.
(2) Correct: except at planned joints, place continuously to avoid cold joints.
(3) Correct: prepare covers, windbreaks, etc. against rain and strong wind.
Vocabulary:
• 打込み (うちこみ): Placing concrete
• 型枠 (かたわく): Formwork
• 打継目 (うちつぎめ): Construction joint
• 横移動 (よこいどう): Moving sideways
• 水セメント比 (みずセメントひ): Water-cement ratio (W/C)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 13 and q.correct_answer = 3;

-- No.14
update public.questions q set
  question_en = 'Which of the following statements about the inner excavation (nakabori) method for precast piles is NOT appropriate?',
  options_en = '["Tip treatment methods include the final driving method and the cement milk jet mixing method.", "Compared with the driving method, noise and vibration during construction are generally smaller.", "During excavation, digging ahead of the pile tip is done so that loosening of the tip ground is maximized.", "The ground is generally excavated with an earth auger inside the precast pile."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: during excavation, digging ahead (先掘り) of the pile tip must be limited so that loosening of the tip ground is MINIMIZED; disturbed ground lowers the end bearing capacity. Take special care in sand with groundwater.
(1) Correct: tip treatment includes final driving (最終打撃方式), cement milk jet mixing (セメントミルク噴出攪拌方式) and concrete placing (コンクリート打設方式).
(2) Correct: the pile is sunk by excavating inside it, so noise and vibration are smaller than in driving.
(4) Correct: an auger inside the hollow pile excavates while the pile is sunk.
Vocabulary:
• 既製杭 (きせいぐい): Precast pile
• 中掘り杭工法 (なかぼりぐいこうほう): Inner excavation (nakabori) pile method
• 先端処理 (せんたんしょり): Pile tip treatment
• 先掘り (さきぼり): Excavating ahead of the pile tip
• 騒音 (そうおん): Noise'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 14 and q.correct_answer = 2;

-- No.15
update public.questions q set
  question_en = 'Which of the following statements about various cast-in-place pile methods is appropriate?',
  options_en = '["In the reverse circulation method, the ground is retained with liner plates, etc. and excavated by hand or machine.", "In the shinso (deep foundation shaft) method, casing tubes are used over the full length of the hole.", "In the all-casing method, the hole wall is protected by keeping the groundwater level high below the stand pipe.", "In the earth drill method, the hole wall is protected by a casing in the surface layer and stabilizing fluid."]'::jsonb,
  explanation_en = '(4) is the appropriate statement.
(4) Correct: the earth drill method (アースドリル工法) sets a short casing in the surface layer and holds the deeper wall with stabilizing fluid (bentonite, polymer).
(1) Wrong: holding the wall with liner plates and digging by hand or machine is the shinso method (深礎工法). The reverse circulation method holds the wall by hydrostatic pressure.
(2) Wrong: using casing tubes over the full length of the hole is the all-casing method (オールケーシング工法).
(3) Wrong: keeping the water in the hole above the groundwater level (by about 2 m or more) below the stand pipe and protecting the wall by hydrostatic pressure is the reverse circulation method (リバース工法).
Vocabulary:
• 場所打ち杭 (ばしょうちぐい): Cast-in-place pile
• 孔壁 (こうへき): Borehole wall
• 安定液 (あんていえき): Stabilizing fluid (bentonite)
• 深礎工法 (しんそこうほう): Shinso (deep foundation shaft) method
• 地下水位 (ちかすいい): Groundwater level'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 15 and q.correct_answer = 3;

-- No.16
update public.questions q set
  question_en = 'Which of the following statements about earth retaining works is NOT appropriate?',
  options_en = '["The self-supporting method needs no supports.", "The strut method uses struts and tie rods.", "Heaving is a phenomenon in which the excavation bottom swells up when soft clay ground is excavated.", "Boiling is a phenomenon in which sand spouts up when sandy ground is excavated below the groundwater level."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: the strut method (切梁式) supports the wall with struts (切梁) and wales (腹起し). Tie rods (タイロッド) are used in the tie rod method (タイロッド式), which ties the wall to anchor piles behind it.
(1) Correct: the self-supporting type (自立式) resists earth pressure only by the embedment of the wall and suits shallow excavation.
(3) Correct: heaving occurs in soft clay: soil behind the wall slides around and the bottom swells up.
(4) Correct: boiling occurs in sand with a high groundwater level: upward seepage makes the sand boil at the bottom.
Vocabulary:
• 土留め (どどめ): Earth retaining
• 支保工 (しほこう): Shoring, support
• 切梁 (きりばり): Strut
• 掘削底面 (くっさくていめん): Excavation bottom
• 砂質地盤 (さしつじばん): Sandy ground'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 16 and q.correct_answer = 1;

-- No.17
update public.questions q set
  question_en = 'Which of the following statements about steel is NOT appropriate?',
  options_en = '["Steel shows plasticity until the stress reaches the elastic limit, and elasticity beyond it.", "Steel with a lower carbon content has better ductility and malleability but lower hardness and strength.", "When the stress in steel reaches the upper yield point, the strain starts to increase rapidly even though the stress does not increase.", "Steel has excellent strength and elongation and good workability, and is an indispensable material for civil engineering structures."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: it is reversed. Up to the elastic limit (弾性限界) steel is ELASTIC (returns to its original shape when unloaded); beyond it, steel is PLASTIC (permanent deformation remains).
(2) Correct: low-carbon steel is soft and easy to draw and roll, but less hard and strong.
(3) Correct: at the upper yield point (上降伏点), strain increases rapidly without an increase in stress (yielding).
(4) Correct: steel is strong, ductile and easy to work, so it is widely used in structures.
Vocabulary:
• 弾性限界 (だんせいげんかい): Elastic limit
• 塑性 (そせい): Plasticity
• 降伏点 (こうふくてん): Yield point
• 延性 (えんせい): Ductility
• 含有量 (がんゆうりょう): Content'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 17 and q.correct_answer = 0;

-- No.18
update public.questions q set
  question_en = 'Which of the following statements about high-strength bolts used in steel road bridges is appropriate?',
  options_en = '["In principle, axial force is introduced into high-strength bolts by turning the bolt head.", "For torshear type high-strength bolts, an impact wrench is used for final tightening.", "In friction joints with high-strength bolts, stress is transferred by the friction between members produced by tightening the bolts.", "The tightening inspection of high-strength bolts by the torque method is done several days later, when the torque coefficient has stabilized."]'::jsonb,
  explanation_en = '(3) is the appropriate statement.
(3) Correct: in a friction joint (摩擦接合), the tightened bolts press the plates together and stress is transferred by friction between the contact surfaces.
(1) Wrong: in principle the NUT (ナット) is turned to introduce axial force; the head is turned only when unavoidable.
(2) Wrong: torshear bolts are finally tightened with a dedicated machine (専用締付け機) until the pintail (ピンテール) shears off; an impact wrench is used only for preliminary tightening.
(4) Wrong: the torque coefficient changes with time, so the inspection must be done soon after tightening.
Vocabulary:
• 高力ボルト (こうりょくボルト): High-strength bolt
• 軸力 (じくりょく): Axial force
• 摩擦接合 (まさつせつごう): Friction joint
• 本締め (ほんじめ): Final tightening
• 締付け検査 (しめつけけんさ): Tightening inspection'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 18 and q.correct_answer = 2;

-- No.19
update public.questions q set
  question_en = 'Which of the following statements about the deterioration mechanisms of concrete is NOT appropriate?',
  options_en = '["Carbonation is a phenomenon in which concrete loses its alkalinity through the penetration of carbon dioxide from the air, etc.", "Salt damage is a phenomenon in which chloride ions accelerate the corrosion of steel in concrete, causing cracks, spalling, etc.", "Fatigue is a phenomenon in which repeated loads produce fine cracks in concrete that eventually become major damage.", "Chemical attack is a phenomenon in which silica in the aggregate reacts chemically with alkali in the cement, causing cracks and collapse of concrete."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: this describes the alkali-silica reaction (アルカリシリカ反応). In chemical attack, acids, sulfates, etc. from outside react with cement components and dissolve or expand the concrete.
(1) Correct: CO₂ penetrates and concrete loses its alkalinity, so the reinforcement rusts easily.
(2) Correct: chloride ions accelerate rusting; rust expands and causes cracks and spalling.
(3) Correct: repeated loads produce micro-cracks that grow into damage.
Vocabulary:
• 中性化 (ちゅうせいか): Carbonation (neutralization)
• 塩害 (えんがい): Salt damage
• 化学的侵食 (かがくてきしんしょく): Chemical attack
• 疲労 (ひろう): Fatigue
• 剥離 (はくり): Spalling, delamination'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 19 and q.correct_answer = 3;

-- No.20
update public.questions q set
  question_en = 'Which of the following statements about the construction of river levees is NOT appropriate?',
  options_en = '["Levee slopes are compacted sufficiently, using machines as far as possible.", "When a levee is widened with additional fill, steps are cut (benching) to improve the bond with the old levee.", "The slopes of a constructed levee are generally protected by turfing such as full sodding or strip sodding.", "When a river cross section is widened, the new levee is built on the river side of the old levee."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: to widen the river cross section, the new levee must be built on the 堤内地 side (land side, protected by the levee). Building it on the 堤外地 side (river side) would narrow the river.
(1) Correct: levee slopes should be well compacted by machine as far as possible to prevent seepage and sliding.
(2) Correct: benching (段切り) helps new soil bond with the old levee.
(3) Correct: turf prevents erosion of the slopes.
Vocabulary:
• 堤防 (ていぼう): Levee
• 法面 (のりめん): Slope face
• 腹付け (はらづけ): Levee widening (adding fill to the slope)
• 段切り (だんぎり): Bench cutting (into a slope)
• 堤外地 (ていがいち): River side of a levee'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 20 and q.correct_answer = 3;

-- No.21
update public.questions q set
  question_en = 'Which of the following statements about river revetments is NOT appropriate?',
  options_en = '["Transverse belt works are provided at regular intervals in the flow direction so that damage to the revetment does not spread to other parts.", "Longitudinal belt works are provided at the toe of the revetment slope to prevent damage to the toe.", "End protection works are built at the upstream and downstream ends of the slope covering works to protect the revetment.", "Foot protection works prevent bed scour and protect the foundation and slope covering works."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: longitudinal belt works (縦帯工) are at the TOP of the revetment slope (法肩部) to prevent damage to the shoulder, not at the toe (法尻).
(1) Correct: 横帯工 divide the revetment into sections and stop damage from spreading.
(3) Correct: 小口止め工 protect the upstream and downstream ends of the revetment.
(4) Correct: 根固工 in front of the revetment foundation prevent bed scour.
Vocabulary:
• 護岸 (ごがん): Revetment, bank protection
• 法覆工 (のりおおいこう): Slope covering works
• 根固工 (ねがためこう): Foot protection works
• 法肩 (のりかた): Top (shoulder) of slope
• 洗掘 (せんくつ): Scouring'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 21 and q.correct_answer = 1;

-- No.22
update public.questions q set
  question_en = 'Which of the following statements about sabo dams is NOT appropriate?',
  options_en = '["The spillway is made large enough for the flow overtopping the main dam, and its cross section is in principle rectangular.", "The apron is provided to soften the impact of water falling over the main dam and prevent scouring.", "The wings of the main dam are provided so that floodwater does not overflow them, and slope upward toward both banks.", "Drainage holes are provided to divert the flow during construction of the main dam and drain seepage water after sedimentation, reducing the water pressure on the dam."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: the spillway cross section is in principle an INVERTED TRAPEZOID (逆台形), not a rectangle (矩形).
(2) Correct: 水叩き receives the falling water and prevents scouring at the foot of the dam.
(3) Correct: the wings must not be overtopped by floods, so they slope upward toward both banks.
(4) Correct: 水抜き divert the stream during construction and later reduce the water pressure.
Vocabulary:
• 砂防堰堤 (さぼうえんてい): Sabo (erosion control) dam
• 水通し (みずとおし): Spillway (overflow section)
• 水叩き (みずたたき): Apron
• 袖 (そで): Dam wing
• 矩形 (くけい): Rectangle'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 22 and q.correct_answer = 0;

-- No.23
update public.questions q set
  question_en = 'Which of the following statements about landslide prevention works is NOT appropriate?',
  options_en = '["Pile works insert piles such as steel pipes into the landslide slope to increase its stability.", "Channel works collect surface water in channels and quickly let it infiltrate into the landslide area.", "Catchment well works install a well casing (caisson), collect groundwater through collecting pipes and drain it.", "Horizontal boring works bore toward the aquifer and drain the groundwater."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: surface water collected in channels must be quickly drained OUT of the landslide area and not infiltrate (seepage makes the landslide worse).
(1) Correct: piles are restraint works (抑止工) that resist the sliding mass.
(3) Correct: a 集水井 collects deep groundwater through collecting pipes.
(4) Correct: horizontal borings into the aquifer lower the groundwater level.
Vocabulary:
• 地すべり (じすべり): Landslide
• 浸透 (しんとう): Seepage, infiltration
• 集水井 (しゅうすいせい): Drainage well
• 帯水層 (たいすいそう): Aquifer
• 排除 (はいじょ): Removal, drainage'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 23 and q.correct_answer = 1;

-- No.24
update public.questions q set
  question_en = 'Which of the following statements about the subgrade of asphalt road pavement is NOT appropriate?',
  options_en = '["The replacement method replaces part or all of the soft existing subgrade soil with good-quality soil.", "Stabilization of a constructed subgrade is in principle carried out at a central mixing plant.", "A constructed subgrade needs adequate bearing capacity and deformation resistance as a layer supporting traffic loads.", "In the final stage of subgrade work, a truck, etc. is driven at low speed to carry out a proof rolling test."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: subgrade stabilization is in principle done by the MIX-IN-PLACE method (路上混合方式), not at a central plant.
(1) Correct: replacement removes soft soil and fills with good soil.
(3) Correct: a 構築路床 must have enough bearing capacity and resist deformation.
(4) Correct: プルーフローリング checks the compaction and weak spots of the finished subgrade.
Vocabulary:
• 路床 (ろしょう): Subgrade (about 1 m of soil directly below the pavement)
• 置換え工法 (おきかえこうほう): Replacement method
• 安定処理 (あんていしょり): Stabilization
• 支持力 (しじりょく): Bearing capacity
• 低速走行 (ていそくそうこう): Slow traveling'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 24 and q.correct_answer = 1;

-- No.25
update public.questions q set
  question_en = 'Which of the following statements about the construction of asphalt road pavement is NOT appropriate?',
  options_en = '["The standard application rate of tack coat is generally 0.3 to 0.6 $\\mathrm{\\ell/m^2}$.", "The temperature of the mixture during spreading is generally kept from falling below 110 ℃.", "Initial rolling is generally done with a 10 to 12 t road roller.", "The pavement surface temperature when opened to traffic is generally 70 ℃ or lower."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: the surface temperature at opening to traffic is generally 50 ℃ OR LOWER, not 70 ℃. Opening while hot easily causes rutting.
(1) Correct: the standard rate of tack coat is 0.3–0.6 ℓ/m².
(2) Correct: the spreading temperature must not be below 110 ℃.
(3) Correct: initial rolling usually uses a 10–12 t steel-wheeled road roller.
Vocabulary:
• 散布量 (さんぷりょう): Application rate
• 敷均し (しきならし): Spreading
• 初転圧 (しょてんあつ): Initial rolling
• 交通開放 (こうつうかいほう): Opening to traffic
• 表面温度 (ひょうめんおんど): Surface temperature'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 25 and q.correct_answer = 3;

-- No.26
update public.questions q set
  question_en = 'Which of the following statements about the characteristics of damage to asphalt road pavement is NOT appropriate?',
  options_en = '["Longitudinal unevenness is unevenness of relatively long wavelength in the longitudinal direction of the road.", "Hair cracks are relatively short cracks about 1 mm wide that occur mainly in the surface course.", "Rutting is unevenness in the transverse direction of the road that occurs in wheel paths and where vehicles travel slowly.", "Linear cracks are cracks like a tortoise shell, about 5 mm wide, that occur lengthwise and crosswise."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: linear cracks (線状ひび割れ) are long cracks running lengthwise or crosswise. Cracks like a tortoise shell are alligator cracks (亀甲状ひび割れ), a different kind of damage.
(1) Correct: longitudinal unevenness has a relatively long wavelength.
(2) Correct: ヘアクラック are fine, short cracks in the surface course.
(3) Correct: わだち掘れ are depressions along the wheel paths, clearly seen in the cross section.
Vocabulary:
• 破損 (はそん): Damage
• 凹凸 (おうとつ): Unevenness
• わだち掘れ (わだちぼれ): Rutting
• 線状ひび割れ (せんじょうひびわれ): Linear cracking
• 甲羅 (こうら): Shell (of a turtle)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 26 and q.correct_answer = 3;

-- No.27
update public.questions q set
  question_en = 'Which of the following statements about the characteristics of concrete road pavement is NOT appropriate?',
  options_en = '["The concrete slabs of ordinary concrete pavement have joints that can accommodate temperature changes.", "The concrete slabs of ordinary concrete pavement contain wire mesh when the bearing capacity of the ground is low.", "Concrete pavement supports traffic loads by the flexibility of the concrete.", "Concrete pavement generally needs a long curing period, and partial repair is difficult."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: concrete pavement is a RIGID pavement (剛性舗装) that supports loads by the flexural strength and stiffness of the slab. Flexible pavement (たわみ性舗装) is asphalt pavement.
(1) Correct: joints let the slab expand and contract with temperature.
(2) Correct: wire mesh (鉄網) limits cracking when the ground is weak.
(4) Correct: it takes time for the concrete to gain strength, and partial repair is difficult.
Vocabulary:
• 版 (ばん): Slab
• 目地 (めじ): Joint
• 鉄網 (てつもう): Wire mesh
• 養生 (ようじょう): Curing
• たわみ性 (たわみせい): Flexibility'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 27 and q.correct_answer = 2;

-- No.28
update public.questions q set
  question_en = 'Which of the following statements about dam construction is NOT appropriate?',
  options_en = '["A central core type rockfill dam is generally built with highly pervious material in the center of the dam body and highly impervious material on the upstream and downstream sides.", "The RCD method for the body of a concrete dam uses vibratory rollers to compact extremely stiff concrete with a small unit water content.", "Dam works are generally large and long, so fully understanding the necessary facilities and machines and arranging them properly is needed for safe and rational construction.", "The bench cut method for dam foundation excavation drills holes with drilling machines, blasts, and excavates step by step from top to bottom."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: it is reversed. The central core uses highly IMPERVIOUS material (遮水性, clay), and the upstream and downstream parts use highly PERVIOUS material (透水性, rock) for stability.
(2) Correct: RCD uses extremely stiff concrete with little water, compacted by vibratory rollers.
(3) Correct: a proper equipment plan makes construction safe and economical.
(4) Correct: ベンチカット excavates in steps from top to bottom.
Vocabulary:
• 堤体 (ていたい): Dam (levee) body
• 遮水性 (しゃすいせい): Watertightness
• 透水性 (とうすいせい): Permeability
• 超硬練り (ちょうかたねり): Extremely dry (zero-slump) mix
• 掘削 (くっさく): Excavation'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 28 and q.correct_answer = 0;

-- No.29
update public.questions q set
  question_en = 'Which of the following statements about points to note for lining concrete in the mountain tunneling method is NOT appropriate?',
  options_en = '["Lining concrete is transported so that it can be placed within the specified time after mixing.", "Lining concrete is placed after the displacement of the ground has converged.", "After placing, lining concrete is cured for an appropriate period at as low a temperature and humidity as possible.", "The formwork of lining concrete is removed after the placed concrete has reached the required strength."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: curing needs an appropriate temperature and sufficient humidity (moist), not low temperature and low humidity; concrete that dries out cracks and does not reach its strength.
(1) Correct: it must be placed within the specified time after mixing.
(2) Correct: in principle the lining is placed after ground deformation has stopped.
(4) Correct: remove the formwork only after sufficient strength is reached.
Vocabulary:
• 覆工 (ふっこう): Tunnel lining
• 地山 (じやま): Natural ground
• 変位 (へんい): Displacement
• 収束 (しゅうそく): Convergence
• 型枠 (かたわく): Formwork'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 29 and q.correct_answer = 2;

-- No.30
update public.questions q set
  question_en = 'Which of the following statements about coastal wave-dissipating works using precast armor units (wave-dissipating blocks) is NOT appropriate?',
  options_en = '["Layered placement arranges the blocks regularly; they are neatly lined up, look good and are stable.", "Layered placement allows installation as designed, and construction on curved sections of the coastline, etc. is easy.", "Random placement piles the blocks irregularly and is easy to install, but stability is poor at the time of installation.", "Randomly placed blocks settle each time they are hit by high waves and gradually interlock better and become stable."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: layered placement requires regular, exact positions, so it is DIFFICULT on curved sections of the coastline.
(1) Correct: layered blocks are neat, attractive and stable from the start.
(3) Correct: randomly placed blocks are easy to install but less stable at first.
(4) Correct: the blocks settle and lock together as waves hit them.
Vocabulary:
• 消波ブロック (しょうはブロック): Wave-dissipating block
• 層積み (そうづみ): Layered placement
• 乱積み (らんづみ): Random placement
• 据付け (すえつけ): Installation
• 沈下 (ちんか): Settlement'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 30 and q.correct_answer = 1;

-- No.31
update public.questions q set
  question_en = 'Which of the following statements about dredging with a grab dredger is NOT appropriate?',
  options_en = '["A grab dredger can dredge in front of structures such as quay walls and in confined places.", "It is easier to finish the bottom flat with a grab dredger than with a pump dredger.", "The as-built survey is carried out with an echo sounder, etc. while the grab dredger is at the work site.", "The standard fleet for a grab dredger consists of a grab dredger, tugboat, soil barge and anchor boat."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: a grab dredger removes soil bucket by bucket, so the bottom is uneven and HARDER to finish flat than with a pump dredger (ポンプ浚渫船).
(1) Correct: a grab can work in confined places and close to structures.
(3) Correct: survey while the dredger is on site so that any insufficient spots can be dredged again at once.
(4) Correct: this is the standard fleet.
Vocabulary:
• 浚渫 (しゅんせつ): Dredging
• 岸壁 (がんぺき): Quay wall
• 出来形 (できがた): As-built shape
• 音響測深機 (おんきょうそくしんき): Echo sounder
• 土運船 (どうんせん): Soil barge'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 31 and q.correct_answer = 1;

-- No.32
update public.questions q set
  question_en = 'Which of the following statements about track construction in railway works is NOT appropriate?',
  options_en = '["Crushed stone for the ballast bed is chosen to have high water absorption, be hard and tough, and have excellent wear resistance.", "The roadbed is made sufficiently strong and suitably elastic, and water in the ballast bed is drained quickly.", "Sleepers are chosen that fasten the rails firmly, have sufficient strength and have a long service life.", "Ballasted track is easily displaced by repeated train loads and needs daily inspection and maintenance."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: ballast must have LOW water absorption. Stone that absorbs much water is weak, weathers easily and breaks.
(2) Correct: the 路盤 must be firm, suitably elastic and well drained.
(3) Correct: sleepers must hold the rails firmly, be strong and last long.
(4) Correct: ballasted track deforms easily, so it needs regular maintenance.
Vocabulary:
• 道床 (どうしょう): Ballast bed
• 砕石 (さいせき): Crushed stone
• 吸水率 (きゅうすいりつ): Water absorption
• 締結 (ていけつ): Fastening
• 耐摩耗性 (たいまもうせい): Wear resistance'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 32 and q.correct_answer = 0;

-- No.33
update public.questions q set
  question_en = 'Which of the following statements about the safety system for works on operating railway lines (conventional lines) is NOT appropriate?',
  options_en = '["A dedicated train lookout and special train lookout must be assigned to each work site.", "A dedicated person in charge of power shutdown must be assigned to each work site.", "A dedicated track construction manager must be stationed at each work site at all times.", "A dedicated construction manager must be stationed at each work site at all times."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: a 停電責任者 does not have to be a dedicated person for each site; one is assigned when work requires a power shutdown.
(1) Correct: train lookouts must be dedicated and must not do other work.
(3) Correct: a 軌道工事管理者 must be dedicated and always present at each site.
(4) Correct: a 工事管理者 must also be dedicated and always present.
Vocabulary:
• 営業線 (えいぎょうせん): Operating line
• 列車見張員 (れっしゃみはりいん): Train lookout
• 停電責任者 (ていでんせきにんしゃ): Person in charge of power shutdown
• 専任 (せんにん): Dedicated, full-time
• 常時配置 (じょうじはいち): Stationed at all times'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 33 and q.correct_answer = 1;

-- No.34
update public.questions q set
  question_en = 'Which of the following statements about construction by the shield tunneling method is NOT appropriate?',
  options_en = '["Mortar, etc. is injected into the void around the segments after the shield has advanced.", "The hood section of the shield has the jacks that push the shield forward.", "The tail section of the shield has a mechanism for carrying out lining work.", "Segments used for lining include concrete and steel types."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: the shield jacks (シールドジャッキ) are in the middle part of the shield (ガーダー部). The hood section (フード部) at the front is for excavating and stabilizing the face.
(1) Correct: backfill grouting (裏込め注入) fills the void behind the lining and limits ground settlement.
(3) Correct: segments are assembled inside the tail section.
(4) Correct: segments are usually concrete or steel.
Vocabulary:
• 推進 (すいしん): Propulsion
• 空隙 (くうげき): Void
• 覆工 (ふっこう): Tunnel lining
• 注入 (ちゅうにゅう): Injection, grouting
• 外周 (がいしゅう): Outer circumference'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 34 and q.correct_answer = 1;

-- No.35
update public.questions q set
  question_en = 'Which of the following statements about laying water supply pipes is NOT appropriate?',
  options_en = '["When laying a new pipe, the clearance from existing buried pipes is in principle 30 cm or more.", "The standard horizontal spacing of struts in earth retaining works is within 2 m.", "In principle, pipes are laid from high places toward low places.", "Steel pipes are installed on a foundation of evenly spread good-quality sand to protect the pipe body."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: in principle pipes are laid from LOW to HIGH places so that water in the trench flows down and does not collect at the working point.
(1) Correct: keep at least 30 cm from other buried objects.
(2) Correct: the standard strut spacing in this question is within 2 m.
(4) Correct: a bed of good sand protects the coating and body of the pipe.
Vocabulary:
• 布設 (ふせつ): Laying (pipes)
• 埋設管 (まいせつかん): Buried pipe
• 土留工 (どどめこう): Earth retaining works
• 切梁 (きりばり): Strut
• 据付け (すえつけ): Installation'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 35 and q.correct_answer = 2;

-- No.36
update public.questions q set
  question_en = 'Which combination of method names correctly matches descriptions (イ) and (ロ) of sewer pipe rehabilitation methods?
(イ) Material impregnated with curable resin or formed of thermoplastic resin is pulled in from a manhole, pressurized, expanded and pressed against the wall, then hardened or cooled and solidified to form the rehabilitated pipe.
(ロ) A factory-made pipe with a diameter smaller than the existing sewer is pulled in, and a filler such as mortar is injected into the gap to form the rehabilitated pipe.',
  options_en = '["イ: Forming (close-fit lining) method　ロ: Sliplining method", "イ: Spiral-wound (pipe-making) method　ロ: Sliplining method", "イ: Forming (close-fit lining) method　ロ: Spiral-wound (pipe-making) method", "イ: Spiral-wound (pipe-making) method　ロ: Forming (close-fit lining) method"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Correct: (イ) pulling in soft material, pressing it against the wall under pressure and hardening it is the 形成工法; (ロ) inserting a smaller prefabricated pipe and grouting the gap is the さや管工法.
(2) Wrong: the 製管工法 winds or joins strips (profiles) into a pipe inside the old sewer and then grouts, so it does not match (イ).
(3) Wrong: (ロ) uses a factory-made pipe, so it is not the 製管工法.
(4) Wrong: neither matches: (イ) is not the 製管工法 and (ロ) is not the 形成工法.
Vocabulary:
• 管渠 (かんきょ): Sewer pipe, conduit
• 更生工法 (こうせいこうほう): Rehabilitation method
• 含浸 (がんしん): Impregnation
• 熱可塑性樹脂 (ねつかそせいじゅし): Thermoplastic resin
• 充塡材 (じゅうてんざい): Filler'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 36 and q.correct_answer = 0;

-- No.37
update public.questions q set
  question_en = 'Under the Labor Standards Act, which of the following statements about the payment of wages is INCORRECT?',
  options_en = '["When a worker requests it to cover expenses for an emergency such as childbirth, illness or disaster, the employer must pay wages for work already done even before the payday.", "In principle, wages must be paid in currency, directly to the worker, at least once a month on a fixed date.", "In case of absence from work for reasons attributable to the employer, the employer must pay the worker an allowance of at least 60/100 of the minimum wage during the absence.", "When an employer extends working hours and has workers work, premium wages must be paid for those hours."]'::jsonb,
  explanation_en = '(3) is the INCORRECT statement.
(3) Wrong: under Art. 26 of the Labor Standards Act, for absence attributable to the employer, the absence allowance (休業手当) must be at least 60/100 of the AVERAGE wage (平均賃金), not the "minimum wage" (最低賃金).
(1) Correct: Art. 25 (emergency payment, 非常時払): when a worker asks for money for childbirth, illness, disaster, etc., wages for work already done must be paid even before the payday.
(2) Correct: Art. 24: the 5 principles of wage payment: in currency, directly, in full, at least once a month, on a fixed date.
(4) Correct: Art. 37: premium wages (割増賃金) must be paid for overtime, holiday and night work.
Vocabulary:
• 休業手当 (きゅうぎょうてあて): Absence allowance (when the employer is responsible)
• 平均賃金 (へいきんちんぎん): Average wage
• 最低賃金 (さいていちんぎん): Minimum wage
• 割増賃金 (わりましちんぎん): Premium wages
• 既往の労働 (きおうのろうどう): Work already performed'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 37 and q.correct_answer = 2;

-- No.38
update public.questions q set
  question_en = 'Under the Labor Standards Act, which of the following is CORRECT as an item that an employer who regularly employs 10 or more workers must always state in the work rules?',
  options_en = '["Matters on the determination of wages (excluding extraordinary wages, etc.)", "Matters on safety and health", "Matters on vocational training", "Matters on accident compensation"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Correct: under Art. 89 of the Labor Standards Act, the MANDATORY items (絶対的必要記載事項) are: ① start and end of work, breaks, days off, leave and shift work; ② determination, calculation and payment of wages (excluding extraordinary wages, etc.), closing date and payday, and raises; ③ retirement and resignation (including grounds for dismissal).
(2) Wrong: safety and health is a CONDITIONAL item (相対的必要記載事項), stated only if the workplace has rules about it.
(3) Wrong: vocational training is also a conditional item.
(4) Wrong: accident compensation and assistance for non-work injury or illness are also conditional items.
Vocabulary:
• 就業規則 (しゅうぎょうきそく): Rules of employment
• 記載 (きさい): Stating, entry
• 臨時の賃金 (りんじのちんぎん): Extraordinary wages
• 職業訓練 (しょくぎょうくんれん): Vocational training
• 災害補償 (さいがいほしょう): Accident compensation'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 38 and q.correct_answer = 0;

-- No.39
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which of the following is NOT work for which an employer must give workers special education?',
  options_en = '["Operation of a crane with a lifting load of less than 5 t", "Arc welding", "Operation of a mobile crane with a lifting load of less than 1 t", "Assembly of a boring machine"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Not included: Art. 36 of the Ordinance on Industrial Safety and Health (安衛則) requires special education for OPERATING a boring machine (ボーリングマシンの運転), not for assembling it (組立).
(1) Included: operating a crane with a lifting load of less than 5 t requires special education (5 t or more requires a license).
(2) Included: arc welding requires special education.
(3) Included: operating a mobile crane of less than 1 t requires special education (1 t to less than 5 t requires a skill training course, 技能講習; 5 t or more a license).
Vocabulary:
• 特別の教育 (とくべつのきょういく): Special education (safety)
• つり上げ荷重 (つりあげかじゅう): Lifting load
• 移動式クレーン (いどうしきクレーン): Mobile crane
• 溶接 (ようせつ): Welding
• 組立 (くみたて): Assembly'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 39 and q.correct_answer = 3;

-- No.40
update public.questions q set
  question_en = 'Which of the following statements about the Construction Business Act is INCORRECT?',
  options_en = '["A specified construction business operator that receives an order directly from the client must assign a chief engineer when the subcontract amount is equal to or more than the amount set by Cabinet Order.", "When a contract for construction work is concluded, a written contract must always be prepared.", "When deciding work methods, etc., the prime contractor must hear the opinions of the subcontractors in advance.", "When a contractor assigns a site agent to a construction site, it must notify the client in writing of matters concerning the site agent."]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Wrong: under Art. 26 of the Construction Business Act, when total subcontracts reach the amount set by Cabinet Order (currently 50 million yen; 80 million yen for general building works), a specified operator contracted directly by the client must assign a SUPERVISING engineer (監理技術者), not a chief engineer (主任技術者).
(2) Correct: Art. 19: the contract must be in writing, stating the work, price, construction period, etc., signed and sealed and exchanged (electronic means are allowed with the other party''s consent).
(3) Correct: Art. 24-2: the prime contractor must hear the subcontractors'' opinions before deciding process details, work methods, etc.
(4) Correct: Art. 19-2: a contractor assigning a site agent must notify the client in writing of the agent''s authority and how the client can state opinions.
Vocabulary:
• 特定建設業者 (とくていけんせつぎょうしゃ): Specified construction business operator
• 監理技術者 (かんりぎじゅつしゃ): Supervising engineer
• 主任技術者 (しゅにんぎじゅつしゃ): Chief engineer
• 下請契約 (したうけけいやく): Subcontract
• 現場代理人 (げんばだいりにん): Site representative'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 40 and q.correct_answer = 0;

-- No.41
update public.questions q set
  question_en = 'Which of the following statements about the Construction Business Act is INCORRECT?',
  options_en = '["The Construction Business Act provides for construction business licenses, contracts, the obligations of prime contractors, securing construction technology, etc.", "The chief engineer and supervising engineer must faithfully carry out the preparation of the construction plan, schedule control, quality control and other technical management of construction work.", "Persons engaged in construction work must follow the guidance given by the chief engineer or supervising engineer as part of their duties.", "When concluding a contract, a construction business operator must endeavor to prepare an estimate of the main work types with a breakdown of material costs, labor costs, etc."]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Wrong: under Art. 20 of the Construction Business Act, contractors must endeavor to prepare an estimate showing the breakdown of material, labor and other costs for EACH TYPE of work (工事の種別ごと), and the days needed for each process, not only the "main work types" (主な工種).
(1) Correct: the Act covers licenses, contracts, prime contractors'' obligations, securing construction technology, etc.
(2) Correct: Art. 26-4, paragraph 1: duties of the chief and supervising engineers.
(3) Correct: Art. 26-4, paragraph 2: people working on the construction must follow the guidance of the chief or supervising engineer.
Vocabulary:
• 見積り (みつもり): Estimate, quotation
• 内訳 (うちわけ): Breakdown
• 工種 (こうしゅ): Work type
• 労務費 (ろうむひ): Labor cost
• 誠実 (せいじつ): Good faith'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 41 and q.correct_answer = 3;

-- No.42
update public.questions q set
  question_en = 'Which of the following statements about the River Act is CORRECT?',
  options_en = '["The River Act aims at flood control and water use and does not include the improvement and conservation of the river environment.", "In principle, Class A rivers are managed by the Minister of Land, Infrastructure, Transport and Tourism and Class B rivers by the Prefectural Governor.", "A river area is the area of land between levees where river water continuously exists, plus the river conservation zone on the land side.", "All tree belts along levees or dam reservoirs are river management facilities."]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Correct: under Art. 9 and 10 of the River Act, Class A rivers (一級河川) are managed by the Minister of Land, Infrastructure, Transport and Tourism (parts in a 指定区間 may be entrusted to the governor) and Class B rivers (二級河川) by the Prefectural Governor.
(1) Wrong: Art. 1 (purpose) includes preventing flood disasters, proper use of rivers, maintaining the normal functions of the flow AND improving and conserving the river environment (added in the 1997 amendment).
(3) Wrong: the river conservation zone (河川保全区域) lies OUTSIDE the river area (usually within 50 m of its boundary) and is not part of it.
(4) Wrong: a tree belt is a river management facility only if it is of the type set by Ministry Order that maintains or improves the flood control function of a levee or the function of a reservoir; one established by others becomes such a facility only with the river administrator''s consent, so "all" is wrong.
Vocabulary:
• 一級河川 (いっきゅうかせん): Class A river
• 河川区域 (かせんくいき): River area
• 河川保全区域 (かせんほぜんくいき): River conservation area
• 河川管理施設 (かせんかんりしせつ): River management facility
• 堤内地 (ていないち): Protected inland side of a levee'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 42 and q.correct_answer = 1;

-- No.43
update public.questions q set
  question_en = 'Under the Building Standards Act, which of the following is NOT a principal structural part?',
  options_en = '["Wall", "Stud (secondary column)", "Beam", "Roof"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Not included: under Art. 2, item 5 of the Building Standards Act, principal structural parts are walls, columns, floors, beams, roofs and stairs, but not parts that are structurally unimportant such as partition walls, studs (間柱), attached columns (付け柱), the lowest floor, secondary beams (小ばり), eaves (ひさし), small local stairs and outdoor stairs.
(1) Included: a wall is a principal structural part.
(3) Included: a beam (はり) is a principal structural part.
(4) Included: a roof is a principal structural part.
Vocabulary:
• 主要構造部 (しゅようこうぞうぶ): Principal structural parts
• 間柱 (まばしら): Stud (intermediate post)
• はり (梁): Beam
• 屋根 (やね): Roof
• 階段 (かいだん): Stairs'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 43 and q.correct_answer = 1;

-- No.44
update public.questions q set
  question_en = 'Under road laws and regulations, which of the following acts of installing structures or facilities on a road and using the road continuously does NOT require permission for occupancy?',
  options_en = '["Installing road signs, road origin markers, distance posts and other road accessories", "Installing water pipes, sewer pipes, gas pipes, utility poles, electric wires and advertising towers", "Installing signboards, flagpoles, parking meters, banners and arches", "Installing construction hoardings, scaffolds, guard rooms and other construction facilities"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Not required: road signs, road origin markers, distance posts, etc. are road accessories (道路の附属物, Road Act, Art. 2, paragraph 2). The road administrator installs them as part of the road, so this is not "occupancy" and needs no permission.
(2) Required: water, sewer and gas pipes, utility poles, wires and advertising towers are subject to occupancy permission under Art. 32, paragraph 1 of the Road Act.
(3) Required: signboards, flagpoles, parking meters, banners and arches are subject to it under Art. 7 of the Enforcement Order of the Road Act.
(4) Required: hoardings, scaffolds, guard rooms and other construction facilities are also subject to it under Art. 7 of the Enforcement Order.
Vocabulary:
• 占用 (せんよう): Occupancy
• 道路の附属物 (どうろのふぞくぶつ): Road accessories
• 道路標識 (どうろひょうしき): Road sign
• 里程標 (りていひょう): Milepost
• 板囲 (いたがこい): Boarding fence'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 44 and q.correct_answer = 0;

-- No.45
update public.questions q set
  question_en = 'Under the Noise Regulation Act, which of the following statements about the regulatory standards for specified construction work in a designated area is CORRECT?',
  options_en = '["The noise level at the boundary line of the site of specified construction work must not exceed 75 dB.", "The hours when night-time and late-night work is prohibited are in principle from 10 p.m. to 7 a.m. the next day.", "Working hours per day must in principle not exceed 8 hours.", "Specified construction work at the same place must in principle not exceed 6 consecutive days."]'::jsonb,
  explanation_en = '(4) is the CORRECT statement.
(4) Correct: under the standards of the Noise Regulation Act, specified construction work at the same place must not exceed 6 consecutive days (and is not allowed on Sundays and holidays).
(1) Wrong: the noise limit at the site boundary is 85 dB, not 75 dB.
(2) Wrong: in Zone 1 (1号区域) work is prohibited from 7 p.m. to 7 a.m. the next day; in Zone 2 (2号区域) from 10 p.m. to 6 a.m.
(3) Wrong: working time per day must not exceed 10 hours in Zone 1 and 14 hours in Zone 2, not 8 hours.
Vocabulary:
• 騒音規制法 (そうおんきせいほう): Noise Regulation Act
• 特定建設作業 (とくていけんせつさぎょう): Specified construction work
• 指定地域 (していちいき): Designated area
• 敷地の境界線 (しきちのきょうかいせん): Site boundary line
• 連続 (れんぞく): Continuous'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 45 and q.correct_answer = 3;

-- No.46
update public.questions q set
  question_en = 'Which of the following construction machines is subject to regulation as specified construction work under the Vibration Regulation Act?
Exclude work that finishes on the day it starts; the maximum distance between two points of the work in one day does not exceed 50 m.',
  options_en = '["Hand-held breaker", "Vibratory roller", "Bulldozer", "Pavement breaker"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Correct: under the Enforcement Order of the Vibration Regulation Act (Appended Table 2), specified construction work is: ① work with pile drivers or extractors (except もんけん, press-in types, etc.); ② demolition with a steel ball; ③ work with a pavement breaker (舗装版破砕機) moving no more than 50 m a day; ④ work with a breaker (ブレーカー, except hand-held) moving no more than 50 m a day.
(1) Wrong: hand-held breakers are excluded.
(2) Wrong: vibratory rollers are not on the list of the Vibration Regulation Act.
(3) Wrong: bulldozers are not on the list of the Vibration Regulation Act (they are subject to the Noise Regulation Act).
Vocabulary:
• 振動規制法 (しんどうきせいほう): Vibration Regulation Act
• 舗装版破砕機 (ほそうばんはさいき): Pavement breaker
• 手持ち式 (てもちしき): Hand-held type
• 振動ローラ (しんどうローラ): Vibratory roller
• 移動距離 (いどうきょり): Distance moved'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 46 and q.correct_answer = 3;

-- No.47
update public.questions q set
  question_en = 'Under the Act on Port Regulations, which of the following statements about permission from or notification to the Captain of the Port in a specified port is CORRECT?',
  options_en = '["To load, transship or unload dangerous goods in a specified port, a vessel must obtain permission from the Captain of the Port.", "A person who intends to carry out construction or other work in a specified port or near its boundary must notify the Captain of the Port.", "A person who intends to establish private signals for use in a specified port must notify the Captain of the Port.", "When a vessel has entered or intends to leave a specified port, it must obtain permission from the Captain of the Port."]'::jsonb,
  explanation_en = '(1) is the CORRECT statement.
(1) Correct: under Art. 23 of the Act on Port Regulations, loading, transshipping or unloading dangerous goods in a specified port requires the PERMISSION (許可) of the Captain of the Port.
(2) Wrong: construction or other work in or near the boundary of a specified port requires PERMISSION (Art. 31), not just notification.
(3) Wrong: establishing private signals for use in a specified port also requires PERMISSION (Art. 29).
(4) Wrong: entering or leaving a specified port requires only NOTIFICATION (届出) (Art. 4), not permission.
Vocabulary:
• 港則法 (こうそくほう): Act on Port Regulations
• 港長 (こうちょう): Captain of the Port
• 特定港 (とくていこう): Specified port
• 危険物 (きけんぶつ): Dangerous goods
• 届け出 (とどけで): Notification'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 47 and q.correct_answer = 0;

-- No.48
update public.questions q set
  question_en = 'In the closed traverse survey results in the table below, the azimuth of line AB is 182° 49′ 30″. Which azimuth of line BC is appropriate?',
  options_en = '["102° 53′ 5″", "102° 53′ 7″", "102° 55′ 4″", "102° 55′ 13″"]'::jsonb,
  explanation_en = 'Correct answer: (3).
Angular closure check: the sum of the 5 observed angles = 540° 0′ 0″ = (5 − 2) × 180°, so there is no closing error and the observed angles are used as they are.
Azimuth of BA (reverse of AB) = 182° 49′ 30″ − 180° = 2° 49′ 30″.
At B, turning clockwise from BA by 100° 5′ 34″ gives BC:
Azimuth of BC = 2° 49′ 30″ + 100° 5′ 34″ = 102° 55′ 4″.
(3) Correct: it matches the calculation.
(1) Wrong: 102° 53′ 5″ is off by almost 2′ (error in adding minutes and seconds).
(2) Wrong: 102° 53′ 7″ does not match the addition either.
(4) Wrong: 102° 55′ 13″ has the right degrees and minutes but is 9″ too large.
Vocabulary:
• 閉合トラバース (へいごうトラバース): Closed traverse
• 方位角 (ほういかく): Azimuth
• 測線 (そくせん): Survey line
• 観測角 (かんそくかく): Observed angle
• 磁北 (じほく): Magnetic north'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 48 and q.correct_answer = 2;

-- No.49
update public.questions q set
  question_en = 'Which of the following statements about the Standard Terms and Conditions for Public Works Contracts is CORRECT?',
  options_en = '["When the client destroys the work to the minimum extent for inspection to confirm completion, the client bears the cost directly required for the inspection or restoration.", "If there is no hindrance to the site agent''s management of the site, etc. and communication with the client is ensured, the client may decide that the site agent need not be stationed at the site.", "The contractor need not return to the client supplied materials that have become unnecessary because of completion of the work, changes to the design documents, etc.", "The contractor may subcontract all or the main part of the work to a third party in one lump."]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Correct: the client may waive the requirement that the site agent be stationed at the site if site management is not hindered and communication is ensured.
(1) Wrong: the cost of minimum destructive inspection and restoration is borne by the CONTRACTOR (受注者).
(3) Wrong: supplied materials no longer needed must be returned to the client.
(4) Wrong: lump-sum subcontracting (一括下請負) of all or the main part of the work to a third party is prohibited.
Vocabulary:
• 約款 (やっかん): Terms and conditions
• 現場代理人 (げんばだいりにん): Site representative
• 常駐 (じょうちゅう): Permanent presence on site
• 支給材料 (しきゅうざいりょう): Supplied materials
• 一括 (いっかつ): All together, in a lump'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 49 and q.correct_answer = 1;

-- No.50
update public.questions q set
  question_en = 'The figure below shows the cross section of a standard block masonry retaining wall. In which option are BOTH pairs of part name and symbol appropriate?',
  options_en = '["Vertical height of the wall: L1, backing concrete: N2", "Vertical height of the wall: L1, backing concrete: N1", "Vertical height of the wall: L2, backfill material: N2", "Vertical height of the wall: L2, backfill material: N1"]'::jsonb,
  explanation_en = 'Correct answer: (1).
• 直高 is L1: the vertical height from the top of the foundation to the top of the wall, including the buried part. L2 is only the height exposed above the ground.
• N2 is the layer directly behind the blocks: backing concrete.
• N1 is the crushed stone/gravel layer behind the concrete: backfill material for drainage.
(1) Correct: L1 and backing concrete N2 are both right.
(2) Wrong: N1 is backfill material, not backing concrete.
(3) Wrong: L2 is not the 直高, and N2 is not backfill material.
(4) Wrong: N1 is backfill material, but the 直高 must be L1.
Vocabulary:
• 擁壁 (ようへき): Retaining wall
• 直高 (ちょくだか): Vertical height
• 裏込め (うらごめ): Backfill (behind a structure)
• 断面図 (だんめんず): Cross-section drawing'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 50 and q.correct_answer = 0;

-- No.51
update public.questions q set
  question_en = 'Which of the following statements about construction machines is NOT appropriate?',
  options_en = '["A loading shovel has a strong digging force and suits excavation below the level of the machine.", "A tunnel boring machine cuts the full tunnel cross section at once with rotating cutters.", "A clamshell suits deep excavation in confined places, such as shafts for shield works.", "A truck agitator is used to transport ready-mixed concrete from the plant to the site."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: a loading shovel has an upward-facing bucket and suits excavation ABOVE the standing level of the machine; a backhoe is used for digging below it.
(2) Correct: a TBM excavates the full tunnel face with rotating cutters.
(3) Correct: a clamshell hangs its bucket on cables, so it can dig deep in a confined area.
(4) Correct: a truck agitator carries ready-mixed concrete while agitating it.
Vocabulary:
• 掘削力 (くっさくりょく): Digging force
• 全断面 (ぜんだんめん): Full face, full section
• 立坑 (たてこう): Vertical shaft
• 運搬 (うんぱん): Hauling'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 51 and q.correct_answer = 0;

-- No.52
update public.questions q set
  question_en = 'Which of the following statements about the preliminary survey for preparing a construction plan is NOT appropriate?',
  options_en = '["The surroundings of the site, neighboring facilities, buried objects, etc. are surveyed to understand the neighboring environment.", "The consistency of the design drawings and specifications with the site is surveyed to confirm the work quantities.", "Geology, groundwater, spring water, traffic volume, etc. are surveyed to understand the natural conditions of the site.", "The supply of labor, sources of materials and equipment, etc. are surveyed to confirm labor, materials and equipment."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: traffic volume (交通量) is not a natural condition; it belongs to the social/neighboring environment.
(1) Correct: the survey of the neighboring environment includes adjacent facilities and buried objects.
(2) Correct: drawings and specifications are compared with the site to confirm quantities.
(4) Correct: the supply of labor, machines and materials is surveyed.
Vocabulary:
• 事前調査 (じぜんちょうさ): Preliminary survey
• 地下埋設物 (ちかまいせつぶつ): Underground utilities
• 湧水 (ゆうすい): Spring water, inflow
• 調達先 (ちょうたつさき): Supplier, source'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 52 and q.correct_answer = 2;

-- No.53
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which of the following statements about measures to prevent danger to workers is INCORRECT?',
  options_en = '["In open excavation work, hard hats are worn to prevent danger from flying or falling objects.", "Hard hats are worn when loading or unloading a truck with a maximum loading capacity of 5 t.", "When working at a height of 1 m, a safety net is stretched and fall-arrest equipment meeting performance requirements is used.", "In assembling, dismantling, etc. suspended and cantilevered scaffolds, facilities for safely attaching fall-arrest equipment are in principle provided and the equipment is used."]'::jsonb,
  explanation_en = '(3) is the INCORRECT statement.
(3) Wrong: the fall prevention rules (work platform, net, fall-arrest equipment) apply to work at heights of 2 m OR MORE, not 1 m.
(1) Correct: open excavation has a risk of falling or flying objects, so hard hats must be worn.
(2) Correct: hard hats must be worn when loading or unloading trucks of 5 t or more.
(4) Correct: assembling or dismantling suspended and cantilevered scaffolds requires attachment points and fall-arrest equipment.
Vocabulary:
• 明り掘削 (あかりくっさく): Open excavation
• 保護帽 (ほごぼう): Hard hat
• 防網 (ぼうもう): Safety net
• 要求性能墜落制止用器具 (ようきゅうせいのうついらくせいしようきぐ): Fall-arrest equipment meeting performance requirements
• つり足場 (つりあしば): Suspended scaffold'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 53 and q.correct_answer = 2;

-- No.54
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which of the following statements about what an employer must do to prevent dangers in demolishing concrete structures 5 m or more in height is INCORRECT?',
  options_en = '["When raising or lowering equipment, tools, etc., workers are made to use suspension ropes, hanging bags, etc.", "Workers other than those concerned are prohibited from entering the area where demolition is carried out.", "When danger is expected because of bad weather such as strong wind or heavy rain, the work is stopped.", "The employer decides the work method and the assignment of workers and directly supervises the work."]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Wrong: deciding the work method and assignment of workers and directly supervising the work is the duty of the OPERATIONS CHIEF (作業主任者) appointed by the employer, not of the employer (事業者).
(1) Correct: suspension ropes or bags must be used for tools so that they do not fall.
(2) Correct: unrelated workers must not enter the demolition area.
(3) Correct: work must stop when bad weather makes it dangerous.
Vocabulary:
• 解体 (かいたい): Demolition
• 事業者 (じぎょうしゃ): Employer (business operator)
• 悪天候 (あくてんこう): Bad weather
• 指揮 (しき): Command, direction
• 立入り禁止 (たちいりきんし): No entry'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 54 and q.correct_answer = 3;

-- No.55
update public.questions q set
  question_en = 'In preparing an $\bar{x}$-R control chart, for which of groups A to D in the data sheet below are the values of $\bar{x}$ and R BOTH correct?',
  options_en = '["A", "B", "C", "D"]'::jsonb,
  explanation_en = 'Correct answer: (4).
$\bar{x}$ = sum of the measured values ÷ number of values; R = maximum − minimum.
(4) Correct: D: $\bar{x}$ = (22 + 22 + 25) ÷ 3 = 23; R = 25 − 22 = 3. Both match the table.
(1) Wrong: A: $\bar{x}$ = (20 + 17 + 17) ÷ 3 = 18 (right) but R = 20 − 17 = 3; the table says 4.
(2) Wrong: B: $\bar{x}$ = (18 + 21 + 24) ÷ 3 = 21 (table: 24); R = 24 − 18 = 6 (table: 3).
(3) Wrong: C: $\bar{x}$ = (18 + 20 + 19) ÷ 3 = 19 (table: 18); R = 20 − 18 = 2 (table: 1).
Vocabulary:
• 管理図 (かんりず): Control chart
• 測定値 (そくていち): Measured value
• 平均値 (へいきんち): Mean value
• 範囲 (はんい): Range (R)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 55 and q.correct_answer = 3;

-- No.56
update public.questions q set
  question_en = 'Which of the following statements about the quality control of ready-mixed concrete (JIS A 5308) is NOT appropriate?',
  options_en = '["There are three quality control items: strength, slump or slump flow, and air content.", "The compressive strength test is generally performed at an age of 28 days.", "The average of three compressive strength test results must be equal to or more than the nominal strength value specified by the purchaser.", "The result of one compressive strength test must be 85 % or more of the nominal strength value specified by the purchaser."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: there are 4 items: strength, slump or slump flow, air content and chloride content (塩化物含有量).
(2) Correct: the standard age for the compressive strength test is usually 28 days.
(3) Correct: the average of 3 tests must be ≥ the nominal strength.
(4) Correct: each test must be ≥ 85% of the nominal strength.
Vocabulary:
• 呼び強度 (よびきょうど): Nominal strength
• 材齢 (ざいれい): Age (of concrete)
• 空気量 (くうきりょう): Air content
• 塩化物含有量 (えんかぶつがんゆうりょう): Chloride content'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 56 and q.correct_answer = 0;

-- No.57
update public.questions q set
  question_en = 'Which of the following statements about environmental conservation measures in construction works is NOT appropriate?',
  options_en = '["The presence of houses, facilities, etc. around the site and their distance from noise or vibration sources, etc. are surveyed in advance.", "During construction, effects on the neighboring environment such as drying up of wells and protection of wildlife are considered.", "To prevent wind-blown dust at embankment areas, installing temporary enclosures is the rule in principle.", "For excavation and loading work, low-noise construction machines are used in principle."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: the basic measures against dust at embankment areas are sprinkling water (散水), covering with sheets, planting grass, etc.; a temporary enclosure is not the principle measure for this.
(1) Correct: survey houses, facilities and their distance from noise and vibration sources beforehand.
(2) Correct: effects such as wells drying up and impacts on wildlife must be considered.
(4) Correct: excavation and loading should in principle use low-noise machines.
Vocabulary:
• 塵埃 (じんあい): Dust
• 仮囲い (かりがこい): Temporary enclosure
• 井戸がれ (いどがれ): Well drying up
• 低騒音型 (ていそうおんがた): Low-noise type'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 57 and q.correct_answer = 2;

-- No.58
update public.questions q set
  question_en = 'Which of the following is a specified construction material under the Act on Recycling of Construction-Related Materials (Construction Recycling Act)?',
  options_en = '["Glass scrap", "Wood", "Rubber scrap", "Construction-generated soil"]'::jsonb,
  explanation_en = 'Correct answer: (2).
The 4 specified construction materials are: concrete; materials made of concrete and iron; wood; asphalt concrete.
(2) Correct: wood is one of the 4.
(1) Wrong: glass scrap is not on the list.
(3) Wrong: rubber scrap is not on the list.
(4) Wrong: construction-generated soil is not a specified construction material.
Vocabulary:
• 特定建設資材 (とくていけんせつしざい): Specified construction materials
• 再資源化 (さいしげんか): Recycling
• 木材 (もくざい): Wood, timber
• 建設発生土 (けんせつはっせいど): Soil generated by construction'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 58 and q.correct_answer = 1;

-- No.59
update public.questions q set
  question_en = 'How many of the four statements ① to ④ about temporary facilities and temporary works are appropriate?
① Temporary works include direct and indirect temporary works; works for offices, lodgings, etc. that create a comfortable workplace are direct temporary works.
② Temporary facilities must be structurally calculated according to their purpose and period of use and planned to meet or exceed the standards of the Ordinance on Industrial Safety and Health.
③ Temporary facilities are construction facilities needed to build the intended structure and are in principle removed when the work is completed.
④ Temporary works include designated and optional temporary works; in general, designated ones are subject to contract changes but optional ones are not.',
  options_en = '["One", "Two", "Three", "Four"]'::jsonb,
  explanation_en = 'Correct answer: (3).
Three statements are appropriate (②, ③, ④).
① Wrong: offices, lodgings, etc. do not directly serve construction of the main structure, so they are INDIRECT temporary works.
② Correct: structural calculation is needed and safety and health standards must be met.
③ Correct: temporary facilities are usually removed when the work is completed.
④ Correct: 指定仮設 are subject to contract changes; 任意仮設 in principle are not.
(3) Correct: ②③④ make 3 statements.
(1) Wrong: more than 1 statement is appropriate.
(2) Wrong: 3, not 2, are appropriate.
(4) Wrong: ① is wrong, so it cannot be all 4.
Vocabulary:
• 仮設備 (かりせつび): Temporary facilities
• 間接仮設工事 (かんせつかせつこうじ): Indirect temporary works
• 指定仮設 (していかせつ): Designated temporary works
• 任意仮設 (にんいかせつ): Optional temporary works
• 変更契約 (へんこうけいやく): Contract modification'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 59 and q.correct_answer = 2;

-- No.60
update public.questions q set
  question_en = 'Which combination of words appropriately fills blanks イ to ニ in the following text about the construction system ledger in public works?
・The construction system ledger states the contents of the work, [イ], etc., including matters on subcontractors.
・A copy of the construction system ledger must be submitted to [ロ].
・The construction system chart must be displayed where [ハ] and the public can easily see it.
・A kind of summary version of the construction system ledger is [ニ].',
  options_en = '["イ: the construction method　ロ: the client　ハ: the competent police station　ニ: the emergency contact list", "イ: the construction method　ロ: the Labor Standards Inspection Office　ハ: people involved in the work　ニ: the emergency contact list", "イ: the construction period　ロ: the Labor Standards Inspection Office　ハ: the competent police station　ニ: the construction system chart", "イ: the construction period　ロ: the client　ハ: people involved in the work　ニ: the construction system chart"]'::jsonb,
  explanation_en = 'Correct answer: (4).
• イ = 工期: the ledger states the contents, construction period, etc. of the subcontractors'' work.
• ロ = 発注者: in public works, a copy must be submitted to the client.
• ハ = 工事関係者: the chart is displayed where people involved and the public can easily see it.
• ニ = 施工体系図: a chart summarizing the division of construction work.
(4) Correct: all four fit.
(1) Wrong: 工法, 所轄警察署 and 緊急連絡表 are wrong.
(2) Wrong: the copy is not submitted to the 労働基準監督署; イ and ニ are also wrong.
(3) Wrong: ロ and ハ are wrong.
Vocabulary:
• 施工体制台帳 (せこうたいせいだいちょう): Construction system ledger
• 施工体系図 (せこうたいけいず): Construction system chart
• 下請負人 (したうけおいにん): Subcontractor
• 掲示 (けいじ): Posting, display
• 工期 (こうき): Construction period, duration'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 60 and q.correct_answer = 3;

-- No.61
update public.questions q set
  question_en = 'Which combination lists ALL and ONLY the appropriate statements among ① to ④ about the schedule control curve (banana curve)?
① The cumulative progress curve is generally S-shaped and is controlled with the schedule control curve.
② The vertical axis of the schedule control curve is the progress ratio and the horizontal axis is the elapsed time ratio.
③ If the actual progress curve is below the upper limit and at or above the lower limit, it is within the allowable range.
④ When the actual progress curve is below the lower limit, the work is too far ahead.',
  options_en = '["①②", "③④", "①②③", "①③④"]'::jsonb,
  explanation_en = 'Correct answer: (3).
① Correct: cumulative progress forms an S-curve, which is compared with the banana curve for control.
② Correct: vertical axis = progress ratio, horizontal axis = time ratio.
③ Correct: between the upper and lower limits is the allowable range.
④ Wrong: below the lower limit means the work is BEHIND schedule, and measures to speed it up are needed.
(3) Correct: it contains exactly ①②③.
(1) Wrong: ③ is missing.
(2) Wrong: ① and ② are missing, and ④ is included.
(4) Wrong: ② is missing, and ④ is included.
Vocabulary:
• 工程管理曲線 (こうていかんりきょくせん): Schedule control curve
• 出来高 (できだか): Work completed (output)
• 上方限界 (じょうほうげんかい): Upper limit
• 下方限界 (かほうげんかい): Lower limit'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 61 and q.correct_answer = 2;

-- No.62
update public.questions q set
  question_en = 'Which combination of words correctly fills blanks イ to ニ in the following text about the network diagram below?
In the figure, A to H between events are activities and the numbers are durations in days.
・[イ] and [ロ] are activities on the critical path.
・The earliest start time of activity H is [ハ].
・The total duration of this schedule is [ニ].',
  options_en = '["イ: activity B　ロ: activity F　ハ: day 17　ニ: 20 days", "イ: activity D　ロ: activity G　ハ: day 15　ニ: 19 days", "イ: activity D　ロ: activity G　ハ: day 17　ニ: 19 days", "イ: activity B　ロ: activity F　ハ: day 15　ニ: 20 days"]'::jsonb,
  explanation_en = 'Correct answer: (1).
Paths (the dashed line ③→④ is a dummy activity, 0 days):
• A-B-E-H = 5 + 5 + 5 + 3 = 18 days
• A-B-(dummy)-F-H = 5 + 5 + 0 + 7 + 3 = 20 days
• A-C-F-H = 5 + 4 + 7 + 3 = 19 days
• A-D-G = 5 + 3 + 11 = 19 days
The critical path is A-B-F-H (longest, 20 days), so B and F are on it. H starts at the earliest after 5 + 5 + 7 = 17 days.
(1) Correct: B, F, day 17, 20 days.
(2) Wrong: D and G are not on the critical path; 15 and 19 are both wrong.
(3) Wrong: D and G are not critical, and the duration is 20 days.
(4) Wrong: H starts on day 17 at the earliest, not day 15.
Vocabulary:
• ネットワーク式工程表 (ネットワークしきこうていひょう): Network diagram
• クリティカルパス: Critical path
• 最早開始時刻 (さいそうかいしじこく): Earliest start time
• 工期 (こうき): Construction period, duration'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 62 and q.correct_answer = 0;

-- No.63
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which combination of words appropriately fills blanks イ to ニ in the following text about the safety management of formwork shoring?
・When assembling formwork shoring, the employer must prepare [イ] and assemble it according to [イ].
・When carrying out concrete placing, the employer must inspect the formwork shoring [ロ].
・The [ハ] for assembling formwork shoring, etc. must monitor the use of fall-arrest equipment and hard hats during work.
・The [ハ] for assembling formwork shoring, etc. must check materials for defects, inspect equipment and tools, and remove [ニ].',
  options_en = '["イ: an assembly drawing　ロ: before starting work that day　ハ: observer　ニ: defective items", "イ: specifications　ロ: by the day before the work　ハ: operations chief　ニ: loose rust", "イ: an assembly drawing　ロ: before starting work that day　ハ: operations chief　ニ: defective items", "イ: specifications　ロ: by the day before the work　ハ: observer　ニ: loose rust"]'::jsonb,
  explanation_en = 'Correct answer: (3).
• イ = 組立図: an assembly drawing must be prepared and followed.
• ロ = その日の作業を開始する前: inspect before starting work on the day of concrete placing.
• ハ = 作業主任者: monitoring protective equipment and checking materials and tools are duties of the operations chief.
• ニ = 不良品: remove defective items.
(3) Correct: all four fit.
(1) Wrong: ハ must be 作業主任者, not 監視員.
(2) Wrong: イ, ロ and ニ are wrong.
(4) Wrong: イ, ロ, ハ and ニ are all wrong.
Vocabulary:
• 型枠支保工 (かたわくしほこう): Formwork shoring
• 組立図 (くみたてず): Assembly drawing
• 作業主任者 (さぎょうしゅにんしゃ): Operations chief
• 打設 (だせつ): Placing (concrete)
• 不良品 (ふりょうひん): Defective product'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 63 and q.correct_answer = 2;

-- No.64
update public.questions q set
  question_en = 'Under the Safety Ordinance for Cranes, which combination of words correctly fills blanks イ to ニ in the following text about what an employer must do for work using a mobile crane?
・Indications or other measures must be provided so that the operator and slingers can always know the [イ].
・When strong wind is expected to make the work dangerous, the work must be [ロ].
・For mobile crane work, fixed signals must be decided and a [ハ] must in principle be appointed.
・The work method, the method of preventing overturning, the assignment of workers and the chain of command must be decided and [ニ] before work starts.',
  options_en = '["イ: rated load　ロ: carried out with care　ハ: signal person　ニ: reported to the client", "イ: rated load　ロ: stopped　ハ: signal person　ニ: made known to the workers concerned", "イ: center of gravity of the load　ロ: stopped　ハ: observer　ニ: reported to the client", "イ: center of gravity of the load　ロ: carried out with care　ハ: observer　ニ: made known to the workers concerned"]'::jsonb,
  explanation_en = 'Correct answer: (2).
• イ = 定格荷重: the operator and slingers must know the rated load.
• ロ = 中止: stop work when strong wind causes danger.
• ハ = 合図者: appoint a signal person.
• ニ = 関係労働者に周知させ: make them known to the workers concerned.
(2) Correct: all four fit.
(1) Wrong: in strong wind work must stop, not continue with care; there is no need to report to the client.
(3) Wrong: イ, ハ and ニ are wrong.
(4) Wrong: イ, ロ and ハ are wrong.
Vocabulary:
• 移動式クレーン (いどうしきクレーン): Mobile crane
• 定格荷重 (ていかくかじゅう): Rated load
• 玉掛け (たまがけ): Slinging
• 合図者 (あいずしゃ): Signal person
• 周知 (しゅうち): Making known to all'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 64 and q.correct_answer = 1;

-- No.65
update public.questions q set
  question_en = 'Which combination lists ALL and ONLY the appropriate statements among ① to ④ about what can be read from the histogram below, which summarizes measured data (integers)?
① The maximum value of the measured data is 10.
② The mean value of the measured data is 6.
③ The range of the measured data is 6.
④ The total number of measured data is 30.',
  options_en = '["①③", "②④", "①②③", "②③④"]'::jsonb,
  explanation_en = 'Correct answer: (2).
Reading the graph: value 4 has frequency 4; 5 has 6; 6 has 10; 7 has 6; 8 has 4.
① Wrong: the maximum value is 8; 10 is the highest frequency, not a measured value.
② Correct: the graph is symmetrical about 6; mean = (4×4 + 5×6 + 6×10 + 7×6 + 8×4) ÷ 30 = 180 ÷ 30 = 6.
③ Wrong: range = 8 − 4 = 4.
④ Correct: 4 + 6 + 10 + 6 + 4 = 30.
(2) Correct: it contains exactly ②④.
(1) Wrong: ① and ③ are both wrong.
(3) Wrong: it contains ① and ③ and lacks ④.
(4) Wrong: it contains ③.
Vocabulary:
• ヒストグラム: Histogram
• 度数 (どすう): Frequency
• 範囲 (はんい): Range (R)
• 総数 (そうすう): Total number'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 65 and q.correct_answer = 1;

-- No.66
update public.questions q set
  question_en = 'Which combination lists ALL and ONLY the appropriate statements among ① to ④ about quality control of embankment compaction?
① In the quality specification system, the quality required of the embankment is stated in the specifications and the compaction method is left to the contractor.
② In the method specification system, the type of compaction machine, number of passes, spreading thickness of the fill material, etc. are specified.
③ An embankment is compacted so as to raise its permeability by reducing the air voids in the soil.
④ Construction with ICT construction machines is expected to improve productivity, support work style reform and be used for quality control, etc.',
  options_en = '["①②", "①③", "①②④", "②③④"]'::jsonb,
  explanation_en = 'Correct answer: (3).
① Correct: the 品質規定方式 specifies the quality to be achieved; the contractor chooses the method.
② Correct: the 工法規定方式 specifies the machine, number of passes and spreading thickness.
③ Wrong: compaction reduces air voids to LOWER permeability and raise strength and stability.
④ Correct: ICT construction raises productivity and helps quality control.
(3) Correct: it contains exactly ①②④.
(1) Wrong: ④ is missing.
(2) Wrong: it contains ③ and lacks ② and ④.
(4) Wrong: it contains ③ and lacks ①.
Vocabulary:
• 締固め (しめかため): Compaction
• 盛土 (もりど): Embankment, fill
• 敷均し厚さ (しきならしあつさ): Spreading thickness
• 透水性 (とうすいせい): Permeability
• 空気間隙 (くうきかんげき): Air voids'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R6-1' and q.question_number = 66 and q.correct_answer = 2;

commit;

-- Báo cho API biết cột mới
notify pgrst, 'reload schema';

-- Kiểm tra: phải ra 66
select count(*) as da_dich from public.questions q join public.exams e on e.id = q.exam_id
where e.year_label = 'R6-1' and q.question_en is not null;
