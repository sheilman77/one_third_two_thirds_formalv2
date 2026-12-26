module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R08429
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,5,37],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031296484288,[],[[225403347080700000,4,3,4],[38729832645960000,7,4,5],[22585043971340000000,1,6],[1618949793789000000000,5,5,6],[44709263270000000,1,0],[44709263270000000,1,1],[44709263270000000,1,2],[44709263270000000,1,3],[44709263270000000,1,4],[44709263270000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,8,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,6,[]⟩,⟨15,2,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,5,37],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08429

namespace NOTTKernel.R08430
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,5,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029288233927,[],[[223852267917300000,4,3,4],[38807386604140000,7,4,5],[22427067125910000000,1,6],[1642215981241000000000,5,5,6],[41840334180000000,1,0],[41840334180000000,1,1],[41840334180000000,1,2],[41840334180000000,1,3],[41840334180000000,1,4],[41840334180000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,6,[]⟩,⟨15,2,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,5,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08430

namespace NOTTKernel.R08431
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,5,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020515080769,[],[[217990917280500000,4,3,4],[39100454135980000,7,4,5],[21828398986290000000,1,6],[1730136240793000000000,5,5,6],[29307258240000000,1,0],[29307258240000000,1,1],[29307258240000000,1,2],[29307258240000000,1,3],[29307258240000000,1,4],[29307258240000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,6,[]⟩,⟨15,2,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,5,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08431

namespace NOTTKernel.R08432
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,5,53],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022125132492,[],[[236790135146700000,4,3,4],[38160493242670000,7,4,5],[23710620846800000000,1,6],[1448147972800000000000,5,5,6],[31607332130000000,1,0],[31607332130000000,1,1],[31607332130000000,1,2],[31607332130000000,1,3],[31607332130000000,1,4],[31607332130000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,8,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,6,[]⟩,⟨15,2,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,5,53],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08432

namespace NOTTKernel.R08433
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,5,55],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021734133421,[],[[238042232252000000,4,3,4],[38097888387400000,7,4,5],[23835271987230000000,1,6],[1429366516220000000000,5,5,6],[31048762030000000,1,0],[31048762030000000,1,1],[31048762030000000,1,2],[31048762030000000,1,3],[31048762030000000,1,4],[31048762030000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,8,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,6,[]⟩,⟨15,2,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,5,55],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08433

namespace NOTTKernel.R08434
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,5,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3780000000000,37868159316595860,[1,1,1,2,1,3,2,5,1,4,9,1,4,9,2,10,28,28],[[935782651142136000000,4,3,4],[141206359016066400000,7,4,5],[91666618712839800000000,1,6],[4963711075550640000000000,5,5,6],[6696722845512000000,20],[97370452279800000000,1,0],[97370452279800000000,1,1],[97370452279800000000,1,2],[97370452279800000000,1,3],[97370452279800000000,1,4],[97370452279800000000,1,5],[1,33,3,0,803606741461440000000000],[1,34,3,1,401803370730720000000000],[1,33,11,0,803606741461440000000000],[1,34,11,1,401803370730720000000000],[1,33,15,0,803606741461440000000000],[1,34,15,1,160721348292288000000000],[1,33,31,0,803606741461440000000000],[1,34,31,1,89289637940160000000000],[1,33,47,0,803606741461440000000000],[1,34,47,1,89289637940160000000000],[1,33,63,0,1607213482922880000000000],[1,34,63,1,57400481532960000000000],[1,33,127,0,1607213482922880000000000],[1,34,127,1,57400481532960000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨3,11,[]⟩,⟨5,0,[]⟩,⟨7,4,[]⟩,⟨11,8,[]⟩,⟨15,2,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,5,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08434
