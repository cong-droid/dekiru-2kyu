-- Bản dịch tiếng Anh đề R7-1 (No.1–66). Sinh bởi scripts/export_en_sql.py — sửa ở scripts/data/R7-1/en_*.json rồi xuất lại.
-- Chạy trong Supabase → SQL Editor. Chỉ thêm / ghi 3 cột tiếng Anh, không đụng dữ liệu cũ; chạy lại vẫn an toàn.

begin;

alter table public.questions add column if not exists question_en text;
alter table public.questions add column if not exists options_en jsonb;
alter table public.questions add column if not exists explanation_en text;

-- No.1
update public.questions q set
  question_en = 'Using the symbols in the schematic diagram of soil composition below, which formula correctly gives the void ratio $e$?',
  options_en = '["$e = \\frac{V_w}{V_s}$ (volume of water / volume of soil particles)", "$e = \\frac{V_v}{V_s}$ (volume of voids / volume of soil particles)", "$e = \\frac{V_w}{V_v}$ (volume of water / volume of voids)", "$e = \\frac{m_s}{V_s}$ (mass of soil particles / volume of soil particles)"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Correct: the void ratio (間隙比) is the ratio of the void volume $V_v$ (= air $V_a$ + water $V_w$) to the volume of soil particles $V_s$: $e = \frac{V_v}{V_s}$ (no unit, not multiplied by 100).
(1) Wrong: $\frac{V_w}{V_s}$ takes only the volume of water and ignores the air in the voids.
(3) Wrong: $\frac{V_w}{V_v} \times 100$ is the degree of saturation $S_r$ (飽和度), not the void ratio.
(4) Wrong: $\frac{m_s}{V_s}$ is the density of soil particles $\rho_s$ (土粒子の密度), in g/cm³.
Also remember: porosity $n = \frac{V_v}{V} \times 100$ (%), water content $w = \frac{m_w}{m_s} \times 100$ (%).
Vocabulary:
• 間隙比 (かんげきひ): Void ratio
• 間隙 (かんげき): Voids, pores
• 土粒子 (どりゅうし): Soil particle
• 飽和度 (ほうわど): Degree of saturation
• 体積 (たいせき): Volume'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 1 and q.correct_answer = 1;

-- No.2
update public.questions q set
  question_en = 'Which combination of words correctly fills blanks イ to ハ in the following text about the measuring methods of the soundings shown below?
① In the standard penetration test, a hammer is dropped and the [イ] needed to drive the sampler 30 cm is counted.
② In the Dutch double-tube cone penetration test, a cone is pushed in at about 1 cm/s and the [ロ] is measured every 25 cm of depth.
③ In the screw weight penetration test (formerly the Swedish sounding test), weights are added in steps to give masses of 5, 15, 25, 50, 75 and 100 kg, and the [ハ] under each load is recorded.',
  options_en = '["イ: penetration resistance　ロ: number of blows　ハ: settlement", "イ: number of blows　ロ: settlement　ハ: penetration resistance", "イ: settlement　ロ: penetration resistance　ハ: number of blows", "イ: number of blows　ロ: penetration resistance　ハ: settlement"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(イ) 打撃回数 (number of blows): in the SPT, a 63.5 kg hammer falls freely from 76 cm and the blows needed to drive the sampler 30 cm are counted → this is the N-value (N値).
(ロ) 貫入抵抗 (penetration resistance): in the Dutch cone test the cone is pushed in statically (no hammering) and the cone resistance $q_c$ is read from a pressure gauge every 25 cm.
(ハ) 沈下量 (settlement): in the screw weight test (SWS) the load is raised in steps from 5 to 100 kg and the settlement (penetration) of the rod under each load is recorded; if it does not sink at 100 kg, the handle is turned and the number of rotations is counted.
(1), (2), (3) Wrong: they mix up the measured quantities.
Vocabulary:
• 標準貫入試験 (ひょうじゅんかんにゅうしけん): Standard penetration test (SPT)
• 打撃回数 (だげきかいすう): Number of blows
• 貫入抵抗 (かんにゅうていこう): Penetration resistance
• 沈下量 (ちんかりょう): Amount of settlement
• 載荷 (さいか): Loading'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 2 and q.correct_answer = 3;

-- No.3
update public.questions q set
  question_en = 'Which figure is the appropriate bending moment diagram when a concentrated load $P$ acts on the simple beam shown below?
Ignore the self-weight of the beam.',
  options_en = '["Figure (1)", "Figure (2)", "Figure (3)", "Figure (4)"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Correct: the reactions are $R_A = \frac{2P}{3}$ (left support, closer to the load) and $R_B = \frac{P}{3}$. The moment increases linearly from 0 at A to a maximum at the load point, $M_{max} = R_A \times \frac{L}{3} = \frac{2PL}{9}$, then decreases linearly to 0 at B → a positive triangle with its peak at $\frac{L}{3}$.
(2) Wrong: stepped rectangles are a shear force diagram under a concentrated load (here $+\frac{2P}{3}$ on the left and $-\frac{P}{3}$ on the right), not a moment diagram.
(3) Wrong: a sloping straight line that changes sign is the shear force diagram under a uniformly distributed load.
(4) Wrong: a parabola is the moment diagram under a uniformly distributed load.
Vocabulary:
• 単純梁 (たんじゅんばり): Simple beam
• 集中荷重 (しゅうちゅうかじゅう): Concentrated load
• 曲げモーメント図 (まげモーメントず): Bending moment diagram
• 反力 (はんりょく): Reaction force
• 自重 (じじゅう): Self-weight'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 3 and q.correct_answer = 0;

-- No.4
update public.questions q set
  question_en = 'In the figure below, forces $P_1$ and $P_2$ act around point O in the directions of the arrows. Which value of the moment of force about point O ($M_o$) is correct?
Moments about point O are positive when clockwise and negative when counterclockwise.',
  options_en = '["$M_o = 62$ [kN・m]", "$M_o = 44$ [kN・m]", "$M_o = 38$ [kN・m]", "$M_o = 22$ [kN・m]"]'::jsonb,
  explanation_en = 'Correct answer: (1).
Moment = force × perpendicular distance from point O to the line of action of the force.
• $P_1 = 10$ kN upward, 7 m to the left of O → clockwise (+): $+10 \times 7 = +70$ kN・m
• $P_2 = 4$ kN upward, 2 m to the right of O → counterclockwise (−): $-4 \times 2 = -8$ kN・m
$M_o = 70 - 8 = 62$ kN・m.
(2), (3), (4) Wrong: 44, 38 and 22 come from a wrong sign or lever arm (even $10 \times 2 + 4 \times 7 = 48$ or $70 - 4 \times 7 = 42$ is not correct).
Vocabulary:
• 力のモーメント (ちからのモーメント): Moment of force
• 時計まわり (とけいまわり): Clockwise
• 反時計まわり (はんとけいまわり): Counterclockwise
• 符号 (ふごう): Sign (+/−)
• 矢印 (やじるし): Arrow'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 4 and q.correct_answer = 0;

-- No.5
update public.questions q set
  question_en = 'Which combination correctly fills blanks イ to ハ in the figure below, which shows Bernoulli''s theorem for an ideal fluid?
The density of water is $\rho$, the gravitational acceleration is $g$, the mean velocities at sections ① and ② are $v_1$ and $v_2$, the pressures are $p_1$ and $p_2$, and the heights from a horizontal datum plane to the center of the flow at sections ① and ② are $z_1$ and $z_2$.',
  options_en = '["イ: $\\frac{v_1^2}{g}$　ロ: energy　ハ: $\\frac{p_2}{2g}$", "イ: $\\frac{v_1^2}{2g}$　ロ: hydraulic　ハ: $\\frac{p_2}{\\rho g}$", "イ: $\\frac{v_1^2}{g}$　ロ: hydraulic　ハ: $\\frac{p_2}{\\rho g}$", "イ: $\\frac{v_1^2}{2g}$　ロ: energy　ハ: $\\frac{p_2}{2g}$"]'::jsonb,
  explanation_en = 'Correct answer: (2).
Bernoulli''s theorem for an ideal fluid: $\frac{v^2}{2g} + \frac{p}{\rho g} + z = H_e$ (constant): velocity head + pressure head + elevation head = total head.
(イ) Velocity head at section ① = $\frac{v_1^2}{2g}$ (not $\frac{v_1^2}{g}$).
(ロ) The line joining the water levels in the piezometer tubes is the hydraulic grade line → 動水勾配 (hydraulic gradient). The line above it by the velocity head is the energy line (エネルギー線).
(ハ) Pressure head at section ② = $\frac{p_2}{\rho g}$ (pressure divided by the unit weight of water).
(1), (3), (4) Wrong: they use $\frac{v_1^2}{g}$ or $\frac{p_2}{2g}$, or call the hydraulic grade line the energy line.
Vocabulary:
• 速度水頭 (そくどすいとう): Velocity head
• 圧力水頭 (あつりょくすいとう): Pressure head
• 位置水頭 (いちすいとう): Elevation head
• 動水勾配 (どうすいこうばい): Hydraulic gradient
• 全水頭 (ぜんすいとう): Total head'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 5 and q.correct_answer = 1;

-- No.6
update public.questions q set
  question_en = 'Which of the following statements about construction machines used for earthwork is appropriate?',
  options_en = '["A backhoe is mainly used to excavate above the level of the machine.", "A bulldozer is mainly used for excavating and pushing soil and for trench excavation.", "A clamshell is used for deep excavation in confined places.", "A tractor shovel is used for loading, hauling and slope finishing."]'::jsonb,
  explanation_en = '(3) is the appropriate statement.
(3) Correct: a clamshell lowers a grab bucket vertically on a cable, so it can dig deep holes in confined places (foundation pits, open caissons, inside retaining walls).
(1) Wrong: a backhoe mainly digs BELOW the level of the machine (trenches, foundation pits). A loading shovel (ローディングショベル) digs above it.
(2) Wrong: a bulldozer excavates, pushes and spreads soil; trench excavation (溝掘り) is done by a backhoe or trencher.
(4) Wrong: a tractor shovel loads trucks and hauls over short distances; it is not used for slope finishing (a backhoe, etc. is used).
Vocabulary:
• バックホウ: Backhoe
• クラムシェル: Clamshell
• 押土 (おしど): Dozing (pushing soil)
• 溝掘り (みぞぼり): Trench excavation
• 法面仕上げ (のりめんしあげ): Slope finishing'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 6 and q.correct_answer = 2;

-- No.7
update public.questions q set
  question_en = 'Which combination of slope protection "Work type" and "Main purpose" is NOT appropriate?',
  options_en = '["Concrete pitching works: preventing collapse of the slope surface layer", "Seed spraying works: preventing erosion by rainwater", "Block masonry retaining wall works: resisting earth pressure to prevent collapse", "Sodding works: preventing collapse of a sliding soil mass"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Wrong: 張芝工 (sodding) is vegetation work that prevents surface erosion by rain and weathering and improves the landscape; it cannot hold a sliding soil mass. That requires structures such as retaining walls, ground anchors (アンカー工) or piles (杭工).
(1) Correct: concrete pitching is used on fractured rock slopes that collapse easily, to stop the surface layer from falling.
(2) Correct: seed spraying (grass) prevents erosion by rainwater.
(3) Correct: a block masonry retaining wall resists earth pressure and prevents the slope from collapsing.
Vocabulary:
• 法面保護工 (のりめんほごこう): Slope protection works
• 種子吹付工 (しゅしふきつけこう): Seed spraying works
• 張芝工 (はりしばこう): Sodding works (full turf cover)
• 浸食 (しんしょく): Erosion
• すべり土塊 (すべりどかい): Sliding soil mass'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 7 and q.correct_answer = 3;

-- No.8
update public.questions q set
  question_en = 'Which of the following statements about road embankment construction is appropriate?',
  options_en = '["The purpose of compacting an embankment is to bring the soil into a stable state by reducing the amount of water in its voids and so lowering its permeability.", "The edges of structures in an embankment are compacted carefully with the largest possible machines, such as bulldozers.", "Because strength may fall when the soil is soaked, the road embankment guidelines specify compaction at a placement water content between the optimum water content and the dry side.", "When backfilling behind structures, it is desirable to prevent rainwater inflow as far as possible and to provide underground drainage ditches for seepage water."]'::jsonb,
  explanation_en = '(4) is the appropriate statement.
