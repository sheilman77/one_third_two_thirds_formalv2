import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,31,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10063045453636,[],[[5000000000000000,28,5,7,3],[25000000000000000000,32,8,200,1849,9245,3],[70050504040000000,1,0],[70050504040000000,1,1],[70050504040000000,1,2],[70050504040000000,1,3],[70050504040000000,1,4],[70050504040000000,1,5],[70050504040000000,1,6],[70050504040000000,1,7],[70050504040000000,1,8]]⟩
def wire : List Int := (([9,7,-39802969095189,17,0,0,0,5063045453636,0,0,1,1,0,5056040403232,0,1,0,7005050404,2,1,0,5056040403232,0,1,0,7005050404,3,2,1,5049035352828,0,2,2,14010100808,1,14010100808,5,2,1,5049035352828,0,1,1,14010100808,7,3,1,5042030302424] ++ [0,2,5,21015151212,3,21015151212,15,4,1,5035025252020,0,1,7,28020201616,31,5,1,5028020201616,0,1,15,35025252020,63,6,1,21015151212,0,1,31,30042030302424,95,6,1,5021015151212,0,1,31,42030302424,127,7,1,14010100808,0,2,95,35049035352828,63,49035352828]) ++ ([159,6,1,10021015151212,0,1,31,-29957969697576,191,7,1,5014010100808,0,2,159,35049035352828,63,-34950964647172,223,7,1,10014010100808,0,2,159,49035352828,95,-34950964647172,255,8,1,5007005050404,0,3,223,40056040403232,191,56040403232,127,-39943959596768,479,8,1,5007005050404,0,1,223,40056040403232] ++ [511,9,1,0,0,2,479,45063045453636,255,45063045453636]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,159,191,223,255,479,511],17,511,-39802969095189,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5063045453636,0,35315227268180,[],[0,1,2,3,5,7,15,31,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend [⟨1,5056040403232,0,35308222217776,[(0, 7005050404)],[1,3,5,7,15,31,63,95,127,159,191,223,255,479,511]⟩] [⟨2,5056040403232,0,35308222217776,[(0, 7005050404)],[2,3,7,15,31,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5049035352828,0,35294212116968,[(2, 14010100808),(1, 14010100808)],[3,7,15,31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5049035352828,0,35294212116968,[(1, 14010100808)],[5,7,15,31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5042030302424,0,35273196965756,[(5, 21015151212),(3, 21015151212)],[7,15,31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,5035025252020,0,35245176764140,[(7, 28020201616)],[15,31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5028020201616,0,35210151512120,[(15, 35025252020)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,21015151212,0,5168121209696,[(31, 30042030302424)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,5021015151212,0,40168121209696,[(31, 42030302424)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,14010100808,0,5119085856868,[(95, 35049035352828),(63, 49035352828)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,10021015151212,0,80168121209696,[(31, -29957969697576)],[159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,5014010100808,0,45119085856868,[(159, 35049035352828),(63, -34950964647172)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,10014010100808,0,85119085856868,[(159, 49035352828),(95, -34950964647172)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,5007005050404,0,45063045453636,[(223, 40056040403232),(191, 56040403232),(127, -39943959596768)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨15,5007005050404,0,45063045453636,[(223, 40056040403232)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(479, 45063045453636),(255, 45063045453636)],[511]⟩])))))).toArray,[3,5,7,15,31,63,95,127,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(16, 24, 177294196151784),(15, 6, -192304723683870),(14, 18, -711914171051610),(13, 6, -432640966103262),(12, 6, -237640966103262),(11, 3, -208967589110115),(10, 6, -42640966103262),(9, 3, -118967589110115),(8, 3, -28967589110115),(7, 3, -119093680017387),(6, 3, -119198755773447),(5, 3, -119282816378295),(4, 1, -39781953943977),(3, 2, -79563907887954),(2, 1, -39795964044785),(1, 1, -39795964044785),(0, 1, -39802969095189)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,5,[]⟩,⟨31,4,[]⟩,⟨63,4,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10737

namespace NOTTKernel.R10737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10737

namespace NOTTKernel.R10737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10737

namespace NOTTKernel.R10737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10737

namespace NOTTKernel.R10737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10737

namespace NOTTKernel.R10737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10737

namespace NOTTKernel.R10737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,31,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10737
