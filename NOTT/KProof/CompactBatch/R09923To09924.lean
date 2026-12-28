module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R09923
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,3,19],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009936151723,[],[[616325649331900000,0,3,4],[145840770714800000,4,1,2],[242611331215000000000,5,2,3],[110860340945700000,4,3,4],[10287770841490000000,1,5],[16560252870000000,1,0],[16560252870000000,1,1],[16560252870000000,1,2],[16560252870000000,1,3],[16560252870000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,2536028187,0,1043993253271,[(13,5942117941224),(7,3793417726948)],[15,31,63]⟩ (.node 3 ⟨3,4827193364,0,2001512345716,[(2,-855667430436),(1,2971058970612)],[3,7,15,19,23,31,51,55,63]⟩ (.node 1 ⟨1,1490356678670,0,6458100801634,[(0,-347127387009)],[1,3,5,7,13,15,19,23,31,51,55,63]⟩ (.node 0 ⟨0,1143229291661,0,3850482827092,[],[0,1,2,3,5,7,13,15,19,23,31,51,55,63]⟩ .empty .empty) (.node 2 ⟨2,-423006521854,0,1141017721916,[(0,1566235813515)],[2,3,7,15,19,23,31,51,55,63]⟩ .empty .empty)) (.node 7 ⟨5,950890459924,0,5785765411956,[(5,4456588455918),(3,-2838189799680)],[7,15,23,31,55,63]⟩ (.node 5 ⟨4,2436419945230,0,11727883353180,[(1,-1892126533120)],[5,7,13,15,23,31,55,63]⟩ .empty .empty) (.node 13 ⟨6,1488065513493,0,8471640679801,[(5,2845063295211)],[13,15,31,63]⟩ .empty .empty))) (.node 51 ⟨11,2291165177,0,962101422799,[(19,4115108336596)],[51,55,63]⟩ (.node 23 ⟨9,1977131515886,0,12811143527053,[(19,-3784253066240),(7,2058292269471)],[23,31,55,63]⟩ (.node 19 ⟨8,1031068249326,0,6105986843544,[(3,3084533325433)],[19,23,31,51,55,63]⟩ .empty .empty) (.node 31 ⟨10,1028777084149,0,7201439589043,[(23,4741772158685),(15,-5131205279810)],[31,63]⟩ .empty .empty)) (.node 63 ⟨13,0,0,0,[(55,5690126590422),(31,6172662504894)],[63]⟩ (.node 55 ⟨12,948354431737,0,6638481022159,[(51,-4730316332800),(23,5143885420745)],[55,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,51,55,63],14,63,-8666268769177,#[],[3,5,7,13,15,19,23,31,51,55],false,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,512),(5,32),(7,8),(13,2),(15,2),(19,3),(23,3),(31,3),(51,3),(55,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,3,19],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09923

namespace NOTTKernel.R09924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,3,23],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010073964108,[],[[727346799030200000,0,3,4],[115993050497900000,4,1,2],[53095077372500000,4,3,4],[7913667790840000000,1,5],[245962945928000000000,5,4,5],[16789940180000000,1,0],[16789940180000000,1,1],[16789940180000000,1,2],[16789940180000000,1,3],[16789940180000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 13 ⟨6,1508147439135,0,8632852190463,[(5,1713848952210)],[13,15,31,63]⟩ (.node 3 ⟨3,5532359175,0,2232238577190,[(2,-734760218002),(1,1922872555006)],[3,7,15,19,23,31,55,63]⟩ (.node 1 ⟨1,966968636678,0,5116547409699,[(0,-82763946745)],[1,3,5,7,13,15,19,23,31,55,63]⟩ (.node 0 ⟨0,884204689933,0,3622203129705,[],[0,1,2,3,5,7,13,15,19,23,31,55,63]⟩ .empty .empty) (.node 2 ⟨2,-361847749826,0,1491946000013,[(0,1246052439759)],[2,3,7,15,19,23,31,55,63]⟩ .empty .empty)) (.node 7 ⟨5,1117994145702,0,6682085723298,[(5,2884308832509),(3,-3337385359581)],[7,15,23,31,55,63]⟩ (.node 5 ⟨4,2079430423205,0,10527830833310,[(1,-2224923573054)],[5,7,13,15,23,31,55,63]⟩ .empty .empty) .empty)) (.node 31 ⟨10,545403833156,0,3817826832092,[(23,2856414920350),(15,6536642380)],[31,63]⟩ (.node 19 ⟨8,4225030699,0,1683215803877,[(3,7277389975730)],[19,23,31,55,63]⟩ (.node 15 ⟨7,546711161632,0,3825670802948,[(13,3845745110012),(7,2285131936280)],[15,31,63]⟩ .empty .empty) (.node 23 ⟨9,1116686817226,0,7245524736512,[(19,-4449847146108),(7,7278697304206)],[23,31,55,63]⟩ .empty .empty)) (.node 63 ⟨12,0,0,0,[(55,3427697904420),(31,3272422998936)],[63]⟩ (.node 55 ⟨11,571282984070,0,3998980888490,[(23,2727019165780)],[55,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,55,63],13,63,-7630634112737,#[],[3,5,7,13,15,19,23,31,55],false,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,16),(5,2),(7,9),(13,9),(15,5),(19,3),(23,3),(31,3),(55,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,3,23],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09924
