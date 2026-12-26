import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,15,143],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10087287877882,[],[[2500000000000000000000,5,7,8],[2500000000000000,28,4,7,3],[2500000000000000,28,5,7,3],[12500000000000000000,32,8,200,1849,9245,3],[96986530980000000,1,0],[96986530980000000,1,1],[96986530980000000,1,2],[96986530980000000,1,3],[96986530980000000,1,4],[96986530980000000,1,5],[96986530980000000,1,6],[96986530980000000,1,7],[96986530980000000,1,8]]⟩
def wire : List Int := (([9,7,-14617900913417,31,0,0,0,2587287877882,0,0,1,1,0,2577589224784,0,1,0,9698653098,2,1,0,2577589224784,0,1,0,9698653098,3,2,1,2567890571686,0,2,2,19397306196,1,19397306196,5,2,1,2567890571686,0,1,1,19397306196,7,3,1,2558191918588] ++ ([0,2,5,29095959294,3,29095959294,15,4,1,5048493265490,0,1,7,-9961205387608,23,4,1,48493265490,0,1,7,10038794612392,31,5,1,2538794612392,0,2,23,-12451506734510,15,12548493265490,47,5,1,2538794612392,0,1,15,12548493265490,63,6,1,29095959294,0,2,47,15058191918588] ++ [31,15058191918588,79,5,1,5038794612392,0,1,15,48493265490,95,6,1,2529095959294,0,2,79,15058191918588,31,58191918588,111,6,1,2529095959294,0,2,79,15058191918588,47,58191918588,127,7,1,19397306196,0,3,111,17567890571686,95,17567890571686,63,67890571686,143,5,1,5038794612392,0,1])) ++ (([15,48493265490,159,6,1,2529095959294,0,2,143,15058191918588,31,58191918588,175,6,1,2529095959294,0,2,143,15058191918588,47,58191918588,191,7,1,19397306196,0,3,175,17567890571686,159,17567890571686,63,67890571686,207,6,1,5029095959294,0,2,143,58191918588,79,58191918588,223,7,1,2519397306196] ++ [0,3,207,17567890571686,159,67890571686,95,67890571686,239,7,1,2519397306196,0,3,207,17567890571686,175,67890571686,111,67890571686,255,8,1,9698653098,0,4,239,20077589224784,223,20077589224784,191,77589224784,127,77589224784,399,6,1,5029095959294,0,1,143,58191918588,415,7,1,2519397306196,0,2]) ++ ([399,17567890571686,159,67890571686,431,7,1,2519397306196,0,2,399,17567890571686,175,67890571686,447,8,1,9698653098,0,3,431,20077589224784,415,20077589224784,191,77589224784,463,7,1,5019397306196,0,2,399,67890571686,207,67890571686,479,8,1,2509698653098,0,3,463,20077589224784,415,77589224784,223,77589224784] ++ [495,8,1,2509698653098,0,3,463,20077589224784,431,77589224784,239,77589224784,511,9,1,0,0,4,495,22587287877882,479,22587287877882,447,87287877882,255,87287877882])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511],31,511,-14617900913417,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2587287877882,0,12936439389410,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩] (HAppend.hAppend [⟨1,2577589224784,0,12926740736312,[(0, 9698653098)],[1,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩] [⟨2,2577589224784,0,12926740736312,[(0, 9698653098)],[2,3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2567890571686,0,12907343430116,[(2, 19397306196),(1, 19397306196)],[3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2567890571686,0,12907343430116,[(1, 19397306196)],[5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2558191918588,0,12878247470822,[(5, 29095959294),(3, 29095959294)],[7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5048493265490,0,27839452858430,[(7, -9961205387608)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,48493265490,0,2839452858430,[(7, 10038794612392)],[23,31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,2538794612392,0,15290959592940,[(23, -12451506734510),(15, 12548493265490)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,2538794612392,0,15290959592940,[(15, 12548493265490)],[47,63,111,127,175,191,239,255,431,447,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,29095959294,0,232767674352,[(47, 15058191918588),(31, 15058191918588)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,5038794612392,0,32790959592940,[(15, 48493265490)],[79,95,111,127,207,223,239,255,463,479,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,2529095959294,0,17732767674352,[(79, 15058191918588),(31, 58191918588)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,2529095959294,0,17732767674352,[(79, 15058191918588),(47, 58191918588)],[111,127,239,255,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,19397306196,0,164877102666,[(111, 17567890571686),(95, 17567890571686),(63, 67890571686)],[127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,5038794612392,0,32790959592940,[(15, 48493265490)],[143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,2529095959294,0,17732767674352,[(143, 15058191918588),(31, 58191918588)],[159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,2529095959294,0,17732767674352,[(143, 15058191918588),(47, 58191918588)],[175,191,239,255,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,19397306196,0,164877102666,[(175, 17567890571686),(159, 17567890571686),(63, 67890571686)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,5029095959294,0,37732767674352,[(143, 58191918588),(79, 58191918588)],[207,223,239,255,463,479,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,2519397306196,0,20164877102666,[(207, 17567890571686),(159, 67890571686),(95, 67890571686)],[223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,2519397306196,0,20164877102666,[(207, 17567890571686),(175, 67890571686),(111, 67890571686)],[239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨22,9698653098,0,87287877882,[(239, 20077589224784),(223, 20077589224784),(191, 77589224784),(127, 77589224784)],[255,511]⟩] (List.replicate 143 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,5029095959294,0,37732767674352,[(143, 58191918588)],[399,415,431,447,463,479,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,2519397306196,0,20164877102666,[(399, 17567890571686),(159, 67890571686)],[415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2519397306196,0,20164877102666,[(399, 17567890571686),(175, 67890571686)],[431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,9698653098,0,87287877882,[(431, 20077589224784),(415, 20077589224784),(191, 77589224784)],[447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,5019397306196,0,42664877102666,[(399, 67890571686),(207, 67890571686)],[463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,2509698653098,0,22587287877882,[(463, 20077589224784),(415, 77589224784),(223, 77589224784)],[479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,2509698653098,0,22587287877882,[(463, 20077589224784),(431, 77589224784),(239, 77589224784)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(495, 22587287877882),(479, 22587287877882),(447, 87287877882),(255, 87287877882)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495]⟩
def initial : Sparse.Cells := [(30, 216, 2021804310814488),(29, 36, -288674978468004),(28, 45, -439593723085005),(27, 9, -219117047640057),(26, 45, 302906276914995),(25, 9, -84117047640057),(24, 12, -134656063520076),(23, 3, -73242687595077),(22, 90, 605812553829990),(21, 18, -168234095280114),(20, 24, -269312127040152),(19, 6, -146485375190154),(18, 24, 98187872959848),(17, 6, -63985375190154),(16, 9, -114728062785231),(15, 3, -73417263350841),(14, 24, 98187872959848),(13, 6, -63985375190154),(12, 9, -114728062785231),(11, 3, -73417263350841),(10, 9, 12771937214769),(9, 3, -35917263350841),(8, 6, -86834526701682),(7, 3, -13562743147311),(6, 3, -73562743147311),(5, 3, -43679126984487),(4, 1, -14588804954123),(3, 2, -29177609908246),(2, 1, -14608202260319),(1, 1, -14608202260319),(0, 1, -14617900913417)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨463,0,[]⟩,⟨479,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10259

namespace NOTTKernel.R10259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10259

namespace NOTTKernel.R10259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10259

namespace NOTTKernel.R10259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10259

namespace NOTTKernel.R10259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10259

namespace NOTTKernel.R10259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10259

namespace NOTTKernel.R10259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,15,143],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10259
