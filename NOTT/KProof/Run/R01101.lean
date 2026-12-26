import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,5],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006124111552,[],[[585313677240100000,0,3,4],[133259551159100000,4,1,2],[27756210694900000,4,5,6],[12041100974680000,7,6,7],[66629775579550000000,25,7,20,173],[7655139440000000,1,0],[7655139440000000,1,1],[7655139440000000,1,2],[7655139440000000,1,3],[7655139440000000,1,4],[7655139440000000,1,5],[7655139440000000,1,6],[7655139440000000,1,7]]⟩
def wire : List Int := ((([8,4,-12237874509789,34,0,0,0,1435732576383,0,0,1,1,1,1531980015683,0,1,0,-96247439300,2,1,1,5358597605,0,1,0,1430373978778,3,2,1,101606036905,0,2,2,-192494878600,1,2860747957556,5,2,1,3066078624813,0,1,1,-3068197218260,7,3,1,1655911167421] ++ [0,2,5,4230502372176,3,-4662915391548,9,2,1,1531214501739,0,1,1,1531027888,11,3,1,100840522961,0,2,9,4291121936334,3,2296541832,13,3,1,3065313110869,0,2,9,-4602295827390,5,2296541832,15,4,1,1655145653477,0,3,13,5640669829568,11,-6217220522064,7,3062055776,23,4]) ++ ([1,1675352174863,0,1,7,5775372742633,31,5,1,1674586660919,0,2,23,3827569720,15,-97205037210,39,4,1,1357377025143,0,1,7,1194136569112,47,5,1,1356611511199,0,2,39,3827569720,15,1492670711390,55,5,1,1376818032585,0,2,39,5755931735191,23,1492670711390,63,6,1,1376052518641] ++ [0,3,55,4593083664,47,-116646044652,31,1791204853668,87,5,1,428550584289,0,1,23,6234007952870,95,6,1,427785070345,0,2,87,4593083664,31,7480809543444,119,6,1,130016442011,0,2,87,1791204853668,55,7480809543444,127,7,1,129250928067,0,3,119,5358597608,95,2089738995946,63,8727611134018])) ++ (([133,3,1,2936827696746,0,1,5,387752784201,135,4,1,1526660239354,0,2,133,5640669829568,7,517003712268,141,4,1,2936062182802,0,2,133,3062055776,13,517003712268,143,5,1,1525894725410,0,3,141,7050837286960,135,3827569720,15,646254640335,151,5,1,1546101246796,0,2,135,5755931735191] ++ [23,646254640335,159,6,1,1545335732852,0,3,151,4593083664,143,-116646044652,31,775505568402,167,5,1,1228126097076,0,2,135,1492670711390,39,646254640335,175,6,1,1227360583132,0,3,167,4593083664,143,1791204853668,47,775505568402,183,6,1,1247567104518,0,3,167,5736490727749,151,1791204853668,55,775505568402]) ++ ([191,7,1,1246801590574,0,4,183,5358597608,175,-136087052094,159,2089738995946,63,904756496469,215,6,1,299299656222,0,2,151,7480809543444,87,775505568402,223,7,1,298534142278,0,3,215,5358597608,159,8727611134018,95,904756496469,247,7,1,765513944,0,3,215,2089738995946,183,8727611134018,119,904756496469] ++ [255,8,1,0,0,4,247,6124111552,223,2388273138224,191,9974412724592,127,1034007424536])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,133,135,141,143,151,159,167,175,183,191,215,223,247,255],34,255,-12237874509789,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1435732576383,0,5530306046662,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,133,135,141,143,151,159,167,175,183,191,215,223,247,255]⟩] [⟨1,1531980015683,0,7153174904040,[(0, -96247439300)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,133,135,141,143,151,159,167,175,183,191,215,223,247,255]⟩]) (HAppend.hAppend [⟨2,5358597605,0,4099932067884,[(0, 1430373978778)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,135,143,151,159,167,175,183,191,215,223,247,255]⟩] [⟨3,101606036905,0,4292426946484,[(2, -192494878600),(1, 2860747957556)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,135,143,151,159,167,175,183,191,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3066078624813,0,14740915354668,[(1, -3068197218260)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,133,135,141,143,151,159,167,175,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1655911167421,0,10510412982492,[(5, 4230502372176),(3, -4662915391548)],[7,15,23,31,39,47,55,63,87,95,119,127,135,143,151,159,167,175,183,191,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1531214501739,0,8581252340986,[(1, 1531027888)],[9,11,13,15,31,47,63,95,127,141,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,100840522961,0,4290130404652,[(9, 4291121936334),(3, 2296541832)],[11,15,31,47,63,95,127,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3065313110869,0,16148020756284,[(9, -4602295827390),(5, 2296541832)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1655145653477,0,10507350926716,[(13, 5640669829568),(11, -6217220522064),(7, 3062055776)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1675352174863,0,8936093414559,[(7, 5775372742633)],[23,31,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1674586660919,0,10604555963926,[(23, 3827569720),(15, -97205037210)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1357377025143,0,9648800083622,[(7, 1194136569112)],[39,47,55,63,119,127,167,175,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1356611511199,0,9644972513902,[(39, 3827569720),(15, 1492670711390)],[47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1376818032585,0,8391690151465,[(39, 5755931735191),(23, 1492670711390)],[55,63,119,127,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1376052518641,0,9761618558554,[(55, 4593083664),(47, -116646044652),(31, 1791204853668)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,428550584289,0,2702085461689,[(23, 6234007952870)],[87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,427785070345,0,3123746420482,[(87, 4593083664),(31, 7480809543444)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,130016442011,0,910880608021,[(87, 1791204853668),(55, 7480809543444)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,129250928067,0,1034007424536,[(119, 5358597608),(95, 2089738995946),(63, 8727611134018)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,2936827696746,0,16643735626878,[(5, 387752784201)],[133,135,141,143,151,159,167,175,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,1526660239354,0,11003065797310,[(133, 5640669829568),(7, 517003712268)],[135,143,151,159,167,175,183,191,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨22,2936062182802,0,18050075514550,[(133, 3062055776),(13, 517003712268)],[141,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,1525894725410,0,10999238227590,[(141, 7050837286960),(135, 3827569720),(15, 646254640335)],[143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,1546101246796,0,9576672650942,[(135, 5755931735191),(23, 646254640335)],[151,159,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1545335732852,0,11115884272242,[(151, 4593083664),(143, -116646044652),(31, 775505568402)],[159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1228126097076,0,9842918756162,[(135, 1492670711390),(39, 646254640335)],[167,175,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1227360583132,0,9838325672498,[(167, 4593083664),(143, 1791204853668),(47, 775505568402)],[175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,1247567104518,0,8733735245570,[(167, 5736490727749),(151, 1791204853668),(55, 775505568402)],[183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,1246801590574,0,9974412724592,[(183, 5358597608),(175, -136087052094),(159, 2089738995946),(63, 904756496469)],[191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨30,299299656222,0,2095863107498,[(151, 7480809543444),(87, 775505568402)],[215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,298534142278,0,2388273138224,[(215, 5358597608),(159, 8727611134018),(95, 904756496469)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨32,765513944,0,6124111552,[(215, 2089738995946),(183, 8727611134018),(119, 904756496469)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨33,0,0,0,[(247, 6124111552),(223, 2388273138224),(191, 9974412724592),(127, 1034007424536)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,133,135,141,143,151,159,167,175,183,191,215,223,247]⟩
def initial : Sparse.Cells := [(33, 261, 244985738362352),(32, 39, 104203148292281),(31, 57, -105421620379505),(30, 10, 2272998330476),(29, 114, -1014419233668311),(28, 20, -107690169391152),(27, 33, -355401100332293),(26, 7, -78273062901701),(25, 33, -352197408659563),(24, 7, -47476310285934),(23, 15, -177945756806289),(22, 3, -46312406276944),(21, 4, -48793902396189),(20, 1, -15014566383148),(19, 51, -65564394366233),(18, 9, 6027898244916),(17, 14, -56228554399658),(16, 3, -4942874892904),(15, 28, -289041423285711),(14, 6, -39287698683848),(13, 11, -134613066267393),(12, 3, -37388607272077),(11, 11, -133588363735630),(10, 3, -23644898751514),(9, 8, -109177307395596),(8, 2, -32334909374108),(7, 3, -28510245302347),(6, 1, -12332590921201),(5, 3, -40971016979413),(4, 1, -15402319167349),(3, 2, -20473369401144),(2, 1, -10807500531011),(1, 1, -12334121949089),(0, 1, -12237874509789)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,22,[]⟩,⟨2,43,[]⟩,⟨3,20,[]⟩,⟨5,6,[]⟩]
def batchB004 : List Choice := [⟨7,6,[]⟩,⟨9,12,[11]⟩,⟨11,10,[7,8]⟩,⟨13,5,[]⟩,⟨15,6,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨39,3,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,3,[2]⟩,⟨119,0,[]⟩,⟨127,1,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,1,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R01101

namespace NOTTKernel.R01101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01101

namespace NOTTKernel.R01101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01101

namespace NOTTKernel.R01101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01101

namespace NOTTKernel.R01101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01101

namespace NOTTKernel.R01101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01101

namespace NOTTKernel.R01101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R01101

namespace NOTTKernel.R01101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,5],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01101
