-- Bản dịch tiếng Anh đề R8-1 (No.1–66). Sinh bởi scripts/export_en_sql.py — sửa ở scripts/data/R8-1/en_*.json rồi xuất lại.
-- Chạy trong Supabase → SQL Editor. Chỉ thêm / ghi 3 cột tiếng Anh, không đụng dữ liệu cũ; chạy lại vẫn an toàn.

begin;

alter table public.questions add column if not exists question_en text;
alter table public.questions add column if not exists options_en jsonb;
alter table public.questions add column if not exists explanation_en text;

-- No.1
update public.questions q set
  question_en = 'Using the symbols in the schematic diagram of soil composition, which formula correctly gives the degree of saturation $S_r$?',
  options_en = '["$S_r = \\frac{V_w}{V_v} \\times 100$ (volume of water / volume of voids)", "$S_r = \\frac{m_w}{m_s} \\times 100$ (mass of water / mass of soil particles)", "$S_r = \\frac{V_v}{V} \\times 100$ (volume of voids / total volume)", "$S_r = \\frac{m_s}{V_s} \\times 100$ (mass of soil particles / volume of soil particles)"]'::jsonb,
  explanation_en = 'Correct answer: (1).
The degree of saturation $S_r$ is the percentage of the void volume $V_v$ (= $V_a + V_w$) that is filled with water: $S_r = \frac{V_w}{V_v} \times 100$ (%). $S_r = 100\%$ means fully saturated soil; $S_r = 0\%$ means completely dry soil.
(2) Wrong: $\frac{m_w}{m_s} \times 100$ is the water content $w$ (含水比), which is based on mass, not the degree of saturation.
(3) Wrong: $\frac{V_v}{V} \times 100$ is the porosity $n$ (間隙率).
(4) Wrong: $\frac{m_s}{V_s}$ is the density of soil particles $\rho_s$ (土粒子の密度), in $\text{g/cm}^3$, and is not multiplied by 100.
Vocabulary:
• 飽和度 (ほうわど): Degree of saturation
• 間隙 (かんげき): Voids, pores
• 含水比 (がんすいひ): Water content
• 間隙率 (かんげきりつ): Porosity
• 土粒子 (どりゅうし): Soil particle'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 1 and q.correct_answer = 0;

-- No.2
update public.questions q set
  question_en = 'Which combination of words correctly fills blanks イ to ニ in the following text about the grain size accumulation curve of soil?
・A soil like curve ①, with a gentle slope, contains particles over a wide range of sizes. Smaller particles fill the voids between larger ones, so a high density can be obtained. The grain size distribution is therefore [イ].
・A soil like curve ②, with a steep curve over a narrow range of sizes, has uniform particles whose voids are hard to fill. The grain size distribution is therefore [ロ].
・The uniformity coefficient $U_c$ shows the slope of the curve and is given by $U_c = \frac{D_{60}}{D_{10}}$. The [ハ] this value is, the wider the range of particle sizes; the [ニ] it is, the more uniform the particle size.',
  options_en = '["イ: good　ロ: poor　ハ: larger　ニ: smaller", "イ: poor　ロ: good　ハ: smaller　ニ: larger", "イ: poor　ロ: good　ハ: larger　ニ: smaller", "イ: good　ロ: poor　ハ: smaller　ニ: larger"]'::jsonb,
  explanation_en = 'Correct answer: (1).
・(イ) Curve ① is gentle: particle sizes are widely spread and small grains fill the voids between large ones → easy to compact, high density → GOOD grading (よい).
・(ロ) Curve ② is steep: particle sizes are uniform and the voids are hard to fill → POOR grading (悪い).
・(ハ)(ニ) $U_c = \frac{D_{60}}{D_{10}}$ ($D_{60}$, $D_{10}$: particle sizes at 60% and 10% passing). The LARGER $U_c$ is, the wider the range of sizes (大きい); the SMALLER it is, the more uniform the sizes (小さい). In general, $U_c \geq 10$ is regarded as well graded.
(2), (3) Wrong: they reverse good and poor for curves ① and ②. (2), (4) Wrong: they reverse the meaning of a large and small $U_c$.
Vocabulary:
• 粒径加積曲線 (りゅうけいかせききょくせん): Grain size accumulation curve
• 粒度分布 (りゅうどぶんぷ): Grain size distribution, grading
• 均等係数 (きんとうけいすう): Uniformity coefficient
• 間隙 (かんげき): Voids
• 締固め (しめかため): Compaction'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 2 and q.correct_answer = 0;

-- No.3
update public.questions q set
  question_en = 'Which bending moment diagram is appropriate when a uniformly distributed load $w$ acts on the simple beam shown below?
Ignore the self-weight of the beam.',
  options_en = '["Figure (1): straight-line diagram, positive (+) at end A and negative (−) at end B", "Figure (2): bent-line diagram, negative (−) at both ends and positive (+) at midspan", "Figure (3): trapezoidal diagram, positive (+), zero at both supports", "Figure (4): parabolic diagram, positive (+), maximum at midspan"]'::jsonb,
  explanation_en = 'Correct answer: (4).
For a simple beam of span $L$ under a uniformly distributed load $w$, the support reactions are $R_A = R_B = \frac{wL}{2}$. The moment at distance $x$ from A is $M(x) = \frac{wL}{2}x - \frac{w x^2}{2}$ → a quadratic function (parabola), with $M = 0$ at both supports and a maximum at midspan of $M_{max} = \frac{wL^2}{8}$. The sign is positive (tension on the bottom side).
(1) Wrong: the moment is not zero at supports A and B and it changes sign, which contradicts the pin and roller supports of a simple beam (M = 0).
(2) Wrong: negative moments at both ends are typical of a beam fixed at both ends, not a simple beam; also, a bent straight line is not a parabola.
(3) Wrong: a trapezoidal diagram (straight lines) belongs to a beam under two symmetrical concentrated loads; a uniformly distributed load gives a curve.
Vocabulary:
• 単純梁 (たんじゅんばり): Simple beam
• 等分布荷重 (とうぶんぷかじゅう): Uniformly distributed load
• 曲げモーメント図 (まげモーメントず): Bending moment diagram
• 反力 (はんりょく): Reaction force
• 放物線 (ほうぶつせん): Parabola'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 3 and q.correct_answer = 3;

-- No.4
update public.questions q set
  question_en = 'When the seesaw in the figure below is balanced, which value of the load $P_1$ at the point of action is correct?',
  options_en = '["$P_1 = 15$ kN", "$P_1 = 20$ kN", "$P_1 = 25$ kN", "$P_1 = 30$ kN"]'::jsonb,
  explanation_en = 'Correct answer: (2).
Step 1: Read the figure. $P_1$ is 2 m to the left of the fulcrum (支点); $P_2 = 10$ kN is 2 m to the right; $P_3 = 5$ kN is 2 + 2 = 4 m to the right.
Step 2: Moment equilibrium about the fulcrum: counterclockwise moment = clockwise moment.
$P_1 \times 2 = P_2 \times 2 + P_3 \times 4$
Step 3: Substitute the values: $P_1 \times 2 = 10 \times 2 + 5 \times 4 = 20 + 20 = 40$ (kN·m) → $P_1 = \frac{40}{2} = 20$ kN.
(1) 15 kN: the moment is 30 kN·m < 40 kN·m, so the right side goes down. (3) 25 kN and (4) 30 kN: the moments are 50 and 60 kN·m > 40 kN·m, so the left side goes down → not balanced.
Vocabulary:
• 釣り合い (つりあい): Balance, equilibrium
• 支点 (してん): Fulcrum, support
• 作用点 (さようてん): Point of action
• 力点 (りきてん): Point of effort
• モーメント: Moment'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 4 and q.correct_answer = 1;

-- No.5
update public.questions q set
  question_en = 'When the velocity of the water passing through the steady-flow pipe shown below is $v_1 = 3.0$ m/s, which value of $v_2$ is correct?
Ignore the energy loss due to the enlargement of the section.',
  options_en = '["$v_2 = 0.16$ m/s", "$v_2 = 0.32$ m/s", "$v_2 = 0.60$ m/s", "$v_2 = 0.75$ m/s"]'::jsonb,
  explanation_en = 'Correct answer: (4).
Step 1: In steady flow the discharge is constant (continuity equation): $Q = A_1 v_1 = A_2 v_2$.
Step 2: For a circular section $A = \frac{\pi D^2}{4}$, so $\frac{A_1}{A_2} = \left(\frac{D_1}{D_2}\right)^2 = \left(\frac{10}{20}\right)^2 = \frac{1}{4}$.
Step 3: $v_2 = v_1 \times \frac{A_1}{A_2} = 3.0 \times \frac{1}{4} = 0.75$ m/s.
(1) 0.16 m/s, (2) 0.32 m/s and (3) 0.60 m/s are all wrong: they do not match the calculation. A common mistake is to use the diameter ratio $\frac{10}{20}$ (→ 1.5 m/s) instead of the area ratio (diameter squared).
Vocabulary:
• 定常流 (ていじょうりゅう): Steady flow
• 流速 (りゅうそく): Flow velocity
• 流量 (りゅうりょう): Discharge, flow rate
• 断面積 (だんめんせき): Cross-sectional area
• 連続の式 (れんぞくのしき): Continuity equation'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 5 and q.correct_answer = 3;

-- No.6
update public.questions q set
  question_en = 'Which of the following statements about construction machinery used for earthworks is NOT appropriate?',
  options_en = '["A backhoe is suitable for excavating below the level of the machine.", "A loading shovel is suitable for excavating above the level of the machine.", "A road roller can change the ground contact pressure of its tires.", "A vibratory roller can compact with more than its own weight thanks to the exciting force generated by its vibration mechanism."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: the machine whose ground contact pressure can be changed, by adjusting tire pressure and ballast (バラスト), is the pneumatic tire roller (タイヤローラ). A road roller (ロードローラ: macadam or tandem type) has steel drums, not tires.
(1) Correct: a backhoe''s bucket faces the machine and digs by pulling → suited to digging below the machine (foundations, trenches).
(2) Correct: a loading shovel''s bucket faces forward and digs by pushing upward → suited to digging above the machine (cut slopes, quarrying).
(4) Correct: a vibratory roller uses an exciting force, so it compacts more strongly than its weight alone would; it is effective on sandy soil and graded crushed stone.
Vocabulary:
• 掘削 (くっさく): Excavation
• 転圧 (てんあつ): Rolling compaction
• 接地圧 (せっちあつ): Ground contact pressure
• 起振力 (きしんりょく): Exciting (vibrating) force
• 自重 (じじゅう): Self-weight'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 6 and q.correct_answer = 2;

-- No.7
update public.questions q set
  question_en = 'Which combination of soil "Test name" and "Use of test results" is NOT appropriate?
[Test name] [Use of test results]',
  options_en = '["CBR test … Design of asphalt pavement", "Soil permeability test … Assessment of ground liquefaction", "Soil consolidation test … Estimation of settlement of cohesive ground", "Soil compaction test using a rammer … Compaction control of embankments"]'::jsonb,
  explanation_en = '(2) is the combination that is NOT appropriate.
(2) Wrong: the permeability test (透水試験) gives the coefficient of permeability $k$, used to evaluate how easily water passes through the soil, calculate inflow into excavations and design groundwater lowering. Liquefaction assessment (液状化の判定) uses the grain size test (粒度試験) and the N-value from the standard penetration test (標準貫入試験).
(1) Correct: the CBR of the subgrade (設計CBR) is used to determine the thickness of asphalt pavement layers.
(3) Correct: the consolidation test gives the compression index and coefficient of consolidation → used to estimate the amount and time of settlement of cohesive (clay) ground.
(4) Correct: the compaction test gives the maximum dry density and optimum water content → the reference for density control during embankment construction.
Vocabulary:
• 透水試験 (とうすいしけん): Permeability test
• 液状化 (えきじょうか): Liquefaction
• 圧密試験 (あつみつしけん): Consolidation test
• 沈下量 (ちんかりょう): Amount of settlement
• 締固め (しめかため): Compaction'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 7 and q.correct_answer = 1;

-- No.8
update public.questions q set
  question_en = 'Which of the following statements about road embankment construction is appropriate?',
  options_en = '["For the subgrade (路床), the finished thickness of one layer after compaction is generally 30 cm or less.", "For the embankment body (路体), the finished thickness of one layer after compaction is generally 50 cm or less.", "In embankment construction, the fill material is spread horizontally and compacted evenly.", "When the natural water content of the fill material is outside the range of the placement water content, its grading must be adjusted."]'::jsonb,
  explanation_en = '(3) is the appropriate statement.
