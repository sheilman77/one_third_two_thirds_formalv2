import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,15,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[20317153649600000,7,6,7],[1811094682760000000000,5,7,8],[263077875974000,28,4,7,3],[2705206759066000,28,5,7,3],[15944526586200000000,32,8,200,1849,9245,3],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,7,-24674694524693,22,0,0,0,3279814408148,0,0,1,1,0,3269713398047,0,1,0,10101010101,2,1,0,3269713398047,0,1,0,10101010101,3,2,1,3259612387946,0,2,2,20202020202,1,20202020202,5,2,1,3259612387946,0,1,1,20202020202,7,3,1,3249511377845] ++ [0,2,5,30303030303,3,30303030303,15,4,1,5555487904465,0,1,7,-9223906106480,31,5,1,5282309018390,0,1,15,1365894430375,47,5,1,2840180135298,0,1,15,13576538845835,63,6,1,2567001249223,0,2,47,1639073316450,31,16291846615002,95,6,1,2735509789369,0,1,31,15280795374126]) ++ ([127,7,1,20202020202,0,2,95,19007154384169,63,17827594603147,143,5,1,6923197528844,0,1,15,-6838548121895,159,6,1,6650018642769,0,2,143,1639073316450,31,-8206257746274,175,6,1,4207889759677,0,2,143,16291846615002,47,-8206257746274,191,7,1,3934710873602,0,3,175,1912252202525,159,19007154384169] ++ ([63,-9573967370653,223,7,1,4103219413748,0,2,159,17827594603147,95,-9573967370653,255,8,1,1387911644581,0,3,223,21722462153336,191,20374393832168,127,-10941676995032,415,7,1,5262106998188,0,1,159,9715381512067,447,8,1,2546799229021,0,2,415,21722462153336,191,11103293156648,479,8,1,2715307769167,0,2] ++ [415,20374393832168,223,11103293156648,511,9,1,0,0,3,479,24437769922503,447,22921193061189,255,12491204801229])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511],22,511,-24674694524693,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3279814408148,0,25429434525755,[],[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] [⟨1,3269713398047,0,25419333515654,[(0, 10101010101)],[1,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,3269713398047,0,25419333515654,[(0, 10101010101)],[2,3,7,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨3,3259612387946,0,25399131495452,[(2, 20202020202),(1, 20202020202)],[3,7,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3259612387946,0,25399131495452,[(1, 20202020202)],[5,7,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3249511377845,0,25368828465149,[(5, 30303030303),(3, 30303030303)],[7,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5555487904465,0,34592734571629,[(7, -9223906106480)],[15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5282309018390,0,35668969024346,[(15, 1365894430375)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,2840180135298,0,21016195725794,[(15, 13576538845835)],[47,63,127,175,191,255,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2567001249223,0,19377122409344,[(47, 1639073316450),(31, 16291846615002)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,2735509789369,0,20556682190366,[(31, 15280795374126)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,20202020202,0,1549527806197,[(95, 19007154384169),(63, 17827594603147)],[127,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,6923197528844,0,51069697450924,[(15, -6838548121895)],[143,159,175,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,6650018642769,0,51872753017566,[(143, 1639073316450),(31, -8206257746274)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,4207889759677,0,34777850835922,[(143, 16291846615002),(47, -8206257746274)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,3934710873602,0,32865598633397,[(175, 1912252202525),(159, 19007154384169),(63, -9573967370653)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,4103219413748,0,34213666954565,[(159, 17827594603147),(95, -9573967370653)],[223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,1387911644581,0,12491204801229,[(223, 21722462153336),(191, 20374393832168),(127, -10941676995032)],[255,511]⟩]) (HAppend.hAppend (List.replicate 159 (default : Site)) (HAppend.hAppend [⟨18,5262106998188,0,44643655214525,[(159, 9715381512067)],[415,447,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2546799229021,0,22921193061189,[(415, 21722462153336),(191, 11103293156648)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,2715307769167,0,24437769922503,[(415, 20374393832168),(223, 11103293156648)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(479, 24437769922503),(447, 22921193061189),(255, 12491204801229)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(21, 75, 735754157907894),(20, 15, -171156921890901),(19, 24, -284701125912354),(18, 6, -180855192715032),(17, 36, -174746349439176),(16, 9, -212477730578709),(15, 18, -434039982937002),(14, 6, -158557228645398),(13, 6, -239147481787434),(12, 3, -122029628077386),(11, 9, 8005208672775),(10, 3, -51573914298198),(9, 6, -104407907800416),(8, 3, -60784367174196),(7, 3, -97416300420576),(6, 3, -101513983711701),(5, 3, -73842265392261),(4, 1, -24644391494390),(3, 2, -49288782988780),(2, 1, -24664593514592),(1, 1, -24664593514592),(0, 1, -24674694524693)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10616

namespace NOTTKernel.R10616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10616

namespace NOTTKernel.R10616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10616

namespace NOTTKernel.R10616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10616

namespace NOTTKernel.R10616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10616

namespace NOTTKernel.R10616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10616

namespace NOTTKernel.R10616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,15,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10616
