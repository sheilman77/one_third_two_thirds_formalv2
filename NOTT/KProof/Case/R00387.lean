module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R00387
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,3],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1700596476838000000000,17010466675076647057089336,[1,1,1,2,2],[[1139155534723945093646223800000,0,0,1],[156924486926251668933236000000000,10,0],[1004784688994800000,24,2,1214711769170000,5057019196788647],[15006355661158845220580000000,1,0],[15006355661158845220580000000,1,1],[15006355661158845220580000000,1,2],[1,33,0,1,156924486926251668933236000000000],[1,34,0,1,4236961147008795061197372000000000],[1,33,1,1,156924486926251668933236000000000],[1,34,1,0,156924486926251668933236000000000],[1,33,2,1,156924486926251668933236000000000],[1,34,2,0,156924486926251668933236000000000],[1,33,3,1,313848973852503337866472000000000],[1,34,3,0,156924486926251668933236000000000],[1,33,7,1,313848973852503337866472000000000],[1,34,7,0,156924486926251668933236000000000]]⟩

noncomputable def catalog : SiteCache.Index := (.node 2 ⟨2,719468183664,92276144907,2876990317465,[(0,6699447010492)],[2,3,7]⟩ (.node 1 ⟨1,719468183664,92276144907,2876990317465,[(0,882417191)],[1,3,7]⟩ (.node 0 ⟨0,720350600855,-2491455912509,2878755151847,[],[0,1,2,3,7]⟩ .empty .empty) .empty) (.node 7 ⟨4,0,92276144907,0,[(3,2155757299419)],[7]⟩ (.node 3 ⟨3,718585766473,92276144907,2874343065892,[(2,1764834382),(1,1764834382)],[3,7]⟩ .empty .empty) .empty))
noncomputable def view : Image := ⟨[0,1,2,3,7],5,7,-5232107689839,#[],[0,1,2,3],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(0,4),(1,5)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,3],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00387
