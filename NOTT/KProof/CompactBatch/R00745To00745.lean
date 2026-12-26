module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00745
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,2,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10044696427048,[],[[147126338115800000,4,1,2],[285758758707700000,4,4,5],[1369368552023000000000,5,5,6],[1511797066169000,12,3,5],[139499170678650000000,25,6,20,157],[63852038640000000,1,0],[63852038640000000,1,1],[63852038640000000,1,2],[63852038640000000,1,3],[63852038640000000,1,4],[63852038640000000,1,5],[63852038640000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,18,[]⟩,⟨2,3,[]⟩,⟨3,6,[]⟩,⟨5,12,[]⟩,⟨7,4,[]⟩,⟨9,13,[]⟩,⟨11,3,[]⟩,⟨13,6,[]⟩,⟨15,2,[]⟩,⟨21,12,[]⟩,⟨23,2,[]⟩,⟨29,4,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,2,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00745
