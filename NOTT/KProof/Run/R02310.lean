import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,11,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005118751480,[],[[581849798336500000,0,2,3],[195032496899600000,0,4,5],[175410634112400000,0,5,6],[4777105504500000000,1,7],[6398439350000000,1,0],[6398439350000000,1,1],[6398439350000000,1,2],[6398439350000000,1,3],[6398439350000000,1,4],[6398439350000000,1,5],[6398439350000000,1,6]]⟩
def wire : List Int := (([8,2,-7673179211895,27,0,0,0,482189457995,0,0,1,1,0,481549614060,0,1,0,639843935,2,1,1,481549614060,0,1,0,639843935,3,2,1,480909770125,0,2,2,1279687870,1,1279687870,5,2,1,480909770125,0,1,1,1279687870,7,3,1,480269926190] ++ ([0,2,5,1919531805,3,1919531805,9,2,1,480909770125,0,1,1,5819777671235,11,3,1,480269926190,0,2,9,1919531805,3,5820417515170,13,3,1,480269926190,0,2,9,1919531805,5,1919531805,15,4,1,479630082255,0,3,13,2559375740,11,2559375740,7,2559375740,19,3] ++ [1,480269926190,0,1,3,1919531805,23,4,1,479630082255,0,2,19,2559375740,7,2559375740,27,4,1,479630082255,0,2,19,5821057359105,11,2559375740,31,5,1,478990238320,0,3,27,3199219675,23,3199219675,15,3199219675,37,3,1,480269926190,0,1,5,1952244500801,39,4])) ++ ([1,479630082255,0,2,37,2559375740,7,1952884344736,45,4,1,479630082255,0,2,37,2559375740,13,1952884344736,47,5,1,478990238320,0,3,45,3199219675,39,3199219675,15,1953524188671,55,5,1,478990238320,0,2,39,3199219675,23,3199219675,63,6,1,478350394385,0,3,55,3839063610] ++ ([47,3839063610,31,3839063610,75,4,1,479630082255,0,1,11,1756665716864,79,5,1,478990238320,0,2,75,3199219675,15,1757305560799,91,5,1,478990238320,0,2,75,3199219675,27,1757305560799,95,6,1,478350394385,0,3,91,3839063610,79,3839063610,31,1757945404734,111,6,1,478350394385] ++ [0,2,79,1954164032606,47,3839063610,127,7,1,477710550450,0,3,111,4478907545,95,4478907545,63,4478907545,255,8,1,0,0,1,127,3821684403600])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,75,79,91,95,111,127,255],27,255,-7673179211895,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,482189457995,0,3839600033780,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,75,79,91,95,111,127,255]⟩] (HAppend.hAppend [⟨1,481549614060,0,3838960189845,[(0, 639843935)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,75,79,91,95,111,127,255]⟩] [⟨2,481549614060,0,3838960189845,[(0, 639843935)],[2,3,7,11,15,19,23,27,31,39,47,55,63,75,79,91,95,111,127,255]⟩])) (HAppend.hAppend [⟨3,480909770125,0,3837680501975,[(2, 1279687870),(1, 1279687870)],[3,7,11,15,19,23,27,31,39,47,55,63,75,79,91,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,480909770125,0,3837680501975,[(1, 1279687870)],[5,7,13,15,23,31,37,39,45,47,55,63,79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,480269926190,0,3835760970170,[(5, 1919531805),(3, 1919531805)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,480909770125,0,3837680501975,[(1, 5819777671235)],[9,11,13,15,27,31,45,47,63,75,79,91,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,480269926190,0,3835760970170,[(9, 1919531805),(3, 5820417515170)],[11,15,27,31,47,63,75,79,91,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,480269926190,0,3835760970170,[(9, 1919531805),(5, 1919531805)],[13,15,31,45,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,479630082255,0,3833201594430,[(13, 2559375740),(11, 2559375740),(7, 2559375740)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,480269926190,0,3835760970170,[(3, 1919531805)],[19,23,27,31,55,63,91,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,479630082255,0,3833201594430,[(19, 2559375740),(7, 2559375740)],[23,31,55,63,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,479630082255,0,3833201594430,[(19, 5821057359105),(11, 2559375740)],[27,31,63,91,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,478990238320,0,3830002374755,[(27, 3199219675),(23, 3199219675),(15, 3199219675)],[31,63,95,127,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,480269926190,0,3835760970170,[(5, 1952244500801)],[37,39,45,47,55,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,479630082255,0,3833201594430,[(37, 2559375740),(7, 1952884344736)],[39,47,55,63,111,127,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,479630082255,0,3833201594430,[(37, 2559375740),(13, 1952884344736)],[45,47,63,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,478990238320,0,3830002374755,[(45, 3199219675),(39, 3199219675),(15, 1953524188671)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,478990238320,0,3830002374755,[(39, 3199219675),(23, 3199219675)],[55,63,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,478350394385,0,3826163311145,[(55, 3839063610),(47, 3839063610),(31, 3839063610)],[63,127,255]⟩] (List.replicate 11 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,479630082255,0,3833201594430,[(11, 1756665716864)],[75,79,91,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,478990238320,0,3830002374755,[(75, 3199219675),(15, 1757305560799)],[79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨22,478990238320,0,3830002374755,[(75, 3199219675),(27, 1757305560799)],[91,95,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,478350394385,0,3826163311145,[(91, 3839063610),(79, 3839063610),(31, 1757945404734)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,478350394385,0,3826163311145,[(79, 1954164032606),(47, 3839063610)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,477710550450,0,3821684403600,[(111, 4478907545),(95, 4478907545),(63, 4478907545)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨26,0,0,0,[(127, 3821684403600)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,75,79,91,95,111,127]⟩
def initial : Sparse.Cells := [(26, 105, 60360813444947),(25, 105, -340916048933053),(24, 26, -59327709974120),(23, 37, -78864585880272),(22, 8, -727817827048),(21, 11, -24274741445651),(20, 3, -282529344168),(19, 42, -203194038370886),(18, 9, -61170934099846),(17, 15, -56606358841285),(16, 3, -11330869427282),(15, 4, -22865823214196),(14, 1, -5719015179289),(13, 18, -85577986101375),(12, 5, -9241413945900),(11, 5, -38333903862725),(10, 2, -15338680296570),(9, 8, -38060254246900),(8, 2, -9520182313205),(7, 3, -5552526494760),(6, 1, -1852761696725),(5, 3, -23008020444855),(4, 1, -7671259680090),(3, 2, -15342519360180),(2, 1, -7672539367960),(1, 1, -7672539367960),(0, 1, -7673179211895)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,81,[]⟩]
def batchB001 : List Choice := [⟨3,51,[]⟩,⟨5,36,[]⟩]
def batchB003 : List Choice := [⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩,⟨19,16,[]⟩,⟨23,8,[]⟩,⟨27,3,[]⟩,⟨31,2,[]⟩,⟨37,6,[]⟩,⟨39,4,[]⟩,⟨45,3,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]
def batchB022 : List Choice := [⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB022))⟩
end NOTTKernel.R02310

namespace NOTTKernel.R02310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02310

namespace NOTTKernel.R02310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02310

namespace NOTTKernel.R02310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02310

namespace NOTTKernel.R02310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02310

namespace NOTTKernel.R02310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02310

namespace NOTTKernel.R02310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02310

namespace NOTTKernel.R02310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB022 : batchB022.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02310

namespace NOTTKernel.R02310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB022))
end NOTTKernel.R02310

namespace NOTTKernel.R02310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,11,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02310
