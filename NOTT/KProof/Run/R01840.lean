import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01840
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,11],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002319829205,[],[[342554987714200000,0,0,1],[50056352050400000,0,2,3],[54593123943000000,0,3,4],[293476094739700000,0,4,5],[232712982188800000,0,5,6],[505279579140000000,1,5],[2161994440700000000,1,6],[3314041720000000,1,0],[3314041720000000,1,1],[3314041720000000,1,2],[3314041720000000,1,3],[3314041720000000,1,4]]⟩
def wire : List Int := ((([7,2,-5434751988727,33,0,0,0,268384422844,0,0,1,1,0,268053018672,0,1,0,331404172,2,1,1,268053018672,0,1,0,3425881281314,3,2,1,267721614500,0,2,2,662808344,1,662808344,5,2,1,267721614500,0,1,1,662808344,7,3,1,267390210328] ++ [0,2,5,994212516,3,994212516,9,2,1,267721614500,0,1,1,501226328848,11,3,1,267390210328,0,2,9,994212516,3,501557733020,13,3,1,267390210328,0,2,9,994212516,5,994212516,15,4,1,267058806156,0,3,13,1325616688,11,1325616688,7,1325616688,18,2]) ++ ([1,267721614500,0,1,2,546594047774,19,3,1,267390210328,0,2,18,994212516,3,546925451946,23,4,1,267058806156,0,2,19,1325616688,7,547256856118,27,4,1,267058806156,0,2,19,501889137192,11,1325616688,31,5,1,266727401984,0,3,27,1657020860,23,1657020860,15,1657020860] ++ [34,2,1,217525060758,0,1,2,3035816863225,35,3,1,217193656586,0,2,34,994212516,3,3086344821139,39,4,1,216862252414,0,2,35,1325616688,7,3136872779053,43,4,1,216862252414,0,2,35,501889137192,11,3136872779053,47,5,1,216530848242,0,3,43,1657020860,39,1657020860])) ++ (([15,3187400736967,50,3,1,217193656586,0,2,34,546925451946,18,151583873742,51,4,1,216862252414,0,3,50,1325616688,35,547256856118,19,202111831656,55,5,1,216530848242,0,3,51,1657020860,39,547588260290,23,252639789570,59,5,1,216530848242,0,3,51,502220541364,43,1657020860,27,252639789570] ++ [63,6,1,216199444070,0,4,59,1988425032,55,1988425032,47,1988425032,31,303167747484,75,4,1,51190766258,0,1,11,3191927598168,79,5,1,50859362086,0,2,75,1657020860,15,3408127042238,91,5,1,50859362086,0,2,75,1657020860,27,3408127042238,95,6,1,50527957914,0,3]) ++ ([91,1988425032,79,1988425032,31,3624326486308,107,5,1,662808344,0,2,75,3187400736967,43,1080997220350,111,6,1,331404172,0,3,107,1988425032,79,3237928694881,47,1297196664420,123,6,1,331404172,0,3,107,1988425032,91,303167747484,59,1297196664420,127,7,1,0,0,4,123,2319829204] ++ [111,2319829204,95,353695705398,63,1513396108490])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,75,79,91,95,107,111,123,127],33,127,-5434751988727,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,268384422844,0,1821534918554,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,75,79,91,95,107,111,123,127]⟩] (HAppend.hAppend [⟨1,268053018672,0,1821203514382,[(0, 331404172)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,75,79,91,95,107,111,123,127]⟩] [⟨2,268053018672,0,1821203514382,[(0, 3425881281314)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,75,79,91,95,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,267721614500,0,1820540706038,[(2, 662808344),(1, 662808344)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,75,79,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,267721614500,0,1820540706038,[(1, 662808344)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,267390210328,0,1819546493522,[(5, 994212516),(3, 994212516)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,267721614500,0,1554476112398,[(1, 501226328848)],[9,11,13,15,27,31,43,47,59,63,75,79,91,95,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,267390210328,0,1553481899882,[(9, 994212516),(3, 501557733020)],[11,15,27,31,43,47,59,63,75,79,91,95,107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,267390210328,0,1819546493522,[(9, 994212516),(5, 994212516)],[13,15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,267058806156,0,1818220876834,[(13, 1325616688),(11, 1325616688),(7, 1325616688)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,267721614500,0,1669951044812,[(2, 546594047774)],[18,19,23,27,31,50,51,55,59,63,91,95,123,127]⟩] [⟨11,267390210328,0,1719153386038,[(18, 994212516),(3, 546925451946)],[19,23,27,31,51,55,59,63,91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,267058806156,0,1768024323092,[(19, 1325616688),(7, 547256856118)],[23,31,55,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,267058806156,0,1552156283194,[(19, 501889137192),(11, 1325616688)],[27,31,59,63,91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,266727401984,0,1816563855974,[(27, 1657020860),(23, 1657020860),(15, 1657020860)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨15,217525060758,0,1303493343688,[(2, 3035816863225)],[34,35,39,43,47,50,51,55,59,63,107,111,123,127]⟩]) (HAppend.hAppend [⟨16,217193656586,0,1302499131172,[(34, 994212516),(3, 3086344821139)],[35,39,43,47,51,55,59,63,107,111,123,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,216862252414,0,1301173514484,[(35, 1325616688),(7, 3136872779053)],[39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,216862252414,0,1085305474586,[(35, 501889137192),(11, 3136872779053)],[43,47,59,63,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,216530848242,0,1299516493624,[(43, 1657020860),(39, 1657020860),(15, 3187400736967)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨20,217193656586,0,1518367171070,[(34, 546925451946),(18, 151583873742)],[50,51,55,59,63,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,216862252414,0,1517041554382,[(50, 1325616688),(35, 547256856118),(19, 202111831656)],[51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,216530848242,0,1515384533522,[(51, 1657020860),(39, 547588260290),(23, 252639789570)],[55,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,216530848242,0,1299516493624,[(51, 502220541364),(43, 1657020860),(27, 252639789570)],[59,63,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨24,216199444070,0,1513396108490,[(59, 1988425032),(55, 1988425032),(47, 1988425032),(31, 303167747484)],[63,127]⟩] (List.replicate 11 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨25,51190766258,0,307144597548,[(11, 3191927598168)],[75,79,91,95,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,50859362086,0,355684130430,[(75, 1657020860),(15, 3408127042238)],[79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨27,50859362086,0,305487576688,[(75, 1657020860),(27, 3408127042238)],[91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,50527957914,0,353695705398,[(91, 1988425032),(79, 1988425032),(31, 3624326486308)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨29,662808344,0,4308254236,[(75, 3187400736967),(43, 1080997220350)],[107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,331404172,0,2319829204,[(107, 1988425032),(79, 3237928694881),(47, 1297196664420)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨31,331404172,0,2319829204,[(107, 1988425032),(91, 303167747484),(59, 1297196664420)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨32,0,0,0,[(123, 2319829204),(111, 2319829204),(95, 353695705398),(63, 1513396108490)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,75,79,91,95,107,111,123]⟩
def initial : Sparse.Cells := [(32, 198, 85548864866079),(31, 38, 24874664447721),(30, 40, 52537791813420),(29, 9, 13556817906704),(28, 40, -6881672067514),(27, 9, 987662648779),(26, 11, -9123429797199),(25, 3, -1795267457927),(24, 80, -120382382900580),(23, 20, -18360154948806),(22, 20, -23458044204016),(21, 8, -5536796764626),(20, 2, 263178821861),(19, 20, -13474641053464),(18, 6, -696100168370),(17, 6, -3699481291394),(16, 3, -241335664674),(15, 1, 1026946155812),(14, 20, -71272203145894),(13, 6, -17670803209302),(12, 6, -19036390614036),(11, 3, -7809397218511),(10, 1, -1462276659639),(9, 8, -34598149739756),(8, 2, -10364963606886),(7, 3, -11371050252431),(6, 1, -4933194255707),(5, 3, -12872740813943),(4, 1, -5433757776211),(3, 2, -7441965675280),(2, 1, -2008870707413),(1, 1, -5434420584555),(0, 1, -5434751988727)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,38,[]⟩,⟨3,32,[]⟩]
def batchB002 : List Choice := [⟨5,73,[55,60,69,70]⟩,⟨7,18,[14,17]⟩]
def batchB004 : List Choice := [⟨9,59,[43,48,58]⟩,⟨11,15,[9,12]⟩]
def batchB006 : List Choice := [⟨13,21,[12,19,20]⟩,⟨15,10,[4,9]⟩,⟨18,5,[]⟩,⟨19,4,[]⟩,⟨23,10,[]⟩,⟨27,4,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨75,3,[2]⟩,⟨79,4,[1]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 batchB006))⟩
end NOTTKernel.R01840

namespace NOTTKernel.R01840
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01840

namespace NOTTKernel.R01840
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01840

namespace NOTTKernel.R01840
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01840

namespace NOTTKernel.R01840
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01840

namespace NOTTKernel.R01840
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01840

namespace NOTTKernel.R01840
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01840

namespace NOTTKernel.R01840
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01840

namespace NOTTKernel.R01840
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 passB006))
end NOTTKernel.R01840

namespace NOTTKernel.R01840
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,11],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01840
