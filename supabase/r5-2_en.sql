-- Bản dịch tiếng Anh đề R5-2 (No.1–61). Sinh bởi scripts/export_en_sql.py — sửa ở scripts/data/R5-2/en_*.json rồi xuất lại.
-- Chạy trong Supabase → SQL Editor. Chỉ thêm / ghi 3 cột tiếng Anh, không đụng dữ liệu cũ; chạy lại vẫn an toàn.

begin;

alter table public.questions add column if not exists question_en text;
alter table public.questions add column if not exists options_en jsonb;
alter table public.questions add column if not exists explanation_en text;

-- No.1
update public.questions q set
  question_en = 'Which combination of "Type of earthwork" and "Machine used" is NOT appropriate?
[Type of earthwork] [Machine used]',
  options_en = '["Excavation and loading … Clamshell", "Rock drilling … Motor grader", "Slope finishing … Backhoe", "Compaction … Tire roller"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Wrong: a モータグレーダ levels and spreads soil, finishes road surfaces and cuts side ditches; it does not drill rock. Rock drilling and breaking (さく岩) uses breakers (ブレーカ), crawler drills (クローラドリル) and drill jumbos (ドリルジャンボ).
(1) Correct: a クラムシェル digs vertically deep in confined places (foundation pits, shafts) and loads soil onto trucks.
(3) Correct: a バックホゥ is used to trim and finish slopes (法面仕上げ) and to dig below its standing level.
(4) Correct: a タイヤローラ compacts embankments, subbase courses and asphalt mixtures.
Vocabulary:
• 土工作業 (どこうさぎょう): Earthwork
• 掘削 (くっさく): Excavation
• 積込み (つみこみ): Loading
• 法面仕上げ (のりめんしあげ): Slope finishing
• 締固め (しめかため): Compaction'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 1 and q.correct_answer = 1;

-- No.2
update public.questions q set
  question_en = 'Which combination of slope protection "Work type" and "Purpose" is NOT appropriate?
[Work type] [Purpose]',
  options_en = '["Seed spraying works … Limiting collapse due to frost heave", "Block masonry retaining wall works … Resisting earth pressure to prevent collapse", "Mortar spraying works … Preventing infiltration of surface water", "Strip sodding works … Preventing erosion of cut slope surfaces"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Wrong: 筋芝工 (strip sodding) places horizontal strips of turf in each layer while the soil is being filled, so it can only be used on EMBANKMENT slopes (盛土面) to prevent erosion. It cannot be done on cut slopes (切土面), which use full sodding (張芝工) or seed spraying.
(1) Correct: 種子吹付け工 is vegetation work that prevents surface erosion and limits surface collapse due to frost heave (凍上崩落).
(2) Correct: a ブロック積擁壁工 is a structure that resists earth pressure and prevents the slope from collapsing.
(3) Correct: モルタル吹付け工 covers the slope surface, keeping surface water out and preventing weathering.
Vocabulary:
• 法面保護工 (のりめんほごこう): Slope protection works
• 種子吹付け工 (しゅしふきつけこう): Seed spraying works
• 凍上 (とうじょう): Frost heave
• 筋芝工 (すじしばこう): Strip sodding works
• 切土 (きりど): Cut (excavated slope)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 2 and q.correct_answer = 3;

-- No.3
update public.questions q set
  question_en = 'Which of the following statements about the desirable conditions for embankment material in road earthwork is NOT appropriate?',
  options_en = '["It is easy to secure trafficability for construction machines.", "It is highly compressible after compaction and keeps the embankment stable.", "It is easy to spread and has high shear strength after compaction.", "It resists erosion by rainwater, etc. and swells little when it absorbs water."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: good fill material must have LOW compressibility after compaction (圧縮性が小さい). High compressibility makes the embankment settle a lot after construction, so it does not stay stable.
(1) Correct: the material must let construction machines travel on the embankment (トラフィカビリティー).
(3) Correct: being easy to spread and having high shear strength (せん断強度) after compaction is desirable.
(4) Correct: material that resists rain erosion and swells little when wet is good material.
Vocabulary:
• 盛土材料 (もりどざいりょう): Fill material
• 圧縮性 (あっしゅくせい): Compressibility
• せん断強度 (せんだんきょうど): Shear strength
• 敷均し (しきならし): Spreading
• 膨潤性 (ぼうじゅんせい): Swelling property'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 3 and q.correct_answer = 1;

-- No.4
update public.questions q set
  question_en = 'Which of the following soft ground improvement methods is a compaction method?',
  options_en = '["Well point method", "Lime pile method", "Vibroflotation method", "Preloading method"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Correct: the バイブロフローテーション工法 inserts a vibrator with water jets into loose sand and compacts the ground by vibration while adding material → 締固め工法.
(1) Wrong: the ウェルポイント工法 lowers the groundwater level (地下水位低下工法).
(2) Wrong: the 石灰パイル工法 uses quicklime, which absorbs water and expands, to stabilize the soil (固結工法, solidification).
(4) Wrong: the プレローディング工法 is a loading method (載荷工法) that makes the ground settle and consolidate in advance.
Vocabulary:
• 軟弱地盤 (なんじゃくじばん): Soft ground
• 改良工法 (かいりょうこうほう): Improvement method
• 締固め工法 (しめかためこうほう): Compaction method
• 石灰 (せっかい): Lime
• 載荷工法 (さいかこうほう): Loading method'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 4 and q.correct_answer = 2;

-- No.5
update public.questions q set
  question_en = 'Which of the following statements about the properties of aggregate used in concrete is NOT appropriate?',
  options_en = '["If aggregate with a large abrasion loss is used, the abrasion resistance of the concrete drops.", "The larger the fineness modulus of aggregate, the finer its grading.", "A spherical grain shape is better for aggregate than a flat or elongated one.", "If aggregate contains many organic impurities, the setting, strength, etc. of concrete are adversely affected."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: the LARGER the fineness modulus (粗粒率, F.M.), the COARSER the aggregate (粒度が粗い); the smaller it is, the finer.
(1) Correct: aggregate with a large abrasion loss (すりへり減量) is weak and lowers the abrasion resistance of concrete.
(3) Correct: rounded, nearly spherical grains give better workability and fewer voids than flat or long ones.
(4) Correct: organic impurities hinder the setting and strength development of cement.
Vocabulary:
• 骨材 (こつざい): Aggregate
• 粗粒率 (そりゅうりつ): Fineness modulus
• 粒度 (りゅうど): Grading
• 粒形 (りゅうけい): Particle shape
• 有機不純物 (ゆうきふじゅんぶつ): Organic impurities'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 5 and q.correct_answer = 1;

-- No.6
update public.questions q set
  question_en = 'Which of the following statements about the mix design of concrete is NOT appropriate?',
  options_en = '["The guideline minimum slump at placing is set larger as the minimum clear spacing of the steel becomes smaller.", "The guideline minimum slump at placing is set smaller as the working height for compaction becomes larger.", "The unit water content is set as low as possible within the range in which the work can be done.", "The sand-aggregate ratio is set so that the unit water content is as low as possible within the range in which the work can be done."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: the larger the working height for compaction (締固め作業高さ), the harder the compaction, so the minimum slump must be set LARGER, not smaller.
(1) Correct: the smaller the clear spacing of the bars (鋼材の最小あき), the harder it is for concrete to pass through, so a larger slump is needed.
(3) Correct: the lower the unit water content (単位水量), the less the concrete shrinks and the more durable it is, so it is kept as low as workable.
(4) Correct: the sand-aggregate ratio (細骨材率) is chosen to give the lowest unit water content within the workable range.
Vocabulary:
• 配合設計 (はいごうせっけい): Mix design
• 最小スランプ (さいしょうスランプ): Minimum slump
• 単位水量 (たんいすいりょう): Unit water content (kg/m³)
• 細骨材率 (さいこつざいりつ): Sand-aggregate ratio (s/a)
• 目安 (めやす): Guideline, rough standard'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 6 and q.correct_answer = 1;

-- No.7
update public.questions q set
  question_en = 'Which of the following statements about fresh concrete is NOT appropriate?',
  options_en = '["Consistency is the resistance to deformation or flow.", "Laitance is a substance that rises to the concrete surface with water and settles there.", "Segregation resistance is the resistance to separation of the materials in concrete.", "Bleeding is the ease of the series of operations from transport to finishing."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: "the ease of the series of operations from transport to finishing" defines workability (ワーカビリティー). Bleeding (ブリーディング) is the separation of mixing water that rises to the surface as the solid materials settle.
(1) Correct: コンシステンシー is the resistance to deformation or flow, usually expressed by the slump.
(2) Correct: レイタンス is a layer of fine matter that rises with the bleeding water and settles on the surface; it must be removed before the next layer is placed.
(3) Correct: 材料分離抵抗性 is as described.
Vocabulary:
• 流動 (りゅうどう): Flow
• 抵抗性 (ていこうせい): Resistance
• 沈殿 (ちんでん): Settling, sedimentation
• 材料分離 (ざいりょうぶんり): Segregation
• 運搬 (うんぱん): Hauling'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 7 and q.correct_answer = 3;

-- No.8
update public.questions q set
  question_en = 'Which of the following statements about formwork is NOT appropriate?',
  options_en = '["In principle, a release agent is applied to the inner surface of the formwork.", "The lateral pressure of concrete varies with the concrete conditions and construction conditions.", "In principle, formwork is removed starting from the places where it is easy to remove.", "Corners of concrete are made so that they can be chamfered even if not specified."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: in principle, the parts that carry LITTLE load are removed first (vertical forms of walls and columns, sides of beams), and the parts that carry large loads (bottoms of beams and slabs) later, not in order of "ease of removal".
(1) Correct: a release agent (剥離剤) makes removal easy and protects the concrete surface.
(2) Correct: the lateral pressure (側圧) depends on the placing rate and height, temperature, slump, compaction method, etc.
(4) Correct: concrete corners chip easily, so the forms are made to give chamfers (面取り) even if not specified.
Vocabulary:
• 型枠 (かたわく): Formwork
• 剥離剤 (はくりざい): Release agent
• 側圧 (そくあつ): Lateral pressure
• 取り外し (とりはずし): Removal, dismantling
• 面取り (めんとり): Chamfering'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 8 and q.correct_answer = 2;

-- No.9
update public.questions q set
  question_en = 'Which of the following statements about the construction of precast piles is appropriate?',
  options_en = '["In the driving method, a vibratory hammer is used as the pile hammer.", "In the inner excavation pile method, a hole is made in the ground in advance and the precast pile is inserted.", "In the preboring method, the pile is sunk while the inside of the precast pile is excavated with an earth auger.", "In the press-in method, the pile is pressed into the ground with oil jacks, etc."]'::jsonb,
  explanation_en = '(4) is the appropriate statement.
