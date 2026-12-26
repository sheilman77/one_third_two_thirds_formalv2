import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,87],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002747074919,[],[[758358249524300000,0,3,4],[167792251238800000,0,5,6],[7388383767330000000,1,7],[3433843650000000,1,0],[3433843650000000,1,1],[3433843650000000,1,2],[3433843650000000,1,3],[3433843650000000,1,4],[3433843650000000,1,5],[3433843650000000,1,6]]⟩
def wire : List Int := (([8,7,-10018975218645,20,0,0,0,741242067288,0,0,1,1,0,740898682923,0,1,0,343384365,2,1,0,740898682923,0,1,0,343384365,3,2,1,740555298558,0,2,2,686768730,1,686768730,5,2,1,740555298558,0,1,1,686768730,7,3,1,740211914193] ++ [0,2,5,1030153095,3,1030153095,11,3,1,740211914193,0,1,3,1030153095,15,4,1,739868529828,0,2,11,1373537460,7,1373537460,21,3,1,740211914193,0,1,5,7584612648338,23,4,1,739868529828,0,2,21,1373537460,7,7584956032703,31,5,1,739525145463,0,2]) ++ ([23,1716921825,15,1716921825,47,5,1,739525145463,0,1,15,1716921825,63,6,1,739181761098,0,2,47,2060306190,31,2060306190,85,4,1,739868529828,0,1,21,1679296049848,87,5,1,739525145463,0,2,85,1716921825,23,1679639434213,95,6,1,739181761098,0,2,87,2060306190] ++ [31,1679982818578,127,7,1,738838376733,0,2,95,2403690555,63,2403690555,215,6,1,686768730,0,1,87,4433030260398,223,7,1,343384365,0,2,215,2403690555,95,5171868637131,255,8,1,0,0,2,223,2747074920,127,5910707013864]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,215,223,255],20,255,-10018975218645,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,741242067288,0,5920321776084,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,215,223,255]⟩] [⟨1,740898682923,0,5919978391719,[(0, 343384365)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,215,223,255]⟩]) (HAppend.hAppend [⟨2,740898682923,0,5919978391719,[(0, 343384365)],[2,3,7,11,15,23,31,47,63,87,95,127,215,223,255]⟩] [⟨3,740555298558,0,5919291622989,[(2, 686768730),(1, 686768730)],[3,7,11,15,23,31,47,63,87,95,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,740555298558,0,5919291622989,[(1, 686768730)],[5,7,15,21,23,31,47,63,85,87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,740211914193,0,5918261469894,[(5, 1030153095),(3, 1030153095)],[7,15,23,31,47,63,87,95,127,215,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,740211914193,0,5918261469894,[(3, 1030153095)],[11,15,31,47,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,739868529828,0,5916887932434,[(11, 1373537460),(7, 1373537460)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,740211914193,0,5918261469894,[(5, 7584612648338)],[21,23,31,63,85,87,95,127,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,739868529828,0,5916887932434,[(21, 1373537460),(7, 7584956032703)],[23,31,63,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,739525145463,0,5915171010609,[(23, 1716921825),(15, 1716921825)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,739525145463,0,5915171010609,[(15, 1716921825)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,739181761098,0,5913110704419,[(47, 2060306190),(31, 2060306190)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨13,739868529828,0,4439897947698,[(21, 1679296049848)],[85,87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,739525145463,0,4438181025873,[(85, 1716921825),(23, 1679639434213)],[87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,739181761098,0,5174615712051,[(87, 2060306190),(31, 1679982818578)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,738838376733,0,5910707013864,[(95, 2403690555),(63, 2403690555)],[127,255]⟩] (List.replicate 87 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,686768730,0,5150765475,[(87, 4433030260398)],[215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,343384365,0,2747074920,[(215, 2403690555),(95, 5171868637131)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 2747074920),(127, 5910707013864)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,85,87,95,127,215,223]⟩
def initial : Sparse.Cells := [(19, 47, 49767578663166),(18, 19, 42400193019803),(17, 5, 18403554074295),(16, 28, -158184605168309),(15, 14, -48421540427101),(14, 5, -3761597227695),(13, 1, -754036367364),(12, 14, -109830368076748),(11, 5, -50069122265850),(10, 9, -59790090097558),(9, 4, -9727835519008),(8, 1, -2433332417212),(7, 5, -50077706874975),(6, 2, -20033829824910),(5, 3, -30050744737365),(4, 1, -10017945065550),(3, 2, -20035890131100),(2, 1, -10018631834280),(1, 1, -10018631834280),(0, 1, -10018975218645)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,33,[]⟩,⟨5,19,[]⟩,⟨7,13,[]⟩,⟨11,19,[13]⟩]
def batchB004 : List Choice := [⟨15,8,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨47,6,[1]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R09400

namespace NOTTKernel.R09400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09400

namespace NOTTKernel.R09400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09400

namespace NOTTKernel.R09400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09400

namespace NOTTKernel.R09400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09400

namespace NOTTKernel.R09400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09400

namespace NOTTKernel.R09400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R09400

namespace NOTTKernel.R09400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,87],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09400
