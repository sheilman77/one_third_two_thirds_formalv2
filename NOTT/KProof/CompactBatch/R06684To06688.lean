module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R06684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,2,7,10],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005676846300,[],[[943535299039000000,0,0,1],[2404788976310000000,1,4],[3260603940790000000,1,5],[9461410500000000,1,0],[9461410500000000,1,1],[9461410500000000,1,2],[9461410500000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨7,567485432760,0,3319331100112,[(10,2838423150),(3,2838423150)],[11,15,31,43,47,63]⟩ (.node 3 ⟨3,568431573810,0,3323115664312,[(2,1892282100),(1,1892282100)],[3,7,11,15,23,31,43,47,63]⟩ (.node 1 ⟨1,569377714860,0,3325954087462,[(0,946141050)],[1,3,5,7,11,15,23,31,43,47,63]⟩ (.node 0 ⟨0,570323855910,0,3327846369562,[],[0,1,2,3,5,7,10,11,15,23,31,42,43,47,63]⟩ .empty .empty) (.node 2 ⟨2,569377714860,0,3000839834433,[(0,9436299131440)],[2,3,7,10,11,15,23,31,42,43,47,63]⟩ .empty .empty)) (.node 7 ⟨5,567485432760,0,3490494093008,[(5,2838423150),(3,2838423150)],[7,15,23,31,47,63]⟩ (.node 5 ⟨4,568431573810,0,3494278657208,[(1,1892282100)],[5,7,15,23,31,47,63]⟩ .empty .empty) (.node 10 ⟨6,568431573810,0,2998001411283,[(2,1892282100)],[10,11,15,31,42,43,47,63]⟩ .empty .empty))) (.node 42 ⟨11,242371179731,0,1693759834967,[(10,978181182237)],[42,43,47,63]⟩ (.node 23 ⟨9,327006535129,0,2288099604853,[(7,961915590524)],[23,31,63]⟩ (.node 15 ⟨8,566539291710,0,3639714647891,[(11,3784564200),(7,3784564200)],[15,31,47,63]⟩ .empty .empty) (.node 31 ⟨10,326060394079,0,2282422758553,[(23,4730705250),(15,1202394488155)],[31,63]⟩ .empty .empty)) (.node 47 ⟨13,240478897631,0,1683352283417,[(43,4730705250),(15,1630301970395)],[47,63]⟩ (.node 43 ⟨12,241425038681,0,1689029129717,[(42,3784564200),(11,1304241576316)],[43,47,63]⟩ .empty .empty) (.node 63 ⟨14,0,0,0,[(47,1442873385786),(31,1956362364474)],[63]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,10,11,15,23,31,42,43,47,63],15,63,-7092436010066,#[],[1,2,3,5,7,10,11,15,23,31,42,43,47],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,512),(5,8),(7,2),(23,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,2,7,10],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R06684

namespace NOTTKernel.R06685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,2,7,11],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004775871120,[],[[946490051218100000,0,0,1],[1838834356130000000,1,4],[3528080092460000000,1,5],[7959785200000000,1,0],[7959785200000000,1,1],[7959785200000000,1,2],[7959785200000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨7,537487423379,0,3055999966641,[(10,2387935560),(3,2387935560)],[11,15,31,43,47,63]⟩ (.node 3 ⟨3,538283401899,0,3059183880721,[(2,1591957040),(1,1591957040)],[3,7,11,15,23,31,43,47,63]⟩ (.node 1 ⟨1,539079380419,0,3061571816281,[(0,795978520)],[1,3,5,7,11,15,23,31,43,47,63]⟩ (.node 0 ⟨0,539875358939,0,3063163773321,[],[0,1,2,3,5,7,10,11,15,23,31,43,47,63]⟩ .empty .empty) (.node 2 ⟨2,539079380419,0,3061571816281,[(0,9465696490701)],[2,3,7,10,11,15,23,31,43,47,63]⟩ .empty .empty)) (.node 7 ⟨5,537487423379,0,3393849113907,[(5,2387935560),(3,2387935560)],[7,15,23,31,47,63]⟩ (.node 5 ⟨4,538283401899,0,3397033027987,[(1,1591957040)],[5,7,15,23,31,47,63]⟩ .empty .empty) (.node 10 ⟨6,538283401899,0,3059183880721,[(2,1591957040)],[10,11,15,31,43,47,63]⟩ .empty .empty))) (.node 43 ⟨11,184679414133,0,1291959920411,[(11,1411232036984)],[43,47,63]⟩ (.node 23 ⟨9,353603987766,0,2474431935842,[(7,735533742452)],[23,31,63]⟩ (.node 15 ⟨8,536691444859,0,3404032104767,[(11,3183914080),(7,3183914080)],[15,31,47,63]⟩ .empty .empty) (.node 31 ⟨10,352808009246,0,2469656064722,[(23,3979892600),(15,919417178065)],[31,63]⟩ .empty .empty)) (.node 63 ⟨13,0,0,0,[(47,1103300613678),(31,2116848055476)],[63]⟩ (.node 47 ⟨12,183883435613,0,1287184049291,[(43,3979892600),(15,1764040046230)],[47,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,10,11,15,23,31,43,47,63],14,63,-6936892817818,#[],[1,2,3,5,7,10,11,15,23,31,43,47],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,2048),(5,8),(7,2),(23,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,2,7,11],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R06685

namespace NOTTKernel.R06686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,2,7,15],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002795448180,[],[[944258193489900000,0,0,1],[2196943678850000000,1,4],[3386555132760000000,1,5],[4659080300000000,1,0],[4659080300000000,1,1],[4659080300000000,1,2],[4659080300000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 10 ⟨6,559281697221,0,3573986827121,[(2,931816060)],[10,11,15,31,47,63]⟩ (.node 3 ⟨3,559281697221,0,3473719512657,[(2,931816060),(1,931816060)],[3,7,11,15,23,31,47,63]⟩ (.node 1 ⟨1,559747605251,0,3475117236747,[(0,465908030)],[1,3,5,7,11,15,23,31,47,63]⟩ (.node 0 ⟨0,560213513281,0,3476049052807,[],[0,1,2,3,5,7,10,11,15,23,31,47,63]⟩ .empty .empty) (.node 2 ⟨2,559747605251,0,3475117236747,[(0,9443047842929)],[2,3,7,10,11,15,23,31,47,63]⟩ .empty .empty)) (.node 7 ⟨5,558815789191,0,3471855880537,[(5,1397724090),(3,1397724090)],[7,15,23,31,47,63]⟩ (.node 5 ⟨4,559281697221,0,3473719512657,[(1,931816060)],[5,7,15,23,31,47,63]⟩ .empty .empty) .empty)) (.node 31 ⟨10,338655513276,0,2370588592932,[(23,2329540150),(15,1098471839425)],[31,63]⟩ (.node 15 ⟨8,558349881161,0,3569793654851,[(11,1863632120),(7,1863632120)],[15,31,47,63]⟩ (.node 11 ⟨7,558815789191,0,3572123195001,[(10,1397724090),(3,1397724090)],[11,15,31,47,63]⟩ .empty .empty) (.node 23 ⟨9,339121421306,0,2373384041112,[(7,878777471540)],[23,31,63]⟩ .empty .empty)) (.node 63 ⟨12,0,0,0,[(47,1318166207310),(31,2031933079656)],[63]⟩ (.node 47 ⟨11,219694367885,0,1537860575195,[(15,1693277566380)],[47,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,10,11,15,23,31,47,63],13,63,-7047943979122,#[],[1,2,3,5,7,10,11,15,23,31,47],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,512),(5,8),(7,2),(23,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,2,7,15],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R06686

namespace NOTTKernel.R06687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,2,7,23],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004825568921,[],[[585455808067800000,0,0,1],[338508562087100000,0,3,4],[3801781492250000,7,0,1],[3809824107120000000,1,5],[8042614870000000,1,0],[8042614870000000,1,1],[8042614870000000,1,2],[8042614870000000,1,3],[8042614870000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 10 ⟨6,858066623387,0,4577626510145,[(2,1608522974)],[10,11,15,31,63]⟩ (.node 3 ⟨3,383395195173,0,2678940797289,[(2,950951379402),(1,-758747775476)],[3,7,11,15,23,31,55,63]⟩ (.node 1 ⟨1,4021307435,0,1160640984850,[(0,475475689701)],[1,3,5,7,11,15,23,31,55,63]⟩ (.node 0 ⟨0,479496997136,0,2111592364252,[],[0,1,2,3,5,7,10,11,15,23,31,55,63]⟩ .empty .empty) (.node 2 ⟨2,858870884874,0,4105367866392,[(0,5475184192940)],[2,3,7,10,11,15,23,31,55,63]⟩ .empty .empty)) (.node 7 ⟨5,382590933686,0,2675723751341,[(5,-1138121663214),(3,2412784461)],[7,15,23,31,55,63]⟩ (.node 5 ⟨4,3217045948,0,1158228200389,[(1,1608522974)],[5,7,15,23,31,55,63]⟩ .empty .empty) .empty)) (.node 31 ⟨10,380982410712,0,2666876874984,[(23,4021307435),(15,4021307435)],[31,63]⟩ (.node 15 ⟨8,381786672199,0,2671702443906,[(11,3217045948),(7,3217045948)],[15,31,63]⟩ (.node 11 ⟨7,382590933686,0,2675723751341,[(10,1426427069103),(3,2412784461)],[11,15,31,63]⟩ .empty .empty) (.node 23 ⟨9,381786672199,0,2291524294681,[(7,3388302666819)],[23,31,55,63]⟩ .empty .empty)) (.node 63 ⟨12,0,0,0,[(55,4825568922),(31,2285894464272)],[63]⟩ (.node 55 ⟨11,804261487,0,5629830409,[(23,1904912053560)],[55,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,10,11,15,23,31,55,63],13,63,-5778176206055,#[],[1,2,3,5,7,10,11,15,23,31,55],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,262144),(3,2),(5,16),(7,4),(15,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,2,7,23],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R06687

namespace NOTTKernel.R06688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,2,7,31],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003171806946,[],[[949137549756700000,0,0,1],[5091531369240000000,1,5],[5286344910000000,1,0],[5286344910000000,1,1],[5286344910000000,1,2],[5286344910000000,1,3],[5286344910000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 10 ⟨6,510739040397,0,3572001475833,[(2,1057268982)],[10,11,15,31,63]⟩ (.node 3 ⟨3,510739040397,0,3572001475833,[(2,1057268982),(1,1057268982)],[3,7,11,15,23,31,63]⟩ (.node 1 ⟨1,511267674888,0,3573587379306,[(0,528634491)],[1,3,5,7,11,15,23,31,63]⟩ (.node 0 ⟨0,511796309379,0,3574644648288,[],[0,1,2,3,5,7,10,11,15,23,31,63]⟩ .empty .empty) (.node 2 ⟨2,511267674888,0,3573587379306,[(0,9491904132058)],[2,3,7,10,11,15,23,31,63]⟩ .empty .empty)) (.node 7 ⟨5,510210405906,0,3569886937869,[(5,1585903473),(3,1585903473)],[7,15,23,31,63]⟩ (.node 5 ⟨4,510739040397,0,3572001475833,[(1,1057268982)],[5,7,15,23,31,63]⟩ .empty .empty) .empty)) (.node 23 ⟨9,509681771415,0,3567243765414,[(7,2114537964)],[23,31,63]⟩ (.node 15 ⟨8,509681771415,0,3567243765414,[(11,2114537964),(7,2114537964)],[15,31,63]⟩ (.node 11 ⟨7,510210405906,0,3569886937869,[(10,1585903473),(3,1585903473)],[11,15,31,63]⟩ .empty .empty) .empty) (.node 63 ⟨11,0,0,0,[(31,3054918821544)],[63]⟩ (.node 31 ⟨10,509153136924,0,3564071958468,[(23,2643172455),(15,2643172455)],[31,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,10,11,15,23,31,63],12,63,-6926163333206,#[],[1,2,3,5,7,10,11,15,23,31],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,64),(5,8),(7,3),(23,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,2,7,31],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R06688
