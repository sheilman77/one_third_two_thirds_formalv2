module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10550
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,7,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10070428649683,[],[[50000000000000000,7,4,5],[25100612356690000000,1,6],[2500000000000000000000,5,5,6],[100612356690000000,1,0],[100612356690000000,1,1],[100612356690000000,1,2],[100612356690000000,1,3],[100612356690000000,1,4],[100612356690000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,7,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10550

namespace NOTTKernel.R10551
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,7,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055555554446,[],[[50000000000000000,8,4,5],[25079365077780000000,1,6],[2500000000000000000000,5,5,6],[79365077780000000,1,0],[79365077780000000,1,1],[79365077780000000,1,2],[79365077780000000,1,3],[79365077780000000,1,4],[79365077780000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,7,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10551
