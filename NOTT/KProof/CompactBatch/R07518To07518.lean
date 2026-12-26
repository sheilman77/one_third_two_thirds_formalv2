module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07518
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,15,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013454723394,[],[[247821925629500000,0,1,2],[252947077337600000,4,1,2],[92958050922000000000,5,0,2],[48743971010700000,4,4,5],[19753994868460000,7,5,6],[121825636122700000000,25,6,20,157],[19221033420000000,1,0],[19221033420000000,1,1],[19221033420000000,1,2],[19221033420000000,1,3],[19221033420000000,1,4],[19221033420000000,1,5],[19221033420000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,4,[]⟩,⟨2,15,[]⟩,⟨3,5,[]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,15,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07518
