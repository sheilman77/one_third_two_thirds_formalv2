import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017098903712,[],[[46085847139430000,7,6,7],[269570764302850000000,25,7,20,173],[21373629640000000,1,0],[21373629640000000,1,1],[21373629640000000,1,2],[21373629640000000,1,3],[21373629640000000,1,4],[21373629640000000,1,5],[21373629640000000,1,6],[21373629640000000,1,7]]⟩
def wire : List Int := (([8,1,-44240623616799,21,0,0,0,5408514189768,0,0,1,1,1,5406376826804,0,1,0,2137362964,2,1,1,5406376826804,0,1,0,2137362964,3,2,1,5404239463840,0,2,2,4274725928,1,4274725928,5,2,1,5404239463840,0,1,1,4274725928,7,3,1,6547565831527] ++ [0,2,5,-3429979103061,3,-3429979103061,11,3,1,5402102100876,0,1,3,6412088892,15,4,1,6545428468563,0,2,11,-4573305470748,7,8549451856,21,3,1,5402102100876,0,1,5,6412088892,23,4,1,6545428468563,0,2,21,-4573305470748,7,8549451856,31,5,1,6543291105599,0,2]) ++ ([23,10686814820,15,10686814820,47,5,1,6543291105599,0,1,15,10686814820,63,6,1,6541153742635,0,2,47,12824177784,31,12824177784,127,7,1,784967935078,0,1,63,40293300652899,135,4,1,5762597896449,0,1,7,3139871740312,143,5,1,5760460533485,0,2,135,10686814820,15,3924839675390] ++ ([151,5,1,5760460533485,0,2,135,10686814820,23,3924839675390,159,6,1,5758323170521,0,3,151,12824177784,143,12824177784,31,4709807610468,175,6,1,5758323170521,0,2,143,12824177784,47,4709807610468,191,7,1,5756185807557,0,3,175,14961540748,159,14961540748,63,5494775545546,255,8,1,0] ++ [0,2,191,46049486460456,127,6279743480624])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,135,143,151,159,175,191,255],21,255,-44240623616799,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5408514189768,0,42036073833163,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,135,143,151,159,175,191,255]⟩] [⟨1,5406376826804,0,42033936470199,[(0, 2137362964)],[1,3,5,7,11,15,21,23,31,47,63,127,135,143,151,159,175,191,255]⟩]) (HAppend.hAppend [⟨2,5406376826804,0,42033936470199,[(0, 2137362964)],[2,3,7,11,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩] [⟨3,5404239463840,0,42029661744271,[(2, 4274725928),(1, 4274725928)],[3,7,11,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5404239463840,0,42029661744271,[(1, 4274725928)],[5,7,15,21,23,31,47,63,127,135,143,151,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6547565831527,0,46605104577983,[(5, -3429979103061),(3, -3429979103061)],[7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5402102100876,0,42023249655379,[(3, 6412088892)],[11,15,31,47,63,127,143,159,175,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6545428468563,0,46596555126127,[(11, -4573305470748),(7, 8549451856)],[15,31,47,63,127,143,159,175,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5402102100876,0,42023249655379,[(5, 6412088892)],[21,23,31,63,127,151,159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6545428468563,0,46596555126127,[(21, -4573305470748),(7, 8549451856)],[23,31,63,127,151,159,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6543291105599,0,46585868311307,[(23, 10686814820),(15, 10686814820)],[31,63,127,159,191,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,6543291105599,0,46585868311307,[(15, 10686814820)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,6541153742635,0,46573044133523,[(47, 12824177784),(31, 12824177784)],[63,127,191,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,784967935078,0,6279743480624,[(63, 40293300652899)],[127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,5762597896449,0,46087958993808,[(7, 3139871740312)],[135,143,151,159,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5760460533485,0,46077272178988,[(135, 10686814820),(15, 3924839675390)],[143,159,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5760460533485,0,46077272178988,[(135, 10686814820),(23, 3924839675390)],[151,159,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,5758323170521,0,46064448001204,[(151, 12824177784),(143, 12824177784),(31, 4709807610468)],[159,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,5758323170521,0,46064448001204,[(143, 12824177784),(47, 4709807610468)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,5756185807557,0,46049486460456,[(175, 14961540748),(159, 14961540748),(63, 5494775545546)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(191, 46049486460456),(127, 6279743480624)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,127,135,143,151,159,175,191]⟩
def initial : Sparse.Cells := [(20, 65, 107766933963518),(19, 51, -2220202352124693),(18, 13, -571349899015570),(17, 24, -1053755746490076),(16, 7, -309609565973047),(15, 8, -354485831207420),(14, 3, -133572956671968),(13, 14, -108470932123781),(12, 14, -672577141264367),(11, 5, -240515699282762),(10, 9, -432240980470581),(9, 4, -191768028447099),(8, 1, -44227799439015),(7, 5, -240569133356862),(6, 2, -88455598878030),(5, 3, -142992571892904),(4, 1, -44234211527907),(3, 2, -88468423055814),(2, 1, -44238486253835),(1, 1, -44238486253835),(0, 1, -44240623616799)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07300

namespace NOTTKernel.R07300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07300

namespace NOTTKernel.R07300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07300

namespace NOTTKernel.R07300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07300

namespace NOTTKernel.R07300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07300

namespace NOTTKernel.R07300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07300

namespace NOTTKernel.R07300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07300
