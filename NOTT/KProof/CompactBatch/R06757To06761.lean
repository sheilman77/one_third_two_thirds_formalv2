module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06757
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,15,17],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022578113523,[],[[141778566068800000,4,2,3],[42911071696560000,7,3,4],[24682223697930000000,1,6],[1826110244652000000000,5,4,6],[32254447890000000,1,0],[32254447890000000,1,1],[32254447890000000,1,2],[32254447890000000,1,3],[32254447890000000,1,4],[32254447890000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,7,[]⟩,⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨11,11,[]⟩,⟨15,5,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨81,0,[]⟩,⟨83,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,15,17],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06757

namespace NOTTKernel.R06758
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,15,19],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019856287107,[],[[141243950972900000,4,2,3],[42937802451350000,7,3,4],[24562399879190000000,1,6],[1840376869660000000000,5,4,6],[28366124440000000,1,0],[28366124440000000,1,1],[28366124440000000,1,2],[28366124440000000,1,3],[28366124440000000,1,4],[28366124440000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,7,[]⟩,⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨11,11,[]⟩,⟨15,5,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,15,19],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06758

namespace NOTTKernel.R06759
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,15,21],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016600506572,[],[[160466776512300000,4,2,3],[41976661174380000,7,3,4],[23575125253220000000,1,6],[1842525093055000000000,5,4,6],[23715009390000000,1,0],[23715009390000000,1,1],[23715009390000000,1,2],[23715009390000000,1,3],[23715009390000000,1,4],[23715009390000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,7,[]⟩,⟨2,8,[]⟩,⟨3,7,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨11,11,[]⟩,⟨15,5,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,15,21],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06759

namespace NOTTKernel.R06760
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,15,23],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015743233785,[],[[158238576170500000,4,2,3],[42088071191470000,7,3,4],[23525554033540000000,1,6],[1858500749191000000000,5,4,6],[22490333980000000,1,0],[22490333980000000,1,1],[22490333980000000,1,2],[22490333980000000,1,3],[22490333980000000,1,4],[22490333980000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,8,[]⟩,⟨3,5,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨11,11,[]⟩,⟨15,5,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,15,23],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06760

namespace NOTTKernel.R06761
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,15,27],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015654627304,[],[[296164898354500000,4,2,3],[35191755082280000,7,3,4],[19006658095260000000,1,6],[1620746074031000000000,5,4,6],[22363753290000000,1,0],[22363753290000000,1,1],[22363753290000000,1,2],[22363753290000000,1,3],[22363753290000000,1,4],[22363753290000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,13,[]⟩,⟨7,8,[]⟩,⟨11,5,[]⟩,⟨15,5,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,15,27],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06761
