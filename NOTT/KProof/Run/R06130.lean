import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06130
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,15,255],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10067005700695,[],[[50000000000000000,7,6,7],[2290885767444000000000,5,7,8],[2709114232556000000,27,9418],[74450778550000000,1,0],[74450778550000000,1,1],[74450778550000000,1,2],[74450778550000000,1,3],[74450778550000000,1,4],[74450778550000000,1,5],[74450778550000000,1,6],[74450778550000000,1,7],[74450778550000000,1,8]]⟩
def wire : List Int := (([9,6,-24274844108700,25,0,0,0,2776119933251,-16254685395336,0,1,1,0,2768674855396,-16254685395336,1,0,7445077855,2,1,1,2768674855396,0,1,0,7445077855,3,2,1,2761229777541,0,2,2,14890155710,1,14890155710,5,2,1,2761229777541,-16254685395336,1,1,14890155710,7,3,1,2753784699686] ++ [0,2,5,22335233565,3,22335233565,9,2,1,2761229777541,-16254685395336,1,1,14890155710,11,3,1,2753784699686,0,2,9,22335233565,3,22335233565,13,3,1,2753784699686,-16254685395336,2,9,22335233565,5,22335233565,15,4,1,6279975389275,0,3,13,-14104762758356,11,-14104762758356,7,-14104762758356,23,4]) ++ ([1,2746339621831,0,1,7,29780311420,31,5,1,6272530311420,0,2,23,-17630953447945,15,37225389275,39,4,1,2746339621831,0,1,7,29780311420,47,5,1,6272530311420,0,2,39,-17630953447945,15,37225389275,55,5,1,2738894543976,0,2,39,37225389275,23,37225389275,63,6,1,6265085233565] ++ ([0,3,55,-21157144137534,47,44670467130,31,44670467130,95,6,1,22335233565,0,1,31,37501170467130,127,7,1,14890155710,0,2,95,52115544985,63,43751365544985,143,5,1,6690758776532,0,1,15,-2053916936285,159,6,1,6683313698677,0,2,143,44670467130,31,-2464700323542,175,6,1,6683313698677] ++ [0,2,143,44670467130,47,-2464700323542,191,7,1,6675868620822,0,3,175,52115544985,159,52115544985,63,-2875483710799,223,7,1,433118620822,0,2,159,43751365544985,95,-2875483710799,255,8,1,425673542967,0,3,223,59560622840,191,50001560622840,127,-3286267098056,511,9,1,0,0,1,255,3831061886703])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,511],25,511,-24274844108700,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2776119933251,-16254685395336,20541578131367,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,511]⟩] [⟨1,2768674855396,-16254685395336,20534133053512,[(0, 7445077855)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,2768674855396,0,20534133053512,[(0, 7445077855)],[2,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend [⟨3,2761229777541,0,20519242897802,[(2, 14890155710),(1, 14890155710)],[3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2761229777541,-16254685395336,20519242897802,[(1, 14890155710)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2753784699686,0,20496907664237,[(5, 22335233565),(3, 22335233565)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2761229777541,-16254685395336,24052878665246,[(1, 14890155710)],[9,11,13,15,31,47,63,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2753784699686,0,24030543431681,[(9, 22335233565),(3, 22335233565)],[11,15,31,47,63,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2753784699686,-16254685395336,24030543431681,[(9, 22335233565),(5, 22335233565)],[13,15,31,47,63,95,127,143,159,175,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6279975389275,0,38135306190037,[(13, -14104762758356),(11, -14104762758356),(7, -14104762758356)],[15,31,47,63,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,2746339621831,0,20467127352817,[(7, 29780311420)],[23,31,55,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6272530311420,0,38098080800762,[(23, -17630953447945),(15, 37225389275)],[31,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,2746339621831,0,23176241585373,[(7, 29780311420)],[39,47,55,63,127,175,191,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6272530311420,0,44340830800762,[(39, -17630953447945),(15, 37225389275)],[47,63,127,175,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,2738894543976,0,23139016196098,[(39, 37225389275),(23, 37225389275)],[55,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6265085233565,0,44296160333632,[(55, -21157144137534),(47, 44670467130),(31, 44670467130)],[63,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,22335233565,0,596910333632,[(31, 37501170467130)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨17,14890155710,0,544794788647,[(95, 52115544985),(63, 43751365544985)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,6690758776532,0,47686658521658,[(15, -2053916936285)],[143,159,175,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,6683313698677,0,47641988054528,[(143, 44670467130),(31, -2464700323542)],[159,191,223,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,6683313698677,0,53884738054528,[(143, 44670467130),(47, -2464700323542)],[175,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6675868620822,0,53832622509543,[(175, 52115544985),(159, 52115544985),(63, -2875483710799)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,433118620822,0,3890622509543,[(159, 43751365544985),(95, -2875483710799)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,425673542967,0,3831061886703,[(223, 59560622840),(191, 50001560622840),(127, -3286267098056)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨24,0,0,0,[(255, 3831061886703)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255]⟩
def initial : Sparse.Cells := [(24, 135, 984313185850165),(23, 135, 467119831145260),(22, 30, -1458123676240),(21, 66, -2776705522087728),(20, 19, -781740894931103),(19, 19, -781740894931103),(18, 8, -323110826689688),(17, 39, 71558073940772),(16, 11, -19362853281063),(15, 28, -1134690579032580),(14, 6, -144979007645250),(13, 11, -431875728419493),(12, 3, -72601179990450),(11, 11, -431875728419493),(10, 3, -72601179990450),(9, 8, -306679491199408),(8, 2, -80969718073812),(7, 3, -72690520924710),(6, 1, -40507194270471),(5, 3, -72690520924710),(4, 1, -40507194270471),(3, 2, -48505017750270),(2, 1, -24267399030845),(1, 1, -40522084426181),(0, 1, -40529529504036)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,9,[]⟩,⟨7,2,[]⟩,⟨9,5,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06130

namespace NOTTKernel.R06130
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06130

namespace NOTTKernel.R06130
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06130

namespace NOTTKernel.R06130
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06130

namespace NOTTKernel.R06130
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06130

namespace NOTTKernel.R06130
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06130

namespace NOTTKernel.R06130
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,15,255],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06130
