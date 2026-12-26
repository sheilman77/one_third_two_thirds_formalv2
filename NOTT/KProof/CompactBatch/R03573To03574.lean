module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03573
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,13,61],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012050308865,[],[[229174660777600000,4,1,2],[38541266961120000,7,2,3],[1509413031557000000000,5,3,5],[23464351372500000000,1,6],[17214726950000000,1,0],[17214726950000000,1,1],[17214726950000000,1,2],[17214726950000000,1,3],[17214726950000000,1,4],[17214726950000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,48,[]⟩,⟨3,20,[]⟩,⟨5,16,[]⟩,⟨7,10,[]⟩,⟨9,0,[]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨21,4,[]⟩,⟨23,4,[]⟩,⟨29,0,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨125,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,13,61],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03573

namespace NOTTKernel.R03574
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,13,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018262583233,[],[[340235481558300000,4,1,2],[31952903688330000,7,2,3],[5095032342760000000,1,6],[2688396075019000000,27,7958],[207064446750000000,21],[26089404620000000,1,0],[26089404620000000,1,1],[26089404620000000,1,2],[26089404620000000,1,3],[26089404620000000,1,4],[26089404620000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,50,[]⟩,⟨3,16,[]⟩,⟨5,22,[]⟩,⟨7,6,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨21,6,[]⟩,⟨23,1,[]⟩,⟨29,1,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,13,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03574
