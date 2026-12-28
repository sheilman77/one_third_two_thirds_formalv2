module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,2],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006066664668,[],[[909090909090900000,0,0,1],[9111131306470000000,1,2],[20222215560000000,1,0],[20222215560000000,1,1]]⟩

noncomputable def catalog : SiteCache.Index := (.node 3 ⟨3,911113130647,0,3644452522588,[(2,4044443112),(1,4044443112)],[3,7]⟩ (.node 1 ⟨1,913135352203,0,3650519187256,[(0,2022221556)],[1,3,7]⟩ (.node 0 ⟨0,915157573759,0,3654563630368,[],[0,1,2,3,6,7]⟩ .empty .empty) (.node 2 ⟨2,913135352203,0,2741428278165,[(0,9092931312465)],[2,3,6,7]⟩ .empty .empty)) (.node 7 ⟨5,0,0,0,[(6,6066664668),(3,2733339391941)],[7]⟩ (.node 6 ⟨4,2022221556,0,8088886224,[(2,1822226261294)],[6,7]⟩ .empty .empty) .empty))
noncomputable def view : Image := ⟨[0,1,2,3,6,7],6,7,-7017656730564,#[],[1,2,3,6],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,11)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,2],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10782
