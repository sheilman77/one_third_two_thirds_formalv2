module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,0],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217182806067623844402601,[],[[4338371433313768845267140000,7,1,2],[3855448042386413922568170000,7,2,3],[325451544665800000,24,3,1214711769170000,5941344852818647],[6177592243755933064210000000,1,0],[6177592243755933064210000000,1,1],[6177592243755933064210000000,1,2],[6177592243755933064210000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 8 ⟨6,4865808333972,0,19854559271860,[(0,85639876470)],[8,9,11,12,13,15]⟩ (.node 4 ⟨3,4555036629957,0,18300700751785,[(0,396411580485)],[4,5,7,12,13,15]⟩ (.node 1 ⟨1,4946362565929,0,15406779031212,[(0,5085644513)],[1,3,5,7,9,11,13,15]⟩ (.node 0 ⟨0,4951448210442,0,15416950320238,[],[0,1,3,4,5,7,8,9,11,12,13,15]⟩ .empty .empty) (.node 3 ⟨2,482051456955,0,2013845704290,[(1,8928622217948)],[3,7,11,15]⟩ .empty .empty)) (.node 7 ⟨5,85639876470,0,428199382350,[(5,13392933326922),(3,1189234741455)],[7,15]⟩ (.node 5 ⟨4,4549950985444,0,18285443818246,[(4,10171289026),(1,792823160970)],[5,7,13,15]⟩ .empty .empty) .empty)) (.node 12 ⟨9,4469396753487,0,22341898122922,[(8,792823160970),(4,171279752940)],[12,13,15]⟩ (.node 11 ⟨8,396411580485,0,1982057902425,[(9,13392933326922),(3,256919629410)],[11,15]⟩ (.node 9 ⟨7,4860722689459,0,19839302338321,[(8,10171289026),(1,171279752940)],[9,11,13,15]⟩ .empty .empty) .empty) (.node 15 ⟨11,0,0,0,[(13,17857244435896),(11,1585646321940),(7,342559505880)],[15]⟩ (.node 13 ⟨10,4464311108974,0,22321555544870,[(12,15256933539),(9,1189234741455),(5,256919629410)],[13,15]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,8,9,11,12,13,15],12,15,-13005658878848,#[],[0,1,3,4,5,7,8,9,11,12,13],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,4194295)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,0],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10787

namespace NOTTKernel.R10788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,0],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011000744044,[],[[469798657718100000,0,1,2],[503355704698000000,0,2,3],[2712065618500000000,1,3],[27501860110000000,1,0],[27501860110000000,1,1],[27501860110000000,1,2]]⟩

noncomputable def catalog : SiteCache.Index := (.node 8 ⟨6,8250558033,0,33002232132,[(0,5304763608830)],[8,9,11,12,13,15]⟩ (.node 4 ⟨3,276706933872,0,838371359649,[(0,4700736763192)],[4,5,7,12,13,15]⟩ (.node 1 ⟨1,276706933872,0,1375284111327,[(0,2750186011)],[1,3,5,7,9,11,13,15]⟩ (.node 0 ⟨0,279457119883,0,1380784483349,[],[0,1,3,4,5,7,8,9,11,12,13,15]⟩ .empty .empty) (.node 3 ⟨2,273956747861,0,1367033553294,[(1,5500372022)],[3,7,11,15]⟩ .empty .empty)) (.node 7 ⟨5,271206561850,0,1356032809250,[(5,8250558033),(3,8250558033)],[7,15]⟩ (.node 5 ⟨4,273956747861,0,1098577177455,[(4,5500372022),(1,4703486949203)],[5,7,13,15]⟩ .empty .empty) .empty)) (.node 12 ⟨9,5500372022,0,24751674099,[(8,4703486949203),(4,542413123700)],[12,13,15]⟩ (.node 11 ⟨8,2750186011,0,13750930055,[(9,8250558033),(3,5847176732530)],[11,15]⟩ (.node 9 ⟨7,5500372022,0,24751674099,[(8,5500372022),(1,5575970170680)],[9,11,13,15]⟩ .empty .empty) .empty) (.node 15 ⟨11,0,0,0,[(13,11000744044),(11,11000744044),(7,1084826247400)],[15]⟩ (.node 13 ⟨10,2750186011,0,13750930055,[(12,8250558033),(9,4706237135214),(5,813619685550)],[13,15]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,8,9,11,12,13,15],12,15,-4728805163901,#[],[1,3,4,5,7,8,9,11,12,13],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,508),(3,524279),(7,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,0],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10788

namespace NOTTKernel.R10789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,1],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨20407157722056000000000,204157436885090522142336384,[1,1,1,1,2,3,1,2,3,8],[[7829017388212389825698121600000,0,1,2],[7650290275608303724645003200000,0,2,3],[27718799066263607487040800000,4,2,3],[1460124606263816356230594000000000,10,0],[6682921679313600000,24,3,1214711769170000,5941344852818647],[214649161326305355840960000000,1,0],[214649161326305355840960000000,1,1],[214649161326305355840960000000,1,2],[214649161326305355840960000000,1,3],[1,33,0,1,1460124606263816356230594000000000],[1,34,0,1,39423364369123041618226038000000000],[1,33,1,1,1460124606263816356230594000000000],[1,34,1,0,1460124606263816356230594000000000],[1,33,3,1,1460124606263816356230594000000000],[1,34,3,0,1460124606263816356230594000000000],[1,33,4,1,1460124606263816356230594000000000],[1,34,4,0,1460124606263816356230594000000000],[1,33,5,1,2920249212527632712461188000000000],[1,34,5,0,1460124606263816356230594000000000],[1,33,7,1,4380373818791449068691782000000000],[1,34,7,0,1460124606263816356230594000000000],[1,33,9,1,1460124606263816356230594000000000],[1,34,9,0,1460124606263816356230594000000000],[1,33,11,1,2920249212527632712461188000000000],[1,34,11,0,1460124606263816356230594000000000],[1,33,13,1,4380373818791449068691782000000000],[1,34,13,0,1460124606263816356230594000000000],[1,33,15,1,11680996850110530849844752000000000],[1,34,15,0,1460124606263816356230594000000000]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,386250742746,71549631073,1931253713730,[(5,3155498148),(3,46870641690)],[7,15]⟩ (.node 3 ⟨2,401874289976,71549631073,1993747902650,[(1,2103665432)],[3,7,11,15]⟩ (.node 1 ⟨1,402926122692,71549631073,1996903400798,[(0,62998994)],[1,3,5,7,9,11,13,15]⟩ (.node 0 ⟨0,402989121686,-1931840038974,1997029398786,[],[0,1,3,4,5,7,9,11,13,15]⟩ .empty .empty) .empty) (.node 5 ⟨4,387302575462,71549631073,1550262134564,[(4,125997988),(1,3867654640696)],[5,7,13,15]⟩ (.node 4 ⟨3,387365574456,71549631073,1550451131546,[(0,3852031093466)],[4,5,7,13,15]⟩ .empty .empty) .empty)) (.node 13 ⟨8,1051832716,71549631073,5259163580,[(9,3883278187926),(5,1158752228238)],[13,15]⟩ (.node 11 ⟨7,15623547230,71549631073,78117736150,[(9,3155498148),(3,4907579174060)],[11,15]⟩ (.node 9 ⟨6,16675379946,71549631073,82325067014,[(1,4521328431314)],[9,11,13,15]⟩ .empty .empty) .empty) (.node 15 ⟨9,0,71549631073,0,[(13,4207330864),(11,62494188920),(7,1545002970984)],[15]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,9,11,13,15],10,15,-4487818114722,#[],[0,1,3,4,5,7,9,11,13],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(0,515236691857),(1,4),(3,29)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,1],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10789

namespace NOTTKernel.R10790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,3,0],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218813450517277437125947,[],[[3219219513393764426744770000,7,1,2],[34336379374949174428374200000,3,2,3,2],[2747130120406266421093490000,7,3,4],[226154894529700000,24,4,1214711769170000,6827272709332647],[8203362694311931898060000000,1,0],[8203362694311931898060000000,1,1],[8203362694311931898060000000,1,2],[8203362694311931898060000000,1,3],[8203362694311931898060000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 16 ⟨8,3772259573957,0,15535840772042,[(0,6753340918)],[16,17,19,20,21,23,27,31]⟩ (.node 5 ⟨4,3326104256509,0,13318570866638,[(4,13506681836),(1,892310634896)],[5,7,15,21,23,31]⟩ (.node 3 ⟨2,456608908208,0,1840589473434,[(1,6631301331498)],[3,7,11,15,19,23,27,31]⟩ (.node 1 ⟨1,3772259573957,0,11787541470681,[(0,6753340918)],[1,3,5,7,11,15,17,19,21,23,27,31]⟩ (.node 0 ⟨0,3779012914875,0,11801048152517,[],[0,1,3,4,5,7,11,15,16,17,19,20,21,23,27,31]⟩ .empty .empty) .empty) (.node 4 ⟨3,3332857597427,0,13338830889392,[(0,446155317448)],[4,5,7,15,20,21,23,31]⟩ .empty .empty)) (.node 11 ⟨6,452908658366,0,2271296632748,[(3,11100749526)],[11,15,27,31]⟩ (.node 7 ⟨5,10453590760,0,55968203642,[(5,9946951997247),(3,1338465952344)],[7,15,23,31]⟩ .empty .empty) (.node 15 ⟨7,6753340918,0,40520045508,[(11,1784621269792),(7,14800999368)],[15,31]⟩ .empty .empty))) (.node 21 ⟨12,3319350915591,0,16600454827797,[(20,20260022754),(17,1338465952344),(5,20260022754)],[21,23,31]⟩ (.node 19 ⟨10,449855567290,0,2252978086292,[(17,9946951997247),(3,20260022754)],[19,23,27,31]⟩ (.node 17 ⟨9,3765506233039,0,15515580749288,[(16,13506681836),(1,13506681836)],[17,19,21,23,27,31]⟩ .empty .empty) (.node 20 ⟨11,3326104256509,0,16627468191469,[(16,892310634896),(4,13506681836)],[20,21,23,31]⟩ .empty .empty)) (.node 27 ⟨14,446155317448,0,2676931904688,[(19,14800999368),(11,27013363672)],[27,31]⟩ (.node 23 ⟨13,3700249842,0,22201499052,[(21,13262602662996),(19,1784621269792),(7,27013363672)],[23,31]⟩ .empty .empty) (.node 31 ⟨15,0,0,0,[(27,2230776587240),(23,18501249210),(15,33766704590)],[31]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,11,15,16,17,19,20,21,23,27,31],16,31,-8479413181704,#[],[0,1,3,4,5,7,11,15,16,17,19,20,21,23,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,3,0],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10790

namespace NOTTKernel.R10791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,3,0],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004593578810,[],[[428146141616200000,0,1,2],[342516913292900000,0,2,3],[169746240693700000,0,3,4],[2300500668710000,7,3,4],[36585697710100000,6,4],[9187157620000000,1,0],[9187157620000000,1,1],[9187157620000000,1,2],[9187157620000000,1,3],[9187157620000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 16 ⟨8,290903874039,0,1739910949662,[(0,1868212731799)],[16,17,19,20,21,23,27,31]⟩ (.node 5 ⟨4,459816767377,0,2468915445985,[(4,1837431524),(1,4283298847686)],[5,7,15,21,23,31]⟩ (.node 3 ⟨2,459816767377,0,2468915445985,[(1,1837431524)],[3,7,11,15,19,23,27,31]⟩ (.node 1 ⟨1,460735483139,0,2471671593271,[(0,918715762)],[1,3,5,7,11,15,17,19,21,23,27,31]⟩ (.node 0 ⟨0,461654198901,0,2473509024795,[],[0,1,3,4,5,7,11,15,16,17,19,20,21,23,27,31]⟩ .empty .empty) .empty) (.node 4 ⟨3,460735483139,0,2471671593271,[(0,4282380131924)],[4,5,7,15,20,21,23,31]⟩ .empty .empty)) (.node 11 ⟨6,171669040624,0,859263918882,[(3,4289612313188)],[11,15,27,31]⟩ (.node 7 ⟨5,458898051615,0,2465240582937,[(5,2756147286),(3,2756147286)],[7,15,23,31]⟩ .empty .empty) (.node 15 ⟨7,170750324862,0,1024501949172,[(11,3674863048),(7,1152590907012)],[15,31]⟩ .empty .empty))) (.node 21 ⟨12,289066442515,0,1733479939328,[(20,2756147286),(17,4284217563448),(5,2209713381523)],[21,23,31]⟩ (.node 19 ⟨10,289066442515,0,1733479939328,[(17,2756147286),(3,2209713381523)],[19,23,27,31]⟩ (.node 17 ⟨9,289985158277,0,1737154802376,[(16,1837431524),(1,2038963056661)],[17,19,21,23,27,31]⟩ .empty .empty) (.node 20 ⟨11,289985158277,0,1737154802376,[(16,4283298847686),(4,2038963056661)],[20,21,23,31]⟩ .empty .empty)) (.node 27 ⟨14,918715762,0,5512294572,[(19,4577760039941),(11,683001299448)],[27,31]⟩ (.node 23 ⟨13,288147726753,0,1728886360518,[(21,3674863048),(19,3674863048),(7,2380463706385)],[23,31]⟩ .empty .empty) (.node 31 ⟨15,0,0,0,[(27,4593578810),(23,1440738633765),(15,853751624310)],[31]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,11,15,16,17,19,20,21,23,27,31],16,31,-5516838705782,#[],[1,3,4,5,7,11,15,16,17,19,20,21,23,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,72),(3,184),(7,2),(11,63),(15,15),(16,8),(17,4),(19,5)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,3,0],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10791

namespace NOTTKernel.R10792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,3,1],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215841785993020712454533,[],[[21204186260726010518791400000,0,2,3],[7003233129491858063208700000,0,3,4],[2701906564974710822825300000,7,1,2],[25169134280150348470366000000,4,2,3],[1996033391613271942386240000,7,3,4],[173829086180400000,24,4,1214711769170000,6827272709332647],[2260033646284367262900000000,1,0],[2260033646284367262900000000,1,1],[2260033646284367262900000000,1,2],[2260033646284367262900000000,1,3],[2260033646284367262900000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,96935761302,0,581614567812,[(11,1640534844),(7,529262655944)],[15,31]⟩ (.node 4 ⟨3,2450881428749,0,10536273600489,[(0,410133711)],[4,5,7,15,21,23,31]⟩ (.node 1 ⟨1,2857852261363,0,9129405529678,[(0,-406560698903)],[1,3,5,7,11,15,17,19,21,23,27,31]⟩ (.node 0 ⟨0,2451291562460,0,8316284131872,[],[0,1,3,4,5,7,11,15,17,19,21,23,27,31]⟩ .empty .empty) (.node 3 ⟨2,229661558999,0,1244833422586,[(1,5256381404728)],[3,7,11,15,19,23,27,31]⟩ .empty .empty)) (.node 7 ⟨5,229251425288,0,1243192887742,[(5,7884572107092),(3,1230401133)],[7,15,23,31]⟩ (.node 5 ⟨4,2857442127652,0,11755955697198,[(4,-813121397806),(1,820267422)],[5,7,15,21,23,31]⟩ .empty .empty) (.node 11 ⟨6,97345895013,0,487139608776,[(3,2142561614200)],[11,15,27,31]⟩ .empty .empty))) (.node 23 ⟨11,132315663986,0,793893983916,[(21,10512762809456),(19,1640534844),(7,964277603219)],[23,31]⟩ (.node 19 ⟨9,132725797697,0,795944652471,[(17,7884572107092),(3,867341841917)],[19,23,27,31]⟩ (.node 17 ⟨8,2760916500061,0,11308707461927,[(1,770406080615)],[17,19,21,23,27,31]⟩ .empty .empty) (.node 21 ⟨10,2760506366350,0,13934847495736,[(17,1230401133),(5,867341841917)],[21,23,31]⟩ .empty .empty)) (.node 31 ⟨13,0,0,0,[(27,2050668555),(23,661578319930),(15,484678806510)],[31]⟩ (.node 27 ⟨12,410133711,0,2460802266,[(19,2274877278186),(11,387743045208)],[27,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,11,15,17,19,21,23,27,31],14,31,-7685616545154,#[],[0,1,3,4,5,7,11,15,17,19,21,23,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,88),(11,31),(15,7)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,3,1],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10792

namespace NOTTKernel.R10794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,3,4],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1224138524251671110011350,[],[[6073558845850000000000000000,7,1,2],[303677942292500000000000000000000,5,2,4],[250000000000000000,24,4,1214711769170000,6827272709332647],[18853510163342220022700000000,1,0],[18853510163342220022700000000,1,1],[18853510163342220022700000000,1,2],[18853510163342220022700000000,1,3],[18853510163342220022700000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨6,31041948620,0,170730717410,[(3,46562922930)],[11,15,31]⟩ (.node 4 ⟨3,6304833897240,0,25250377537580,[(0,15520974310)],[4,5,7,15,20,21,23,31]⟩ (.node 1 ⟨1,6304833897240,0,19007627537580,[(0,15520974310)],[1,3,5,7,11,15,21,23,31]⟩ (.node 0 ⟨0,6320354871550,0,19038669486200,[],[0,1,3,4,5,7,11,15,20,21,23,31]⟩ .empty .empty) (.node 3 ⟨2,46562922930,0,232814614650,[(1,12516541948620)],[3,7,11,15,23,31]⟩ .empty .empty)) (.node 7 ⟨5,31041948620,0,170730717410,[(5,18774812922930),(3,46562922930)],[7,15,23,31]⟩ (.node 5 ⟨4,6289312922930,0,25203814614650,[(4,31041948620),(1,31041948620)],[5,7,15,21,23,31]⟩ .empty .empty) .empty)) (.node 21 ⟨9,6273791948620,0,31384480717410,[(20,46562922930),(5,46562922930)],[21,23,31]⟩ (.node 20 ⟨8,6289312922930,0,31446564614650,[(4,31041948620)],[20,21,23,31]⟩ (.node 15 ⟨7,15520974310,0,93125845860,[(11,62083897240),(7,62083897240)],[15,31]⟩ .empty .empty) .empty) (.node 31 ⟨11,0,0,0,[(23,77604871550),(15,77604871550)],[31]⟩ (.node 23 ⟨10,15520974310,0,93125845860,[(21,25033083897240),(7,62083897240)],[23,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,11,15,20,21,23,31],12,31,-11682326812183,#[],[0,1,3,4,5,7,11,15,20,21,23],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,3,4],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10794

namespace NOTTKernel.R10795
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,3,5],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1223415539374968659701845,[],[[6073558845850000000000000000,7,1,2],[303677942292500000000000000000000,5,2,4],[250000000000000000,24,4,1214711769170000,6827272709332647],[17407540409937319403690000000,1,0],[17407540409937319403690000000,1,1],[17407540409937319403690000000,1,2],[17407540409937319403690000000,1,3],[17407540409937319403690000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,28661186714,0,157636526927,[(5,18771241780071),(3,42991780071)],[7,15,23,31]⟩ (.node 3 ⟨2,42991780071,0,214958900355,[(1,12514161186714)],[3,7,11,15,23,31]⟩ (.node 1 ⟨1,6300072373428,0,18986200680426,[(0,14330593357)],[1,3,5,7,11,15,21,23,31]⟩ (.node 0 ⟨0,6314402966785,0,19014861867140,[],[0,1,3,4,5,7,11,15,21,23,31]⟩ .empty .empty) .empty) (.node 5 ⟨4,6285741780071,0,25185958900355,[(4,28661186714),(1,28661186714)],[5,7,15,21,23,31]⟩ (.node 4 ⟨3,6300072373428,0,25228950680426,[(0,14330593357)],[4,5,7,15,21,23,31]⟩ .empty .empty) .empty)) (.node 21 ⟨8,6271411186714,0,31371386526927,[(5,42991780071)],[21,23,31]⟩ (.node 15 ⟨7,14330593357,0,85983560142,[(11,57322373428),(7,57322373428)],[15,31]⟩ (.node 11 ⟨6,28661186714,0,157636526927,[(3,42991780071)],[11,15,31]⟩ .empty .empty) .empty) (.node 31 ⟨10,0,0,0,[(23,71652966785),(15,71652966785)],[31]⟩ (.node 23 ⟨9,14330593357,0,85983560142,[(21,25028322373428),(7,57322373428)],[23,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,11,15,21,23,31],11,31,-11656376507402,#[],[0,1,3,4,5,7,11,15,21,23],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,3,5],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10795

namespace NOTTKernel.R10796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,3,7],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1222008871419213100750615,[],[[6073558845850000000000000000,8,1,2],[248463770966646123262235000000000,5,2,4],[295454545454500000,24,4,1214711769170000,6827272709332647],[14594204498426201501230000000,1,0],[14594204498426201501230000000,1,1],[14594204498426201501230000000,1,2],[14594204498426201501230000000,1,3],[14594204498426201501230000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,933119991328,0,4677614497759,[(5,15036043623357),(3,-2691229103913)],[7,15,23,31]⟩ (.node 3 ⟨2,36043623357,0,1089309025875,[(1,10024029082238)],[3,7,11,15,23,31]⟩ (.node 1 ⟨1,5048058164476,0,16125352649232,[(0,12014541119)],[1,3,5,7,11,15,23,31]⟩ (.node 0 ⟨0,5060072705595,0,16149381731470,[],[0,1,3,4,5,7,11,15,23,31]⟩ .empty .empty) .empty) (.node 5 ⟨4,5945134532447,0,24725672662235,[(4,24029082238),(1,-1794152735942)],[5,7,15,23,31]⟩ (.node 4 ⟨3,5957149073566,0,24761716285592,[(0,-897076367971)],[4,5,7,15,23,31]⟩ .empty .empty) .empty)) (.node 23 ⟨8,12014541119,0,72087246714,[(7,3684421800836)],[23,31]⟩ (.node 15 ⟨7,921105450209,0,5526632701254,[(11,-3588305471884),(7,48058164476)],[15,31]⟩ (.node 11 ⟨6,24029082238,0,1041250861399,[(3,36043623357)],[11,15,31]⟩ .empty .empty) .empty) (.node 31 ⟨9,0,0,0,[(23,60072705595),(15,4605527251045)],[31]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,11,15,23,31],10,31,-11052903761717,#[],[0,1,3,4,5,7,11,15,23],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,3,7],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10796

namespace NOTTKernel.R10797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,3,11],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216533846860918348651710,[],[[4178920883151336614256840000,8,1,2],[41361000822988849534829200000,4,2,3],[191604836312488921613012000000000,5,3,4],[157736873203600000,24,4,1214711769170000,6827272709332647],[3644155381836697303420000000,1,0],[3644155381836697303420000000,1,1],[3644155381836697303420000000,1,2],[3644155381836697303420000000,1,3],[3644155381836697303420000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,3616529301,0,21082663031,[(5,4854012217464),(3,646897759209)],[7,15,31]⟩ (.node 3 ⟨2,219249115704,0,883613008643,[(1,3236008144976)],[3,7,11,15,27,31]⟩ (.node 1 ⟨1,1837253188192,0,5737625226107,[(0,3000016526)],[1,3,5,7,11,15,27,31]⟩ (.node 0 ⟨0,1840253204718,0,5743625259159,[],[0,1,3,4,5,7,11,15,27,31]⟩ .empty .empty) .empty) (.node 5 ⟨4,1621620601789,0,6493098952983,[(4,6000033052),(1,431265172806)],[5,7,15,31]⟩ (.node 4 ⟨3,1624620618315,0,6502099002561,[(0,215632586403)],[4,5,7,15,31]⟩ .empty .empty) .empty)) (.node 27 ⟨8,215632586403,0,1293795518418,[(11,12000066104)],[27,31]⟩ (.node 15 ⟨7,3000016526,0,18000099156,[(11,862530345612),(7,2466051100)],[15,31]⟩ (.node 11 ⟨6,218632602929,0,1096163031171,[(3,1849538325)],[11,15,27,31]⟩ .empty .empty) .empty) (.node 31 ⟨9,0,0,0,[(27,1078162932015),(15,15000082630)],[31]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,11,15,27,31],10,31,-3605756442251,#[],[0,1,3,4,5,7,11,15,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,3,11],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10797

namespace NOTTKernel.R10798
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,3,15],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1221831939692748904391035,[],[[6073558845850000000000000000,8,1,2],[242942353834000000000000000000000,5,2,4],[300000000000000000,24,4,1214711769170000,6827272709332647],[14240341045497808782070000000,1,0],[14240341045497808782070000000,1,1],[14240341045497808782070000000,1,2],[14240341045497808782070000000,1,3],[14240341045497808782070000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 5 ⟨4,6035169679113,0,26175848395565,[(4,23446452742),(1,-1976553547258)],[5,7,15,31]⟩ (.node 3 ⟨2,35169679113,0,1175848395565,[(1,10023446452742)],[3,7,11,15,31]⟩ (.node 1 ⟨1,5046892905484,0,16211018074678,[(0,11723226371)],[1,3,5,7,11,15,31]⟩ (.node 0 ⟨0,5058616131855,0,16234464527420,[],[0,1,3,4,5,7,11,15,31]⟩ .empty .empty) .empty) (.node 4 ⟨3,6046892905484,0,26211018074678,[(0,-988276773629)],[4,5,7,15,31]⟩ .empty .empty)) (.node 15 ⟨7,1011723226371,0,6070339358226,[(11,-3953107094516),(7,46892905484)],[15,31]⟩ (.node 11 ⟨6,23446452742,0,1128955490081,[(3,35169679113)],[11,15,31]⟩ (.node 7 ⟨5,1023446452742,0,6128955490081,[(5,15035169679113),(3,-2964830320887)],[7,15,31]⟩ .empty .empty) .empty) (.node 31 ⟨8,0,0,0,[(15,5058616131855)],[31]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,11,15,31],9,31,-11302029819523,#[],[0,1,3,4,5,7,11,15],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,4),(11,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,3,15],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10798

namespace NOTTKernel.R10799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,4],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1230834907085090425362416,[],[[6073558845850000000000000000,7,1,2],[303677942292500000000000000000000,5,2,3],[250000000000000000,24,3,1214711769170000,5941344852818647],[40307844787726063406040000000,1,0],[40307844787726063406040000000,1,1],[40307844787726063406040000000,1,2],[40307844787726063406040000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 5 ⟨4,6309116105624,0,25269647475308,[(4,66366105624),(1,66366105624)],[5,7,13,15]⟩ (.node 3 ⟨2,66366105624,0,298647475308,[(1,12551866105624)],[3,7,15]⟩ (.node 1 ⟨1,6342299158436,0,19126446633744,[(0,33183052812)],[1,3,5,7,13,15]⟩ (.node 0 ⟨0,6375482211248,0,19192812739368,[],[0,1,3,4,5,7,12,13,15]⟩ .empty .empty) .empty) (.node 4 ⟨3,6342299158436,0,25369196633744,[(0,33183052812)],[4,5,7,12,13,15]⟩ .empty .empty)) (.node 13 ⟨7,6275933052812,0,31379665264060,[(12,99549158436),(5,99549158436)],[13,15]⟩ (.node 12 ⟨6,6309116105624,0,31512397475308,[(4,66366105624)],[12,13,15]⟩ (.node 7 ⟨5,33183052812,0,165915264060,[(5,18827799158436),(3,99549158436)],[7,15]⟩ .empty .empty) .empty) (.node 15 ⟨8,0,0,0,[(13,25103732211248),(7,132732211248)],[15]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,12,13,15],9,15,-10032986540601,#[],[0,1,3,4,5,7,12,13],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,4],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10799

namespace NOTTKernel.R10800
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,5],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1229750429770947783725036,[],[[6073558845850000000000000000,7,1,2],[303677942292500000000000000000000,5,2,3],[250000000000000000,24,3,1214711769170000,5941344852818647],[37596651502369459312590000000,1,0],[37596651502369459312590000000,1,1],[37596651502369459312590000000,1,2],[37596651502369459312590000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 5 ⟨4,6304652177054,0,25249559796743,[(4,61902177054),(1,61902177054)],[5,7,13,15]⟩ (.node 3 ⟨2,61902177054,0,278559796743,[(1,12547402177054)],[3,7,15]⟩ (.node 1 ⟨1,6335603265581,0,19099663062324,[(0,30951088527)],[1,3,5,7,13,15]⟩ (.node 0 ⟨0,6366554354108,0,19161565239378,[],[0,1,3,4,5,7,13,15]⟩ .empty .empty) .empty) (.node 4 ⟨3,6335603265581,0,25342413062324,[(0,30951088527)],[4,5,7,13,15]⟩ .empty .empty)) (.node 13 ⟨6,6273701088527,0,31368505442635,[(5,92853265581)],[13,15]⟩ (.node 7 ⟨5,30951088527,0,154755442635,[(5,18821103265581),(3,92853265581)],[7,15]⟩ .empty .empty) (.node 15 ⟨7,0,0,0,[(13,25094804354108),(7,123804354108)],[15]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,13,15],8,15,-9998525012032,#[],[0,1,3,4,5,7,13],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,5],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10800

namespace NOTTKernel.R10801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,7],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1227448470167201402659640,[],[[6073558845850000000000000000,7,1,2],[212581847875365020000000000000000,5,2,3],[324994000000000000,24,3,1214711769170000,5941344852818647],[31841752493003506649100000000,1,0],[31841752493003506649100000000,1,1],[31841752493003506649100000000,1,2],[31841752493003506649100000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 4 ⟨3,7821270266690,0,32784961066760,[(0,-1473666577770)],[4,5,7,15]⟩ (.node 1 ⟨1,6321390266690,0,20542691066760,[(0,26213422230)],[1,3,5,7,15]⟩ (.node 0 ⟨0,6347603688920,0,20595117911220,[],[0,1,3,4,5,7,15]⟩ .empty .empty) (.node 3 ⟨2,52426844460,0,1735800800070,[(1,12537926844460)],[3,7,15]⟩ .empty .empty)) (.node 7 ⟨5,1526093422230,0,7630467111150,[(5,18806890266690),(3,-4420999733310)],[7,15]⟩ (.node 5 ⟨4,7795056844460,0,32706320800070,[(4,52426844460),(1,-2947333155540)],[5,7,15]⟩ .empty .empty) (.node 15 ⟨6,0,0,0,[(7,6104373688920)],[15]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,15],7,15,-13593449033538,#[],[0,1,3,4,5,7],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,7],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10801
