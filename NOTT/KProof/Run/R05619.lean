import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05619
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,3,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10088193415567,[],[[38459644912150000,7,4,5],[30770177543920000,7,5,6],[16761254584500000000,1,7],[1411916472888000000000,5,6,7],[110241769460000000,1,0],[110241769460000000,1,1],[110241769460000000,1,2],[110241769460000000,1,3],[110241769460000000,1,4],[110241769460000000,1,5],[110241769460000000,1,6]]⟩
def wire : List Int := (([8,2,-13795769885071,28,0,0,0,1753294697070,0,0,1,1,0,1742270520124,0,1,0,11024176946,2,1,1,1742270520124,0,1,0,11024176946,3,2,1,3907955578921,0,2,2,-4331370117594,1,-4331370117594,5,2,1,1731246343178,0,1,1,22048353892,7,3,1,4852845876267] ++ ([0,2,5,-9364798599267,3,-2834670892038,9,2,1,1731246343178,0,1,1,22048353892,11,3,1,3896931401975,0,2,9,-6497055176391,3,33072530838,13,3,1,1720222166232,0,2,9,33072530838,5,33072530838,15,4,1,4841821699321,0,3,13,-12486398132356,11,-3779561189384,7,44096707784,23,4] ++ [1,39942733815,0,1,7,19251612569808,31,5,1,28918556869,0,2,23,55120884730,15,24064515712260,39,4,1,4845975673290,0,1,7,27480811908,47,5,1,4834951496344,0,2,39,55120884730,15,34351014885,55,5,1,33072530838,0,2,39,24064515712260,23,34351014885,63,6,1,22048353892])) ++ ([0,3,55,66145061676,47,28877418854712,31,41221217862,67,3,1,4150116210591,0,1,3,-726481895010,71,4,1,5095006507937,0,2,67,-3779561189384,7,-968642526680,75,4,1,4139092033645,0,2,67,44096707784,11,-968642526680,79,5,1,5083982330991,0,3,75,-4724451486730,71,55120884730,15,-1210803158350] ++ ([87,5,1,282103365485,0,2,71,24064515712260,23,-1210803158350,95,6,1,271079188539,0,3,87,66145061676,79,28877418854712,31,-1452963790020,103,5,1,5088136304960,0,2,71,34351014885,39,-1210803158350,111,6,1,5077112128014,0,3,103,66145061676,79,41221217862,47,-1452963790020,119,6,1,275233162508] ++ [0,3,103,28877418854712,87,41221217862,55,-1452963790020,127,7,1,264208985562,0,4,119,77169238622,111,33690321997164,95,48091420839,63,-1695124421690,239,7,1,4812903142452,0,1,111,1849462898934,255,8,1,0,0,2,239,38503225139616,127,2113671884496])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,239,255],28,255,-13795769885071,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1753294697070,0,10434776066777,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend [⟨1,1742270520124,0,10423751889831,[(0, 11024176946)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,239,255]⟩] [⟨2,1742270520124,0,12600461125574,[(0, 11024176946)],[2,3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,239,255]⟩])) (HAppend.hAppend [⟨3,3907955578921,0,16931831243168,[(2, -4331370117594),(1, -4331370117594)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1731246343178,0,10401703535939,[(1, 22048353892)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4852845876267,0,19766502135206,[(5, -9364798599267),(3, -2834670892038)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1731246343178,0,12070958791410,[(1, 22048353892)],[9,11,13,15,31,47,63,75,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3896931401975,0,20744723203544,[(9, -6497055176391),(3, 33072530838)],[11,15,31,47,63,75,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1720222166232,0,12037886260572,[(9, 33072530838),(5, 33072530838)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4841821699321,0,24524284392928,[(13, -12486398132356),(11, -3779561189384),(7, 44096707784)],[15,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,39942733815,0,514889565398,[(7, 19251612569808)],[23,31,55,63,87,95,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,28918556869,0,459768680668,[(23, 55120884730),(15, 24064515712260)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,4845975673290,0,24549208236742,[(7, 27480811908)],[39,47,55,63,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4834951496344,0,29295966317518,[(39, 55120884730),(15, 34351014885)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,33072530838,0,484692524482,[(39, 24064515712260),(23, 34351014885)],[55,63,119,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,22048353892,0,418547462806,[(55, 66145061676),(47, 28877418854712),(31, 41221217862)],[63,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,4150116210591,0,22512862889887,[(3, -726481895010)],[67,71,75,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,5095006507937,0,26292424079271,[(67, -3779561189384),(7, -968642526680)],[71,79,87,95,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,4139092033645,0,26314730673317,[(67, 44096707784),(11, -968642526680)],[75,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,5083982330991,0,31039182160047,[(75, -4724451486730),(71, 55120884730),(15, -1210803158350)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,282103365485,0,2227908367011,[(71, 24064515712260),(23, -1210803158350)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,271079188539,0,2161763305335,[(87, 66145061676),(79, 28877418854712),(31, -1452963790020)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,5088136304960,0,31068259977830,[(71, 34351014885),(39, -1210803158350)],[103,111,119,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,5077112128014,0,35803993881660,[(103, 66145061676),(79, 41221217862),(47, -1452963790020)],[111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,275233162508,0,2190841123118,[(103, 28877418854712),(87, 41221217862),(55, -1452963790020)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,264208985562,0,2113671884496,[(119, 77169238622),(111, 33690321997164),(95, 48091420839),(63, -1695124421690)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨26,4812903142452,0,38503225139616,[(111, 1849462898934)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 38503225139616),(127, 2113671884496)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,239]⟩
def initial : Sparse.Cells := [(27, 161, 1388740552063364),(26, 37, -805702241861753),(25, 124, 507728150081821),(24, 22, 37357105863212),(23, 37, -874132369122311),(22, 8, -181586596143195),(21, 37, 72656119954264),(20, 8, -3763377382620),(19, 18, -428234509658098),(18, 5, -96928768726316),(17, 5, -113179314789280),(16, 2, -37685195441458),(15, 28, 69291757478181),(14, 6, 75741548555),(13, 11, -249599804045722),(12, 3, -64946626953290),(11, 11, 313908806978),(10, 3, -7274231679590),(9, 8, -185093347865702),(8, 2, -27459249646790),(7, 3, -56425839120386),(6, 1, -13762697354233),(5, 3, -65029069389014),(4, 1, -13762697354233),(3, 2, -36232231651438),(2, 1, -13784745708125),(1, 1, -13784745708125),(0, 1, -13795769885071)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,17,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05619

namespace NOTTKernel.R05619
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05619

namespace NOTTKernel.R05619
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05619

namespace NOTTKernel.R05619
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05619

namespace NOTTKernel.R05619
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05619

namespace NOTTKernel.R05619
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05619

namespace NOTTKernel.R05619
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,3,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05619
