module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03369
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,5,39],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057414882721,[],[[207873846117900000,4,1,2],[33057781813450000,7,4,5],[11062082187980000000,1,6],[1379826997063000000000,5,5,6],[654852588065000,12,3,5],[1482797679653000000,27,7958],[82021261030000000,1,0],[82021261030000000,1,1],[82021261030000000,1,2],[82021261030000000,1,3],[82021261030000000,1,4],[82021261030000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,23,[]⟩,⟨3,10,[]⟩,⟨5,16,[]⟩,⟨7,6,[]⟩,⟨9,10,[]⟩,⟨11,3,[]⟩,⟨13,6,[]⟩,⟨15,2,[]⟩,⟨21,12,[]⟩,⟨23,4,[]⟩,⟨29,4,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,5,39],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03369

namespace NOTTKernel.R03370
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,5,45],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055852047859,[],[[218656537642400000,4,1,2],[39067173117880000,7,4,5],[21945442404040000000,1,6],[1720151935363000000000,5,5,6],[79788639800000000,1,0],[79788639800000000,1,1],[79788639800000000,1,2],[79788639800000000,1,3],[79788639800000000,1,4],[79788639800000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,28,[]⟩,⟨3,13,[]⟩,⟨5,0,[]⟩,⟨7,4,[]⟩,⟨9,2,[]⟩,⟨11,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,7,[]⟩,⟨23,6,[]⟩,⟨29,0,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨125,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,5,45],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03370
