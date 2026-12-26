import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,5,103],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10063263755425,[],[[124519497532000000,4,3,4],[31327610646650000,7,4,5],[291826834156000000,4,5,6],[14234003207780000000,1,7],[1288283267106000000000,5,6,7],[79079694280000000,1,0],[79079694280000000,1,1],[79079694280000000,1,2],[79079694280000000,1,3],[79079694280000000,1,4],[79079694280000000,1,5],[79079694280000000,1,6]]⟩
def wire : List Int := (([8,2,-10956883792857,32,0,0,0,1478756106769,0,0,1,1,0,1561498331545,0,1,0,-82742224776,2,1,1,1470848137341,0,1,0,7907969428,3,2,1,2544688060006,0,2,2,-2147679845330,1,-1966379456922,5,2,1,3054323564489,0,1,1,-2985650465888,7,3,1,4128163487154] ++ ([0,2,5,-3221519767995,3,-4750426281444,9,2,1,217745192594,0,1,1,2687506277902,11,3,1,1200934921055,0,2,9,-2949569185383,3,4031259416853,13,3,1,1710570425538,0,2,9,-4478475698832,5,4031259416853,15,4,1,2784410348203,0,3,13,-4295359690660,11,-6333901708592,7,5375012555804,23,4] ++ [1,1363391471556,0,1,7,11059088062392,31,5,1,19638332605,0,2,23,6718765694755,15,13823860077990,35,3,1,2538822878418,0,1,3,17595544764,39,4,1,4122298305566,0,2,35,-6333901708592,7,23460726352,43,4,1,1195069739467,0,2,35,5375012555804,11,23460726352,47,5,1,2778545166615])) ++ (([0,3,43,-7917377135740,39,6718765694755,15,29325907940,55,5,1,1357526289968,0,2,39,13823860077990,23,29325907940,63,6,1,13773151017,0,3,55,8062518833706,47,16588632093588,31,35191089528,69,3,1,3175667467144,0,1,5,-364031707965,71,4,1,4249507389809,0,2,69,-4295359690660,7,-485375610620] ++ [77,4,1,1831914328193,0,2,69,5375012555804,13,-485375610620,79,5,1,2905754250858,0,3,77,-5369199613325,71,6718765694755,15,-606719513275,87,5,1,1484735374211,0,2,71,13823860077990,23,-606719513275,95,6,1,140982235260,0,3,87,8062518833706,79,16588632093588,31,-728063415930,103,5,1,4243642208221]) ++ ([0,2,71,29325907940,39,-606719513275,111,6,1,2899889069270,0,3,103,8062518833706,79,35191089528,47,-728063415930,119,6,1,1478870192623,0,3,103,16588632093588,87,35191089528,55,-728063415930,127,7,1,135117053672,0,4,119,9406271972657,111,19353404109186,95,41056271116,63,-849407318585,231,6,1,4108525154549] ++ [0,1,103,810702322032,239,7,1,2764772015598,0,2,231,9406271972657,111,945819375704,247,7,1,1343753138951,0,2,231,19353404109186,119,945819375704,255,8,1,0,0,3,247,10750025111608,239,22118176124784,127,1080936429376])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,231,239,247,255],32,255,-10956883792857,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1478756106769,0,7411873437460,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend [⟨1,1561498331545,0,7494615662236,[(0, -82742224776)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,231,239,247,255]⟩] [⟨2,1470848137341,0,9640258141240,[(0, 7907969428)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2544688060006,0,11787937986570,[(2, -2147679845330),(1, -1966379456922)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3054323564489,0,13826480004502,[(1, -2985650465888)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4128163487154,0,18044573957466,[(5, -3221519767995),(3, -4750426281444)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,217745192594,0,4807109384334,[(1, 2687506277902)],[9,11,13,15,31,43,47,63,77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1200934921055,0,7756678569717,[(9, -2949569185383),(3, 4031259416853)],[11,15,31,43,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1710570425538,0,9795220587649,[(9, -4478475698832),(5, 4031259416853)],[13,15,31,47,63,77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,2784410348203,0,14090580278309,[(13, -4295359690660),(11, -6333901708592),(7, 5375012555804)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1363391471556,0,6985485895074,[(7, 11059088062392)],[23,31,55,63,87,95,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,19638332605,0,266720200319,[(23, 6718765694755),(15, 13823860077990)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2538822878418,0,14277796624443,[(3, 17595544764)],[35,39,43,47,55,63,103,111,119,127,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,4122298305566,0,22117908022487,[(35, -6333901708592),(7, 23460726352)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,1195069739467,0,8902784068639,[(35, 5375012555804),(11, 23460726352)],[43,47,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,2778545166615,0,16820161204379,[(43, -7917377135740),(39, 6718765694755),(15, 29325907940)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1357526289968,0,8294047944497,[(39, 13823860077990),(23, 29325907940)],[55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,13773151017,0,231529110791,[(55, 8062518833706),(47, 16588632093588),(31, 35191089528)],[63,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,3175667467144,0,17716437736559,[(5, -364031707965)],[69,71,77,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,4249507389809,0,23008371612188,[(69, -4295359690660),(7, -485375610620)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1831914328193,0,12341425180755,[(69, 5375012555804),(13, -485375610620)],[77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨21,2905754250858,0,17710624794080,[(77, -5369199613325),(71, 6718765694755),(15, -606719513275)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,1484735374211,0,9184511534198,[(71, 13823860077990),(23, -606719513275)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,140982235260,0,1121992700492,[(87, 8062518833706),(79, 16588632093588),(31, -728063415930)],[95,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,4243642208221,0,27075840495621,[(71, 29325907940),(39, -606719513275)],[103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2899889069270,0,20434340538562,[(103, 8062518833706),(79, 35191089528),(47, -728063415930)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1478870192623,0,10487208402033,[(103, 16588632093588),(87, 35191089528),(55, -728063415930)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,135117053672,0,1080936429376,[(119, 9406271972657),(111, 19353404109186),(95, 41056271116),(63, -849407318585)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 103 (default : Site)) [⟨28,4108525154549,0,30103429220794,[(103, 810702322032)],[231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,2764772015598,0,22118176124784,[(231, 9406271972657),(111, 945819375704)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,1343753138951,0,10750025111608,[(231, 19353404109186),(119, 945819375704)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,0,0,0,[(247, 10750025111608),(239, 22118176124784),(127, 1080936429376)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,231,239,247]⟩
def initial : Sparse.Cells := [(31, 220, 1359291353407586),(30, 33, -68118895249071),(29, 51, -617900505385262),(28, 9, -160126278957683),(27, 136, 415525588599735),(26, 24, -104872918290958),(25, 42, -582155087961060),(24, 9, -167422599855971),(23, 33, 36288341656302),(22, 7, -39188868670131),(21, 15, -216371196738387),(20, 3, -32809659362153),(19, 4, -72991104671724),(18, 1, -14389308191486),(17, 37, 57744967106688),(16, 8, -41980968906404),(15, 18, -258346685726236),(14, 5, -44588893997844),(13, 5, -91515201249632),(12, 2, -26067470053786),(11, 11, -5410008599712),(10, 3, -19673045770542),(9, 8, -116484140537355),(8, 2, -22824612505231),(7, 3, -29341831234722),(6, 1, -8352119739731),(5, 3, -52850309957718),(4, 1, -14025276483521),(3, 2, -26102661143314),(2, 1, -10948975823429),(1, 1, -11039626017633),(0, 1, -10956883792857)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,3,[]⟩,⟨11,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,3,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04229

namespace NOTTKernel.R04229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04229

namespace NOTTKernel.R04229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04229

namespace NOTTKernel.R04229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04229

namespace NOTTKernel.R04229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04229

namespace NOTTKernel.R04229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04229

namespace NOTTKernel.R04229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,5,103],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04229