(4) Correct: backfill behind structures (abutments, box culverts, etc.) easily settles unevenly because of water; keep rainwater out and drain seepage with underground ditches.
(1) Wrong: compaction reduces AIR voids (空気間隙) to lower permeability and raise strength and stability; it does not reduce the amount of water.
(2) Wrong: near structures, large machines cannot get close and may damage the structure, so small machines (rammers, plate compactors, small vibratory rollers) are used for careful compaction.
(3) Wrong: soil compacted on the dry side easily collapses and loses strength when soaked, so the guidelines specify the range from the optimum water content to the WET side (湿潤側).
Vocabulary:
• 盛土 (もりど): Embankment, fill
• 締固め (しめかため): Compaction
• 最適含水比 (さいてきがんすいひ): Optimum water content
• 裏込め (うらごめ): Backfill (behind a structure)
• 地下排水溝 (ちかはいすいこう): Underground drainage ditch'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 8 and q.correct_answer = 3;

-- No.9
update public.questions q set
  question_en = 'Which of the following statements about improvement methods for soft ground is NOT appropriate?',
  options_en = '["The chemical grouting method injects chemicals into the ground to increase its strength.", "The well point method lowers the groundwater level to increase the strength of the ground.", "The deep mixing method excavates all or part of the soft ground and replaces it with good-quality soil.", "The sand mat method lays sand on the surface to promote upper drainage for consolidation of the soft layer."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: excavating soft soil and replacing it with good soil is the replacement method (置換工法). The deep mixing method (深層混合処理工法) mixes a stabilizer such as cement or lime with the soft soil in place to a great depth, forming improved columns or blocks that raise strength and reduce settlement.
(1) Correct: the injected chemicals harden the soil, raising strength and lowering permeability.
(2) Correct: well points suck out water to lower the groundwater level and raise the effective stress, which increases ground strength.
(4) Correct: the sand mat is the upper drainage layer for consolidation and also lets construction machines travel.
Vocabulary:
• 軟弱地盤 (なんじゃくじばん): Soft ground
• 深層混合処理工法 (しんそうこんごうしょりこうほう): Deep mixing method
• 置換工法 (ちかんこうほう): Replacement method
• 薬液注入工法 (やくえきちゅうにゅうこうほう): Chemical grouting method
• 圧密 (あつみつ): Consolidation'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 9 and q.correct_answer = 2;

-- No.10
update public.questions q set
  question_en = 'Which of the following statements about cement used in concrete is NOT appropriate?',
  options_en = '["When cement weathers, its density decreases.", "When cement comes into contact with water, it gradually hardens while giving off heat of vaporization.", "The fineness of cement particles is generally expressed as specific surface area.", "Early-age strength is greater with ordinary Portland cement than with type B blast-furnace slag cement."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: cement in contact with water undergoes hydration, gives off HEAT OF HYDRATION (水和熱) and gradually hardens; "heat of vaporization" (気化熱) is the heat absorbed when a liquid evaporates and is unrelated.
(1) Correct: cement absorbs moisture and CO₂ from the air (weathering), which lowers its density, raises ignition loss and reduces strength.
(3) Correct: fineness is expressed as specific surface area (cm²/g, Blaine method); finer cement gains early strength faster.
(4) Correct: type B blast-furnace slag cement has lower early strength but good long-term strength; ordinary Portland cement gains early strength faster.
Vocabulary:
• 水和熱 (すいわねつ): Heat of hydration
• 風化 (ふうか): Weathering
• 粉末度 (ふんまつど): Fineness
• 比表面積 (ひひょうめんせき): Specific surface area
• 高炉セメント (こうろセメント): Blast-furnace slag cement'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 10 and q.correct_answer = 1;

-- No.11
update public.questions q set
  question_en = 'Which of the following statements about points to note when compacting concrete with an internal (rod-type) vibrator is NOT appropriate?',
  options_en = '["It is moved sideways through the concrete so that no unfilled parts remain in the formwork.", "It is inserted about 10 cm into the lower layer of concrete so that the upper and lower layers become one.", "The vibration time at each insertion point is about 5 to 15 seconds.", "It is pulled out slowly so that no hole is left in the concrete."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: a vibrator must not be used to move concrete sideways, because this causes segregation (材料分離). It is inserted vertically at even spacing (about ≤ 50 cm), and concrete is placed close to its final position.
(2) Correct: inserting it about 10 cm into the lower layer unites the two layers and avoids a cold joint.
(3) Correct: vibrate about 5 to 15 seconds at each point, until a shiny film of mortar appears on the surface.
(4) Correct: pull it out slowly so that the concrete closes the hole.
Vocabulary:
• 棒状バイブレータ (ぼうじょうバイブレータ): Internal (rod-type) vibrator
• 締固め (しめかため): Compaction
• 未充塡 (みじゅうてん): Unfilled
• 横移動 (よこいどう): Moving sideways
• 材料分離 (ざいりょうぶんり): Segregation'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 11 and q.correct_answer = 0;

-- No.12
update public.questions q set
  question_en = 'Which of the following statements about various types of concrete is appropriate?',
  options_en = '["Cold weather concreting is carried out when the daily mean temperature is expected to be 5 ℃ or lower.", "With mass concrete, attention must be paid to cracks caused by compressive stress due to the heat of hydration of cement.", "Superplasticized (flowing) concrete is premixed fresh concrete to which a retarder is added to increase fluidity; its slump is in principle 18 cm or less.", "Expansive concrete uses the effect of expansion to prevent cracks caused by volume change from forming or growing."]'::jsonb,
  explanation_en = '(4) is the appropriate statement.
(4) Correct: expansive concrete (with an expansive additive, 膨張材) compensates for drying and thermal shrinkage → fewer and smaller cracks.
(1) Wrong: under the Standard Specifications, cold weather concreting applies when the daily mean temperature is expected to be ≤ 4℃ (not 5℃).
(2) Wrong: in mass concrete, the heat of hydration creates an inside-outside temperature difference and restraint → TENSILE stress (引張応力) causes thermal cracks, not compressive stress.
(3) Wrong: superplasticized concrete uses a SUPERPLASTICIZER (流動化剤), not a retarder (遅延剤). The slump limit of 18 cm or less in principle is right.
Vocabulary:
• 寒中コンクリート (かんちゅうコンクリート): Cold weather concrete
• マスコンクリート: Mass concrete
• 水和熱 (すいわねつ): Heat of hydration
• 流動化剤 (りゅうどうかざい): Superplasticizer
• 膨張コンクリート (ぼうちょうコンクリート): Expansive concrete'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 12 and q.correct_answer = 3;

-- No.13
update public.questions q set
  question_en = 'Which of the following statements about the fabrication and assembly of reinforcing bars is NOT appropriate?',
  options_en = '["Reinforcing bars are fabricated by heating.", "Key intersections of reinforcing bars are tied with annealed steel wire.", "Reinforcing bars that have been bent are not bent back.", "Spacers in contact with the formwork are made of mortar or concrete."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: reinforcing bars are in principle fabricated at ROOM TEMPERATURE (常温加工). Heating changes the mechanical properties of the steel.
(2) Correct: key intersections are tied with annealed wire 0.8 mm or more in diameter so that the bars do not move during placing.
(3) Correct: bending back a bent bar makes the steel brittle and weaker → it must not be done.
(4) Correct: spacers touching the formwork must be mortar or concrete (not steel, which rusts) to secure the cover and durability.
Vocabulary:
• 鉄筋 (てっきん): Reinforcing bar
• 加工 (かこう): Processing, fabrication
• 焼なまし鉄線 (やきなましてっせん): Annealed steel wire
• 曲げ戻し (まげもどし): Bending back
• スペーサ: Spacer'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 13 and q.correct_answer = 0;

-- No.14
update public.questions q set
  question_en = 'Which of the following statements about the construction of precast piles is NOT appropriate?',
  options_en = '["In the inner excavation (nakabori) pile method, excavation is carried out so as to minimize loosening of the ground at the pile tip.", "The inner excavation pile method gives a lower bearing capacity than the driving method.", "When a pile group is installed by driving, driving proceeds from the center of the group toward the outside.", "With the driving method, using a hydraulic hammer is noisy and scatters oil."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: a hydraulic hammer (油圧ハンマ) has a cover, is quiet and does NOT scatter oil (unlike a diesel hammer), so it is often used in residential areas.
(1) Correct: when excavating inside the pile, avoid loosening the ground at the tip and avoid digging too far below it.
(2) Correct: the inner excavation method loosens the surrounding soil, so its bearing capacity is generally lower than that of driven piles (tip treatment such as cement milk injection is needed).
(3) Correct: driving from the center outward pushes the soil outside; driving inward compacts the soil in the middle and makes the later piles hard to drive.
Vocabulary:
• 既製杭 (きせいぐい): Precast pile
• 中掘り杭工法 (なかぼりぐいこうほう): Inner excavation (nakabori) pile method
• 打撃工法 (だげきこうほう): Driving method
• 群杭 (ぐんぐい): Pile group
• 油圧ハンマ (ゆあつハンマ): Hydraulic hammer'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 14 and q.correct_answer = 3;

-- No.15
update public.questions q set
  question_en = 'Which combination of cast-in-place pile "Method" and "Main equipment/material" is appropriate?
[Method] [Main equipment/material]',
  options_en = '["Reverse circulation method … Stand pipe", "All-casing method … Stabilizing fluid (bentonite slurry)", "Shinso (deep foundation shaft) method … Casing tube", "Earth drill method … Earth retaining material (liner plate)"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Correct: the reverse circulation method sets a short pipe (スタンドパイプ) at the top of the hole and protects the wall by hydrostatic pressure (water in the hole at least 2 m above groundwater).
(2) Wrong: the all-casing method protects the wall with CASING TUBES (ケーシングチューブ) over the full depth and uses no stabilizing fluid.
(3) Wrong: the shinso method (hand digging) holds the wall with LINER PLATES (ライナープレート) or steel rings, not casing tubes.
(4) Wrong: the earth drill method protects the wall with STABILIZING FLUID (bentonite slurry) and a short casing at the top, not liner plates.
Vocabulary:
• 場所打ち杭 (ばしょうちぐい): Cast-in-place pile
• リバースサーキュレーション工法 (こうほう): Reverse circulation method
• オールケーシング工法: All-casing method
• 深礎工法 (しんそこうほう): Shinso (deep foundation shaft) method
• 安定液 (あんていえき): Stabilizing fluid (bentonite)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 15 and q.correct_answer = 0;

-- No.16
update public.questions q set
  question_en = 'Which combination of member names for イ and ロ of the earth retaining works in the figure below is appropriate?',
  options_en = '["イ: strut　ロ: corner brace", "イ: wale　ロ: strut", "イ: corner brace　ロ: wale", "イ: wale　ロ: corner brace"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(イ) = 腹おこし (wale): a horizontal member along the inner face of the sheet piles that receives earth pressure and transfers it to the struts.
(ロ) = 火打ち (corner brace): a diagonal member at the corner of the excavation connecting two perpendicular wales (or a wale and a strut) to hold the corner.
切りばり (strut) crosses the excavation and props the two walls apart; it is neither (イ) nor (ロ).
→ (1), (2) and (3) each contain at least one wrong name.
Vocabulary:
• 土留め工 (どどめこう): Earth retaining works
• 腹おこし (はらおこし): Wale
• 火打ち (ひうち): Corner brace
• 切りばり (きりばり): Strut
• 部材 (ぶざい): Member'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 16 and q.correct_answer = 3;

-- No.17
update public.questions q set
  question_en = 'Which of the following statements about the mechanical properties of steel used as a civil engineering material is NOT appropriate?',
  options_en = '["Steel shows elasticity until the stress reaches the elastic limit.", "Steel shows plasticity when the stress exceeds the elastic limit.", "In the plastic range, strain remains in steel even if the stress is returned to zero.", "Steel is used within the plastic range, where no permanent strain occurs."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: structural steel is used within the ELASTIC RANGE (弾性領域), where no permanent strain occurs. The plastic range is exactly where permanent strain appears, so the statement contradicts itself.
