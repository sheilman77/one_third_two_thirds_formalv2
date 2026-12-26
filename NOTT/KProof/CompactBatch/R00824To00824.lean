module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00824
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,15,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008309784546,[],[[213911783557900000,0,1,2],[128468334342600000,4,1,2],[30485218359490000,7,2,3],[1763838492523000000000,5,3,5],[479155149097000000000,5,5,6],[64234167171300000000,25,6,20,157],[11871120780000000,1,0],[11871120780000000,1,1],[11871120780000000,1,2],[11871120780000000,1,3],[11871120780000000,1,4],[11871120780000000,1,5],[11871120780000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,40,[]⟩,⟨3,17,[]⟩,⟨5,13,[]⟩,⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,3,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,15,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00824
