module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R01255
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,13,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010422538673,[],[[27060337171800000,7,2,3],[2706033717180000000000,5,3,5],[824134868721000000000,5,5,6],[1881898848460000,12,1,3],[94094942423000000000,25,6,20,157],[14889340960000000,1,0],[14889340960000000,1,1],[14889340960000000,1,2],[14889340960000000,1,3],[14889340960000000,1,4],[14889340960000000,1,5],[14889340960000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,32,[]⟩,⟨3,17,[]⟩,⟨5,25,[]⟩,⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,13,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01255
