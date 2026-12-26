module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R01874
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,3,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027476697485,[],[[14671010131470000,7,2,3],[188133440239300000,4,3,4],[345266783517200000,4,4,5],[18852596448910000000,1,6],[1317562346894000000000,5,5,6],[39252424980000000,1,0],[39252424980000000,1,1],[39252424980000000,1,2],[39252424980000000,1,3],[39252424980000000,1,4],[39252424980000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,8,[]⟩,⟨3,0,[]⟩,⟨5,10,[]⟩,⟨7,6,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨18,7,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,3,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01874
