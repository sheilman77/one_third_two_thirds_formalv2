module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06656
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,5,15,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005082812559,[],[[875229696638600000,0,0,1],[35788304510500000,0,4,5],[4449099942540000,7,5,6],[22245499712700000000,25,6,20,157],[7261160800000000,1,0],[7261160800000000,1,1],[7261160800000000,1,2],[7261160800000000,1,3],[7261160800000000,1,4],[7261160800000000,1,5],[7261160800000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,37,[32]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,13,[8]⟩,⟨7,2,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,6,[1]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,5,15,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06656
