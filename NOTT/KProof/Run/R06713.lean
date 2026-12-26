import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,1,5,63],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027764678886,[],[[50000000000000000,7,3,4],[48313594861460000000,1,6],[172606896552000000000,5,4,6],[39663826980000000,1,0],[39663826980000000,1,1],[39663826980000000,1,2],[39663826980000000,1,3],[39663826980000000,1,4],[39663826980000000,1,5]]⟩
def wire : List Int := (([7,3,-38840075033683,21,0,0,0,4855157782334,0,0,1,1,1,6266548296188,0,1,0,-1411390513854,2,1,1,4851191399636,0,1,0,3966382698,3,2,1,6262581913490,0,2,2,-2822781027708,1,7932765396,5,2,1,6262581913490,0,1,1,7932765396,7,3,1,6258615530792] ++ [0,2,5,11899148094,3,11899148094,11,3,1,15865530792,0,1,3,18740149148094,15,4,1,11899148094,0,2,11,15865530792,7,24986865530792,17,2,1,10917368120386,0,1,1,-9301639648396,19,3,1,10913401737688,0,2,17,11899148094,3,-13952459472594,21,3,1,10913401737688,0,2]) ++ ([17,11899148094,5,-13952459472594,23,4,1,10909435354990,0,3,21,15865530792,19,15865530792,7,-18603279296792,27,4,1,4666685354990,0,2,19,24986865530792,11,-18603279296792,31,5,1,4662718972292,0,3,27,19831913490,23,31233581913490,15,-23254099120990,37,3,1,6258615530792,0,1,5,11899148094,39,4] ++ ([1,6254649148094,0,2,37,15865530792,7,15865530792,47,5,1,7932765396,0,2,39,31233581913490,15,19831913490,53,4,1,10909435354990,0,2,37,-18603279296792,21,15865530792,55,5,1,10905468972292,0,3,53,19831913490,39,-23254099120990,23,19831913490,63,6,1,4658752589594,0,3,55,37480298296188] ++ [47,-27904918945188,31,23798296188,127,7,1,0,0,1,63,32611268127158])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,127],21,127,-38840075033683,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4855157782334,0,20663381129336,[],[0,1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,127]⟩] [⟨1,6266548296188,0,23490128539742,[(0, -1411390513854)],[1,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,127]⟩]) (HAppend.hAppend [⟨2,4851191399636,0,20659414746638,[(0, 3966382698)],[2,3,7,11,15,19,23,27,31,39,47,55,63,127]⟩] [⟨3,6262581913490,0,23482195774346,[(2, -2822781027708),(1, 7932765396)],[3,7,11,15,19,23,27,31,39,47,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6262581913490,0,29724945774346,[(1, 7932765396)],[5,7,15,21,23,31,37,39,47,53,55,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6258615530792,0,29713046626252,[(5, 11899148094),(3, 11899148094)],[7,15,23,31,39,47,55,63,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,15865530792,0,4742046626252,[(3, 18740149148094)],[11,15,27,31,47,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,11899148094,0,4726181095460,[(11, 15865530792),(7, 24986865530792)],[15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,10917368120386,0,57653663015722,[(1, -9301639648396)],[17,19,21,23,27,31,53,55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,10913401737688,0,57641763867628,[(17, 11899148094),(3, -13952459472594)],[19,23,27,31,55,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨10,10913401737688,0,63884513867628,[(17, 11899148094),(5, -13952459472594)],[21,23,31,53,55,63,127]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,10909435354990,0,63868648336836,[(21, 15865530792),(19, 15865530792),(7, -18603279296792)],[23,31,55,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,4666685354990,0,32654898336836,[(19, 24986865530792),(11, -18603279296792)],[27,31,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4662718972292,0,32635066423346,[(27, 19831913490),(23, 31233581913490),(15, -23254099120990)],[31,63,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,6258615530792,0,35955796626252,[(5, 11899148094)],[37,39,47,53,55,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,6254649148094,0,35939931095460,[(37, 15865530792),(7, 15865530792)],[39,47,55,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,7932765396,0,4706349181970,[(39, 31233581913490),(15, 19831913490)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,10909435354990,0,70111398336836,[(37, -18603279296792),(21, 15865530792)],[53,55,63,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,10905468972292,0,70091566423346,[(53, 19831913490),(39, -23254099120990),(23, 19831913490)],[55,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,4658752589594,0,32611268127158,[(55, 37480298296188),(47, -27904918945188),(31, 23798296188)],[63,127]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(63, 32611268127158)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63]⟩
def initial : Sparse.Cells := [(20, 42, 129047387051874),(19, 42, -1240625874288762),(18, 15, -858543568708515),(17, 3, -162540380171829),(16, 9, -128784996397541),(15, 4, -162278429309572),(14, 1, -40231633634047),(13, 18, -564785882450218),(12, 5, -166016633619715),(11, 8, -440926513791544),(10, 2, -103737198302574),(9, 3, -159348547453861),(8, 1, -49553105195933),(7, 5, -91540054309379),(6, 2, -44422124164646),(5, 3, -122110257798693),(4, 1, -40243532782141),(3, 2, -81902422460834),(2, 1, -38836108650985),(1, 1, -40251465547537),(0, 1, -38840075033683)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,51,[]⟩]
def batchB001 : List Choice := [⟨2,54,[]⟩,⟨3,36,[]⟩]
def batchB003 : List Choice := [⟨5,8,[]⟩,⟨7,6,[]⟩,⟨11,13,[]⟩,⟨15,4,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,3,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R06713

namespace NOTTKernel.R06713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06713

namespace NOTTKernel.R06713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06713

namespace NOTTKernel.R06713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06713

namespace NOTTKernel.R06713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06713

namespace NOTTKernel.R06713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06713

namespace NOTTKernel.R06713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06713

namespace NOTTKernel.R06713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R06713

namespace NOTTKernel.R06713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,1,5,63],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06713