(1) Correct: below the elastic limit, steel returns to its original shape when unloaded (elastic).
(2) Correct: beyond the elastic limit (past the yield point), steel becomes plastic.
(3) Correct: in the plastic range, permanent strain (永久ひずみ) remains after unloading.
Vocabulary:
• 鋼材 (こうざい): Steel material
• 弾性限度 (だんせいげんど): Elastic limit
• 塑性 (そせい): Plasticity
• ひずみ: Strain
• 永久ひずみ (えいきゅうひずみ): Permanent strain'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 17 and q.correct_answer = 3;

-- No.18
update public.questions q set
  question_en = 'Which of the following statements about high-strength bolts used in steel road bridges is appropriate?',
  options_en = '["In principle, high-strength bolts are tightened by turning the bolt head.", "High-strength bolts are tightened in order from the bolts at the edges of the splice plate toward those in the center.", "For torshear type high-strength bolts, final tightening is done with a dedicated tightening machine.", "In the inspection after tightening torshear type high-strength bolts, the breaking of the pintail is checked for half of the bolts."]'::jsonb,
  explanation_en = '(3) is the appropriate statement.
(3) Correct: torshear bolts (トルシア形) are finally tightened with a dedicated machine; when the specified force is reached, the pintail twists off.
(1) Wrong: in principle the NUT (ナット) is turned, not the bolt head (turning the head changes the torque coefficient).
(2) Wrong: tighten from the CENTER of the splice plate toward the edges so that the plate fits closely and does not warp.
(4) Wrong: the breaking of the pintail must be checked visually for ALL bolts, not half.
Vocabulary:
• 高力ボルト (こうりょくボルト): High-strength bolt
• 締付け (しめつけ): Tightening
• 連結板 (れんけつばん): Splice plate
• トルシア形 (がた): Torshear type
• 本締め (ほんじめ): Final tightening'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 18 and q.correct_answer = 2;

-- No.19
update public.questions q set
  question_en = 'Which of the following statements about measures to improve the durability of concrete structures is appropriate?',
  options_en = '["Use an expansive additive as a measure against frost damage.", "Make the cover of the reinforcing bars as large as possible as a measure against carbonation.", "Make the water-cement ratio as large as possible as a measure against salt damage.", "Use a superplasticizer as a measure against the alkali-silica reaction."]'::jsonb,
  explanation_en = '(2) is the appropriate statement.
(2) Correct: carbonation progresses inward from the surface; thick cover delays its arrival at the reinforcement → prevents rusting.
(1) Wrong: against frost damage, use an AIR-ENTRAINING AGENT (AE剤), whose tiny bubbles absorb the freezing pressure, not an expansive additive.
(3) Wrong: against salt damage, REDUCE the water-cement ratio (dense concrete) and increase the cover; a large W/C lets chloride ions in easily.
(4) Wrong: against the alkali-silica reaction, use non-reactive aggregate, blended cement (blast-furnace slag, fly ash) or limit total alkali to ≤ 3.0 kg/m³; a superplasticizer has no such effect.
Vocabulary:
• 耐久性 (たいきゅうせい): Durability
• 凍害 (とうがい): Frost damage
• 中性化 (ちゅうせいか): Carbonation (neutralization)
• 塩害 (えんがい): Salt damage
• かぶり: Cover (concrete cover)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 19 and q.correct_answer = 1;

-- No.20
update public.questions q set
  question_en = 'Which of the following statements about the construction of river levees is NOT appropriate?',
  options_en = '["When an old levee is removed, this is done after the ground of the new levee has become sufficiently stable.", "When a levee is widened, the added fill is placed on the land-side slope of the old levee where possible.", "When the foundation ground of a levee is soft, the slow loading method, ground improvement methods, etc. are used.", "During levee construction, a gradient is provided in the longitudinal direction of the levee so that rainwater does not stand on or seep into it."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: to drain rainwater and stop it from standing and seeping in, the gradient must be in the TRANSVERSE direction (堤体横断方向), about 4–5%, so that water runs off to the slopes; a longitudinal gradient cannot drain quickly.
(1) Correct: the old levee may be removed only after the new levee and its ground are stable, so that flood protection is continuous.
(2) Correct: widening fill is usually added on the land-side slope (裏法面), because the river-side slope faces the water and added fill there tends to form a weak plane.
(3) Correct: on soft ground, place the fill slowly in layers (緩速載荷工法) or improve the ground to avoid sliding and large settlement.
Vocabulary:
• 河川堤防 (かせんていぼう): River levee
• 腹付け (はらづけ): Levee widening (adding fill to the slope)
• 裏法面 (うらのりめん): Land-side slope face
• 緩速載荷工法 (かんそくさいかこうほう): Slow loading method
• 横断方向 (おうだんほうこう): Transverse direction'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 20 and q.correct_answer = 3;

-- No.21
update public.questions q set
  question_en = 'Which of the following statements about the construction of river revetments is NOT appropriate?',
  options_en = '["To ensure safety, it is desirable to build slope covering works as one unit with the same material and the same method.", "Concrete grid frame works are difficult to construct where the slope is gentle.", "Foundation works support the slope covering works and are built to protect against scouring and prevent backfill soil from flowing out.", "Foot protection works are built to prevent scouring of the river bed and protect the foundation and slope covering works."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: concrete grid frames (コンクリート法枠工) suit gentle slopes; it is STEEP slopes (急な場所) that are difficult (formwork and concrete are hard to place). The statement reverses "gentle" and "steep".
(1) Correct: the covering should be one unit of the same material and method; points where they change are weak and easily damaged in floods.
(3) Correct: the foundation supports the slope covering, protects the toe from scour and keeps the backfill from washing out.
(4) Correct: foot protection in front of the foundation prevents bed scour and protects the foundation and slope covering.
Vocabulary:
• 護岸 (ごがん): Revetment, bank protection
• 法覆工 (のりおおいこう): Slope covering works
• 法枠工 (のりわくこう): Grid frame works
• 根固工 (ねがためこう): Foot protection works
• 洗掘 (せんくつ): Scouring'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 21 and q.correct_answer = 1;

-- No.22
update public.questions q set
  question_en = 'Which of the following statements about sabo dams is appropriate?',
  options_en = '["For safety, etc., it is desirable to build a sabo dam on firm bedrock.", "Drainage holes are structures that soften the impact of water falling from the main dam and prevent scouring.", "The spillway is provided to divert the stream during construction and to reduce the water pressure on the main dam after sediment has accumulated.", "Front apron protection works are provided to prevent debris flow from directly hitting the dam body."]'::jsonb,
  explanation_en = '(1) is the appropriate statement.
(1) Correct: a sabo dam carries large loads (sediment, debris flow), so in principle it stands on firm bedrock for stability and resistance to scouring.
(2) Wrong: the structures that soften falling water and prevent scouring are the apron (水叩き) and sub-dam (副堰堤). Drainage holes (水抜き) divert the stream during construction and reduce water pressure after sedimentation.
(3) Wrong: this describes the drainage holes (水抜き). The spillway (水通し) is the notch at the top of the dam that lets water overflow safely.
(4) Wrong: front apron protection works (前庭保護工: sub-dam, apron, side walls, etc.) are downstream and prevent scouring by water falling over the dam; they do not stop debris flow from hitting the dam.
Vocabulary:
• 砂防堰堤 (さぼうえんてい): Sabo (erosion control) dam
• 水抜き (みずぬき): Drainage hole
• 水通し (みずとおし): Spillway (overflow section)
• 前庭保護工 (ぜんていほごこう): Front apron protection works
• 土石流 (どせきりゅう): Debris flow'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 22 and q.correct_answer = 0;

-- No.23
update public.questions q set
  question_en = 'Which of the following statements about landslide prevention works is NOT appropriate?',
  options_en = '["Soil removal works remove the unstable soil mass at the head of a landslide to reduce the driving force, and are classified as control works.", "Channel works collect surface water in channels and quickly drain it out of the landslide area, and are classified as control works.", "Drainage tunnel works in principle build a tunnel in stable ground, bore from it toward the aquifer and drain water through the tunnel, and are classified as restraint works.", "Anchor works fix steel members in the stable bedrock below the slip surface, tension them and fix them at the ground surface to restrain the landslide, and are classified as restraint works."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: a drainage tunnel lowers the groundwater level, changing natural conditions (water) to reduce the driving force → CONTROL works (抑制工), not restraint works (抑止工).
(1) Correct: removing soil at the head reduces the driving load → control works.
(2) Correct: channels keep surface water from seeping into the landslide → control works (surface drainage).
(4) Correct: anchors, piles, shafts, etc. resist the sliding force directly with structural strength → restraint works.
Remember: 抑制工 = change natural conditions (drainage, soil removal, counterweight fill); 抑止工 = load-bearing structures (piles, anchors, steel shafts).
Vocabulary:
• 地すべり (じすべり): Landslide
• 抑制工 (よくせいこう): Control works
• 抑止工 (よくしこう): Restraint works
• 排土工 (はいどこう): Soil removal works
• 帯水層 (たいすいそう): Aquifer'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 23 and q.correct_answer = 2;

-- No.24
update public.questions q set
  question_en = 'Which of the following statements about points to note in subgrade construction for asphalt road pavement is NOT appropriate?',
  options_en = '["For a fill subgrade, the guideline for the spreading thickness of one layer is a finished thickness of 40 cm or less.", "For a cut subgrade, tree roots, boulders, etc. within about 30 cm of the surface are removed before finishing.", "For a stabilized subgrade, the specified amount of stabilizer is spread evenly by a spreading machine or by hand.", "For a stabilized subgrade, temporary rolling is done with a pneumatic tire roller, etc. after the stabilizer has been mixed."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: for a fill subgrade (盛土路床), the guideline is a finished (compacted) thickness of 20 cm or less per layer, not 40 cm. A layer that is too thick cannot be compacted sufficiently.
(2) Correct: in a cut subgrade, roots and boulders within about 30 cm of the surface are removed first.
(3) Correct: the stabilizer (lime, cement, etc.) must be spread evenly in the specified amount, by machine or by hand.
(4) Correct: after mixing, temporary rolling with a tire roller or bulldozer stabilizes the material before remixing or main rolling.
Vocabulary:
• 路床 (ろしょう): Subgrade (about 1 m of soil directly below the pavement)
• 盛土路床 (もりどろしょう): Fill subgrade
• 敷均し (しきならし): Spreading
• 安定処理 (あんていしょり): Stabilization
• 仮転圧 (かりてんあつ): Temporary rolling'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 24 and q.correct_answer = 0;

-- No.25
update public.questions q set
  question_en = 'Which of the following statements about the construction of asphalt road pavement is NOT appropriate?',
  options_en = '["Debris, mud, loose stones, etc. are removed from the surface of the base or binder course before hot asphalt mixture is laid.", "To keep the mixture from sticking to the roller during initial rolling, a small amount of water, light oil, etc. is applied thinly.", "Many hair cracks may appear when the initial rolling temperature is too high or rolling is excessive.", "Joints and faces in contact with structures are coated with prime coat before paving so that they bond closely."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: joints and faces in contact with structures (curbs, manholes, etc.) must be coated with TACK COAT (タックコート) so that the mixture bonds. Prime coat (プライムコート) is applied to the subbase/base course (路盤) for bonding and waterproofing.
(1) Correct: the surface must be free of debris, mud and loose stones so that the layers bond.
(2) Correct: a thin film of a little water or light oil prevents sticking; too much damages the mixture.
(3) Correct: too high an initial rolling temperature or too much rolling causes hair cracks.
Vocabulary:
• 基層 (きそう): Binder course
• 初転圧 (しょてんあつ): Initial rolling
• 継目 (つぎめ): Joint
• プライムコート: Prime coat
• タックコート: Tack coat'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 25 and q.correct_answer = 3;