(4) Correct: the press-in method (圧入による方法) uses oil jacks (オイルジャッキ), etc. to press the pile in with static force, with little noise and vibration.
(1) Wrong: the driving method (打撃) uses diesel hammers, hydraulic hammers, etc.; a vibratory hammer (バイブロハンマ) is used in the vibration method (振動による方法).
(2) Wrong: this describes the preboring method (プレボーリング工法).
(3) Wrong: this describes the inner excavation pile method (中掘り杭工法).
Vocabulary:
• 既製杭 (きせいぐい): Precast pile
• 打撃 (だげき): Driving, impact
• 中掘り杭工法 (なかぼりぐいこうほう): Inner excavation (nakabori) pile method
• 圧入 (あつにゅう): Pressing in
• 貫入 (かんにゅう): Penetration, sinking'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 9 and q.correct_answer = 3;

-- No.10
update public.questions q set
  question_en = 'Which of the following statements about the construction of cast-in-place concrete piles is appropriate?',
  options_en = '["In the all-casing method, casing tubes are inserted into the ground and the soil inside them is excavated.", "In the earth drill method, the excavated hole is filled with water, which is sucked up to the surface together with the excavated soil.", "In the reverse circulation method, the bearing ground can be checked directly and obstacles at the bottom of the hole are easy to remove.", "In the shinso (deep foundation shaft) method, bentonite slurry is injected to prevent collapse of the hole wall below the casing."]'::jsonb,
  explanation_en = '(1) is the appropriate statement.
(1) Correct: the オールケーシング工法 presses casing tubes over the full length of the hole with an oscillating or rotating machine and excavates inside with a hammer grab (ハンマグラブ).
(2) Wrong: "filling with water and sucking up the soil with the water" is the リバースサーキュレーション工法. The アースドリル工法 holds the wall with bentonite slurry and excavates with a rotating bucket.
(3) Wrong: "direct checking of the bearing ground and easy removal of obstacles" is a feature of the 深礎工法, in which people dig inside the shaft.
(4) Wrong: "injecting bentonite slurry to protect the wall below the casing" is the アースドリル工法. The shinso method holds the wall with corrugated steel plates and steel rings (ライナープレート).
Vocabulary:
• 場所打ち杭 (ばしょうちぐい): Cast-in-place pile
• 掘削孔 (くっさくこう): Drilled hole
• 支持地盤 (しじじばん): Bearing stratum
• 孔壁 (こうへき): Borehole wall
• 深礎工法 (しんそこうほう): Shinso (deep foundation shaft) method'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 10 and q.correct_answer = 0;

-- No.11
update public.questions q set
  question_en = 'Which of the following statements about earth retaining works is NOT appropriate?',
  options_en = '["The self-supporting earth retaining method needs no supports.", "The anchor type earth retaining method uses tension members.", "Boiling is a phenomenon in which the excavation bottom swells up when soft clay ground is excavated.", "Piping is a phenomenon in which boiling occurs in the shape of a pipe through weak parts of sandy soil."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: the bottom swelling up in soft clay is heaving (ヒービング). Boiling (ボイリング) occurs in SAND with a high groundwater level: the head difference makes groundwater push the sand up at the excavation bottom.
(1) Correct: a self-supporting wall (自立式) relies only on the resistance of its embedded part, without struts or wales.
(2) Correct: the anchor type (アンカー式) holds the wall with ground anchors (tension members).
(4) Correct: パイピング is boiling that develops in a pipe shape through weak parts of sandy soil.
Vocabulary:
• 土留め (どどめ): Earth retaining
• 支保工 (しほこう): Shoring, support
• 引張材 (ひっぱりざい): Tension member
• 掘削底面 (くっさくていめん): Excavation bottom
• 砂質土 (さしつど): Sandy soil'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 11 and q.correct_answer = 2;

-- No.12
update public.questions q set
  question_en = 'Which of the following statements about steel is NOT appropriate?',
  options_en = '["Steel deteriorates through corrosion caused by weather and chemical action.", "Sudden failure may occur in steel under severe fatigue.", "Cast iron and forged steel are used for bridge bearings, expansion joints, etc.", "Hard steel wire rods are used as iron wire for assembling reinforcing bars, for gabions, etc."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
Note: according to the official answers (正答肢), both (3) and (4) are accepted for this question; either choice is scored as correct.
(3) Wrong: bridge bearings (支承) and expansion joints (伸縮継手) use CAST STEEL (鋳鋼) and forged steel (鍛鋼), which are strong and tough. The question says "鋳鉄" (cast iron), a brittle material weak in tension and impact, so the statement is inaccurate and (3) is also accepted.
(4) Wrong: wire for tying bars and for gabions (蛇かご) is made of MILD steel wire rods (軟鋼線材), which bend and tie easily. Hard steel wire rods (硬鋼線材) are used for prestressing strands, suspension cables, springs, etc. This is the error the question aimed at.
(1) Correct: rain, humidity, salt, chemicals, etc. corrode steel (腐食) and reduce its section and strength.
(2) Correct: repeated loads cause fatigue cracks (疲労亀裂) that grow gradually and can lead to sudden failure.
Vocabulary:
• 鋳鉄 (ちゅうてつ): Cast iron
• 鋳鋼 (ちゅうこう): Cast steel
• 鍛鋼 (たんこう): Forged steel
• 支承 (ししょう): Bearing (bridge support)
• 軟鋼線材 (なんこうせんざい): Mild steel wire'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 12 and q.correct_answer = 2;

-- No.13
update public.questions q set
  question_en = 'Which erection method for steel road bridges brings a crane vessel to the erection site and lifts the bridge into its specified position?',
  options_en = '["One-lift erection method using a floating crane", "Bent erection method using a truck crane", "Direct suspension method using a cable crane", "Cantilever erection method using a traveler crane"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Correct: a フローティングクレーン is a crane vessel; it moves into position on a river or the sea, lifts a large preassembled girder block and sets it on the bearings in one operation (一括架設). It is used where the water is deep enough for the vessel.
(2) Wrong: a truck crane stands on the ground and sets girder segments on temporary supports (ベント); it is used where there is no water and the crane can get in.
(3) Wrong: a cable crane has cables stretched across a valley and hangs the girder segments directly from cables; it is used over deep valleys and deep rivers.
(4) Wrong: a traveler crane moves along the erected part and adds segments ahead by cantilevering (片持ち式); no vessel is used.
Vocabulary:
• 架設工法 (かせつこうほう): Erection method
• 起重機船 (きじゅうきせん): Floating crane
• 一括架設 (いっかつかせつ): Lump (one-piece) erection
• 直吊り (じかづり): Direct hanging
• 片持ち式 (かたもちしき): Cantilever type'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 13 and q.correct_answer = 0;

-- No.14
update public.questions q set
  question_en = 'Which combination of "Deterioration mechanism" and "Deterioration factor" of concrete is NOT appropriate?
[Deterioration mechanism] [Deterioration factor]',
  options_en = '["Alkali-silica reaction … Reactive aggregate", "Fatigue … Repeated loads", "Salt damage … Freeze-thaw action", "Chemical attack … Sulfuric acid"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Wrong: salt damage (塩害) is caused by chloride ions (塩化物イオン) from seawater, deicing salt, etc., which corrode the reinforcing steel. Freeze-thaw action (凍結融解作用) is the cause of FROST damage (凍害).
(1) Correct: the alkali-silica reaction (ASR) occurs between alkali in the concrete and reactive aggregate (反応性骨材), causing expansion and cracks.
(2) Correct: fatigue (疲労) is caused by repeated loads (繰返し荷重), e.g. traffic on bridge decks.
(4) Correct: chemical attack (化学的侵食) is caused by sulfuric acid (硫酸), sulfates, etc., e.g. in sewers.
Also remember: carbonation (中性化) is caused by CO₂.
Vocabulary:
• 劣化機構 (れっかきこう): Deterioration mechanism
• 反応性骨材 (はんのうせいこつざい): Reactive aggregate
• 塩害 (えんがい): Salt damage
• 凍結融解作用 (とうけつゆうかいさよう): Freeze-thaw action
• 化学的侵食 (かがくてきしんしょく): Chemical attack'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 14 and q.correct_answer = 2;

-- No.15
update public.questions q set
  question_en = 'Which of the following statements about rivers is NOT appropriate?',
  options_en = '["The side of a river with flowing water is called the land side (teinaichi), and the side protected by the levee is called the river side (teigaichi).", "The highest flat part of a river levee cross section is called the crown.", "In a river, looking downstream from upstream, the right side is called the right bank and the left side the left bank.", "As for levee slopes, the side with the river water is called the front slope, and the opposite side is called the back slope."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: it is reversed. The side with flowing water (river channel) is the 堤外地; the side protected by the levee (houses, fields) is the 堤内地.
(2) Correct: the 天端 is the flat top of the levee.
(3) Correct: right and left banks are defined looking downstream.
(4) Correct: the 表法面 is the slope on the river side (堤外地), and the 裏法面 is the slope on the protected side (堤内地).
Vocabulary:
• 堤内地 (ていないち): Protected inland side of a levee
• 堤外地 (ていがいち): River side of a levee
• 天端 (てんば): Crown (top)
• 右岸 (うがん): Right bank
• 表法面 (おもてのりめん): River-side slope face'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 15 and q.correct_answer = 0;

-- No.16
update public.questions q set
  question_en = 'Which of the following statements about river revetments is NOT appropriate?',
  options_en = '["Low-water revetments maintain the low-water channel and prevent scouring of the high-water bed, etc.", "Slope covering works cover and protect the slopes of levees and river banks.", "Crown protection works of a low-water revetment protect the revetment from being destroyed from its front side by the flow.", "Transverse belt works are provided at regular intervals in the flow direction so that destruction of the revetment does not spread to other parts."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: 天端保護工 are placed at the top of a low-water revetment, on the high-water bed side, to protect it from being destroyed by floodwater from BEHIND (裏側), not from the front (表側).
(1) Correct: a 低水護岸 stabilizes the low-water channel and prevents erosion of the high-water bed.
(2) Correct: 法覆工 are the main part of a revetment, covering the levee or bank slope (concrete, stone, blocks, etc.).
(4) Correct: 横帯工 divide the revetment into sections along the flow so that damage does not spread; 縦帯工 are placed lengthwise at the top of the revetment.
Vocabulary:
• 護岸 (ごがん): Revetment, bank protection
• 低水護岸 (ていすいごがん): Low-water revetment
• 高水敷 (こうすいじき): High-water channel (flood plain)
• 法覆工 (のりおおいこう): Slope covering works
• 天端保護工 (てんばほごこう): Crown protection works'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 16 and q.correct_answer = 2;

-- No.17
update public.questions q set
  question_en = 'Which of the following statements about sabo dams is appropriate?',
  options_en = '["The spillway is provided to divert the flow during construction and to reduce the water pressure on the main dam after sediment has accumulated.", "Front apron protection works are provided on the upstream side of the main dam to prevent scouring of the main dam.", "The wings are made level towards both banks to prevent destruction of the wings, etc. even if floods overflow them.", "For safety, it is desirable to build a sabo dam on strong bedrock."]'::jsonb,
  explanation_en = '(4) is the appropriate statement.
