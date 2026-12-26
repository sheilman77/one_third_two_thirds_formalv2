module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R02227
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,3,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030377930898,[],[[14350875849540000,7,2,3],[179812568989400000,4,3,4],[33833933625760000,7,4,5],[18024653943080000000,1,6],[1585267672682000000000,5,5,6],[43397044140000000,1,0],[43397044140000000,1,1],[43397044140000000,1,2],[43397044140000000,1,3],[43397044140000000,1,4],[43397044140000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,2,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨19,2,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,3,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02227
