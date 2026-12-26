module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07360
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,11,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000872518262,[],[[826766237594600000,0,0,1],[142281615407300000,0,5,6],[15476073499050000000,25,6,20,157],[1246454660000000,1,0],[1246454660000000,1,1],[1246454660000000,1,2],[1246454660000000,1,3],[1246454660000000,1,4],[1246454660000000,1,5],[1246454660000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,64,[]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,18,[]⟩,⟨7,6,[]⟩,⟨11,0,[]⟩,⟨15,2,[]⟩,⟨23,3,[]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,11,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07360

namespace NOTTKernel.R07361
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,11,43],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006671807869,[],[[755863896647900000,0,0,1],[162356521933600000,0,4,5],[4088979070920000,7,0,1],[20444895354600000000,25,6,20,157],[9531154100000000,1,0],[9531154100000000,1,1],[9531154100000000,1,2],[9531154100000000,1,3],[9531154100000000,1,4],[9531154100000000,1,5],[9531154100000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,54,[]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,14,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,11,43],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07361

namespace NOTTKernel.R07362
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,11,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006345797262,[],[[750609267888100000,0,0,1],[169902656193700000,0,4,5],[3974403795910000,7,0,1],[19872018979550000000,25,6,20,157],[9065424660000000,1,0],[9065424660000000,1,1],[9065424660000000,1,2],[9065424660000000,1,3],[9065424660000000,1,4],[9065424660000000,1,5],[9065424660000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,63,[]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,14,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,11,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07362

namespace NOTTKernel.R07363
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,11,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005183030210,[],[[864072365435700000,0,0,1],[5106625932790000,7,0,1],[16897557954300000,2,4,5],[25533129663950000000,25,6,20,157],[7404328870000000,1,0],[7404328870000000,1,1],[7404328870000000,1,2],[7404328870000000,1,3],[7404328870000000,1,4],[7404328870000000,1,5],[7404328870000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,78,[]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,27,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,11,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07363