(4) Correct: a sabo dam bears the pressure of accumulated sediment and the impact of debris flows, so it is best built on strong bedrock.
(1) Wrong: diverting the flow during construction and reducing water pressure after sedimentation are functions of the drainage holes (水抜き). The spillway (水通し) is the notch at the top of the dam that lets floods flow over.
(2) Wrong: 前庭保護工 (sub-dam, water cushion, apron, etc.) are built on the DOWNSTREAM side of the main dam to prevent the falling water from scouring its foot.
(3) Wrong: the wings must SLOPE UP towards both banks so that floods gather at the spillway and do not flow over the sides, eroding the banks and destroying the wings.
Vocabulary:
• 砂防えん堤 (さぼうえんてい): Sabo dam
• 水通し (みずとおし): Spillway (overflow section)
• 水抜き (みずぬき): Drainage hole
• 前庭保護工 (ぜんていほごこう): Front apron protection works
• 袖 (そで): Dam wing'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 17 and q.correct_answer = 3;

-- No.18
update public.questions q set
  question_en = 'Which of the following statements about landslide prevention works is NOT appropriate?',
  options_en = '["Drainage tunnel works in principle build a tunnel in stable ground, drill from it towards the aquifer and drain water through the tunnel; they are classified as control works.", "Soil removal works remove the unstable soil mass at the head of the landslide to reduce the sliding force; they are classified as restraint works.", "Channel works collect surface water in channels and quickly remove it from the landslide area; they are classified as control works.", "Shaft works dig down with a well casing as earth retaining and fill it with reinforced concrete to make a shaft (pile); they are classified as restraint works."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: 排土工 change the terrain (unloading the head) to reduce the sliding force, so they are CONTROL works (抑制工), not restraint works (抑止工).
Classification: 抑制工 change natural conditions (groundwater, terrain) to reduce or stop the movement: surface drainage, groundwater drainage, soil removal, counterweight fill (押え盛土), etc. 抑止工 resist the sliding force directly with structures: piles (杭工), shafts (シャフト工), anchors (アンカー工).
(1) Correct: a drainage tunnel removes groundwater → 抑制工.
(3) Correct: channels remove surface water → 抑制工.
(4) Correct: a reinforced concrete shaft resists the sliding force directly → 抑止工.
Vocabulary:
• 地すべり (じすべり): Landslide
• 抑制工 (よくせいこう): Control works
• 抑止工 (よくしこう): Restraint works
• 排土工 (はいどこう): Soil removal works
• 帯水層 (たいすいそう): Aquifer'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 18 and q.correct_answer = 1;

-- No.19
update public.questions q set
  question_en = 'Which of the following statements about subgrade construction for asphalt road pavement is NOT appropriate?',
  options_en = '["The subgrade supports traffic loads together with the pavement, and its standard thickness is 1 m.", "In a cut subgrade, tree roots, boulders, etc. in the soil are removed to a depth of about 30 cm from the surface.", "For a fill subgrade, the maximum grain size of the material is desirably 100 mm or less for uniformity.", "For a fill subgrade, the guideline spreading thickness of one layer is 40 cm or less in finished thickness."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: each layer of a fill subgrade (盛土路床) is spread about 25 cm or less, giving a finished thickness (仕上り厚) of about 20 cm or less after compaction, not 40 cm. (For the ordinary embankment body, it is 30 cm or less after compaction.)
(1) Correct: the 路床 is the soil layer about 1 m thick directly under the pavement; it supports traffic loads together with the pavement.
(2) Correct: in a cut, roots and boulders within about 30 cm of the surface are removed to avoid uneven settlement.
(3) Correct: a maximum grain size of about 100 mm or less makes the subgrade uniform and easy to compact.
Vocabulary:
• 路床 (ろしょう): Subgrade (about 1 m of soil directly below the pavement)
• 切土 (きりど): Cut (excavated slope)
• 盛土 (もりど): Embankment, fill
• 最大粒径 (さいだいりゅうけい): Maximum particle size
• 仕上り厚 (しあがりあつ): Finished thickness'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 19 and q.correct_answer = 3;

-- No.20
update public.questions q set
  question_en = 'Which of the following statements about the compaction of asphalt mixture for asphalt road pavement is appropriate?',
  options_en = '["Initial rolling is generally done with a 10–12 t tire roller for about 2 passes (1 round trip).", "Secondary rolling is generally done with an 8–20 t road roller, but a vibratory roller may also be used.", "A higher compaction temperature is better, but if it is too high, many hair cracks may appear.", "Compaction is done after spreading in the order of initial rolling, joint rolling, secondary rolling and finish rolling."]'::jsonb,
  explanation_en = '(3) is the appropriate statement.
(3) Correct: a high temperature makes the mixture easy to compact, but if it is too high, the soft mixture is pushed around under the roller and many small cracks (ヘアクラック) form.
(1) Wrong: initial rolling usually uses a 10–12 t ROAD roller (ロードローラ) for about 2 passes (1 round trip). Tire rollers are used in secondary rolling.
(2) Wrong: secondary rolling usually uses an 8–20 t TIRE roller (タイヤローラ); a vibratory roller may also be used.
(4) Wrong: the correct order is joint rolling (継目転圧) → initial rolling (初転圧) → secondary rolling (二次転圧) → finish rolling (仕上げ転圧).
Vocabulary:
• 締固め (しめかため): Compaction
• 初転圧 (しょてんあつ): Initial rolling
• 二次転圧 (にじてんあつ): Secondary rolling
• 継目転圧 (つぎめてんあつ): Joint rolling
• 敷均し (しきならし): Spreading'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 20 and q.correct_answer = 2;

-- No.21
update public.questions q set
  question_en = 'Which of the following statements about repair methods for asphalt road pavement is NOT appropriate?',
  options_en = '["The overlay method provides a thin seal coat layer on the existing pavement using a material other than hot asphalt mixture.", "The replacement method removes part or all of the defective pavement and lays new pavement.", "The cutting method planes off unevenness of the road surface to eliminate irregularities and level differences.", "The patching method fills local cracks, depressions, level differences, etc. with paving material as a temporary repair."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: the オーバーレイ工法 lays an additional layer of HOT asphalt mixture (加熱アスファルト混合物) about 3 cm thick or more on the existing pavement. A thin seal coat (封かん層) of other material is the surface treatment method (表面処理工法).
(2) Correct: the 打換え工法 is used for severe damage; the pavement is removed and rebuilt.
(3) Correct: the 切削工法 uses a milling machine to remove raised parts and level differences.
(4) Correct: パッチング is a temporary repair of local damage.
Vocabulary:
• 補修工法 (ほしゅうこうほう): Repair method
• 封かん層 (ふうかんそう): Seal layer
• 打換え (うちかえ): Reconstruction (full replacement)
• 切削 (せっさく): Milling, cutting
• 不陸 (ふりく): Surface irregularity'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 21 and q.correct_answer = 0;

-- No.22
update public.questions q set
  question_en = 'Which of the following statements about the construction of concrete road pavement is NOT appropriate?',
  options_en = '["The subbase of ordinary concrete pavement is built in separate upper and lower layers when it is 30 cm or more thick.", "On the subbase of ordinary concrete pavement, gravel about 2 cm thick is laid so that the concrete slab can expand and contract.", "Longitudinal joints of ordinary concrete slabs are provided at right angles to the traffic lane to cope with temperature changes of the slab.", "As longitudinal joints of ordinary concrete slabs, dummy joints are provided so that cracks do not widen and level differences do not form between slabs."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: longitudinal joints (縦目地) run PARALLEL to the traffic direction (usually at lane boundaries). Joints at right angles to the lane that cope with temperature movement are transverse joints (横目地: expansion joints 膨張目地, contraction joints 収縮目地).
(1) Correct: a subbase 30 cm or more thick is divided into upper and lower layers so that it is compacted evenly.
(2) C (as in the question): a thin layer of sand/gravel about 2 cm (or paper, asphalt emulsion, etc.) reduces friction between the slab and subbase so that the slab can move freely.
(4) Correct: longitudinal joints are usually dummy joints with tie bars (タイバー), which keep cracks from widening and slabs from becoming uneven.
Vocabulary:
• 路盤 (ろばん): Roadbed
• 縦目地 (たてめじ): Longitudinal joint
• 横目地 (よこめじ): Transverse joint
• ダミー目地 (ダミーめじ): Dummy joint
• 膨張・収縮 (ぼうちょう・しゅうしゅく): Expansion and contraction'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 22 and q.correct_answer = 2;

-- No.23
update public.questions q set
  question_en = 'Which of the following statements about the construction of concrete dams is NOT appropriate?',
  options_en = '["River diversion works are works needed before starting the main dam works, such as building construction roads and spoil areas.", "For foundation excavation, the bench cut method, which does little damage to the foundation rock and can cope with mass excavation, is common.", "Foundation treatment works use cement milk, etc. to strengthen and improve weak parts where the foundation rock of the dam is not uniform.", "The RCD method compacts concrete with a low unit water content and a very stiff mix with vibratory rollers."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: 転流工 temporarily divert the river (through a diversion tunnel or channel) so that the dam can be built on a dry river bed. Construction roads, spoil areas, etc. belong to preparatory / temporary works (準備工・仮設備工).
(2) Correct: the ベンチカット工法 excavates in steps and suits mass excavation; near the finished foundation surface, excavation is done carefully so as not to damage the rock.
(3) Correct: 基礎処理工 inject grout (グラウチング), e.g. consolidation grouting and curtain grouting, to strengthen and seal the foundation rock.
(4) Correct: RCD (Roller Compacted Dam-concrete) is very stiff concrete spread by bulldozer and compacted by vibratory roller.
Vocabulary:
• 転流工 (てんりゅうこう): River diversion works
• 基礎掘削 (きそくっさく): Foundation excavation
• 基礎岩盤 (きそがんばん): Foundation rock
• 基礎処理工 (きそしょりこう): Foundation treatment works
• 超硬練り (ちょうかたねり): Extremely dry (zero-slump) mix'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 23 and q.correct_answer = 0;

-- No.24
update public.questions q set
  question_en = 'Which of the following statements about excavation in the mountain tunneling method is NOT appropriate?',
  options_en = '["Mechanical excavation has relatively little noise and vibration compared with drill and blast excavation.", "Drill and blast excavation is mainly used in ground consisting of soft rock.", "The full-face method excavates the full tunnel cross section at once.", "The bench cut method generally divides the tunnel cross section into upper and lower parts for excavation."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: drill and blast excavation (発破掘削) is mainly used for HARD to medium-hard rock (硬岩〜中硬岩). Soft rock and soil (軟岩・土砂) are usually excavated by machine (機械掘削).
(1) Correct: mechanical excavation (roadheaders, excavators, etc.) causes less noise and vibration and disturbs the surrounding ground less.
(3) Correct: the 全断面工法 excavates the whole section at once and suits good, stable rock.
(4) Correct: the ベンチカット工法 divides the section into upper and lower benches (sometimes 3) and is common in less stable ground.
Vocabulary:
• 山岳工法 (さんがくこうほう): Mountain tunneling method
• 発破掘削 (はっぱくっさく): Drill-and-blast excavation
• 機械掘削 (きかいくっさく): Mechanical excavation
• 軟岩 (なんがん): Soft rock
• 地山 (じやま): Natural ground'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 24 and q.correct_answer = 1;

