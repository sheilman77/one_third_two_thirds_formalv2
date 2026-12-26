module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07391
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,11,11],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003003907451,[],[[951821907187900000,0,0,1],[3449463262890000000,1,4],[1378359043150000000,1,5],[5006512420000000,1,0],[5006512420000000,1,1],[5006512420000000,1,2],[5006512420000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,16,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,1,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,11,11],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07391

namespace NOTTKernel.R07392
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,11,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002013938809,[],[[927058467735600000,0,0,1],[25009104411000000,0,2,3],[4003882245450000000,1,4],[796073669260000000,1,5],[3356564680000000,1,0],[3356564680000000,1,1],[3356564680000000,1,2],[3356564680000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,16,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,8,[1]⟩,⟨7,1,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,11,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07392

namespace NOTTKernel.R07393
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,11,27],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003705245664,[],[[962962962963000000,0,0,1],[3709879113140000000,1,5],[6175409440000000,1,0],[6175409440000000,1,1],[6175409440000000,1,2],[6175409440000000,1,3],[6175409440000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,17,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,1,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,11,27],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07393

namespace NOTTKernel.R07394
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,11,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003536023057,[],[[949404761904800000,0,0,1],[7440476190500000,0,2,3],[4321369562240000000,1,5],[5893371760000000,1,0],[5893371760000000,1,1],[5893371760000000,1,2],[5893371760000000,1,3],[5893371760000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,15,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,1,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,11,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07394
