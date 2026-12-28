module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R09974
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,7,15,23],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002086197456,[],[[590060790350500000,0,1,2],[379337091922500000,0,3,4],[277248632180000000,1,5],[2788923704680000000,1,6],[2980282080000000,1,0],[2980282080000000,1,1],[2980282080000000,1,2],[2980282080000000,1,3],[2980282080000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,306915261894,0,2175833668268,[(13,1192112832),(7,1192112832)],[15,31,47,63,95,127]⟩ (.node 3 ⟨3,307511318310,0,2178515922140,[(2,596056416),(1,596056416)],[3,7,15,23,31,47,63,87,95,127]⟩ (.node 1 ⟨1,307809346518,0,2179410006764,[(0,298028208)],[1,3,5,7,13,15,23,31,47,63,87,95,127]⟩ (.node 0 ⟨0,308107374726,0,2180006063180,[],[0,1,2,3,5,7,13,15,23,31,47,63,87,95,127]⟩ .empty .empty) (.node 2 ⟨2,307809346518,0,2179410006764,[(0,298028208)],[2,3,7,15,23,31,47,63,87,95,127]⟩ .empty .empty)) (.node 7 ⟨5,307213290102,0,2177323809308,[(5,894084624),(3,894084624)],[7,15,23,31,47,63,87,95,127]⟩ (.node 5 ⟨4,307511318310,0,2178515922140,[(1,5901203959921)],[5,7,13,15,23,31,47,63,87,95,127]⟩ .empty .empty) (.node 13 ⟨6,307213290102,0,2177323809308,[(5,894084624)],[13,15,31,47,63,95,127]⟩ .empty .empty))) (.node 63 ⟨11,278892370468,0,2231138963744,[(47,1788169248),(31,166349179308)],[63,127]⟩ (.node 31 ⟨9,306617233686,0,2174045499020,[(23,1490141040),(15,1490141040)],[31,63,95,127]⟩ (.node 23 ⟨8,306915261894,0,1897239326008,[(7,3794563032057)],[23,31,63,87,95,127]⟩ .empty .empty) (.node 47 ⟨10,279190398676,0,2233225161200,[(15,138624316090)],[47,63,127]⟩ .empty .empty)) (.node 95 ⟨13,27724863218,0,221798905744,[(87,1788169248),(31,1673354222808)],[95,127]⟩ (.node 87 ⟨12,28022891426,0,223885103200,[(23,1394461852340)],[87,95,127]⟩ .empty .empty) (.node 127 ⟨14,0,0,0,[(95,194074042526),(63,1952246593276)],[127]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,47,63,87,95,127],15,127,-5776972968479,#[],[3,5,7,13,15,23,31,47,63,87,95],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,10848),(7,8),(15,2),(47,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,7,15,23],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09974

namespace NOTTKernel.R09975
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,7,15,31],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000494687935,[],[[616514998175500000,0,1,2],[349932741465100000,0,3,4],[559785359710000000,1,5],[2796854070330000000,1,6],[706697050000000,1,0],[706697050000000,1,1],[706697050000000,1,2],[706697050000000,1,3],[706697050000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,335734612709,0,2406050155229,[(13,282678820),(7,282678820)],[15,31,47,63,95,127]⟩ (.node 3 ⟨3,335875952119,0,2406686182574,[(2,141339410),(1,141339410)],[3,7,15,23,31,47,63,95,127]⟩ (.node 1 ⟨1,335946621824,0,2406898191689,[(0,70669705)],[1,3,5,7,13,15,23,31,47,63,95,127]⟩ (.node 0 ⟨0,336017291529,0,2407039531099,[],[0,1,2,3,5,7,13,15,23,31,47,63,95,127]⟩ .empty .empty) (.node 2 ⟨2,335946621824,0,2406898191689,[(0,70669705)],[2,3,7,15,23,31,47,63,95,127]⟩ .empty .empty)) (.node 7 ⟨5,335805282414,0,2406403503754,[(5,212009115),(3,212009115)],[7,15,23,31,47,63,95,127]⟩ (.node 5 ⟨4,335875952119,0,2406686182574,[(1,6165291321165)],[5,7,13,15,23,31,47,63,95,127]⟩ .empty .empty) (.node 13 ⟨6,335805282414,0,2406403503754,[(5,212009115)],[13,15,31,47,63,95,127]⟩ .empty .empty))) (.node 63 ⟨11,279685407033,0,2237483256264,[(47,424018230),(31,335871215826)],[63,127]⟩ (.node 31 ⟨9,335663943004,0,2405626136999,[(23,353348525),(15,353348525)],[31,63,95,127]⟩ (.node 23 ⟨8,335734612709,0,2406050155229,[(7,3499610093471)],[23,31,63,95,127]⟩ .empty .empty) (.node 47 ⟨10,279756076738,0,2237977944199,[(15,279892679855)],[47,63,127]⟩ .empty .empty)) (.node 127 ⟨13,0,0,0,[(95,391849751797),(63,1957797849231)],[127]⟩ (.node 95 ⟨12,55978535971,0,447828287768,[(31,1678112442198)],[95,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,47,63,95,127],14,127,-5976748744293,#[],[3,5,7,13,15,23,31,47,63,95],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,16385),(7,8),(15,2),(47,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,7,15,31],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09975

namespace NOTTKernel.R09976
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,7,15,47],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004103132656,[],[[601771974819300000,0,1,2],[307764047563500000,0,4,5],[22615994404300000,2,1,2],[4529060498940000000,1,6],[5861618080000000,1,0],[5861618080000000,1,1],[5861618080000000,1,2],[5861618080000000,1,3],[5861618080000000,1,4],[5861618080000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,454078373510,0,3630868502656,[(13,1811624199576),(7,2344647232)],[15,31,47,63,111,127]⟩ (.node 3 ⟨3,2930809040,0,1826864406584,[(2,1172323616),(1,905812099788)],[3,7,15,23,31,47,63,111,127]⟩ (.node 1 ⟨1,455836858934,0,3185582556266,[(0,586161808)],[1,3,5,7,13,15,23,31,47,63,111,127]⟩ (.node 0 ⟨0,456423020742,0,2734434991796,[],[0,1,2,3,5,7,13,15,23,31,47,63,111,127]⟩ .empty .empty) (.node 2 ⟨2,3516970848,0,1828622892008,[(0,452906049894)],[2,3,7,15,23,31,47,63,111,127]⟩ .empty .empty)) (.node 7 ⟨5,454664535318,0,3633799311696,[(5,1358718149682),(3,-1355201178834)],[7,15,23,31,47,63,111,127]⟩ (.node 5 ⟨4,907570585212,0,5445423511272,[(1,5114252295637)],[5,7,13,15,23,31,47,63,111,127]⟩ .empty .empty) (.node 13 ⟨6,906984423404,0,5895398752126,[(5,1758485424)],[13,15,31,47,63,111,127]⟩ .empty .empty))) (.node 63 ⟨11,452906049894,0,3623248399152,[(47,3516970848),(31,3516970848)],[63,127]⟩ (.node 31 ⟨9,453492211702,0,3627351531808,[(23,2930809040),(15,2930809040)],[31,63,127]⟩ (.node 23 ⟨8,454078373510,0,3630868502656,[(7,2344647232)],[23,31,63,127]⟩ .empty .empty) (.node 47 ⟨10,453492211702,0,3175031643722,[(15,3080571284675)],[47,63,111,127]⟩ .empty .empty)) (.node 127 ⟨13,0,0,0,[(111,4103132656),(63,3170342349258)],[127]⟩ (.node 111 ⟨12,586161808,0,4689294464,[(47,2717436299364)],[111,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,47,63,111,127],14,127,-6537874358515,#[],[3,5,7,13,15,23,31,47,63,111],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,2176),(7,17),(23,2),(31,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,7,15,47],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09976

namespace NOTTKernel.R09977
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,7,15,63],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002633030575,[],[[943049601959600000,0,1,2],[5698801276290000000,1,6],[3761472250000000,1,0],[3761472250000000,1,1],[3761472250000000,1,2],[3761472250000000,1,3],[3761472250000000,1,4],[3761472250000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 13 ⟨6,571008569304,0,4565811671082,[(5,1128441675)],[13,15,31,47,63,127]⟩ (.node 3 ⟨3,571384716529,0,4567316259982,[(2,752294450),(1,752294450)],[3,7,15,23,31,47,63,127]⟩ (.node 1 ⟨1,571760863754,0,4568444701657,[(0,376147225)],[1,3,5,7,13,15,23,31,47,63,127]⟩ (.node 0 ⟨0,572137010979,0,4569196996107,[],[0,1,2,3,5,7,13,15,23,31,47,63,127]⟩ .empty .empty) (.node 2 ⟨2,571760863754,0,4568444701657,[(0,376147225)],[2,3,7,15,23,31,47,63,127]⟩ .empty .empty)) (.node 7 ⟨5,571008569304,0,4565811671082,[(5,1128441675),(3,1128441675)],[7,15,23,31,47,63,127]⟩ (.node 5 ⟨4,571384716529,0,4567316259982,[(1,9431248314046)],[5,7,13,15,23,31,47,63,127]⟩ .empty .empty) .empty)) (.node 47 ⟨10,570256274854,0,4561674051607,[(15,1880736125)],[47,63,127]⟩ (.node 23 ⟨8,570632422079,0,4563930934957,[(7,1504588900)],[23,31,63,127]⟩ (.node 15 ⟨7,570632422079,0,4563930934957,[(13,1504588900),(7,1504588900)],[15,31,47,63,127]⟩ .empty .empty) (.node 31 ⟨9,570256274854,0,4561674051607,[(23,1880736125),(15,1880736125)],[31,63,127]⟩ .empty .empty)) (.node 127 ⟨12,0,0,0,[(63,3989160893403)],[127]⟩ (.node 63 ⟨11,569880127629,0,4559041021032,[(47,2256883350),(31,2256883350)],[63,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,47,63,127],13,127,-7922122851802,#[],[3,5,7,13,15,23,31,47,63],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,16),(7,3),(23,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,7,15,63],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09977

namespace NOTTKernel.R09978
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,7,23],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007650893166,[],[[560428544368500000,0,1,2],[266908368859000000,0,3,4],[29831354144650000,2,1,2],[53337670193900000,4,3,4],[5979022317540000000,1,5],[12751488610000000,1,0],[12751488610000000,1,1],[12751488610000000,1,2],[12751488610000000,1,3],[12751488610000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 13 ⟨6,663702910429,0,4021047286476,[(5,1720445024103)],[13,15,31,63]⟩ (.node 3 ⟨3,5100595442,0,1401047293377,[(2,2550297722),(1,1195804463508)],[3,7,15,23,31,55,63]⟩ (.node 1 ⟨1,603002827196,0,3194753988639,[(0,1275148861)],[1,3,5,7,13,15,23,31,55,63]⟩ (.node 0 ⟨0,604277976057,0,2600677203468,[],[0,1,2,3,5,7,13,15,23,31,55,63]⟩ .empty .empty) (.node 2 ⟨2,6375744303,0,1404872739960,[(0,597902231754)],[2,3,7,15,23,31,55,63]⟩ .empty .empty)) (.node 7 ⟨5,678112177278,0,4093093620721,[(5,1677217223556),(3,-2019034745508)],[7,15,23,31,55,63]⟩ (.node 5 ⟨4,1237184585130,0,6314973985280,[(1,4335921927817)],[5,7,13,15,23,31,55,63]⟩ .empty .empty) .empty)) (.node 31 ⟨9,597902231754,0,4185315622278,[(23,2867408373505),(15,-2466358645885)],[31,63]⟩ (.node 23 ⟨8,1171383906455,0,7601785113431,[(7,695996771882)],[23,31,55,63]⟩ (.node 15 ⟨7,104630502577,0,1225685247216,[(13,2236289631408),(7,2293926698804)],[15,31,63]⟩ .empty .empty) .empty) (.node 63 ⟨11,0,0,0,[(55,3440890048206),(31,3587413390524)],[63]⟩ (.node 55 ⟨10,573481674701,0,4014371722907,[(23,2989511158770)],[55,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,55,63],12,63,-6585203570299,#[],[3,5,7,13,15,23,31,55],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,16),(7,4),(15,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,7,23],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09978

namespace NOTTKernel.R09979
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,7,31],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004357487587,[],[[412719381015300000,0,1,2],[508020381204000000,0,3,4],[19815059445200000,2,1,2],[3970274368350000000,1,5],[7262479310000000,1,0],[7262479310000000,1,1],[7262479310000000,1,2],[7262479310000000,1,3],[7262479310000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,398479932697,0,2787180785086,[(5,1191082310505),(3,-1186724822919)],[7,15,23,31,63]⟩ (.node 2 ⟨2,3631239655,0,1207059764987,[(0,397027436835)],[2,3,7,15,23,31,63]⟩ (.node 1 ⟨1,399932428559,0,2395963331699,[(0,726247931)],[1,3,5,7,13,15,23,31,63]⟩ (.node 0 ⟨0,400658676490,0,2001114638657,[],[0,1,2,3,5,7,13,15,23,31,63]⟩ .empty .empty) .empty) (.node 5 ⟨4,795507369532,0,4375290532426,[(1,3336043928207)],[5,7,13,15,23,31,63]⟩ (.node 3 ⟨3,2904991724,0,1204881021194,[(2,1452495862),(1,794054873670)],[3,7,15,23,31,63]⟩ .empty .empty) .empty)) (.node 23 ⟨8,397753684766,0,2783549545431,[(7,5083108803764)],[23,31,63]⟩ (.node 15 ⟨7,397753684766,0,2783549545431,[(13,1588109747340),(7,2904991724)],[15,31,63]⟩ (.node 13 ⟨6,794781121601,0,4768686729606,[(5,2178743793)],[13,15,31,63]⟩ .empty .empty) .empty) (.node 63 ⟨10,0,0,0,[(31,2382164621010)],[63]⟩ (.node 31 ⟨9,397027436835,0,2779192057845,[(23,3631239655),(15,3631239655)],[31,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,63],11,63,-5747061151327,#[],[3,5,7,13,15,23,31],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,48),(7,4),(15,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,7,31],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09979
