module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00821
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,15,29],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003109506204,[],[[262048987610700000,0,1,2],[543423679661500000,0,2,3],[156683948564800000,0,5,6],[18921692081500000000,25,6,20,157],[4442151720000000,1,0],[4442151720000000,1,1],[4442151720000000,1,2],[4442151720000000,1,3],[4442151720000000,1,4],[4442151720000000,1,5],[4442151720000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,22,[]⟩,⟨2,42,[]⟩,⟨3,22,[]⟩,⟨5,15,[]⟩,⟨7,10,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,15,29],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00821