(3) Correct: fill must be spread in horizontal layers of even thickness and compacted uniformly so that the embankment is evenly dense and differential settlement is avoided.
(1) Wrong: for the subgrade (路床), the finished thickness of one layer is generally 20 cm or less (not 30 cm).
(2) Wrong: for the embankment body (路体), the finished thickness of one layer is generally 30 cm or less (not 50 cm).
(4) Wrong: when the natural water content is outside the placement range, the WATER CONTENT must be adjusted (含水比調整): aerate and dry the soil (ばっ気乾燥) if it is too wet, or sprinkle water (散水) if it is too dry. Adjusting the grading is not the remedy.
Vocabulary:
• 盛土 (もりど): Embankment, fill
• 路床 (ろしょう): Subgrade (about 1 m of soil directly below the pavement)
• 路体 (ろたい): Embankment body (the part below the subgrade)
• 敷き均し (しきならし): Spreading and leveling
• 含水比 (がんすいひ): Water content'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 8 and q.correct_answer = 2;

-- No.9
update public.questions q set
  question_en = 'Which of the following statements about improvement methods for soft ground is NOT appropriate?',
  options_en = '["Surface treatment methods include the sand mat method, in which lime or cement is mixed into the surface layer.", "Replacement methods include the excavation and replacement method, in which soft ground is excavated and replaced with good-quality material.", "Dewatering methods include the deep well method, in which water is drained using submersible pumps, etc.", "Solidification methods include the deep mixing method, in which a stabilizer and soft soil are mixed in the ground."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: the sand mat method (サンドマット工法) spreads a layer of sand about 0.5–1.2 m thick over soft ground to act as an upper drainage layer and let construction machines travel. Mixing lime or cement into the surface soil is the surface mixing method (表層混合処理工法).
(2) Correct: the excavation and replacement method (掘削置換工法) removes the soft soil and replaces it with good-quality material.
(3) Correct: the deep well method (ディープウェル工法) pumps water from wells with submersible pumps to lower the groundwater level, which raises the effective stress and promotes consolidation.
(4) Correct: the deep mixing method (深層混合処理工法) mixes a stabilizer (cement, lime) with soft soil in the ground to form columns or blocks of improved soil.
Vocabulary:
• 軟弱地盤 (なんじゃくじばん): Soft ground
• 表層処理工法 (ひょうそうしょりこうほう): Surface treatment method
• 置換工法 (ちかんこうほう): Replacement method
• 脱水工法 (だっすいこうほう): Dewatering method
• 固結工法 (こけつこうほう): Solidification method'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 9 and q.correct_answer = 0;

-- No.10
update public.questions q set
  question_en = 'Which concrete admixture evenly produces a large number of fine, independent air bubbles in concrete?',
  options_en = '["Water-reducing agent", "Shrinkage-reducing agent", "Air-entraining (AE) agent", "Superplasticizer (flowing agent)"]'::jsonb,
  explanation_en = '(3) is the appropriate answer.
(3) Correct: an AE agent (AE剤) evenly produces many tiny independent bubbles (エントレインドエア). They act like small ball bearings, improving workability (ワーカビリティー) and greatly increasing resistance to freezing and thawing (凍結融解抵抗性).
(1) Wrong: a water-reducing agent (減水剤) disperses cement particles so that less mixing water is needed for the same slump; its purpose is not to create air bubbles.
(2) Wrong: a shrinkage-reducing agent (収縮低減剤) lowers the surface tension of the pore water to reduce drying shrinkage and limit cracking.
(4) Wrong: a superplasticizer (流動化剤) is added to already mixed concrete to temporarily increase its fluidity (slump).
Vocabulary:
• 混和剤 (こんわざい): (Chemical) admixture
• 気泡 (きほう): Air bubble
• 減水剤 (げんすいざい): Water-reducing agent
• 収縮 (しゅうしゅく): Shrinkage
• 流動化剤 (りゅうどうかざい): Superplasticizer'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 10 and q.correct_answer = 2;

-- No.11
update public.questions q set
  question_en = 'Which of the following statements about placing concrete is appropriate?',
  options_en = '["Placed concrete is moved sideways within the formwork.", "Before placing, check the arrangement of reinforcement and formwork, cleanliness, etc.", "The height from the outlet of the pump pipe, etc. to the placing surface is 2.0 m or less.", "When placing in two or more layers, the height of each layer is 1.0 m or less."]'::jsonb,
  explanation_en = '(2) is the appropriate statement.
(2) Correct: before placing, check that the position and spacing of the reinforcement and the formwork match the drawings, and that the inside of the formwork is clean (no debris, standing water, etc.).
(1) Wrong: concrete must not be moved sideways in the formwork with an internal vibrator, etc., because this causes segregation (材料分離). Place it close to its final position.
(3) Wrong: the standard height from the outlet of a pump pipe, chute or hopper to the placing surface is 1.5 m or less, to prevent segregation.
(4) Wrong: when placing in layers, the standard height of each layer is 40–50 cm or less (so that the internal vibrator can compact it fully), not 1.0 m.
Vocabulary:
• 打込み (うちこみ): Placing concrete
• 型枠 (かたわく): Formwork
• 鉄筋 (てっきん): Reinforcing bar
• 吐出口 (はきだしぐち): Outlet, discharge port
• 材料分離 (ざいりょうぶんり): Segregation'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 11 and q.correct_answer = 1;

-- No.12
update public.questions q set
  question_en = 'Which of the following statements about various types of concrete is NOT appropriate?',
  options_en = '["With mass concrete, attention must be paid to cracks caused by compressive stress due to the heat of hydration of cement.", "Expansive concrete uses the effect of expansion to prevent cracks caused by volume change from forming or growing.", "Cold weather concreting is carried out when the daily mean temperature is expected to be 4℃ or lower.", "Superplasticized (flowing) concrete is premixed fresh concrete to which a superplasticizer is added to increase fluidity; its slump is in principle 18 cm or less."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: in mass concrete (マスコンクリート), the heat of hydration makes the inside hotter than the surface. The temperature difference and restrained contraction on cooling produce TENSILE stress (引張応力), which causes thermal cracks (温度ひび割れ). Concrete is strong in compression, so compressive stress is not the cause.
(2) Correct: expansive concrete uses an expansive additive (膨張材) to compensate for shrinkage and prevent cracks due to volume change.
(3) Correct: when the daily mean temperature is expected to be 4℃ or lower, cold weather concreting (寒中コンクリート) is required to prevent early freezing.
(4) Correct: the slump of superplasticized concrete (流動化コンクリート) after the agent is added is in principle 18 cm or less.
Vocabulary:
• マスコンクリート: Mass concrete
• 水和熱 (すいわねつ): Heat of hydration
• 圧縮応力 (あっしゅくおうりょく): Compressive stress
• 膨張 (ぼうちょう): Expansion
• 寒中コンクリート (かんちゅう): Cold weather concrete'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 12 and q.correct_answer = 0;

-- No.13
update public.questions q set
  question_en = 'Which of the following statements about curing concrete is NOT appropriate?',
  options_en = '["During the curing period, protect the concrete so that no harmful stress or deformation is applied to it.", "The standard number of days of moist curing is longer for ordinary Portland cement than for blended cement.", "Keep the concrete moist so that the hydration reaction proceeds sufficiently.", "To keep the concrete moist, use water sprinkling, curing mats, etc."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: blended cement (混合セメント: type B Portland blast-furnace slag cement and fly ash cement) gains strength more slowly, so it needs LONGER moist curing. The standard periods (daily mean temperature of 15℃ or higher) are 5 days for ordinary Portland cement, 7 days for type B blended cement and 3 days for high-early-strength cement. The statement is reversed.
(1) Correct: during curing, avoid vibration, impact and loading that would cause harmful stress or deformation.
(3) Correct: moist curing keeps the water needed for cement hydration, so the concrete reaches its strength and durability.
(4) Correct: moisture is kept by sprinkling, curing mats, wet burlap, ponding or spraying a curing compound.
Vocabulary:
• 養生 (ようじょう): Curing
• 湿潤養生 (しつじゅんようじょう): Moist curing
• 混合セメント: Blended cement
• 普通ポルトランドセメント: Ordinary Portland cement
• 散水 (さんすい): Water sprinkling'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 13 and q.correct_answer = 1;

-- No.14
update public.questions q set
  question_en = 'Which of the following statements about the inner excavation (nakabori) method for precast piles is NOT appropriate?',
  options_en = '["The pile is sunk while the soil inside the precast pile is excavated with an earth auger.", "Pile tip treatment methods include the final driving method and the cement milk jet mixing method.", "A greater bearing capacity is obtained than with driving or vibration methods.", "Noise and vibration during construction are lower than with driving or vibration methods."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: excavating inside the pile disturbs and loosens the soil around and below the pile tip, so the bearing capacity is generally SMALLER than that of driven piles (hammer or vibration), which compact the surrounding soil. This is why pile tip treatment is needed.
(1) Correct: this is the principle of the 中掘り method: soil inside a hollow pile (steel pipe or spun concrete) is removed with an earth auger while the pile is sunk.
(2) Correct: tip treatment includes final driving with a hammer (最終打撃方式), cement milk jet mixing (セメントミルク噴出攪拌方式) and concrete placing at the tip.
(4) Correct: with no continuous hammering, noise and vibration are low, which suits urban areas.
Vocabulary:
• 既製杭 (きせいぐい): Precast pile
• 中掘り (なかぼり): Inner excavation (of a pile)
• 貫入 (かんにゅう): Penetration, sinking
• 支持力 (しじりょく): Bearing capacity
• 騒音 (そうおん)・振動 (しんどう): Noise, vibration'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 14 and q.correct_answer = 2;

-- No.15
update public.questions q set
  question_en = 'Which combination of cast-in-place pile "Method" and "Main equipment/material for protecting the borehole wall" is appropriate?
[Method] [Main equipment/material for protecting the borehole wall]',
  options_en = '["Earth drill method … Stand pipe", "Shinso (deep foundation shaft) method … Earth retaining material (liner plate)", "All-casing method … Stabilizing fluid (bentonite slurry)", "Reverse circulation method … Casing tube"]'::jsonb,
  explanation_en = '(2) is the appropriate combination.
(2) Correct: in the 深礎 method, the shaft is dug by hand or small machine while corrugated steel rings (ライナープレート) are installed to hold the wall.
(1) Wrong: the earth drill method (アースドリル工法) protects the wall with a short surface casing (表層ケーシング) and stabilizing fluid (bentonite).
(3) Wrong: the all-casing method (オールケーシング工法) protects the wall with casing tubes (ケーシングチューブ) over the full depth.
(4) Wrong: the reverse circulation method (リバースサーキュレーション工法) uses a stand pipe (スタンドパイプ) at the top and hydrostatic pressure (water level in the hole at least 2 m above groundwater).
Vocabulary:
• 場所打ち杭 (ばしょうちぐい): Cast-in-place pile
• 孔壁 (こうへき): Borehole wall
• 安定液 (あんていえき): Stabilizing fluid (bentonite)
• 土留め (どどめ): Earth retaining
• ケーシング: Casing'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 15 and q.correct_answer = 1;

-- No.16
update public.questions q set
  question_en = 'Which combination of earth retaining wall "Type" and "Characteristics" is appropriate?
[Type] [Characteristics]',
  options_en = '["Column-type pile wall … High rigidity; suitable for deep excavation.", "Diaphragm wall … Applicable to all kinds of ground and more economical than the others.", "Steel sheet pile … Small deflection during excavation and easy to construct.", "Soldier piles and lagging … High watertightness; suitable for ground with a high groundwater level."]'::jsonb,
  explanation_en = '(1) is the appropriate combination.
(1) Correct: a column-type pile wall (柱列杭, e.g. a soil-cement column wall with H-section cores) has high rigidity and good watertightness, and can be used for deep excavations.
(2) Wrong: a diaphragm wall (連続地中壁) has very high rigidity and watertightness and suits many kinds of ground and very deep excavations, but its cost is HIGH, so it is not more economical than the others.
(3) Wrong: steel sheet piles (鋼矢板) are watertight and relatively easy to install, but their rigidity is low, so deflection during excavation is LARGE.
(4) Wrong: soldier piles and lagging (親杭・横矢板) have gaps between the boards and are NOT watertight, so they are unsuitable for ground with a high groundwater level (soil and sand wash out easily).
Vocabulary:
• 土留め壁 (どどめかべ): Earth retaining wall
• 剛性 (ごうせい): Rigidity
• 鋼矢板 (こうやいた): Steel sheet pile
• たわみ: Deflection
• 遮水性 (しゃすいせい): Watertightness'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 16 and q.correct_answer = 0;