-- No.25
update public.questions q set
  question_en = 'Which of the following statements about the features of coastal levee types is NOT appropriate?',
  options_en = '["The upright type is suited to relatively good ground where land for the levee cannot easily be obtained.", "The sloping type is suited to relatively soft ground where soil for the levee body can easily be obtained.", "The gently sloping type is suited to cases where wide land for the levee is available or the levee is used for bathing beaches, etc.", "The composite type is suited to relatively deep water and relatively good ground."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: the composite type (混成型: a sloping rubble lower part with an upright wall on top) suits relatively deep water and relatively SOFT ground (比較的軟弱な地盤), because the rubble spreads the load on the ground.
(1) Correct: the 直立型 takes little land, but its load is concentrated, so it needs good ground.
(2) Correct: the 傾斜型 has a wide base that spreads the load, so it suits soft ground; it needs a lot of soil.
(3) Correct: the 緩傾斜型 has a very gentle slope, needs a lot of land and is convenient for beach users.
Vocabulary:
• 海岸堤防 (かいがんていぼう): Coastal levee
• 直立型 (ちょくりつがた): Upright type
• 傾斜型 (けいしゃがた): Sloping type
• 緩傾斜型 (かんけいしゃがた): Gently sloping type
• 混成型 (こんせいがた): Composite type'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 25 and q.correct_answer = 3;

-- No.26
update public.questions q set
  question_en = 'Which of the following statements about the construction of caisson-type composite breakwaters is NOT appropriate?',
  options_en = '["When the bottom of the caisson nears the installation surface, water filling is stopped temporarily, divers determine the exact position, and water is filled again to set it correctly.", "An installed caisson is filled inside as slowly as possible to increase its mass and stability.", "A caisson is generally towed to the installation site by tugboat with wires attached, choosing a time when the waves are calm.", "After filling, concrete that serves as the lid of the caisson is placed so that waves do not wash out the filling material."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: after installation, a caisson contains only water and is easily moved by waves, so it must be filled (with sand, stone, etc.) PROMPTLY (速やかに) to increase its weight and stability, not as slowly as possible.
(1) Correct: water is let in to sink the caisson; near the bottom, filling stops, the position is adjusted (with divers checking), and filling resumes.
(3) Correct: in calm waves, wires are attached and tugboats tow the floating caisson (えい航) to the site.
(4) Correct: the lid concrete (蓋コンクリート) is placed right after filling so that waves do not wash out the filling material.
Vocabulary:
• ケーソン: Caisson
• 混成堤 (こんせいてい): Composite breakwater
• 据付け (すえつけ): Installation
• 中詰め (なかづめ): Filling (inside a caisson)
• えい航 (えいこう): Towing'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 26 and q.correct_answer = 1;

-- No.27
update public.questions q set
  question_en = 'Which combination of railway "Track term" and "Explanation" is NOT appropriate?
[Track term] [Explanation]',
  options_en = '["Slack … The amount by which the gauge is narrowed on a curve so that trains pass smoothly", "Cant … Raising the outer rail on a curve to prevent trains from overturning", "Gauge … The shortest distance between the heads of the two rails", "Slab track … Track that uses precast concrete slabs"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Wrong: スラック is the amount by which the gauge is WIDENED (拡大) on a curve (the inner rail is moved inward) so that vehicles with fixed axles run through smoothly, not narrowed (縮小).
(2) Correct: カント is the height difference between the outer and inner rails on a curve, which balances the centrifugal force and prevents overturning.
(3) Correct: 軌間 is the shortest distance between the inner faces of the two rail heads (e.g. 1,067 mm on conventional lines in Japan).
(4) Correct: スラブ軌道 sets rails on precast concrete slabs (on cement asphalt mortar) instead of ballast.
Vocabulary:
• 軌道 (きどう): Track
• 軌間 (きかん): Track gauge
• 曲線部 (きょくせんぶ): Curved section
• 拡大 (かくだい): Widening, enlargement
• 縮小 (しゅくしょう): Reduction'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 27 and q.correct_answer = 0;

-- No.28
update public.questions q set
  question_en = 'Which of the following statements about work on or close to operating railway lines (conventional lines) is NOT appropriate?',
  options_en = '["Work with heavy machines is done carefully so as not to infringe the construction gauge from the approach of a train until it has passed completely.", "When the work site is in a signal section, short circuits caused by metal such as crowbars, spanners and steel tapes are prevented.", "To ensure safety on operating lines, the necessary protective measures are provided and inspected regularly.", "Heavy machine operators must attach a copy of their certificate of completion of a course on safe operation of heavy machines and obtain the approval of the supervisor, etc."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: from the approach of a train until it has passed completely, work with heavy machines must in principle be STOPPED; it must not continue "carefully so as not to infringe the construction gauge".
(2) Correct: in a signal section, metal between the two rails can short-circuit the track circuit (軌道回路) and cause wrong signals.
(3) Correct: protective measures such as fences are provided and inspected regularly.
(4) Correct: operators must submit a copy of the certificate and be approved by the supervisor, etc. (監督員等).
Vocabulary:
• 営業線 (えいぎょうせん): Operating line
• 建築限界 (けんちくげんかい): Construction (structure) gauge
• 短絡 (たんらく): Short circuit
• 防護策 (ぼうごさく): Protective measures
• 承認 (しょうにん): Approval'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 28 and q.correct_answer = 0;

-- No.29
update public.questions q set
  question_en = 'Which of the following statements about the shield tunneling method is NOT appropriate?',
  options_en = '["The slurry shield method circulates slurry and keeps the face stable with it.", "The slurry shield method injects additives into the excavated soil, stirs it forcibly and carries it to the surface by hydraulic transport.", "The earth pressure balance shield method fills the cutter chamber with excavated soil and keeps it in balance with the earth pressure at the face.", "The earth pressure balance shield method removes excavated soil with a screw conveyor."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: injecting additives (添加材) into the excavated soil and stirring it forcibly into plastic mud is a feature of the EARTH PRESSURE BALANCE type (泥土圧式). The slurry type mixes the excavated soil with slurry in the chamber and pumps it through pipes (流体輸送) to the surface, where the soil is separated in a treatment plant.
(1) Correct: pressurized slurry stabilizes the face and forms a mud film on it.
(3) Correct: the pressure of the soil filling the chamber balances the earth and water pressure at the face.
(4) Correct: a screw conveyor removes the soil, and the amount removed is adjusted to keep the pressure.
Vocabulary:
• 泥水式 (でいすいしき): Slurry type
• 土圧式 (どあつしき): Earth pressure balance type
• 切羽 (きりは): Tunnel face
• 添加材 (てんかざい): Additive
• 流体輸送 (りゅうたいゆそう): Fluid transport'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 29 and q.correct_answer = 1;

-- No.30
update public.questions q set
  question_en = 'Which of the following statements about the characteristics of water distribution pipes and joints is NOT appropriate?',
  options_en = '["Welding the joints of steel pipes takes time, and care is needed with welding in rain.", "Fusion joints of polyethylene pipes are difficult to make in rain and in ground with spring water.", "Mechanical joints of ductile iron pipes have difficulty adapting to earthquake movement.", "For bonded joints of rigid PVC pipes, attention must be paid to strength and watertightness."]'::jsonb,
  explanation_en = '(3) is the statement that is NOT appropriate.
(3) Wrong: mechanical joints (メカニカル継手) of ductile iron pipes (ダクタイル鋳鉄管) can extend and bend, so they adapt WELL to ground movement in earthquakes (earthquake-resistant types also have a pull-out prevention mechanism).
(1) Correct: welding steel pipes takes time, and rain affects weld quality, so shelter and care are needed.
(2) Correct: (electro)fusion of polyethylene pipes needs dry pipe surfaces, so it is difficult in rain or spring water.
(4) Correct: bonded joints of rigid PVC pipes need attention to strength and watertightness (correct work, drying time of the adhesive).
Vocabulary:
• 配水管 (はいすいかん): Distribution pipe
• 継手 (つぎて): Joint
• 融着 (ゆうちゃく): Fusion
• ダクタイル鋳鉄管 (ダクタイルちゅうてつかん): Ductile iron pipe
• 硬質塩化ビニル管 (こうしつえんかビニルかん): Rigid PVC pipe'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 30 and q.correct_answer = 2;

-- No.31
update public.questions q set
  question_en = 'Which combination of "Soil classification of the foundation ground" and "Type of foundation" below is appropriate for constructing rigid sewer pipes?
[Soil classification of the foundation ground]
・イ: Soft soil (silt and organic soil)
・ロ: Hard soil (hard clay, gravelly soil and gravelly sand)
・ハ: Extremely soft soil (very loose silt and organic soil)
[Type of foundation]',
  options_en = '["イ: Sand foundation　ロ: Concrete foundation　ハ: Reinforced concrete foundation", "イ: Concrete foundation　ロ: Sand foundation　ハ: Reinforced concrete foundation", "イ: Reinforced concrete foundation　ロ: Sand foundation　ハ: Concrete foundation", "イ: Sand foundation　ロ: Reinforced concrete foundation　ハ: Concrete foundation"]'::jsonb,
  explanation_en = 'Correct answer: (2).
Principle: the softer the ground, the stronger the foundation of rigid pipes (reinforced concrete pipes, vitrified clay pipes, etc.) must be, so that the pipes do not settle unevenly or break.
(ロ) Hard soil (硬質土) → a sand foundation (砂基礎) is enough: the sand only supports the pipe evenly.
(イ) Soft soil (軟弱土) → a concrete foundation (コンクリート基礎) spreads the load and limits settlement.
(ハ) Extremely soft soil (極軟弱土) → a reinforced concrete foundation (鉄筋コンクリート基礎), with piles if necessary.
(2) Correct: イ is concrete, ロ is sand and ハ is reinforced concrete.
(1), (3), (4) Wrong: the strength of the foundation does not match the softness of the ground.
Vocabulary:
• 剛性管渠 (ごうせいかんきょ): Rigid pipe
• 軟弱土 (なんじゃくど): Soft soil
• 硬質土 (こうしつど): Hard soil
• 砂基礎 (すなきそ): Sand bedding
• 鉄筋コンクリート基礎 (てっきんコンクリートきそ): Reinforced concrete foundation'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 31 and q.correct_answer = 1;

-- No.32
update public.questions q set
  question_en = 'Under the Labor Standards Act, which of the following statements about working hours and breaks is INCORRECT?',
  options_en = '["In principle, an employer must not have a worker work more than 40 hours a week, excluding breaks.", "When there is a temporary need due to a disaster or other unavoidable event, an employer may extend working hours with the permission of the administrative agency.", "When working hours exceed 8 hours, an employer must give a break of at least 45 minutes during working hours, in principle to all workers at the same time.", "Working hours are added together for the application of the provisions on working hours even when the workplaces are different."]'::jsonb,
  explanation_en = '(3) is the INCORRECT statement.
