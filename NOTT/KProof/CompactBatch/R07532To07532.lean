module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R07532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,15,5],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011968880646,[],[[164763109982300000,0,1,2],[299966776072300000,4,1,2],[110237790207000000000,5,0,2],[28914247839570000000,1,5],[23530333787310000,7,4,5],[19948134410000000,1,0],[19948134410000000,1,1],[19948134410000000,1,2],[19948134410000000,1,3],[19948134410000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,3478266043681,0,21407987667312,[(13,12880153548576),(7,7979253764)],[15,31,47,63]⟩ (.node 3 ⟨3,5879486329,0,7520436251345,[(2,8189161748),(1,6440076774288)],[3,7,15,31,39,47,63]⟩ (.node 1 ⟨1,3225917873473,0,17180551412777,[(0,4094580874)],[1,3,5,7,13,15,31,37,39,45,47,63]⟩ (.node 0 ⟨0,3230012454347,0,13972796768255,[],[0,1,2,3,5,7,13,15,31,37,39,45,47,63]⟩ .empty .empty) (.node 2 ⟨2,9974067203,0,7532719993967,[(0,3220038387144)],[2,3,7,15,31,39,47,63]⟩ .empty .empty)) (.node 7 ⟨5,3480260857122,0,21417961734517,[(5,9660115161432),(3,-10423144112379)],[7,15,31,39,47,63]⟩ (.node 5 ⟨4,6700299244266,0,34298115283093,[(1,-5301131641763)],[5,7,13,15,31,37,39,45,47,63]⟩ .empty .empty) (.node 13 ⟨6,6698304430825,0,37508179603032,[(5,5984440323)],[13,15,31,45,47,63]⟩ .empty .empty))) (.node 45 ⟨11,6159913025599,0,39899352792049,[(37,7979253764),(13,2153565620904)],[45,47,63]⟩ (.node 37 ⟨9,6161907839040,0,36691283285551,[(5,1615174215678)],[37,39,45,47,63]⟩ (.node 31 ⟨8,538391405226,0,3768739836582,[(15,14699373192275)],[31,63]⟩ .empty .empty) (.node 39 ⟨10,2941869451896,0,20591091349831,[(37,12880153548576),(7,2153565620904)],[39,47,63]⟩ .empty .empty)) (.node 63 ⟨13,0,0,0,[(47,17639247830730),(31,3230348431356)],[63]⟩ (.node 47 ⟨12,2939874638455,0,20579122469185,[(45,16100191935720),(39,9974067205),(15,2691957026130)],[47,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,31,37,39,45,47,63],14,63,-19433567135902,#[],[1,2,3,5,7,13,15,31,37,39,45,47],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,5),(2,56),(3,2),(7,3),(31,7)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,15,5],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07532
