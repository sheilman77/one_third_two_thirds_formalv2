module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00272
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1221892280402219597899767,[],[[24054812606178659476769100000,4,3,4],[4870818215540459670276960000,7,4,5],[400985512708800000,24,5,1214711769170000,7714446721778647],[11967518720568448461140000000,1,0],[11967518720568448461140000000,1,1],[11967518720568448461140000000,1,2],[11967518720568448461140000000,1,3],[11967518720568448461140000000,1,4],[11967518720568448461140000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨32,0,[]⟩,⟨33,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00272
