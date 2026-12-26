module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00559
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,15,18],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004692510893,[],[[376177087897900000,0,2,3],[554176032878000000,0,3,4],[918389244680000,7,2,3],[9183892446800000,4,5,6],[25639547165250000000,25,6,20,157],[6703586990000000,1,0],[6703586990000000,1,1],[6703586990000000,1,2],[6703586990000000,1,3],[6703586990000000,1,4],[6703586990000000,1,5],[6703586990000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,36,[]⟩,⟨2,22,[]⟩,⟨3,15,[]⟩,⟨5,20,[]⟩,⟨7,8,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,6,[]⟩,⟨15,2,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨82,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,15,18],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00559

namespace NOTTKernel.R00560
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,15,19],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004524936282,[],[[417842087932100000,0,2,3],[484129248618200000,0,3,4],[49884982003000000,0,5,6],[150180028740000,7,2,3],[1501800287400000,4,5,6],[22570040435900000000,25,6,20,157],[6464194690000000,1,0],[6464194690000000,1,1],[6464194690000000,1,2],[6464194690000000,1,3],[6464194690000000,1,4],[6464194690000000,1,5],[6464194690000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,36,[]⟩,⟨2,20,[]⟩,⟨3,13,[]⟩,⟨5,22,[]⟩,⟨7,8,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,15,19],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00560

namespace NOTTKernel.R00561
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,15,23],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002978095988,[],[[491795603771400000,0,2,3],[402941542012900000,0,3,4],[65019854311500000,0,5,6],[20121499952100000000,25,6,20,157],[4254422840000000,1,0],[4254422840000000,1,1],[4254422840000000,1,2],[4254422840000000,1,3],[4254422840000000,1,4],[4254422840000000,1,5],[4254422840000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,28,[]⟩,⟨2,14,[]⟩,⟨3,10,[]⟩,⟨5,38,[]⟩,⟨7,8,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,15,23],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00561

namespace NOTTKernel.R00562
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,15,27],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008135048559,[],[[429493169167700000,0,2,3],[28525341541620000,7,2,3],[81403684328150000,25,5,20000,143707],[61223023379950000000,25,6,20,157],[11621497940000000,1,0],[11621497940000000,1,1],[11621497940000000,1,2],[11621497940000000,1,3],[11621497940000000,1,4],[11621497940000000,1,5],[11621497940000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,38,[]⟩,⟨2,22,[]⟩,⟨3,12,[]⟩,⟨5,21,[]⟩,⟨7,7,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,3,[]⟩,⟨19,2,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,15,27],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00562
