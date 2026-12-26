module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03372
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,5,53],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037941715988,[],[[215342290254500000,4,1,2],[68436761823200000,4,3,4],[35811047396120000,7,4,5],[26849341825810000000,1,6],[901590802172000000000,5,5,6],[54202451410000000,1,0],[54202451410000000,1,1],[54202451410000000,1,2],[54202451410000000,1,3],[54202451410000000,1,4],[54202451410000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,34,[]⟩,⟨3,17,[]⟩,⟨5,4,[]⟩,⟨7,6,[]⟩,⟨9,8,[]⟩,⟨11,6,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨21,6,[]⟩,⟨23,4,[]⟩,⟨29,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩,⟨125,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,5,53],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03372
