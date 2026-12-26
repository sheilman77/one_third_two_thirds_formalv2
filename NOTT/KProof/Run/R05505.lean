import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05505
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,11,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038286817784,[],[[50000000000000000,7,4,5],[874359750260000000000,5,5,7],[4125640249740000000,27,8688],[47858522230000000,1,0],[47858522230000000,1,1],[47858522230000000,1,2],[47858522230000000,1,3],[47858522230000000,1,4],[47858522230000000,1,5],[47858522230000000,1,6],[47858522230000000,1,7]]⟩
def wire : List Int := (([8,6,-34402173251994,24,0,0,0,4163927067524,-24753841498440,0,1,1,0,4159141215301,-24753841498440,1,0,4785852223,2,1,1,4159141215301,0,1,0,4785852223,3,2,1,4154355363078,0,2,2,9571704446,1,9571704446,5,2,1,6271465113338,-24753841498440,1,1,-4224647796074,7,3,1,6266679261115] ++ [0,2,5,14357556669,3,-6336971694111,9,2,1,4154355363078,-24753841498440,1,1,9571704446,11,3,1,4149569510855,0,2,9,14357556669,3,14357556669,13,3,1,6266679261115,-24753841498440,2,9,-6336971694111,5,14357556669,15,4,1,6261893408892,0,3,13,19143408892,11,-8449295592148,7,19143408892,23,4]) ++ ([1,19143408892,0,1,7,24990143408892,31,5,1,14357556669,0,2,23,23929261115,15,31237679261115,37,3,1,9517959760595,-24753841498440,1,5,-9739483941771,39,4,1,9513173908372,0,2,37,19143408892,7,-12985978589028,45,4,1,9513173908372,-24753841498440,2,37,19143408892,13,-12985978589028,47,5,1,9508388056149] ++ ([0,3,45,23929261115,39,23929261115,15,-16232473236285,55,5,1,3265638056149,0,2,39,31237679261115,23,-16232473236285,63,6,1,3260852203926,0,3,55,28715113338,47,37485215113338,31,-19478967883542,75,4,1,4144783658632,0,1,11,19143408892,79,5,1,6257107556669,0,2,75,-10561619490185,15,23929261115] ++ [95,6,1,9571704446,0,2,79,37485215113338,31,28715113338,111,6,1,9503602203926,0,2,79,-19478967883542,47,28715113338,127,7,1,3256066351703,0,3,111,43732750965561,95,-22725462530799,63,33500965561,255,8,1,0,0,1,127,26048530813624])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,255],24,255,-34402173251994,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4163927067524,-24753841498440,22043241928728,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,255]⟩] [⟨1,4159141215301,-24753841498440,22038456076505,[(0, 4785852223)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,4159141215301,0,22038456076505,[(0, 4785852223)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,4154355363078,0,22028884372059,[(2, 9571704446),(1, 9571704446)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6271465113338,-24753841498440,28380213622839,[(1, -4224647796074)],[5,7,13,15,23,31,37,39,45,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6266679261115,0,28365856066170,[(5, 14357556669),(3, -6336971694111)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,4154355363078,-24753841498440,26154524621799,[(1, 9571704446)],[9,11,13,15,31,45,47,63,75,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4149569510855,0,26140167065130,[(9, 14357556669),(3, 14357556669)],[11,15,31,47,63,75,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,6266679261115,-24753841498440,34608606066170,[(9, -6336971694111),(5, 14357556669)],[13,15,31,45,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6261893408892,0,34589462657278,[(13, 19143408892),(11, -8449295592148),(7, 19143408892)],[15,31,47,63,79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,19143408892,0,3375712657278,[(7, 24990143408892)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,14357556669,0,3351783396163,[(23, 23929261115),(15, 31237679261115)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,9517959760595,-24753841498440,57367569562530,[(5, -9739483941771)],[37,39,45,47,55,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,9513173908372,0,57348426153638,[(37, 19143408892),(7, -12985978589028)],[39,47,55,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,9513173908372,-24753841498440,63591176153638,[(37, 19143408892),(13, -12985978589028)],[45,47,63,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,9508388056149,0,63567246892523,[(45, 23929261115),(39, 23929261115),(15, -16232473236285)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3265638056149,0,26110746892523,[(39, 31237679261115),(23, -16232473236285)],[55,63,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3260852203926,0,26082031779185,[(55, 28715113338),(47, 37485215113338),(31, -19478967883542)],[63,127,255]⟩] (List.replicate 11 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,4144783658632,0,30246663905978,[(11, 19143408892)],[75,79,95,111,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,6257107556669,0,40808283396163,[(75, -10561619490185),(15, 23929261115)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,9571704446,0,3323068282825,[(79, 37485215113338),(31, 28715113338)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,9503602203926,0,69781281779185,[(79, -19478967883542),(47, 28715113338)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,3256066351703,0,26048530813624,[(111, 43732750965561),(95, -22725462530799),(63, 33500965561)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨23,0,0,0,[(127, 26048530813624)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127]⟩
def initial : Sparse.Cells := [(23, 81, 311655893502274),(22, 81, -1798275102401270),(21, 26, -1494615454690766),(20, 22, -172541259585822),(19, 11, -462318630165539),(18, 3, -103062944189292),(17, 33, -769315269415203),(16, 7, -176191088769623),(15, 15, -818458904506335),(14, 3, -227908322430712),(13, 4, -207357563913856),(12, 1, -73115360636056),(11, 11, -122875861913719),(10, 3, -45086822191372),(9, 8, -327762261594612),(8, 2, -128840148025492),(7, 3, -103120374415968),(6, 1, -59141657193765),(5, 3, -120057252418048),(4, 1, -63375876694285),(3, 2, -68775631390650),(2, 1, -34397387399771),(1, 1, -59151228898211),(0, 1, -59156014750434)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,50,[]⟩,⟨3,35,[]⟩]
def batchB002 : List Choice := [⟨5,59,[]⟩,⟨7,16,[]⟩]
def batchB004 : List Choice := [⟨9,37,[]⟩,⟨11,8,[]⟩,⟨13,13,[]⟩,⟨15,6,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨37,2,[]⟩,⟨39,0,[]⟩,⟨45,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def batchB016 : List Choice := [⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 batchB016))⟩
end NOTTKernel.R05505

namespace NOTTKernel.R05505
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05505

namespace NOTTKernel.R05505
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05505

namespace NOTTKernel.R05505
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05505

namespace NOTTKernel.R05505
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05505

namespace NOTTKernel.R05505
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05505

namespace NOTTKernel.R05505
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05505

namespace NOTTKernel.R05505
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05505

namespace NOTTKernel.R05505
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 passB016))
end NOTTKernel.R05505

namespace NOTTKernel.R05505
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,11,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05505