(3) Wrong: under Art. 34 of the Labor Standards Act, a break of at least 45 minutes is needed when working hours exceed 6 hours, and at least 1 HOUR (60 minutes) when they exceed 8 hours; breaks are in principle given to all workers at the same time. "Over 8 hours → 45 minutes" is wrong.
(1) Correct: Art. 32: no more than 40 hours a week and 8 hours a day, excluding breaks.
(2) Correct: Art. 33: in a disaster or unavoidable event, working hours may be extended with the permission of the administrative agency (in an emergency, by reporting afterwards).
(4) Correct: Art. 38: working hours at different workplaces are added together.
Vocabulary:
• 休憩時間 (きゅうけいじかん): Break time
• 使用者 (しようしゃ): Employer
• 行政官庁 (ぎょうせいかんちょう): Administrative agency
• 一斉 (いっせい): All at once, simultaneously
• 通算 (つうさん): Totaling'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 32 and q.correct_answer = 2;

-- No.33
update public.questions q set
  question_en = 'Under the Labor Standards Act, which of the following statements about the employment of persons under 18 years of age is INCORRECT?',
  options_en = '["An employer must not assign them to work handling poisonous or powerful drugs or explosive materials.", "An employer must keep at the workplace a guardian''s certificate proving their age.", "An employer must not have them operate a power-driven crane.", "An employer must not have them work underground in a mine or pit."]'::jsonb,
  explanation_en = '(2) is the INCORRECT statement.
(2) Wrong: under Art. 57, for a person under 18, the employer must keep at the workplace a FAMILY REGISTER certificate (戸籍証明書) proving their age, not a certificate from a guardian (後見人).
(1) Correct: Art. 62 and Art. 8 of the Ordinance on Labor Standards for Minors (年少者労働基準規則) prohibit work handling poisons, powerful drugs and explosive materials.
(3) Correct: operating a power-driven crane is prohibited dangerous work (Art. 8 of the same ordinance).
(4) Correct: Art. 63: underground work is prohibited for persons under 18.
Vocabulary:
• 満18才 (まんじゅうはっさい): 18 full years of age
• 就労 (しゅうろう): Working, being employed
• 後見人 (こうけんにん): Guardian
• 毒劇薬 (どくげきやく): Poisonous and powerful drugs
• 坑内 (こうない): Inside a pit or tunnel (underground)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 33 and q.correct_answer = 1;

-- No.34
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which of the following does NOT require the appointment of an operations chief?',
  options_en = '["Installing or removing struts or wales of earth retaining supports", "Demolition or destruction of a concrete structure 5 m or more in height", "Driving precast concrete piles", "Excavation of natural ground with an excavation face 2 m or more in height"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Not required: driving precast concrete piles is not on the list of work requiring an operations chief (Art. 14 of the Act, Art. 6 of the Enforcement Order). The pile driver operator only needs the qualification or training for operating the machine.
(1) Required: an operations chief for earth retaining supports (土止め支保工作業主任者).
(2) Required: for a concrete structure 5 m or more high, an operations chief for demolition, etc. of concrete structures (コンクリート造の工作物の解体等作業主任者).
(4) Required: for an excavation face 2 m or more high, an operations chief for excavation of natural ground (地山の掘削作業主任者).
Vocabulary:
• 作業主任者 (さぎょうしゅにんしゃ): Operations chief
• 選任 (せんにん): Appointment
• 土止め支保工 (どどめしほこう): Earth retaining support
• 既製コンクリート杭 (きせいコンクリートぐい): Precast concrete pile
• 地山 (じやま): Natural ground'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 34 and q.correct_answer = 2;

-- No.35
update public.questions q set
  question_en = 'Under the Construction Business Act, which of the following statements about the duties of the chief engineer and supervising engineer is CORRECT?',
  options_en = '["They must prepare the subcontract documents for the construction work.", "They must pay the subcontract price for the construction work.", "They must procure the materials and equipment for the construction work.", "They must carry out quality control of the construction work."]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Correct: under Art. 26-4 of the Construction Business Act, the 主任技術者 and 監理技術者 must faithfully prepare the construction plan, carry out schedule control, quality control and other technical management, and give technical guidance and supervision to those engaged in the construction.
(1) Wrong: preparing subcontract documents is a contracting task of the company, not a technical duty of the 主任技術者・監理技術者.
(2) Wrong: paying the subcontract price is an obligation of the company (prime contractor), not their duty.
(3) Wrong: procuring materials and equipment is a purchasing task, not part of their technical management duties.
Vocabulary:
• 主任技術者 (しゅにんぎじゅつしゃ): Chief engineer
• 監理技術者 (かんりぎじゅつしゃ): Supervising engineer
• 下請契約書 (したうけけいやくしょ): Subcontract document
• 資機材 (しきざい): Materials and equipment
• 品質管理 (ひんしつかんり): Quality control'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 35 and q.correct_answer = 3;

-- No.36
update public.questions q set
  question_en = 'Under the Vehicle Restriction Order, which of the following statements about the maximum limits for vehicles is CORRECT? Exclude vehicles traveling on roads designated by the road administrator as causing no problem for preserving the road structure and preventing traffic danger.',
  options_en = '["The vehicle width is 2.5 m.", "The wheel load of the vehicle is 10 t.", "The vehicle height is 4.5 m.", "The vehicle length is 14 m."]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Correct: under Art. 3 of the Vehicle Restriction Order, the maximum width is 2.5 m.
(2) Wrong: the maximum wheel load (輪荷重) is 5 t; 10 t is the axle load (軸重).
(3) Wrong: the maximum height is 3.8 m (4.1 m on designated roads), not 4.5 m.
(4) Wrong: the maximum length is 12 m, not 14 m.
Also remember: total weight 20 t (up to 25 t on designated roads), minimum turning radius 12 m.
Vocabulary:
• 車両制限令 (しゃりょうせいげんれい): Vehicle Restriction Ordinance
• 最高限度 (さいこうげんど): Maximum limit
• 輪荷重 (りんかじゅう): Wheel load
• 道路管理者 (どうろかんりしゃ): Road administrator
• 通行 (つうこう): Passage, traffic'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 36 and q.correct_answer = 0;

-- No.37
update public.questions q set
  question_en = 'Under the River Act, which of the following does NOT require the permission of the river administrator in a river area?',
  options_en = '["Removing a toilet installed in the river area", "Reconstructing a power transmission line crossing above the river area", "Setting up a material yard for railway bridge works using land in the river area", "Removing sediment accumulated near a water intake to maintain the function of the intake facility"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) No permission needed: excavation and changes of land shape in a river area in principle require permission under Art. 27, but the Enforcement Order of the River Act exempts the removal of sediment near an intake or outlet to maintain the function of river administration facilities or permitted facilities.
(1) Permission needed: under Art. 26, building, reconstructing or REMOVING (除却) a structure in a river area all require permission.
(2) Permission needed: Art. 26 also applies to structures above and below the river area, such as transmission lines crossing it.
(3) Permission needed: using land in the river area as a material yard is land occupancy and requires permission under Art. 24.
Vocabulary:
• 河川区域 (かせんくいき): River area
• 河川管理者 (かせんかんりしゃ): River administrator
• 送電線 (そうでんせん): Power transmission line
• 資材置場 (しざいおきば): Material storage yard
• 堆積 (たいせき): Accumulation'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 37 and q.correct_answer = 3;

-- No.38
update public.questions q set
  question_en = 'Under the Building Standards Act, when a 2-story warehouse with a building area of 500 $\mathrm{m^2}$ is to be built on a site of 1000 $\mathrm{m^2}$, which is the correct building coverage ratio (%)?',
  options_en = '["50", "100", "150", "200"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Correct: building coverage ratio (建ぺい率) = building area / site area × 100 = 500 / 1000 × 100 = 50 (%). The number of stories does not affect the 建ぺい率.
(2) Wrong: 100% is the floor area ratio (容積率) = total floor area / site area; if both stories have 500 m², it is 1000 / 1000 × 100 = 100%, but the question asks for the 建ぺい率.
(3) Wrong: no reasonable calculation gives 150%.
(4) Wrong: 200% is the site area divided by the building area (reversed).
Vocabulary:
• 敷地面積 (しきちめんせき): Site area
• 建築面積 (けんちくめんせき): Building area
• 建ぺい率 (けんぺいりつ): Building coverage ratio
• 容積率 (ようせきりつ): Floor area ratio (FAR)
• 倉庫 (そうこ): Warehouse'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 38 and q.correct_answer = 0;

-- No.39
update public.questions q set
  question_en = 'Under the Explosives Control Act, which of the following statements about the handling of explosives is INCORRECT?',
  options_en = '["When explosives are kept at a primer preparation station (kakosho), a guard must in principle be posted at all times.", "When a building is provided as a primer preparation station, suitable ventilation must be provided, the floor must be covered with iron and steel, and measures must be taken so that work can be done safely.", "A suitable fence must be provided around a primer preparation station, and warning signs such as \"No open flames\" must be posted.", "A primer preparation station must be located in a place with little humidity that is safe with respect to passages, tunnels used as passages, power lines, the explosives handling station, other primer preparation stations, explosives magazines, places where fire is handled, buildings that people enter, etc."]'::jsonb,
  explanation_en = '(2) is the INCORRECT statement.
(2) Wrong: under the Enforcement Regulations of the Explosives Control Act (Art. 52-2), a building used as a 火工所 needs suitable ventilation, and iron or steel must NOT be exposed on the floor (鉄類を表さない), because an impact on steel can make sparks and cause an explosion. "Covering the floor with iron and steel" is the opposite.
(1) Correct: when explosives are kept at a 火工所, a guard must in principle be posted at all times.
(3) Correct: a suitable fence and warning signs such as "火気厳禁" are required around the 火工所.
(4) Correct: the 火工所 must be in a dry place, safe with respect to passages, power lines, magazines, places with fire, occupied buildings, etc.
Vocabulary:
• 火薬類 (かやくるい): Explosives
• 火工所 (かこうじょ): Explosives preparation station
• 見張人 (みはりにん): Watchman
• 換気 (かんき): Ventilation
• 警戒札 (けいかいふだ): Warning sign'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 39 and q.correct_answer = 1;

-- No.40
update public.questions q set
  question_en = 'Under the Noise Regulation Act, which of the following is NOT subject to regulation as specified construction work, whatever the standard, etc. of the construction machine? Exclude work that finishes on the day it starts.',
  options_en = '["Work using a rock drill", "Work using a press-in type pile driver/extractor", "Work using a backhoe", "Work using a bulldozer"]'::jsonb,
  explanation_en = 'Correct answer: (2).
(2) Not subject: under the Enforcement Order of the Noise Regulation Act (別表第2), work using pile drivers, pile extractors and pile driver/extractors is 特定建設作業, EXCEPT press-in types (圧入式), which make little noise.
(1) Subject: work using a rock drill (さく岩機).
(3) Subject: work using a backhoe (rated output of 80 kW or more, except low-noise types designated by the Minister of the Environment).
(4) Subject: work using a bulldozer (rated output of 40 kW or more, except designated low-noise types).
Vocabulary:
• 騒音規制法 (そうおんきせいほう): Noise Regulation Act
• 特定建設作業 (とくていけんせつさぎょう): Specified construction work
• さく岩機 (さくがんき): Rock drill
• 圧入式 (あつにゅうしき): Press-in type
• 杭打杭抜機 (くいうちくいぬきき): Pile driver/extractor'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 40 and q.correct_answer = 1;