-- No.17
update public.questions q set
  question_en = 'Which of the following statements about steel is NOT appropriate?',
  options_en = '["Steel shows plasticity until the stress reaches the elastic limit, and elasticity beyond it.", "In the plastic range, even if the stress is returned to zero, the strain does not return to zero and a permanent strain remains.", "Durability is required so that strength, toughness, etc. are maintained over a long period.", "Steel suffering from severe fatigue may fail suddenly."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: it is reversed. Below the elastic limit (弾性限度), steel is ELASTIC (it returns to its original shape when unloaded, and stress is proportional to strain by Hooke''s law). Beyond that limit, it becomes PLASTIC (塑性).
(2) Correct: in the plastic range, a permanent strain (永久ひずみ) remains after the load is removed.
(3) Correct: structural steel needs durability (against rust, fatigue, etc.) to keep its strength and toughness (靭性) throughout the life of the structure.
(4) Correct: under repeated loads, fatigue cracks (疲労亀裂) can form and steel can fail suddenly even at a stress below its yield strength.
Vocabulary:
• 鋼材 (こうざい): Steel material
• 応力度 (おうりょくど): Stress (intensity)
• 弾性 (だんせい): Elasticity
• 塑性 (そせい): Plasticity
• ひずみ: Strain
• 疲労 (ひろう): Fatigue'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 17 and q.correct_answer = 0;

-- No.18
update public.questions q set
  question_en = 'Which of the following statements about high-strength bolts used in steel road bridges is NOT appropriate?',
  options_en = '["High-strength bolts must be long enough to tighten the members sufficiently.", "High-strength bolts must be tightened so that the design bolt axial force is obtained.", "The tightening inspection of high-strength bolts by the torque method is carried out several days later, when the torque coefficient has stabilized.", "The tightening inspection by the turn-of-nut method confirms that the rotation angle of the markings is within the specified range."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: the torque coefficient (トルク係数値) changes with time (lubricant drying, rust, etc.), so inspection by the torque method (トルク法) must be done PROMPTLY after tightening (締付け後速やかに), not several days later.
(1) Correct: the bolt must be long enough that the required length of thread projects beyond the nut after tightening.
(2) Correct: a friction joint works properly only when the design axial force is obtained (bolts are usually tightened to about 10% more).
(4) Correct: with the turn-of-nut method (回転法), the rotation angle of the markings (マーキング) on the bolt, nut and splice plate is checked visually.
Vocabulary:
• 高力ボルト (こうりょくボルト): High-strength bolt
• 軸力 (じくりょく): Axial force
• トルク法: Torque method
• 回転法 (かいてんほう): Turn-of-nut method
• 締付け (しめつけ): Tightening'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 18 and q.correct_answer = 2;

-- No.19
update public.questions q set
  question_en = 'Which of the following statements about the durability of concrete structures is NOT appropriate?',
  options_en = '["As a measure against frost damage, use an AE agent or an AE water-reducing agent.", "As a measure against alkali-silica reaction, use normal high-early-strength Portland cement.", "As the carbonation of concrete progresses, the reinforcing bars corrode more easily.", "Chemical attack is likely to occur in hot spring areas, sewer pipes, etc."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: measures against alkali-silica reaction (アルカリシリカ反応, ASR) are: using non-reactive (無害) aggregate, using blended cement that suppresses the reaction (type B or C blast-furnace slag cement or fly ash cement), or limiting the total alkali in the concrete to 3.0 kg/m³ or less. Normal high-early-strength Portland cement is not an ASR measure.
(1) Correct: the air bubbles created by an AE agent absorb the pressure of freezing water → they prevent frost damage (凍害).
(3) Correct: CO₂ reduces the alkalinity of concrete (carbonation, 中性化) and destroys the passive film protecting the steel → the bars rust easily.
(4) Correct: acids and sulfates in hot spring areas and H₂S gas in sewers cause chemical attack (化学的侵食).
Vocabulary:
• 耐久性 (たいきゅうせい): Durability
• 凍害 (とうがい): Frost damage
• アルカリシリカ反応: Alkali-silica reaction
• 中性化 (ちゅうせいか): Carbonation (neutralization)
• 腐食 (ふしょく): Corrosion'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 19 and q.correct_answer = 1;

-- No.20
update public.questions q set
  question_en = 'Which of the following statements about soil materials used for river levees is NOT appropriate?',
  options_en = '["Materials whose slopes do not slide easily when saturated with water are preferable.", "Materials of a single particle size are preferable for achieving satisfactory compaction.", "Materials without compressive deformation or swelling that would impair the stability of the levee body are preferable.", "Materials that do not easily develop slope slides, cracks, etc. under environmental changes such as flooding and drying are preferable."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: soil of a single particle size is very hard to compact because there are no small grains to fill the voids. Good levee material is well graded (粒度分布のよい), contains many particle sizes, compacts easily and has low permeability.
(1) Correct: when floodwater seeps in and saturates the levee, the material must be strong enough that the slope does not slide.
(3) Correct: avoid highly compressible or swelling materials (organic soil, swelling clay, etc.), which make the levee settle and deform.
(4) Correct: a levee is repeatedly wetted and dried, so the material must resist slope slides (法すべり) and cracking.
Vocabulary:
• 河川堤防 (かせんていぼう): River levee
• 飽和 (ほうわ): Saturation
• 法面 (のりめん): Slope face
• 粒径 (りゅうけい): Particle size
• 膨張性 (ぼうちょうせい): Swelling property'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 20 and q.correct_answer = 1;

-- No.21
update public.questions q set
  question_en = 'Which of the following statements about slope covering works for river revetments is NOT appropriate?',
  options_en = '["Kenchi block masonry is generally constructed where the slope is gentle and the flow velocity is low.", "Concrete grid frame works are difficult to construct where the slope is steep.", "Transverse belt works are installed at regular intervals along the flow direction to isolate sections so that displacement or damage of the revetment does not spread.", "Longitudinal belt works are installed at the top of the slope of the revetment; they make construction there easier and prevent the top of the slope from being destroyed."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: kenchi block masonry (間知ブロック積工) is a stacked type (積工) used on STEEP slopes (steeper than 1:1) and where the flow velocity is HIGH. Where the slope is gentle and the flow slow, block pitching (ブロック張工) or concrete slabs are normally used.
(2) Correct: concrete grid frames cast on the slope are hard to build on steep slopes (the concrete is hard to place and hold), so they are used on gentle slopes.
(3) Correct: transverse belt works (横帯工) divide the revetment into sections along the flow so that damage in one section does not spread.
(4) Correct: longitudinal belt works (縦帯工) are placed at the top of the slope (法肩), making construction easier and protecting that part from failure.
Vocabulary:
• 護岸 (ごがん): Revetment, bank protection
• 法覆工 (のりおおいこう): Slope covering works
• 法勾配 (のりこうばい): Slope gradient
• 流速 (りゅうそく): Flow velocity
• 法肩 (のりかた): Top (shoulder) of slope'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 21 and q.correct_answer = 0;

-- No.22
update public.questions q set
  question_en = 'Which of the following statements about the structure of sabo dams is appropriate?',
  options_en = '["A sabo dam is a structure for quickly passing downstream the sand and gravel flowing out of a mountain stream.", "The embedment of the dam foundation is generally deeper when the foundation ground is rock than when it is sand and gravel.", "A sub-dam is installed to prevent debris flow from directly hitting the main dam.", "An apron is installed to soften the impact of water falling from the main dam and prevent scouring."]'::jsonb,
  explanation_en = '(4) is the appropriate statement.
(4) Correct: the apron (水叩き) is a concrete slab downstream of the main dam that takes the impact of falling water and prevents scouring (洗掘) at the dam toe.
(1) Wrong: a sabo dam stores and regulates sediment (土砂の貯留・調節) and stabilizes the stream bed; it does not pass sand and gravel quickly downstream.
(2) Wrong: the standard embedment is 1 m or more in rock and 2 m or more in sand and gravel → it is SHALLOWER in rock.
(3) Wrong: the sub-dam (副堰堤) is placed downstream of the main dam and, together with the apron, prevents scouring of the main dam foundation by falling water; it does not protect the main dam from debris flow.
Vocabulary:
• 砂防堰堤 (さぼうえんてい): Sabo (erosion control) dam
• 渓流 (けいりゅう): Mountain stream
• 根入れ (ねいれ): Embedment depth
• 土石流 (どせきりゅう): Debris flow
• 洗掘 (せんくつ): Scouring'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 22 and q.correct_answer = 3;

-- No.23
update public.questions q set
  question_en = 'Which of the following statements about landslide prevention works is NOT appropriate?',
  options_en = '["Landslide prevention works are broadly divided into control works and restraint works; control works include channel works and soil removal works, and restraint works include pile works and shaft works.", "Horizontal boring works remove groundwater by drilling toward the aquifer based on the results of groundwater surveys, etc.", "Pile works increase slope stability with steel pipe piles, etc.; the piles are installed where the slip surface in the lower part of the landslide is steep.", "Drainage tunnel works drain water through a tunnel by boring from the tunnel into the aquifer, and are used for large landslides, etc."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: piles (杭工) must be placed in the lower part of the landslide where the slip surface is GENTLE (緩やか) and the ground below it is firm enough to hold the piles. Where the slip surface is steep, the driving force is large and the piles fail easily.
(1) Correct: 抑制工 change natural conditions (water, topography) to reduce movement: drainage channels, horizontal boring, removing soil from the head of the slide, etc.; 抑止工 resist the sliding force with structures: piles, shafts, anchors.
(2) Correct: horizontal boring (横ボーリング工) drills nearly horizontal holes into the aquifer and inserts perforated pipes to drain groundwater.
(4) Correct: drainage tunnels (排水トンネル工) are used when the landslide is large and the aquifer is deep, so that horizontal boring from the surface is not effective.
Vocabulary:
• 地すべり (じすべり): Landslide
• 抑制工 (よくせいこう): Control works
• 抑止工 (よくしこう): Restraint works
• 帯水層 (たいすいそう): Aquifer
• すべり面 (すべりめん): Slip surface'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 23 and q.correct_answer = 2;

-- No.24
update public.questions q set
  question_en = 'Which of the following statements about subgrade construction for asphalt road pavement is NOT appropriate?',
  options_en = '["A constructed subgrade, as the layer supporting traffic loads, must have adequate bearing capacity and resistance to deformation.", "When there is a considerable period between completion of the constructed subgrade and paving, the finished surface is protected.", "The replacement method replaces part or all of the soft existing subgrade soil with good-quality soil.", "The stabilization method mixes the existing subgrade soil with granular materials such as crushed stone and cobbles."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: the stabilization method (安定処理工法) mixes the existing subgrade soil with a STABILIZER such as cement or lime (セメント・石灰) to increase strength and reduce sensitivity to water. Mixing in crushed stone or cobbles is not stabilization.
(1) Correct: the constructed subgrade carries the whole pavement and the traffic load, so it needs sufficient bearing capacity (CBR) and resistance to deformation.
(2) Correct: if left for a long time, rain and traffic damage the surface, so it must be protected (sheets, a protective layer, drainage slopes, etc.).
(3) Correct: the replacement method (置換え工法) excavates the soft subgrade soil and replaces it with good soil.
Vocabulary:
• 構築路床 (こうちくろしょう): Constructed (improved) subgrade
• 支持力 (しじりょく): Bearing capacity
• 置換え (おきかえ): Replacement
• 安定処理 (あんていしょり): Stabilization
• 砕石 (さいせき): Crushed stone'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 24 and q.correct_answer = 3;

-- No.25
update public.questions q set
  question_en = 'Which of the following statements about the construction of asphalt road pavement is NOT appropriate?',
  options_en = '["The standard application rate of tack coat is generally $0.3 \\sim 0.6\\ \\ell/\\mathrm{m}^2$.", "The temperature of the mixture during spreading is generally kept from falling below 110℃.", "If the rolling temperature is too high, hair cracks or deformation may occur.", "Compaction is carried out in the order: initial rolling, secondary rolling, joint rolling, finish rolling."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: the correct order is joint rolling (継目転圧) → initial rolling (初転圧) → secondary rolling (二次転圧) → finish rolling (仕上げ転圧). The joints are rolled first so that they are tight and flat.
