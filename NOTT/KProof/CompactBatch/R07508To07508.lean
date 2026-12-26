module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07508
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,13,13],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005179542507,[],[[407333679664500000,0,1,2],[281190489228800000,0,4,5],[56210945937550000,2,1,2],[8663204735640000,7,5,6],[56210945937550000000,25,6,20,157],[7399346440000000,1,0],[7399346440000000,1,1],[7399346440000000,1,2],[7399346440000000,1,3],[7399346440000000,1,4],[7399346440000000,1,5],[7399346440000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,9,[]⟩,⟨2,38,[1,20,37]⟩,⟨3,12,[]⟩,⟨5,3,[]⟩,⟨7,4,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,13,13],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07508
