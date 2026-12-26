import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,11,15],5)
def packet : Insertion.Rows.Replay.Packet := ⟨25080000000000,250987080171182520,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,22,8,19,19,60],[[575248033938336000000,0,5,6],[44671486560096000000,7,2,3],[103510501517082000000000,1,5],[13440483748454400000000,1,6],[22893872395553412000000,22],[267257387403600000000,1,0],[267257387403600000000,1,1],[267257387403600000000,1,2],[267257387403600000000,1,3],[267257387403600000000,1,4],[1,33,7,0,228938723955534120000000000],[1,34,7,1,76312907985178040000000000],[1,33,13,1,686816171866602360000000000],[1,34,13,0,343408085933301180000000000],[1,33,15,1,457877447911068240000000000],[1,34,15,0,57234680988883530000000000],[1,33,23,0,228938723955534120000000000],[1,34,23,1,76312907985178040000000000],[1,33,31,1,228938723955534120000000000],[1,34,31,0,20812611268684920000000000],[1,33,47,1,457877447911068240000000000],[1,34,47,0,41625222537369840000000000],[1,33,63,1,686816171866602360000000000],[1,34,63,0,31218916903027380000000000],[1,33,79,1,457877447911068240000000000],[1,34,79,0,57234680988883530000000000],[1,33,95,1,686816171866602360000000000],[1,34,95,0,36148219571926440000000000],[1,33,111,1,915754895822136480000000000],[1,34,111,0,48197626095901920000000000],[1,33,127,1,2289387239555341200000000000],[1,34,127,0,38156453992589020000000000]]⟩
def wire : List Int := (([7,5,-3536116411351,19,0,0,0,471639841317,0,0,1,1,0,514844947367,0,1,0,-43205106050,2,1,0,470574221750,0,1,0,1065619567,3,2,0,513779327800,0,2,2,-86410212100,1,2131239134,5,2,1,291392627064,0,1,1,446904640606,7,3,1,290327007497] ++ [-3042779425247,2,5,3196858701,3,670356960909,9,2,1,691895302920,0,1,1,-354100711106,11,3,1,690829683353,0,2,9,3196858701,3,-531151066659,13,3,1,468442982617,13692507413608,2,9,670356960909,5,-531151066659,15,4,1,467377363050,2282084568934,3,13,4262478268,11,893809281212,7,-708201422212,23,4]) ++ ([1,289261387930,-3042779425247,1,7,4262478268,31,5,1,466311743483,829848934158,2,23,-885251777765,15,5328097835,43,4,1,278108385438,0,1,11,1650885191660,47,5,1,54656065135,1659697868316,2,43,1117261601515,15,2063606489575,63,6,1,53590445568,1244773401237,2,47,6393717402,31,2476327787490,79,5,1,413786917482] ++ [2282084568934,1,15,497317472632,95,6,1,412721297915,1441316569853,2,79,6393717402,31,550907918200,111,6,1,1065619567,1921755426471,2,79,2476327787490,47,321542673408,127,7,1,0,1521389712623,3,111,7459336969,95,2889049085405,63,375133118976]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,79,95,111,127],19,127,-3536116411351,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,471639841317,0,2091303470997,[],[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,79,95,111,127]⟩] [⟨1,514844947367,0,2134508577047,[(0, -43205106050)],[1,3,5,7,9,11,13,15,23,31,43,47,63,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,470574221750,0,2268353826549,[(0, 1065619567)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127]⟩] [⟨3,513779327800,0,2354764038649,[(2, -86410212100),(1, 2131239134)],[3,7,11,15,23,31,43,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,291392627064,0,1687603936441,[(1, 446904640606)],[5,7,13,15,23,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,290327007497,-3042779425247,1684407077740,[(5, 3196858701),(3, 670356960909)],[7,15,23,31,47,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,691895302920,0,3067227939129,[(1, -354100711106)],[9,11,13,15,31,43,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,690829683353,0,3097148803552,[(9, 3196858701),(3, -531151066659)],[11,15,31,43,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,468442982617,13692507413608,2396870978220,[(9, 670356960909),(5, -531151066659)],[13,15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,467377363050,2282084568934,2392608499952,[(13, 4262478268),(11, 893809281212),(7, -708201422212)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,289261387930,-3042779425247,1966209128701,[(7, 4262478268)],[23,31,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,466311743483,829848934158,2851460906466,[(23, -885251777765),(15, 5328097835)],[31,63,95,127]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,278108385438,0,1446263611892,[(11, 1650885191660)],[43,47,63,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,54656065135,1659697868316,329002010377,[(43, 1117261601515),(15, 2063606489575)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,53590445568,1244773401237,375133118976,[(47, 6393717402),(31, 2476327787490)],[63,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,413786917482,2282084568934,2483787124459,[(15, 497317472632)],[79,95,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,412721297915,1441316569853,2889049085405,[(79, 6393717402),(31, 550907918200)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,1065619567,1921755426471,7459336969,[(79, 2476327787490),(47, 321542673408)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,1521389712623,0,[(111, 7459336969),(95, 2889049085405),(63, 375133118976)],[127]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,43,47,63,79,95,111]⟩
def initial : Sparse.Cells := [(18, 60, 56127217048622),(17, 19, 21382356419827),(16, 19, -29192050728995),(15, 8, -5304404508690),(14, 22, 650322715202),(13, 11, 3339169221108),(12, 3, -7238523210295),(11, 11, -29998783059718),(10, 3, -18102708219364),(9, 8, -9282944289746),(8, 2, 20458381616164),(7, 3, -12191178785275),(6, 1, -3933422228507),(5, 3, -18115495654168),(4, 1, -3132416876795),(3, 2, -7198651282151),(2, 1, -3535050791784),(1, 1, -3579321517401),(0, 1, -3536116411351)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,14,[5,11]⟩]
def batchB001 : List Choice := [⟨7,96,[1,2,3,4,13,14,17,19,20,23,26,27,30,31,34,36,37,40,41,44,45,48,49,53,54,57,58,59,62,63,66,67,70,71,77,78,79,80,83,84,87,88,91,92]⟩]
def batchB002 : List Choice := [⟨9,3,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,20,[1,2,3,4,7,8,11,12,15,16]⟩,⟨31,0,[]⟩,⟨43,2,[1]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R01812

namespace NOTTKernel.R01812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01812

namespace NOTTKernel.R01812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01812

namespace NOTTKernel.R01812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01812

namespace NOTTKernel.R01812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01812

namespace NOTTKernel.R01812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01812

namespace NOTTKernel.R01812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01812

namespace NOTTKernel.R01812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R01812

namespace NOTTKernel.R01812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,11,15],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01812
