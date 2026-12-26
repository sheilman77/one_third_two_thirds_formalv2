import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,21,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057468975786,[],[[48607894147500000,7,5,6],[2848066122540000000,1,7],[27041478475700000000,1,8],[2163027008934000000000,5,6,8],[63854417540000000,1,0],[63854417540000000,1,1],[63854417540000000,1,2],[63854417540000000,1,3],[63854417540000000,1,4],[63854417540000000,1,5],[63854417540000000,1,6]]⟩
def wire : List Int := (([9,7,-29300971382667,32,0,0,0,3033652552101,0,0,1,1,0,3027267110347,0,1,0,6385441754,2,1,0,3027267110347,0,1,0,6385441754,3,2,1,3020881668593,0,2,2,12770883508,1,12770883508,5,2,1,6392057886564,0,1,1,-6729581552434,7,3,1,6385672444810] ++ ([0,2,5,19156325262,3,-10094372328651,11,3,1,3014496226839,0,1,3,19156325262,15,4,1,6379287003056,0,2,11,-13459163104868,7,25541767016,21,3,1,6385672444810,0,1,5,19156325262,23,4,1,6379287003056,0,2,21,25541767016,7,25541767016,31,5,1,6372901561302,0,2] ++ [23,31927208770,15,31927208770,47,5,1,303962937516,0,1,15,30376620327700,63,6,1,297577495762,0,2,47,38312650524,31,36451944393240,69,3,1,6920407841692,0,1,5,-1585049865384,71,4,1,6914022399938,0,2,69,25541767016,7,-2113399820512,79,5,1,6907636958184,0,2,71,31927208770])) ++ (([15,-2641749775640,85,4,1,6914022399938,0,2,69,25541767016,21,-2113399820512,87,5,1,6907636958184,0,3,85,31927208770,71,31927208770,23,-2641749775640,95,6,1,6901251516430,0,3,87,38312650524,79,38312650524,31,-3170099730768,111,6,1,832312892644,0,2,79,36451944393240,47,-3170099730768,127,7] ++ [1,825927450890,0,3,111,44698092278,95,42527268458780,63,-3698449685896,149,4,1,6100865832556,0,1,21,1139226449016,151,5,1,6094480390802,0,2,149,31927208770,23,1424033061270,159,6,1,6088094949048,0,2,151,38312650524,31,1708839673524,191,7,1,12770883508,0,2,159,42527268458780,63,1993646285778]) ++ ([213,5,1,6629215787684,0,2,149,-2641749775640,85,1424033061270,215,6,1,6622830345930,0,3,213,38312650524,151,-3170099730768,87,1708839673524,223,7,1,6616444904176,0,3,215,44698092278,159,-3698449685896,95,1993646285778,255,8,1,541120838636,0,3,223,48602592524320,191,-4226799641024,127,2278452898032,367,7] ++ [1,291192054008,0,1,111,3787845870452,383,8,1,284806612254,0,2,367,51083534032,127,4328966709088,511,9,1,0,0,2,383,2563259510286,255,4870087547724])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,367,383,511],32,511,-29300971382667,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3033652552101,0,19631016716358,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,367,383,511]⟩] (HAppend.hAppend [⟨1,3027267110347,0,19624631274604,[(0, 6385441754)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,367,383,511]⟩] [⟨2,3027267110347,0,19624631274604,[(0, 6385441754)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3020881668593,0,19611860391096,[(2, 12770883508),(1, 12770883508)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,367,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6392057886564,0,33096565262980,[(1, -6729581552434)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,367,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6385672444810,0,33077408937718,[(5, 19156325262),(3, -10094372328651)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,367,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,3014496226839,0,19592704065834,[(3, 19156325262)],[11,15,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6379287003056,0,33051867170702,[(11, -13459163104868),(7, 25541767016)],[15,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,6385672444810,0,39146347561504,[(5, 19156325262)],[21,23,31,63,85,87,95,127,149,151,159,191,213,215,223,255,383,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6379287003056,0,39120805794488,[(21, 25541767016),(7, 25541767016)],[23,31,63,87,95,127,151,159,191,215,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6372901561302,0,39088878585718,[(23, 31927208770),(15, 31927208770)],[31,63,95,127,159,191,223,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,303962937516,0,2675246843002,[(15, 30376620327700)],[47,63,111,127,191,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,297577495762,0,2636934192478,[(47, 38312650524),(31, 36451944393240)],[63,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,6920407841692,0,42911602283796,[(5, -1585049865384)],[69,71,79,85,87,95,111,127,213,215,223,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,6914022399938,0,42886060516780,[(69, 25541767016),(7, -2113399820512)],[71,79,87,95,111,127,215,223,255,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6907636958184,0,42854133308010,[(71, 31927208770),(15, -2641749775640)],[79,95,111,127,223,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,6914022399938,0,49489734537448,[(69, 25541767016),(21, -2113399820512)],[85,87,95,127,213,215,223,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,6907636958184,0,49457807328678,[(85, 31927208770),(71, 31927208770),(23, -2641749775640)],[87,95,127,215,223,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,6901251516430,0,49419494678154,[(87, 38312650524),(79, 38312650524),(31, -3170099730768)],[95,127,223,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,832312892644,0,6402188914770,[(79, 36451944393240),(47, -3170099730768)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,825927450890,0,6892226219374,[(111, 44698092278),(95, 42527268458780),(63, -3698449685896)],[127,255,383,511]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨21,6100865832556,0,43240796224774,[(21, 1139226449016)],[149,151,159,191,213,215,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,6094480390802,0,43208869016004,[(149, 31927208770),(23, 1424033061270)],[151,159,191,215,223,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,6088094949048,0,43170556365480,[(151, 38312650524),(31, 1708839673524)],[159,191,223,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,12770883508,0,643287906700,[(159, 42527268458780),(63, 1993646285778)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨25,6629215787684,0,53555690814846,[(149, -2641749775640),(85, 1424033061270)],[213,215,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨26,6622830345930,0,53517378164322,[(213, 38312650524),(151, -3170099730768),(87, 1708839673524)],[215,223,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,6616444904176,0,53472680072044,[(215, 44698092278),(159, -3698449685896),(95, 1993646285778)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,541120838636,0,4870087547724,[(223, 48602592524320),(191, -4226799641024),(127, 2278452898032)],[255,511]⟩]) (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨29,291192054008,0,2614343044318,[(111, 3787845870452)],[367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,284806612254,0,2563259510286,[(367, 51083534032),(127, 4328966709088)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨31,0,0,0,[(383, 2563259510286),(255, 4870087547724)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,367,383]⟩
def initial : Sparse.Cells := [(31, 214, 1323986162694212),(30, 70, 3870632766290),(29, 14, -54881164952762),(28, 144, 439394757335646),(27, 60, -2339707411599252),(26, 18, -684225687688864),(25, 3, -110361554952481),(24, 28, 38089152600902),(23, 14, -514724124465560),(22, 5, -179797955305437),(21, 1, -34865784719069),(20, 56, -184385507466324),(19, 14, -107911007139090),(18, 28, -1145605965505072),(17, 10, -395419013463918),(16, 2, -75702086580312),(15, 9, -371886705349739),(14, 4, -158681260993448),(13, 1, -37609217358731),(12, 14, -70479529357350),(11, 5, -48241302674671),(10, 9, -350497289474459),(9, 4, -150660230040218),(8, 1, -36005011168085),(7, 5, -200124404313171),(6, 2, -58525317464286),(5, 3, -114757385940197),(4, 1, -36024167493347),(3, 2, -58563630114810),(2, 1, -29294585940913),(1, 1, -29294585940913),(0, 1, -29300971382667)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,12,[]⟩,⟨5,8,[]⟩,⟨7,10,[]⟩,⟨11,12,[]⟩,⟨15,10,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,29,[]⟩,⟨63,3,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩]
def batchB012 : List Choice := [⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,2,[]⟩,⟨127,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨367,1,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R09006

namespace NOTTKernel.R09006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09006

namespace NOTTKernel.R09006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09006

namespace NOTTKernel.R09006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09006

namespace NOTTKernel.R09006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09006

namespace NOTTKernel.R09006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09006

namespace NOTTKernel.R09006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R09006

namespace NOTTKernel.R09006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,21,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09006
