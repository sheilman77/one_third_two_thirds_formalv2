import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,3,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006695270582,[],[[734754059353600000,0,3,4],[15436172331700000,0,5,6],[8431482519720000,7,4,5],[7673143706260000,7,5,6],[44381753027450000000,25,6,20,157],[9564672260000000,1,0],[9564672260000000,1,1],[9564672260000000,1,2],[9564672260000000,1,3],[9564672260000000,1,4],[9564672260000000,1,5],[9564672260000000,1,6]]⟩
def wire : List Int := (([7,1,-8970681066052,30,0,0,0,894330331129,0,0,1,1,1,893373863903,0,1,0,956467226,2,1,1,1084089850723,0,1,0,-189759519594,3,2,1,1292697881525,0,2,2,-417216061604,1,-798648035244,5,2,1,892417396677,0,1,1,1912934452,7,3,1,1291741414299] ++ ([0,2,5,-1197972052866,3,2869401678,13,3,1,891460929451,0,1,5,2869401678,15,4,1,1290784947073,0,2,13,-1597296070488,7,3825868904,19,3,1,239028664300,0,1,3,10508548245211,23,4,1,238072197074,0,2,19,3825868904,7,11562217462436,31,5,1,237115729848,0,2] ++ [23,4782336130,15,5268346086125,35,3,1,1176859308826,0,1,3,347515718097,39,4,1,1175902841600,0,2,35,3825868904,7,463354290796,47,5,1,1174946374374,0,2,39,4782336130,15,579192863495,51,4,1,123190091601,0,2,35,11562217462436,19,463354290796,55,5,1,122233624375,0,3])) ++ (([51,4782336130,39,12615886679661,23,579192863495,63,6,1,121277157149,0,3,55,5738803356,47,6322015303350,31,695031436194,66,2,1,962812693574,0,1,2,396916037615,67,3,1,1171420724376,0,2,66,-625824092406,3,518193194764,71,4,1,1170464257150,0,2,67,3825868904,7,639470351913,79,5] ++ [1,1169507789924,0,2,71,4782336130,15,760747509062,83,4,1,117751507151,0,2,67,11562217462436,19,639470351913,87,5,1,116795039925,0,3,83,4782336130,71,12615886679661,23,760747509062,95,6,1,115838572699,0,3,87,5738803356,79,6322015303350,31,882024666211,99,4,1,1055582151677,0,2]) ++ ([67,463354290796,35,485108628596,103,5,1,1054625684451,0,3,99,4782336130,71,579192863495,39,606385785745,111,6,1,1053669217225,0,3,103,5738803356,79,695031436194,47,727662942894,115,5,1,1912934452,0,3,99,12615886679661,83,579192863495,51,606385785745,119,6,1,956467226,0,4,115,5738803356] ++ [103,13669555896886,87,695031436194,55,727662942894,127,7,1,0,0,4,119,6695270582,111,7375684520575,95,810870008893,63,848940100043])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,66,67,71,79,83,87,95,99,103,111,115,119,127],30,127,-8970681066052,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,894330331129,0,5220760355230,[],[0,1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,66,67,71,79,83,87,95,99,103,111,115,119,127]⟩] (HAppend.hAppend [⟨1,893373863903,0,5219803888004,[(0, 956467226)],[1,3,5,7,13,15,19,23,31,35,39,47,51,55,63,67,71,79,83,87,95,99,103,111,115,119,127]⟩] [⟨2,1084089850723,0,6401796831340,[(0, -189759519594)],[2,3,7,15,19,23,31,35,39,47,51,55,63,66,67,71,79,83,87,95,99,103,111,115,119,127]⟩])) (HAppend.hAppend [⟨3,1292697881525,0,6819012892944,[(2, -417216061604),(1, -798648035244)],[3,7,15,19,23,31,35,39,47,51,55,63,67,71,79,83,87,95,99,103,111,115,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,892417396677,0,5217890953552,[(1, 1912934452)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1291741414299,0,6816143491266,[(5, -1197972052866),(3, 2869401678)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,891460929451,0,5215021551874,[(5, 2869401678)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1290784947073,0,6812317622362,[(13, -1597296070488),(7, 3825868904)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,239028664300,0,1082174150479,[(3, 10508548245211)],[19,23,31,51,55,63,83,87,95,115,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,238072197074,0,1313551076971,[(19, 3825868904),(7, 11562217462436)],[23,31,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,237115729848,0,1543971536237,[(23, 4782336130),(15, 5268346086125)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,1176859308826,0,7179563608427,[(3, 347515718097)],[35,39,47,51,55,63,99,103,111,115,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,1175902841600,0,7175737739523,[(35, 3825868904),(7, 463354290796)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1174946374374,0,7170955403393,[(39, 4782336130),(15, 579192863495)],[47,63,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,123190091601,0,618819859683,[(35, 11562217462436),(19, 463354290796)],[51,55,63,115,119,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,122233624375,0,734358213476,[(51, 4782336130),(39, 12615886679661),(23, 579192863495)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,121277157149,0,848940100043,[(55, 5738803356),(47, 6322015303350),(31, 695031436194)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨17,962812693574,0,6515669424871,[(2, 396916037615)],[66,67,71,79,83,87,95,99,103,111,115,119,127]⟩]) (HAppend.hAppend [⟨18,1171420724376,0,7141493517277,[(66, -625824092406),(3, 518193194764)],[67,71,79,83,87,95,99,103,111,115,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1170464257150,0,7137667648373,[(67, 3825868904),(7, 639470351913)],[71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,1169507789924,0,7132885312243,[(71, 4782336130),(15, 760747509062)],[79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,117751507151,0,591626937433,[(67, 11562217462436),(19, 639470351913)],[83,87,95,115,119,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,116795039925,0,701726706776,[(83, 4782336130),(71, 12615886679661),(23, 760747509062)],[87,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,115838572699,0,810870008893,[(87, 5738803356),(79, 6322015303350),(31, 882024666211)],[95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1055582151677,0,7386205660061,[(67, 463354290796),(35, 485108628596)],[99,103,111,115,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨25,1054625684451,0,7381423323931,[(99, 4782336130),(71, 579192863495),(39, 606385785745)],[103,111,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,1053669217225,0,7375684520575,[(103, 5738803356),(79, 695031436194),(47, 727662942894)],[111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,1912934452,0,12434073938,[(99, 12615886679661),(83, 579192863495),(51, 606385785745)],[115,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,956467226,0,6695270582,[(115, 5738803356),(103, 13669555896886),(87, 695031436194),(55, 727662942894)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,0,0,0,[(119, 6695270582),(111, 7375684520575),(95, 810870008893),(63, 848940100043)],[127]⟩]))))))).toArray,[1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,66,67,71,79,83,87,95,99,103,111,115,119]⟩
def initial : Sparse.Cells := [(29, 162, 235455630330979),(28, 60, 216238326859251),(27, 14, 41420113249432),(26, 35, -302637981401674),(25, 16, -139493245952546),(24, 5, -43989709247775),(23, 35, 7934384337918),(22, 16, 41044758145965),(21, 5, 9937668768007),(20, 10, -92260327933630),(19, 6, -55275177064982),(18, 3, -27698991532229),(17, 1, -8763524548031),(16, 32, -176307432192),(15, 14, 33165679639620),(14, 4, 7071212870440),(13, 9, -84475509217180),(12, 5, -46759357430134),(11, 2, -18650997845126),(10, 9, -12100241757512),(9, 5, 6859297139014),(8, 2, 1671067209102),(7, 4, -40056834921676),(6, 1, -8964942262696),(5, 3, -29506074195204),(4, 1, -8967811664374),(3, 2, -19346029281320),(2, 1, -9160440585646),(1, 1, -8969724598826),(0, 1, -8970681066052)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,28,[]⟩,⟨2,14,[]⟩,⟨3,12,[]⟩,⟨5,17,[]⟩,⟨7,8,[]⟩]
def batchB005 : List Choice := [⟨13,13,[]⟩,⟨15,5,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,6,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨66,7,[]⟩,⟨67,6,[]⟩,⟨71,4,[]⟩,⟨79,2,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨99,3,[]⟩,⟨103,2,[]⟩,⟨111,1,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R07429

namespace NOTTKernel.R07429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07429

namespace NOTTKernel.R07429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07429

namespace NOTTKernel.R07429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07429

namespace NOTTKernel.R07429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07429

namespace NOTTKernel.R07429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07429

namespace NOTTKernel.R07429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R07429

namespace NOTTKernel.R07429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,3,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07429
