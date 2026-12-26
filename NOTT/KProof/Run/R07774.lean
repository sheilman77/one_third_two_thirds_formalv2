import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07774
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,79],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047454245440,[],[[32735831584530000,7,5,6],[2072655171591000000000,5,6,7],[1726416841547000,12,4,6],[146367241420450000000,25,7,20,173],[59317806800000000,1,0],[59317806800000000,1,1],[59317806800000000,1,2],[59317806800000000,1,3],[59317806800000000,1,4],[59317806800000000,1,5],[59317806800000000,1,6],[59317806800000000,1,7]]⟩
def wire : List Int := (([8,1,-22153152002851,19,0,0,0,2974799073848,0,0,1,1,1,2968867293168,0,1,0,5931780680,2,1,1,2968867293168,0,1,0,5931780680,3,2,1,2962935512488,0,2,2,11863561360,1,11863561360,5,2,1,2962935512488,0,1,1,11863561360,7,3,1,2957003731808] ++ [0,2,5,17795342040,3,17795342040,15,4,1,5837376216753,0,1,7,-11521489939780,23,4,1,1224655109581,0,1,7,6929394488908,31,5,1,4105027594526,0,2,23,-14401862424725,15,8661743111135,47,5,1,1744212183587,0,1,15,20465820165830,63,6,1,11863561360,0,2,47,10394091733362]) ++ ([31,24558984198996,79,5,1,6686134092891,0,1,15,-4243789380690,95,6,1,4953785470664,0,2,79,10394091733362,31,-5092547256828,111,6,1,2592970059725,0,2,79,24558984198996,47,-5092547256828,127,7,1,860621437498,0,3,111,12126440355589,95,28652148232162,63,-5941305132966,207,6,1,5825512655393,0,1] ++ [79,5163728624988,223,7,1,4093164033166,0,2,207,12126440355589,95,6024350062486,239,7,1,1732348622227,0,2,207,28652148232162,111,6024350062486,255,8,1,0,0,3,239,13858788977816,223,32745312265328,127,6884971499984]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,207,223,239,255],19,255,-22153152002851,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2974799073848,0,18065773314277,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] [⟨1,2968867293168,0,18059841533597,[(0, 5931780680)],[1,3,5,7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,2968867293168,0,18059841533597,[(0, 5931780680)],[2,3,7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] [⟨3,2962935512488,0,18047977972237,[(2, 11863561360),(1, 11863561360)],[3,7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2962935512488,0,18047977972237,[(1, 11863561360)],[5,7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2957003731808,0,18030182630197,[(5, 17795342040),(3, 17795342040)],[7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5837376216753,0,31803578266210,[(7, -11521489939780)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1224655109581,0,11100788141289,[(7, 6929394488908)],[23,31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4105027594526,0,25502650566014,[(23, -14401862424725),(15, 8661743111135)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1744212183587,0,11337758100380,[(15, 20465820165830)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,11863561360,0,943666367018,[(47, 10394091733362),(31, 24558984198996)],[63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,6686134092891,0,43570396054569,[(15, -4243789380690)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4953785470664,0,35537119732146,[(79, 10394091733362),(31, -5092547256828)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,2592970059725,0,19011411855573,[(79, 24558984198996),(47, -5092547256828)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,860621437498,0,6884971499984,[(111, 12126440355589),(95, 28652148232162),(63, -5941305132966)],[127,255]⟩] (List.replicate 79 (default : Site))) (HAppend.hAppend [⟨15,5825512655393,0,42510937209978,[(79, 5163728624988)],[207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,4093164033166,0,32745312265328,[(207, 12126440355589),(95, 6024350062486)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,1732348622227,0,13858788977816,[(207, 28652148232162),(111, 6024350062486)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(239, 13858788977816),(223, 32745312265328),(127, 6884971499984)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(18, 45, 208784319867108),(17, 9, -70823695340739),(16, 12, -284282406878235),(15, 3, -98157336042759),(14, 24, -119021741897814),(13, 6, -94768904369382),(12, 9, -276723542464617),(11, 3, -113648521917723),(10, 9, -24685525090113),(9, 3, -39519693278163),(8, 6, -163702012206012),(7, 3, -45564500489589),(6, 3, -100917153775653),(5, 3, -66352683956313),(4, 1, -22135356660811),(3, 2, -44270713321622),(2, 1, -22147220222171),(1, 1, -22147220222171),(0, 1, -22153152002851)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,5,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨15,0,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07774

namespace NOTTKernel.R07774
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07774

namespace NOTTKernel.R07774
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07774

namespace NOTTKernel.R07774
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07774

namespace NOTTKernel.R07774
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07774

namespace NOTTKernel.R07774
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07774

namespace NOTTKernel.R07774
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,79],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07774
