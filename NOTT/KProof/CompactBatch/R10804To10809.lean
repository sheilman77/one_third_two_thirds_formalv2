module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,1,4],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10080344998570,[],[[50000000000000000,7,1,2],[25160689997140000000,1,4],[2500000000000000000000,5,2,4],[160689997140000000,1,0],[160689997140000000,1,1],[160689997140000000,1,2],[160689997140000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨7,32137999428,0,176758996854,[(9,18776456999142),(3,48206999142)],[11,15,31]⟩ (.node 4 ⟨3,6307025998856,0,25260241994852,[(0,16068999714)],[4,5,7,13,15,20,21,23,29,31]⟩ (.node 1 ⟨1,6307025998856,0,19017491994852,[(0,16068999714)],[1,3,5,7,9,11,13,15,21,23,29,31]⟩ (.node 0 ⟨0,6323094998570,0,19049629994280,[],[0,1,3,4,5,7,9,11,13,15,20,21,23,29,31]⟩ .empty .empty) (.node 3 ⟨2,48206999142,0,241034995710,[(1,12517637999428)],[3,7,11,15,23,31]⟩ .empty .empty)) (.node 7 ⟨5,32137999428,0,176758996854,[(5,18776456999142),(3,48206999142)],[7,15,23,31]⟩ (.node 5 ⟨4,6290956999142,0,25212034995710,[(4,32137999428),(1,32137999428)],[5,7,13,15,21,23,29,31]⟩ .empty .empty) (.node 9 ⟨6,6290956999142,0,25212034995710,[(1,32137999428)],[9,11,13,15,29,31]⟩ .empty .empty))) (.node 21 ⟨11,6274887999428,0,31390508996854,[(20,48206999142),(5,48206999142)],[21,23,29,31]⟩ (.node 15 ⟨9,16068999714,0,96413998284,[(13,25035275998856),(11,64275998856),(7,64275998856)],[15,31]⟩ (.node 13 ⟨8,6274887999428,0,31390508996854,[(9,48206999142),(5,48206999142)],[13,15,29,31]⟩ .empty .empty) (.node 20 ⟨10,6290956999142,0,31454784995710,[(4,32137999428)],[20,21,23,29,31]⟩ .empty .empty)) (.node 29 ⟨13,6258818999714,0,37552913998284,[(21,64275998856),(13,64275998856)],[29,31]⟩ (.node 23 ⟨12,16068999714,0,96413998284,[(21,25035275998856),(7,64275998856)],[23,31]⟩ .empty .empty) (.node 31 ⟨14,0,0,0,[(29,31294094998570),(23,80344998570),(15,80344998570)],[31]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,9,11,13,15,20,21,23,29,31],15,31,-13543054203846,#[],[1,3,4,5,7,9,11,13,15,20,21,23,29],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,1087)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,1,4],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10804

namespace NOTTKernel.R10805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,1,5],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10074765087855,[],[[50000000000000000,7,1,2],[25149530175710000000,1,4],[2500000000000000000000,5,2,4],[149530175710000000,1,0],[149530175710000000,1,1],[149530175710000000,1,2],[149530175710000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨7,29906035142,0,164483193281,[(9,18773109052713),(3,44859052713)],[11,15,31]⟩ (.node 4 ⟨3,6302562070284,0,25240154316278,[(0,14953017571)],[4,5,7,13,15,21,23,29,31]⟩ (.node 1 ⟨1,6302562070284,0,18997404316278,[(0,14953017571)],[1,3,5,7,9,11,13,15,21,23,29,31]⟩ (.node 0 ⟨0,6317515087855,0,19027310351420,[],[0,1,3,4,5,7,9,11,13,15,21,23,29,31]⟩ .empty .empty) (.node 3 ⟨2,44859052713,0,224295263565,[(1,12515406035142)],[3,7,11,15,23,31]⟩ .empty .empty)) (.node 7 ⟨5,29906035142,0,164483193281,[(5,18773109052713),(3,44859052713)],[7,15,23,31]⟩ (.node 5 ⟨4,6287609052713,0,25195295263565,[(4,29906035142),(1,29906035142)],[5,7,13,15,21,23,29,31]⟩ .empty .empty) (.node 9 ⟨6,6287609052713,0,25195295263565,[(1,29906035142)],[9,11,13,15,29,31]⟩ .empty .empty))) (.node 23 ⟨11,14953017571,0,89718105426,[(21,25030812070284),(7,59812070284)],[23,31]⟩ (.node 15 ⟨9,14953017571,0,89718105426,[(13,25030812070284),(11,59812070284),(7,59812070284)],[15,31]⟩ (.node 13 ⟨8,6272656035142,0,31378233193281,[(9,44859052713),(5,44859052713)],[13,15,29,31]⟩ .empty .empty) (.node 21 ⟨10,6272656035142,0,31378233193281,[(5,44859052713)],[21,23,29,31]⟩ .empty .empty)) (.node 31 ⟨13,0,0,0,[(29,31288515087855),(23,74765087855),(15,74765087855)],[31]⟩ (.node 29 ⟨12,6257703017571,0,37546218105426,[(21,59812070284),(13,59812070284)],[29,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,9,11,13,15,21,23,29,31],14,31,-13518725793123,#[],[1,3,4,5,7,9,11,13,15,21,23,29],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,2175)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,1,5],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10805

namespace NOTTKernel.R10806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,1,7],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053173259440,[],[[50000000000000000,7,1,2],[25106346518880000000,1,4],[2500000000000000000000,5,2,4],[106346518880000000,1,0],[106346518880000000,1,1],[106346518880000000,1,2],[106346518880000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 9 ⟨6,6274653955664,0,25130519778320,[(1,21269303776)],[9,11,13,15,31]⟩ (.node 4 ⟨3,6285288607552,0,25162423733984,[(0,10634651888)],[4,5,7,13,15,23,31]⟩ (.node 1 ⟨1,6285288607552,0,18919673733984,[(0,10634651888)],[1,3,5,7,9,11,13,15,23,31]⟩ (.node 0 ⟨0,6295923259440,0,18940943037760,[],[0,1,3,4,5,7,9,11,13,15,23,31]⟩ .empty .empty) (.node 3 ⟨2,31903955664,0,159519778320,[(1,12506769303776)],[3,7,11,15,23,31]⟩ .empty .empty)) (.node 7 ⟨5,21269303776,0,116981170768,[(5,18760153955664),(3,31903955664)],[7,15,23,31]⟩ (.node 5 ⟨4,6274653955664,0,25130519778320,[(4,21269303776),(1,21269303776)],[5,7,13,15,23,31]⟩ .empty .empty) .empty)) (.node 15 ⟨9,10634651888,0,63807911328,[(13,25013538607552),(11,42538607552),(7,42538607552)],[15,31]⟩ (.node 13 ⟨8,6264019303776,0,31330731170768,[(9,31903955664),(5,31903955664)],[13,15,31]⟩ (.node 11 ⟨7,21269303776,0,116981170768,[(9,18760153955664),(3,31903955664)],[11,15,31]⟩ .empty .empty) .empty) (.node 31 ⟨11,0,0,0,[(23,53173259440),(15,53173259440)],[31]⟩ (.node 23 ⟨10,10634651888,0,63807911328,[(7,42538607552)],[23,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,9,11,13,15,23,31],12,31,-13424585421212,#[],[1,3,4,5,7,9,11,13,15,23],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,17407)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,1,7],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10806

namespace NOTTKernel.R10807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,1,9],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062365013185,[],[[31944252805500000,7,1,2],[353261080687800000,4,2,3],[16489549589230000000,1,4],[1636481956286000000000,5,3,4],[124730026370000000,1,0],[124730026370000000,1,1],[124730026370000000,1,2],[124730026370000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨7,620305598342,0,3114000994347,[(9,12002618060001),(3,30000525213)],[11,15,27,31]⟩ (.node 4 ⟨3,2142162843985,0,10484780576675,[(0,607832595705)],[4,5,7,13,15,29,31]⟩ (.node 1 ⟨1,4631178460080,0,14558787333998,[(0,-1881183020390)],[1,3,5,7,9,11,13,15,25,27,29,31]⟩ (.node 0 ⟨0,2749995439690,0,10796421293218,[],[0,1,3,4,5,7,9,11,13,15,25,27,29,31]⟩ .empty .empty) (.node 3 ⟨2,630305773413,0,2556169273997,[(1,8001745373334)],[3,7,11,15,27,31]⟩ .empty .empty)) (.node 7 ⟨5,22473177708,0,124838891177,[(5,12002618060001),(3,1823497787115)],[7,15,31]⟩ (.node 5 ⟨4,4023345864375,0,16128329637845,[(4,-3762366040780),(1,1215665191410)],[5,7,13,15,29,31]⟩ .empty .empty) (.node 9 ⟨6,4621178285009,0,19117491741015,[(1,20000350142)],[9,11,13,15,25,27,29,31]⟩ .empty .empty))) (.node 27 ⟨11,607832595705,0,3646995574230,[(25,16003490746668),(11,49892010548)],[27,31]⟩ (.node 15 ⟨9,12473002637,0,74838015822,[(13,16003490746668),(11,2431330382820),(7,40000700284)],[15,31]⟩ (.node 13 ⟨8,4013345689304,0,20079201449157,[(9,1823497787115),(5,30000525213)],[13,15,29,31]⟩ .empty .empty) (.node 25 ⟨10,4608705282372,0,23651359007565,[(9,37419007911)],[25,27,29,31]⟩ .empty .empty)) (.node 31 ⟨13,0,0,0,[(29,20004363433335),(27,3039162978525),(15,62365013185)],[31]⟩ (.node 29 ⟨12,4000872686667,0,24005236120002,[(25,2431330382820),(13,49892010548)],[29,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,9,11,13,15,25,27,29,31],14,31,-7576482798580,#[],[1,3,4,5,7,9,11,13,15,25,27,29],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,1,9],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10807

namespace NOTTKernel.R10808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,1,11],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10050852736689,[],[[32579450808400000,7,1,2],[349963920018700000,4,2,3],[16313784068240000000,1,4],[1621207859486000000000,5,3,4],[101705473380000000,1,0],[101705473380000000,1,1],[101705473380000000,1,2],[101705473380000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 9 ⟨6,4594686825816,0,18905726798398,[(1,15441599792)],[9,11,13,15,27,31]⟩ (.node 4 ⟨3,2229958179332,0,10813705657822,[(0,506638400458)],[4,5,7,13,15,31]⟩ (.node 1 ⟨1,4602407625712,0,14359814519400,[(0,-1865811045922)],[1,3,5,7,9,11,13,15,27,31]⟩ (.node 0 ⟨0,2736596579790,0,10628192427556,[],[0,1,3,4,5,7,9,11,13,15,27,31]⟩ .empty .empty) (.node 3 ⟨2,524529747692,0,2126180885340,[(1,8155755756040)],[3,7,11,15,27,31]⟩ .empty .empty)) (.node 7 ⟨5,17891347234,0,99627283508,[(5,12233633634060),(3,1519915201374)],[7,15,31]⟩ (.node 5 ⟨4,4095769225254,0,16411138795588,[(4,-3731622091844),(1,1013276800916)],[5,7,13,15,31]⟩ .empty .empty) .empty)) (.node 15 ⟨9,10170547338,0,61023284028,[(13,16311511512080),(11,2026553601832),(7,30883199584)],[15,31]⟩ (.node 13 ⟨8,4088048425358,0,20450412674128,[(9,1519915201374),(5,23162399688)],[13,15,31]⟩ (.node 11 ⟨7,516808947796,0,2594215286318,[(9,12233633634060),(3,23162399688)],[11,15,27,31]⟩ .empty .empty) .empty) (.node 31 ⟨11,0,0,0,[(27,2533192002290),(15,50852736690)],[31]⟩ (.node 27 ⟨10,506638400458,0,3039830402748,[(11,40682189352)],[27,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,9,11,13,15,27,31],12,31,-7407575879377,#[],[1,3,4,5,7,9,11,13,15,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,1,11],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10808

namespace NOTTKernel.R10809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,1,13],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10071417141430,[],[[50000000000000000,7,1,2],[25142834282860000000,1,4],[2500000000000000000000,5,2,4],[142834282860000000,1,0],[142834282860000000,1,1],[142834282860000000,1,2],[142834282860000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 9 ⟨6,6285600284858,0,25185251424290,[(1,28566856572)],[9,11,13,15,29,31]⟩ (.node 4 ⟨3,6299883713144,0,25228101709148,[(0,14283428286)],[4,5,7,13,15,29,31]⟩ (.node 1 ⟨1,6299883713144,0,18985351709148,[(0,14283428286)],[1,3,5,7,9,11,13,15,29,31]⟩ (.node 0 ⟨0,6314167141430,0,19013918565720,[],[0,1,3,4,5,7,9,11,13,15,29,31]⟩ .empty .empty) (.node 3 ⟨2,42850284858,0,214251424290,[(1,12514066856572)],[3,7,11,15,31]⟩ .empty .empty)) (.node 7 ⟨5,28566856572,0,157117711146,[(5,18771100284858),(3,42850284858)],[7,15,31]⟩ (.node 5 ⟨4,6285600284858,0,25185251424290,[(4,28566856572),(1,28566856572)],[5,7,13,15,29,31]⟩ .empty .empty) .empty)) (.node 15 ⟨9,14283428286,0,85700569716,[(13,25028133713144),(11,57133713144),(7,57133713144)],[15,31]⟩ (.node 13 ⟨8,6271316856572,0,31370867711146,[(9,42850284858),(5,42850284858)],[13,15,29,31]⟩ (.node 11 ⟨7,28566856572,0,157117711146,[(9,18771100284858),(3,42850284858)],[11,15,31]⟩ .empty .empty) .empty) (.node 31 ⟨11,0,0,0,[(29,31285167141430),(15,71417141430)],[31]⟩ (.node 29 ⟨10,6257033428286,0,37542200569716,[(13,57133713144)],[29,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,9,11,13,15,29,31],12,31,-13504128746707,#[],[1,3,4,5,7,9,11,13,15,29],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,2175)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,1,13],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10809
