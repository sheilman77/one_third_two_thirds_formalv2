module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00296
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,31],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216070724704387857293728,[],[[29951797048026981263092750000,2,3,4],[506849315068500000,24,5,1214711769170000,7714446721778647],[2264925890646428822880000000,1,0],[2264925890646428822880000000,1,1],[2264925890646428822880000000,1,2],[2264925890646428822880000000,1,3],[2264925890646428822880000000,1,4],[2264925890646428822880000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,10,[]⟩,⟨1,8,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨11,4,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,31],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00296
