module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07318
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,31,21],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007133287251,[],[[219803891233200000,0,3,4],[141715669821400000,2,3,4],[21333342948110000,7,5,6],[141715669821400000000,25,6,20,157],[10190410360000000,1,0],[10190410360000000,1,1],[10190410360000000,1,2],[10190410360000000,1,3],[10190410360000000,1,4],[10190410360000000,1,5],[10190410360000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,22,[]⟩,⟨2,20,[]⟩,⟨3,12,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨11,16,[1,7,14,15]⟩,⟨15,4,[3]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,2,[1]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,31,21],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07318

namespace NOTTKernel.R07319
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,31,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004654343666,[],[[833014209337300000,0,3,4],[6766151594610000,7,5,6],[49662137358300000000,25,6,20,157],[6649062380000000,1,0],[6649062380000000,1,1],[6649062380000000,1,2],[6649062380000000,1,3],[6649062380000000,1,4],[6649062380000000,1,5],[6649062380000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,19,[]⟩,⟨2,14,[]⟩,⟨3,8,[]⟩,⟨5,6,[]⟩,⟨7,2,[]⟩,⟨11,9,[8]⟩,⟨15,3,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,31,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07319
