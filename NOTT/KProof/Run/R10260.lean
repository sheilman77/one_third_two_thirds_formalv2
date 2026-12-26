import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,15,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10078131305647,[],[[2240821637699000000000,5,7,8],[5000000000000000,28,5,7,3],[13795891811505000000,32,8,200,1849,9245,3],[86812561830000000,1,0],[86812561830000000,1,1],[86812561830000000,1,2],[86812561830000000,1,3],[86812561830000000,1,4],[86812561830000000,1,5],[86812561830000000,1,6],[86812561830000000,1,7],[86812561830000000,1,8]]⟩
def wire : List Int := (([9,7,-19182519073466,27,0,0,0,2837309667948,0,0,1,1,0,2828628411765,0,1,0,8681256183,2,1,0,2828628411765,0,1,0,8681256183,3,2,1,2819947155582,0,2,2,17362512366,1,17362512366,5,2,1,2819947155582,0,1,1,17362512366,7,3,1,2811265899399] ++ ([0,2,5,26043768549,3,26043768549,15,4,1,5043406280915,0,1,7,-8928561526064,23,4,1,2802584643216,0,1,7,34725024732,31,5,1,5034725024732,0,2,23,-11160701907580,15,43406280915,47,5,1,34725024732,0,1,15,25043406280915,63,6,1,26043768549,0,2,47,52087537098] ++ [31,30052087537098,79,5,1,5034725024732,0,1,15,43406280915,95,6,1,5026043768549,0,2,79,52087537098,31,52087537098,111,6,1,26043768549,0,2,79,30052087537098,47,52087537098,127,7,1,17362512366,0,3,111,60768793281,95,35060768793281,63,60768793281,143,5,1,5553081749334,0,1])) ++ ([15,-2548377342095,159,6,1,5544400493151,0,2,143,52087537098,31,-3058052810514,175,6,1,544400493151,0,2,143,30052087537098,47,-3058052810514,191,7,1,535719236968,0,3,175,60768793281,159,35060768793281,63,-3567728278933,207,6,1,5544400493151,0,2,143,52087537098,79,-3058052810514,223,7,1,5535719236968] ++ ([0,3,207,60768793281,159,60768793281,95,-3567728278933,239,7,1,535719236968,0,3,207,35060768793281,175,60768793281,111,-3567728278933,255,8,1,527037980785,0,4,239,69450049464,223,40069450049464,191,69450049464,127,-4077403747352,415,7,1,5017362512366,0,1,159,3689265865495,447,8,1,8681256183,0,2] ++ [415,40069450049464,191,4216303846280,479,8,1,5008681256183,0,2,415,69450049464,223,4216303846280,511,9,1,0,0,3,479,45078131305647,447,78131305647,255,4743341827065])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511],27,511,-19182519073466,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2837309667948,0,16945726702041,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2828628411765,0,16937045445858,[(0, 8681256183)],[1,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩] [⟨2,2828628411765,0,16937045445858,[(0, 8681256183)],[2,3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,2819947155582,0,16919682933492,[(2, 17362512366),(1, 17362512366)],[3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2819947155582,0,16919682933492,[(1, 17362512366)],[5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2811265899399,0,16893639164943,[(5, 26043768549),(3, 26043768549)],[7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,5043406280915,0,25822200691007,[(7, -8928561526064)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,2802584643216,0,19618092502512,[(7, 34725024732)],[23,31,63,95,127,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,5034725024732,0,30778794410092,[(23, -11160701907580),(15, 43406280915)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,34725024732,0,778794410092,[(15, 25043406280915)],[47,63,111,127,175,191,239,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,26043768549,0,726706872994,[(47, 52087537098),(31, 30052087537098)],[63,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,5034725024732,0,30778794410092,[(15, 43406280915)],[79,95,111,127,207,223,239,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5026043768549,0,35726706872994,[(79, 52087537098),(31, 52087537098)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,26043768549,0,726706872994,[(79, 30052087537098),(47, 52087537098)],[111,127,239,255,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,17362512366,0,665938079713,[(111, 60768793281),(95, 35060768793281),(63, 60768793281)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,5553081749334,0,34407291482306,[(15, -2548377342095)],[143,159,175,191,207,223,239,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,5544400493151,0,39355203945208,[(143, 52087537098),(31, -3058052810514)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,544400493151,0,4355203945208,[(143, 30052087537098),(47, -3058052810514)],[175,191,239,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,535719236968,0,4294435151927,[(175, 60768793281),(159, 35060768793281),(63, -3567728278933)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,5544400493151,0,39873560669810,[(143, 52087537098),(79, -3058052810514)],[207,223,239,255,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,5535719236968,0,44812791876529,[(207, 60768793281),(159, 60768793281),(95, -3567728278933)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,535719236968,0,4812791876529,[(207, 35060768793281),(175, 60768793281),(111, -3567728278933)],[239,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,527037980785,0,4743341827065,[(239, 69450049464),(223, 40069450049464),(191, 69450049464),(127, -4077403747352)],[255,511]⟩] (List.replicate 159 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,5017362512366,0,40147581355111,[(159, 3689265865495)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,8681256183,0,78131305647,[(415, 40069450049464),(191, 4216303846280)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,5008681256183,0,45078131305647,[(415, 69450049464),(223, 4216303846280)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(479, 45078131305647),(447, 78131305647),(255, 4743341827065)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479]⟩
def initial : Sparse.Cells := [(26, 156, 1310584881181284),(25, 33, -909119314692219),(24, 33, 185880685307781),(23, 9, -251626758278115),(22, 90, 116766079957170),(21, 18, -18231674377500),(20, 24, -759308899170000),(19, 6, -184886767378380),(18, 24, -24308899170000),(17, 6, -19886767378380),(16, 9, -284830151067570),(15, 3, -91822111213581),(14, 24, 51889539346494),(13, 6, -2780995466514),(12, 9, -258393958112868),(11, 3, -84046760344551),(10, 9, -3393958112868),(9, 3, -9046760344551),(8, 6, -174815985602199),(7, 3, -57287119534908),(6, 3, -84176979187296),(5, 3, -57391294609104),(4, 1, -19156475304917),(3, 2, -38312950609834),(2, 1, -19173837817283),(1, 1, -19173837817283),(0, 1, -19182519073466)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,20,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10260

namespace NOTTKernel.R10260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10260

namespace NOTTKernel.R10260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10260

namespace NOTTKernel.R10260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10260

namespace NOTTKernel.R10260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10260

namespace NOTTKernel.R10260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10260

namespace NOTTKernel.R10260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,15,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10260
