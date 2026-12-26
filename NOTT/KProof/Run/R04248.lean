import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,7,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023624952072,[],[[180283904704700000,4,3,4],[40498775180690000,7,4,5],[1003590358250000000,1,6],[23220508557210000000,1,7],[1730779781356000000000,5,5,7],[29531190090000000,1,0],[29531190090000000,1,1],[29531190090000000,1,2],[29531190090000000,1,3],[29531190090000000,1,4],[29531190090000000,1,5]]⟩
def wire : List Int := (([8,2,-20609169708831,28,0,0,0,2440128605597,0,0,1,1,0,2568422169214,0,1,0,-128293563617,2,1,1,2437175486588,0,1,0,2953119009,3,2,1,5302845888678,0,2,2,-5731340804180,1,-5468847438928,5,2,1,2565469050205,0,1,1,5906238018,7,3,1,5431139452295] ++ ([0,2,5,-8597011206270,3,-384880690851,9,2,1,631383320533,0,1,1,3874077697362,11,3,1,3365807039997,0,2,9,-8203271158392,3,5811116546043,13,3,1,628430201524,0,2,9,8859357027,5,5811116546043,15,4,1,3494100603614,0,3,13,-11462681608360,11,-513174254468,7,7748155394724,23,4] ++ [1,2043304122523,0,1,7,13551341319088,31,5,1,106265273842,0,2,23,9685194243405,15,16939176648860,35,3,1,5888210725026,0,1,3,-1756094509044,39,4,1,6016504288643,0,2,35,-513174254468,7,-2341459345392,43,4,1,3951171876345,0,2,35,7748155394724,11,-2341459345392,47,5,1,4079465439962])) ++ ([0,3,43,-641467818085,39,9685194243405,15,-2926824181740,55,5,1,2628668958871,0,2,39,16939176648860,23,-2926824181740,63,6,1,691630110190,0,3,55,11622233092086,47,20327011978632,31,-3512189018088,71,4,1,5330780416470,0,1,7,401436143300,79,5,1,3393741567789,0,2,71,9685194243405,15,501795179125] ++ ([87,5,1,1942945086698,0,2,71,16939176648860,23,501795179125,95,6,1,5906238017,0,3,87,11622233092086,79,20327011978632,31,602154214950,103,5,1,5916145252818,0,2,71,-2926824181740,39,501795179125,111,6,1,3979106404137,0,3,103,11622233092086,79,-3512189018088,47,602154214950,119,6,1,2528309923046] ++ [0,3,103,20327011978632,87,-3512189018088,55,602154214950,127,7,1,591271074365,0,4,119,13559271940767,111,23714847308404,95,-4097553854436,63,702513250775,191,7,1,100359035825,0,1,63,4138897520555,255,8,1,0,0,2,191,802872286600,127,4730168594920])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,191,255],28,255,-20609169708831,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2440128605597,0,10465907486706,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩] (HAppend.hAppend [⟨1,2568422169214,0,10594201050323,[(0, -128293563617)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩] [⟨2,2437175486588,0,17740547091689,[(0, 2953119009)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩])) (HAppend.hAppend [⟨3,5302845888678,0,23471887895869,[(2, -5731340804180),(1, -5468847438928)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2565469050205,0,12522380541977,[(1, 5906238018)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5431139452295,0,24471304517927,[(5, -8597011206270),(3, -384880690851)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,631383320533,0,6720123352961,[(1, 3874077697362)],[9,11,13,15,31,43,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3365807039997,0,17660771349826,[(9, -8203271158392),(3, 5811116546043)],[11,15,31,43,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,628430201524,0,6711263995934,[(9, 8859357027),(5, 5811116546043)],[13,15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3494100603614,0,18173945604294,[(13, -11462681608360),(11, -513174254468),(7, 7748155394724)],[15,31,47,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2043304122523,0,10919963198839,[(7, 13551341319088)],[23,31,55,63,87,95,119,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,106265273842,0,1234768955434,[(23, 9685194243405),(15, 16939176648860)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,5888210725026,0,32375469362426,[(3, -1756094509044)],[35,39,43,47,55,63,103,111,119,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,6016504288643,0,33503179548101,[(35, -513174254468),(7, -2341459345392)],[39,47,55,63,103,111,119,127,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,3951171876345,0,24627313967702,[(35, 7748155394724),(11, -2341459345392)],[43,47,63,111,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,4079465439962,0,25268781785787,[(43, -641467818085),(39, 9685194243405),(15, -2926824181740)],[47,63,111,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,2628668958871,0,16564002899241,[(39, 16939176648860),(23, -2926824181740)],[55,63,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,691630110190,0,4941769807155,[(55, 11622233092086),(47, 20327011978632),(31, -3512189018088)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,5330780416470,0,29194024481430,[(7, 401436143300)],[71,79,87,95,103,111,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,3393741567789,0,20959626719116,[(71, 9685194243405),(15, 501795179125)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,1942945086698,0,12254847832570,[(71, 16939176648860),(23, 501795179125)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,5906238017,0,632614740484,[(87, 11622233092086),(79, 20327011978632),(31, 602154214950)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,5916145252818,0,38616452514319,[(71, -2926824181740),(39, 501795179125)],[103,111,119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,3979106404137,0,28445015903324,[(103, 11622233092086),(79, -3512189018088),(47, 602154214950)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,2528309923046,0,18289440535687,[(103, 20327011978632),(87, -3512189018088),(55, 602154214950)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,591271074365,0,4730168594920,[(119, 13559271940767),(111, 23714847308404),(95, -4097553854436),(63, 702513250775)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,100359035825,0,802872286600,[(63, 4138897520555)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(191, 802872286600),(127, 4730168594920)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,191]⟩
def initial : Sparse.Cells := [(27, 161, 361217418517129),(26, 37, -18640823698122),(25, 124, -236388938159029),(24, 22, -272023063955940),(23, 37, -819412861866216),(22, 8, -234458367343833),(21, 28, -60187795840505),(20, 6, -71103147584441),(19, 11, -229993821111613),(18, 3, -81437889297880),(17, 37, -171780031958657),(16, 8, -112821744467794),(15, 18, -420143234817590),(14, 5, -113572416116964),(13, 5, -146748981396358),(12, 2, -56056057123466),(11, 11, -59045053826369),(10, 3, -41988173770516),(9, 8, -181625875976948),(8, 2, -31774966706446),(7, 3, -65988291746770),(6, 1, -16863385575086),(5, 3, -82642197727780),(4, 1, -20731557034430),(3, 2, -52543868105378),(2, 1, -20606216589822),(1, 1, -20737463272448),(0, 1, -20609169708831)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,10,[]⟩,⟨7,6,[]⟩,⟨9,22,[]⟩,⟨11,7,[]⟩,⟨13,13,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,11,[]⟩,⟨31,7,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,2,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R04248

namespace NOTTKernel.R04248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04248

namespace NOTTKernel.R04248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04248

namespace NOTTKernel.R04248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04248

namespace NOTTKernel.R04248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04248

namespace NOTTKernel.R04248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04248

namespace NOTTKernel.R04248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R04248

namespace NOTTKernel.R04248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,7,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04248
