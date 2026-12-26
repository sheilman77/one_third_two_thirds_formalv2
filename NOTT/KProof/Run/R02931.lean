import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,15,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001698617991,[],[[692050873369100000,0,2,3],[145986884762400000,0,4,5],[120358422930000000,0,5,6],[4162505166330000000,1,7],[2123272490000000,1,0],[2123272490000000,1,1],[2123272490000000,1,2],[2123272490000000,1,3],[2123272490000000,1,4],[2123272490000000,1,5],[2123272490000000,1,6]]⟩
def wire : List Int := (([8,2,-7102239420272,23,0,0,0,417736807376,0,0,1,1,0,417524480127,0,1,0,212327249,2,1,1,417524480127,0,1,0,212327249,3,2,1,417312152878,0,2,2,424654498,1,424654498,5,2,1,417312152878,0,1,1,424654498,7,3,1,417099825629] ++ [0,2,5,636981747,3,636981747,9,2,1,417312152878,0,1,1,6920933388189,11,3,1,417099825629,0,2,9,636981747,3,6921145715438,13,3,1,417099825629,0,2,9,636981747,5,636981747,15,4,1,416887498380,0,3,13,849308996,11,849308996,7,849308996,19,3]) ++ ([1,417099825629,0,1,3,636981747,23,4,1,416887498380,0,2,19,849308996,7,849308996,27,4,1,416887498380,0,2,19,6921358042687,11,849308996,31,5,1,416675171131,0,3,27,1061636245,23,1061636245,15,1061636245,39,4,1,416887498380,0,1,7,1460718156620,47,5] ++ ([1,416675171131,0,2,39,1061636245,15,1460930483869,55,5,1,416675171131,0,2,39,1061636245,23,1061636245,63,6,1,416462843882,0,3,55,1273963494,47,1273963494,31,1273963494,79,5,1,416675171131,0,1,15,1204645865545,95,6,1,416462843882,0,2,79,1273963494,31,1204858192794] ++ [111,6,1,416462843882,0,2,79,1461142811118,47,1273963494,127,7,1,416250516633,0,3,111,1486290743,95,1486290743,63,1486290743,255,8,1,0,0,1,127,3330004133064])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,79,95,111,127,255],23,255,-7102239420272,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,417736807376,0,3335949296036,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,79,95,111,127,255]⟩] [⟨1,417524480127,0,3335736968787,[(0, 212327249)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,417524480127,0,3335736968787,[(0, 212327249)],[2,3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,417312152878,0,3335312314289,[(2, 424654498),(1, 424654498)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,417312152878,0,3335312314289,[(1, 424654498)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,417099825629,0,3334675332542,[(5, 636981747),(3, 636981747)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,417312152878,0,3335312314289,[(1, 6920933388189)],[9,11,13,15,27,31,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,417099825629,0,3334675332542,[(9, 636981747),(3, 6921145715438)],[11,15,27,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,417099825629,0,3334675332542,[(9, 636981747),(5, 636981747)],[13,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,416887498380,0,3333826023546,[(13, 849308996),(11, 849308996),(7, 849308996)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,417099825629,0,3334675332542,[(3, 636981747)],[19,23,27,31,55,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,416887498380,0,3333826023546,[(19, 849308996),(7, 849308996)],[23,31,55,63,95,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,416887498380,0,3333826023546,[(19, 6921358042687),(11, 849308996)],[27,31,63,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,416675171131,0,3332764387301,[(27, 1061636245),(23, 1061636245),(15, 1061636245)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,416887498380,0,3333826023546,[(7, 1460718156620)],[39,47,55,63,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,416675171131,0,3332764387301,[(39, 1061636245),(15, 1460930483869)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,416675171131,0,3332764387301,[(39, 1061636245),(23, 1061636245)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,416462843882,0,3331490423807,[(55, 1273963494),(47, 1273963494),(31, 1273963494)],[63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,416675171131,0,3332764387301,[(15, 1204645865545)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,416462843882,0,3331490423807,[(79, 1273963494),(31, 1204858192794)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,416462843882,0,3331490423807,[(79, 1461142811118),(47, 1273963494)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,416250516633,0,3330004133064,[(111, 1486290743),(95, 1486290743),(63, 1486290743)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,0,0,0,[(127, 3330004133064)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,79,95,111,127]⟩
def initial : Sparse.Cells := [(22, 82, 15559042525934),(21, 82, -257501296385314),(20, 19, -42127578604033),(19, 26, -63282490749335),(18, 8, -19481727323132),(17, 37, -152213102872872),(16, 8, -52412829549424),(15, 11, -34349007368279),(14, 3, -16920741900474),(13, 18, -65498402604447),(12, 5, -898037070455),(11, 5, -35500580738910),(10, 2, -14201930913556),(9, 8, -29118894247492),(8, 2, -7281422179865),(7, 3, -541370169261),(6, 1, -181093704834),(5, 3, -21302896370334),(4, 1, -7101602438525),(3, 2, -14203204877050),(2, 1, -7102027093023),(1, 1, -7102027093023),(0, 1, -7102239420272)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,83,[]⟩]
def batchB001 : List Choice := [⟨3,53,[]⟩]
def batchB002 : List Choice := [⟨5,58,[]⟩,⟨7,24,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨19,18,[]⟩,⟨23,10,[]⟩,⟨27,0,[]⟩,⟨31,2,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R02931

namespace NOTTKernel.R02931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02931

namespace NOTTKernel.R02931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02931

namespace NOTTKernel.R02931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02931

namespace NOTTKernel.R02931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02931

namespace NOTTKernel.R02931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02931

namespace NOTTKernel.R02931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02931

namespace NOTTKernel.R02931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02931

namespace NOTTKernel.R02931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB008))
end NOTTKernel.R02931

namespace NOTTKernel.R02931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,15,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02931
