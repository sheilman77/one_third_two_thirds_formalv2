import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02502
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004420658564,[],[[414793349320700000,0,3,4],[516014954969500000,0,4,5],[3459584785490000,7,2,3],[3465900012010000000,1,6],[6315226520000000,1,0],[6315226520000000,1,1],[6315226520000000,1,2],[6315226520000000,1,3],[6315226520000000,1,4],[6315226520000000,1,5]]⟩
def wire : List Int := (([7,2,-5906758864865,22,0,0,0,350379137112,0,0,1,1,0,435735594304,0,1,0,-85356457192,2,1,1,349747614460,0,1,0,631522652,3,2,1,435104071652,0,2,2,-170712914384,1,1263045304,5,2,1,3157613260,0,1,1,865155962088,7,3,1,2526090608] ++ [0,2,5,1894567956,3,1297733943132,9,2,1,781062550201,0,1,1,-690653911794,11,3,1,780431027549,0,2,9,1894567956,3,-1035980867691,13,3,1,348484569157,0,2,9,1297733943132,5,-1035980867691,15,4,1,347853046505,0,3,13,2526090608,11,1730311924176,7,-1381307823588,19,3]) ++ ([1,434472549000,0,1,3,4149828061163,23,4,1,1894567956,0,2,19,1730311924176,7,4150459583815,27,4,1,779799504897,0,2,19,-1381307823588,11,2526090608,31,5,1,347221523853,0,3,27,2162889905220,23,-1726634779485,15,3157613260,37,3,1,2526090608,0,1,5,5162044117651,39,4] ++ ([1,1894567956,0,2,37,2526090608,7,5162675640303,45,4,1,347853046505,0,2,37,-1381307823588,13,5162675640303,47,5,1,347221523853,0,3,45,3157613260,39,-1726634779485,15,5163307162955,55,5,1,1263045304,0,2,39,4151091106467,23,3157613260,63,6,1,346590001201,0,3,55,-2071961735382] ++ [47,3789135912,31,3789135912,111,6,1,631522652,0,1,47,2079540007206,127,7,1,0,0,2,111,4420658564,63,2426130008407])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,111,127],22,127,-5906758864865,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,350379137112,0,1833463006843,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,111,127]⟩] [⟨1,435735594304,0,1918819464035,[(0, -85356457192)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,111,127]⟩]) (HAppend.hAppend [⟨2,349747614460,0,2178789962739,[(0, 631522652)],[2,3,7,11,15,19,23,27,31,39,47,55,63,111,127]⟩] (HAppend.hAppend [⟨3,435104071652,0,2349502877123,[(2, -170712914384),(1, 1263045304)],[3,7,11,15,19,23,27,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3157613260,0,1053663501947,[(1, 865155962088)],[5,7,13,15,23,31,37,39,45,47,55,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2526090608,0,1051768933991,[(5, 1894567956),(3, 1297733943132)],[7,15,23,31,39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,781062550201,0,3733336791319,[(1, -690653911794)],[9,11,13,15,27,31,45,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,780431027549,0,4163388681755,[(9, 1894567956),(3, -1035980867691)],[11,15,27,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,348484569157,0,2435602848187,[(9, 1297733943132),(5, -1035980867691)],[13,15,31,45,47,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,347853046505,0,2433076757579,[(13, 2526090608),(11, 1730311924176),(7, -1381307823588)],[15,31,47,63,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,434472549000,0,2087637810461,[(3, 4149828061163)],[19,23,27,31,55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,1894567956,0,357325886285,[(19, 1730311924176),(7, 4150459583815)],[23,31,55,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,779799504897,0,4592809049539,[(19, -1381307823588),(11, 2526090608)],[27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,347221523853,0,2429919144319,[(27, 2162889905220),(23, -1726634779485),(15, 3157613260)],[31,63,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,2526090608,0,359851976893,[(5, 5162044117651)],[37,39,45,47,55,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,1894567956,0,357325886285,[(37, 2526090608),(7, 5162675640303)],[39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,347853046505,0,2087118279030,[(37, -1381307823588),(13, 5162675640303)],[45,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,347221523853,0,2083960665770,[(45, 3157613260),(39, -1726634779485),(15, 5163307162955)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,1263045304,0,354168273025,[(39, 4151091106467),(23, 3157613260)],[55,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,346590001201,0,2426130008407,[(55, -2071961735382),(47, 3789135912),(31, 3789135912)],[63,127]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨20,631522652,0,4420658564,[(47, 2079540007206)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(111, 4420658564),(63, 2426130008407)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,111]⟩
def initial : Sparse.Cells := [(21, 57, 29935640218097),(20, 15, 18048262750866),(19, 42, -90076392764323),(18, 9, 15095177571942),(17, 15, -13144837357224),(16, 3, -2568847303679),(15, 4, 928348330100),(14, 1, 35084757682),(13, 18, -73504118845699),(12, 5, -27343602721003),(11, 5, -2453323250326),(10, 2, -3768036411024),(9, 8, -45913729409125),(8, 2, -11547975518379),(7, 3, -20820528934627),(6, 1, -6682769233851),(5, 3, -14597289439099),(4, 1, -5126959359969),(3, 2, -12067692533350),(2, 1, -5906127342213),(1, 1, -5992115322057),(0, 1, -5906758864865)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,51,[]⟩,⟨3,30,[]⟩]
def batchB002 : List Choice := [⟨5,48,[]⟩,⟨7,14,[]⟩,⟨9,26,[]⟩]
def batchB005 : List Choice := [⟨11,15,[]⟩,⟨13,10,[]⟩,⟨15,6,[]⟩,⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R02502

namespace NOTTKernel.R02502
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02502

namespace NOTTKernel.R02502
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02502

namespace NOTTKernel.R02502
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02502

namespace NOTTKernel.R02502
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02502

namespace NOTTKernel.R02502
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02502

namespace NOTTKernel.R02502
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02502

namespace NOTTKernel.R02502
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB005))
end NOTTKernel.R02502

namespace NOTTKernel.R02502
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02502
