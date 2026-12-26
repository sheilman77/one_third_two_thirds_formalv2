import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,1,7,21],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025135162080,[],[[147073721307000000,4,1,2],[23144129401030000,7,2,3],[31013743452530000,7,3,4],[156918937610000000,1,5],[17192007983820000000,1,6],[1385764284311000000000,5,4,6],[35907374400000000,1,0],[35907374400000000,1,1],[35907374400000000,1,2],[35907374400000000,1,3],[35907374400000000,1,4]]⟩
def wire : List Int := (([7,3,-12190049862493,28,0,0,0,1859916048452,0,0,1,1,1,4695253194211,0,1,0,-2835337145759,2,1,1,278518428831,0,1,0,1581397619621,3,2,1,3113855574590,0,2,2,-5670674291518,1,3162795239242,5,2,1,3165669724364,0,1,1,3059166939694,7,3,1,1584272104743] ++ ([0,2,5,4744192858863,3,4588750409541,9,2,1,3133854458109,0,1,1,3122797472204,11,3,1,1552456838488,0,2,9,4744192858863,3,4684196208306,13,3,1,1604270988262,0,2,9,4588750409541,5,4684196208306,15,4,1,22873368641,0,3,13,6325590478484,11,6118333879388,7,6245594944408,17,2] ++ [1,5021508233402,0,1,1,-652510078382,19,3,1,3440110613781,0,2,17,4744192858863,3,-978765117573,21,3,1,3491924763555,0,2,17,4588750409541,5,-978765117573,23,4,1,1910527143934,0,3,21,6325590478484,19,6118333879388,7,-1305020156764,25,3,1,3460109497300,0,2,17,4684196208306,9,-978765117573])) ++ ([27,4,1,1878711877679,0,3,25,6325590478484,19,6245594944408,11,-1305020156764,29,4,1,1930526027453,0,3,25,6118333879388,21,6245594944408,13,-1305020156764,31,5,1,349128407832,0,4,29,7906988098105,27,7647917349235,23,7806993680510,15,-1631275195955,39,4,1,1568580210982,0,1,7,62767575044,47,5] ++ ([1,7181474880,0,2,39,7806993680510,15,78459468805,55,5,1,1894835250173,0,2,39,-1631275195955,23,78459468805,63,6,1,333436514071,0,3,55,9368392416612,47,-1957530235146,31,94151362566,85,4,1,3158488249484,0,1,21,1333746056284,87,5,1,1577090629863,0,2,85,7906988098105,23,1667182570355] ++ [93,5,1,1597089513382,0,2,85,7806993680510,29,1667182570355,95,6,1,15691893761,0,3,93,9488385717726,87,9368392416612,31,2000619084426,119,6,1,1561398736102,0,2,87,94151362566,55,2000619084426,127,7,1,0,0,3,119,10929791152714,95,109843256327,63,2334055598497])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63,85,87,93,95,119,127],28,127,-12190049862493,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1859916048452,0,7168238247953,[],[0,1,2,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63,85,87,93,95,119,127]⟩] (HAppend.hAppend [⟨1,4695253194211,0,14420310159092,[(0, -2835337145759)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63,85,87,93,95,119,127]⟩] [⟨2,278518428831,0,5586840628332,[(0, 1581397619621)],[2,3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend [⟨3,3113855574590,0,11257514919850,[(2, -5670674291518),(1, 3162795239242)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3165669724364,0,11444772635427,[(1, 3059166939694)],[5,7,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1584272104743,0,6700579776564,[(5, 4744192858863),(3, 4588750409541)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3133854458109,0,11317511570407,[(1, 3122797472204)],[9,11,13,15,25,27,29,31,47,63,93,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1552456838488,0,6573318711544,[(9, 4744192858863),(3, 4684196208306)],[11,15,27,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1604270988262,0,6780575310640,[(9, 4588750409541),(5, 4684196208306)],[13,15,29,31,47,63,93,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,22873368641,0,454984832156,[(13, 6325590478484),(11, 6118333879388),(7, 6245594944408)],[15,31,47,63,95,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨10,5021508233402,0,20748167493259,[(1, -652510078382)],[17,19,21,23,25,27,29,31,55,63,85,87,93,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,3440110613781,0,16003974634396,[(17, 4744192858863),(3, -978765117573)],[19,23,27,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,3491924763555,0,16243046499747,[(17, 4588750409541),(5, -978765117573)],[21,23,29,31,55,63,85,87,93,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,1910527143934,0,9917456021263,[(21, 6325590478484),(19, 6118333879388),(7, -1305020156764)],[23,31,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,3460109497300,0,16083970168472,[(17, 4684196208306),(9, -978765117573)],[25,27,29,31,63,93,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,1878711877679,0,9758379689988,[(25, 6325590478484),(19, 6245594944408),(11, -1305020156764)],[27,31,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨16,1930526027453,0,10017450438858,[(25, 6118333879388),(21, 6245594944408),(13, -1305020156764)],[29,31,63,93,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,349128407832,0,2110462340753,[(29, 7906988098105),(27, 7647917349235),(23, 7806993680510),(15, -1631275195955)],[31,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,1568580210982,0,8183519043861,[(7, 62767575044)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,7181474880,0,376525363351,[(39, 7806993680510),(15, 78459468805)],[47,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,1894835250173,0,11702448015109,[(39, -1631275195955),(23, 78459468805)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,333436514071,0,2334055598497,[(55, 9368392416612),(47, -1957530235146),(31, 94151362566)],[63,127]⟩] (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨22,3158488249484,0,17385223771044,[(21, 1333746056284)],[85,87,93,95,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,1577090629863,0,9478235672939,[(85, 7906988098105),(23, 1667182570355)],[87,95,119,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,1597089513382,0,9598228974053,[(85, 7806993680510),(29, 1667182570355)],[93,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,15691893761,0,109843256327,[(93, 9488385717726),(87, 9368392416612),(31, 2000619084426)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨26,1561398736102,0,10929791152714,[(87, 94151362566),(55, 2000619084426)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(119, 10929791152714),(95, 109843256327),(63, 2334055598497)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63,85,87,93,95,119]⟩
def initial : Sparse.Cells := [(27, 121, 282689329408620),(26, 21, -127856385640994),(25, 48, 110237668888654),(24, 8, -36136790015374),(23, 10, -56377810190320),(22, 2, -21366639750656),(21, 52, -55860935471574),(20, 11, -94426899005020),(19, 11, -18920747993300),(18, 3, -25998141968881),(17, 30, -26857313346360),(16, 6, -40387233047868),(15, 8, -63367225542339),(14, 2, -23875055531949),(13, 8, -64162607198714),(12, 2, -24034131863224),(11, 3, -41033152766317),(10, 1, -15677897086634),(9, 8, -16971262816389),(8, 2, -14595862986759),(7, 3, -25931922563973),(6, 1, -11902589536048),(5, 3, -26186444694013),(4, 1, -11966220068558),(3, 2, -28141918303400),(2, 1, -10608652242872),(1, 1, -15025387008252),(0, 1, -12190049862493)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,12,[]⟩,⟨3,11,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨9,7,[]⟩,⟨11,8,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00403

namespace NOTTKernel.R00403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00403

namespace NOTTKernel.R00403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00403

namespace NOTTKernel.R00403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00403

namespace NOTTKernel.R00403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00403

namespace NOTTKernel.R00403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00403

namespace NOTTKernel.R00403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,1,7,21],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00403
