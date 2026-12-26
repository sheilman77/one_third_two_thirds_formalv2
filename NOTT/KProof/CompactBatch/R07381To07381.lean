module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07381
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,31,11],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002927423771,[],[[831491349149100000,0,0,1],[54338266706200000,0,5,6],[4358544599480000,7,0,1],[2699949215500000,7,5,6],[21792722997400000000,25,6,20,157],[4182033960000000,1,0],[4182033960000000,1,1],[4182033960000000,1,2],[4182033960000000,1,3],[4182033960000000,1,4],[4182033960000000,1,5],[4182033960000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,64,[1,43,63]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,12,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,31,11],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07381
