import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,23,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005762906633,[],[[633231931283000000,0,3,4],[315509574171200000,0,6,7],[746543141050000,7,3,4],[319823489200000000,1,5],[4073890090920000000,1,7],[7203633290000000,1,0],[7203633290000000,1,1],[7203633290000000,1,2],[7203633290000000,1,3],[7203633290000000,1,4],[7203633290000000,1,6]]⟩
def wire : List Int := (([8,7,-7211356700118,20,0,0,0,443693537985,0,0,1,1,0,442973174656,0,1,0,720363329,2,1,0,442973174656,0,1,0,720363329,3,2,1,442252811327,0,2,2,1440726658,1,1440726658,5,2,1,442252811327,0,1,1,1440726658,7,3,1,460087777769] ++ [0,2,5,-53504899326,3,-53504899326,15,4,1,366157770565,0,1,7,375720028816,23,4,1,534021728545,0,1,7,6036583509726,31,5,1,440091721341,0,2,23,469650036020,15,-369669753880,47,5,1,334175421645,0,1,15,159911744600,63,6,1,408109372421,0,2,47,-443603704656]) ++ ([31,191894093520,87,5,1,533301365216,0,1,23,3601816645,95,6,1,439371358012,0,2,87,563580043224,31,4322179974,127,7,1,407389009092,0,2,95,223876442440,63,5042543303,151,5,1,126632719453,0,1,23,5192040787172,159,6,1,32702712249,0,2,151,563580043224,31,5599429796264] ++ [191,7,1,720363329,0,2,159,223876442440,63,6006818805356,215,6,1,125912356124,0,2,151,4322179974,87,2444334054552,223,7,1,31982348920,0,3,215,657510050428,159,5042543303,95,2851723063644,255,8,1,0,0,3,223,255858791360,191,5762906632,127,3259112072736]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,87,95,127,151,159,191,215,223,255],20,255,-7211356700118,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,443693537985,0,3066610500575,[],[0,1,2,3,5,7,15,23,31,47,63,87,95,127,151,159,191,215,223,255]⟩] [⟨1,442973174656,0,3065890137246,[(0, 720363329)],[1,3,5,7,15,23,31,47,63,87,95,127,151,159,191,215,223,255]⟩]) (HAppend.hAppend [⟨2,442973174656,0,3065890137246,[(0, 720363329)],[2,3,7,15,23,31,47,63,87,95,127,151,159,191,215,223,255]⟩] [⟨3,442252811327,0,3064449410588,[(2, 1440726658),(1, 1440726658)],[3,7,15,23,31,47,63,87,95,127,151,159,191,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,442252811327,0,3064449410588,[(1, 1440726658)],[5,7,15,23,31,47,63,87,95,127,151,159,191,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,460087777769,0,3117954309914,[(5, -53504899326),(3, -53504899326)],[7,15,23,31,47,63,87,95,127,151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,366157770565,0,2742234281098,[(7, 375720028816)],[15,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,534021728545,0,3361304712985,[(7, 6036583509726)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,440091721341,0,3111904034978,[(23, 469650036020),(15, -369669753880)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,334175421645,0,2820550911383,[(15, 159911744600)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,408109372421,0,3264154616039,[(47, -443603704656),(31, 191894093520)],[63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨11,533301365216,0,3357702896340,[(23, 3601816645)],[87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,439371358012,0,3107581855004,[(87, 563580043224),(31, 4322179974)],[95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,407389009092,0,3259112072736,[(95, 223876442440),(63, 5042543303)],[127,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨14,126632719453,0,793219392296,[(23, 5192040787172)],[151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,32702712249,0,229639349072,[(151, 563580043224),(31, 5599429796264)],[159,191,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,720363329,0,5762906632,[(159, 223876442440),(63, 6006818805356)],[191,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,125912356124,0,913368841788,[(151, 4322179974),(87, 2444334054552)],[215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,31982348920,0,255858791360,[(215, 657510050428),(159, 5042543303),(95, 2851723063644)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 255858791360),(191, 5762906632),(127, 3259112072736)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,87,95,127,151,159,191,215,223]⟩
def initial : Sparse.Cells := [(19, 60, 73788054774405),(18, 24, 42387660022179),(17, 6, 15576194516643),(16, 18, 34821991549380),(15, 9, 23145738674883),(14, 3, 11897771362323),(13, 18, -68329957418418),(12, 9, -25990223934438),(11, 3, -3667545549258),(10, 9, -44400004355667),(9, 3, -20181206208123),(8, 6, -24039351594696),(7, 3, -3678350999193),(6, 3, -20660941441923),(5, 3, -21788101528371),(4, 1, -7209195610131),(3, 2, -14418391220262),(2, 1, -7210636336789),(1, 1, -7210636336789),(0, 1, -7211356700118)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,61,[51]⟩]
def batchB001 : List Choice := [⟨5,58,[48]⟩,⟨7,36,[26]⟩]
def batchB003 : List Choice := [⟨15,72,[1,2,20,23,30,36,41,44,45,52,53,59,64,65,71]⟩,⟨23,3,[]⟩,⟨31,4,[]⟩]
def batchB006 : List Choice := [⟨47,21,[1,2,8,13,14,16,18,20]⟩,⟨63,3,[2]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R10338

namespace NOTTKernel.R10338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10338

namespace NOTTKernel.R10338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10338

namespace NOTTKernel.R10338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10338

namespace NOTTKernel.R10338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10338

namespace NOTTKernel.R10338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10338

namespace NOTTKernel.R10338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10338

namespace NOTTKernel.R10338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10338

namespace NOTTKernel.R10338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB006))
end NOTTKernel.R10338

namespace NOTTKernel.R10338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,23,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10338
