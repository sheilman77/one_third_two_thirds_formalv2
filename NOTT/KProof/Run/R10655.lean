import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,63,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011641352454,[],[[15107783242160000,7,4,5],[174461083789200000,2,6,7],[25000000000000000000,32,8,200,1849,9245,3],[12934836060000000,1,0],[12934836060000000,1,1],[12934836060000000,1,2],[12934836060000000,1,3],[12934836060000000,1,4],[12934836060000000,1,5],[12934836060000000,1,6],[12934836060000000,1,7],[12934836060000000,1,8]]⟩
def wire : List Int := ([9,7,-43476612026097,16,0,0,0,5011641352453,0,0,1,1,0,5010347868847,0,1,0,1293483606,2,1,0,5010347868847,0,1,0,1293483606,3,2,1,5009054385241,0,2,2,2586967212,1,2586967212,5,2,1,5009054385241,0,1,1,2586967212,7,3,1,5007760901635] ++ ([0,2,5,3880450818,3,3880450818,15,4,1,5381971370513,0,1,7,-1496841875512,31,5,1,3494395610208,0,1,15,9437878801525,47,5,1,6891456211123,0,1,15,-7547424203050,63,6,1,5003880450818,0,2,47,11325454561830,31,-9056909043660,95,6,1,3880450818,0,1,31,20943090956340] ++ [127,7,1,1513365291428,0,2,95,-10566393884270,63,24433606115730,191,7,1,8491808642996,0,1,63,-24415497345246,255,8,1,5001293483606,0,2,191,27924121275120,127,-27903425537424,447,8,1,3490515159390,0,1,191,40010347868848,511,9,1,0,0,2,447,31414636434510,255,45011641352454]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,191,255,447,511],16,511,-43476612026097,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5011641352453,0,35433710714749,[],[0,1,2,3,5,7,15,31,47,63,95,127,191,255,447,511]⟩] (HAppend.hAppend [⟨1,5010347868847,0,35432417231143,[(0, 1293483606)],[1,3,5,7,15,31,47,63,95,127,191,255,447,511]⟩] [⟨2,5010347868847,0,35432417231143,[(0, 1293483606)],[2,3,7,15,31,47,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5009054385241,0,35429830263931,[(2, 2586967212),(1, 2586967212)],[3,7,15,31,47,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5009054385241,0,35429830263931,[(1, 2586967212)],[5,7,15,31,47,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5007760901635,0,35425949813113,[(5, 3880450818),(3, 3880450818)],[7,15,31,47,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5381971370513,0,36922791688625,[(7, -1496841875512)],[15,31,47,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,3494395610208,0,27484912887100,[(15, 9437878801525)],[31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,6891456211123,0,52867276492590,[(15, -7547424203050)],[47,63,127,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,5003880450818,0,41541821930760,[(47, 11325454561830),(31, -9056909043660)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,3880450818,0,6541821930760,[(31, 20943090956340)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,1513365291428,0,17108215815030,[(95, -10566393884270),(63, 24433606115730)],[127,255,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,8491808642996,0,71424984303358,[(63, -24415497345246)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,5001293483606,0,45011641352454,[(191, 27924121275120),(127, -27903425537424)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨14,3490515159390,0,31414636434510,[(191, 40010347868848)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,0,0,0,[(447, 31414636434510),(255, 45011641352454)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,95,127,191,255,447]⟩
def initial : Sparse.Cells := [(15, 21, 26349268143447),(14, 6, -163748054508291),(13, 15, -673565116242132),(12, 6, -403810141721379),(11, 9, -186168872334657),(10, 3, -43754169726324),(9, 6, -257317157649903),(8, 3, -157539351609069),(7, 3, -106583442595344),(6, 3, -134897078999919),(5, 3, -130406553373383),(4, 1, -43472731575279),(3, 2, -86945463150558),(2, 1, -43475318542491),(1, 1, -43475318542491),(0, 1, -43476612026097)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,5,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨15,5,[]⟩,⟨31,8,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10655

namespace NOTTKernel.R10655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10655

namespace NOTTKernel.R10655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10655

namespace NOTTKernel.R10655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10655

namespace NOTTKernel.R10655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10655

namespace NOTTKernel.R10655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10655

namespace NOTTKernel.R10655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,63,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10655
