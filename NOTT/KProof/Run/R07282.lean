import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10058287194488,[],[[395019958475900000,3,4,5,4],[31604125008070000,7,6,7],[288938791443400000,6,7],[72858993110000000,1,0],[72858993110000000,1,1],[72858993110000000,1,2],[72858993110000000,1,3],[72858993110000000,1,4],[72858993110000000,1,5],[72858993110000000,1,6],[72858993110000000,1,7]]⟩
def wire : List Int := (([8,3,-24227426727253,28,0,0,0,2947675108920,0,0,1,1,1,3994622812727,0,1,0,-1046947703807,2,1,1,2940389209609,0,1,0,7285899311,3,2,1,3987336913416,0,2,2,-2093895407614,1,14571798622,5,2,1,4354705474799,0,1,1,-720165324144,7,3,1,4347419575488] ++ ([0,2,5,21857697933,3,-1080247986216,11,3,1,3980051014105,0,1,3,21857697933,15,4,1,4340133676177,0,2,11,-1440330648288,7,29143597244,21,3,1,29851429347,0,1,5,12974562136356,23,4,1,22565530036,0,2,21,29143597244,7,17299416181808,31,5,1,15279630725,0,2] ++ [23,36429496555,15,21624270227260,47,5,1,8283047361625,0,1,15,-19714568427240,63,6,1,3958193316173,0,2,47,25949124272712,31,-23657482112688,111,6,1,4329828434432,0,1,47,23719313563158,127,7,1,4974388980,0,2,111,30273978318164,63,27672532490351,129,2,1,3989648423747,0,1,1,9948777960])) ++ ([131,3,1,3982362524436,0,2,129,21857697933,3,14923166940,133,3,1,4349731085819,0,2,129,-1080247986216,5,14923166940,135,4,1,4342445186508,0,3,133,29143597244,131,-1440330648288,7,19897555920,139,4,1,3975076625125,0,2,131,29143597244,11,19897555920,143,5,1,4335159287197,0,3] ++ ([139,-1800413310360,135,36429496555,15,24871944900,149,4,1,24877040367,0,2,133,17299416181808,21,19897555920,151,5,1,17591141056,0,3,149,36429496555,135,21624270227260,23,24871944900,159,6,1,10305241745,0,3,151,43715395866,143,25949124272712,31,29846333880,175,6,1,8278072972645,0,2,143,-23657482112688] ++ [47,29846333880,191,7,1,3953218927193,0,3,175,30273978318164,159,-27600395798136,63,34820722860,239,7,1,4324854045452,0,2,175,27672532490351,111,34820722860,255,8,1,0,0,3,239,34598832363616,191,31625751417544,127,39795111840])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,129,131,133,135,139,143,149,151,159,175,191,239,255],28,255,-24227426727253,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2947675108920,0,15327867691707,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,129,131,133,135,139,143,149,151,159,175,191,239,255]⟩] (HAppend.hAppend [⟨1,3994622812727,0,16374815395514,[(0, -1046947703807)],[1,3,5,7,11,15,21,23,31,47,63,111,127,129,131,133,135,139,143,149,151,159,175,191,239,255]⟩] [⟨2,2940389209609,0,18216547774036,[(0, 7285899311)],[2,3,7,11,15,23,31,47,63,111,127,131,135,139,143,151,159,175,191,239,255]⟩])) (HAppend.hAppend [⟨3,3987336913416,0,20310443181650,[(2, -2093895407614),(1, 14571798622)],[3,7,11,15,23,31,47,63,111,127,131,135,139,143,151,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4354705474799,0,17094980719658,[(1, -720165324144)],[5,7,15,21,23,31,47,63,111,127,133,135,143,149,151,159,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4347419575488,0,21390691167866,[(5, 21857697933),(3, -1080247986216)],[7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3980051014105,0,24238785068475,[(3, 21857697933)],[11,15,31,47,63,111,127,139,143,159,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4340133676177,0,25679115716763,[(11, -1440330648288),(7, 29143597244)],[15,31,47,63,111,127,143,159,175,191,239,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,29851429347,0,4120418583302,[(5, 12974562136356)],[21,23,31,63,127,149,151,159,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,22565530036,0,4091274986058,[(21, 29143597244),(7, 17299416181808)],[23,31,63,127,151,159,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,15279630725,0,4054845489503,[(23, 36429496555),(15, 21624270227260)],[31,63,127,159,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,8283047361625,0,53661451874903,[(15, -19714568427240)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3958193316173,0,27712327602191,[(47, 25949124272712),(31, -23657482112688)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,4329828434432,0,30313773430004,[(47, 23719313563158)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,4974388980,0,39795111840,[(111, 30273978318164),(63, 27672532490351)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,3989648423747,0,20324668707421,[(1, 9948777960)],[129,131,133,135,139,143,149,151,159,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨16,3982362524436,0,24253010594246,[(129, 21857697933),(3, 14923166940)],[131,135,139,143,151,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,4349731085819,0,21404916693637,[(129, -1080247986216),(5, 14923166940)],[133,135,143,149,151,159,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,4342445186508,0,25693341242534,[(133, 29143597244),(131, -1440330648288),(7, 19897555920)],[135,143,151,159,175,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,3975076625125,0,28174066581760,[(131, 29143597244),(11, 19897555920)],[139,143,159,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨20,4335159287197,0,29974479892120,[(139, -1800413310360),(135, 36429496555),(15, 24871944900)],[143,159,175,191,239,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,24877040367,0,4105500511829,[(133, 17299416181808),(21, 19897555920)],[149,151,159,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,17591141056,0,4069071015274,[(149, 36429496555),(135, 21624270227260),(23, 24871944900)],[151,159,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,10305241745,0,4025355619408,[(151, 43715395866),(143, 25949124272712),(31, 29846333880)],[159,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,8278072972645,0,61899729735708,[(143, -23657482112688),(47, 29846333880)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,3953218927193,0,31625751417544,[(175, 30273978318164),(159, -27600395798136),(63, 34820722860)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨26,4324854045452,0,34598832363616,[(175, 27672532490351),(111, 34820722860)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 34598832363616),(191, 31625751417544),(127, 39795111840)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,111,127,129,131,133,135,139,143,149,151,159,175,191,239]⟩
def initial : Sparse.Cells := [(27, 126, 710313222212955),(26, 28, -619479933157099),(25, 79, -2180605486395258),(24, 23, -1142115638854393),(23, 42, -193724380669438),(22, 15, -111343081910598),(21, 3, -30725537926892),(20, 18, -483826979484540),(19, 5, -128189458057837),(18, 8, -213020879697174),(17, 2, -52324290227580),(16, 3, -76786560489281),(15, 1, -25264425653100),(14, 19, 42440866473128),(13, 5, -114006645195079),(12, 14, -382337834787527),(11, 5, -232603213010869),(10, 9, -66562904126026),(9, 4, -40799602373877),(8, 1, -13019977618848),(7, 5, -134030370874669),(6, 2, -51530123472128),(5, 3, -79707016897697),(4, 1, -25994539755204),(3, 2, -51573838867994),(2, 1, -24220140827942),(1, 1, -25274374431060),(0, 1, -24227426727253)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,117,[]⟩]
def batchB001 : List Choice := [⟨2,26,[]⟩,⟨3,25,[]⟩]
def batchB003 : List Choice := [⟨5,89,[]⟩]
def batchB004 : List Choice := [⟨7,22,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩]
def batchB007 : List Choice := [⟨21,84,[]⟩]
def batchB008 : List Choice := [⟨23,20,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨129,16,[]⟩,⟨131,5,[]⟩,⟨133,14,[]⟩,⟨135,4,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨149,13,[]⟩,⟨151,4,[]⟩,⟨159,1,[]⟩]
def batchB023 : List Choice := [⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB007) (HAppend.hAppend batchB008 batchB023)))⟩
end NOTTKernel.R07282

namespace NOTTKernel.R07282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07282

namespace NOTTKernel.R07282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07282

namespace NOTTKernel.R07282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07282

namespace NOTTKernel.R07282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 26, 129632276401983910932840087075763192763697678551068172237187822748851611562151162686518010549116099583613935855877064550310943310647440812717213219085596560882649757211318078848513959898039380777992079031870379152222711723079655059999415886572713858264054415656485597085260510149023710277526862723790196719073444082115502971093919998904580674735203185588464080663711379347852073642374233248945039238434804546941799460333716201080000220554690362204271394356713024849488886427848859136402396053301725587726522978181653965450852086503636062213159896575492939484568199705351633789613104560367941175379579140868476308011350038093794760020844472909554083837477892745120667656796960480203211910446371333656058353337574113008168027443395647141975846382578164369117936597442788153365648284536807000903192644004825093610945376940198942193313310062420526418000941254423904835009108892010240761403965619701447576759331081613325728960778296431865881381593115)] 15 3449892566458546929661910259124748270289387788289)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(18014398509481984, 4, 5715752776286206418027896477278197590890991463260189295882608716329175599996441848790224201143033412292896248374563352701765673760632500251)] 1 159),(Sparse.frame 126 [(36028797018963968, 8, 46876247104669842043325891957543080854658407246125816038772333067123744639168091125797211881352398559460299399752573173590404295411038817660346320054464924233340267228002348423985101128973202761706333402904871824773466984238925163297503962374447160970989179230361308383158952322254626843)] 1 159),(Sparse.frame 127 [(36028797018963968, 26, 129632276401983910932840087075763192763697678551068172237187822748851611562151162686518010549116099583613935855877064550310943310647440812717213219085596560882649757211318078848513959898039380777992079031870379152222711723079655059999415886572713858264054415656485597085260510149023710277526862723790196719073444082115502971093919998904580674735203185588464080663711379347852073642374233248945039238434804546941799460333716201080000220554690362204271394356713024849488886427848859136402396053301725587726522978181653965450852086503636062213159896575492939484568199705351633789613104560367941175379579140868476308011350038093794760020844472909554083837477892745120667656796960480203211910446371333656058353337574113008168027443395647141975846382578164369117936597442788153365648284536807000903192644004825093610945376940198942193313310062420526418000941254423904835009108892010240761403965619701447576759331081613325728960778296431865881381593115)] 7 11147204087364521822239)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 117 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 21 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07282

namespace NOTTKernel.R07282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07282

namespace NOTTKernel.R07282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07282

namespace NOTTKernel.R07282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07282

namespace NOTTKernel.R07282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07282

namespace NOTTKernel.R07282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07282

namespace NOTTKernel.R07282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07282

namespace NOTTKernel.R07282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB023 : batchB023.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07282

namespace NOTTKernel.R07282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB003)) (Sparse.both (Sparse.both passB004 passB007) (Sparse.both passB008 passB023)))
end NOTTKernel.R07282

namespace NOTTKernel.R07282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07282
