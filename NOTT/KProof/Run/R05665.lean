import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,7,111],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10071118998048,[],[[38459644912150000,7,4,5],[30770177543920000,7,5,6],[903488177328000000000,5,6,7],[2173529577065000000,27,8688],[88898747560000000,1,0],[88898747560000000,1,1],[88898747560000000,1,2],[88898747560000000,1,3],[88898747560000000,1,4],[88898747560000000,1,5],[88898747560000000,1,6],[88898747560000000,1,7]]⟩
def wire : List Int := (([8,6,-16993990769050,26,0,0,0,2244648575111,-13041177462390,0,1,1,0,2235758700355,-13041177462390,1,0,8889874756,2,1,1,2235758700355,0,1,0,8889874756,3,2,1,2226868825599,0,2,2,17779749512,1,17779749512,5,2,1,2226868825599,-13041177462390,1,1,17779749512,7,3,1,4842174365318] ++ ([0,2,5,-7845916619157,3,-7845916619157,9,2,1,2226868825599,-13041177462390,1,1,17779749512,11,3,1,2217978950843,0,2,9,26669624268,3,26669624268,13,3,1,2217978950843,-13041177462390,2,9,26669624268,5,26669624268,15,4,1,4833284490562,0,3,13,-10461222158876,11,-10461222158876,7,35559499024,23,4] ++ [1,31405525056,0,1,7,19243075361048,31,5,1,22515650300,0,2,23,44449373780,15,24053844201310,39,4,1,4837438464531,0,1,7,18943603148,47,5,1,4828548589775,0,2,39,44449373780,15,23679503935,55,5,1,26669624269,0,2,39,24053844201310,23,23679503935,63,6,1,17779749513])) ++ ([0,3,55,53339248536,47,28864613041572,31,28415404722,71,4,1,6103325890298,0,1,7,-5044606099920,79,5,1,6094436015542,0,2,71,44449373780,15,-6305757624900,87,5,1,1292557050036,0,2,71,24053844201310,23,-6305757624900,95,6,1,1283667175280,0,3,87,53339248536,79,28864613041572,31,-7566909149880] ++ ([103,5,1,6098589989511,0,2,71,23679503935,39,-6305757624900,111,6,1,6089700114755,0,3,103,53339248536,79,28415404722,47,-7566909149880,119,6,1,1287821149249,0,3,103,28864613041572,87,28415404722,55,-7566909149880,127,7,1,1278931274493,0,4,119,62229123292,111,33675381881834,95,33151305509,63,-8828060674860] ++ [239,7,1,4810768840262,0,1,111,8952518921451,255,8,1,0,0,2,239,38486150722096,127,10231450195944])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255],26,255,-16993990769050,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2244648575111,-13041177462390,12900082665745,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend [⟨1,2235758700355,-13041177462390,12891192790989,[(0, 8889874756)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] [⟨2,2235758700355,0,12891192790989,[(0, 8889874756)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩])) (HAppend.hAppend [⟨3,2226868825599,0,12873413041477,[(2, 17779749512),(1, 17779749512)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2226868825599,-13041177462390,12873413041477,[(1, 17779749512)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4842174365318,0,20719329660634,[(5, -7845916619157),(3, -7845916619157)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2226868825599,-13041177462390,15051096592508,[(1, 17779749512)],[9,11,13,15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2217978950843,0,15024426968240,[(9, 26669624268),(3, 26669624268)],[11,15,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2217978950843,-13041177462390,15024426968240,[(9, 26669624268),(5, 26669624268)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4833284490562,0,25485649127116,[(13, -10461222158876),(11, -10461222158876),(7, 35559499024)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,31405525056,0,1476254299586,[(7, 19243075361048)],[23,31,55,63,87,95,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,22515650300,0,1431804925806,[(23, 44449373780),(15, 24053844201310)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,4837438464531,0,25510572970930,[(7, 18943603148)],[39,47,55,63,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4828548589775,0,30268002562656,[(39, 44449373780),(15, 23679503935)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,26669624269,0,1456728769620,[(39, 24053844201310),(23, 23679503935)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,17779749513,0,1403389521084,[(55, 53339248536),(47, 28864613041572),(31, 28415404722)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,6103325890298,0,34371784951299,[(7, -5044606099920)],[71,79,87,95,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,6094436015542,0,39129214543025,[(71, 44449373780),(15, -6305757624900)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,1292557050036,0,10317940749989,[(71, 24053844201310),(23, -6305757624900)],[87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1283667175280,0,10264601501453,[(87, 53339248536),(79, 28864613041572),(31, -7566909149880)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,6098589989511,0,39158292360808,[(71, 23679503935),(39, -6305757624900)],[103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,6089700114755,0,43906832077778,[(103, 53339248536),(79, 28415404722),(47, -7566909149880)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1287821149249,0,10293679319236,[(103, 28864613041572),(87, 28415404722),(55, -7566909149880)],[119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,1278931274493,0,10231450195944,[(119, 62229123292),(111, 33675381881834),(95, 33151305509),(63, -8828060674860)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨24,4810768840262,0,38486150722096,[(111, 8952518921451)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 38486150722096),(127, 10231450195944)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239]⟩
def initial : Sparse.Cells := [(25, 130, 912071990154669),(24, 28, -651366663524119),(23, 102, -557781486526188),(22, 18, -126746490304692),(21, 28, -902037193324747),(20, 6, -182802648436845),(19, 28, -205162417100872),(18, 6, -53039759071020),(17, 11, -351228647661132),(16, 3, -89573531591577),(15, 28, -21608740364657),(14, 6, -18860798575311),(13, 11, -285402501521248),(12, 3, -74382882482373),(11, 11, -35488788668548),(10, 3, -16710487208673),(9, 8, -211342403191695),(8, 2, -59963657965808),(7, 3, -50821954561542),(6, 1, -30008498607172),(5, 3, -74439713291817),(4, 1, -30008498607172),(3, 2, -33934642289564),(2, 1, -16985100894294),(1, 1, -30026278356684),(0, 1, -30035168231440)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,15,[]⟩,⟨3,14,[]⟩,⟨5,39,[]⟩,⟨7,13,[]⟩]
def batchB004 : List Choice := [⟨9,12,[]⟩,⟨11,0,[]⟩,⟨13,5,[]⟩,⟨15,0,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R05665

namespace NOTTKernel.R05665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05665

namespace NOTTKernel.R05665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05665

namespace NOTTKernel.R05665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05665

namespace NOTTKernel.R05665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05665

namespace NOTTKernel.R05665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05665

namespace NOTTKernel.R05665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R05665

namespace NOTTKernel.R05665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,7,111],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05665