(1) Correct: tack coat (タックコート) uses asphalt emulsion at a standard rate of $0.3 \sim 0.6\ \ell/\mathrm{m}^2$.
(2) Correct: the mixture is generally kept at 110℃ or above during spreading (initial rolling at 110–140℃, end of secondary rolling at 70–90℃).
(3) Correct: rolling while the mixture is too hot pushes it out of place and causes hair cracks (ヘアクラック) and deformation.
Vocabulary:
• タックコート: Tack coat
• 散布量 (さんぷりょう): Application rate
• 敷均し (しきならし): Spreading
• 転圧 (てんあつ): Rolling
• 継目 (つぎめ): Joint'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 25 and q.correct_answer = 3;

-- No.26
update public.questions q set
  question_en = 'Which of the following statements about the maintenance and repair of asphalt road pavement is NOT appropriate?',
  options_en = '["The surface treatment method provides a seal layer less than 3 cm thick on the existing pavement.", "The thin overlay method lays a hot asphalt mixture less than 3 cm thick on the existing pavement.", "The milling method cuts away the raised parts of the road surface, etc. to eliminate steps and unevenness.", "The patching method fills local depressions, steps, etc. with sealing material as an emergency measure."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: the patching method (パッチング工法) fills local potholes, depressions and steps with an ASPHALT MIXTURE (hot or cold) as an emergency measure. Filling with sealing material (シール材) is the crack sealing method (シール材注入工法).
(1) Correct: surface treatment (表面処理工法) forms a seal layer (封かん層) less than 3 cm thick, such as a seal coat or slurry seal.
(2) Correct: a thin overlay (薄層オーバーレイ工法) lays hot asphalt mixture less than 3 cm thick.
(3) Correct: milling (切削工法) removes raised parts and ruts to make the surface flat.
Vocabulary:
• 維持修繕 (いじしゅうぜん): Maintenance and repair
• 封かん層 (ふうかんそう): Seal layer
• 切削 (せっさく): Milling, cutting
• 凹凸 (おうとつ): Unevenness
• 充塡 (じゅうてん): Filling'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 26 and q.correct_answer = 3;

-- No.27
update public.questions q set
  question_en = 'Which of the following statements about the construction of ordinary concrete road pavement is NOT appropriate?',
  options_en = '["Concrete is spread with an appropriate surcharge (extra height) so that the whole slab has as uniform a density as possible.", "After surface finishing, the concrete slab is kept dry until it reaches the specified strength.", "Subbase paper, etc. is laid on the subbase so that the concrete slab can expand and contract with temperature changes.", "Joint grooves are made with a cutter by cutting vertically at the specified positions to the required width and depth."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: after surface finishing, the slab must be kept MOIST (湿潤養生: curing membrane, wet mats, sprinkling, etc.) until it reaches the specified strength. Letting it dry causes plastic and drying shrinkage cracks and reduces strength.
(1) Correct: concrete is spread with a suitable surcharge (余盛) so that after compaction it is evenly dense and reaches the design level.
(3) Correct: subbase paper (路盤紙) or plastic film reduces friction between the slab and subbase so the slab can move freely, and stops the subbase from absorbing water from the concrete.
(4) Correct: cut joints (カッタ目地) must be vertical, correctly positioned, and wide and deep enough that cracks occur at the joint.
Vocabulary:
• コンクリート舗装 (ほそう): Concrete pavement
• 余盛 (よもり): Surcharge, extra height
• 乾燥 (かんそう): Drying
• 路盤紙 (ろばんし): Subbase paper
• 目地 (めじ): Joint'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 27 and q.correct_answer = 1;

-- No.28
update public.questions q set
  question_en = 'Which of the following statements about the construction of fill dams is NOT appropriate?',
  options_en = '["In a central core type rockfill dam, impervious soil material is generally used in the center of the dam body.", "Embankment materials for a fill dam are easily obtained near the dam, so haul distances are short and materials can be procured economically.", "Fill dam construction is mainly earthwork by heavy machinery, so temporary facility costs such as concrete plants can be lower than for concrete dams.", "Compared with concrete dams, fill dams generally have a larger dam volume and also require greater foundation rock strength."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: a fill dam does have a larger volume, but its slopes are gentle and its load is spread over a wide area, so it needs LESS foundation strength than a concrete dam and can be built on relatively weak ground. It is concrete dams (especially gravity dams) that need hard bedrock.
(1) Correct: a central core rockfill dam (中央コア型) has an impervious earth core in the middle, with filter layers and rockfill on both sides.
(2) Correct: soil and rock can be taken from near the dam site, so transport costs are low.
(3) Correct: the work is done mainly with excavators, dump trucks and rollers, so large concrete plants are hardly needed.
Vocabulary:
• フィルダム: Fill dam (embankment dam)
• 遮水 (しゃすい): Water sealing
• 盛立 (もりたて): Embankment placing
• 堤体積 (ていたいせき): Dam body volume
• 基礎岩盤 (きそがんばん): Foundation rock'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 28 and q.correct_answer = 3;

-- No.29
update public.questions q set
  question_en = 'Which of the following statements about excavation in the mountain tunneling method is NOT appropriate?',
  options_en = '["Drill-and-blast excavation is used when the ground is hard rock, etc.", "Mechanical excavation has advantages such as less overbreak.", "The pilot heading method excavates the full cross section of the tunnel at once.", "The bench cut method generally divides the tunnel section into an upper half and a lower half for excavation."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: the pilot heading method (導坑先進工法) first drives a small tunnel (導坑) for geological investigation, drainage, etc., and then enlarges it to the full section. Excavating the whole section at once is the full-face method (全断面工法).
(1) Correct: blasting is effective in hard and medium-hard rock.
(2) Correct: mechanical excavation (roadheaders, breakers, etc.) disturbs the surrounding rock less, with less overbreak, vibration and noise.
(4) Correct: the bench cut method (ベンチカット工法) divides the section into upper and lower parts (or more benches) and is widely used where the ground cannot stand on its own over the full face.
Vocabulary:
• 山岳工法 (さんがくこうほう): Mountain tunneling method
• 発破 (はっぱ): Blasting
• 余掘り (よぼり): Overbreak
• 導坑 (どうこう): Pilot heading
• 全断面 (ぜんだんめん): Full face, full section'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 29 and q.correct_answer = 2;

-- No.30
update public.questions q set
  question_en = 'Which of the following statements about coastal wave-dissipating works using precast armor units (wave-dissipating blocks) is NOT appropriate?',
  options_en = '["Random placement is easier to install than layered placement and is stable when installed.", "Randomly placed blocks settle each time they are hit by high waves, gradually interlock better and become stable.", "Layered placement takes more work to install than random placement and is difficult on curved sections of the coastline, etc.", "Layered placement arranges the blocks regularly; they are neatly lined up, look good and are stable."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: random placement (乱積み) is indeed easier, but WHEN FIRST INSTALLED the blocks are not yet well interlocked, so stability is POOR. It only becomes stable gradually after settling under waves (as in (2)).
(2) Correct: this is characteristic of random placement: the blocks settle and interlock better after repeated high waves.
(3) Correct: in layered placement (層積み), each block must be set in a regular pattern, which takes effort and is difficult on curved shorelines.
(4) Correct: layered placement is neat, looks good and is stable from the start.
Vocabulary:
• 消波ブロック (しょうは): Wave-dissipating block
• 乱積み (らんづみ): Random placement
• 層積み (そうづみ): Layered placement
• 据付け (すえつけ): Installation
• かみ合わせ: Interlocking'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 30 and q.correct_answer = 0;

-- No.31
update public.questions q set
  question_en = 'Which of the following statements about work with a grab dredger is NOT appropriate?',
  options_en = '["Overdredging is carried out so that no spots shallower than the planned water depth remain.", "The as-built survey is carried out with an echo sounder, etc. while the grab dredger is still at the work site.", "The standard fleet for grab dredging consists of a grab dredger, a tugboat, a soil barge and an anchor-handling boat.", "A grab dredger cannot be used for dredging in front of structures such as quay walls or in confined areas."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: a grab dredger (グラブ浚渫船) lowers its bucket vertically, so it can dredge accurately right in front of quay walls and revetments and in confined areas. This is its advantage.
(1) Correct: overdredging (余掘) ensures that no spot is shallower than the planned depth, because the dredged bottom can never be perfectly flat.
(2) Correct: the as-built survey is done while the dredger is still on site so that any shallow spots can be dredged again immediately.
(3) Correct: a standard grab dredger is not self-propelled, so the fleet includes the dredger, a tugboat (引船), a soil barge (土運船) and an anchor-handling boat (揚びょう船).
Vocabulary:
• 浚渫 (しゅんせつ): Dredging
• 余掘 (よぼり): Overdredging
• 出来形 (できがた): As-built shape
• 音響測深機 (おんきょうそくしんき): Echo sounder
• 岸壁 (がんぺき): Quay wall'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 31 and q.correct_answer = 3;

-- No.32
update public.questions q set
  question_en = 'Which of the following statements about track construction in railway works is NOT appropriate?',
  options_en = '["Sleepers are selected that are strong enough to support train loads and have a long service life.", "To drain water in the ballast quickly, the roadbed surface is finished level.", "Crushed stone for the ballast must be hard and highly wear-resistant, and is compacted carefully.", "Adjustment of the gaps at rail joints is carried out before summer and winter, when rail expansion and contraction are large."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: to quickly drain water coming down through the ballast (道床), the roadbed surface (路盤面) must be finished with a cross slope (about 3%) toward the sides, not level.
(1) Correct: sleepers (マクラギ) must be strong enough to carry the train load from the rails and must be durable.
(3) Correct: ballast stone must be hard and wear-resistant so that it does not crush, and well compacted so that the track is stable.
(4) Correct: joint gaps (遊間) are adjusted before summer (rails expand → prevents buckling) and winter (rails contract → prevents excessive gaps and broken bolts).
Vocabulary:
• 軌道 (きどう): Track
• マクラギ: Sleeper (railroad tie)
• 道床 (どうしょう): Ballast bed
• 路盤 (ろばん): Roadbed
• 遊間 (ゆうかん): Rail joint gap'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 32 and q.correct_answer = 1;

-- No.33
update public.questions q set
  question_en = 'Which of the following statements about safety measures for works on or near operating railway lines (conventional lines) is NOT appropriate?',
  options_en = '["When heavy machinery is used, work is done carefully from the approach of a train until it has completely passed.", "A dedicated construction manager is stationed at each work site at all times, and more than one is assigned if necessary.", "If the required sighting distance cannot be secured, a relay lookout is placed where the sighting distance can be secured.", "If train operation may be obstructed because of an accident, etc., train protection measures are taken immediately."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: when heavy machinery is used, work must be SUSPENDED (作業を一時中止) from the approach of a train until it has completely passed, not "done carefully". The machine could enter the clearance limit and cause a serious accident.
(2) Correct: the construction manager (工事管理者) must be dedicated and always present at each site.
(3) Correct: when a lookout (見張員) cannot see far enough, a relay lookout (中継見張員) must be added so that approaching trains are reported in time.
(4) Correct: if an accident may obstruct train operation, train protection (列車防護: signals to stop trains, etc.) must be carried out immediately.
Vocabulary:
• 営業線 (えいぎょうせん): Operating line
• 近接 (きんせつ): Close proximity
• 工事管理者 (こうじかんりしゃ): Construction manager
• 見張員 (みはりいん): Lookout
• 列車防護 (れっしゃぼうご): Train protection'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 33 and q.correct_answer = 0;

-- No.34
update public.questions q set
  question_en = 'Which of the following statements about the shield tunneling method is NOT appropriate?',
  options_en = '["In closed-type shields such as the earth pressure balance and slurry types, the hood section and girder section are separated by a bulkhead.", "The slurry shield method transports the muck as a fluid, so a slurry treatment plant is required.", "During shield driving, pay attention to changes in soil, overburden, etc. and keep the face stable so that not too much soil is taken in.", "After shield driving, a void forms around the outside of the segments, so mortar is injected after the ground has stabilized."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: the void outside the lining (テールボイド) must be filled by backfill grouting (裏込め注入) AT THE SAME TIME AS or IMMEDIATELY AFTER the shield advances, so that the surrounding ground does not collapse into it and cause surface settlement. Waiting for the ground to stabilize is too late.