-- No.26
update public.questions q set
  question_en = 'Which of the following statements about damage to asphalt road pavement is NOT appropriate?',
  options_en = '["Rutting is a continuous depression in the traveling direction at the positions where wheels pass.", "Alligator cracking is caused by a drop in the bearing capacity of the subgrade or base, etc., and mainly starts from the center of the lane.", "Longitudinal unevenness is an irregularity of relatively long wavelength that occurs in the longitudinal direction of the road.", "Linear cracking is cracking that runs longitudinally or transversely on the pavement surface."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: alligator cracking from reduced bearing capacity of the subgrade or base (or fatigue) mainly starts in the WHEEL PATHS (わだち部), which bear repeated loads, not in the center of the lane.
(1) Correct: rutting is a continuous depression along the wheel paths.
(3) Correct: longitudinal unevenness has a relatively long wavelength along the road.
(4) Correct: linear cracks run lengthwise or crosswise (for example at construction joints).
Vocabulary:
• わだち掘れ (わだちぼれ): Rutting
• 亀甲状ひび割れ (きっこうじょうひびわれ): Alligator cracking
• 支持力 (しじりょく): Bearing capacity
• 縦断方向 (じゅうだんほうこう): Longitudinal direction
• 不陸 (ふりく): Surface irregularity'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 26 and q.correct_answer = 1;

-- No.27
update public.questions q set
  question_en = 'Which of the following statements about the characteristics of concrete road pavement is NOT appropriate?',
  options_en = '["Concrete slabs include ordinary concrete slabs, continuously reinforced concrete slabs and roller-compacted concrete slabs.", "By construction method, concrete pavement is broadly divided into the set-form method, slip-form method and roller compaction method.", "In concrete pavement, an asphalt interlayer is sometimes provided at the top of the base course.", "Subbase paper or gravel is sometimes laid on the subbase so that the concrete slab does not expand or contract."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: subbase paper (路盤紙) or a thin layer of sand is laid to REDUCE FRICTION between the slab and subbase so that the slab can expand and contract freely (avoiding cracks), and to stop mortar water from escaping into the subbase; it does not stop expansion and contraction.
(1) Correct: 3 types of slab: ordinary (jointed), continuously reinforced, and roller-compacted (RCCP).
(2) Correct: 3 construction methods: fixed form, slip form and roller compaction.
(3) Correct: an asphalt interlayer on top of the base course improves durability and prevents pumping under the slab.
Vocabulary:
• コンクリート版 (コンクリートばん): Concrete slab
• 連続鉄筋 (れんぞくてっきん): Continuous reinforcement
• 転圧コンクリート (てんあつコンクリート): Roller-compacted concrete
• 中間層 (ちゅうかんそう): Interlayer
• 路盤紙 (ろばんし): Subbase paper'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 27 and q.correct_answer = 3;

-- No.28
update public.questions q set
  question_en = 'Which of the following statements about dam construction is NOT appropriate?',
  options_en = '["For excavating the foundation of a dam body, the bench cut method is generally used because it causes little damage to the foundation rock and suits large-scale excavation.", "Foundation treatment of a concrete gravity dam generally consists of consolidation grouting and curtain grouting.", "After RCD concrete has been spread, transverse joints are made parallel to the dam axis to prevent irregular thermal cracks in the dam body.", "A central core type rockfill dam uses impervious material in the center of the dam body and semi-pervious material on its upstream and downstream sides."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: in the RCD method, transverse joints (横継目) are cut with a vibrating joint cutter after spreading, PERPENDICULAR to the dam axis (ダム軸に直角), to divide the dam into blocks and prevent thermal cracks; they are not parallel to the axis.
(1) Correct: bench cutting (ベンチカット工法) damages the bedrock little and suits large volumes → common for dam foundations.
(2) Correct: gravity dams are usually treated with consolidation grouting (improves shallow rock) and curtain grouting (stops deep seepage).
(4) Correct: a central core rockfill dam has an impervious core, semi-pervious zones (filter, transition) on both sides, and pervious rockfill outside.
Vocabulary:
• 基礎掘削 (きそくっさく): Foundation excavation
• ベンチカット工法 (ベンチカットこうほう): Bench cut method
• 横継目 (よこつぎめ): Transverse joint
• ダム軸 (ダムじく): Dam axis
• 遮水性 (しゃすいせい): Watertightness'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 28 and q.correct_answer = 2;

-- No.29
update public.questions q set
  question_en = 'Which of the following statements about construction by the mountain tunneling method is appropriate?',
  options_en = '["Shotcrete is sprayed so as to leave the unevenness of the ground.", "Steel arch supports are erected before the first layer of shotcrete is applied.", "In principle, rock bolts are installed obliquely to the tunnel excavation face.", "Supports are provided to prevent rock and soil from collapsing and to ensure work safety."]'::jsonb,
  explanation_en = '(4) is the appropriate statement.
(4) Correct: supports (shotcrete, rock bolts, steel arches) stabilize the surrounding ground, prevent collapse and ensure safety.
(1) Wrong: shotcrete must fill the hollows and give a smooth surface to avoid stress concentration, not leave the unevenness.
(2) Wrong: steel arch supports are erected AFTER the first shotcrete (一次吹付け後), and then the second layer is sprayed.
(3) Wrong: rock bolts are in principle installed PERPENDICULAR to the excavated face (radially) to work effectively.
Vocabulary:
• 山岳工法 (さんがくこうほう): Mountain tunneling method
• 吹付けコンクリート (ふきつけコンクリート): Shotcrete
• 鋼アーチ式支保工 (こうアーチしきしほこう): Steel arch support
• 地山 (じやま): Natural ground
• 掘削面 (くっさくめん): Excavated face'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 29 and q.correct_answer = 3;

-- No.30
update public.questions q set
  question_en = 'Which of the following statements about coastal wave-dissipating works using precast armor units (wave-dissipating blocks) is NOT appropriate?',
  options_en = '["Randomly placed blocks settle each time they are hit by high waves in rough weather, gradually interlock worse and become unstable.", "Wave-dissipating works are placed in front of a levee to lower the wave run-up height and reduce wave pressure.", "Layered placement arranges the blocks regularly and is stable, but installation takes effort and is difficult on curved sections of the coastline, etc.", "Precast armor units reduce wave energy as the waves pass between the blocks."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: with random placement, the blocks settle each time high waves hit them, gradually interlock BETTER and become STABLE.
(2) Correct: wave-dissipating works in front of a levee reduce the run-up height and wave pressure on the levee.
(3) Correct: layered placement is regular, stable and neat, but laborious and difficult on curved shorelines.
(4) Correct: waves passing through the gaps between blocks lose energy (friction, turbulence).
Vocabulary:
• 消波工 (しょうはこう): Wave-dissipating works
• 異形コンクリートブロック (いけいコンクリートブロック): Precast concrete armor unit
• 乱積み (らんづみ): Random placement
• 層積み (そうづみ): Layered placement
• 打上げ高 (うちあげだか): Wave run-up height'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 30 and q.correct_answer = 0;

-- No.31
update public.questions q set
  question_en = 'Which of the following statements about grab dredging is appropriate?',
  options_en = '["A grab dredger cannot be used in front of structures such as quay walls or in confined areas.", "It is harder to finish the bottom flat with a grab dredger than with a pump dredger.", "The as-built survey is carried out with an echo sounder but must not be done while the grab dredger is at the site.", "In grab dredging, overdredging must not be carried out in order to finish the planned area to a uniform water depth."]'::jsonb,
  explanation_en = '(2) is the appropriate statement.
(2) Correct: a grab removes soil bucket by bucket, so the bottom is uneven and harder to finish flat than with a pump dredger (continuous suction with a rotating cutter).
(1) Wrong: a grab dredger is well suited to dredging in front of quay walls (岸壁) and in confined areas, because the bucket is lowered vertically and works accurately close to structures.
(3) Wrong: the as-built survey (出来形確認測量) with an echo sounder should be done while the dredger is still on site, so that shallow spots can be dredged again at once.
(4) Wrong: because the bottom is uneven, a certain amount of overdredging (余掘) is needed so that the whole area reaches the design depth.
Vocabulary:
• 浚渫 (しゅんせつ): Dredging
• 岸壁 (がんぺき): Quay wall
• 出来形 (できがた): As-built shape
• 音響測深機 (おんきょうそくしんき): Echo sounder
• 余掘 (よぼり): Overdredging'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 31 and q.correct_answer = 1;

-- No.32
update public.questions q set
  question_en = 'Which of the following statements about track construction in railway works is NOT appropriate?',
  options_en = '["For the ballast bed, crushed stone is selected that is hard, highly wear-resistant and heavy per unit volume.", "A ballast bed is inexpensive and easy to construct and maintain, and regular correction and repair of the track are unnecessary.", "The subgrade surface is given a transverse drainage slope, and cobbles, tree roots, etc. near the surface are removed to finish it smooth.", "Sleepers are selected that are strong enough to support train loads and have a long service life."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: ballast is inexpensive and easy to build and maintain, but it settles, shifts and crushes under repeated train loads, deforming the track geometry → regular correction and repair (tamping, lifting, etc.) are ESSENTIAL.
(1) Correct: ballast must be hard, wear-resistant and heavy (high unit mass) to hold the sleepers and spread the load.
(3) Correct: the subgrade surface has a cross slope for drainage and is cleared of cobbles and roots and finished smooth.
(4) Correct: sleepers must be strong enough for train loads and durable.
Vocabulary:
• 軌道 (きどう): Track
• 道床 (どうしょう): Ballast bed
• 路床 (ろしょう): Subgrade (about 1 m of soil directly below the pavement)
• 排水勾配 (はいすいこうばい): Drainage slope
• 耐用年数 (たいようねんすう): Service life'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 32 and q.correct_answer = 1;

-- No.33
update public.questions q set
  question_en = 'Which of the following statements about the safety system for works on operating railway lines (conventional lines) is NOT appropriate?',
  options_en = '["A dedicated person responsible for track work must be stationed at all times for each work group.", "If the train lookout cannot secure the sighting distance, a relay lookout must be posted.", "A dedicated construction manager must be stationed at each work site at all times.", "A person in charge of power shutdown must be assigned even when no power shutdown work is carried out."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: a person in charge of power shutdown (停電責任者) is needed only when work involves shutting down the overhead line (き電停止工事), to apply for and confirm the shutdown, carry out grounding, etc. Without a shutdown, none is needed.
(1) Correct: a dedicated 軌道作業責任者 is stationed at all times for each work group.
(2) Correct: when visibility is insufficient (curves, tunnels, etc.), a 中継見張員 must be added to pass on train signals in time.
(3) Correct: a dedicated 工事管理者 is stationed at all times at each site.
Vocabulary:
• 営業線 (えいぎょうせん): Operating line
• 保安体制 (ほあんたいせい): Safety system
• 列車見張員 (れっしゃみはりいん): Train lookout
• き電停止 (きでんていし): Power supply shutdown (overhead line)
• 停電責任者 (ていでんせきにんしゃ): Person in charge of power shutdown'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 33 and q.correct_answer = 3;

-- No.34
update public.questions q set
  question_en = 'Which of the following statements about construction by the shield tunneling method is NOT appropriate?',
  options_en = '["A shield consists of a hood section, girder section and tail section, each with its own role.", "The shield is pushed forward by jacks in the hood section, and lining with segments is carried out in the tail section.", "To prevent loosening and settlement of the ground after the shield has passed, mortar, etc. is injected around the outside of the segments.", "During shield driving, attention is paid to changes in soil, overburden, etc. so that not too much soil is taken in."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: the shield jacks (シールドジャッキ) are in the GIRDER section (ガーダー部) and push against the installed segments. The hood section (フード部) holds the cutter head that excavates and stabilizes the face. Lining in the tail section (テール部) is right.
(1) Correct: a shield has 3 parts: フード部 (excavation), ガーダー部 (jacks, equipment, load bearing) and テール部 (segment assembly).
(3) Correct: backfill grouting (裏込め注入) fills the tail void and prevents loosening and surface settlement.
(4) Correct: taking in too much soil causes face collapse and settlement → control the excavated volume according to the soil and overburden.
Vocabulary:
• シールド工法 (シールドこうほう): Shield tunneling method
• セグメント: Segment (tunnel lining)
• 覆工 (ふっこう): Tunnel lining
• 地山 (じやま): Natural ground
• 土被り (どかぶり): Overburden'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 34 and q.correct_answer = 1;

