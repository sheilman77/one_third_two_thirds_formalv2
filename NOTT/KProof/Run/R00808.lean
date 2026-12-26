import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,11],4)
def packet : Insertion.Rows.Replay.Packet := ⟨17160000000000,171614844789393720,[1,1,1,2,1,3,1,3,2,8,1,4,3,15,3,11,26],[[4171107901376988000000,0,1,2],[7566184364128104000000,0,2,3],[414732708625092000000,0,4,5],[52584843906394800000000,1,5],[1120593499990965000000000,11,1],[24741315627600000000,1,0],[24741315627600000000,1,1],[24741315627600000000,1,2],[24741315627600000000,1,3],[24741315627600000000,1,4],[1,33,1,1,1120593499990965000000000],[1,34,1,1,43703146499647635000000000],[1,33,3,1,1120593499990965000000000],[1,34,3,0,560296749995482500000000],[1,33,5,1,1120593499990965000000000],[1,34,5,0,1120593499990965000000000],[1,33,7,1,2241186999981930000000000],[1,34,7,0,747062333327310000000000],[1,33,9,1,1120593499990965000000000],[1,34,9,0,1120593499990965000000000],[1,33,11,1,2241186999981930000000000],[1,34,11,0,747062333327310000000000],[1,33,13,1,2241186999981930000000000],[1,34,13,0,1120593499990965000000000],[1,33,15,1,6723560999945790000000000],[1,34,15,0,840445124993223750000000],[1,33,21,1,1120593499990965000000000],[1,34,21,0,1120593499990965000000000],[1,33,23,1,3361780499972895000000000],[1,34,23,0,840445124993223750000000],[1,33,29,1,3361780499972895000000000],[1,34,29,0,1120593499990965000000000],[1,33,31,1,13447121999891580000000000],[1,34,31,0,896474799992772000000000],[1,33,43,1,2241186999981930000000000],[1,34,43,0,747062333327310000000000],[1,33,47,1,8964747999927720000000000],[1,34,47,0,814977090902520000000000],[1,33,63,1,22411869999819300000000000],[1,34,63,0,861994999993050000000000]]⟩
def wire : List Int := (([6,4,-4621660180272,17,0,0,0,307159385108,0,0,1,1,1,307015204947,-2546803409071,1,0,144180161,2,1,1,307015204947,0,1,0,144180161,3,2,1,306871024786,32651325757,2,2,288360322,1,288360322,5,2,1,306871024786,65302651514,1,1,2431003920565,7,3,1,306726844625] ++ [43535101009,2,5,432540483,3,432540483,9,2,1,306871024786,65302651514,1,1,4409486707716,11,3,1,306726844625,43535101009,2,9,432540483,3,4409630887877,13,3,1,306726844625,65302651514,2,9,2431148100726,5,432540483,15,4,1,306582664464,48976988635,3,13,576720644,11,576720644,7,576720644,21,3]) ++ ([1,306726844625,65302651514,1,5,432540483,23,4,1,306582664464,48976988635,2,21,576720644,7,576720644,29,4,1,306582664464,65302651514,2,21,576720644,13,576720644,31,5,1,306438484303,52242121211,3,29,720900805,23,720900805,15,720900805,43,4,1,288360322,43535101009,1,11,1467439664849,47,5] ++ [1,144180161,47492837465,2,43,720900805,15,1773878149152,63,6,1,0,50232808857,2,47,865080966,31,1838630905818]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,43,47,63],17,63,-4621660180272,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,307159385108,0,1776185031728,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,43,47,63]⟩] (HAppend.hAppend [⟨1,307015204947,-2546803409071,1776040851567,[(0, 144180161)],[1,3,5,7,9,11,13,15,21,23,29,31,43,47,63]⟩] [⟨2,307015204947,0,1776040851567,[(0, 144180161)],[2,3,7,11,15,23,31,43,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,306871024786,32651325757,1775752491245,[(2, 288360322),(1, 288360322)],[3,7,11,15,23,31,43,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,306871024786,65302651514,1775752491245,[(1, 2431003920565)],[5,7,13,15,21,23,29,31,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,306726844625,43535101009,1775319950762,[(5, 432540483),(3, 432540483)],[7,15,23,31,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,306871024786,65302651514,1469458187103,[(1, 4409486707716)],[9,11,13,15,29,31,43,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,306726844625,43535101009,1469025646620,[(9, 432540483),(3, 4409630887877)],[11,15,31,43,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,306726844625,65302651514,1775319950762,[(9, 2431148100726),(5, 432540483)],[13,15,29,31,47,63]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,306582664464,48976988635,1774743230118,[(13, 576720644),(11, 576720644),(7, 576720644)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,306726844625,65302651514,1839928527267,[(5, 432540483)],[21,23,29,31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,306582664464,48976988635,1839351806623,[(21, 576720644),(7, 576720644)],[23,31,63]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,306582664464,65302651514,1839351806623,[(21, 576720644),(13, 576720644)],[29,31,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,306438484303,52242121211,1838630905818,[(29, 720900805),(23, 720900805),(15, 720900805)],[31,63]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨14,288360322,43535101009,1585981771,[(11, 1467439664849)],[43,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,144180161,47492837465,865080966,[(43, 720900805),(15, 1773878149152)],[47,63]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,0,50232808857,0,[(47, 865080966),(31, 1838630905818)],[63]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,43,47]⟩
def initial : Sparse.Cells := [(16, 26, 7022196234688),(15, 11, 6450330887566),(14, 3, 3898134041838),(13, 15, -27017114130776),(12, 3, -1963402153321),(11, 4, -13423534439622),(10, 1, -2124776887549),(9, 8, -11640991049911),(8, 2, 159644572296),(7, 3, -504184952709),(6, 1, -146726640881),(5, 3, -11301064434648),(4, 1, -2125209428032),(3, 2, -9177152628064),(2, 1, -4621516000111),(1, 1, -7168319409182),(0, 1, -4621660180272)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,72,[25,30,39,50,51,59,68]⟩]
def batchB001 : List Choice := [⟨2,45,[27,28,34,40,41]⟩,⟨3,17,[5,14]⟩,⟨5,6,[]⟩,⟨7,10,[1,7]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R00808

namespace NOTTKernel.R00808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00808

namespace NOTTKernel.R00808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00808

namespace NOTTKernel.R00808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00808

namespace NOTTKernel.R00808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00808

namespace NOTTKernel.R00808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00808

namespace NOTTKernel.R00808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R00808

namespace NOTTKernel.R00808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,11],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00808
