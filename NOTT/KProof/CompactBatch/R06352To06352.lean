module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06352
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,15,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003188408686,[],[[344736188568300000,0,1,2],[613414032473600000,0,2,3],[11731184425600000,0,4,5],[370922515400000000,1,6],[264549180741000000,27,7958],[4554869550000000,1,0],[4554869550000000,1,1],[4554869550000000,1,2],[4554869550000000,1,3],[4554869550000000,1,4],[4554869550000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,47,[]⟩,⟨3,23,[]⟩,⟨5,18,[]⟩,⟨7,10,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,15,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06352
