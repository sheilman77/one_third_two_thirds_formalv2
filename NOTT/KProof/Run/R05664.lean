import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05664
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,7,103],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10072082930416,[],[[36848973175450000,7,4,5],[29481537063320000,7,5,6],[1578775670614000000000,5,6,7],[209397634895000,12,3,6],[1578775670614000000,27,8688],[90103663020000000,1,0],[90103663020000000,1,1],[90103663020000000,1,2],[90103663020000000,1,3],[90103663020000000,1,4],[90103663020000000,1,5],[90103663020000000,1,6],[90103663020000000,1,7]]⟩
def wire : List Int := (([8,6,-11456753574021,28,0,0,0,1650858601028,-9472654023684,0,1,1,0,1641848234726,-9472654023684,1,0,9010366302,2,1,1,1641848234726,0,1,0,9010366302,3,2,1,1632837868424,0,2,2,18020732604,1,18020732604,5,2,1,1632837868424,-9472654023684,1,1,18020732604,7,3,1,4851248004721] ++ ([0,2,5,-9655230408891,3,-9655230408891,9,2,1,1423440233529,-9472654023684,1,1,436816002394,11,3,1,1414429867227,0,2,9,27031098906,3,655224003591,13,3,1,1414429867227,-9472654023684,2,9,27031098906,5,655224003591,15,4,1,4632840003524,0,3,13,-12873640545188,11,-12873640545188,7,873632004788,23,4] ++ [1,241459092599,0,1,7,18439155648488,31,5,1,23051091402,0,2,23,1092040005985,15,23048944560610,39,4,1,4846217645924,0,1,7,20121435188,47,5,1,4627809644727,0,2,39,1092040005985,15,25151793985,55,5,1,236428733802,0,2,39,23048944560610,23,25151793985,63,6,1,18020732605])) ++ ([0,3,55,1310448007182,47,27658733472732,31,30182152782,71,4,1,4842237638418,0,1,7,36041465212,79,5,1,4623829637221,0,2,71,1092040005985,15,45051831515,87,5,1,232448726296,0,2,71,23048944560610,23,45051831515,95,6,1,14040725099,0,3,87,1310448007182,79,27658733472732,31,54062197818] ++ ([103,5,1,4837207279621,0,2,71,25151793985,39,45051831515,111,6,1,4618799278424,0,3,103,1310448007182,79,30182152782,47,54062197818,119,6,1,227418367499,0,3,103,27658733472732,87,30182152782,55,54062197818,127,7,1,9010366302,0,4,119,1528856008379,111,32268522384854,95,35212511579,63,63072564121] ++ [231,6,1,4828196913319,0,1,103,54062197812,239,7,1,4609788912122,0,2,231,1528856008379,111,63072564114,247,7,1,218408001197,0,2,231,32268522384854,119,63072564114,255,8,1,0,0,3,247,1747264009576,239,36878311296976,127,72082930416])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255],28,255,-11456753574021,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1650858601028,-9472654023684,10064353984301,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend [⟨1,1641848234726,-9472654023684,10055343617999,[(0, 9010366302)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] [⟨2,1641848234726,0,10055343617999,[(0, 9010366302)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend [⟨3,1632837868424,0,10037322885395,[(2, 18020732604),(1, 18020732604)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1632837868424,-9472654023684,10037322885395,[(1, 18020732604)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4851248004721,0,19692553294286,[(5, -9655230408891),(3, -9655230408891)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1423440233529,-9472654023684,10363692754141,[(1, 436816002394)],[9,11,13,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1414429867227,0,10336661655235,[(9, 27031098906),(3, 655224003591)],[11,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1414429867227,-9472654023684,10336661655235,[(9, 27031098906),(5, 655224003591)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4632840003524,0,23210302200423,[(13, -12873640545188),(11, -12873640545188),(7, 873632004788)],[15,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,241459092599,0,1253397645798,[(7, 18439155648488)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,23051091402,0,161357639813,[(23, 1092040005985),(15, 23048944560610)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,4846217645924,0,24494548062329,[(7, 20121435188)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4627809644727,0,27793888967269,[(39, 1092040005985),(15, 25151793985)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,236428733802,0,1445603501719,[(39, 23048944560610),(23, 25151793985)],[55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,18020732605,0,135155494537,[(55, 1310448007182),(47, 27658733472732),(31, 30182152782)],[63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,4842237638418,0,24466688009787,[(7, 36041465212)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,4623829637221,0,27766028914727,[(71, 1092040005985),(15, 45051831515)],[79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,232448726296,0,1417743449177,[(71, 23048944560610),(23, 45051831515)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,14040725099,0,107295441995,[(87, 1310448007182),(79, 27658733472732),(31, 54062197818)],[95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,4837207279621,0,29259672411527,[(71, 25151793985),(39, 45051831515)],[103,111,119,127,231,239,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,4618799278424,0,32340605315270,[(103, 1310448007182),(79, 30182152782),(47, 54062197818)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,227418367499,0,1600938938795,[(103, 27658733472732),(87, 30182152782),(55, 54062197818)],[119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,9010366302,0,72082930416,[(119, 1528856008379),(111, 32268522384854),(95, 35212511579),(63, 63072564121)],[127,255]⟩] (List.replicate 103 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4828196913319,0,34015786394430,[(103, 54062197812)],[231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,4609788912122,0,36878311296976,[(231, 1528856008379),(111, 63072564114)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,218408001197,0,1747264009576,[(231, 32268522384854),(119, 63072564114)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(247, 1747264009576),(239, 36878311296976),(127, 72082930416)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247]⟩
def initial : Sparse.Cells := [(27, 160, 1218424396270800),(26, 24, 105555711361584),(25, 34, -710022584065576),(24, 6, -125806244539464),(23, 102, 519741889745352),(22, 18, 36615515437872),(21, 28, -595155507371578),(20, 6, -126130617726336),(19, 28, 72534482860547),(18, 6, -1802136786561),(17, 11, -238803652577311),(16, 3, -63146734256382),(15, 28, 71957381772177),(14, 6, -1909596989223),(13, 11, -239010612967623),(12, 3, -63194494346454),(11, 11, 436831805277),(10, 3, -7937391706554),(9, 8, -179293452991004),(8, 2, -40703702625311),(7, 3, -32532893049467),(6, 1, -20483581229009),(5, 3, -63254858652018),(4, 1, -20902376498799),(3, 2, -22859444950230),(2, 1, -11447743207719),(1, 1, -20920397231403),(0, 1, -20929407597705)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨9,6,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,21,[1,2,8]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05664

namespace NOTTKernel.R05664
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05664

namespace NOTTKernel.R05664
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05664

namespace NOTTKernel.R05664
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05664

namespace NOTTKernel.R05664
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05664

namespace NOTTKernel.R05664
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05664

namespace NOTTKernel.R05664
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,7,103],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05664
