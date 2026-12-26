module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00781
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,5,31],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004674574198,[],[[743443098298300000,0,1,2],[160881581469600000,0,5,6],[47837660116050000000,25,6,20,157],[6677963140000000,1,0],[6677963140000000,1,1],[6677963140000000,1,2],[6677963140000000,1,3],[6677963140000000,1,4],[6677963140000000,1,5],[6677963140000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,24,[]⟩,⟨3,12,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨9,2,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,5,31],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00781
