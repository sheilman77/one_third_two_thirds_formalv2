import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,7,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038026722992,[],[[37098801050580000,7,5,6],[25047533403740000000,1,7],[2500000000000000000000,5,6,7],[1290119894942000,28,4,6,5],[47533403740000000,1,0],[47533403740000000,1,1],[47533403740000000,1,2],[47533403740000000,1,3],[47533403740000000,1,4],[47533403740000000,1,5],[47533403740000000,1,6]]⟩
def wire : List Int := (([8,7,-20626392441134,21,0,0,0,2538026722991,0,0,1,1,0,2533273382617,0,1,0,4753340374,2,1,0,2533273382617,0,1,0,4753340374,3,2,1,2528520042243,0,2,2,9506680748,1,9506680748,5,2,1,2528520042243,0,1,1,9506680748,7,3,1,5945857401982] ++ [0,2,5,-10252012079217,3,-10252012079217,11,3,1,2523766701869,0,1,3,14260021122,15,4,1,5941104061608,0,2,11,-13669349438956,7,19013361496,21,3,1,1233646806927,0,1,5,3884619705948,23,4,1,4650984166666,0,2,21,-13669349438956,7,5179492941264,31,5,1,4646230826292,0,2]) ++ ([23,23766701870,15,6474366176580,47,5,1,1304379916064,0,1,15,23183620727720,63,6,1,9506680748,0,2,47,7769239411896,31,27820344873264,71,4,1,5941104061608,0,1,7,19013361496,79,5,1,5936350721234,0,2,71,23766701870,15,23766701870,87,5,1,4646230826292,0,2,71,6474366176580] ++ ([23,23766701870,95,6,1,4641477485918,0,3,87,28520042244,79,7769239411896,31,28520042244,111,6,1,1299626575690,0,2,79,27820344873264,47,28520042244,127,7,1,4753340374,0,3,111,9064112647212,95,32457069018808,63,33273382618,239,7,1,1294873235316,0,1,111,33273382618,255,8,1,0] ++ [0,2,239,10358985882528,127,38026722992])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,239,255],21,255,-20626392441134,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2538026722991,0,17383330848514,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,239,255]⟩] [⟨1,2533273382617,0,17378577508140,[(0, 4753340374)],[1,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,2533273382617,0,17378577508140,[(0, 4753340374)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩] [⟨3,2528520042243,0,17369070827392,[(2, 9506680748),(1, 9506680748)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2528520042243,0,18130681947736,[(1, 9506680748)],[5,7,15,21,23,31,47,63,71,79,87,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5945857401982,0,31043173606722,[(5, -10252012079217),(3, -10252012079217)],[7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2523766701869,0,17354810806270,[(3, 14260021122)],[11,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5941104061608,0,31024160245226,[(11, -13669349438956),(7, 19013361496)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1233646806927,0,14246062241788,[(5, 3884619705948)],[21,23,31,63,87,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4650984166666,0,27915411680744,[(21, -13669349438956),(7, 5179492941264)],[23,31,63,87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4646230826292,0,27891644978874,[(23, 23766701870),(15, 6474366176580)],[31,63,95,127,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,1304379916064,0,7840539517506,[(15, 23183620727720)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,9506680748,0,71300105610,[(47, 7769239411896),(31, 27820344873264)],[63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,5941104061608,0,36946250945338,[(7, 19013361496)],[71,79,87,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,5936350721234,0,36922484243468,[(71, 23766701870),(15, 23766701870)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,4646230826292,0,32523615784044,[(71, 6474366176580),(23, 23766701870)],[87,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4641477485918,0,32495095741800,[(87, 28520042244),(79, 7769239411896),(31, 28520042244)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,1299626575690,0,9102139370204,[(79, 27820344873264),(47, 28520042244)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4753340374,0,38026722992,[(111, 9064112647212),(95, 32457069018808),(63, 33273382618)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨19,1294873235316,0,10358985882528,[(111, 33273382618)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(239, 10358985882528),(127, 38026722992)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,239]⟩
def initial : Sparse.Cells := [(20, 64, 283281888459873),(19, 13, -75428917166055),(18, 51, 222104626280472),(17, 13, -75861471140089),(16, 24, -607326662044378),(15, 7, -180468044902894),(14, 8, -253415096887130),(13, 3, -92535393413199),(12, 14, 8023811243139),(11, 5, -45151733450291),(10, 9, -236053756225426),(9, 4, -107450816826915),(8, 1, -16727512714064),(7, 5, -161069837088891),(6, 2, -41195744797780),(5, 3, -92592433497687),(4, 1, -20612132420012),(3, 2, -41224264840024),(2, 1, -20621639100760),(1, 1, -20621639100760),(0, 1, -20626392441134)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09149

namespace NOTTKernel.R09149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09149

namespace NOTTKernel.R09149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09149

namespace NOTTKernel.R09149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09149

namespace NOTTKernel.R09149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09149

namespace NOTTKernel.R09149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09149

namespace NOTTKernel.R09149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,7,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09149
