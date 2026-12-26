module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R01857
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,2,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040453536698,[],[[40967434853100000,4,3,4],[39304906454230000,7,4,5],[21447977858250000000,1,6],[1791471936270000000000,5,5,6],[1729344360623000,13,2,4,5],[57790766710000000,1,0],[57790766710000000,1,1],[57790766710000000,1,2],[57790766710000000,1,3],[57790766710000000,1,4],[57790766710000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨18,3,[]⟩,⟨19,2,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,2,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01857
