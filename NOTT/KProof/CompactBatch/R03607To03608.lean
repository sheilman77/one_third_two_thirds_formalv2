module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03607
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,21],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001360624050,[],[[337295818010800000,0,1,2],[282203027452300000,0,2,3],[343299409903400000,0,3,4],[3722442170100000000,1,5],[2267706750000000,1,0],[2267706750000000,1,1],[2267706750000000,1,2],[2267706750000000,1,3],[2267706750000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,29,[21,25]⟩,⟨3,17,[9,13]⟩,⟨5,4,[]⟩,⟨7,4,[]⟩,⟨9,4,[]⟩,⟨11,2,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,21],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03607

namespace NOTTKernel.R03608
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,23],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000733411080,[],[[249079852070200000,0,1,2],[301746736453700000,0,2,3],[411731996434200000,0,3,4],[3745363855990000000,1,5],[1222351800000000,1,0],[1222351800000000,1,1],[1222351800000000,1,2],[1222351800000000,1,3],[1222351800000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,25,[17,21]⟩,⟨3,17,[9,13]⟩,⟨5,10,[]⟩,⟨7,4,[]⟩,⟨9,4,[]⟩,⟨11,3,[]⟩,⟨13,2,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,23],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03608
