import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,15,39],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004970556808,[],[[538873538318100000,0,4,5],[358229784636600000,0,6,7],[1028966770453000000,27,8688],[6213196010000000,1,0],[6213196010000000,1,1],[6213196010000000,1,2],[6213196010000000,1,3],[6213196010000000,1,4],[6213196010000000,1,5],[6213196010000000,1,6],[6213196010000000,1,7]]⟩
def wire : List Int := (([8,6,-11962424563296,26,0,0,0,1033937327261,-6173800622718,0,1,1,0,1033316007660,-6173800622718,1,0,621319601,2,1,1,1033316007660,0,1,0,621319601,3,2,1,1032694688059,0,2,2,1242639202,1,1242639202,5,2,1,1032694688059,-6173800622718,1,1,1242639202,7,3,1,1032073368458] ++ ([0,2,5,1863958803,3,1863958803,9,2,1,1032694688059,-6173800622718,1,1,1242639202,11,3,1,1032073368458,0,2,9,1863958803,3,1863958803,13,3,1,1032073368458,-6173800622718,2,9,1863958803,5,1863958803,15,4,1,1031452048857,0,3,13,2485278404,11,2485278404,7,2485278404,23,4] ++ [1,1031452048857,0,1,7,2485278404,31,5,1,1030830729256,0,2,23,3106598005,15,3106598005,39,4,1,1031452048857,0,1,7,5391220661585,47,5,1,1030830729256,0,2,39,3106598005,15,5391841981186,55,5,1,1030830729256,0,2,39,3106598005,23,3106598005,63,6,1,1030209409655])) ++ ([0,3,55,3727917606,47,3727917606,31,3727917606,79,5,1,1030830729256,0,1,15,3106598005,95,6,1,1030209409655,0,2,79,3727917606,31,3727917606,111,6,1,1030209409655,0,2,79,5392463300787,47,3727917606,127,7,1,1029588090054,0,3,111,4349237207,95,4349237207,63,4349237207] ++ ([167,5,1,1863958803,0,1,39,8730238296636,175,6,1,1242639202,0,2,167,3727917606,47,9759826386690,183,6,1,1242639202,0,2,167,3727917606,55,9759826386690,191,7,1,621319601,0,3,183,4349237207,175,4349237207,63,10789414476744,239,7,1,621319601,0,2,175,4349237207] ++ [111,7207116630378,255,8,1,0,0,3,239,4970556808,191,4970556808,127,8236704720432])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255],26,255,-11962424563296,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1033937327261,-6173800622718,8254101669260,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,1033316007660,-6173800622718,8253480349659,[(0, 621319601)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] [⟨2,1033316007660,0,8253480349659,[(0, 621319601)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend [⟨3,1032694688059,0,8252237710457,[(2, 1242639202),(1, 1242639202)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1032694688059,-6173800622718,8252237710457,[(1, 1242639202)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1032073368458,0,8250373751654,[(5, 1863958803),(3, 1863958803)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1032694688059,-6173800622718,8252237710457,[(1, 1242639202)],[9,11,13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1032073368458,0,8250373751654,[(9, 1863958803),(3, 1863958803)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1032073368458,-6173800622718,8250373751654,[(9, 1863958803),(5, 1863958803)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1031452048857,0,8247888473250,[(13, 2485278404),(11, 2485278404),(7, 2485278404)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1031452048857,0,8247888473250,[(7, 2485278404)],[23,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,1030830729256,0,8244781875245,[(23, 3106598005),(15, 3106598005)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,1031452048857,0,7218921702797,[(7, 5391220661585)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1030830729256,0,7215815104792,[(39, 3106598005),(15, 5391841981186)],[47,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,1030830729256,0,8244781875245,[(39, 3106598005),(23, 3106598005)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,1030209409655,0,8241053957639,[(55, 3727917606),(47, 3727917606),(31, 3727917606)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,1030830729256,0,8244781875245,[(15, 3106598005)],[79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,1030209409655,0,8241053957639,[(79, 3727917606),(31, 3727917606)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,1030209409655,0,7212087187186,[(79, 5392463300787),(47, 3727917606)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1029588090054,0,8236704720432,[(111, 4349237207),(95, 4349237207),(63, 4349237207)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 39 (default : Site)) (HAppend.hAppend [⟨20,1863958803,0,13047711621,[(39, 8730238296636)],[167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,1242639202,0,9319794015,[(167, 3727917606),(47, 9759826386690)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1242639202,0,9319794015,[(167, 3727917606),(55, 9759826386690)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,621319601,0,4970556808,[(183, 4349237207),(175, 4349237207),(63, 10789414476744)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨24,621319601,0,4970556808,[(175, 4349237207),(111, 7207116630378)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 4970556808),(191, 4970556808),(127, 8236704720432)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(25, 150, 81708784067600),(24, 33, 53993415093595),(23, 51, 94218885563536),(22, 9, 9506006544408),(21, 14, 41649497696901),(20, 3, 6488286937593),(19, 66, -610543554909915),(18, 19, -124652187901386),(17, 19, -227038160181825),(16, 8, -95624838154248),(15, 28, -259140256482366),(14, 6, -55552422466143),(13, 11, -72208063247100),(12, 3, -19702427952315),(11, 11, -131484152462091),(10, 3, -35868634101858),(9, 8, -95649690938288),(8, 2, -36264994536816),(7, 3, -35876089937070),(6, 1, -18134361227211),(5, 3, -35876089937070),(4, 1, -18134361227211),(3, 2, -23921121208986),(2, 1, -11961803243695),(1, 1, -18135603866413),(0, 1, -18136225186014)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,41,[]⟩,⟨3,31,[]⟩]
def batchB002 : List Choice := [⟨5,70,[66]⟩,⟨7,16,[]⟩]
def batchB004 : List Choice := [⟨9,55,[51]⟩,⟨11,14,[]⟩,⟨13,18,[]⟩]
def batchB007 : List Choice := [⟨15,8,[]⟩,⟨23,8,[5]⟩,⟨31,6,[3]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 batchB007))⟩
end NOTTKernel.R05782

namespace NOTTKernel.R05782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05782

namespace NOTTKernel.R05782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05782

namespace NOTTKernel.R05782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05782

namespace NOTTKernel.R05782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05782

namespace NOTTKernel.R05782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05782

namespace NOTTKernel.R05782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05782

namespace NOTTKernel.R05782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05782

namespace NOTTKernel.R05782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 passB007))
end NOTTKernel.R05782

namespace NOTTKernel.R05782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,15,39],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05782
