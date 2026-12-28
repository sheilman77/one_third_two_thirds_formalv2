module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,0],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215805362359067660514240,[],[[5753897853962966098141710000,8,2,3],[526315789473700000,24,3,1214711769170000,5941344852818647],[2733982972669151285600000000,1,0],[2733982972669151285600000000,1,1],[2733982972669151285600000000,1,2],[2733982972669151285600000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 8 ⟨4,4743594282303,0,23711219234475,[(0,528566515154)],[8,9,11,15]⟩ (.node 3 ⟨2,5267659346097,0,21599203899542,[(1,4501451360)],[3,7,11,15]⟩ (.node 1 ⟨1,5269910071777,0,21605956076582,[(0,2250725680)],[1,3,7,9,11,15]⟩ (.node 0 ⟨0,5272160797457,0,21610457527942,[],[0,1,3,7,8,9,11,15]⟩ .empty .empty) .empty) (.node 7 ⟨3,528566515154,0,2642832575770,[(3,14217278492829)],[7,15]⟩ .empty .empty)) (.node 11 ⟨6,4739092830943,0,23695464154715,[(9,6752177040),(3,1585699545462)],[11,15]⟩ (.node 9 ⟨5,4741343556623,0,23704467057435,[(8,4501451360),(1,1057133030308)],[9,11,15]⟩ .empty .empty) (.node 15 ⟨7,0,0,0,[(11,18956371323772),(7,2114266060616)],[15]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,8,9,11,15],8,15,-17908125309353,#[],[0,1,3,7,8,9,11],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(7,7)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,0],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10984

namespace NOTTKernel.R10985
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,0,1],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005928655261,[],[[446064803734300000,0,2,3],[487907341372500000,0,3,4],[819702265940000,8,2,3],[5031361338810000000,1,4],[7635791951000000,4,3,4],[11857310520000000,1,0],[11857310520000000,1,1],[11857310520000000,1,2],[11857310520000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,432337070911,0,2594022425466,[(11,332623830584),(7,4529122032)],[15,31]⟩ (.node 7 ⟨3,433469351419,0,2599683828006,[(3,249467872938)],[7,15,23,31]⟩ (.node 1 ⟨1,517811040117,0,2935864851746,[(0,-4373125489)],[1,3,7,9,11,15,17,19,23,25,27,31]⟩ (.node 0 ⟨0,513437914628,0,2927118600768,[],[0,1,3,7,8,9,11,15,17,19,23,25,27,31]⟩ .empty .empty) (.node 3 ⟨2,516625309065,0,2932307658590,[(1,2371462104)],[3,7,11,15,19,23,27,31]⟩ .empty .empty)) (.node 9 ⟨5,516678759609,0,2234212684780,[(8,-8746250978),(1,4462912598359)],[9,11,15,25,27,31]⟩ (.node 8 ⟨4,512305634120,0,2221093308313,[(0,4461780317851)],[8,9,11,15,25,27,31]⟩ .empty .empty) (.node 11 ⟨6,515493028557,0,2660621100431,[(9,3557193156),(3,4464044878867)],[11,15,27,31]⟩ .empty .empty))) (.node 25 ⟨11,84341688698,0,504864401136,[(17,4464044878867),(9,1297011212733)],[25,27,31]⟩ (.node 19 ⟨9,84288238154,0,422573471278,[(17,3557193156),(3,6176084626458)],[19,23,27,31]⟩ (.node 17 ⟨8,85473969206,0,427316395486,[(1,5743747555547)],[17,19,23,25,27,31]⟩ .empty .empty) (.node 23 ⟨10,1132280508,0,6793683048,[(19,332623830584),(7,6608421697369)],[23,31]⟩ .empty .empty)) (.node 31 ⟨13,0,0,0,[(27,415779788230),(23,5661402540),(15,2161685354555)],[31]⟩ (.node 27 ⟨12,83155957646,0,498935745876,[(25,4742924208),(19,4465177159375),(11,1729348283644)],[27,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,8,9,11,15,17,19,23,25,27,31],14,31,-6169041726304,#[],[1,3,7,8,9,11,15,17,19,23,25,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,16),(3,4),(7,59),(17,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,0,1],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10985
