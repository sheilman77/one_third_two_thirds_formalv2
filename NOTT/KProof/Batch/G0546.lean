module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R07527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,7,31],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003083027328,[],[[475416497358800000,0,1,2],[485574969524600000,0,3,4],[3905991690540000000,1,5],[5138378880000000,1,0],[5138378880000000,1,1],[5138378880000000,1,2],[5138378880000000,1,3],[5138378880000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,391626844830,0,2739846400146,[(5,1541513664),(3,1541513664)],[7,15,23,31,63]⟩ (.node 2 ⟨2,392654520606,0,2743443265362,[(0,513837888)],[2,3,7,15,23,31,63]⟩ (.node 1 ⟨1,392654520606,0,2743443265362,[(0,513837888)],[1,3,5,7,13,15,23,31,63]⟩ (.node 0 ⟨0,393168358494,0,2744470941138,[],[0,1,2,3,5,7,13,15,23,31,63]⟩ .empty .empty) .empty) (.node 5 ⟨4,392140682718,0,2741901751698,[(1,4755192649364)],[5,7,13,15,23,31,63]⟩ (.node 3 ⟨3,392140682718,0,2741901751698,[(2,1027675776),(1,1027675776)],[3,7,15,23,31,63]⟩ .empty .empty) .empty)) (.node 23 ⟨8,391113006942,0,2737277210706,[(7,4857805046798)],[23,31,63]⟩ (.node 15 ⟨7,391113006942,0,2737277210706,[(13,2055351552),(7,2055351552)],[15,31,63]⟩ (.node 13 ⟨6,391626844830,0,2739846400146,[(5,1541513664)],[13,15,31,63]⟩ .empty .empty) .empty) (.node 63 ⟨10,0,0,0,[(31,2343595014324)],[63]⟩ (.node 31 ⟨9,390599169054,0,2734194183378,[(23,2569189440),(15,2569189440)],[31,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,63],11,63,-6092840085189,#[],[1,2,3,5,7,13,15,23,31],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,16),(2,384),(3,16),(7,4),(15,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,7,31],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07527
