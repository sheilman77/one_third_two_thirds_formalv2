module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00591
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,2,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10064354533789,[],[[25000000000000000,7,4,5],[2500000000000000000000,5,5,6],[1802745066118000,12,2,5],[697254933882000,12,3,5],[125000000000000000000,25,6,20,157],[91935048270000000,1,0],[91935048270000000,1,1],[91935048270000000,1,2],[91935048270000000,1,3],[91935048270000000,1,4],[91935048270000000,1,5],[91935048270000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,2,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00591