(1) Correct: a closed-type shield has a bulkhead (隔壁) between the front chamber (フード部) and the girder section (ガーダー部), and keeps pressure in the chamber to stabilize the face.
(2) Correct: a slurry shield (泥水式) pumps the excavated soil out through pipes as slurry, so a plant is needed to separate it.
(3) Correct: taking in too much soil destabilizes the face and causes surface settlement, so the excavated volume must be controlled.
Vocabulary:
• シールド工法: Shield tunneling method
• 泥水 (でいすい): Slurry
• 切羽 (きりは): Tunnel face
• セグメント: Segment (tunnel lining)
• 空隙 (くうげき): Void'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 34 and q.correct_answer = 3;

-- No.35
update public.questions q set
  question_en = 'Which of the following statements about laying water supply pipes is NOT appropriate?',
  options_en = '["In principle, pipes are laid from low points toward high points.", "When installing steel pipes, good-quality crushed stone is spread on the bed to protect the pipe body.", "Backfill is compacted to a density equal to or higher than that of the existing ground, taking care not to backfill unevenly on one side.", "When PVC pipes are stored horizontally, they are stacked on level ground with care that they do not collapse."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: the bed for steel pipes must be good-quality SAND (良質な砂), spread evenly. The sharp edges of crushed stone would damage the paint or anti-corrosion coating of the pipe.
(1) Correct: pipes are laid from low to high (with the socket usually facing uphill), which helps drainage and air release and keeps the pipes stable.
(3) Correct: backfill evenly on both sides (uneven backfill shifts the pipe) and compact layer by layer.
(4) Correct: PVC pipes are light, roll easily and deform easily, so they are stacked on level ground, chocked against rolling and not piled too high.
Vocabulary:
• 上水道 (じょうすいどう): Water supply
• 布設 (ふせつ): Laying (pipes)
• 鋼管 (こうかん): Steel pipe
• 埋戻し (うめもどし): Backfilling
• 片埋め (かたうめ): One-sided backfilling'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 35 and q.correct_answer = 1;

-- No.36
update public.questions q set
  question_en = 'Which combination of method names correctly matches descriptions イ and ロ of sewer pipe rehabilitation methods?
イ: A factory-made pipe with a diameter smaller than the existing sewer is pulled in, and a filler such as mortar is injected into the gap to form the rehabilitated pipe.
ロ: A material impregnated with a curable resin, or a material formed from thermoplastic resin, is drawn in from a manhole, pressurized, expanded and pressed against the pipe, then cured or cooled and solidified to form the rehabilitated pipe.',
  options_en = '["イ: Sliplining method　ロ: Spiral-wound (pipe-making) method", "イ: Forming (close-fit lining) method　ロ: Spiral-wound (pipe-making) method", "イ: Spiral-wound (pipe-making) method　ロ: Forming (close-fit lining) method", "イ: Sliplining method　ロ: Forming (close-fit lining) method"]'::jsonb,
  explanation_en = '(4) is the appropriate combination.
イ = Sliplining method (さや管工法): a finished pipe (plastic, composite, etc.) of smaller diameter is inserted into the old sewer, and mortar fills the gap between the two pipes.
ロ = Forming method (形成工法): a flexible tube impregnated with curable resin (or a thermoplastic pipe) is pulled into the old sewer, expanded against the wall by air or water pressure, and hardened by heat, UV light or cooling.
Spiral-wound method (製管工法): ribbed plastic strips are wound into a spiral pipe inside the old sewer and mortar is injected into the gap. This matches neither イ (a factory-made pipe) nor ロ.
→ (1), (2) and (3) each contain 製管工法 or place a method in the wrong position, so they are wrong.
Vocabulary:
• 管渠 (かんきょ): Sewer pipe, conduit
• 更生工法 (こうせいこうほう): Rehabilitation method
• さや管 (さやかん): Sleeve pipe
• 含浸 (がんしん): Impregnation
• 熱可塑性樹脂 (ねつかそせいじゅし): Thermoplastic resin'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 36 and q.correct_answer = 3;

-- No.37
update public.questions q set
  question_en = 'Under the Labor Standards Act, which of the following statements about working hours, breaks and leave is INCORRECT?',
  options_en = '["In principle, an employer may give breaks during working hours at different starting times for each worker.", "An employer must grant 10 working days of paid leave to a worker who has worked continuously for 6 months from the date of hiring and attended at least 80% of all working days.", "When there is a temporary need due to a disaster or other unavoidable cause, an employer may, with the permission of the administrative agency, extend the working hours set by law.", "In principle, an employer must not have a worker work more than 40 hours per week, excluding breaks."]'::jsonb,
  explanation_en = '(1) is the INCORRECT statement.
(1) Wrong: in principle, breaks must be given to all workers AT THE SAME TIME (一斉に) (Labor Standards Act, Art. 34). Staggered breaks are allowed only with a written agreement with the labor union or workers'' representative.
(2) Correct: annual paid leave: 6 months of continuous service + attendance of 80% or more → 10 days (Art. 39).
(3) Correct: in case of disaster, etc., working hours may be extended or holiday work ordered with the agency''s permission (reported afterward if too urgent) (Art. 33).
(4) Correct: statutory working hours are at most 40 hours per week and 8 hours per day (Art. 32).
Vocabulary:
• 労働基準法 (ろうどうきじゅんほう): Labor Standards Act
• 使用者 (しようしゃ): Employer
• 休憩時間 (きゅうけいじかん): Break time
• 有給休暇 (ゆうきゅうきゅうか): Paid leave
• 行政官庁 (ぎょうせいかんちょう): Administrative agency'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 37 and q.correct_answer = 0;

-- No.38
update public.questions q set
  question_en = 'Under the Labor Standards Act, which of the following statements about accident compensation is CORRECT?',
  options_en = '["If a worker receiving medical compensation has not recovered after a specified number of years from the start of treatment, the employer need not provide any further compensation.", "When a worker injured on duty has recovered but a disability remains, the employer must pay disability compensation only if the disability is severe.", "The right to receive compensation for a work-related injury or illness must not be transferred or seized.", "If a worker is injured on duty through gross negligence and the employer has notified the administrative agency of that negligence, the employer need not pay disability compensation."]'::jsonb,
  explanation_en = '(3) is the CORRECT statement.
(3) Correct: the right to compensation cannot be transferred or seized, and it is not affected by the worker''s resignation (Art. 83).
(1) Wrong: if the worker has not recovered 3 years after treatment began, the employer may pay a lump-sum termination compensation (打切補償, 1,200 days of average wages) and is then released from further compensation. The release is not automatic (Art. 81).
(2) Wrong: disability compensation (障害補償) is paid according to the degree of disability in the official grade table, not only for severe disabilities (Art. 77).
(4) Wrong: absence compensation (休業補償) or disability compensation may be waived only when the administrative agency has CERTIFIED (認定) the worker''s gross negligence. A mere "notification" (届出) is not enough (Art. 78).
Vocabulary:
• 災害補償 (さいがいほしょう): Accident compensation
• 療養補償 (りょうようほしょう): Medical compensation
• 障害補償 (しょうがいほしょう): Disability compensation
• 譲渡 (じょうと): Transfer (of a right)
• 差し押え (さしおさえ): Seizure'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 38 and q.correct_answer = 2;

-- No.39
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which of the following is work that requires the appointment of an operations chief?',
  options_en = '["Excavation of natural ground with an excavation face 1 m or more in height", "Installation or removal of struts or wales of earth retaining supports", "Erection, dismantling or modification of a bridge substructure composed of metal members", "Driving of precast concrete piles"]'::jsonb,
  explanation_en = '(2) is CORRECT.
(2) Correct: installing or removing struts (切りばり) or wales (腹起し) of earth retaining supports requires the appointment of a 「土止め支保工作業主任者」 (operations chief of earth retaining support work).
(1) Wrong: an operations chief for excavation (地山の掘削作業主任者) is required when the excavation face is 2 m or more in height, not 1 m.
(3) Wrong: for metal bridges, an operations chief is required for the SUPERSTRUCTURE (上部構造), when its height is 5 m or more or the bridge span is 30 m or more.
(4) Wrong: driving precast concrete piles is not work for which an operations chief must be appointed.
Vocabulary:
• 労働安全衛生法 (ろうどうあんぜんえいせいほう): Industrial Safety and Health Act
• 作業主任者 (さぎょうしゅにんしゃ): Operations chief
• 地山 (じやま): Natural ground
• 切りばり (きりばり): Strut
• 腹起し (はらおこし): Wale'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 39 and q.correct_answer = 1;

-- No.40
update public.questions q set
  question_en = 'Under the Construction Business Act, which of the following statements about the obligations of the prime contractor and securing construction technology is INCORRECT?',
  options_en = '["When deciding on work methods, the prime contractor must hear the opinions of the subcontractors in advance.", "For important works on facilities of a public nature, the prime contractor must assign a dedicated chief engineer or supervising engineer to each site regardless of the contract amount.", "Persons engaged in construction work must follow the guidance given by the chief engineer or supervising engineer as part of their duties.", "Construction business operators must endeavor to train and secure construction workers and otherwise secure construction technology."]'::jsonb,
  explanation_en = '(2) is the INCORRECT statement.
(2) Wrong: for important works on facilities of a public nature, the chief engineer (主任技術者) or supervising engineer (監理技術者) must be DEDICATED (専任) only when the contract amount is 45 million yen or more (90 million yen or more for general building works), not "regardless of the contract amount".
(1) Correct: the prime contractor must hear the subcontractors'' opinions before deciding the process details, work methods and other matters needed for the work (Art. 24-2).
(3) Correct: persons engaged in the work must follow the guidance of the chief or supervising engineer (Art. 26-4).
(4) Correct: construction business operators must endeavor to train and secure workers and construction technology (Art. 25-27).
Vocabulary:
• 建設業法 (けんせつぎょうほう): Construction Business Act
• 元請負人 (もとうけおいにん): Prime contractor
• 下請負人 (したうけおいにん): Subcontractor
• 主任技術者 (しゅにんぎじゅつしゃ): Chief engineer
• 監理技術者 (かんりぎじゅつしゃ): Supervising engineer
• 専任 (せんにん): Dedicated, full-time'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 40 and q.correct_answer = 1;

-- No.41
update public.questions q set
  question_en = 'Under the Construction Business Act, which of the following statements about the duties of the chief engineer and supervising engineer at a construction site is INCORRECT?',
  options_en = '["They must provide technical guidance and supervision to the persons engaged in the construction work.", "They must carry out schedule control of the construction work.", "They must prepare the subcontract documents for the construction work.", "They must carry out quality control of the construction work."]'::jsonb,
  explanation_en = '(3) is the INCORRECT statement.
(3) Wrong: preparing subcontract documents (下請契約書) is the job of the company (contract department, representative), not a legal duty of the chief or supervising engineer.
Under Art. 26-4 of the Construction Business Act, the duties of the chief engineer and supervising engineer are: preparing the construction plan, schedule control (工程管理), quality control (品質管理) and other technical management, plus technical guidance and supervision (技術上の指導監督) of the persons engaged in the work.
→ (1), (2) and (4) are correct.
Vocabulary:
• 職務 (しょくむ): Duties
• 指導監督 (しどうかんとく): Guidance and supervision
• 工程管理 (こうていかんり): Schedule control
• 品質管理 (ひんしつかんり): Quality control
• 下請契約 (したうけけいやく): Subcontract'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 41 and q.correct_answer = 2;

-- No.42
update public.questions q set
  question_en = 'Under the River Act, which of the following does NOT require the permission of the river administrator within a river area?',
  options_en = '["Removing accumulated sediment near the water intake of an agricultural facility in the river area in order to maintain its function", "Collecting accumulated sediment on privately owned land in the river area", "Newly installing a sewer pipe crossing the river underground in the river area by the pipe jacking method", "Installing a power transmission line crossing the river in the air above the river area"]'::jsonb,
  explanation_en = '(1) is the act that does NOT require permission.
(1) No permission needed: removing sediment at a water intake to maintain the function of an already permitted facility is regarded as ordinary maintenance, so no permission to collect sediment is needed.
(2) Permission needed: collecting soil and sand in a river area (including on private land) requires permission for sediment collection (Art. 25).
(3) Permission needed: occupying land (including underground) and building a new structure in a river area require permission for land occupancy (Art. 24) and for construction of a structure (Art. 26).
(4) Permission needed: the space above a river area is also controlled; a power line crossing the river requires permission for land occupancy and construction of a structure.
Vocabulary:
• 河川法 (かせんほう): River Act
• 河川区域 (かせんくいき): River area
• 河川管理者 (かせんかんりしゃ): River administrator
• 堆積土砂 (たいせきどしゃ): Accumulated sediment
• 推進工法 (すいしんこうほう): Pipe jacking method'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 42 and q.correct_answer = 0;

