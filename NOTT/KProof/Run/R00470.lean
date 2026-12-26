import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,3,59],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053462364480,[],[[4516129032258000,12,2,5],[483870967742000,12,3,5],[250000000000000000000,25,6,20,157],[76374806400000000,1,0],[76374806400000000,1,1],[76374806400000000,1,2],[76374806400000000,1,3],[76374806400000000,1,4],[76374806400000000,1,5],[76374806400000000,1,6]]⟩
def wire : List Int := (([7,4,-28691042154635,25,0,0,0,5053462364480,0,0,1,1,1,5045824883840,0,1,0,7637480640,2,1,1,5045824883840,0,1,0,7637480640,3,2,1,5038187403200,0,2,2,15274961280,1,15274961280,5,2,1,522058370942,0,1,1,9047533025796,7,3,1,514420890302] ++ ([0,2,5,22912441920,3,13571299538694,9,2,1,4554316435458,0,1,1,983016896764,11,3,1,4546678954818,0,2,9,22912441920,3,1474525345146,13,3,1,30549922560,0,2,9,13571299538694,5,1474525345146,15,4,1,22912441920,0,3,13,30549922560,11,18095066051592,7,1966033793528,18,2] ++ [1,5038187403200,0,1,2,15274961280,19,3,1,5030549922560,0,2,18,22912441920,3,22912441920,23,4,1,506783409662,0,2,19,18095066051592,7,30549922560,27,4,1,4539041474178,0,2,19,1966033793528,11,30549922560,31,5,1,15274961280,0,3,27,22618832564490,23,2457542241910,15,38187403200])) ++ ([35,3,1,10030549922560,0,1,3,-14977087558080,39,4,1,5506783409662,0,2,35,18095066051592,7,-19969450077440,43,4,1,9539041474178,0,2,35,1966033793528,11,-19969450077440,47,5,1,5015274961280,0,3,43,22618832564490,39,2457542241910,15,-24961812596800,51,4,1,10022912441920,0,2,35,30549922560] ++ ([19,-19969450077440,55,5,1,5499145929022,0,3,51,22618832564490,39,38187403200,23,-24961812596800,59,5,1,9531403993538,0,3,51,2457542241910,43,38187403200,27,-24961812596800,63,6,1,5007637480640,0,4,59,27142599077388,55,2949050690292,47,45824883840,31,-29954175116160,123,6,1,4523766512898,0,1,59,30045824883840] ++ [127,7,1,0,0,2,123,31666365590286,63,35053462364480])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,123,127],25,127,-28691042154635,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5053462364480,0,15697720425662,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,123,127]⟩] [⟨1,5045824883840,0,15690082945022,[(0, 7637480640)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,123,127]⟩]) (HAppend.hAppend [⟨2,5045824883840,0,20690082945022,[(0, 7637480640)],[2,3,7,11,15,18,19,23,27,31,35,39,43,47,51,55,59,63,123,127]⟩] (HAppend.hAppend [⟨3,5038187403200,0,20674807983742,[(2, 15274961280),(1, 15274961280)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,123,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,522058370942,0,6642549919226,[(1, 9047533025796)],[5,7,13,15,23,31,39,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,514420890302,0,7103508445048,[(5, 22912441920),(3, 13571299538694)],[7,15,23,31,39,47,55,63,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,4554316435458,0,18739324112774,[(1, 983016896764)],[9,11,13,15,27,31,43,47,59,63,123,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4546678954818,0,23232540703112,[(9, 22912441920),(3, 1474525345146)],[11,15,27,31,43,47,59,63,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,30549922560,0,5168024574080,[(9, 13571299538694),(5, 1474525345146)],[13,15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,22912441920,0,5137474651520,[(13, 30549922560),(11, 18095066051592),(7, 1966033793528)],[15,31,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,5038187403200,0,25674807983742,[(2, 15274961280)],[18,19,23,27,31,51,55,59,63,123,127]⟩] [⟨11,5030549922560,0,25651895541822,[(18, 22912441920),(3, 22912441920)],[19,23,27,31,51,55,59,63,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,506783409662,0,7556829490230,[(19, 18095066051592),(7, 30549922560)],[23,31,55,63,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,4539041474178,0,27718119812810,[(19, 1966033793528),(11, 30549922560)],[27,31,59,63,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,15274961280,0,5099287248320,[(27, 22618832564490),(23, 2457542241910),(15, 38187403200)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,10030549922560,0,55651895541822,[(3, -14977087558080)],[35,39,43,47,51,55,59,63,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,5506783409662,0,37556829490230,[(35, 18095066051592),(7, -19969450077440)],[39,47,55,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,9539041474178,0,57718119812810,[(35, 1966033793528),(11, -19969450077440)],[43,47,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,5015274961280,0,35099287248320,[(43, 22618832564490),(39, 2457542241910),(15, -24961812596800)],[47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,10022912441920,0,60621345619262,[(35, 30549922560),(19, -19969450077440)],[51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨20,5499145929022,0,38002513054772,[(51, 22618832564490),(39, 38187403200),(23, -24961812596800)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,9531403993538,0,61712190474126,[(51, 2457542241910),(43, 38187403200),(27, -24961812596800)],[59,63,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,5007637480640,0,35053462364480,[(59, 27142599077388),(55, 2949050690292),(47, 45824883840),(31, -29954175116160)],[63,127]⟩] (List.replicate 59 (default : Site)))) (HAppend.hAppend [⟨23,4523766512898,0,31666365590286,[(59, 30045824883840)],[123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,0,0,0,[(123, 31666365590286),(63, 35053462364480)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,123]⟩
def initial : Sparse.Cells := [(24, 86, 536284008727668),(23, 16, -276974351946858),(22, 70, -2147145854283650),(21, 16, -757707550088298),(20, 16, -511739808152822),(19, 5, -233073336741175),(18, 18, -564376639010630),(17, 5, -225331401257303),(16, 5, -160815272225047),(15, 2, -87290434541590),(14, 20, -196529598900700),(13, 6, -162010584734570),(12, 6, -81365423444250),(11, 3, -85935651812385),(10, 1, -28668129712715),(9, 8, -103917338785880),(8, 2, -32290434541590),(7, 3, -82064684070449),(6, 1, -27700387777231),(5, 3, -49806619554321),(4, 1, -19635871648199),(3, 2, -57336259425430),(2, 1, -28683404673995),(1, 1, -28683404673995),(0, 1, -28691042154635)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,139,[]⟩]
def batchB001 : List Choice := [⟨2,26,[]⟩,⟨3,24,[]⟩]
def batchB003 : List Choice := [⟨5,83,[]⟩]
def batchB004 : List Choice := [⟨7,20,[]⟩,⟨9,25,[]⟩,⟨11,6,[]⟩,⟨13,13,[]⟩,⟨15,4,[]⟩,⟨18,7,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩]
def batchB013 : List Choice := [⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB013)))⟩
end NOTTKernel.R00470

namespace NOTTKernel.R00470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00470

namespace NOTTKernel.R00470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00470

namespace NOTTKernel.R00470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00470

namespace NOTTKernel.R00470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 22, 2882914081869484406798071822577869659545967941851937603835438474180600964258195664689728257668057846897164795005492145123608789258812039642831118387743753061616680306297215617837017101256866283748076393285487470322259618797630343674010196019458584216045759091140047071397655946172972207670764311220901667643105685285724946638351925481146485242961875715425989990231833693141421681472729684581024631401364001083727701180675272505166621167884941873567120916634110811139849346476764818558656252841588698058776458737380977105228796867544884472798447100254853594089613231613762258374201477720951148261752845202884380428424502050968649177494789939357359709117593806697126882602327884944096354064609917689416830968444169227266146828119047674621266315276216244687935857236586253939148385068224742678249783320)] 12 82447198326324279713311236525094082561)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(9007199254740992, 5, 1288513762756972500653756874022845806599825190325566594281787409888496555933436810467446255106744853981443350647992886664602738482604702076048827951763872484916551226417176)] 2 63503),(Sparse.frame 125 [(18014398509481984, 6, 584611350668196227125619189537307348534134697302606483150870887554601202492079674483908348650946156957894150760755195568099480377534887717108218505649410892286920400570564061126829535600900287252084400555859992)] 1 31),(Sparse.frame 126 [(36028797018963968, 11, 2716774063210645504556625681167839195388528982426556422230466683076805573353763260245246117282240930028913449322378653664731916520664942588183140137874814011994856296624757959944414722805779886361579187068415945382814900174686203314606318828076347434307453481888378715349498715511889327320338099234930154376919773357203409023577012545753409904369928463556092409951371258112664174698462707665109016)] 3 130070543),(Sparse.frame 127 [(36028797018963968, 22, 2882914081869484406798071822577869659545967941851937603835438474180600964258195664689728257668057846897164795005492145123608789258812039642831118387743753061616680306297215617837017101256866283748076393285487470322259618797630343674010196019458584216045759091140047071397655946172972207670764311220901667643105685285724946638351925481146485242961875715425989990231833693141421681472729684581024631401364001083727701180675272505166621167884941873567120916634110811139849346476764818558656252841588698058776458737380977105228796867544884472798447100254853594089613231613762258374201477720951148261752845202884380428424502050968649177494789939357359709117593806697126882602327884944096354064609917689416830968444169227266146828119047674621266315276216244687935857236586253939148385068224742678249783320)] 9 9598117126888162423077881863)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 139 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 43 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00470

namespace NOTTKernel.R00470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00470

namespace NOTTKernel.R00470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00470

namespace NOTTKernel.R00470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00470

namespace NOTTKernel.R00470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00470

namespace NOTTKernel.R00470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00470

namespace NOTTKernel.R00470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB004 passB013)))
end NOTTKernel.R00470

namespace NOTTKernel.R00470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,3,59],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00470