-- No.35
update public.questions q set
  question_en = 'Which of the following statements about laying water supply pipes is appropriate?',
  options_en = '["When pipes with sockets are laid, the sockets face toward the low side.", "Ductile iron pipes are installed with the marks showing pipe diameter and year facing down.", "PVC pipes are stored in a place that is as well ventilated as possible and out of direct sunlight.", "As a standard, both straight pipes and fittings of cast iron are cut with a cutting machine."]'::jsonb,
  explanation_en = '(3) is the appropriate statement.
(3) Correct: PVC pipes age and deform under ultraviolet light and heat → store them in a ventilated place, away from direct sun (covered) and heat sources.
(1) Wrong: sockets must face the HIGH side (pipes are usually laid from low to high), which makes laying and jointing easy and stable.
(2) Wrong: ductile iron pipes are laid with the marks (diameter, year, etc.) facing UP so that they can be checked.
(4) Wrong: only straight pipes are cut with a cutting machine; fittings (異形管) must in principle NOT be cut.
Vocabulary:
• 布設 (ふせつ): Laying (pipes)
• 受口 (うけぐち): Socket (bell end)
• ダクタイル鋳鉄管 (ダクタイルちゅうてつかん): Ductile iron pipe
• 塩化ビニル管 (えんかビニルかん): PVC pipe
• 異形管 (いけいかん): Fitting (special pipe)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 35 and q.correct_answer = 2;

-- No.36
update public.questions q set
  question_en = 'Which combination of method names correctly matches descriptions イ and ロ of sewer pipe rehabilitation methods?
イ: A factory-made pipe with a diameter smaller than the existing sewer is pulled in, and a filler such as mortar is injected into the gap to form the rehabilitated pipe.
ロ: Rigid PVC material, etc. forming the surface is interlocked inside the existing sewer, and a filler such as mortar is injected into the gap between this resin pipe and the existing sewer to form the rehabilitated pipe.',
  options_en = '["イ: Sliplining method　ロ: Spiral-wound (pipe-making) method", "イ: Forming (close-fit lining) method　ロ: Spiral-wound (pipe-making) method", "イ: Spiral-wound (pipe-making) method　ロ: Forming (close-fit lining) method", "イ: Sliplining method　ロ: Forming (close-fit lining) method"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(イ) = さや管工法 (sliplining): a prefabricated pipe of smaller diameter is pulled or pushed into the old sewer and the gap is filled with mortar.
(ロ) = 製管工法 (pipe making in place): rigid PVC strips or panels are interlocked (かん合) into a pipe inside the old sewer, and mortar is injected into the gap.
形成工法 (forming) inserts a flexible material (thermoplastic resin, tube impregnated with thermosetting resin, etc.), expands it against the wall with steam or water pressure and hardens it with heat or light, without filling a gap with mortar.
→ (2), (3) and (4) each contain at least one wrong item.
Vocabulary:
• 管渠 (かんきょ): Sewer pipe, conduit
• 更生工法 (こうせいこうほう): Rehabilitation method
• さや管工法 (さやかんこうほう): Sliplining method
• 製管工法 (せいかんこうほう): Spiral-wound (pipe-making) method
• 充塡材 (じゅうてんざい): Filler'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 36 and q.correct_answer = 0;

-- No.37
update public.questions q set
  question_en = 'Under the Labor Standards Act, which of the following statements about working hours and breaks is INCORRECT?',
  options_en = '["When working hours exceed 8 hours, an employer must give at least 1 hour of break time during working hours.", "When an employer extends working hours and has workers work, premium wages must be paid for those hours.", "Within the range of normally foreseeable overtime, the time an employer may have a worker work is in principle limited to 360 hours per year.", "When there is a temporary need due to a disaster or other unavoidable cause, an employer may extend working hours without limit."]'::jsonb,
  explanation_en = '(4) is the INCORRECT statement.
(4) Wrong: under Art. 33, paragraph 1 of the Labor Standards Act, for a temporary need due to a disaster, etc., the employer must obtain permission from the administrative agency (労働基準監督署長) (or report afterward if urgent) and may extend hours only 「その必要の限度において」 (to the extent necessary), not without limit.
(1) Correct: Art. 34: at least 45 minutes for more than 6 hours of work and at least 1 hour for more than 8 hours, given during working hours.
(2) Correct: Art. 37: premium wages (割増賃金) must be paid for overtime, holiday and night work.
(3) Correct: Art. 36, paragraph 4: overtime under an Article 36 agreement (36協定) is in principle limited to 45 hours per month and 360 hours per year.
Vocabulary:
• 休憩時間 (きゅうけいじかん): Break time
• 割増賃金 (わりましちんぎん): Premium wages
• 時間外労働 (じかんがいろうどう): Overtime work
• 限度 (げんど): Limit
• 延長 (えんちょう): Extension'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 37 and q.correct_answer = 3;

-- No.38
update public.questions q set
  question_en = 'Under the Labor Standards Act, which of the following statements about the employment of minors and women is INCORRECT?',
  options_en = '["A person with parental authority or a guardian must conclude the labor contract on behalf of a person under the age of majority.", "A person with parental authority or a guardian must not receive the wages of a person under the age of majority on their behalf.", "An employer must not have a person under 18 years of age clean, oil, inspect or repair dangerous parts of a machine in operation.", "An employer must not have a woman, even one 18 years of age or older, do excavation work by human power underground."]'::jsonb,
  explanation_en = '(1) is the INCORRECT statement.
(1) Wrong: Art. 58, paragraph 1 of the Labor Standards Act says that parents or guardians must NOT conclude a labor contract in place of a person under the age of majority (who signs personally, with the representative''s consent).
(2) Correct: Art. 59: the person receives wages personally; parents or guardians must not receive them instead.
(3) Correct: Art. 62 and the Ordinance on Labor Standards for Minors (年少者労働基準規則, Art. 8) prohibit persons under 18 from cleaning, oiling, inspecting or repairing dangerous parts of running machines.
(4) Correct: Art. 64-2 and the Ordinance on Labor Standards for Women (女性労働基準規則, Art. 1) prohibit all women aged 18 or over from underground excavation by human power, blasting, etc.
Vocabulary:
• 親権者 (しんけんしゃ): Person with parental authority
• 後見人 (こうけんにん): Guardian
• 未成年者 (みせいねんしゃ): Person under the age of majority
• 労働契約 (ろうどうけいやく): Labor contract
• 坑内 (こうない): Inside a pit or tunnel (underground)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 38 and q.correct_answer = 0;

-- No.39
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which of the following is NOT work for which an employer must give workers special education?',
  options_en = '["Operation of a mobile crane with a lifting load of less than 1 t", "Assembly and dismantling of formwork shoring", "Arc welding", "Operation of a crane with a lifting load of less than 5 t"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Not included: assembling and dismantling formwork shoring (型枠支保工) requires an operations chief (作業主任者) chosen from those who have completed a skill training course (技能講習) (Industrial Safety and Health Act, Art. 14; Enforcement Order, Art. 6, item 14); it is not subject to 特別教育.
(1) Included: operating a mobile crane with a lifting load of less than 1 t (安衛則 Art. 36, item 16).
(3) Included: arc welding (安衛則 Art. 36, item 3).
(4) Included: operating a crane (クレーン) with a lifting load of less than 5 t (安衛則 Art. 36, item 15).
Basis: Art. 59, paragraph 3 of the Act: special education is required when workers are assigned to specified dangerous or harmful work.
Vocabulary:
• 特別の教育 (とくべつのきょういく): Special education (safety)
• つり上げ荷重 (つりあげかじゅう): Lifting load
• 移動式クレーン (いどうしきクレーン): Mobile crane
• 型枠支保工 (かたわくしほこう): Formwork shoring
• アーク溶接 (アークようせつ): Arc welding'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 39 and q.correct_answer = 1;

-- No.40
update public.questions q set
  question_en = 'Which of the following statements about the Construction Business Act is INCORRECT?',
  options_en = '["Persons engaged in construction work at a site must follow the guidance given by the chief engineer or supervising engineer as part of their duties.", "When deciding matters it must determine, such as the process details needed to carry out the contracted work, the prime contractor must hear the opinions of the subcontractors in advance.", "A specified construction business operator that receives an order directly from the client must assign a supervising engineer when the subcontract amount is equal to or more than the amount set by Cabinet Order.", "When concluding a contract, a construction business operator may prepare an estimate with a breakdown of material costs, labor costs, etc. for the main work types only."]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Wrong: Art. 20, paragraph 1 of the Construction Business Act asks contractors to endeavor to prepare an estimate showing the breakdown of material, labor and other costs for EACH TYPE of work (工事の種別ごと), and the number of days for each process, not only the main work types.
(1) Correct: Art. 26-4, paragraph 2: workers at the site must follow the guidance of the 主任技術者 or 監理技術者.
(2) Correct: Art. 24-2: the prime contractor must hear the subcontractors'' opinions before deciding process details, work methods, etc.
(3) Correct: Art. 26, paragraph 2: a specified operator contracted directly by the client must assign a 監理技術者 when total subcontracts reach the amount set by Cabinet Order (currently 50 million yen; 80 million yen for general building works).
Vocabulary:
• 主任技術者 (しゅにんぎじゅつしゃ): Chief engineer
• 監理技術者 (かんりぎじゅつしゃ): Supervising engineer
• 元請負人 (もとうけおいにん): Prime contractor
• 下請負人 (したうけおいにん): Subcontractor
• 見積り (みつもり): Estimate, quotation'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 40 and q.correct_answer = 3;

-- No.41
update public.questions q set
  question_en = 'Under the Construction Business Act, which of the following is CORRECT as a duty of the chief engineer and supervising engineer?',
  options_en = '["Preparing the estimate of subcontract prices for the construction work", "Preparing the construction plan of the construction work", "Preparing the subcontract documents for the construction work", "Preparing the financial plan of the construction work"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Correct: under Art. 26-4, paragraph 1 of the Construction Business Act (建設業法第26条の4), the chief and supervising engineers must faithfully prepare the construction plan (施工計画の作成), carry out schedule control (工程管理), quality control (品質管理) and other technical management, and give technical guidance and supervision to the workers at the site.
(1) Wrong: estimating subcontract prices is a business/contract task of the company, not a technical duty of the 主任技術者 or 監理技術者.
(3) Wrong: preparing subcontract documents is also a contracting task of the company (Art. 19) and not a duty under Art. 26-4.
(4) Wrong: financial planning is business management, not technical management of construction.
Vocabulary:
• 主任技術者 (しゅにんぎじゅつしゃ): Chief engineer
• 監理技術者 (かんりぎじゅつしゃ): Supervising engineer
• 職務 (しょくむ): Duties
• 施工計画 (せこうけいかく): Construction plan
• 下請契約書 (したうけけいやくしょ): Subcontract document'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 41 and q.correct_answer = 1;

-- No.42
update public.questions q set
  question_en = 'Under the River Act, which of the following does NOT require the permission of the river administrator?',
  options_en = '["Setting up a material storage yard for railway bridge works on land in the river area", "Collecting soil and stone accumulated on privately owned land in the river area", "Removing sediment accumulated near a water supply intake installed in the river area", "Installing a power transmission line in the air above the river area"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) No permission needed: removing sediment near an intake to maintain the function of a permitted facility is ordinary maintenance; the Enforcement Order of the River Act (河川法施行令) excludes it from the permission to collect soil and stone under Art. 25.
(1) Permission needed: occupying land in a river area (even as a temporary material yard) requires permission for land occupancy (土地の占用の許可, Art. 24).
(2) Permission needed: collecting soil and stone in a river area requires permission under Art. 25 (土石等の採取の許可), even on private land.
(4) Permission needed: the space above a river area is part of it; a power line crossing it requires permission for occupancy (Art. 24) and for construction of a structure (工作物の新築等の許可, Art. 26).
Vocabulary:
• 河川管理者 (かせんかんりしゃ): River administrator
• 河川区域 (かせんくいき): River area
• 占用 (せんよう): Occupancy
• 土石の採取 (どせきのさいしゅ): Extraction of soil and stone
• 取水口 (しゅすいこう): Water intake'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 42 and q.correct_answer = 2;

