module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R05451
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,3,35],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10091707722190,[],[[39942473687600000,4,3,4],[48002876315620000,7,4,5],[25839229005540000000,1,6],[2229465834178000000000,5,5,6],[131011031700000000,1,0],[131011031700000000,1,1],[131011031700000000,1,2],[131011031700000000,1,3],[131011031700000000,1,4],[131011031700000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,3,35],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05451

namespace NOTTKernel.R05452
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,3,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048977795608,[],[[201218037672200000,4,3,4],[39939098116390000,7,4,5],[22092090528710000000,1,6],[1791697586712000000000,5,5,6],[69968279440000000,1,0],[69968279440000000,1,1],[69968279440000000,1,2],[69968279440000000,1,3],[69968279440000000,1,4],[69968279440000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,7,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,3,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05452

namespace NOTTKernel.R05453
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,3,43],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043578580073,[],[[84660104599000000,3,3,4,3],[45766994770050000,7,4,5],[23774623144800000000,1,6],[2205462673964000000000,5,5,6],[62255114390000000,1,0],[62255114390000000,1,1],[62255114390000000,1,2],[62255114390000000,1,3],[62255114390000000,1,4],[62255114390000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,3,43],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05453

namespace NOTTKernel.R05454
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,3,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041458603928,[],[[84873691268200000,3,3,4,3],[45756315436590000,7,4,5],[23725604501070000000,1,6],[2208993751256000000000,5,5,6],[59226577040000000,1,0],[59226577040000000,1,1],[59226577040000000,1,2],[59226577040000000,1,3],[59226577040000000,1,4],[59226577040000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,3,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05454

namespace NOTTKernel.R05455
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,3,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035400281917,[],[[89328013078800000,3,3,4,3],[45533599346060000,7,4,5],[22817371504340000000,1,6],[2276679967303000000000,5,5,6],[50571831310000000,1,0],[50571831310000000,1,1],[50571831310000000,1,2],[50571831310000000,1,3],[50571831310000000,1,4],[50571831310000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,7,[2,3,4]⟩,⟨31,4,[1]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,3,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05455

namespace NOTTKernel.R05456
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,3,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033208854083,[],[[83956434065900000,3,3,4,3],[45802178296700000,7,4,5],[22948530368470000000,1,6],[2290108914835000000000,5,5,6],[47441220120000000,1,0],[47441220120000000,1,1],[47441220120000000,1,2],[47441220120000000,1,3],[47441220120000000,1,4],[47441220120000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,7,[2,3,4,5,6]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,3,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05456
