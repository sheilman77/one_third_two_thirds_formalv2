module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10121
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,5,15,21],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005483021937,[],[[293154521462800000,0,1,2],[614100285452700000,0,3,4],[23186298271150000,2,1,2],[4645092542710000000,1,6],[7832888480000000,1,0],[7832888480000000,1,1],[7832888480000000,1,2],[7832888480000000,1,3],[7832888480000000,1,4],[7832888480000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,30,[22]⟩,⟨5,14,[]⟩,⟨7,10,[5]⟩,⟨15,13,[1,2,10]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[1]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,5,15,21],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10121

namespace NOTTKernel.R10122
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,5,15,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004594884183,[],[[322102924842700000,0,1,2],[593483894853800000,0,3,4],[21103295075900000,2,1,2],[4227223135440000000,1,6],[6564120260000000,1,0],[6564120260000000,1,1],[6564120260000000,1,2],[6564120260000000,1,3],[6564120260000000,1,4],[6564120260000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,40,[1,20,33,34,38]⟩,⟨5,14,[]⟩,⟨7,10,[5]⟩,⟨15,13,[1,2,10]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[1]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,5,15,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10122

namespace NOTTKernel.R10123
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,5,15,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002171353058,[],[[402994791666700000,0,1,2],[514973958333300000,0,3,4],[20507812500000000,2,1,2],[4104664432940000000,1,6],[3101932940000000,1,0],[3101932940000000,1,1],[3101932940000000,1,2],[3101932940000000,1,3],[3101932940000000,1,4],[3101932940000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,43,[1,20,33,34]⟩,⟨5,13,[]⟩,⟨7,10,[5]⟩,⟨15,4,[1]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,5,15,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10123

namespace NOTTKernel.R10124
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,5,15,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001248278276,[],[[318395036929000000,0,1,2],[368318006219400000,0,3,4],[296346235582100000,0,4,5],[1695855381630000000,1,6],[1783254680000000,1,0],[1783254680000000,1,1],[1783254680000000,1,2],[1783254680000000,1,3],[1783254680000000,1,4],[1783254680000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,39,[29,33]⟩,⟨5,12,[]⟩,⟨7,12,[6]⟩,⟨15,6,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,5,15,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10124

namespace NOTTKernel.R10125
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,5,15,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000702540805,[],[[547863710113600000,0,1,2],[412655489453800000,0,3,4],[3949083672990000000,1,6],[1003629720000000,1,0],[1003629720000000,1,1],[1003629720000000,1,2],[1003629720000000,1,3],[1003629720000000,1,4],[1003629720000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,23,[]⟩,⟨5,9,[]⟩,⟨7,8,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,5,15,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10125