-- No.41
update public.questions q set
  question_en = 'Under the Vibration Regulation Act, which of the following is the CORRECT measuring position for the regulatory standards of specified construction work?',
  options_en = '["The vibration source within the site of the specified construction work", "The center point of the site of the specified construction work", "The boundary line of the site of the specified construction work", "Inside the house nearest to the site of the specified construction work"]'::jsonb,
  explanation_en = 'Correct answer: (3).
(3) Correct: under the regulatory standards for specified construction work (Enforcement Regulations of the Vibration Regulation Act, 別表第1), vibration is measured at the boundary line of the work site and must not exceed 75 dB.
(1) Wrong: it is not measured at the vibration source.
(2) Wrong: it is not measured at the center of the site.
(4) Wrong: it is not measured inside the nearest house; the standard applies at the site boundary.
Remember: the Noise Regulation Act also uses the site boundary (85 dB).
Vocabulary:
• 振動規制法 (しんどうきせいほう): Vibration Regulation Act
• 規制基準 (きせいきじゅん): Regulatory standard
• 測定位置 (そくていいち): Measurement position
• 敷地 (しきち): Site
• 境界線 (きょうかいせん): Boundary line'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 41 and q.correct_answer = 2;

-- No.42
update public.questions q set
  question_en = 'Under the Act on Port Regulations, which of the following statements about passages and navigation of vessels in a specified port is INCORRECT?',
  options_en = '["A vessel other than a small vessel (kitei, etc.) must use the passage specified by Ordinance of the Ministry of Land, Infrastructure, Transport and Tourism to enter, leave or pass through a specified port.", "In principle, a vessel must not anchor or release a towed vessel in a passage.", "When a vessel meets another vessel in a passage, it must navigate on the left side.", "A vessel leaving a passage must keep out of the way of other vessels navigating in the passage."]'::jsonb,
  explanation_en = '(3) is the INCORRECT statement.
(3) Wrong: under Art. 13 of the Act on Port Regulations, when meeting an oncoming vessel in a passage, a vessel must keep to the RIGHT side, not the left.
(1) Correct: Art. 11: vessels other than 汽艇等 must use the specified passage when entering, leaving or passing through a specified port.
(2) Correct: Art. 12: in principle, anchoring or releasing a towed vessel in a passage is prohibited (except in cases such as a marine accident).
(4) Correct: Art. 13: a vessel entering or leaving a passage must keep out of the way of vessels navigating in it.
Vocabulary:
• 港則法 (こうそくほう): Act on Port Regulations
• 特定港 (とくていこう): Specified port
• 航路 (こうろ): Fairway, passage
• 投びょう (とうびょう): Anchoring
• えい航 (えいこう): Towing'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 42 and q.correct_answer = 2;

-- No.43
update public.questions q set
  question_en = 'In the closed traverse survey results in the table below, the closing error is 0.008 m. Which is the closing ratio? The closing ratio is rounded down to three significant figures, discarding the fourth and below.',
  options_en = '["1／24400", "1／24500", "1／24600", "1／24700"]'::jsonb,
  explanation_en = 'Correct answer: (3).
Closing ratio = closing error ÷ total length of the lines = 0.008 ÷ 197.377 = 1 ÷ (197.377 ÷ 0.008) = 1/24672.1…
As instructed, discard the 4th significant figure and below (切り捨て) and keep 3 figures: 24672 → 24600 → closing ratio = 1/24600.
(3) Correct: 1/24600.
(1) Wrong: 1/24400 does not match the calculation.
(2) Wrong: 1/24500 does not match the calculation.
(4) Wrong: 1/24700 is the result of rounding off (四捨五入), but the question says to discard (切り捨て).
Note: the total length of 197.377 m is in the total row (計) of the distance column (距離); the closing error $\sqrt{0.005^2 + 0.006^2} \approx 0.008$ m comes from the totals of the latitudes (緯距) and departures (経距).
Vocabulary:
• 閉合トラバース (へいごうトラバース): Closed traverse
• 閉合誤差 (へいごうごさ): Error of closure
• 閉合比 (へいごうひ): Ratio of closure
• 緯距・経距 (いきょ・けいきょ): Latitude and departure
• 切り捨て (きりすて): Rounding down'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 43 and q.correct_answer = 2;

-- No.44
update public.questions q set
  question_en = 'Which of the following is NOT part of the design documents presented by the client in public works?',
  options_en = '["Site explanation document", "Written answers to questions on the site explanation", "Design drawings", "Construction plan document"]'::jsonb,
  explanation_en = 'Correct answer: (4).
Under Art. 1 of the Standard Terms and Conditions of Contract for Public Works (公共工事標準請負契約約款), the 設計図書 are the drawings (図面), specifications (仕様書), site explanation document (現場説明書) and written answers to questions on the site explanation (現場説明に対する質問回答書).
(4) Not included: the 施工計画書 is prepared and submitted by the CONTRACTOR (受注者), not presented by the client.
(1) Included: the 現場説明書 is part of the design documents.
(2) Included: the 質問回答書 are also part of the design documents.
(3) Included: the design drawings (設計図面) are part of the design documents.
Vocabulary:
• 設計図書 (せっけいとしょ): Design documents
• 発注者 (はっちゅうしゃ): Client, ordering party
• 現場説明書 (げんばせつめいしょ): Site explanation document
• 質問回答書 (しつもんかいとうしょ): Written answers to questions
• 施工計画書 (せこうけいかくしょ): Construction plan document'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 44 and q.correct_answer = 3;

-- No.45
update public.questions q set
  question_en = 'The figure below shows the general structure of a bridge. Which combination of names for bridge lengths (イ) to (ニ) is appropriate?',
  options_en = '["イ: bridge length　ロ: girder length　ハ: clear span　ニ: span length", "イ: girder length　ロ: bridge length　ハ: span length　ニ: clear span", "イ: girder length　ロ: bridge length　ハ: clear span　ニ: span length", "イ: bridge length　ロ: girder length　ハ: span length　ニ: clear span"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(イ) 橋長 (bridge length): the total length of the bridge between the parapets of the two abutments (the longest line in the figure).
(ロ) 桁長 (girder length): the length of each girder from end to end; each span has one girder, so the figure has two (ロ) dimensions.
(ハ) 支間長 (span length): the distance between the centers of two bearings (支承), measured in the figure from the bearing on the abutment to the bearing on the pier.
(ニ) 径間長 (clear span): the clear distance between the front face of the abutment and the face of the pier (shorter than the 支間長).
(4) Correct: all four names match the figure.
(1) Wrong: 径間長 and 支間長 are swapped.
(2) Wrong: 橋長 and 桁長 are swapped.
(3) Wrong: both pairs are swapped.
Vocabulary:
• 橋長 (きょうちょう): Bridge length
• 桁長 (けたちょう): Girder length
• 支間長 (しかんちょう): Span length (between bearing centers)
• 径間長 (けいかんちょう): Clear span length
• 支承 (ししょう): Bearing (bridge support)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 45 and q.correct_answer = 3;

-- No.46
update public.questions q set
  question_en = 'Which of the following statements about the uses of construction machines is NOT appropriate?',
  options_en = '["A bulldozer is a machine fitted with a soil blade and is used for excavating, hauling (pushing) and loading soil, etc.", "A rammer applies vibration and impact and is used to compact road shoulders, narrow places, etc.", "A motor grader is suited to precise finishing of road surfaces and is used for repairing gravel roads, spreading soil, etc.", "A tire roller can adjust its contact pressure and increase or decrease its own weight and is used to compact subbase courses, etc."]'::jsonb,
  explanation_en = '(1) is the statement that is NOT appropriate.
(1) Wrong: a bulldozer excavates, hauls over short distances (pushes soil), spreads and roughly compacts soil, but it does NOT load soil onto trucks (積込み). Loading is done by a tractor shovel (トラクタショベル) or backhoe (バックホゥ).
(2) Correct: a ランマ (and タンパ) compacts by impact/vibration on road shoulders, around structures and in narrow places that large machines cannot enter.
(3) Correct: a モーターグレーダ has a long, finely adjustable blade for finishing road surfaces, repairing gravel roads, spreading soil and cutting side ditches.
(4) Correct: a タイヤローラ changes its weight with ballast (water, sand) and its contact pressure with the tire pressure; it compacts subbase courses and asphalt mixtures.
Vocabulary:
• 土工板 (どこうばん): Blade
• 押土 (おしど): Dozing (pushing soil)
• 積込み (つみこみ): Loading
• 敷均し (しきならし): Spreading
• 接地圧 (せっちあつ): Ground contact pressure'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 46 and q.correct_answer = 0;

-- No.47
update public.questions q set
  question_en = 'Which of the following statements about preparing a construction plan is NOT appropriate?',
  options_en = '["The environmental conservation plan mainly involves taking sufficient measures against pollution problems, traffic problems, effects on the neighborhood environment, etc.", "The procurement plan mainly involves making the labor plan, material plan and machinery plan.", "The quality control plan mainly involves planning to stay within the standard values based on the design documents so that the required quality is met.", "The temporary facility plan mainly involves the design and layout plan of temporary facilities and making the safety and health plan."]'::jsonb,
  explanation_en = '(4) is the statement that is NOT appropriate.
(4) Wrong: the 仮設備計画 covers the design and layout of temporary facilities (with checks of their structural safety). The safety and health plan (安全衛生計画) is a separate item of the construction plan (part of the management plan), not a main content of the 仮設備計画.
(1) Correct: the 環境保全計画 sets measures against noise, vibration, pollution, traffic congestion and effects on residents.
(2) Correct: the 調達計画 consists of the 労務計画 (labor), 資材計画 (materials) and 機械計画 (machines).
(3) Correct: the 品質管理計画 keeps quality within the standard values (規格値) of the design documents.
Vocabulary:
• 施工計画 (せこうけいかく): Construction plan
• 調達計画 (ちょうたつけいかく): Procurement plan
• 仮設備計画 (かりせつびけいかく): Temporary facility plan
• 安全衛生計画 (あんぜんえいせいけいかく): Safety and health plan
• 規格値 (きかくち): Specification value'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 47 and q.correct_answer = 3;

-- No.48
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, for which of the following is the employer NOT required to have workers wear hard hats?',
  options_en = '["Quarrying work with a risk of flying or falling objects", "Loading and unloading a truck with a maximum payload of 5 t", "Lifting and lowering loads with a jack-type lifting machine", "Erecting a concrete bridge with a span of 20 m"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(4) Not required: under the Ordinance on Industrial Safety and Health (安衛則, provisions on erecting concrete bridges), hard hats are required when the superstructure is 5 m or more high or the span is 30 m or more. A span of 20 m (with no height given) is outside this.
