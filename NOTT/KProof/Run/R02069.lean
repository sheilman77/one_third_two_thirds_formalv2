import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,13,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002353382800,[],[[283881078445700000,0,2,3],[261138963502300000,0,3,4],[250891987823900000,0,4,5],[186465120257700000,0,5,6],[1765226725540000000,1,7],[2941728500000000,1,0],[2941728500000000,1,1],[2941728500000000,1,2],[2941728500000000,1,3],[2941728500000000,1,4],[2941728500000000,1,5],[2941728500000000,1,6]]⟩
def wire : List Int := (([8,2,-4941482140089,25,0,0,0,178581882504,0,0,1,1,0,178287709654,0,1,0,294172850,2,1,1,178287709654,0,1,0,294172850,3,2,1,177993536804,0,2,2,588345700,1,588345700,5,2,1,177993536804,0,1,1,588345700,7,3,1,177699363954] ++ ([0,2,5,882518550,3,882518550,9,2,1,177993536804,0,1,1,2839399130157,11,3,1,177699363954,0,2,9,882518550,3,2839693303007,13,3,1,177699363954,0,2,9,882518550,5,882518550,15,4,1,177405191104,0,3,13,1176691400,11,1176691400,7,1176691400,18,2] ++ [1,177993536804,0,1,2,2611977980723,19,3,1,177699363954,0,2,18,882518550,3,2612272153573,23,4,1,177405191104,0,2,19,1176691400,7,2612566326423,27,4,1,177405191104,0,2,19,2839987475857,11,1176691400,31,5,1,177111018254,0,3,27,1470864250,23,1470864250,15,1470864250])) ++ ([39,4,1,177405191104,0,1,7,2510096569639,47,5,1,177111018254,0,2,39,1470864250,15,2510390742489,55,5,1,177111018254,0,2,39,2612860499273,23,1470864250,63,6,1,176816845404,0,3,55,1765037100,47,1765037100,31,1765037100,77,4,1,177405191104,0,1,13,1865827893977] ++ ([79,5,1,177111018254,0,2,77,1470864250,15,1866122066827,95,6,1,176816845404,0,2,79,1765037100,31,1866416239677,111,6,1,176816845404,0,2,79,2510684915339,47,1765037100,127,7,1,176522672554,0,3,111,2059209950,95,2059209950,63,2059209950,255,8,1,0,0,1] ++ [127,1412181380432])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,77,79,95,111,127,255],25,255,-4941482140089,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,178581882504,0,1420418220232,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,77,79,95,111,127,255]⟩] [⟨1,178287709654,0,1420124047382,[(0, 294172850)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,77,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,178287709654,0,1420124047382,[(0, 294172850)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,177993536804,0,1419535701682,[(2, 588345700),(1, 588345700)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,177993536804,0,1419535701682,[(1, 588345700)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,177699363954,0,1418653183132,[(5, 882518550),(3, 882518550)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,177993536804,0,1419535701682,[(1, 2839399130157)],[9,11,13,15,27,31,47,63,77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,177699363954,0,1418653183132,[(9, 882518550),(3, 2839693303007)],[11,15,27,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,177699363954,0,1418653183132,[(9, 882518550),(5, 882518550)],[13,15,31,47,63,77,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,177405191104,0,1417476491732,[(13, 1176691400),(11, 1176691400),(7, 1176691400)],[15,31,47,63,79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,177993536804,0,1419535701682,[(2, 2611977980723)],[18,19,23,27,31,55,63,95,127,255]⟩] [⟨11,177699363954,0,1418653183132,[(18, 882518550),(3, 2612272153573)],[19,23,27,31,55,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,177405191104,0,1417476491732,[(19, 1176691400),(7, 2612566326423)],[23,31,55,63,95,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,177405191104,0,1417476491732,[(19, 2839987475857),(11, 1176691400)],[27,31,63,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,177111018254,0,1416005627482,[(27, 1470864250),(23, 1470864250),(15, 1470864250)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,177405191104,0,1417476491732,[(7, 2510096569639)],[39,47,55,63,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,177111018254,0,1416005627482,[(39, 1470864250),(15, 2510390742489)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,177111018254,0,1416005627482,[(39, 2612860499273),(23, 1470864250)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,176816845404,0,1414240590382,[(55, 1765037100),(47, 1765037100),(31, 1765037100)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨19,177405191104,0,1417476491732,[(13, 1865827893977)],[77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨20,177111018254,0,1416005627482,[(77, 1470864250),(15, 1866122066827)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,176816845404,0,1414240590382,[(79, 1765037100),(31, 1866416239677)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,176816845404,0,1414240590382,[(79, 2510684915339),(47, 1765037100)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,176522672554,0,1412181380432,[(111, 2059209950),(95, 2059209950),(63, 2059209950)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨24,0,0,0,[(127, 1412181380432)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,77,79,95,111,127]⟩
def initial : Sparse.Cells := [(24, 91, 20363757089445),(23, 91, -108144748529867),(22, 21, -6758268186117),(21, 30, -26034930747798),(20, 10, -16530129525335),(19, 2, -3308967633567),(18, 40, -75538937701402),(17, 9, -13404359576127),(16, 11, -15354403222272),(15, 3, -7288861600050),(14, 20, -46850776387003),(13, 6, -4764208857723),(12, 6, -13962904659396),(11, 3, -6984982403898),(10, 1, -2329209986516),(9, 8, -28153080154884),(8, 2, -7040623421521),(7, 3, -6302718955596),(6, 1, -2101788837082),(5, 3, -14819151308967),(4, 1, -4940599621539),(3, 2, -9881199243078),(2, 1, -4941187967239),(1, 1, -4941187967239),(0, 1, -4941482140089)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,96,[]⟩]
def batchB001 : List Choice := [⟨3,63,[]⟩]
def batchB002 : List Choice := [⟨5,92,[]⟩]
def batchB003 : List Choice := [⟨7,36,[]⟩,⟨9,28,[]⟩,⟨11,14,[]⟩]
def batchB006 : List Choice := [⟨13,20,[]⟩,⟨15,11,[]⟩,⟨18,16,[]⟩,⟨19,11,[]⟩,⟨23,10,[]⟩,⟨27,3,[]⟩,⟨31,4,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩]
def batchB017 : List Choice := [⟨77,2,[]⟩,⟨79,1,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB017)))⟩
end NOTTKernel.R02069

namespace NOTTKernel.R02069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02069

namespace NOTTKernel.R02069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02069

namespace NOTTKernel.R02069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02069

namespace NOTTKernel.R02069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02069

namespace NOTTKernel.R02069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02069

namespace NOTTKernel.R02069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02069

namespace NOTTKernel.R02069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02069

namespace NOTTKernel.R02069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02069

namespace NOTTKernel.R02069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02069

namespace NOTTKernel.R02069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB006 passB017)))
end NOTTKernel.R02069

namespace NOTTKernel.R02069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,13,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02069
