import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,5,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10073825179432,[],[[1974710315440000,7,4,5],[45346306211010000,7,5,6],[1845814561428000000000,5,6,7],[366633863127000,12,3,6],[3055449922800000000,27,8688],[92281474290000000,1,0],[92281474290000000,1,1],[92281474290000000,1,2],[92281474290000000,1,3],[92281474290000000,1,4],[92281474290000000,1,5],[92281474290000000,1,6],[92281474290000000,1,7]]⟩
def wire : List Int := (([8,6,-24574995473743,28,0,0,0,3129275102230,-18332699536800,0,1,1,0,3120046954801,-18332699536800,1,0,9228147429,2,1,1,3120046954801,0,1,0,9228147429,3,2,1,3110818807372,0,2,2,18456294858,1,18456294858,5,2,1,6083715809675,-18332699536800,1,1,-5927337709748,7,3,1,6123569087137] ++ ([0,2,5,-119559832386,3,-9038250839295,9,2,1,2744184944245,-18332699536800,1,1,751724021112,11,3,1,2734956796816,0,2,9,27684442287,3,1127586031668,13,3,1,5707853799119,-18332699536800,2,9,-8891006564622,5,1127586031668,15,4,1,5747707076581,0,3,13,-159413109848,11,-12051001119060,7,1503448042224,23,4] ++ [1,5867788483274,0,1,7,1023122415452,31,5,1,5491926472718,0,2,23,1879310052780,15,1278903019315,39,4,1,650098909277,0,1,7,21893880711440,47,5,1,274236898721,0,2,39,1879310052780,15,27367350889300,55,5,1,394318305414,0,2,39,1278903019315,23,27367350889300,63,6,1,18456294858])) ++ ([0,3,55,2255172063336,47,1534683623178,31,32840821067160,69,3,1,7284123023618,-18332699536800,1,5,-3601221641829,71,4,1,7323976301080,0,2,69,-159413109848,7,-4801628855772,77,4,1,6908261013062,-18332699536800,2,69,1503448042224,13,-4801628855772,79,5,1,6948114290524,0,3,77,-199266387310,71,1879310052780,15,-6002036069715] ++ ([87,5,1,7068195697217,0,2,71,1278903019315,23,-6002036069715,95,6,1,6692333686661,0,3,87,2255172063336,79,1534683623178,31,-7202443283658,103,5,1,1850506123220,0,2,71,27367350889300,39,-6002036069715,111,6,1,1474644112664,0,3,103,2255172063336,79,32840821067160,47,-7202443283658,119,6,1,1594725519357] ++ [0,3,103,1534683623178,87,32840821067160,55,-7202443283658,127,7,1,1218863508801,0,4,119,2631034073892,111,1790464227041,95,38314291245020,63,-8402850497601,223,7,1,5473470177860,0,1,95,8532044561607,255,8,1,0,0,2,223,43787761422880,127,9750908070408])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,223,255],28,255,-24574995473743,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3129275102230,-18332699536800,17645365563197,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend [⟨1,3120046954801,-18332699536800,17636137415768,[(0, 9228147429)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,223,255]⟩] [⟨2,3120046954801,0,17636137415768,[(0, 9228147429)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩])) (HAppend.hAppend [⟨3,3110818807372,0,17617681120910,[(2, 18456294858),(1, 18456294858)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6083715809675,-18332699536800,26536372127819,[(1, -5927337709748)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6123569087137,0,26655931960205,[(5, -119559832386),(3, -9038250839295)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2744184944245,-18332699536800,18226775408512,[(1, 751724021112)],[9,11,13,15,31,47,63,77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2734956796816,0,18199090966225,[(9, 27684442287),(3, 1127586031668)],[11,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5707853799119,-18332699536800,30090678975437,[(9, -8891006564622),(5, 1127586031668)],[13,15,31,47,63,77,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5747707076581,0,30250092085285,[(13, -159413109848),(11, -12051001119060),(7, 1503448042224)],[15,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5867788483274,0,30970580525443,[(7, 1023122415452)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5491926472718,0,34188878639967,[(23, 1879310052780),(15, 1278903019315)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,650098909277,0,4762051248765,[(7, 21893880711440)],[39,47,55,63,103,111,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,274236898721,0,2882741195985,[(39, 1879310052780),(15, 27367350889300)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,394318305414,0,3603229636143,[(39, 1278903019315),(23, 27367350889300)],[55,63,119,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,18456294858,0,1348057572807,[(55, 2255172063336),(47, 1534683623178),(31, 32840821067160)],[63,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨16,7284123023618,-18332699536800,41004482140237,[(5, -3601221641829)],[69,71,77,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,7323976301080,0,41163895250085,[(69, -159413109848),(7, -4801628855772)],[71,79,87,95,103,111,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨18,6908261013062,-18332699536800,44182926977299,[(69, 1503448042224),(13, -4801628855772)],[77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6948114290524,0,44382193364609,[(77, -199266387310),(71, 1879310052780),(15, -6002036069715)],[79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,7068195697217,0,45222763211460,[(71, 1278903019315),(23, -6002036069715)],[87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6692333686661,0,48065199315428,[(87, 2255172063336),(79, 1534683623178),(31, -7202443283658)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1850506123220,0,13796544360785,[(71, 27367350889300),(39, -6002036069715)],[103,111,119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,1474644112664,0,11541372297449,[(103, 2255172063336),(79, 32840821067160),(47, -7202443283658)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,1594725519357,0,12381942144300,[(103, 1534683623178),(87, 32840821067160),(55, -7202443283658)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1218863508801,0,9750908070408,[(119, 2631034073892),(111, 1790464227041),(95, 38314291245020),(63, -8402850497601)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨26,5473470177860,0,43787761422880,[(95, 8532044561607)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(223, 43787761422880),(127, 9750908070408)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,223]⟩
def initial : Sparse.Cells := [(27, 147, 1071769303602694),(26, 33, -908442817596093),(25, 114, -576387525782765),(24, 20, -184592531536025),(23, 33, -282122302253646),(22, 7, -87081266092580),(21, 33, -1190000288129124),(20, 7, -254047332460484),(19, 15, -554245619491827),(18, 3, -159262803831829),(17, 4, -146442414965005),(16, 1, -52427026214691),(15, 28, -60470201986995),(14, 6, -40877806113379),(13, 11, -69967060999753),(12, 3, -32102146475630),(11, 11, -341286918847597),(10, 3, -94714421363594),(9, 8, -262441651796863),(8, 2, -98735967947818),(7, 3, -70625808862491),(6, 1, -42146742842002),(5, 3, -97783788609950),(4, 1, -48825804572862),(3, 2, -49094622062912),(2, 1, -24565767326314),(1, 1, -42898466863114),(0, 1, -42907695010543)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,23,[]⟩,⟨3,18,[]⟩,⟨5,26,[]⟩,⟨7,12,[]⟩]
def batchB004 : List Choice := [⟨9,15,[]⟩,⟨11,5,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨39,20,[]⟩,⟨47,4,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨69,2,[]⟩,⟨71,0,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R05641

namespace NOTTKernel.R05641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05641

namespace NOTTKernel.R05641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05641

namespace NOTTKernel.R05641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05641

namespace NOTTKernel.R05641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05641

namespace NOTTKernel.R05641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05641

namespace NOTTKernel.R05641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R05641

namespace NOTTKernel.R05641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,5,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05641
