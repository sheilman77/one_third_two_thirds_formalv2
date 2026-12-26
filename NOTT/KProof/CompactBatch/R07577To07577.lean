module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07577
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,15,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006350250354,[],[[526689019299300000,0,0,1],[9718065278680000,7,0,1],[9199337009510000,7,3,4],[103510127837400000,3,4,5,4],[8344617719460000,7,5,6],[48590326393400000000,25,6,20,157],[9071786220000000,1,0],[9071786220000000,1,1],[9071786220000000,1,2],[9071786220000000,1,3],[9071786220000000,1,4],[9071786220000000,1,5],[9071786220000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,11,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,3,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,15,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07577
