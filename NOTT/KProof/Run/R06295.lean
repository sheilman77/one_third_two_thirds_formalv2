import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,11,31],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001936301149,[],[[330408740130900000,0,1,2],[511520117527100000,0,2,3],[133955809470400000,0,5,6],[241153328715000000,27,7958],[2766144500000000,1,0],[2766144500000000,1,1],[2766144500000000,1,2],[2766144500000000,1,3],[2766144500000000,1,4],[2766144500000000,1,5],[2766144500000000,1,6]]⟩
def wire : List Int := (([7,6,-5186003908288,17,0,0,0,243089629865,-1446919972290,0,1,1,0,242813015415,-1446919972290,1,0,276614450,2,1,1,242813015415,0,1,0,276614450,3,2,1,242536400965,0,2,2,553228900,1,553228900,5,2,1,242536400965,-1446919972290,1,1,3304640630209,7,3,1,242259786515] ++ [0,2,5,829843350,3,829843350,9,2,1,242536400965,-1446919972290,1,1,5115754404171,11,3,1,242259786515,0,2,9,829843350,3,5116031018621,13,3,1,242259786515,-1446919972290,2,9,3304917244659,5,829843350,15,4,1,241983172065,0,3,13,1106457800,11,1106457800,7,1106457800,23,4]) ++ ([1,241983172065,0,1,7,1106457800,31,5,1,241706557615,0,2,23,1383072250,15,1383072250,43,4,1,241983172065,0,1,11,1106457800,47,5,1,241706557615,0,2,43,1383072250,15,1383072250,63,6,1,241429943165,0,2,47,1659686700,31,1659686700,95,6,1,276614450] ++ [0,1,31,2788137753694,127,7,1,0,0,2,95,1936301150,63,1690009602155]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,95,127],17,127,-5186003908288,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,243089629865,-1446919972290,1695818505605,[],[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,95,127]⟩] (HAppend.hAppend [⟨1,242813015415,-1446919972290,1695541891155,[(0, 276614450)],[1,3,5,7,9,11,13,15,23,31,43,47,63,95,127]⟩] [⟨2,242813015415,0,1695541891155,[(0, 276614450)],[2,3,7,11,15,23,31,43,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,242536400965,0,1694988662255,[(2, 553228900),(1, 553228900)],[3,7,11,15,23,31,43,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,242536400965,-1446919972290,1694988662255,[(1, 3304640630209)],[5,7,13,15,23,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,242259786515,0,1694158818905,[(5, 829843350),(3, 829843350)],[7,15,23,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,242536400965,-1446919972290,1694988662255,[(1, 5115754404171)],[9,11,13,15,31,43,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,242259786515,0,1694158818905,[(9, 829843350),(3, 5116031018621)],[11,15,31,43,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,242259786515,-1446919972290,1694158818905,[(9, 3304917244659),(5, 829843350)],[13,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,241983172065,0,1693052361105,[(13, 1106457800),(11, 1106457800),(7, 1106457800)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,241983172065,0,1693052361105,[(7, 1106457800)],[23,31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,241706557615,0,1691669288855,[(23, 1383072250),(15, 1383072250)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨12,241983172065,0,1693052361105,[(11, 1106457800)],[43,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,241706557615,0,1691669288855,[(43, 1383072250),(15, 1383072250)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,241429943165,0,1690009602155,[(47, 1659686700),(31, 1659686700)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,276614450,0,1936301150,[(31, 2788137753694)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(95, 1936301150),(63, 1690009602155)],[127]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,43,47,63,95]⟩
def initial : Sparse.Cells := [(16, 33, 9979313180804),(15, 11, 7346267990036),(14, 22, -34568465369292),(13, 11, -11281731176094),(12, 3, -204109765551),(11, 11, -23323247300598),(10, 3, -12245625890055),(9, 8, -11092835205293),(8, 2, -1539152409867),(7, 3, -207429138951),(6, 1, -1516892861957),(5, 3, -12248945263455),(4, 1, -3328006635919),(3, 2, -10370348129876),(2, 1, -5185727293838),(1, 1, -6632647266128),(0, 1, -6632923880578)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,73,[]⟩]
def batchB001 : List Choice := [⟨3,34,[]⟩,⟨5,25,[]⟩,⟨7,15,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R06295

namespace NOTTKernel.R06295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06295

namespace NOTTKernel.R06295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06295

namespace NOTTKernel.R06295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06295

namespace NOTTKernel.R06295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06295

namespace NOTTKernel.R06295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06295

namespace NOTTKernel.R06295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R06295

namespace NOTTKernel.R06295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,11,31],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06295