(1) Required: quarrying work with a risk of flying or falling objects (安衛則, provisions on 採石作業).
(2) Required: loading and unloading a truck with a maximum payload of 5 t or more (安衛則 Art. 151-74).
(3) Required: lifting and lowering with a jack-type lifting machine (安衛則, provisions on ジャッキ式つり上げ機械).
Vocabulary:
• 保護帽 (ほごぼう): Hard hat
• 採石作業 (さいせきさぎょう): Quarrying work
• 最大積載量 (さいだいせきさいりょう): Maximum loading capacity
• 荷の積み卸し (にのつみおろし): Loading and unloading of cargo
• 架設 (かせつ): Erection'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 48 and q.correct_answer = 3;

-- No.49
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which of the following statements about what an employer must do to prevent dangers in demolishing concrete structures 5 m or more in height is INCORRECT?',
  options_en = '["The employer decides the work method and the assignment of workers and directly supervises the work.", "When danger is expected in carrying out the work because of bad weather such as strong wind, heavy rain or heavy snow, the work must be stopped.", "When raising or lowering equipment, tools, etc., workers must be made to use lifting ropes, lifting bags, etc.", "When pulling down exterior walls, columns, etc., fixed signals must be decided and made known to the workers concerned."]'::jsonb,
  explanation_en = 'Correct answer: (1).
(1) Wrong: "deciding the work method and assignment of workers and directly supervising the work" is the duty of the OPERATIONS CHIEF for demolition, etc. of concrete structures (コンクリート造の工作物の解体等作業主任者) under 安衛則 Art. 517-18, not something the employer must do. The employer must appoint this operations chief (Art. 517-17).
(2) Correct: stopping work in bad weather is the employer''s duty (安衛則 Art. 517-15).
(3) Correct: lifting ropes and bags must be used to raise and lower tools (安衛則 Art. 517-15).
(4) Correct: signals for pulling down walls and columns must be set and made known to those concerned (安衛則 Art. 517-16).
Vocabulary:
• 解体作業 (かいたいさぎょう): Demolition work
• 工作物 (こうさくぶつ): Structure
• 作業主任者 (さぎょうしゅにんしゃ): Operations chief
• 悪天候 (あくてんこう): Bad weather
• 引倒し (ひきたおし): Pulling down'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 49 and q.correct_answer = 0;

-- No.50
update public.questions q set
  question_en = 'Which of the following statements about the PDCA cycle (Plan, Do, Check, Action) in quality control of construction works is NOT appropriate?',
  options_en = '["In the 1st stage (Plan), quality characteristics are selected and quality standards are decided.", "In the 2nd stage (Do), work is carried out based on daily work reports.", "In the 3rd stage (Check), analysis and examination are carried out with statistical methods.", "In the 4th stage (Action), the causes of abnormalities are investigated and measures are taken to remove them."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: in the Do stage, work is carried out based on the WORK STANDARDS (作業標準) made in the Plan stage, and workers are trained in them. A daily work report (作業日報) only records the results afterwards; it is not the basis for the work.
(1) Correct: Plan = select the quality characteristics (品質特性), decide the quality standards (品質規格) and make the work standards.
(3) Correct: Check = analyze and evaluate with statistical methods (histogram, control chart, etc.).
(4) Correct: Action = find the causes of abnormalities, remove them and prevent recurrence.
Vocabulary:
• 品質特性 (ひんしつとくせい): Quality characteristic
• 品質規格 (ひんしつきかく): Quality standard
• 作業標準 (さぎょうひょうじゅん): Work standard
• 作業日報 (さぎょうにっぽう): Daily work report
• 統計的手法 (とうけいてきしゅほう): Statistical method'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 50 and q.correct_answer = 1;

-- No.51
update public.questions q set
  question_en = 'Which of the following statements about the acceptance inspection and pass criteria for ready-mixed concrete (JIS A 5308) is NOT appropriate?',
  options_en = '["The result of one compressive strength test is 85% or more of the nominal strength specified by the purchaser.", "The tolerance for the air content of concrete with an air content of 4.5% is ±2.0%.", "The tolerance for the slump of concrete with a slump of 12 cm is ±2.5 cm.", "The chloride content is in principle 0.3 $\\mathrm{kg/m^3}$ or less as the amount of chloride ions."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: under JIS A 5308, the tolerance for the air content of ordinary concrete (4.5%) is ±1.5%, not ±2.0%.
(1) Correct: one strength test must be ≥ 85% of the nominal strength, and the average of 3 tests must be ≥ the nominal strength.
(3) Correct: slumps from 8 cm to 18 cm have a tolerance of ±2.5 cm (5–6.5 cm: ±1.5 cm; 2.5 cm: ±1 cm; 21 cm: ±1.5 cm).
(4) Correct: the chloride ion content is in principle ≤ 0.30 $\mathrm{kg/m^3}$ (up to 0.60 $\mathrm{kg/m^3}$ with the purchaser''s approval).
Vocabulary:
• レディーミクストコンクリート: Ready-mixed concrete
• 受入れ検査 (うけいれけんさ): Acceptance inspection
• 呼び強度 (よびきょうど): Nominal strength
• 許容差 (きょようさ): Tolerance
• 塩化物イオン量 (えんかぶつイオンりょう): Chloride ion content'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 51 and q.correct_answer = 1;

-- No.52
update public.questions q set
  question_en = 'Which of the following statements about noise and vibration in construction works is NOT appropriate?',
  options_en = '["For excavation and loading, low-noise construction machines are in principle used.", "When especially quiet paving work with an asphalt finisher is required, the tamper type is preferable to the vibrator type.", "Shaking soil off the blades, buckets, etc. of construction machines is avoided as far as possible.", "With crawler-type earthmoving machines, noise and vibration increase as the travel speed rises, so unnecessary high-speed travel is avoided."]'::jsonb,
  explanation_en = '(2) is the statement that is NOT appropriate.
(2) Wrong: the tamper type (タンパ式) compacts by impact and is noisier. When especially quiet work is required, the VIBRATOR type (バイブレータ式) is preferable; the statement is reversed.
(1) Correct: excavation and loading in principle use designated low-noise machines (低騒音型).
(3) Correct: shaking soil off blades and buckets causes noise and impacts, so it should be avoided.
(4) Correct: fast travel of crawler machines increases noise and vibration, so unnecessary high speed is avoided.
Vocabulary:
• 騒音 (そうおん): Noise
• 振動 (しんどう): Vibration
• 低騒音型建設機械 (ていそうおんがたけんせつきかい): Low-noise construction machine
• 履帯式 (りたいしき): Crawler type
• ふるい落とし (ふるいおとし): Shaking off (soil)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 52 and q.correct_answer = 1;

-- No.53
update public.questions q set
  question_en = 'Which of the following is a specified construction material under the Act on Recycling of Construction-Related Materials (Construction Recycling Act)?',
  options_en = '["Glass", "Waste plastic", "Asphalt concrete", "Soil and sand"]'::jsonb,
  explanation_en = 'Correct answer: (3).
Under the 建設リサイクル法 and Art. 1 of its Enforcement Order, there are 4 types of 特定建設資材: ① concrete, ② materials made of concrete and iron, ③ wood, ④ asphalt concrete (アスファルト・コンクリート).
(3) Correct: アスファルト・コンクリート is a specified construction material.
(1) Wrong: glass is not a 特定建設資材.
(2) Wrong: waste plastic is industrial waste, not a 特定建設資材.
(4) Wrong: soil and sand (土砂) are soil generated by construction (建設発生土), not waste and not a 特定建設資材.
Vocabulary:
• 建設リサイクル法 (けんせつリサイクルほう): Construction Recycling Act
• 特定建設資材 (とくていけんせつしざい): Specified construction materials
• 再資源化 (さいしげんか): Recycling
• 廃プラスチック (はいプラスチック): Waste plastic
• 土砂 (どしゃ): Soil and sand'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 53 and q.correct_answer = 2;

-- No.54
update public.questions q set
  question_en = 'Which combination of words appropriately fills blanks [イ] to [ニ] in the following text about the travel of construction machines?
・The cone index needed for the travel of construction machines is larger for [ロ] than for [イ], and smaller for [ハ] than for [イ].
・In [ニ], kneading by the travel of construction machines lowers the soil strength, and travel may become impossible.',
  options_en = '["イ: ordinary bulldozer　ロ: dump truck　ハ: swamp bulldozer　ニ: cohesive soil", "イ: dump truck　ロ: ordinary bulldozer　ハ: swamp bulldozer　ニ: sandy soil", "イ: dump truck　ロ: swamp bulldozer　ハ: ordinary bulldozer　ニ: cohesive soil", "イ: swamp bulldozer　ロ: dump truck　ハ: ordinary bulldozer　ニ: sandy soil"]'::jsonb,
  explanation_en = 'Correct answer: (1).
Cone index needed for travel (qc, kN/m²): swamp bulldozer (湿地ブルドーザ) ≈ 300 < ordinary bulldozer (普通ブルドーザ) ≈ 500–700 < dump truck (ダンプトラック) ≈ 1,200 or more.
(イ) 普通ブルドーザ: the reference in the middle.
(ロ) ダンプトラック: needs a larger cone index than an ordinary bulldozer.
(ハ) 湿地ブルドーザ: its wide tracks give a low contact pressure, so it needs a smaller cone index.
(ニ) 粘性土: cohesive soil kneaded by repeated passes (こね返し) loses much of its strength and may become impassable.
(1) Correct: all four words match.
(2), (3), (4) Wrong: the order of the machines is wrong; also, sandy soil (砂質土) loses little strength by kneading.
Vocabulary:
• コーン指数 (コーンしすう): Cone index
• 湿地ブルドーザ (しっちブルドーザ): Swamp bulldozer
• こね返し (こねかえし): Remolding (kneading) of soil
• 粘性土 (ねんせいど): Cohesive soil
• 砂質土 (さしつど): Sandy soil'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 54 and q.correct_answer = 0;

-- No.55
update public.questions q set
  question_en = 'How many of the four statements ① to ④ about work with construction machines are appropriate?
① Rippability is the degree to which work can be done with a ripper mounted on a backhoe.
② Trafficability is the ability of construction machines to travel and is generally judged by the $N$ value.
③ The working efficiency of a bulldozer is smaller for sand than for rock blocks and boulders.
④ The working efficiency of a dump truck varies with the roadside conditions of the haul road, road surface condition and whether it is day or night.',
  options_en = '["One", "Two", "Three", "Four"]'::jsonb,
  explanation_en = 'Correct answer: (1).
Only 1 statement (④) is appropriate.
① Wrong: リッパビリティ is how well rock/soil can be loosened with a ripper (リッパ) mounted on a BULLDOZER (ブルドーザ), not a backhoe.
② Wrong: トラフィカビリティ is generally judged by the CONE INDEX (コーン指数), not the $N$ value.
③ Wrong: the working efficiency of a bulldozer is LARGER for sand than for rock blocks and boulders (the harder the material is to dig and push, the lower the efficiency).
④ Correct: it depends on the roadside conditions (houses, traffic), road surface and day or night work.
Vocabulary:
• リッパビリティ: Rippability
• トラフィカビリティ: Trafficability
• 作業効率 (さぎょうこうりつ): Working efficiency
• 岩塊・玉石 (がんかい・たまいし): Rock blocks and cobbles
• 沿道条件 (えんどうじょうけん): Roadside conditions'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 55 and q.correct_answer = 0;