-- No.43
update public.questions q set
  question_en = 'Which of the following statements about the Building Standards Act is INCORRECT?',
  options_en = '["The ratio of the total floor area of a building to the site area is called the building coverage ratio.", "A building means a structure fixed to land that has a roof and columns or walls, and any gate or fence attached to it, etc.", "In principle, a building site must abut on a road for 2 m or more.", "A road means a road under the Road Act, City Planning Act, Land Readjustment Act, etc., and must in principle be 4 m or more wide."]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Wrong: total floor area (延べ面積) / site area is the floor area ratio (容積率, Art. 52). The building coverage ratio (建ぺい率, Art. 53) is the building area (建築面積, the horizontal projected area) / site area.
(2) Correct: this is the definition of 建築物 in Art. 2, item 1.
(3) Correct: the obligation to abut on a road (接道義務): the site must abut on a road for 2 m or more (Art. 43).
(4) Correct: a "road" under Art. 42 is in principle 4 m or more wide.
Vocabulary:
• 建ぺい率 (けんぺいりつ): Building coverage ratio
• 容積率 (ようせきりつ): Floor area ratio (FAR)
• 延べ面積 (のべめんせき): Total floor area
• 敷地 (しきち): Site
• 幅員 (ふくいん): Width (of a road)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 43 and q.correct_answer = 0;

-- No.44
update public.questions q set
  question_en = 'Under the Road Act, which of the following is NOT an item to be stated in the application submitted to the road administrator for permission to occupy a road?',
  options_en = '["Purpose of the road occupancy", "Period of the road occupancy", "Cost of carrying out the work", "Method of carrying out the work"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Not needed: the cost of the work is not an item in the road occupancy application.
(1), (2), (4) Needed: under Art. 32, paragraph 2 of the Road Act (道路法第32条), the application states the purpose, period and place of occupancy, the structure of the installation or object, the method of carrying out the work, the timing of the work and the method of restoring the road.
Vocabulary:
• 占用許可 (せんようきょか): Occupancy permission
• 道路管理者 (どうろかんりしゃ): Road administrator
• 申請書 (しんせいしょ): Application form
• 記載事項 (きさいじこう): Items to be stated
• 工事実施の方法 (こうじじっしのほうほう): Method of carrying out the work'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 44 and q.correct_answer = 2;

-- No.45
update public.questions q set
  question_en = 'Under the Noise Regulation Act, who designates the areas where the living environment of residents needs to be conserved?',
  options_en = '["Prefectural governor or city mayor", "Mayor of a town or village", "Minister of Health, Labour and Welfare", "Minister of the Environment"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Correct: under Art. 3 of the Noise Regulation Act (騒音規制法第3条), the Prefectural Governor (in a city area, the City Mayor, 市長) designates the "designated areas" (指定地域) where the living environment of residents must be conserved.
(2) Wrong: town and village mayors receive notifications of specified construction work (Art. 14) but have no power to designate areas.
(3) Wrong: the Minister of Health, Labour and Welfare is in charge of industrial safety and health and does not designate areas under the Noise Regulation Act.
(4) Wrong: the Minister of the Environment sets the noise standards (基準) but does not designate areas directly.
Vocabulary:
• 騒音規制法 (そうおんきせいほう): Noise Regulation Act
• 生活環境 (せいかつかんきょう): Living environment
• 保全 (ほぜん): Conservation
• 指定地域 (していちいき): Designated area
• 都道府県知事 (とどうふけんちじ): Prefectural governor'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 45 and q.correct_answer = 0;

-- No.46
update public.questions q set
  question_en = 'Under the Vibration Regulation Act, which of the following is NOT an item that a person who intends to carry out specified construction work in a designated area must submit to the municipal mayor?',
  options_en = '["Construction organization chart of the specified construction work", "Method of preventing vibration from the specified construction work", "Type, place, period and working hours of the specified construction work", "Sketch map of the vicinity of the place of the specified construction work"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Not an item: construction organization documents (施工体制台帳・施工体系図) belong to the Construction Business Act and are not part of the notification under the Vibration Regulation Act.
(2), (3) Required: under Art. 14 of the Vibration Regulation Act (振動規制法第14条), notify at least 7 days in advance: name and address, type of facility or structure, type, place, period and hours of the specified construction work, method of preventing vibration, etc.
(4) Required: under the Enforcement Regulations, a sketch map of the vicinity (付近の見取図) and the work schedule are attached to the notification.
Vocabulary:
• 振動規制法 (しんどうきせいほう): Vibration Regulation Act
• 特定建設作業 (とくていけんせつさぎょう): Specified construction work
• 届出 (とどけで): Notification
• 防止の方法 (ぼうしのほうほう): Method of prevention
• 見取図 (みとりず): Sketch map'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 46 and q.correct_answer = 0;

-- No.47
update public.questions q set
  question_en = 'Under the Act on Port Regulations, which of the following statements about applying for permission is CORRECT?',
  options_en = '["When a vessel has entered or intends to leave a specified port, it must obtain permission from the Captain of the Port.", "A person who intends to unload bamboo or timber from a vessel onto the water in a specified port must notify the Captain of the Port.", "A person who intends to carry out construction or other work in a specified port or near its boundary must obtain permission from the Captain of the Port.", "To load, transship or unload dangerous goods in a specified port, a vessel must notify the Captain of the Port."]'::jsonb,
  explanation_en = '(3) is the CORRECT statement.
(3) Correct: construction or other work in or near the boundary of a specified port requires the permission (許可) of the Captain of the Port (Act on Port Regulations, Art. 31).
(1) Wrong: entering or leaving a specified port requires only a notification (届出) (Art. 4), not permission.
(2) Wrong: unloading bamboo or timber from a vessel onto the water in a specified port requires permission (許可) (Art. 34), not just notification.
(4) Wrong: loading, transshipping or unloading dangerous goods in a specified port requires permission (許可) (Art. 23), not just notification.
Remember: in the 港則法, only entering and leaving port is a "notification"; most other acts need "permission".
Vocabulary:
• 港則法 (こうそくほう): Act on Port Regulations
• 港長 (こうちょう): Captain of the Port
• 特定港 (とくていこう): Specified port
• 船舶 (せんぱく): Vessel
• 危険物 (きけんぶつ): Dangerous goods'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 47 and q.correct_answer = 2;

-- No.48
update public.questions q set
  question_en = 'To find the elevation of new point B, a total station at known point A was used to measure the vertical angle and distance to the center of a reflector set up at new point B, giving the results in the table below. Which elevation of new point B is appropriate? The elevation of known point A is 30.00 m, there is no eccentricity at A or B, and the combined correction for curvature and refraction is ignored. Note that $\sin 30^\circ = 0.5$.',
  options_en = '["119.70 m", "124.70 m", "129.70 m", "134.70 m"]'::jsonb,
  explanation_en = 'Correct answer: (3).
Formula: $H_B = H_A + i_A + L_A \sin \alpha_A - f_B$.
Substitute: $H_B = 30.00 + 1.20 + 200.00 \times 0.5 - 1.50 = 30.00 + 1.20 + 100.00 - 1.50 = 129.70$ m.
(3) Correct: 129.70 m.
(1) Wrong: 119.70 m is 10 m less than the correct result (height difference miscalculated).
(2) Wrong: 124.70 m does not match the formula above.
(4) Wrong: 134.70 m is not correct; remember to SUBTRACT the reflector height $f_B$ and ADD the instrument height $i_A$.
Vocabulary:
• 標高 (ひょうこう): Elevation
• 高低角 (こうていかく): Vertical angle
• 斜距離 (しゃきょり): Slope distance
• 器械高 (きかいだか): Instrument height
• 測標高 (そくひょうだか): Reflector (target) height'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 48 and q.correct_answer = 2;

-- No.49
update public.questions q set
  question_en = 'Which of the following statements about the Standard Terms and Conditions for Public Works Contracts is INCORRECT?',
  options_en = '["Design documents mean the drawings, specifications, site explanation document and written answers to questions on the site explanation.", "If the design documents do not state the quality of construction materials, the materials must be of superior quality.", "The client must secure the construction site land and other land specified in the design documents as necessary for the work by the day the contractor needs it.", "In the completion inspection, the client may inspect the work by destroying it to the minimum extent."]'::jsonb,
  explanation_en = '(2) is the INCORRECT statement.
(2) Wrong: under Art. 13, paragraph 1 of the terms (約款第13条), if the design documents do not state the quality, materials must be of medium quality (中等の品質), not superior quality (上等).
(1) Correct: Art. 1 defines 設計図書 as the drawings, specifications, site explanation document and written answers to questions.
(3) Correct: the client must secure the construction land (工事用地の確保, Art. 16).
(4) Correct: in the completion inspection, the client may destroy the work to the minimum extent if necessary (Art. 32, paragraph 2); the contractor bears the cost of inspection and restoration.
Vocabulary:
• 請負契約約款 (うけおいけいやくやっかん): Contract terms and conditions
• 設計図書 (せっけいとしょ): Design documents
• 発注者 (はっちゅうしゃ): Client, ordering party
• 工事用地 (こうじようち): Construction site land
• 完成検査 (かんせいけんさ): Completion inspection'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 49 and q.correct_answer = 1;

-- No.50
update public.questions q set
  question_en = 'The figure below shows the cross section of a standard leaning-type retaining wall built on a cut slope. In which option are BOTH pairs of part name and symbol appropriate?',
  options_en = '["Retaining wall height: H1, toe slab: B2", "Retaining wall height: H2, heel of base slab: B1", "Retaining wall height: H1, heel of base slab: B2", "Retaining wall height: H2, toe slab: B1"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Correct: the retaining wall height (擁壁高) is H1, measured from the bottom of the base to the top of the wall, not from the ground in front. B2 (the circle at the rear, on the 地山 side) is the heel of the base slab (底版かかと).
(1) Wrong: H1 is right, but B2 is the heel (rear), not the toe slab.
(2) Wrong: H2 is only the exposed height from the ground in front to the top, not the wall height; B1 at the front is the toe, not the heel.
(4) Wrong: B1 is the toe slab (right), but H2 is not the wall height.
Vocabulary:
• もたれ式擁壁 (もたれしきようへき): Leaning-type retaining wall (leans on the slope)
• 擁壁高 (ようへきだか): Retaining wall height
• つま先版 (つまさきばん): Toe slab
• 底版かかと (ていばんかかと): Heel of base slab
• 裏込め材 (うらごめざい): Backfill material'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 50 and q.correct_answer = 2;

-- No.51
update public.questions q set
  question_en = 'Which combination of construction machine "Name" and "Performance indication" is appropriate?
[Name] … [Performance indication]',
  options_en = '["Concrete breaker … Power [kW]", "Concrete pump truck … Placing capacity [$\\mathrm{m^3/h}$]", "Crane … Boom length [m]", "Asphalt finisher … Mass [t]"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Correct: a concrete pump truck is indicated by its placing capacity (concrete pumped per hour, m³/h).
(1) Wrong: a concrete breaker (mounted on an excavator or hand-held) is indicated by its mass [kg], not power [kW].
(3) Wrong: a crane is indicated by its maximum lifting load [t] (つり上げ荷重), not boom length.
(4) Wrong: an asphalt finisher is indicated by its paving width [m] (舗装幅), not mass.
Vocabulary:
• 性能表示 (せいのうひょうじ): Performance indication
• 打込み能力 (うちこみのうりょく): Placing capacity
• つり上げ荷重 (つりあげかじゅう): Lifting load
• 舗装幅 (ほそうはば): Paving width
• 質量 (しつりょう): Mass'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 51 and q.correct_answer = 1;

