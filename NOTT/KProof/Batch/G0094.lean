module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R01353
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,9],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009991868656,[],[[254263098075900000,4,1,2],[37286845096210000,7,2,3],[25446293544900000000,1,4],[1186053528862000000000,5,3,4],[19983737310000000,1,0],[19983737310000000,1,1],[19983737310000000,1,2],[19983737310000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,4,[]⟩,⟨2,12,[8]⟩,⟨3,4,[]⟩,⟨5,2,[]⟩,⟨7,4,[1]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,9],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01353

namespace NOTTKernel.R01354
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,11],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006594408616,[],[[833821731493200000,0,2,3],[46343172606200000,4,1,2],[3435230772030000,7,2,3],[8561467635270000000,1,4],[13188817230000000,1,0],[13188817230000000,1,1],[13188817230000000,1,2],[13188817230000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,10,[]⟩,⟨3,6,[]⟩,⟨5,2,[]⟩,⟨7,3,[1]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,11],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01354

namespace NOTTKernel.R01355
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,13],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004659924016,[],[[314952088230000000,0,1,2],[638944133068200000,0,2,3],[4619697718220000000,1,4],[9319848030000000,1,0],[9319848030000000,1,1],[9319848030000000,1,2],[9319848030000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,9,[8]⟩,⟨3,5,[4]⟩,⟨5,2,[]⟩,⟨7,3,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,13],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01355

namespace NOTTKernel.R01356
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,15],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003166190630,[],[[348837209302300000,0,1,2],[606312292358800000,0,2,3],[4491382215150000000,1,4],[6332381260000000,1,0],[6332381260000000,1,1],[6332381260000000,1,2],[6332381260000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,9,[8]⟩,⟨3,5,[4]⟩,⟨5,2,[]⟩,⟨7,3,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,15],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01356