-- No.56
update public.questions q set
  question_en = 'Which combination lists ALL and ONLY the appropriate statements among ① to ④ about schedule control?
① When there is a difference between the planned schedule and the actual schedule, its cause is investigated and corrected.
② In schedule control, progress is managed so that the planned schedule is slightly ahead of the actual schedule.
③ The progress of the work is always made known to all workers, and efforts are made to raise working efficiency.
④ A schedule chart shows the construction sequence of the work, the number of days needed, etc. in an easy-to-understand chart.',
  options_en = '["①②", "②③", "①②③", "①③④"]'::jsonb,
  explanation_en = 'Correct answer: (4).
① Correct: when the actual progress differs from the plan, find the cause and take corrective measures.
② Wrong: progress must be managed so that the ACTUAL schedule is slightly ahead of the planned one (to have some margin); the statement is reversed.
③ Correct: informing all workers of the progress raises their awareness and productivity.
④ Correct: a schedule chart (工程表) shows the construction sequence and time needed in an easy-to-read chart.
(4) Correct: ①③④ are all appropriate.
(1), (2), (3) Wrong: they all contain ② (wrong).
Vocabulary:
• 工程管理 (こうていかんり): Schedule control
• 計画工程 (けいかくこうてい): Planned progress
• 実施工程 (じっしこうてい): Actual progress
• 進捗状況 (しんちょくじょうきょう): State of progress
• 工程表 (こうていひょう): Schedule chart'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 56 and q.correct_answer = 3;

-- No.57
update public.questions q set
  question_en = 'Which combination of words correctly fills blanks [イ] to [ニ] in the following text about the network diagram below? In the figure, A to G between events are activities and the numbers are durations in days.
・[イ] and [ロ] are activities on the critical path.
・Even if activity D is delayed by [ハ], the total duration is not affected.
・The total duration of this schedule is [ニ].',
  options_en = '["イ: activity B　ロ: activity F　ハ: 3 days　ニ: 22 days", "イ: activity C　ロ: activity E　ハ: 4 days　ニ: 20 days", "イ: activity C　ロ: activity E　ハ: 3 days　ニ: 20 days", "イ: activity B　ロ: activity F　ハ: 4 days　ニ: 22 days"]'::jsonb,
  explanation_en = 'Correct answer: (1).
Earliest time of each event: ① = 4 (A); ② = 4 + 6 = 10 (B); ③ = max(4 + 3 through C, 10 through the dummy ②→③) = 10; ④ = 10 + 6 = 16 (F); ⑤ = max(10 + 3 through D = 13, 10 + 4 through E = 14, 16 through the dummy ④→⑤) = 16; ⑥ = 16 + 6 = 22 (G).
(ニ) Total duration = 22 days.
(イ)(ロ) Critical path: A → B → (dummy) → F → (dummy) → G = 4 + 6 + 6 + 6 = 22 days, so B and F are on the critical path (C and E are not).
(ハ) Activity D can start on day 10 at the earliest and finish on day 13, while the latest time of event ⑤ is day 16 → float of D = 16 − 13 = 3 days.
(1) Correct: B and F are critical, the float of D is 3 days, and the total is 22 days.
(2), (3), (4) Wrong: C and E are not on the critical path; the total duration is not 20 days; a 4-day delay of D would extend the total by 1 day.
Vocabulary:
• ネットワーク式工程表 (ネットワークしきこうていひょう): Network diagram
• クリティカルパス: Critical path
• 工期 (こうき): Construction period, duration
• 遅延 (ちえん): Delay
• 作業日数 (さぎょうにっすう): Activity duration (days)'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 57 and q.correct_answer = 0;

-- No.58
update public.questions q set
  question_en = 'Under the Industrial Safety and Health Act, which combination of words correctly fills blanks [イ] to [ニ] in the following text about scaffold safety?
・On the work platforms of scaffolds 2 m or more in height (excluding single-row scaffolds and frame scaffolds), handrails and [イ] are installed to prevent falls.
・The work platforms of scaffolds 2 m or more in height (excluding single-row scaffolds and suspended scaffolds) must be 40 cm or more wide, and [ロ] are installed to prevent objects from falling.
・On the work platforms of scaffolds 2 m or more in height (excluding single-row scaffolds and suspended scaffolds), the [ハ] between floor boards must be 3 cm or less.
・When scaffolds 5 m or more in height are assembled, dismantled, etc., the [ニ] supervises the work.',
  options_en = '["イ: midrails　ロ: toe boards　ハ: gap　ニ: operations chief for assembly, etc. of scaffolds", "イ: toe boards　ロ: midrails　ハ: level difference　ニ: watchman", "イ: midrails　ロ: toe boards　ハ: level difference　ニ: operations chief for assembly, etc. of scaffolds", "イ: toe boards　ロ: midrails　ハ: gap　ニ: watchman"]'::jsonb,
  explanation_en = 'Correct answer: (1).
(イ) 中さん: fall prevention on a work platform consists of a handrail (85 cm or more high) with a midrail (中さん, 35–50 cm high), etc. (安衛則 Art. 563).
(ロ) 幅木: toe boards (10 cm or more high) keep objects from falling off the platform; the platform is 40 cm or more wide (安衛則 Art. 563).
(ハ) 隙間: the gap between floor boards is 3 cm or less (安衛則 Art. 563). A "段差" (level difference) is not what this provision covers.
(ニ) 足場の組立て等作業主任者: for scaffolds 5 m or more high, an operations chief must be appointed to supervise the work directly (安衛令 Art. 6, 安衛則 Art. 565, 566), not a watchman (監視人).
(1) Correct: all four words match.
(2), (3), (4) Wrong: each contains at least one wrong word.
Vocabulary:
• 中さん (なかさん): Mid-rail
• 幅木 (はばき): Toe board
• 作業床 (さぎょうゆか): Work platform
• 隙間 (すきま): Gap
• 一側足場 (ひとかわあしば): Single-row scaffold'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 58 and q.correct_answer = 0;

-- No.59
update public.questions q set
  question_en = 'Under the Safety Ordinance for Cranes, how many of the four statements ① to ④ about what an employer must do for work using mobile cranes are correct?
① A mobile crane must not be used with a load exceeding its rated load.
② In principle, work must not be done in places where the mobile crane may overturn, such as soft ground.
③ When work is done with a mobile crane that has outriggers, the outriggers must in principle be fully extended.
④ The operator of a mobile crane must not be allowed to leave the slewing range while a load is suspended.',
  options_en = '["One", "Two", "Three", "Four"]'::jsonb,
  explanation_en = 'Correct answer: (3).
3 statements (①, ②, ③) are correct.
① Correct: use beyond the rated load is prohibited (クレーン則 Art. 69).
② Correct: in principle, no work may be done where the crane may overturn because of soft ground, damage to underground structures, etc. (クレーン則 Art. 70-3).
③ Correct: outriggers must in principle be fully extended (クレーン則 Art. 70-5).
④ Wrong: the rule is that the operator must not leave the OPERATING POSITION (運転位置) while a load is suspended (クレーン則 Art. 75), not the "slewing range" (旋回範囲).
Vocabulary:
• 移動式クレーン (いどうしきクレーン): Mobile crane
• 定格荷重 (ていかくかじゅう): Rated load
• 軟弱地盤 (なんじゃくじばん): Soft ground
• アウトリガー: Outrigger
• 運転位置 (うんてんいち): Operating position'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 59 and q.correct_answer = 2;

-- No.60
update public.questions q set
  question_en = 'Which combination of words or values appropriately fills blanks [イ] to [ニ] in the following text about control charts?
・Among the various quality control methods, the control chart has a [イ] range of application, is convenient and is the most widely used.
・The upper and lower control limit lines are generally drawn at a width of [ロ] times the standard deviation of the statistic.
・Data that can be counted, such as the number of defective products or accidents, are called [ハ].
・Even within the control limits, the process is considered abnormal when the measured values go up and down [ニ].',
  options_en = '["イ: wide　ロ: 10　ハ: count values　ニ: even once", "イ: narrow　ロ: 3　ハ: measured values　ニ: even once", "イ: narrow　ロ: 10　ハ: measured values　ニ: periodically", "イ: wide　ロ: 3　ハ: count values　ニ: periodically"]'::jsonb,
  explanation_en = 'Correct answer: (4).
(イ) 広く: the control chart can be applied widely and is convenient, so it is the most used.
(ロ) 3: the control limits are usually set at the mean ± 3 times the standard deviation (3σ).
(ハ) 計数値: data that are counted (defective products, accidents) are count values; 計量値 are values measured continuously (length, mass, strength).
(ニ) 周期的に: even if all points are within the limits, periodic ups and downs (or a run on one side, or a rising/falling trend) are considered abnormal.
(4) Correct: all four entries match.
(1), (2), (3) Wrong: each contains at least one wrong entry.
Vocabulary:
• 管理図 (かんりず): Control chart
• 管理限界 (かんりげんかい): Control limit
• 標準偏差 (ひょうじゅんへんさ): Standard deviation
• 計数値 (けいすうち): Attribute (counted) data
• 計量値 (けいりょうち): Variable (measured) data'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 60 and q.correct_answer = 3;

-- No.61
update public.questions q set
  question_en = 'How many of the four statements ① to ④ about quality control of embankment compaction are appropriate?
① The method specification system specifies the degree of compaction of the embankment.
② The effect and characteristics of embankment compaction vary greatly with the soil type, water content and construction method.
③ The water content at which an embankment is compacted best is the one that gives the maximum dry density, called the optimum water content.
④ Methods of measuring the dry density of soil at the site include the sand replacement method and methods using an RI gauge.',
  options_en = '["One", "Two", "Three", "Four"]'::jsonb,
  explanation_en = 'Correct answer: (3).
3 statements (②, ③, ④) are appropriate.
① Wrong: the 工法規定方式 specifies the construction METHOD (type of compaction machine, number of passes, spreading thickness). Specifying the degree of compaction (締固め度), dry density, etc. is the 品質規定方式 (quality specification system).
② Correct: the result of compaction depends strongly on the soil type, water content and construction method.
③ Correct: the water content that gives the maximum dry density ($\rho_{dmax}$) on the compaction curve is the optimum water content ($w_{opt}$).
④ Correct: the field dry density is measured by the sand replacement method (砂置換法) or with an RI gauge.
Vocabulary:
• 工法規定方式 (こうほうきていほうしき): Method specification system
• 品質規定方式 (ひんしつきていほうしき): Quality specification system
• 締固め度 (しめかためど): Degree of compaction
• 最適含水比 (さいてきがんすいひ): Optimum water content
• 砂置換法 (すなちかんほう): Sand replacement method'
from public.exams e
where q.exam_id = e.id and e.year_label = 'R5-2' and q.question_number = 61 and q.correct_answer = 2;

commit;

-- Báo cho API biết cột mới
notify pgrst, 'reload schema';

-- Kiểm tra: phải ra 61
select count(*) as da_dich from public.questions q join public.exams e on e.id = q.exam_id
where e.year_label = 'R5-2' and q.question_en is not null;
