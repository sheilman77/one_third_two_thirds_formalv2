import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,31,31,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047788261515,[],[[37003120264100000,7,6,7],[2123093956178000000000,5,7,8],[1299687973590000,28,5,7,3],[14384530219110000000,32,8,200,1849,9245,3],[53098068350000000,1,0],[53098068350000000,1,1],[53098068350000000,1,2],[53098068350000000,1,3],[53098068350000000,1,4],[53098068350000000,1,5],[53098068350000000,1,6],[53098068350000000,1,7],[53098068350000000,1,8]]⟩
def wire : List Int := (([9,7,-23894616568059,21,0,0,0,2924694305336,0,0,1,1,0,2919384498501,0,1,0,5309806835,2,1,0,2919384498501,0,1,0,5309806835,3,2,1,2914074691666,0,2,2,10619613670,1,10619613670,5,2,1,2914074691666,0,1,1,10619613670,7,3,1,2908764884831] ++ [0,2,5,15929420505,3,15929420505,15,4,1,2903455077996,0,1,7,21239227340,31,5,1,5940951781504,0,1,15,-15187483517540,39,4,1,1603767104406,0,1,7,5219991121700,47,5,1,1598457297571,0,2,39,26549034175,15,6524988902125,63,6,1,4635954001079,0,2,47,-18224980221048]) ++ ([31,7829986682550,95,6,1,1315617394095,0,1,31,27752006324454,127,7,1,10619613670,0,2,95,9134984462975,63,32377340711863,159,6,1,6689454062313,0,1,31,-4491013684854,191,7,1,5384456281888,0,2,159,9134984462975,63,-5239515965663,223,7,1,2064119674904,0,2,159,32377340711863,95,-5239515965663] ++ ([255,8,1,759121894479,0,3,223,10439982243400,191,37002675099272,127,-5988018246472,415,7,1,5930332167834,0,1,159,5313853261353,447,8,1,4625334387409,0,2,415,10439982243400,191,6072975155832,479,8,1,1304997780425,0,2,415,37002675099272,223,6072975155832,511,9,1,0,0,3,479,11744980023825] ++ [447,41628009486681,255,6832097050311])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,415,447,479,511],21,511,-23894616568059,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2924694305336,0,20274838291539,[],[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,415,447,479,511]⟩] [⟨1,2919384498501,0,20269528484704,[(0, 5309806835)],[1,3,5,7,15,31,39,47,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,2919384498501,0,20269528484704,[(0, 5309806835)],[2,3,7,15,31,39,47,63,95,127,159,191,223,255,415,447,479,511]⟩] [⟨3,2914074691666,0,20258908871034,[(2, 10619613670),(1, 10619613670)],[3,7,15,31,39,47,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2914074691666,0,20258908871034,[(1, 10619613670)],[5,7,15,31,39,47,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2908764884831,0,20242979450529,[(5, 15929420505),(3, 15929420505)],[7,15,31,39,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2903455077996,0,21521428196779,[(7, 21239227340)],[15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5940951781504,0,37731069591268,[(15, -15187483517540)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,1603767104406,0,15022988328829,[(7, 5219991121700)],[39,47,63,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,1598457297571,0,14996439294654,[(39, 26549034175),(15, 6524988902125)],[47,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,4635954001079,0,33221419515702,[(47, -18224980221048),(31, 7829986682550)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,1315617394095,0,9979063266814,[(31, 27752006324454)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨12,10619613670,0,844078803839,[(95, 9134984462975),(63, 32377340711863)],[127,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6689454062313,0,49649420005574,[(31, -4491013684854)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,5384456281888,0,43834772149583,[(159, 9134984462975),(63, -5239515965663)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,2064119674904,0,17272079293711,[(159, 32377340711863),(95, -5239515965663)],[223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,759121894479,0,6832097050311,[(223, 10439982243400),(191, 37002675099272),(127, -5988018246472)],[255,511]⟩]) (HAppend.hAppend (List.replicate 159 (default : Site)) (HAppend.hAppend [⟨17,5930332167834,0,48747655123097,[(159, 5313853261353)],[415,447,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4625334387409,0,41628009486681,[(415, 10439982243400),(191, 6072975155832)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,1304997780425,0,11744980023825,[(415, 37002675099272),(223, 6072975155832)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(479, 11744980023825),(447, 41628009486681),(255, 6832097050311)],[511]⟩]))))))).toArray,[3,5,7,15,31,39,47,63,95,127,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(20, 54, 278466131404902),(19, 9, -50150171035536),(18, 15, -471478744967076),(17, 3, -114618487322250),(16, 30, -134992826616456),(15, 6, -82977559946094),(14, 12, -461055906245010),(13, 3, -130560047106309),(12, 12, -25775136119352),(11, 3, -33830987078385),(10, 9, -310745168836659),(9, 6, -107798241506274),(8, 3, -55928299816047),(7, 3, -117087006051747),(6, 3, -71524555499127),(5, 3, -71588273181147),(4, 1, -23878687147554),(3, 2, -47757374295108),(2, 1, -23889306761224),(1, 1, -23889306761224),(0, 1, -23894616568059)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,5,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨15,2,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10540

namespace NOTTKernel.R10540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10540

namespace NOTTKernel.R10540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10540

namespace NOTTKernel.R10540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10540

namespace NOTTKernel.R10540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10540

namespace NOTTKernel.R10540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10540

namespace NOTTKernel.R10540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,31,31,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10540
