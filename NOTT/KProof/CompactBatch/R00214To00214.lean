module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00214
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,5],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215889286697050904865304,[],[[35747294556594363469141300000,4,1,2],[9237155293480638807245800000,4,3,4],[3412970336676646532743850000,7,4,5],[348700200123200000,24,5,1214711769170000,7714446721778647],[1962529211751508108840000000,1,0],[1962529211751508108840000000,1,1],[1962529211751508108840000000,1,2],[1962529211751508108840000000,1,3],[1962529211751508108840000000,1,4],[1962529211751508108840000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,33,[]⟩,⟨1,10,[]⟩,⟨2,36,[1,18,30,32,34,35]⟩,⟨3,9,[8]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨9,2,[]⟩,⟨11,4,[3]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,2,[]⟩,⟨29,0,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,5],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00214
