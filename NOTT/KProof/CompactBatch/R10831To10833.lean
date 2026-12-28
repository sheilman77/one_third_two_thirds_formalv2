module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10831
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,3,3,19],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006869482441,[],[[69132639118000000,0,2,3],[51849479338500000,0,3,4],[26475232850610000,8,1,2],[247165199647100000,4,2,3],[18355017669520000,7,3,4],[9484272025270000000,1,5],[888219478165000000000,5,4,5],[11449137400000000,1,0],[11449137400000000,1,1],[11449137400000000,1,2],[11449137400000000,1,3],[11449137400000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 19 ⟨8,66562528595,0,340312360948,[(3,344741102739)],[19,23,27,31,51,55,59,63]⟩ (.node 5 ⟨4,1127733232336,0,4576865222406,[(4,2289827480),(1,10419780986)],[5,7,15,23,31,55,63]⟩ (.node 3 ⟨2,8644631713,0,100510819914,[(1,2248596982232)],[3,7,11,15,19,23,27,31,51,55,59,63]⟩ (.node 1 ⟨1,1132943122829,0,3473406293262,[(0,1144913740)],[1,3,5,7,11,15,19,23,27,31,51,55,59,63]⟩ (.node 0 ⟨0,1134088036569,0,3475696120742,[],[0,1,3,4,5,7,11,15,19,23,27,31,51,55,59,63]⟩ .empty .empty) .empty) (.node 4 ⟨3,1128878146076,0,4580299963626,[(0,5209890493)],[4,5,7,15,23,31,55,63]⟩ .empty .empty)) (.node 11 ⟨6,7499717973,0,99996141707,[(3,694761132400)],[11,15,27,31,59,63]⟩ (.node 7 ⟨5,3434741220,0,79671257942,[(5,3372895473348),(3,15629671479)],[7,15,23,31,55,63]⟩ .empty .empty) (.node 15 ⟨7,2289827480,0,73946689242,[(11,20839561972),(7,4579654960)],[15,31,63]⟩ .empty .empty))) (.node 51 ⟨12,6354804233,0,39273739138,[(19,240830897448)],[51,55,59,63]⟩ (.node 27 ⟨10,65417614855,0,397715579623,[(19,695906046140),(11,-231671587528)],[27,31,59,63]⟩ (.node 23 ⟨9,61352638102,0,369260742352,[(19,20839561972),(7,286823205857)],[23,31,55,63]⟩ .empty .empty) (.node 31 ⟨11,60207724362,0,421454070534,[(27,26049452465),(23,5724568700),(15,-289589484410)],[31,63]⟩ .empty .empty)) (.node 59 ⟨14,5209890493,0,36469233451,[(51,697050959880),(27,301038621810)],[59,63]⟩ (.node 55 ⟨13,1144913740,0,8014396180,[(51,26049452465),(23,301038621810)],[55,63]⟩ .empty .empty) (.node 63 ⟨15,0,0,0,[(59,31259342958),(55,6869482440),(31,361246346172)],[63]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,11,15,19,23,27,31,51,55,59,63],16,63,-2757308213814,#[],[1,3,4,5,7,11,15,19,23,27,31,51,55,59],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,8)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,3,3,19],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10831

namespace NOTTKernel.R10832
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,3,3,23],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007435388419,[],[[74148507493300000,0,2,3],[33301658786800000,0,3,4],[26727904039070000,8,1,2],[249650234165400000,4,2,3],[18781027958190000,7,3,4],[9402906293130000000,1,5],[939051397910000000000,5,4,5],[12392314030000000,1,0],[12392314030000000,1,1],[12392314030000000,1,2],[12392314030000000,1,3],[12392314030000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,2478462807,0,16110008245,[(11,26786158488),(7,125550023764)],[15,31,63]⟩ (.node 4 ⟨3,1121535617177,0,4522486900263,[(0,6696539622)],[4,5,7,15,23,31,55,63]⟩ (.node 1 ⟨1,1126992925396,0,3459124947516,[(0,1239231403)],[1,3,5,7,11,15,19,23,27,31,55,63]⟩ (.node 0 ⟨0,1128232156799,0,3461603410322,[],[0,1,3,4,5,7,11,15,19,23,27,31,55,63]⟩ .empty .empty) (.node 3 ⟨2,40562508370,0,199833696438,[(1,2172860834052)],[3,7,11,15,19,23,27,31,55,63]⟩ .empty .empty)) (.node 7 ⟨5,33865968748,0,173047537950,[(5,3259291251078),(3,20089618866)],[7,15,23,31,55,63]⟩ (.node 5 ⟨4,1120296385774,0,4518769206054,[(4,2478462806),(1,13393079244)],[5,7,15,23,31,55,63]⟩ .empty .empty) (.node 11 ⟨6,9175002429,0,49592706355,[(3,835647592756)],[11,15,27,31,63]⟩ .empty .empty))) (.node 31 ⟨11,1239231403,0,8674619821,[(27,33482698110),(23,156937529705),(15,6196157020)],[31,63]⟩ (.node 23 ⟨9,32626737344,0,196999655467,[(19,26786158488),(7,337973513484)],[23,31,55,63]⟩ (.node 19 ⟨8,39323276966,0,230482353577,[(3,336734282080)],[19,23,27,31,55,63]⟩ .empty .empty) (.node 27 ⟨10,7935771025,0,48853857553,[(19,867035098697),(11,4956925616)],[27,31,63]⟩ .empty .empty)) (.node 63 ⟨13,0,0,0,[(55,188325035646),(31,7435388418)],[63]⟩ (.node 55 ⟨12,31387505941,0,219712541587,[(23,6196157015)],[55,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,11,15,19,23,27,31,55,63],14,63,-2601080544374,#[],[1,3,4,5,7,11,15,19,23,27,31,55],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,9)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,3,3,23],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10832

namespace NOTTKernel.R10833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,3,3,27],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006822669048,[],[[27132773766400000,0,2,3],[7571203513600000,0,3,4],[28335205336220000,8,1,2],[272771258035000000,4,2,3],[20458635566140000,7,3,4],[10243025164640000000,1,5],[1022698151658000000000,5,4,5],[11371115080000000,1,0],[11371115080000000,1,1],[11371115080000000,1,2],[11371115080000000,1,3],[11371115080000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,2274223016,0,15249702902,[(11,375626536340),(7,105459802468)],[15,31,63]⟩ (.node 4 ⟨3,1134658915766,0,4570016313011,[(0,93906634085)],[4,5,7,15,23,31,63]⟩ (.node 1 ⟨1,1227428438343,0,3837348884202,[(0,1137111508)],[1,3,5,7,11,15,19,23,27,31,59,63]⟩ (.node 0 ⟨0,1228565549851,0,3839623107218,[],[0,1,3,4,5,7,11,15,19,23,27,31,59,63]⟩ .empty .empty) (.node 3 ⟨2,122545807718,0,522700992327,[(1,2209765261250)],[3,7,11,15,19,23,27,31,59,63]⟩ .empty .empty)) (.node 7 ⟨5,28639173633,0,147074455987,[(5,3314647891875),(3,281719902255)],[7,15,23,31,63]⟩ (.node 5 ⟨4,1133521804258,0,4566604978487,[(4,2274223016),(1,187813268170)],[5,7,15,23,31,63]⟩ .empty .empty) (.node 11 ⟨6,96180857101,0,484782873327,[(3,350422589515)],[11,15,27,31,59,63]⟩ .empty .empty))) (.node 31 ⟨11,1604364806,0,11230553642,[(27,469533170425),(23,131824753085),(15,3349291050)],[31,63]⟩ (.node 23 ⟨9,27969315423,0,169420257344,[(19,375626536340),(7,78391467976)],[23,31,63]⟩ (.node 19 ⟨8,121875949508,0,638953427769,[(3,77721609766)],[19,23,27,31,59,63]⟩ .empty .empty) (.node 27 ⟨10,95510998891,0,574670358152,[(19,376787540132),(11,2679432840)],[27,31,59,63]⟩ .empty .empty)) (.node 63 ⟨13,0,0,0,[(59,563439804510),(31,9626188836)],[63]⟩ (.node 59 ⟨12,93906634085,0,657346438595,[(27,8021824030)],[59,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,11,15,19,23,27,31,59,63],14,63,-2641691487254,#[],[1,3,4,5,7,11,15,19,23,27,31,59],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,3,3,27],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10833
