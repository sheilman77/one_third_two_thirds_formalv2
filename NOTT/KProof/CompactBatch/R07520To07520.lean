module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07520
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,15,13],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003115196841,[],[[625952303281100000,0,1,2],[236162833263700000,0,4,5],[6669279377860000,7,5,6],[35596034838350000000,25,6,20,157],[4450281200000000,1,0],[4450281200000000,1,1],[4450281200000000,1,2],[4450281200000000,1,3],[4450281200000000,1,4],[4450281200000000,1,5],[4450281200000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,12,[]⟩,⟨2,59,[1,16,17,18,19,21,31,32,33,41,44,45,46,47,48,49,53,54,55,56,57,58]⟩,⟨3,20,[9,12,13,17,18,19]⟩,⟨5,3,[]⟩,⟨7,4,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,8,[3,4,5,6,7]⟩,⟨31,4,[2,3]⟩,⟨47,0,[]⟩,⟨63,4,[1,2,3]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,15,13],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07520
