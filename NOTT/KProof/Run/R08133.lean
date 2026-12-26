import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,15,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018534116143,[],[[14422387111490000,7,4,5],[134349204578400000,4,5,6],[374475434366300000,4,6,7],[27949929604040000000,1,8],[676581285239000000000,5,7,8],[20593462380000000,1,0],[20593462380000000,1,1],[20593462380000000,1,2],[20593462380000000,1,3],[20593462380000000,1,4],[20593462380000000,1,5],[20593462380000000,1,6],[20593462380000000,1,7]]⟩
def wire : List Int := ((([9,7,-26593368383967,34,0,0,0,2811467730305,0,0,1,1,0,2809408384067,0,1,0,2059346238,2,1,0,2809408384067,0,1,0,2059346238,3,2,1,2807349037829,0,2,2,4118692476,1,4118692476,5,2,1,3263623690419,0,1,1,-908430612704,7,3,1,3261564344181] ++ [0,2,5,6178038714,3,-1362645919056,11,3,1,3175714028743,0,1,3,-1105094972742,15,4,1,4579128736553,0,2,11,-5613658831240,7,-5270257569488,21,3,1,1460857201376,0,1,5,5408299467129,23,4,1,1458797855138,0,2,21,8237384952,7,7211065956172,31,5,1,2776362247510,0,2]) ++ ([23,-6587821961860,15,9013832445215,37,3,1,3262504788613,0,1,5,3356705418,39,4,1,3260445442375,0,2,37,8237384952,7,4475607224,47,5,1,4578009834747,0,2,39,-6587821961860,15,5594509030,53,4,1,1459738299570,0,2,37,7211065956172,21,4475607224,55,5,1,1457678953332,0,3] ++ [53,10296731190,39,9013832445215,23,5594509030,63,6,1,2775243345704,0,3,55,-7905386354232,47,10816598934258,31,6713410836,75,4,1,401968047475,0,1,11,11094983925072,79,5,1,1805382755285,0,2,75,-7017073539050,15,13868729906340,95,6,1,2616266242,0,2,79,10816598934258,31,16642475887608,111,6])) ++ (([1,1804263853479,0,2,79,6713410836,47,16642475887608,127,7,1,1497364436,0,3,111,12619365423301,95,7832312642,63,19416221868876,143,5,1,6696043047282,0,1,15,-10584571553645,159,6,1,4893276558239,0,2,143,10816598934258,31,-12701485864374,175,6,1,6694924145476,0,2,143,6713410836,47,-12701485864374] ++ [191,7,1,4892157656433,0,3,175,12619365423301,159,7832312642,63,-14818400175103,207,6,1,3922297066014,0,2,143,16642475887608,79,-12701485864374,223,7,1,2119530576971,0,3,207,12619365423301,159,19416221868876,95,-14818400175103,239,7,1,3921178164208,0,3,207,7832312642,175,19416221868876,111,-14818400175103,255,8]) ++ ([1,2118411675165,0,4,239,14422131912344,223,8951214448,191,22189967850144,127,-16935314485832,431,7,1,4576512470311,0,1,175,14828881726155,447,8,1,2773745981268,0,2,431,14422131912344,191,16947293401320,495,8,1,1802766489043,0,2,431,22189967850144,239,16947293401320,511,9,1,0,0,3,495,16224898401387] ++ [447,24963713831412,255,19065705076485])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511],34,511,-26593368383967,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2811467730305,0,15933815289547,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩] [⟨1,2809408384067,0,15931755943309,[(0, 2059346238)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩]) (HAppend.hAppend [⟨2,2809408384067,0,15931755943309,[(0, 2059346238)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩] [⟨3,2807349037829,0,15927637250833,[(2, 4118692476),(1, 4118692476)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3263623690419,0,17609413681124,[(1, -908430612704)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3261564344181,0,19403942785215,[(5, 6178038714),(3, -1362645919056)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3175714028743,0,17032732223575,[(3, -1105094972742)],[11,15,31,47,63,75,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4579128736553,0,26823551743893,[(11, -5613658831240),(7, -5270257569488)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1460857201376,0,12201114213995,[(5, 5408299467129)],[21,23,31,53,55,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1458797855138,0,12192876829043,[(21, 8237384952),(7, 7211065956172)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2776362247510,0,18780698790903,[(23, -6587821961860),(15, 9013832445215)],[31,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,3262504788613,0,20862588792659,[(5, 3356705418)],[37,39,47,53,55,63,111,127,175,191,239,255,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,3260445442375,0,22655058550512,[(37, 8237384952),(7, 4475607224)],[39,47,55,63,111,127,175,191,239,255,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4578009834747,0,31392231901562,[(39, -6587821961860),(15, 5594509030)],[47,63,111,127,175,191,239,255,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,1459738299570,0,13651522836487,[(37, 7211065956172),(21, 4475607224)],[53,55,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,1457678953332,0,13641226105297,[(53, 10296731190),(39, 9013832445215),(23, 5594509030)],[55,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2775243345704,0,21546612459529,[(55, -7905386354232),(47, 10816598934258),(31, 6713410836)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨17,401968047475,0,5937748298503,[(11, 11094983925072)],[75,79,95,111,127,207,223,239,255,495,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,1805382755285,0,12954821837553,[(75, -7017073539050),(15, 13868729906340)],[79,95,111,127,207,223,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,2616266242,0,2138222903295,[(79, 10816598934258),(31, 16642475887608)],[95,127,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1804263853479,0,14749756013954,[(79, 6713410836),(47, 16642475887608)],[111,127,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,1497364436,0,2130390590653,[(111, 12619365423301),(95, 7832312642),(63, 19416221868876)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6696043047282,0,48336497601842,[(15, -10584571553645)],[143,159,175,191,207,223,239,255,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,4893276558239,0,38490878159809,[(143, 10816598934258),(31, -12701485864374)],[159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,6694924145476,0,52588413671583,[(143, 6713410836),(47, -12701485864374)],[175,191,239,255,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,4892157656433,0,41255672926629,[(175, 12619365423301),(159, 7832312642),(63, -14818400175103)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,3922297066014,0,31694021714234,[(143, 16642475887608),(79, -12701485864374)],[207,223,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,2119530576971,0,19074656290933,[(207, 12619365423301),(159, 19416221868876),(95, -14818400175103)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,3921178164208,0,33172191802707,[(207, 7832312642),(175, 19416221868876),(111, -14818400175103)],[239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,2118411675165,0,19065705076485,[(239, 14422131912344),(223, 8951214448),(191, 22189967850144),(127, -16935314485832)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 175 (default : Site)) [⟨30,4576512470311,0,38414866251531,[(175, 14828881726155)],[431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,2773745981268,0,24963713831412,[(431, 14422131912344),(191, 16947293401320)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨32,1802766489043,0,16224898401387,[(431, 22189967850144),(239, 16947293401320)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨33,0,0,0,[(495, 16224898401387),(447, 24963713831412),(255, 19065705076485)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495]⟩
def initial : Sparse.Cells := [(33, 326, 626715964320180),(32, 56, -672191187851069),(31, 70, -1378111297825135),(30, 14, -428421377802801),(29, 200, -3792176843977128),(28, 42, -1266215682805724),(27, 42, -841026852217792),(26, 12, -368137770007591),(25, 56, -2100648197269070),(24, 14, -636025721968971),(23, 14, -509910390862381),(22, 5, -218738752915496),(21, 60, -416910933467950),(20, 16, -296878881943482),(19, 16, -149143779790048),(18, 7, -143700995479517),(17, 2, -33194602785846),(16, 28, -716577647838036),(15, 10, -200985172234464),(14, 2, -42372281564923),(13, 9, -303007163328289),(12, 4, -110867952878728),(11, 1, -27496382945015),(10, 9, -230941259838809),(9, 4, -83843239070173),(8, 1, -22091440183304),(7, 5, -165815895147271),(6, 2, -55384570635990),(5, 3, -83393234140337),(4, 1, -27499739650433),(3, 2, -53174380690506),(2, 1, -26591309037729),(1, 1, -26591309037729),(0, 1, -26593368383967)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,77,[]⟩]
def batchB001 : List Choice := [⟨5,76,[]⟩]
def batchB002 : List Choice := [⟨7,48,[]⟩,⟨11,45,[]⟩]
def batchB004 : List Choice := [⟨15,22,[]⟩,⟨21,43,[]⟩,⟨23,25,[]⟩]
def batchB007 : List Choice := [⟨31,12,[]⟩,⟨37,8,[]⟩,⟨39,6,[]⟩,⟨47,4,[]⟩,⟨53,11,[]⟩,⟨55,6,[]⟩,⟨63,2,[]⟩,⟨75,33,[]⟩]
def batchB015 : List Choice := [⟨79,14,[]⟩,⟨95,5,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB004 (HAppend.hAppend batchB007 batchB015)))⟩
end NOTTKernel.R08133

namespace NOTTKernel.R08133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08133

namespace NOTTKernel.R08133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08133

namespace NOTTKernel.R08133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08133

namespace NOTTKernel.R08133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08133

namespace NOTTKernel.R08133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08133

namespace NOTTKernel.R08133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08133

namespace NOTTKernel.R08133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08133

namespace NOTTKernel.R08133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08133

namespace NOTTKernel.R08133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08133

namespace NOTTKernel.R08133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB004 (Sparse.both passB007 passB015)))
end NOTTKernel.R08133

namespace NOTTKernel.R08133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,15,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08133
