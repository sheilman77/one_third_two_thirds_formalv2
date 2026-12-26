module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10876
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,0,31],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10124999999998,[],[[126486435102700000,3,2,3,2],[26093642757200000,4,3,4],[41162208106280000,7,3,4],[28411854417300000000,1,5],[1537626302376000000000,5,4,5],[208333333330000000,1,0],[208333333330000000,1,1],[208333333330000000,1,2],[208333333330000000,1,3],[208333333330000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,0,31],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10876
