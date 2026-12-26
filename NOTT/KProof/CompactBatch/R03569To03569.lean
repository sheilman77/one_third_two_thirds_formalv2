module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03569
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,13,29],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002821122738,[],[[330710415952400000,0,1,2],[628694180210700000,0,2,3],[3624780367950000000,1,5],[442820366420000000,1,6],[4030175340000000,1,0],[4030175340000000,1,1],[4030175340000000,1,2],[4030175340000000,1,3],[4030175340000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,54,[31,32,51]⟩,⟨3,21,[]⟩,⟨5,7,[]⟩,⟨7,12,[1]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨125,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,13,29],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03569
