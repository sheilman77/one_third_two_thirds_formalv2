module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10549
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,7,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10076380554446,[],[[50000000000000000,7,4,5],[25109115077780000000,1,6],[2500000000000000000000,5,5,6],[109115077780000000,1,0],[109115077780000000,1,1],[109115077780000000,1,2],[109115077780000000,1,3],[109115077780000000,1,4],[109115077780000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,7,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10549
