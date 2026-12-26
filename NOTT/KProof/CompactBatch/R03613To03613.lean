module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03613
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,29,9],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016042958161,[],[[264424663613400000,4,1,2],[26442466361340000,7,2,3],[26465384873000000000,1,6],[20672600915970000,7,5,6],[22918511660000000,1,0],[22918511660000000,1,1],[22918511660000000,1,2],[22918511660000000,1,3],[22918511660000000,1,4],[22918511660000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,79,[1,46,48,65,77,78]⟩,⟨3,18,[17]⟩,⟨5,12,[]⟩,⟨7,7,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,2,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨125,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,29,9],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03613
