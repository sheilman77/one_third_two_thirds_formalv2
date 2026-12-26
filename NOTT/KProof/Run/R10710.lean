import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10049999999000,[],[[50000000000000000,8,5,6],[25062499998750000000,1,7],[2500000000000000000000,5,6,7],[62499998750000000,1,0],[62499998750000000,1,1],[62499998750000000,1,2],[62499998750000000,1,3],[62499998750000000,1,4],[62499998750000000,1,5],[62499998750000000,1,6]]⟩
def wire : List Int := ([8,7,-17878000004190,13,0,0,0,2549999999000,0,0,1,1,0,2543749999125,0,1,0,6249999875,2,1,0,2543749999125,0,1,0,6249999875,3,2,1,2537499999250,0,2,2,12499999750,1,12499999750,5,2,1,2537499999250,0,1,1,12499999750,7,3,1,2531249999375] ++ ([0,2,5,18749999625,3,18749999625,15,4,1,5024999999500,0,1,7,-9975000000500,31,5,1,5018749999625,0,1,15,31249999375,63,6,1,12499999750,0,1,31,30037499999250,79,5,1,5018749999625,0,1,15,31249999375,95,6,1,5012499999750,0,2,79,37499999250,31,37499999250] ++ [127,7,1,6249999875,0,2,95,35043749999125,63,43749999125,255,8,1,0,0,1,127,49999999000]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,255],13,255,-17878000004190,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2549999999000,0,20224999995500,[],[0,1,2,3,5,7,15,31,63,79,95,127,255]⟩] [⟨1,2543749999125,0,20218749995625,[(0, 6249999875)],[1,3,5,7,15,31,63,79,95,127,255]⟩]) (HAppend.hAppend [⟨2,2543749999125,0,20218749995625,[(0, 6249999875)],[2,3,7,15,31,63,79,95,127,255]⟩] (HAppend.hAppend [⟨3,2537499999250,0,20206249995875,[(2, 12499999750),(1, 12499999750)],[3,7,15,31,63,79,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2537499999250,0,20206249995875,[(1, 12499999750)],[5,7,15,31,63,79,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2531249999375,0,20187499996250,[(5, 18749999625),(3, 18749999625)],[7,15,31,63,79,95,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,5024999999500,0,30162499996750,[(7, -9975000000500)],[15,31,63,79,95,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5018749999625,0,30131249997375,[(15, 31249999375)],[31,63,95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,12499999750,0,93749998125,[(31, 30037499999250)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,5018749999625,0,35131249997375,[(15, 31249999375)],[79,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,5012499999750,0,35093749998125,[(79, 37499999250),(31, 37499999250)],[95,127,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨11,6249999875,0,49999999000,[(95, 35043749999125),(63, 43749999125)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,0,0,0,[(127, 49999999000)],[255]⟩])))))).toArray,[3,5,7,15,31,63,79,95,127]⟩
def initial : Sparse.Cells := [(12, 9, 51122999921790),(11, 9, 50672999930790),(10, 6, -166480500040890),(9, 3, -83352750018195),(8, 3, 6759749979555),(7, 3, -83352750018195),(6, 3, -83446500016320),(5, 3, -53521500014820),(4, 1, -17859250004565),(3, 2, -35718500009130),(2, 1, -17871750004315),(1, 1, -17871750004315),(0, 1, -17878000004190)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10710

namespace NOTTKernel.R10710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10710

namespace NOTTKernel.R10710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10710

namespace NOTTKernel.R10710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10710

namespace NOTTKernel.R10710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10710

namespace NOTTKernel.R10710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10710

namespace NOTTKernel.R10710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10710