-- No.52
update public.questions q set
  question_en = 'Which of the following statements about the preliminary survey for preparing a construction plan is NOT appropriate?',
  options_en = '["Road conditions, construction land, office land, etc. are surveyed for transporting materials and equipment and confirming land.", "Geology, groundwater, spring water, etc. are surveyed to understand the natural conditions of the site.", "The consistency of the design drawings and specifications with the site is surveyed to confirm the work quantities.", "The surroundings of the site, adjacent facilities, the source of labor supply, etc. are surveyed to understand the neighboring environment."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: the "source of labor supply" (労務の供給元) is surveyed for the procurement plan (調達計画: labor, materials, machines), not to understand the neighboring environment. Surveys of the neighboring environment cover the surroundings, adjacent structures, traffic, houses, noise/vibration sources, etc.
(1) Correct: haul roads, construction land and office land are surveyed for transport and land confirmation.
(2) Correct: geology, groundwater and spring water are natural conditions of the site.
(3) Correct: drawings and specifications are compared with the site to confirm the work quantities.
(Note: the exam prints the Furigana of 近接 as "きんりん"; the app corrects it to "きんせつ".)
Vocabulary:
• 事前調査 (じぜんちょうさ): Preliminary survey
• 自然条件 (しぜんじょうけん): Natural conditions
• 湧水 (ゆうすい): Spring water, inflow
• 仕様書 (しようしょ): Specifications
• 労務の供給元 (ろうむのきょうきゅうもと): Source of labor supply'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 52 and q.correct_answer = 3;

-- No.53
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which of the following statements about measures to prevent danger to workers is INCORRECT?',
  options_en = '["When lifting or lowering loads with a jack-type lifting machine, hard hats are worn.", "When work with a risk of falling is done at a height of 2 m and it is difficult to provide a work platform, a safety net is stretched and fall-arrest equipment meeting performance requirements is used.", "In open excavation work, hard hats are worn to prevent danger from flying or falling objects.", "When a scaffold 1.5 m high is assembled or dismantled, facilities for safely attaching fall-arrest equipment are in principle provided and the equipment is used."]'::jsonb,
  explanation_en = '(4) is the INCORRECT statement.
(4) Wrong: the duty to provide attachment facilities and use fall-arrest equipment when assembling or dismantling scaffolds applies to scaffolds 2 m or more in height, not 1.5 m.
(1) Correct: hard hats must be worn when lifting or lowering loads with a jack-type lifting machine.
(2) Correct: at 2 m or more with a risk of falling, if a work platform is difficult to provide, a safety net must be stretched and fall-arrest equipment used (Art. 518).
(3) Correct: hard hats must be worn in open excavation against flying or falling objects (Art. 366).
Vocabulary:
• 墜落 (ついらく): Fall (from a height)
• 作業床 (さぎょうゆか): Work platform
• 防網 (ぼうもう): Safety net
• 要求性能墜落制止用器具 (ようきゅうせいのうついらくせいしようきぐ): Fall-arrest equipment meeting performance requirements
• 保護帽 (ほごぼう): Hard hat'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 53 and q.correct_answer = 3;

-- No.54
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which of the following statements about what an employer must do to prevent dangers in demolishing concrete structures 5 m or more in height is INCORRECT?',
  options_en = '["Persons other than those involved in the work are prohibited from entering the area where demolition is carried out.", "When raising or lowering equipment, tools, etc., workers are made to use suspension ropes, hanging bags, etc.", "The employer decides the work method and the assignment of workers and directly supervises the work.", "When danger is expected because of bad weather such as strong wind or heavy rain, the work is stopped."]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Wrong: "deciding the work method and assignment of workers and directly supervising the work" is the duty of the operations chief (コンクリート造の工作物の解体等作業主任者, Ordinance on Industrial Safety and Health, Art. 517-18), not what the employer must do under Art. 517-15.
(1) Correct: unrelated persons must not enter the demolition area (Art. 517-15).
(2) Correct: suspension ropes or bags must be used to raise and lower tools (Art. 517-15).
(4) Correct: work must stop when strong wind, heavy rain, etc. is expected to cause danger (Art. 517-15).
Vocabulary:
• 解体作業 (かいたいさぎょう): Demolition work
• 立入禁止 (たちいりきんし): No entry
• つり袋 (つりぶくろ): Hanging bag
• 作業主任者 (さぎょうしゅにんしゃ): Operations chief
• 悪天候 (あくてんこう): Bad weather'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 54 and q.correct_answer = 2;

-- No.55
update public.questions q set
  question_en = 'Which of the following statements about the quality characteristics and test methods of asphalt pavement is NOT appropriate?',
  options_en = '["To check the grading of asphalt pavement materials, a sieve analysis test is performed.", "To check the strength of the subgrade under asphalt pavement, a compaction test is performed.", "To check the asphalt content and combined grading, an asphalt extraction test is performed.", "To check the stability of hot asphalt mixture, the Marshall stability test is performed."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: the strength (bearing capacity) of the subgrade is checked by the CBR test (or plate loading test, 平板載荷試験). The compaction test gives the optimum water content and maximum dry density.
(1) Correct: the grading (粒度) of materials is checked by sieve analysis.
(3) Correct: the extraction test separates the asphalt to find the asphalt content and combined aggregate grading.
(4) Correct: the stability of hot asphalt mixture is checked by the Marshall stability test.
Vocabulary:
• 粒度 (りゅうど): Grading
• ふるい分け試験 (ふるいわけしけん): Sieve analysis test
• 路床 (ろしょう): Subgrade (about 1 m of soil directly below the pavement)
• 締固め試験 (しめかためしけん): Compaction test
• 抽出試験 (ちゅうしゅつしけん): Extraction test'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 55 and q.correct_answer = 1;

-- No.56
update public.questions q set
  question_en = 'Ready-mixed concrete (JIS A 5308) was specified with a nominal strength of 21 and a slump of 12 cm. Which test result does NOT satisfy the judgment criteria?',
  options_en = '["The chloride ion content was 0.1 $\\mathrm{kg/m^3}$.", "The slump was 15.0 cm.", "The average of three compressive strength tests was 21.5 $\\mathrm{N/mm^2}$.", "The result of one compressive strength test was 20.5 $\\mathrm{N/mm^2}$."]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Not satisfied: for a specified slump of 12 cm (in the 8–18 cm range), the tolerance is ±2.5 cm → 9.5–14.5 cm; 15.0 cm exceeds the limit.
(1) Satisfied: the chloride ion content must be ≤ 0.30 kg/m³; 0.1 kg/m³ passes.
(3) Satisfied: the average of 3 tests must be ≥ the nominal strength of 21 N/mm²; 21.5 passes.
(4) Satisfied: one test must be ≥ 85% of the nominal strength = 0.85 × 21 = 17.85 N/mm²; 20.5 passes.
Vocabulary:
• 呼び強度 (よびきょうど): Nominal strength
• レディーミクストコンクリート: Ready-mixed concrete
• 塩化物イオン量 (えんかぶつイオンりょう): Chloride ion content
• 圧縮強度 (あっしゅくきょうど): Compressive strength
• 判定基準 (はんていきじゅん): Judgment criteria'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 56 and q.correct_answer = 1;

-- No.57
update public.questions q set
  question_en = 'Which of the following statements about environmental conservation measures around construction sites is NOT appropriate?',
  options_en = '["The traveling speed of haul vehicles is planned to be limited as necessary according to the road and its surroundings, to prevent noise and vibration.", "As a measure against noise and vibration when excavating and pushing soil with a bulldozer, avoid overloading and high-speed reversing and operate carefully.", "Noise can be prevented at the source, along the transmission path or at the receiving point; in construction work, measures at the receiving point are widely used.", "For measures against noise and vibration, reducing their absolute values and shortening the period of occurrence are considered."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: in construction, measures at the receiving point (soundproofing the windows of nearby houses, etc.) are usually not practical; the basic measures are at the source (low-noise, low-vibration machines and methods) and along the transmission path (noise barriers, etc.).
(1) Correct: limiting vehicle speed according to the road and area reduces noise and vibration.
(2) Correct: a bulldozer should not be overloaded or reversed at high speed, and should be operated carefully.
(4) Correct: reducing the absolute level and shortening the duration are the two basic approaches.
Vocabulary:
• 環境保全対策 (かんきょうほぜんたいさく): Environmental conservation measures
• 押土 (おしど): Dozing (pushing soil)
• 発生源 (はっせいげん): Source
• 伝搬経路 (でんぱんけいろ): Transmission path
• 受音点 (じゅおんてん): Sound receiving point'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 57 and q.correct_answer = 2;

-- No.58
update public.questions q set
  question_en = 'Which of the following is a specified construction material under the Act on Recycling of Construction-Related Materials (Construction Recycling Act)?',
  options_en = '["Waste plastic", "Asphalt concrete", "Rubber scrap", "Waste oil"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Included: asphalt concrete (アスファルト・コンクリート) is one of the 4 specified construction materials.
(1) Not included: waste plastic is industrial waste but not a specified construction material.
(3) Not included: rubber scrap is not a specified construction material.
(4) Not included: waste oil is not a specified construction material.
→ The 4 specified construction materials (Enforcement Order, Art. 1): concrete, concrete + iron, wood, asphalt concrete.
Vocabulary:
• 建設リサイクル法 (けんせつリサイクルほう): Construction Recycling Act
• 特定建設資材 (とくていけんせつしざい): Specified construction materials
• 再資源化 (さいしげんか): Recycling
• 廃プラスチック (はいプラスチック): Waste plastic
• 廃油 (はいゆ): Waste oil'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 58 and q.correct_answer = 1;

-- No.59
update public.questions q set
  question_en = 'How many of the four statements ① to ④ about work with construction machines are appropriate?
① Workability refers to the ability of construction machines to travel and is generally judged by the cone index.
② Rippability refers to the degree to which work can be done with a ripper mounted on a large bulldozer.
③ The working capacity of earthmoving machines is expressed as the average amount of work per hour of a single machine or a combination of machines.
④ The working efficiency of dump trucks varies with roadside conditions along the haul road, road surface conditions, day or night, etc.',
  options_en = '["One", "Two", "Three", "Four"]'::jsonb,
  explanation_en = 'Correct answer: (3).
Three statements are appropriate (②, ③, ④).
① Wrong: the ability of machines to travel over the ground is "trafficability" (トラフィカビリティー), judged by the cone index. "Workability" (ワーカビリティー) is the ease of working with fresh concrete.
② Correct: rippability is how easily soil or rock can be loosened by a ripper behind a large bulldozer (judged by the elastic wave velocity).
③ Correct: the working capacity of earthmoving machines is the average amount of work per hour (m³/h) of one machine or a combination.
④ Correct: dump truck efficiency depends on roadside conditions, the road surface, day/night, etc.
→ Number of appropriate statements = 3 → (3).
Vocabulary:
• トラフィカビリティー: Trafficability
• コーン指数 (コーンしすう): Cone index
• リッパ: Ripper
• 作業能力 (さぎょうのうりょく): Working capacity
• 作業効率 (さぎょうこうりつ): Working efficiency'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 59 and q.correct_answer = 2;

-- No.60
update public.questions q set
  question_en = 'Which combination of words appropriately fills blanks イ to ニ in the following text about preparing a construction plan?
・The construction technology plan mainly consists of the work plan and [イ].
・The temporary facility plan mainly consists of [ロ] and the site office.
・The procurement plan mainly consists of [ハ] and the material plan.
・The management plan mainly consists of the quality control plan and [ニ].',
  options_en = '["イ: the labor plan　ロ: construction roads　ハ: the safety and health plan　ニ: the direct temporary works plan", "イ: the schedule plan　ロ: the financial plan　ハ: the machinery plan　ニ: the direct temporary works plan", "イ: the labor plan　ロ: the financial plan　ハ: the safety and health plan　ニ: the environmental conservation plan", "イ: the schedule plan　ロ: construction roads　ハ: the machinery plan　ニ: the environmental conservation plan"]'::jsonb,
  explanation_en = 'Correct answer: (4).
