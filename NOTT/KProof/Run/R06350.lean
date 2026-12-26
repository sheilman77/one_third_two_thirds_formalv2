import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,15,31],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000558070191,[],[[297749618139500000,0,1,2],[577017050399400000,0,2,3],[95283294770700000,0,5,6],[874119763450000000,1,5],[212168114872000000,27,7958],[797243130000000,1,0],[797243130000000,1,1],[797243130000000,1,2],[797243130000000,1,3],[797243130000000,1,4],[797243130000000,1,6]]⟩
def wire : List Int := (([7,6,-5571247226896,16,0,0,0,300058437095,-1273008689232,0,1,1,0,299978712782,-1273008689232,1,0,79724313,2,1,1,299978712782,0,1,0,79724313,3,2,1,299898988469,0,2,2,159448626,1,159448626,5,2,1,299898988469,-1273008689232,1,1,2977655630021,7,3,1,299819264156] ++ [0,2,5,239172939,3,239172939,9,2,1,299898988469,-1273008689232,1,1,5770329952620,11,3,1,299819264156,0,2,9,239172939,3,5770409676933,13,3,1,299819264156,-1273008689232,2,9,2977735354334,5,239172939,15,4,1,299739539843,0,3,13,318897252,11,318897252,7,318897252,23,4]) ++ ([1,299739539843,0,1,7,318897252,31,5,1,299659815530,0,2,23,398621565,15,398621565,47,5,1,212327563498,0,1,15,437059881725,63,6,1,212247839185,0,2,47,478345878,31,524471858070,95,6,1,87411976345,0,1,31,2226319982817,127,7,1,0,0,2] ++ [95,611883834415,63,1485734874295]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,47,63,95,127],16,127,-5571247226896,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,300058437095,-1273008689232,1924070345028,[],[0,1,2,3,5,7,9,11,13,15,23,31,47,63,95,127]⟩] (HAppend.hAppend [⟨1,299978712782,-1273008689232,1923990620715,[(0, 79724313)],[1,3,5,7,9,11,13,15,23,31,47,63,95,127]⟩] [⟨2,299978712782,0,1923990620715,[(0, 79724313)],[2,3,7,11,15,23,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,299898988469,0,1923831172089,[(2, 159448626),(1, 159448626)],[3,7,11,15,23,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,299898988469,-1273008689232,1923831172089,[(1, 2977655630021)],[5,7,13,15,23,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,299819264156,0,1923591999150,[(5, 239172939),(3, 239172939)],[7,15,23,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,299898988469,-1273008689232,1923831172089,[(1, 5770329952620)],[9,11,13,15,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,299819264156,0,1923591999150,[(9, 239172939),(3, 5770409676933)],[11,15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,299819264156,-1273008689232,1923591999150,[(9, 2977735354334),(5, 239172939)],[13,15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,299739539843,0,1923273101898,[(13, 318897252),(11, 318897252),(7, 318897252)],[15,31,47,63,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,299739539843,0,2010605353930,[(7, 318897252)],[23,31,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,299659815530,0,2010206732365,[(23, 398621565),(15, 398621565)],[31,63,95,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,212327563498,0,1486213220173,[(15, 437059881725)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,212247839185,0,1485734874295,[(47, 478345878),(31, 524471858070)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,87411976345,0,611883834415,[(31, 2226319982817)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,0,0,0,[(95, 611883834415),(63, 1485734874295)],[127]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,47,63,95]⟩
def initial : Sparse.Cells := [(15, 30, 3608475065474),(14, 11, -1790378431668),(13, 19, -29560831293028),(12, 8, -9053950256167),(11, 11, -26279898242655),(10, 3, -13733853769903),(9, 8, -12550429309967),(8, 2, -1962392273716),(7, 3, 598204868928),(6, 1, -1073846239195),(5, 3, -13734810461659),(4, 1, -3866520561794),(3, 2, -11142016107914),(2, 1, -5571167502583),(1, 1, -6844176191815),(0, 1, -6844255916128)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,63,[]⟩,⟨3,30,[]⟩]
def batchB002 : List Choice := [⟨5,25,[]⟩,⟨7,15,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R06350

namespace NOTTKernel.R06350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06350

namespace NOTTKernel.R06350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06350

namespace NOTTKernel.R06350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06350

namespace NOTTKernel.R06350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06350

namespace NOTTKernel.R06350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06350

namespace NOTTKernel.R06350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R06350

namespace NOTTKernel.R06350
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,15,31],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06350
