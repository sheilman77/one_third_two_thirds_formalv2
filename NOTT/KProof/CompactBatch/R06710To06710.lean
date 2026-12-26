module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06710
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,5,47],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005899654005,[],[[263793473746800000,0,2,3],[131816139659800000,0,4,5],[87619700445800000,4,2,3],[18479719736640000,7,3,4],[172256895382500000,4,4,5],[9382865771700000000,1,6],[659722164532000000000,5,5,6],[8428077150000000,1,0],[8428077150000000,1,1],[8428077150000000,1,2],[8428077150000000,1,3],[8428077150000000,1,4],[8428077150000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,6,[]⟩,⟨11,12,[]⟩,⟨15,4,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,5,47],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06710
