import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000063940863,[],[[299607628789500000,0,1,2],[326351338161500000,0,2,3],[353797801940400000,0,3,4],[202432311086000000,27,7958],[91344090000000,1,0],[91344090000000,1,1],[91344090000000,1,2],[91344090000000,1,3],[91344090000000,1,4],[91344090000000,1,5],[91344090000000,1,6]]⟩
def wire : List Int := ([7,6,-4880747402439,15,0,0,0,202496251949,-1214593866516,0,1,1,0,202487117540,-1214593866516,1,0,9134409,2,1,1,202487117540,0,1,0,9134409,3,2,1,202477983131,0,2,2,18268818,1,18268818,5,2,1,202477983131,-1214593866516,1,1,2996094556713,7,3,1,202468848722] ++ ([0,2,5,27403227,3,27403227,9,2,1,202477983131,-1214593866516,1,1,3263531650433,11,3,1,202468848722,0,2,9,27403227,3,3263540784842,13,3,1,202468848722,-1214593866516,2,9,2996103691122,5,27403227,15,4,1,202459714313,0,3,13,36537636,11,36537636,7,36537636,23,4] ++ [1,202459714313,0,1,7,3538014557040,31,5,1,202450579904,0,2,23,45672045,15,45672045,55,5,1,202450579904,0,1,23,45672045,63,6,1,202441445495,0,2,55,54806454,31,54806454,127,7,1,0,0,1,63,1417090118465]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,127],15,127,-4880747402439,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,202496251949,-1214593866516,1417281941054,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,127]⟩] (HAppend.hAppend [⟨1,202487117540,-1214593866516,1417272806645,[(0, 9134409)],[1,3,5,7,9,11,13,15,23,31,55,63,127]⟩] [⟨2,202487117540,0,1417272806645,[(0, 9134409)],[2,3,7,11,15,23,31,55,63,127]⟩])) (HAppend.hAppend [⟨3,202477983131,0,1417254537827,[(2, 18268818),(1, 18268818)],[3,7,11,15,23,31,55,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,202477983131,-1214593866516,1417254537827,[(1, 2996094556713)],[5,7,13,15,23,31,55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,202468848722,0,1417227134600,[(5, 27403227),(3, 27403227)],[7,15,23,31,55,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,202477983131,-1214593866516,1417254537827,[(1, 3263531650433)],[9,11,13,15,31,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,202468848722,0,1417227134600,[(9, 27403227),(3, 3263540784842)],[11,15,31,63,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,202468848722,-1214593866516,1417227134600,[(9, 2996103691122),(5, 27403227)],[13,15,31,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,202459714313,0,1417190596964,[(13, 36537636),(11, 36537636),(7, 36537636)],[15,31,63,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,202459714313,0,1417190596964,[(7, 3538014557040)],[23,31,55,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,202450579904,0,1417144924919,[(23, 45672045),(15, 45672045)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,202450579904,0,1417144924919,[(23, 45672045)],[55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,202441445495,0,1417090118465,[(55, 54806454),(31, 54806454)],[63,127]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,0,0,0,[(63, 1417090118465)],[127]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63]⟩
def initial : Sparse.Cells := [(14, 14, 773786622969),(13, 14, -19065475035541),(12, 3, -1031820812805),(11, 11, -18034421513092),(10, 3, -1031957828940),(9, 8, -17002966076647),(8, 2, -2934906967597),(7, 3, -4851537643110),(6, 1, -2831800484113),(5, 3, -11646001500060),(4, 1, -3099237577833),(3, 2, -9761439998424),(2, 1, -4880738268030),(1, 1, -6095332134546),(0, 1, -6095341268955)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,64,[52,57]⟩,⟨3,29,[]⟩]
def batchB002 : List Choice := [⟨5,17,[]⟩,⟨7,8,[]⟩,⟨9,7,[]⟩,⟨11,4,[]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R06488

namespace NOTTKernel.R06488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06488

namespace NOTTKernel.R06488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06488

namespace NOTTKernel.R06488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06488

namespace NOTTKernel.R06488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06488

namespace NOTTKernel.R06488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06488

namespace NOTTKernel.R06488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R06488

namespace NOTTKernel.R06488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06488
