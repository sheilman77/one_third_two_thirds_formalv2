import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,7,87],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10071895967080,[],[[50000000000000000,7,5,6],[37221308035690000000,1,7],[1286856192316000000000,5,6,7],[89869958850000000,1,0],[89869958850000000,1,1],[89869958850000000,1,2],[89869958850000000,1,3],[89869958850000000,1,4],[89869958850000000,1,5],[89869958850000000,1,6]]⟩
def wire : List Int := (([8,7,-33510586417083,22,0,0,0,3785039774764,0,0,1,1,0,3776052778879,0,1,0,8986995885,2,1,0,3776052778879,0,1,0,8986995885,3,2,1,3767065782994,0,2,2,17973991770,1,17973991770,5,2,1,3767065782994,0,1,1,17973991770,7,3,1,6287684979425] ++ [0,2,5,-7561857589293,3,-7561857589293,11,3,1,3758078787109,0,1,3,26960987655,15,4,1,6278697983540,0,2,11,-10082476785724,7,35947983540,21,3,1,3758078787109,0,1,5,26960987655,23,4,1,6278697983540,0,2,21,-10082476785724,7,35947983540,31,5,1,6269710987655,0,2]) ++ ([23,44934979425,15,44934979425,47,5,1,26960987655,0,1,15,31258684979425,63,6,1,17973991770,0,2,47,53921975310,31,37510421975310,71,4,1,8704985598908,0,1,7,-9669202477932,79,5,1,8695998603023,0,2,71,44934979425,15,-12086503097415,87,5,1,8695998603023,0,2,71,44934979425] ++ ([23,-12086503097415,95,6,1,8687011607138,0,3,87,53921975310,79,53921975310,31,-14503803716898,111,6,1,2444261607138,0,2,79,37510421975310,47,-14503803716898,127,7,1,2435274611253,0,3,111,62908971195,95,43762158971195,63,-16921104336381,215,6,1,6260723991770,0,1,87,14611647667518,223,7,1,6251736995885] ++ [0,2,215,62908971195,95,17046922278771,255,8,1,0,0,2,223,50013895967080,127,19482196890024])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,215,223,255],22,255,-33510586417083,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3785039774764,0,23845144697964,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] [⟨1,3776052778879,0,23836157702079,[(0, 8986995885)],[1,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩]) (HAppend.hAppend [⟨2,3776052778879,0,23836157702079,[(0, 8986995885)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (HAppend.hAppend [⟨3,3767065782994,0,23818183710309,[(2, 17973991770),(1, 17973991770)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3767065782994,0,26347789902625,[(1, 17973991770)],[5,7,15,21,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6287684979425,0,33909647491918,[(5, -7561857589293),(3, -7561857589293)],[7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3758078787109,0,23791222722654,[(3, 26960987655)],[11,15,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6278697983540,0,33873699508378,[(11, -10082476785724),(7, 35947983540)],[15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,3758078787109,0,30033972722654,[(5, 26960987655)],[21,23,31,63,87,95,127,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6278697983540,0,40116449508378,[(21, -10082476785724),(7, 35947983540)],[23,31,63,87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,6269710987655,0,40071514528953,[(23, 44934979425),(15, 44934979425)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,26960987655,0,2615014528953,[(15, 31258684979425)],[47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,17973991770,0,2561092553643,[(47, 53921975310),(31, 37510421975310)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,8704985598908,0,57100462815954,[(7, -9669202477932)],[71,79,87,95,111,127,215,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,8695998603023,0,57055527836529,[(71, 44934979425),(15, -12086503097415)],[79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,8695998603023,0,63298277836529,[(71, 44934979425),(23, -12086503097415)],[87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,8687011607138,0,63244355861219,[(87, 53921975310),(79, 53921975310),(31, -14503803716898)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,2444261607138,0,19545105861219,[(79, 37510421975310),(47, -14503803716898)],[111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,2435274611253,0,19482196890024,[(111, 62908971195),(95, 43762158971195),(63, -16921104336381)],[127,255]⟩] (List.replicate 87 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6260723991770,0,50076804938275,[(87, 14611647667518)],[215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,6251736995885,0,50013895967080,[(215, 62908971195),(95, 17046922278771)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 50013895967080),(127, 19482196890024)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,215,223]⟩
def initial : Sparse.Cells := [(21, 82, 571209398800426),(20, 31, -1150542266887753),(19, 7, -264641476601758),(18, 51, -822271150682525),(17, 13, -248797760044718),(16, 24, -1295467287774864),(15, 7, -366923010274384),(14, 8, -422548654599296),(13, 3, -152144056489959),(12, 14, -92220274087824),(11, 5, -53813462663412),(10, 9, -376270219078752),(9, 4, -166567746333040),(8, 1, -33456664441773),(7, 5, -210106887560537),(6, 2, -66913328883546),(5, 3, -123136449056163),(4, 1, -33483625429428),(3, 2, -66967250858856),(2, 1, -33501599421198),(1, 1, -33501599421198),(0, 1, -33510586417083)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,10,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨11,7,[]⟩,⟨15,6,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09147

namespace NOTTKernel.R09147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09147

namespace NOTTKernel.R09147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09147

namespace NOTTKernel.R09147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09147

namespace NOTTKernel.R09147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09147

namespace NOTTKernel.R09147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09147

namespace NOTTKernel.R09147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,7,87],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09147
