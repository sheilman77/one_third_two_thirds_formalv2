module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10835
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,3,4],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048156217160,[],[[50000000000000000,7,1,2],[26797359771600000000,1,4],[2329895266272000000000,5,2,4],[96312434320000000,1,0],[96312434320000000,1,1],[96312434320000000,1,2],[96312434320000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,5,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨20,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,3,4],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10835