-- No.43
update public.questions q set
  question_en = 'Which of the following statements about terms in the Building Standards Act is INCORRECT?',
  options_en = '["Floor area ratio means the ratio of the site area to the total floor area of the building.", "A building means a structure fixed to land that has a roof and columns or walls, and any gate or fence attached to it, etc.", "Building equipment means electricity, gas, water supply, drainage, ventilation, heating, cooling, fire extinguishing, smoke exhaust or waste treatment equipment installed in a building, or chimneys, elevators or lightning rods.", "Construction means building a new building, or extending, rebuilding or relocating a building."]'::jsonb,
  explanation_en = '(1) is the INCORRECT statement.
(1) Wrong: it is reversed. The floor area ratio (容積率) is the ratio of the TOTAL FLOOR AREA (延べ面積) to the SITE AREA (敷地面積): 容積率 = 延べ面積 ÷ 敷地面積.
(2) Correct: definition of 建築物 (Art. 2, item 1).
(3) Correct: definition of 建築設備 (Art. 2, item 3).
(4) Correct: 建築 covers four acts: 新築 (new construction), 増築 (extension), 改築 (rebuilding), 移転 (relocation) (Art. 2, item 13).
Vocabulary:
• 建築基準法 (けんちくきじゅんほう): Building Standards Act
• 容積率 (ようせきりつ): Floor area ratio (FAR)
• 敷地面積 (しきちめんせき): Site area
• 延べ面積 (のべめんせき): Total floor area
• 建築設備 (けんちくせつび): Building equipment'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 43 and q.correct_answer = 0;

-- No.44
update public.questions q set
  question_en = 'Under the Road Act, which of the following is NOT an item to be stated in the application submitted to the road administrator for permission to occupy a road?',
  options_en = '["Purpose of the road occupancy", "Place of the road occupancy", "Method of carrying out the work", "Construction business license number"]'::jsonb,
  explanation_en = '(4) is the item that does NOT need to be stated.
(4) Not needed: the construction business license number (建設業の許可番号) is not an item in the road occupancy application.
Under Art. 32 of the Road Act, the application states: ① purpose of occupancy, ② period of occupancy, ③ place of occupancy, ④ structure of the installation or object, ⑤ method of carrying out the work (工事実施の方法), ⑥ timing of the work, ⑦ method of restoring the road.
→ (1), (2) and (3) are all required items.
Vocabulary:
• 道路法 (どうろほう): Road Act
• 占用 (せんよう): Occupancy
• 道路管理者 (どうろかんりしゃ): Road administrator
• 申請書 (しんせいしょ): Application form
• 許可番号 (きょかばんごう): License number'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 44 and q.correct_answer = 3;

-- No.45
update public.questions q set
  question_en = 'Under the Noise Regulation Act, which of the following statements about the regulatory standards for specified construction work in designated areas is INCORRECT?',
  options_en = '["The noise level at the boundary of the specified construction work site must not exceed 75 dB.", "In principle, the hours when night work is prohibited are from 7 p.m. to 7 a.m. the next day.", "In principle, working time per day must not exceed 10 hours.", "In principle, specified construction work must not exceed 6 consecutive days at the same place."]'::jsonb,
  explanation_en = '(1) is the INCORRECT statement.
(1) Wrong: the noise standard at the site boundary is 85 dB or less (not 75 dB). (Note: 75 dB is the standard in the Vibration Regulation Act.)
(2) Correct: in Zone 1, work is prohibited from 19:00 to 7:00 the next day (Zone 2: 22:00 to 6:00).
(3) Correct: in Zone 1, no more than 10 hours per day (Zone 2: 14 hours per day).
(4) Correct: no more than 6 consecutive days at the same place; in addition, no work on Sundays and holidays.
Vocabulary:
• 騒音規制法 (そうおんきせいほう): Noise Regulation Act
• 特定建設作業 (とくていけんせつさぎょう): Specified construction work
• 指定地域 (していちいき): Designated area
• 敷地の境界線 (しきちのきょうかいせん): Site boundary line
• 規制基準 (きせいきじゅん): Regulatory standard'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 45 and q.correct_answer = 0;

-- No.46
update public.questions q set
  question_en = 'Under the Vibration Regulation Act, which construction machine is subject to the rules on specified construction work? Exclude work that finishes on the day it starts, and assume that the maximum distance moved between two points in one day does not exceed 50 m.',
  options_en = '["Bulldozer", "Vibratory roller", "Backhoe", "Giant breaker"]'::jsonb,
  explanation_en = '(4) is the machine subject to the rules.
(4) Correct: work using a breaker (ブレーカー, other than hand-held types) is specified construction work under the Vibration Regulation Act (provided that the maximum distance between two points in one day is 50 m or less).
There are 4 kinds of specified construction work under this Act: ① pile drivers and pile extractors (some low-vibration types are excluded); ② demolition with a steel ball (鋼球); ③ pavement breakers (舗装版破砕機); ④ breakers (ブレーカー, except hand-held types).
(1), (2), (3) Wrong: bulldozers, vibratory rollers and backhoes are not covered by the Vibration Regulation Act. (Bulldozers and backhoes above a certain power are covered by the Noise Regulation Act.)
Vocabulary:
• 振動規制法 (しんどうきせいほう): Vibration Regulation Act
• 建設機械 (けんせつきかい): Construction machinery
• ブルドーザ: Bulldozer
• 振動ローラ: Vibratory roller
• ブレーカ: Breaker'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 46 and q.correct_answer = 3;

-- No.47
update public.questions q set
  question_en = 'Under the Act on Port Regulations, which of the following statements about applying for permission is INCORRECT?',
  options_en = '["A person who intends to carry out construction or other work in a specified port or near its boundary must notify the Captain of the Port.", "To load, transship or unload dangerous goods in a specified port, a vessel must obtain permission from the Captain of the Port.", "A person who intends to unload bamboo or timber from a vessel onto the water in a specified port must obtain permission from the Captain of the Port.", "When a vessel has entered or intends to leave a specified port, it must notify the Captain of the Port."]'::jsonb,
  explanation_en = '(1) is the INCORRECT statement.
(1) Wrong: construction or other work in or near the boundary of a specified port requires the PERMISSION (許可) of the Captain of the Port, not just a notification (届出) (Act on Port Regulations, Art. 31).
(2) Correct: loading, transshipping or unloading dangerous goods in a specified port requires permission (Art. 22).
(3) Correct: unloading bamboo or timber from a vessel onto the water requires permission (Art. 33).
(4) Correct: entering or leaving a specified port requires only a notification (届出) (Art. 4).
Memory tip: "entering/leaving port" → 届出; "construction, dangerous goods, bamboo and timber" → 許可.
Vocabulary:
• 港則法 (こうそくほう): Act on Port Regulations
• 特定港 (とくていこう): Specified port
• 港長 (こうちょう): Captain of the Port
• 届け出 (とどけで): Notification
• 危険物 (きけんぶつ): Dangerous goods'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 47 and q.correct_answer = 0;

-- No.48
update public.questions q set
  question_en = 'To find the elevation of new point B, a total station (TS) at B was used to measure the vertical angle and distance to the center of a reflector set up at known point A, giving the results in the table below. Which elevation of new point B is correct? The elevation of known point A is 50.00 m, there is no eccentricity at A or B, and the combined correction for curvature and refraction is ignored. Note that $\sin(-30^\circ) = -0.5$.',
  options_en = '["147.20 m", "149.80 m", "150.20 m", "152.80 m"]'::jsonb,
  explanation_en = '(2) 149.80 m is correct.
Write the elevation of the reflector center at A as seen from B:
$H_B + i_B + L_B \sin\alpha_B = H_A + f_A$
Height difference along the line of sight: $L_B \sin\alpha_B = 200.00 \times (-0.5) = -100.00$ m (looking down to A).
$H_B = H_A + f_A - i_B - L_B \sin\alpha_B$
$H_B = 50.00 + 1.30 - 1.50 + 100.00 = 149.80$ m
(1) 147.20 m: subtracts both $f_A$ and $i_B$ ($50 - 1.30 - 1.50 + 100$).
(3) 150.20 m: swaps $f_A$ and $i_B$ ($50 - 1.30 + 1.50 + 100$).
(4) 152.80 m: adds both $f_A$ and $i_B$.
Tip: B is higher than A (negative vertical angle), so $H_B \approx 50 + 100 = 150$; then add the reflector height $f_A$ and subtract the instrument height $i_B$.
Vocabulary:
• 標高 (ひょうこう): Elevation
• 既知点 (きちてん): Known point
• 鉛直角 (えんちょくかく)・高低角 (こうていかく): Vertical angle
• 斜距離 (しゃきょり): Slope distance
• 器械高 (きかいだか): Instrument height
• 測標高 (そくひょうだか): Reflector (target) height'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 48 and q.correct_answer = 1;

-- No.49
update public.questions q set
  question_en = 'Which of the following statements about the Standard Terms and Conditions for Public Works Contracts is INCORRECT?',
  options_en = '["Unless otherwise specified in the terms and conditions and the design documents, the contractor decides, on its own responsibility, temporary works, construction methods and all other means necessary to complete the work.", "If the contractor finds during construction that the design documents are unclear, it must immediately notify the supervisor and request confirmation.", "When necessary, the contractor may notify the client of the details of the change and change the design documents.", "If a part of the work does not conform to the design documents and the supervisor requests that it be remade, the contractor must comply."]'::jsonb,
  explanation_en = '(3) is the INCORRECT statement.
(3) Wrong: the right to change the design documents belongs to the CLIENT (発注者). When necessary, the client notifies the contractor of the change and changes the design documents (Art. 19). The contractor cannot change them simply by giving notice.
(1) Correct: this is the principle of contractor autonomy: construction methods and temporary works are decided by the contractor on its own responsibility (Art. 1).
(2) Correct: if the design documents are unclear, differ from site conditions, etc., the contractor must immediately notify the supervisor and request confirmation (Art. 18).
(4) Correct: work that does not conform to the design documents must be remade at the supervisor''s request (Art. 17).
Vocabulary:
• 公共工事標準請負契約約款 (こうきょうこうじひょうじゅんうけおいけいやくやっかん): Standard Terms and Conditions for Public Works Contracts
• 受注者 (じゅちゅうしゃ): Contractor
• 発注者 (はっちゅうしゃ): Client, ordering party
• 設計図書 (せっけいとしょ): Design documents
• 監督員 (かんとくいん): Supervisor'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 49 and q.correct_answer = 2;

-- No.50
update public.questions q set
  question_en = 'The figure below shows the cross section of a standard leaning-type retaining wall built on a cut slope. In which option are BOTH pairs of part "Name" and "Symbol" appropriate?',
  options_en = '["Retaining wall height: H1, toe slab: B1", "Retaining wall height: H1, heel of base slab: B1", "Retaining wall height: H2, toe slab: B2", "Retaining wall height: H2, heel of base slab: B2"]'::jsonb,
  explanation_en = '(1) is the appropriate answer.
• The retaining wall height (擁壁高) is measured from the bottom of the base to the top of the wall = H1. H2 is only the height from the ground surface in front to the top (exposed height), not the wall height.
• B1 is the part of the base that projects in front of the wall face (on the front ground side) = toe slab (つま先版).
• B2 is the rear corner of the base, on the backfill/natural ground side = heel of the base slab (底版かかと).
→ Correct pair: 擁壁高 H1 and つま先版 B1.
(2) Wrong: B1 is the toe, not the heel.
(3), (4) Wrong: the retaining wall height is H1, not H2.
Vocabulary:
• もたれ式擁壁 (もたれしきようへき): Leaning-type retaining wall (leans on the slope)
• 切土法面 (きりどのりめん): Cut slope
• つま先版 (つまさきばん): Toe slab
• かかと: Heel
• 天端幅 (てんばはば): Crown (top) width
• 裏込め材 (うらごめざい): Backfill material'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 50 and q.correct_answer = 0;

-- No.51
update public.questions q set
  question_en = 'Which combination of construction machine "Name" and "Performance indication" is NOT appropriate?
[Name] [Performance indication]',
  options_en = '["Concrete breaker … Mass [kg]", "Concrete pump truck … Placing capacity [$\\mathrm{m}^3/\\mathrm{h}$]", "Asphalt finisher … Paving width [m]", "Crane … Boom length [m]"]'::jsonb,
  explanation_en = '(4) is the combination that is NOT appropriate.