Parts of a construction plan:
・Construction technology plan (施工技術計画): work plan, (イ) schedule plan (工程計画).
・Temporary facility plan (仮設備計画): (ロ) construction roads (工事用道路), site office, material yard, etc. (direct/indirect temporary works).
・Procurement plan (調達計画): labor plan, (ハ) machinery plan (機械計画), material plan.
・Management plan (管理計画): quality control plan, (ニ) environmental conservation plan (環境保全計画), safety and health plan, etc.
(4) Correct: (イ) schedule, (ロ) construction roads, (ハ) machinery, (ニ) environmental conservation match the list above.
(1) Wrong: the labor plan belongs to procurement; the safety and health plan belongs to management; direct temporary works belong to the temporary facility plan.
(2) Wrong: the financial plan (資金計画) is not part of the temporary facility plan; (ニ) direct temporary works are not part of the management plan.
(3) Wrong: (イ) labor, (ロ) finance and (ハ) safety and health are all in the wrong group.
Vocabulary:
• 施工技術計画 (せこうぎじゅつけいかく): Construction technology plan
• 仮設備計画 (かりせつびけいかく): Temporary facility plan
• 調達計画 (ちょうたつけいかく): Procurement plan
• 工程計画 (こうていけいかく): Schedule plan
• 環境保全計画 (かんきょうほぜんけいかく): Environmental conservation plan'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 60 and q.correct_answer = 3;

-- No.61
update public.questions q set
  question_en = 'Which combination lists ALL and ONLY the appropriate statements among ① to ④ about the names and characteristics of schedule charts?
① A network diagram systematically shows the relationships, order, number of days, etc. of the work activities.
② A cumulative progress curve shows the cumulative progress ratio of the whole work with a curve.
③ A bar chart has the progress on the vertical axis and shows the progress of each work type with diagonal lines.
④ A graph-type schedule chart has the partial works on the vertical axis and shows the days needed for the work on the horizontal axis with bars.',
  options_en = '["①②", "①④", "①②③", "②③④"]'::jsonb,
  explanation_en = 'Correct answer: (1).
① Correct: a network diagram shows the sequence, relationships and days of activities clearly, so the critical path can be found.
② Correct: a cumulative progress curve plots the cumulative completion ratio of the whole work over time and is usually S-shaped.
③ Wrong: "progress on the vertical axis, a diagonal line for each work type" describes the GRAPH-TYPE chart (グラフ式工程表). A bar chart has work items on the vertical axis, days on the horizontal axis, and shows bars.
④ Wrong: "work items on the vertical axis, days on the horizontal axis, shown with bars" describes the BAR CHART (バーチャート), not the graph-type chart.
→ Appropriate statements: ①② → answer (1).
Vocabulary:
• 工程表 (こうていひょう): Schedule chart
• ネットワーク式工程表 (ネットワークしきこうていひょう): Network diagram
• 出来高累計曲線 (できだかるいけいきょくせん): Cumulative progress curve
• 縦軸 (たてじく) / 横軸 (よこじく): Vertical axis / horizontal axis
• 斜線 (しゃせん): Diagonal line'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 61 and q.correct_answer = 0;

-- No.62
update public.questions q set
  question_en = 'Which combination of words correctly fills blanks イ to ニ in the following text about the network diagram below? In the figure, A to H between events are activities and the numbers are durations in days.
・[イ] and [ロ] are activities on the critical path.
・The earliest start time of activity F is [ハ].
・The total duration of this schedule is [ニ].',
  options_en = '["イ: activity B　ロ: activity E　ハ: day 8　ニ: 16 days", "イ: activity C　ロ: activity F　ハ: day 7　ニ: 15 days", "イ: activity B　ロ: activity E　ハ: day 7　ニ: 16 days", "イ: activity C　ロ: activity F　ハ: day 8　ニ: 15 days"]'::jsonb,
  explanation_en = 'Correct answer: (1).
Earliest time of each event: ①=3 (A); ③=3+5=8 (B); ④=max(①+C=3+4=7, ③+dummy 0=8)=8; ②=3+5=8 (D); ⑤=max(③+E=8+5=13, ④+F=8+4=12)=13; ⑥=max(⑤+H=13+3=16, ②+G=8+6=14)=16.
→ Critical path: A→B→E→H (3+5+5+3=16 days).
(1) Correct: B and E are on the critical path; F must wait for both C (day 7) and B through the dummy (day 8), so it can start on day 8 at the earliest; the total duration is 16 days.
(2) Wrong: C and F are not on the critical path (A→C→F→H is only 14 days); F cannot start on day 7 because the dummy ③→④ makes it wait for B (day 8); the total is 16 days.
(3) Wrong: (ハ) should be day 8 (day 7 results from forgetting the dummy ③→④).
(4) Wrong: (イ)(ロ) should be B and E; (ニ) should be 16 days.
Vocabulary:
• ネットワーク式工程表 (ネットワークしきこうていひょう): Network diagram
• クリティカルパス: Critical path
• 最早開始時刻 (さいそうかいしじこく): Earliest start time
• 作業日数 (さぎょうにっすう): Activity duration (days)
• 工期 (こうき): Construction period, duration'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 62 and q.correct_answer = 0;

-- No.63
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which combination of numbers correctly fills blanks イ to ニ in the following text about the safety of scaffolds 2 m or more in height (excluding single-row and suspended scaffolds)?
・Scaffold floor boards are attached to at least [イ] supports so that they do not shift or fall off.
・The width of a scaffold work platform is [ロ] cm or more.
・The gap between scaffold floor boards is [ハ] cm or less.
・Toe boards provided where objects may fall from the work platform are [ニ] cm or more in height.',
  options_en = '["イ：2　ロ：40　ハ：3　ニ：10", "イ：3　ロ：30　ハ：5　ニ：10", "イ：3　ロ：40　ハ：3　ニ：5", "イ：2　ロ：30　ハ：5　ニ：5"]'::jsonb,
  explanation_en = 'Correct answer: (1).
Under Art. 563 of the Ordinance on Industrial Safety and Health (労働安全衛生規則), work platforms on scaffolds 2 m or more in height must:
• be 40 cm or more wide, with gaps between boards of 3 cm or less;
• have boards attached to 2 or more supports so that they do not shift or fall off;
• where objects may fall, have toe boards (幅木) 10 cm or more high, a net or mesh sheet (メッシュシート), etc.
(1) Correct: 2 – 40 – 3 – 10.
(2) Wrong: at least 2 supports (not 3); width 40 cm (not 30); gap 3 cm (not 5).
(3) Wrong: (イ) is 2; toe boards are at least 10 cm high (not 5).
(4) Wrong: width 40 cm, gap 3 cm, toe boards 10 cm.
Vocabulary:
• 足場 (あしば): Scaffold
• 作業床 (さぎょうゆか): Work platform
• 床材 (ゆかざい): Floor board
• 隙間 (すきま): Gap
• 幅木 (はばき): Toe board'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 63 and q.correct_answer = 0;

-- No.64
update public.questions q set
  question_en = 'Under the Safety Ordinance for Cranes, which combination of words correctly fills blanks イ to ニ in the following text about what an employer must do for work using a mobile crane?
・When strong wind is expected to make mobile crane work dangerous, the work must be [イ].
・Indications, etc. must be provided so that the mobile crane operator and the [ロ] can always know the rated load of the crane.
・In mobile crane work, a person to carry out [ハ] must in principle be appointed.
・The mobile crane operator must not be allowed to leave the [ニ] while a load is suspended.',
  options_en = '["イ: stopped　ロ: signal person　ハ: monitoring　ニ: operating position", "イ: carried out with care　ロ: signal person　ハ: monitoring　ニ: slewing range", "イ: stopped　ロ: slinger　ハ: signaling　ニ: operating position", "イ: carried out with care　ロ: slinger　ハ: signaling　ニ: slewing range"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Correct: (イ) when strong wind causes danger, work must be STOPPED (中止) (Safety Ordinance for Cranes, Art. 74-3); (ロ) indications must let the operator and SLINGER (玉掛け) always know the rated load (Art. 70-2); (ハ) fixed signals must be decided and a person appointed to give SIGNALS (合図), except when the operator works alone (Art. 71); (ニ) the operator must not leave the OPERATING POSITION (運転位置) while a load is suspended (Art. 75).
(1) Wrong: (ロ) is the slinger; (ハ) is signaling, not "monitoring".
(2) Wrong: work must stop in dangerous wind, not be "carried out with care"; (ニ) is the operating position, not the slewing range.
(4) Wrong: (イ) should be stopped; (ニ) should be the operating position.
Vocabulary:
• 移動式クレーン (いどうしきクレーン): Mobile crane
• 強風 (きょうふう): Strong wind
• 定格荷重 (ていかくかじゅう): Rated load
• 玉掛け (たまがけ): Slinging
• 合図 (あいず): Signal'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 64 and q.correct_answer = 2;

-- No.65
update public.questions q set
  question_en = 'Which combination lists ALL and ONLY the appropriate statements among ① to ④ about the $\bar{x}$-R control chart used in quality control?
① The $\bar{x}$ control chart controls changes in process variation by the width of the distribution of each group.
② The R control chart controls changes in the mean by the mean value of each group.
③ The $\bar{x}$-R control chart is a line-graph control chart that combines the $\bar{x}$ control chart and the R control chart.
④ The $\bar{x}$-R control chart controls changes in the mean of each group and changes in variation at the same time.',
  options_en = '["①②", "③④", "①②③", "②③④"]'::jsonb,
  explanation_en = 'Correct answer: (2).
① Wrong: the $\bar{x}$ chart controls changes in the MEAN through the mean of each group; "width of distribution → variation" describes the R chart (swapped).
② Wrong: the R chart controls VARIATION through the range $R = x_{max} - x_{min}$ of each group; "mean value" describes the $\bar{x}$ chart.
③ Correct: the $\bar{x}$-R chart is a line graph combining the $\bar{x}$ chart (top) and R chart (bottom).
④ Correct: by combining them, the $\bar{x}$-R chart follows changes in the mean and in variation at the same time.
→ Appropriate statements: ③④ → answer (2).
Vocabulary:
• 管理図 (かんりず): Control chart
• 平均値 (へいきんち): Mean value
• ばらつき: Variation, scatter
• 併用 (へいよう): Combined use
• 折れ線グラフ (おれせんグラフ): Line graph'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 65 and q.correct_answer = 1;

-- No.66
update public.questions q set
  question_en = 'Which combination lists ALL and ONLY the appropriate statements among ① to ④ about quality control of embankment compaction?
① The method specification system specifies the type of compaction machine, number of passes, spreading thickness of the fill material, etc.
② The quality specification system states the embankment quality in the specifications and leaves the compaction method to the contractor.
③ Construction with ICT construction machines is expected to improve productivity, support work style reform, improve quality, etc.
④ Embankment compaction is carried out to obtain the required strength characteristics, for purposes such as slope stability and increasing the water content of the soil.',
  options_en = '["①②", "③④", "①②③", "②③④"]'::jsonb,
  explanation_en = 'Correct answer: (3).
① Correct: the method specification system (工法規定方式) specifies the machine type, number of passes, layer thickness, etc.; it is used when quality is hard to check directly.
② Correct: the quality specification system (品質規定方式) states the required quality (degree of compaction, saturation, etc.) in the 仕様書 and leaves the compaction method to the contractor.
③ Correct: ICT machines (GNSS control, roller pass counting, etc.) are expected to raise productivity, support work style reform and improve quality.
④ Wrong: compaction aims at slope stability, higher bearing capacity, fewer voids, lower permeability, and less settlement and water content change due to seepage, NOT at "increasing the water content of the soil".
→ Appropriate statements: ①②③ → answer (3).
Vocabulary:
• 締固め (しめかため): Compaction
• 工法規定方式 (こうほうきていほうしき): Method specification system
• 品質規定方式 (ひんしつきていほうしき): Quality specification system
• 敷均し (しきならし): Spreading
• 含水比 (がんすいひ): Water content'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R7-1' and q.question_number = 66 and q.correct_answer = 2;

commit;

-- Báo cho API biết cột mới
notify pgrst, 'reload schema';

-- Kiểm tra: phải ra 66
select count(*) as da_dich from public.questions q join public.exams e on e.id = q.exam_id
where e.year_label = 'R7-1' and q.question_en is not null;
