import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,23,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007749808587,[],[[256576385522000000,0,6,7],[22646924498640000,7,5,6],[258477184745800000,4,6,7],[25847718474580000000,32,8,100,997,9970,5],[8610898430000000,1,0],[8610898430000000,1,1],[8610898430000000,1,2],[8610898430000000,1,3],[8610898430000000,1,4],[8610898430000000,1,5],[8610898430000000,1,6],[8610898430000000,1,7],[8610898430000000,1,8]]⟩
def wire : List Int := (([9,7,-24915959449116,24,0,0,0,2592521656042,0,0,1,1,0,2591660566199,0,1,0,861089843,2,1,0,2591660566199,0,1,0,861089843,3,2,1,2590799476356,0,2,2,1722179686,1,1722179686,5,2,1,2590799476356,0,1,1,1722179686,7,3,1,2589938386513] ++ [0,2,5,2583269529,3,2583269529,11,3,1,2589938386513,0,1,3,2583269529,15,4,1,3340137995579,0,2,11,-3000798436264,7,-3000798436264,21,3,1,2589938386513,0,1,5,2583269529,23,4,1,2777248687165,0,2,21,-749241202608,7,-749241202608,31,5,1,3527448296231,0,2]) ++ ([23,-3750998045330,15,-936551503260,47,5,1,511695147459,0,1,15,14142214240600,63,6,1,699005448111,0,2,47,-1123861803912,31,16970657088720,79,5,1,2831026117648,0,1,15,2545559389655,95,6,1,3018336418300,0,2,79,-1123861803912,31,3054671267586,111,6,1,2583269528,0,2,79,16970657088720] ++ ([47,3054671267586,127,7,1,189893570180,0,3,111,-1311172104564,95,19799099936840,63,3563783145517,151,5,1,5172988054286,0,1,23,-9412932980385,159,6,1,5923187663352,0,2,151,-4501197654396,31,-11808672347506,191,7,1,3094744815232,0,2,159,19799099936840,63,-14204411714627,223,7,1,5414075785421,0,2] ++ [159,3563783145517,95,-16770175569847,255,8,1,2585632937301,0,3,223,22627542784960,191,4072895023448,127,-19165914936968,447,8,1,509111877931,0,1,191,20685063498408,511,9,1,0,0,2,447,4582006901379,255,23270696435709])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511],24,511,-24915959449116,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2592521656042,0,16994863005157,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩] [⟨1,2591660566199,0,16994001915314,[(0, 861089843)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,2591660566199,0,16994001915314,[(0, 861089843)],[2,3,7,11,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩] (HAppend.hAppend [⟨3,2590799476356,0,16992279735628,[(2, 1722179686),(1, 1722179686)],[3,7,11,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2590799476356,0,16992279735628,[(1, 1722179686)],[5,7,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2589938386513,0,16989696466099,[(5, 2583269529),(3, 2583269529)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2589938386513,0,16989696466099,[(3, 2583269529)],[11,15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3340137995579,0,19990494902363,[(11, -3000798436264),(7, -3000798436264)],[15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,2589938386513,0,20138982485040,[(5, 2583269529)],[21,23,31,63,95,127,151,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2777248687165,0,20888223687648,[(21, -749241202608),(7, -749241202608)],[23,31,63,95,127,151,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,3527448296231,0,24639221732978,[(23, -3750998045330),(15, -936551503260)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,511695147459,0,5848280661763,[(15, 14142214240600)],[47,63,111,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,699005448111,0,7668564644258,[(47, -1123861803912),(31, 16970657088720)],[63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,2831026117648,0,19764266482897,[(15, 2545559389655)],[79,95,111,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,3018336418300,0,23903881435581,[(79, -1123861803912),(31, 3054671267586)],[95,127,223,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,2583269528,0,2793609394177,[(79, 16970657088720),(47, 3054671267586)],[111,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,189893570180,0,4104781498741,[(111, -1311172104564),(95, 19799099936840),(63, 3563783145517)],[127,255,511]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨17,5172988054286,0,40564972682231,[(23, -9412932980385)],[151,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,5923187663352,0,45066170336627,[(151, -4501197654396),(31, -11808672347506)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,3094744815232,0,25267070399787,[(159, 19799099936840),(63, -14204411714627)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,5414075785421,0,45898239220669,[(159, 3563783145517),(95, -16770175569847)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,2585632937301,0,23270696435709,[(223, 22627542784960),(191, 4072895023448),(127, -19165914936968)],[255,511]⟩] (List.replicate 191 (default : Site)))) (HAppend.hAppend [⟨22,509111877931,0,4582006901379,[(191, 20685063498408)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 4582006901379),(255, 23270696435709)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(23, 119, 98831487511309),(22, 27, -93051426995662),(21, 92, -2072735343915490),(20, 27, -1081755100357888),(19, 27, -651548141452678),(18, 13, -526459552997236),(17, 4, -140291868372204),(16, 38, -332039155327156),(15, 10, -95550403530415),(14, 14, -366842270274515),(13, 5, -126830159783335),(12, 14, -183615123629584),(11, 5, -68846885528610),(10, 9, -261884842879894),(9, 4, -102640136450664),(8, 1, -24910792910058),(7, 5, -139557956731610),(6, 2, -49821585820116),(5, 3, -74732378730174),(4, 1, -24913376179587),(3, 2, -49826752359174),(2, 1, -24915098359273),(1, 1, -24915098359273),(0, 1, -24915959449116)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,63,[]⟩]
def batchB001 : List Choice := [⟨5,53,[]⟩,⟨7,41,[]⟩]
def batchB003 : List Choice := [⟨11,40,[]⟩,⟨15,28,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩]
def batchB008 : List Choice := [⟨47,20,[]⟩,⟨63,4,[]⟩,⟨79,6,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R09280

namespace NOTTKernel.R09280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09280

namespace NOTTKernel.R09280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09280

namespace NOTTKernel.R09280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09280

namespace NOTTKernel.R09280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09280

namespace NOTTKernel.R09280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09280

namespace NOTTKernel.R09280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09280

namespace NOTTKernel.R09280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09280

namespace NOTTKernel.R09280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB008))
end NOTTKernel.R09280

namespace NOTTKernel.R09280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,23,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09280