(4) Wrong: the performance of a crane (クレーン) is indicated by its maximum lifting load (つり上げ荷重 [t]), not its boom length.
(1) Correct: a concrete breaker (コンクリートブレーカ) is indicated by its mass [kg].
(2) Correct: a concrete pump truck is indicated by its placing (pumping) capacity [$\mathrm{m}^3/\mathrm{h}$].
(3) Correct: an asphalt finisher (アスファルトフィニッシャ) is indicated by its paving width [m].
Also: backhoe – bucket capacity [$\mathrm{m}^3$]; bulldozer – mass [t]; roller – mass [t]; dump truck – loading capacity [t].
Vocabulary:
• 性能表示 (せいのうひょうじ): Performance indication
• 質量 (しつりょう): Mass
• 打込み能力 (うちこみのうりょく): Placing capacity
• 施工幅 (せこうはば): Working (paving) width
• つり上げ荷重 (つりあげかじゅう): Lifting load'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 51 and q.correct_answer = 3;

-- No.52
update public.questions q set
  question_en = 'Which of the following statements about preparing a construction plan is NOT appropriate?',
  options_en = '["In the preliminary survey, the contract conditions, design drawings and specifications are examined and the work quantities are confirmed.", "In the schedule plan, which is part of the construction technology plan, the daily output of the machines, equipment and workers to be used is calculated, and the start and finish times of each work type are decided.", "In the temporary facility plan, structural calculations are made according to the purpose and period of use of the temporary facilities, so that they conform to the quality control plan.", "In the management plan, measures against pollution, traffic problems, etc. are prepared so that the environment around the site is not affected."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: the temporary facility plan (仮設備計画) requires structural calculations according to the purpose and period of use, and must comply with safety LAWS AND REGULATIONS such as the Ordinance on Industrial Safety and Health (労働安全衛生規則等の法令に合致), not "conform to the quality control plan".
(1) Correct: the preliminary survey covers the contract, drawings, specifications and quantities, as well as site conditions.
(2) Correct: the schedule plan sets the timing of each work type based on daily output.
(4) Correct: the management plan includes environmental measures: noise, vibration, traffic, etc.
Vocabulary:
• 施工計画 (せこうけいかく): Construction plan
• 事前調査 (じぜんちょうさ): Preliminary survey
• 仕様書 (しようしょ): Specifications
• 工程計画 (こうていけいかく): Schedule plan
• 仮設備 (かせつび): Temporary facilities
• 公害 (こうがい): Pollution'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 52 and q.correct_answer = 2;

-- No.53
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which of the following statements about the measures an employer must take for work platforms on scaffolds 2 m or more in height (excluding suspended scaffolds) is INCORRECT?',
  options_en = '["In principle, the gap between the floor boards and the uprights is less than 12 cm.", "The width of the work platform is 30 cm or more.", "The gap between floor boards is 3 cm or less.", "In principle, toe boards that prevent objects from falling off the work platform are 10 cm or more in height."]'::jsonb,
  explanation_en = '(2) is the INCORRECT statement.
(2) Wrong: the work platform must be 40 cm or more wide (not 30 cm) (Ordinance on Industrial Safety and Health, Art. 563).
(1) Correct: the gap between the floor boards and uprights (建地) is less than 12 cm.
(3) Correct: the gap between floor boards is 3 cm or less.
(4) Correct: toe boards (幅木) are 10 cm or more high where objects may fall.
Numbers to remember: width ≥ 40 cm; gap between boards ≤ 3 cm; gap between boards and uprights < 12 cm; handrail height ≥ 85 cm; mid-rail 35–50 cm; toe board ≥ 10 cm.
Vocabulary:
• 足場 (あしば): Scaffold
• 作業床 (さぎょうしょう): Work platform
• 床材 (ゆかざい): Floor board
• 建地 (たてじ): Upright, standard
• 幅木 (はばき): Toe board'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 53 and q.correct_answer = 1;

-- No.54
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which of the following statements about what an employer must do to prevent dangers in demolishing concrete structures 5 m or more in height is INCORRECT?',
  options_en = '["When pulling down outer walls, columns, etc., fixed signals for the pulling down must be decided and made known to the workers concerned.", "When working with demolition machines, persons other than the operations chief must not be allowed to enter places where flying objects, etc. may cause danger.", "When danger is expected because of bad weather such as strong wind, heavy rain or heavy snow, the work must be stopped.", "To prevent danger to workers from collapse of the structure or flying or falling objects, the shape, etc. of the structure must be surveyed in advance, a work plan must be made, and the work must be done according to it."]'::jsonb,
  explanation_en = '(2) is the INCORRECT statement.
(2) Wrong: when demolition machines are used, NO WORKER may enter places where there is danger from flying objects, etc. (労働者を立ち入らせてはならない). There is no exception for the operations chief (作業主任者), who may not enter the danger zone either.
(1) Correct: pulling down walls and columns requires fixed signals that are made known to the workers concerned.
(3) Correct: work must be stopped when bad weather makes it dangerous.
(4) Correct: a prior survey and a work plan (作業計画) are required, and the work must follow the plan.
Vocabulary:
• 解体 (かいたい): Demolition
• 工作物 (こうさくぶつ): Structure
• 引倒し (ひきたおし): Pulling down
• 合図 (あいず): Signal
• 飛来 (ひらい): Flying (objects)
• 悪天候 (あくてんこう): Bad weather'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 54 and q.correct_answer = 1;

-- No.55
update public.questions q set
  question_en = 'Which of the following statements about the quality characteristics and test methods of asphalt pavement is appropriate?',
  options_en = '["To check the ductility of asphalt, the Marshall stability test is performed.", "To check the hardness of asphalt, the abrasion test is performed.", "To check the flatness of asphalt pavement, the proof rolling test is performed.", "To evaluate the strength of the subgrade of asphalt pavement, the CBR test is performed."]'::jsonb,
  explanation_en = '(4) is the appropriate statement.
(4) Correct: the strength (bearing capacity) of the subgrade (路床) is evaluated by the CBR test and used to design the pavement thickness.
(1) Wrong: the ductility (伸度) of asphalt is checked by the ductility test (伸度試験). The Marshall test is used for mix design and for checking the stability of asphalt mixtures.
(2) Wrong: the hardness of asphalt is checked by the penetration test (針入度試験). The abrasion test (すり減り試験) is for aggregate, or for the wear resistance of mixtures.
(3) Wrong: flatness is checked with a 3 m profilometer (3mプロフィルメータ). Proof rolling (プルーフローリング) checks deflection and deformation of the subgrade and base course.
Vocabulary:
• 品質特性 (ひんしつとくせい): Quality characteristic
• 伸度 (しんど): Ductility
• 針入度 (しんにゅうど): Penetration
• 平坦性 (へいたんせい): Flatness
• マーシャル安定度試験: Marshall stability test'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 55 and q.correct_answer = 3;

-- No.56
update public.questions q set
  question_en = 'Which of the following statements about the acceptance inspection of ready-mixed concrete (JIS A 5308) is NOT appropriate?',
  options_en = '["For concrete with a slump of 12 cm, the allowable upper limit of slump is 15.0 cm.", "The chloride content, as the amount of chloride ions, is in principle $0.30\\ \\mathrm{kg/m^3}$ or less.", "For concrete with an air content of 4.5%, the allowable upper limit of air content is 6.0%.", "The result of one compressive strength test is 85% or more of the nominal strength specified by the purchaser."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: for a slump of 8 to 18 cm, the tolerance is ±2.5 cm. For a slump of 12 cm, the upper limit is $12 + 2.5 = 14.5$ cm, not 15.0 cm.
(2) Correct: the chloride ion content at the point of delivery is in principle $0.30\ \mathrm{kg/m^3}$ or less (up to $0.60\ \mathrm{kg/m^3}$ with the purchaser''s approval).
(3) Correct: the tolerance for air content is ±1.5%. For 4.5%, the upper limit is $4.5 + 1.5 = 6.0$%.
(4) Correct: compressive strength: each test ≥ 85% of the nominal strength, and the average of 3 tests ≥ the nominal strength.
Numbers to remember (slump tolerance): 2.5 cm → ±1; 5 to 6.5 cm → ±1.5; 8 to 18 cm → ±2.5; 21 cm → ±1.5.
Vocabulary:
• レディーミクストコンクリート: Ready-mixed concrete
• 受入検査 (うけいれけんさ): Acceptance inspection
• 許容 (きょよう): Allowable
• 塩化物イオン (えんかぶつイオン): Chloride ion
• 空気量 (くうきりょう): Air content
• 呼び強度 (よびきょうど): Nominal strength'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 56 and q.correct_answer = 0;

-- No.57
update public.questions q set
  question_en = 'Which of the following statements about noise and vibration in construction work is NOT appropriate?',
  options_en = '["For work that produces loud noise or strong vibration, care is needed, such as planning the work so that the season, time of day and place can be chosen to minimize the effect on houses.", "Crawler-type construction machines generally produce lower noise and vibration levels than wheel-type machines.", "While construction machines are waiting and not operating, their engines are stopped as much as possible, etc. so that no noise or vibration is produced.", "When excavating and pushing soil with a bulldozer, avoid overloading, avoid high-speed reversing and operate carefully."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: it is reversed. The steel tracks of crawler-type machines (履帯式) strike the sprockets and the ground, so they are generally NOISIER and produce more vibration than wheel-type machines (車輪式). Where conditions allow, wheel-type machines are preferable.
(1) Correct: for noisy, high-vibration work, choose the time and place so as to reduce the effect on residents.
(3) Correct: stopping engines while waiting (アイドリングストップ) reduces noise, vibration and exhaust gas.
(4) Correct: bulldozers should not be overloaded or reversed at high speed, because this causes loud noise and strong vibration.
Vocabulary:
• 騒音 (そうおん): Noise
• 振動 (しんどう): Vibration
• 履帯式 (りたいしき): Crawler type
• 車輪式 (しゃりんしき): Wheel type
• 押し土 (おしど): Pushing soil (dozing)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 57 and q.correct_answer = 1;

-- No.58
update public.questions q set
  question_en = 'Which of the following is a specified construction material under the Act on Recycling of Construction-Related Materials (Construction Recycling Act)?',
  options_en = '["Waste plastic", "Waste oil", "Wood", "Rubber scrap"]'::jsonb,
  explanation_en = '(3) Wood is correct.
There are 4 specified construction materials (特定建設資材) under the Construction Recycling Act:
① Concrete (コンクリート)
② Construction materials made of concrete and iron (コンクリート及び鉄から成る建設資材)
③ Wood (木材)
④ Asphalt concrete (アスファルト・コンクリート)
(1), (2), (4) Wrong: waste plastic, waste oil and rubber scrap are industrial waste but not 特定建設資材, so this Act does not require them to be sorted during demolition and recycled.
Vocabulary:
• 建設リサイクル法 (けんせつリサイクルほう): Construction Recycling Act
• 特定建設資材 (とくていけんせつしざい): Specified construction materials
• 再資源化 (さいしげんか): Recycling
• 廃プラスチック (はいプラスチック): Waste plastic
• 廃油 (はいゆ): Waste oil
• 木材 (もくざい): Wood, timber'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 58 and q.correct_answer = 2;

-- No.59
update public.questions q set
  question_en = 'How many of statements ① to ④ about the working efficiency of construction machines in construction planning are appropriate?
① The working capacity of construction machines is expressed as the average amount of work per hour of a single machine or a combination of machines.
② Workability refers to the ability of construction machines to travel and is generally judged by the cone index.
③ Rippability refers to the degree to which work can be done with a ripper mounted on a large bulldozer.
④ The working efficiency of dump trucks varies with roadside conditions along the haul road, road surface conditions, day or night, etc.',
  options_en = '["One", "Two", "Three", "Four"]'::jsonb,
  explanation_en = 'Answer (3): three statements are appropriate (①③④).
② Wrong: the ability of construction machines to travel over the ground is called trafficability (トラフィカビリティー) and is judged by the cone index (コーン指数). Workability (ワーカビリティー) is the ease of working with fresh concrete.
① Correct: working capacity = average amount of work per hour (m³/h, etc.) of a machine or combination of machines.
③ Correct: rippability (リッパビリティー) is how easily rock or soil can be loosened with the ripper of a large bulldozer; it is usually judged by the elastic wave velocity.
④ Correct: dump truck efficiency depends on road conditions (residential areas, traffic), the road surface, day or night, etc.
Vocabulary:
• 作業効率 (さぎょうこうりつ): Working efficiency
• 作業能力 (さぎょうのうりょく): Working capacity
• コーン指数 (コーンしすう): Cone index
• リッパ: Ripper
• 運搬路 (うんぱんろ): Haul road'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 59 and q.correct_answer = 2;

