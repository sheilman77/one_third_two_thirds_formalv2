import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07975
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10069654680255,[],[[38459644912150000,7,5,6],[30770177543920000,7,6,7],[153850887719600000000,25,7,20,173],[87068350320000000,1,0],[87068350320000000,1,1],[87068350320000000,1,2],[87068350320000000,1,3],[87068350320000000,1,4],[87068350320000000,1,5],[87068350320000000,1,6],[87068350320000000,1,7]]⟩
def wire : List Int := (([8,1,-23275931274977,20,0,0,0,3146672434646,0,0,1,1,1,3137965599614,0,1,0,8706835032,2,1,1,3137965599614,0,1,0,8706835032,3,2,1,3894051527437,0,2,2,-1512171855646,1,-1512171855646,5,2,1,3129258764582,0,1,1,17413670064,7,3,1,3885344692405] ++ [0,2,5,-2268257783469,3,26120505096,15,4,1,4832552331665,0,1,7,-3788830557040,31,5,1,4823845496633,0,1,15,43534175160,63,6,1,13259696095,0,1,31,28863514803228,79,5,1,4827999470602,0,1,15,22764305315,95,6,1,4819292635570,0,2,79,52241010192,31,27317166378]) ++ ([127,7,1,8706835032,0,2,95,33674100603766,63,31870027441,131,3,1,3885344692405,0,1,3,26120505096,135,4,1,3876637857373,0,2,131,34827340128,7,34827340128,143,5,1,4823845496633,0,2,135,-4736038196300,15,43534175160,159,6,1,4815138661601,0,2,143,52241010192,31,52241010192] ++ [191,7,1,4552861063,0,2,159,33674100603766,63,60947845224,207,6,1,4819292635570,0,2,143,27317166378,79,52241010192,223,7,1,4810585800538,0,3,207,60947845224,159,31870027441,95,60947845224,255,8,1,0,0,3,223,38484686404304,191,36422888504,127,69654680256]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,131,135,143,159,191,207,223,255],20,255,-23275931274977,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3146672434646,0,22973451876703,[],[0,1,2,3,5,7,15,31,63,79,95,127,131,135,143,159,191,207,223,255]⟩] [⟨1,3137965599614,0,22964745041671,[(0, 8706835032)],[1,3,5,7,15,31,63,79,95,127,131,135,143,159,191,207,223,255]⟩]) (HAppend.hAppend [⟨2,3137965599614,0,23729537804526,[(0, 8706835032)],[2,3,7,15,31,63,79,95,127,131,135,143,159,191,207,223,255]⟩] [⟨3,3894051527437,0,25241709660172,[(2, -1512171855646),(1, -1512171855646)],[3,7,15,31,63,79,95,127,131,135,143,159,191,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3129258764582,0,22947331371607,[(1, 17413670064)],[5,7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3885344692405,0,25215589155076,[(5, -2268257783469),(3, 26120505096)],[7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4832552331665,0,29004419712116,[(7, -3788830557040)],[15,31,63,79,95,127,143,159,191,207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,4823845496633,0,28960885536956,[(15, 43534175160)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,13259696095,0,97370733728,[(31, 28863514803228)],[63,127,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,4827999470602,0,33795996294214,[(15, 22764305315)],[79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4819292635570,0,33743755284022,[(79, 52241010192),(31, 27317166378)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,8706835032,0,69654680256,[(95, 33674100603766),(63, 31870027441)],[127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3885344692405,0,29061553646290,[(3, 26120505096)],[131,135,143,159,191,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,3876637857373,0,29026726306162,[(131, 34827340128),(7, 34827340128)],[135,143,159,191,207,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,4823845496633,0,33762764502462,[(135, -4736038196300),(15, 43534175160)],[143,159,191,207,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4815138661601,0,33710523492270,[(143, 52241010192),(31, 52241010192)],[159,191,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,4552861063,0,36422888504,[(159, 33674100603766),(63, 60947845224)],[191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4819292635570,0,38545634249528,[(143, 27317166378),(79, 52241010192)],[207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,4810585800538,0,38484686404304,[(207, 60947845224),(159, 31870027441),(95, 60947845224)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 38484686404304),(191, 36422888504),(127, 69654680256)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,31,63,79,95,127,131,135,143,159,191,207,223]⟩
def initial : Sparse.Cells := [(19, 51, 348591161722225),(18, 28, -811186857217249),(17, 11, -320245293804085),(16, 14, 50944391862764),(15, 11, -319983593444038),(14, 8, -234297735276170),(13, 5, -124357035014690),(12, 2, -49506551580990),(11, 9, 30125595194838),(10, 6, -172344653639785),(9, 3, -86322818889515),(8, 3, 330035129704),(7, 3, -86260509279980),(6, 3, -86391111805460),(5, 3, -75024620134340),(4, 1, -23249810769881),(3, 2, -49558792591182),(2, 1, -23267224439945),(1, 1, -23267224439945),(0, 1, -23275931274977)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07975

namespace NOTTKernel.R07975
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07975

namespace NOTTKernel.R07975
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07975

namespace NOTTKernel.R07975
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07975

namespace NOTTKernel.R07975
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07975

namespace NOTTKernel.R07975
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07975

namespace NOTTKernel.R07975
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07975
