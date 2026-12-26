module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00270
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,2],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215818642289016917765330,[],[[85981203691880818946817500000,0,0,1],[1316681867907270539851440000,7,0,1],[915633586697377025615370000,7,3,4],[108394592143200000,24,4,1214711769170000,6827272709332647],[2213746238033835530660000000,1,0],[2213746238033835530660000000,1,1],[2213746238033835530660000000,1,2],[2213746238033835530660000000,1,3],[2213746238033835530660000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,14,[]⟩,⟨1,23,[1,10,19,22]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,7,[6]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,1,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,2],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00270