-- No.60
update public.questions q set
  question_en = 'Which combination of words correctly fills blanks イ to ニ in the following text about the construction system ledger and construction system chart in public works?
・In principle, a copy of the construction system ledger must be submitted to [イ].
・The construction system ledger must state [ロ].
・The construction system chart can be called a summary of [ハ] and must always be prepared.
・When there is a change, the construction system chart must be revised [ニ].',
  options_en = '["イ: the prime contractor　ロ: names of subcontractors　ハ: the design drawings　ニ: by the final inspection of the work", "イ: the client　ロ: subcontractors'' past work records　ハ: the design drawings　ニ: by the final inspection of the work", "イ: the client　ロ: names of subcontractors　ハ: the construction system ledger　ニ: promptly", "イ: the prime contractor　ロ: subcontractors'' past work records　ハ: the construction system ledger　ニ: promptly"]'::jsonb,
  explanation_en = '(3) is the appropriate combination.
イ = 発注者 (the client): in public works, the prime contractor must submit a copy of the construction system ledger to the client (Act for Promoting Proper Tendering and Contracting for Public Works).
ロ = 下請負人の名称 (names of subcontractors): the ledger states each subcontractor''s name, work content, construction period, chief engineer, etc. "Past work records" are not a required item.
ハ = 施工体制台帳 (construction system ledger): the construction system chart (施工体系図) is a summary of the ledger that shows the relationships between contractors as a tree, and must be posted where it is easily seen at the site.
ニ = 速やか (promptly): when there is a change, the chart must be revised promptly.
→ (1), (2) and (4) each contain at least one wrong item.
Vocabulary:
• 施工体制台帳 (せこうたいせいだいちょう): Construction system ledger
• 施工体系図 (せこうたいけいず): Construction system chart
• 写し (うつし): Copy
• 名称 (めいしょう): Name
• 要約版 (ようやくばん): Summary version'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 60 and q.correct_answer = 2;

-- No.61
update public.questions q set
  question_en = 'Which combination lists ALL and ONLY the appropriate statements about the types and characteristics of schedule charts?
① A bar chart shows the number of days needed for each work item with bars.
② A Gantt chart systematically shows the relationships, order and number of days of the work activities.
③ A graph-type schedule chart shows the progress of each work type with diagonal lines.
④ A cumulative progress curve shows the cumulative progress ratio of the whole work with a curve.',
  options_en = '["①②", "②③", "①③④", "②③④"]'::jsonb,
  explanation_en = '(3) ①③④ is correct.
② Wrong: the chart that systematically shows the relationships, order and days of activities is the network diagram (ネットワーク式工程表). A Gantt chart (ガントチャート) has the work items on the vertical axis and the percentage of completion of each item on the horizontal axis; it does not show the days needed or the relationships between activities.
① Correct: a bar chart has time (days) on the horizontal axis and shows the duration of each item with bars, so it is easy to understand.
③ Correct: a graph-type chart (グラフ式) shows the progress of each work type with diagonal lines (horizontal axis: time; vertical axis: percentage of completion).
④ Correct: a cumulative progress curve (出来高累計曲線, S-curve) shows the cumulative progress ratio of the whole work.
Vocabulary:
• 工程表 (こうていひょう): Schedule chart
• バーチャート: Bar chart
• ガントチャート: Gantt chart
• 斜線 (しゃせん): Diagonal line
• 出来高 (できだか): Work completed (output)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 61 and q.correct_answer = 2;

-- No.62
update public.questions q set
  question_en = 'Which combination of words correctly fills blanks イ to ニ in the following text about the network diagram below? In the figure, A to H between events are activities and the numbers are durations in days.
・[イ] and [ロ] are activities on the critical path.
・The earliest start time of activity H is [ハ].
・The total duration of this schedule is [ニ].',
  options_en = '["イ: activity B　ロ: activity F　ハ: 16 days　ニ: 20 days", "イ: activity D　ロ: activity G　ハ: 15 days　ニ: 21 days", "イ: activity B　ロ: activity F　ハ: 16 days　ニ: 21 days", "イ: activity D　ロ: activity G　ハ: 15 days　ニ: 20 days"]'::jsonb,
  explanation_en = '(3) is correct.
Calculate the earliest time (最早開始時刻) of each event:
• Event ①: A = 5
• Event ③: 5 + B(5) = 10
• Event ②: 5 + D(7) = 12
• Event ④: max(5 + C(4) = 9; 10 + dummy(0) = 10) = 10
• Event ⑤: max(10 + E(5) = 15; 10 + F(6) = 16) = 16 → the earliest start of H is day 16 (ハ)
• Event ⑥: max(16 + H(5) = 21; 12 + G(8) = 20) = 21 → total duration 21 days (ニ)
Critical path (クリティカルパス): ⓪→①→③⇢④→⑤→⑥ = A → B → (dummy) → F → H = 5 + 5 + 0 + 6 + 5 = 21 days → B and F are on the critical path (イ, ロ).
A → D → G takes only 5 + 7 + 8 = 20 days, so it is not the critical path.
Vocabulary:
• ネットワーク式工程表: Network diagram
• クリティカルパス: Critical path
• 最早開始時刻 (さいそうかいしじこく): Earliest start time
• 工期 (こうき): Construction period, duration
• ダミー: Dummy activity (dashed arrow)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 62 and q.correct_answer = 2;

-- No.63
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which combination of words correctly fills blanks イ to ニ in the following text about the safety and health management system at workplaces where several employers work together?
・An employer who contracts out part of the work carried out at one place to contractors is called [イ].
・Among [イ], those engaged in construction and certain other industries are called [ロ].
・To prevent industrial accidents, [ロ] must operate [ハ].
・[ロ] must patrol the workplace at least once [ニ].',
  options_en = '["イ: a principal employer　ロ: specified principal employers　ハ: a consultative organization　ニ: every working day", "イ: a specified principal employer　ロ: principal employers　ハ: skill training courses　ニ: every working day", "イ: a principal employer　ロ: specified principal employers　ハ: skill training courses　ニ: every week", "イ: a specified principal employer　ロ: principal employers　ハ: a consultative organization　ニ: every week"]'::jsonb,
  explanation_en = '(1) is correct.
イ = 元方事業者 (principal employer): an employer who contracts out part of the work carried out at one place to other contractors (Art. 15).
ロ = 特定元方事業者 (specified principal employer): a principal employer in the construction or shipbuilding industry.
ハ = 協議組織 (consultative organization): the specified principal employer must set up and operate a consultative organization in which the contractors take part (Art. 30).
ニ = 毎作業日に (every working day): the workplace must be patrolled at least once every working day.
Other duties of the 特定元方事業者: communication and coordination between works; guidance and support for the contractors'' safety education, etc.
→ (2), (4) swap イ and ロ; (2), (3) have the wrong ハ; (3), (4) have the wrong ニ.
Vocabulary:
• 元方事業者 (もとかたじぎょうしゃ): Principal employer
• 特定元方事業者 (とくていもとかたじぎょうしゃ): Specified principal employer
• 協議組織 (きょうぎそしき): Consultative organization
• 巡視 (じゅんし): Patrol
• 混在 (こんざい): Mixed presence (several companies working together)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 63 and q.correct_answer = 0;

-- No.64
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which combination of words correctly fills blanks イ to ニ in the following text about what an employer must do for work using vehicle-type construction machines?
・The work plan must show the type and capacity of the machine to be used, [イ] and the work method.
・Where the operator may be endangered by the machine overturning or falling, the employer must endeavor not to use vehicle-type construction machines other than those that have a roll-over protective structure and are equipped with [ロ].
・When a guide is assigned for operation, fixed signals must be decided and [ハ] must be made to give the signals.
・The functions of the brakes and clutch must be inspected [ニ].',
  options_en = '["イ: the travel route　ロ: safety blocks　ハ: the operator　ニ: before starting work that day", "イ: the owner of the machine　ロ: a seat belt　ハ: the operator　ニ: the day before the work", "イ: the owner of the machine　ロ: safety blocks　ハ: the guide　ニ: the day before the work", "イ: the travel route　ロ: a seat belt　ハ: the guide　ニ: before starting work that day"]'::jsonb,
  explanation_en = '(4) is correct.
イ = 運行経路 (travel route): the work plan must state the type and capacity of the machine, the travel route and the work method (Ordinance on Industrial Safety and Health, Art. 155).
ロ = シートベルト (seat belt): where there is a risk of overturning or falling, the employer must endeavor to use machines with a roll-over protective structure (ROPS) and a seat belt.
ハ = 誘導者 (guide): the guide gives the signals and the operator must follow them (Art. 159).
ニ = その日の作業開始前 (before starting work that day): the brakes and clutch are inspected before work starts each day (Art. 170).
→ (1), (2) and (3) contain wrong items: "owner of the machine", "safety blocks", "the operator gives the signals" or "the day before".
Vocabulary:
• 車両系建設機械 (しゃりょうけいけんせつきかい): Vehicle-type construction machine
• 運行経路 (うんこうけいろ): Travel route
• 転倒時保護構造 (てんとうじほごこうぞう): Roll-over protective structure (ROPS)
• 誘導者 (ゆうどうしゃ): Guide, signal person
• 点検 (てんけん): Inspection'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 64 and q.correct_answer = 3;

-- No.65
update public.questions q set
  question_en = 'Which combination lists ALL and ONLY the appropriate statements about histograms used in quality control?
① A histogram is the simplest and most efficient statistical method for finding out the variation of measured values.
② A histogram is a column chart showing how data are distributed.
③ A symmetrical histogram whose mean is at the center of the specification limits indicates good quality control.
④ In a histogram, the vertical axis shows the mean and the horizontal axis shows the measured values.',
  options_en = '["①④", "②③", "①②③", "②③④"]'::jsonb,
  explanation_en = '(3) ①②③ is correct.
④ Wrong: in a histogram, the horizontal axis shows the measured values (divided into classes) and the vertical axis shows the FREQUENCY (度数), the number of data in each class, not the mean.
① Correct: a histogram is the simplest and most effective tool for seeing the variation (ばらつき) of data.
② Correct: a histogram is a column chart (柱状図) showing the shape of the data distribution.
③ Correct: a symmetrical bell shape with the mean midway between the upper and lower specification limits and sufficient margin → the process is well controlled.
Vocabulary:
• ヒストグラム: Histogram
• ばらつき: Variation, scatter
• 柱状図 (ちゅうじょうず): Column chart
• 規格値 (きかくち): Specification value
• 度数 (どすう): Frequency'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 65 and q.correct_answer = 2;

-- No.66
update public.questions q set
  question_en = 'Which combination lists ALL and ONLY the appropriate statements among ① to ④ about quality control of embankment compaction?
① The method specification system states the embankment quality in the specifications and leaves the compaction method to the contractor.
② The quality specification system specifies the type of compaction machine, number of passes, spreading thickness of the fill material, etc.
③ Embankment compaction is carried out to obtain the required strength characteristics, for purposes such as slope stability and increasing the bearing capacity of the soil.
④ ICT earthwork uses electronic information in civil engineering works to achieve efficient and highly accurate construction.',
  options_en = '["①②", "③④", "①②③", "②③④"]'::jsonb,
  explanation_en = '(2) ③④ is correct.
① Wrong: this describes the QUALITY specification system (品質規定方式): the quality of the embankment (degree of compaction, water content, etc.) is specified, and the compaction method is left to the contractor.
② Wrong: this describes the METHOD specification system (工法規定方式): the type of compaction machine, number of passes, spreading thickness, etc. are specified (usually managed with GNSS/TS).
→ The names in ① and ② have been swapped.
③ Correct: the purposes of compaction are slope stability, higher bearing capacity, and less settlement and permeability.
④ Correct: ICT土工 uses UAV or laser scanner surveys, ICT-controlled machines, 3D models, etc. for efficient, highly accurate construction.
Vocabulary:
• 工法規定方式 (こうほうきていほうしき): Method specification system
• 品質規定方式 (ひんしつきていほうしき): Quality specification system
• 締固め回数 (しめかためかいすう): Number of compaction passes
• 支持力 (しじりょく): Bearing capacity
• ICT土工 (ICTどこう): ICT earthwork'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R8-1' and q.question_number = 66 and q.correct_answer = 1;

commit;

-- Báo cho API biết cột mới
notify pgrst, 'reload schema';

-- Kiểm tra: phải ra 66
select count(*) as da_dich from public.questions q join public.exams e on e.id = q.exam_id
where e.year_label = 'R8-1' and q.question_en is not null;
