module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09792
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,3,19],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005628406238,[],[[273965426925100000,0,1,2],[671031953902600000,0,3,4],[5508302497570000000,1,6],[8040580340000000,1,0],[8040580340000000,1,1],[8040580340000000,1,2],[8040580340000000,1,3],[8040580340000000,1,4],[8040580340000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,33,[]⟩,⟨5,23,[]⟩,⟨7,12,[]⟩,⟨13,21,[1,2,7,13,14]⟩,⟨15,9,[1,2]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,8,[]⟩,⟨39,4,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,3,19],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09792

namespace NOTTKernel.R09793
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,3,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005868467262,[],[[860819294125300000,0,3,4],[72245370295700000,4,1,2],[6701917082560000000,1,6],[8383524660000000,1,0],[8383524660000000,1,1],[8383524660000000,1,2],[8383524660000000,1,3],[8383524660000000,1,4],[8383524660000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,38,[28]⟩,⟨5,23,[]⟩,⟨7,12,[]⟩,⟨13,17,[1,3,9,10]⟩,⟨15,9,[1,2]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,8,[]⟩,⟨39,4,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,3,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09793
