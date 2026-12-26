import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010910235277,[],[[47627523578670000,7,5,6],[1201752449431000000000,5,6,8],[23724764213350000,32,7,20000,171607,9245,3],[17804999542180000000,32,8,200,1849,9245,3],[12122483640000000,1,0],[12122483640000000,1,1],[12122483640000000,1,2],[12122483640000000,1,3],[12122483640000000,1,4],[12122483640000000,1,5],[12122483640000000,1,6],[12122483640000000,1,7],[12122483640000000,1,8]]⟩
def wire : List Int := (([9,7,-35475457924195,22,0,0,0,4046405427978,0,0,1,1,0,4045193179614,0,1,0,1212248364,2,1,0,4045193179614,0,1,0,1212248364,3,2,1,4043980931250,0,2,2,2424496728,1,2424496728,5,2,1,4043980931250,0,1,1,2424496728,7,3,1,4042768682886] ++ [0,2,5,3636745092,3,3636745092,15,4,1,6427090982501,0,1,7,-9537289198460,23,4,1,4041556434522,0,1,7,4848993456,31,5,1,6425878734137,0,2,23,-11921611498075,15,6061241820,47,5,1,479344277723,0,1,15,29738733523890,63,6,1,478132029359,0,2,47,7273490184]) ++ ([31,35686480228668,79,5,1,8785126193142,0,1,15,-11790176053205,95,6,1,8783913944778,0,2,79,7273490184,31,-14148211263846,111,6,1,2837379488364,0,2,79,35686480228668,47,-14148211263846,127,7,1,2836167240000,0,3,111,8485738548,95,41634226933446,63,-16506246474487,151,5,1,3565848901891,0,1] ++ ([23,2378537663155,159,6,1,5950171201506,0,2,151,-14305933797690,31,2854245195786,191,7,1,2424496728,0,2,159,41634226933446,63,3329952728417,223,7,1,8308206412147,0,2,159,-16506246474487,95,3329952728417,255,8,1,2360459707369,0,3,223,47581973638224,191,-18864281685128,127,3805660261048,383,8,1,475707532631] ++ [0,1,127,18883677658952,511,9,1,0,0,2,383,4281367793679,255,21244137366321])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,383,511],22,511,-35475457924195,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4046405427978,0,25925799715408,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,383,511]⟩] [⟨1,4045193179614,0,25924587467044,[(0, 1212248364)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,383,511]⟩]) (HAppend.hAppend [⟨2,4045193179614,0,25924587467044,[(0, 1212248364)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,383,511]⟩] (HAppend.hAppend [⟨3,4043980931250,0,25922162970316,[(2, 2424496728),(1, 2424496728)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4043980931250,0,25922162970316,[(1, 2424496728)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4042768682886,0,25918526225224,[(5, 3636745092),(3, 3636745092)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6427090982501,0,35455815423684,[(7, -9537289198460)],[15,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4041556434522,0,29474677140203,[(7, 4848993456)],[23,31,63,95,127,151,159,191,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6425878734137,0,41396288638278,[(23, -11921611498075),(15, 6061241820)],[31,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,479344277723,0,5717081899794,[(15, 29738733523890)],[47,63,111,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,478132029359,0,5709808409610,[(47, 7273490184),(31, 35686480228668)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,8785126193142,0,58860011419847,[(15, -11790176053205)],[79,95,111,127,223,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,8783913944778,0,64799272386077,[(79, 7273490184),(31, -14148211263846)],[95,127,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,2837379488364,0,23173531191179,[(79, 35686480228668),(47, -14148211263846)],[111,127,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,2836167240000,0,23165045452631,[(111, 8485738548),(95, 41634226933446),(63, -16506246474487)],[127,255,383,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨15,3565848901891,0,29708148816949,[(23, 2378537663155)],[151,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5950171201506,0,44014082614639,[(151, -14305933797690),(31, 2854245195786)],[159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,2424496728,0,2379855681193,[(159, 41634226933446),(63, 3329952728417)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,8308206412147,0,68826111004545,[(159, -16506246474487),(95, 3329952728417)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2360459707369,0,21244137366321,[(223, 47581973638224),(191, -18864281685128),(127, 3805660261048)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨20,475707532631,0,4281367793679,[(127, 18883677658952)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 4281367793679),(255, 21244137366321)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,383]⟩
def initial : Sparse.Cells := [(21, 84, 146155544690592),(20, 24, -113381430739959),(19, 60, -1117864093597005),(18, 18, -1053193919410422),(17, 18, -106334781052656),(16, 9, -402199801538397),(15, 3, -99254393332200),(14, 24, -566589694554807),(13, 6, -151572362488305),(12, 9, -532407474157395),(11, 3, -170386949057028),(10, 9, -108812596471026),(9, 3, -45800220325743),(8, 6, -277153077987843),(7, 3, -106390006321665),(6, 3, -135016420897413),(5, 3, -106404553302033),(4, 1, -35471821179103),(3, 2, -70943642358206),(2, 1, -35474245675831),(1, 1, -35474245675831),(0, 1, -35475457924195)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,17,[]⟩,⟨5,20,[]⟩,⟨7,19,[]⟩,⟨15,16,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩]
def batchB006 : List Choice := [⟨47,16,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨151,3,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R10278

namespace NOTTKernel.R10278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10278

namespace NOTTKernel.R10278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10278

namespace NOTTKernel.R10278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10278

namespace NOTTKernel.R10278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10278

namespace NOTTKernel.R10278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10278

namespace NOTTKernel.R10278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R10278

namespace NOTTKernel.R10278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10278
