import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,31,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021985956448,[],[[50000000000000000,8,4,5],[25453014360450000000,1,7],[2457446808511000000000,5,5,7],[27482445560000000,1,0],[27482445560000000,1,1],[27482445560000000,1,2],[27482445560000000,1,3],[27482445560000000,1,4],[27482445560000000,1,5],[27482445560000000,1,6]]⟩
def wire : List Int := ([8,7,-18112135587145,15,0,0,0,2564539147937,0,0,1,1,0,2561790903381,0,1,0,2748244556,2,1,0,2561790903381,0,1,0,2748244556,3,2,1,2559042658825,0,2,2,5496489112,1,5496489112,5,2,1,2559042658825,0,1,1,5496489112,7,3,1,5013741222780] ++ ([0,2,5,-7364095691865,3,-7364095691865,15,4,1,5010992978224,0,1,7,10992978224,31,5,1,8244733668,0,1,15,25013741222780,39,4,1,5096099361202,0,1,7,-329432553688,47,5,1,5093351116646,0,2,39,13741222780,15,-411790692110,63,6,1,90602872090,0,2,47,30016489467336] ++ [31,-494148830532,95,6,1,5496489112,0,1,31,16489467336,127,7,1,87854627534,0,2,95,-576506968954,63,19237711892,191,7,1,2748244556,0,1,63,614982392738,255,8,1,0,0,2,191,21985956448,127,702837020272]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,95,127,191,255],15,255,-18112135587145,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2564539147937,0,17811702761461,[],[0,1,2,3,5,7,15,31,39,47,63,95,127,191,255]⟩] (HAppend.hAppend [⟨1,2561790903381,0,17808954516905,[(0, 2748244556)],[1,3,5,7,15,31,39,47,63,95,127,191,255]⟩] [⟨2,2561790903381,0,17808954516905,[(0, 2748244556)],[2,3,7,15,31,39,47,63,95,127,191,255]⟩])) (HAppend.hAppend [⟨3,2559042658825,0,17803458027793,[(2, 5496489112),(1, 5496489112)],[3,7,15,31,39,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2559042658825,0,17803458027793,[(1, 5496489112)],[5,7,15,31,39,47,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5013741222780,0,25167553719658,[(5, -7364095691865),(3, -7364095691865)],[7,15,31,39,47,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5010992978224,0,25156560741434,[(7, 10992978224)],[15,31,47,63,95,127,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,8244733668,0,142819518654,[(15, 25013741222780)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5096099361202,0,30667199039302,[(7, -329432553688)],[39,47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,5093351116646,0,30653457816522,[(39, 13741222780),(15, -411790692110)],[47,63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,90602872090,0,636968349186,[(47, 30016489467336),(31, -494148830532)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5496489112,0,126330051318,[(31, 16489467336)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,87854627534,0,702837020272,[(95, -576506968954),(63, 19237711892)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,2748244556,0,21985956448,[(63, 614982392738)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,0,0,0,[(191, 21985956448),(127, 702837020272)],[255]⟩])))))).toArray,[3,5,7,15,31,39,47,63,95,127,191]⟩
def initial : Sparse.Cells := [(14, 21, 55988783001042),(13, 9, 27864188407614),(12, 12, 19492676742132),(11, 3, -1280288631006),(10, 9, 22329346872972),(9, 6, -154957386406434),(8, 3, -77392257297090),(7, 3, -1329757033014),(6, 3, -76370980701354),(5, 3, -76403959636026),(4, 1, -18103890853477),(3, 2, -36207781706954),(2, 1, -18109387342589),(1, 1, -18109387342589),(0, 1, -18112135587145)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10546

namespace NOTTKernel.R10546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10546

namespace NOTTKernel.R10546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10546

namespace NOTTKernel.R10546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10546

namespace NOTTKernel.R10546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10546

namespace NOTTKernel.R10546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10546

namespace NOTTKernel.R10546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,31,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10546
