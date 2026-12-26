module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07474
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,5,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016507414410,[],[[239947672052200000,4,1,2],[23597509919320000,7,3,4],[26206777258760000,7,4,5],[262009456167000000,6,5],[27512357350000000,1,0],[27512357350000000,1,1],[27512357350000000,1,2],[27512357350000000,1,3],[27512357350000000,1,4],[27512357350000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,4,[]⟩,⟨2,15,[13]⟩,⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨13,2,[]⟩,⟨15,3,[2]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,1,[]⟩,⟨33,2,[]⟩,⟨35,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,5,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07474
