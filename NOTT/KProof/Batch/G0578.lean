module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07966
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,15,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018336179442,[],[[50000000000000000,7,4,5],[937625000000000000000,5,5,6],[203118750000000000000,25,6,20,157],[26194542060000000,1,0],[26194542060000000,1,1],[26194542060000000,1,2],[26194542060000000,1,3],[26194542060000000,1,4],[26194542060000000,1,5],[26194542060000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,6,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,4,[]⟩,⟨7,3,[]⟩,⟨15,2,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,15,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07966

namespace NOTTKernel.R07967
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,15,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006928361986,[],[[50000000000000000,7,4,5],[1830410714286000000000,5,5,6],[158479464285700000000,25,6,20,157],[9897659980000000,1,0],[9897659980000000,1,1],[9897659980000000,1,2],[9897659980000000,1,3],[9897659980000000,1,4],[9897659980000000,1,5],[9897659980000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,15,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07967
