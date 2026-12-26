import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,7,119],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014292520960,[],[[133063611963400000,4,3,4],[186224348429800000,4,4,5],[34035601980340000,7,5,6],[21149916996950000000,1,7],[1290355063459000000000,5,6,7],[17865651200000000,1,0],[17865651200000000,1,1],[17865651200000000,1,2],[17865651200000000,1,3],[17865651200000000,1,4],[17865651200000000,1,5],[17865651200000000,1,6]]⟩
def wire : List Int := (([8,2,-17487747284518,29,0,0,0,2127497655532,0,0,1,1,0,2222581399922,0,1,0,-95083744390,2,1,1,2358152725579,0,1,0,-230655070047,3,2,1,2453236469969,0,2,2,-190167488780,1,-461310140094,5,2,1,2220794834802,0,1,1,3573130240,7,3,1,4723331181187] ++ ([0,2,5,-7507609039155,3,-6810284133654,9,2,1,793288405659,0,1,1,2858585988526,11,3,1,1023943475706,0,2,9,-691965210141,3,4287878982789,13,3,1,791501840539,0,2,9,5359695360,5,4287878982789,15,4,1,3294038186924,0,3,13,-10010145385540,11,-9080378844872,7,5717171977052,18,2] ++ [1,1592317160629,0,1,2,1531671129900,19,3,1,1687400905019,0,2,18,-285251233170,3,2297506694850,23,4,1,3957495616237,0,2,19,-9080378844872,7,3063342259800,27,4,1,258107910756,0,2,19,5717171977052,11,3063342259800,31,5,1,2528202621974,0,3,27,-11350473556090,23,7146464971315,15,3829177824750])) ++ (([39,4,1,2198701689453,0,1,7,10098517966936,47,5,1,769408695190,0,2,39,7146464971315,15,12623147458670,55,5,1,1432866124503,0,2,39,3829177824750,23,12623147458670,63,6,1,3573130240,0,3,55,8575757965578,47,4595013389700,31,15147776950404,71,4,1,5544394687183,0,1,7,-3284254023984] ++ [79,5,1,4115101692920,0,2,71,7146464971315,15,-4105317529980,87,5,1,4778559122233,0,2,71,3829177824750,23,-4105317529980,95,6,1,3349266127970,0,3,87,8575757965578,79,4595013389700,31,-4926381035976,103,5,1,3019765195449,0,2,71,12623147458670,39,-4105317529980,111,6,1,1590472201186,0,3]) ++ ([103,8575757965578,79,15147776950404,47,-4926381035976,119,6,1,2253929630499,0,3,103,4595013389700,87,15147776950404,55,-4926381035976,127,7,1,824636636236,0,4,119,10005050959841,111,5360848954650,95,17672406442138,63,-5747444541972,247,7,1,1429292994263,0,1,119,5772456453652,255,8,1,0,0,2,247,11434343954104] ++ [127,6597093089888])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255],29,255,-17487747284518,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2127497655532,0,9781831236025,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend [⟨1,2222581399922,0,9876914980415,[(0, -95083744390)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] [⟨2,2358152725579,0,11610543816012,[(0, -230655070047)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩])) (HAppend.hAppend [⟨3,2453236469969,0,11998173184819,[(2, -190167488780),(1, -461310140094)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2220794834802,0,12345542993535,[(1, 3573130240)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4723331181187,0,22689644875867,[(5, -7507609039155),(3, -6810284133654)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,793288405659,0,7018328991889,[(1, 2858585988526)],[9,11,13,15,27,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1023943475706,0,7710294202030,[(9, -691965210141),(3, 4287878982789)],[11,15,27,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,791501840539,0,8057664010746,[(9, 5359695360),(5, 4287878982789)],[13,15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3294038186924,0,18067809396286,[(13, -10010145385540),(11, -9080378844872),(7, 5717171977052)],[15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,1592317160629,0,10078872686112,[(2, 1531671129900)],[18,19,23,27,31,55,63,87,95,119,127,247,255]⟩] [⟨11,1687400905019,0,10364123919282,[(18, -285251233170),(3, 2297506694850)],[19,23,27,31,55,63,87,95,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,3957495616237,0,22048553972164,[(19, -9080378844872),(7, 3063342259800)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,258107910756,0,4646951942230,[(19, 5717171977052),(11, 3063342259800)],[27,31,63,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,2528202621974,0,15997425498320,[(27, -11350473556090),(23, 7146464971315),(15, 3829177824750)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2198701689453,0,12591126908931,[(7, 10098517966936)],[39,47,55,63,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,769408695190,0,5444661937616,[(39, 7146464971315),(15, 12623147458670)],[47,63,111,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1432866124503,0,9425406513494,[(39, 3829177824750),(23, 12623147458670)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3573130240,0,849648547916,[(55, 8575757965578),(47, 4595013389700),(31, 15147776950404)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5544394687183,0,33156847468786,[(7, -3284254023984)],[71,79,87,95,103,111,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,4115101692920,0,27105718994942,[(71, 7146464971315),(15, -4105317529980)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,4778559122233,0,31749921000133,[(71, 3829177824750),(23, -4105317529980)],[87,95,119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,3349266127970,0,24269499532026,[(87, 8575757965578),(79, 4595013389700),(31, -4926381035976)],[95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,3019765195449,0,20533700010116,[(71, 12623147458670),(39, -4105317529980)],[103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,1590472201186,0,11957942044538,[(103, 8575757965578),(79, 15147776950404),(47, -4926381035976)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,2253929630499,0,16602144049729,[(103, 4595013389700),(87, 15147776950404),(55, -4926381035976)],[119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,824636636236,0,6597093089888,[(119, 10005050959841),(111, 5360848954650),(95, 17672406442138),(63, -5747444541972)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 119 (default : Site)) [⟨27,1429292994263,0,11434343954104,[(119, 5772456453652)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,0,0,0,[(247, 11434343954104),(127, 6597093089888)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,247]⟩
def initial : Sparse.Cells := [(28, 156, 208317217758768),(27, 24, -181099738556142),(26, 132, -755823586448802),(25, 24, -319638693443790),(24, 28, -308437149616966),(23, 6, -103324010820030),(22, 40, -855474757337645),(21, 9, -238198216048236),(20, 11, -271489538765536),(19, 3, -84512908289430),(18, 40, -139496455823425),(17, 9, -97679110143576),(16, 11, -97513502883576),(15, 3, -44364592316670),(14, 20, -374986350781255),(13, 6, -64281300667218),(12, 6, -140540936053176),(11, 3, -47829680080482),(10, 1, -16186731224665),(9, 8, -175573485150211),(8, 2, -28010264260901),(7, 3, -42793163297292),(6, 1, -14724245040382),(5, 3, -74660146217478),(4, 1, -17579257898668),(3, 2, -35952711012347),(2, 1, -17718402354565),(1, 1, -17582831028908),(0, 1, -17487747284518)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,31,[]⟩,⟨3,20,[]⟩,⟨5,12,[]⟩,⟨7,8,[]⟩]
def batchB004 : List Choice := [⟨9,27,[]⟩,⟨11,17,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨18,12,[]⟩,⟨19,8,[]⟩,⟨23,4,[]⟩,⟨27,6,[]⟩]
def batchB012 : List Choice := [⟨31,2,[]⟩,⟨39,6,[]⟩,⟨47,4,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB012))⟩
end NOTTKernel.R02022

namespace NOTTKernel.R02022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02022

namespace NOTTKernel.R02022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02022

namespace NOTTKernel.R02022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02022

namespace NOTTKernel.R02022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02022

namespace NOTTKernel.R02022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02022

namespace NOTTKernel.R02022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02022

namespace NOTTKernel.R02022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB012))
end NOTTKernel.R02022

namespace NOTTKernel.R02022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,7,119],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02022
