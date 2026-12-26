import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,7,87],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027994127919,[],[[219089248035600000,4,5,6],[28931220842870000000,1,7],[2029861883049000000000,5,6,7],[2889622818297000,28,4,6,5],[34992659900000000,1,0],[34992659900000000,1,1],[34992659900000000,1,2],[34992659900000000,1,3],[34992659900000000,1,4],[34992659900000000,1,5],[34992659900000000,1,6]]⟩
def wire : List Int := (([8,7,-22415697795441,23,0,0,0,2917616946215,0,0,1,1,0,2914117680225,0,1,0,3499265990,2,1,0,2914117680225,0,1,0,3499265990,3,2,1,2910618414235,0,2,2,6998531980,1,6998531980,5,2,1,2910618414235,0,1,1,6998531980,7,3,1,5096478003864] ++ [0,2,5,-6557578768887,3,-6557578768887,11,3,1,3066616120815,0,1,3,-467993119740,15,4,1,5252475710444,0,2,11,-8743438358516,7,-623990826320,21,3,1,17496329948,0,1,5,8679366252861,23,4,1,2203355919577,0,2,21,-8743438358516,7,11572488337148,31,5,1,2359353626157,0,2]) ++ ([23,-779988532900,15,14465610421435,43,4,1,712727401900,0,1,11,9415554875660,47,5,1,2898586991529,0,2,43,-10929297948145,15,11769443594575,63,6,1,5464907242,0,2,47,17358732505722,31,14123332313490,71,4,1,5954273297860,0,1,7,-3431181175984,79,5,1,6110271004440,0,2,71,-779988532900] ++ ([15,-4288976469980,87,5,1,3061151213573,0,2,71,14465610421435,23,-4288976469980,95,6,1,3217148920153,0,3,87,-935986239480,79,17358732505722,31,-5146771763976,111,6,1,3756382285525,0,2,79,14123332313490,47,-5146771763976,127,7,1,863260201238,0,3,111,20251854590009,95,16477221032405,63,-6004567057972,215,6] ++ [1,2197891012335,0,1,87,5179561207428,223,7,1,2353888718915,0,2,215,-1091983946060,95,6042821408666,255,8,1,0,0,2,223,18831109751320,127,6906081609904])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,215,223,255],23,255,-22415697795441,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2917616946215,0,14191284024837,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,215,223,255]⟩] [⟨1,2914117680225,0,14187784758847,[(0, 3499265990)],[1,3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,215,223,255]⟩]) (HAppend.hAppend [⟨2,2914117680225,0,16285509397409,[(0, 3499265990)],[2,3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,215,223,255]⟩] (HAppend.hAppend [⟨3,2910618414235,0,16278510865429,[(2, 6998531980),(1, 6998531980)],[3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2910618414235,0,14180786226867,[(1, 6998531980)],[5,7,15,21,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5096478003864,0,25817346669670,[(5, -6557578768887),(3, -6557578768887)],[7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3066616120815,0,16746503985169,[(3, -467993119740)],[11,15,31,43,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5252475710444,0,29490457286857,[(11, -8743438358516),(7, -623990826320)],[15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,17496329948,0,5501419974006,[(5, 8679366252861)],[21,23,31,63,87,95,127,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2203355919577,0,14244858332522,[(21, -8743438358516),(7, 11572488337148)],[23,31,63,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2359353626157,0,15024846865422,[(23, -779988532900),(15, 14465610421435)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨11,712727401900,0,7330949109509,[(11, 9415554875660)],[43,47,63,111,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,2898586991529,0,18260247057654,[(43, -10929297948145),(15, 11769443594575)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,5464907242,0,901514551932,[(47, 17358732505722),(31, 14123332313490)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,5954273297860,0,36912926824264,[(7, -3431181175984)],[71,79,87,95,111,127,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6110271004440,0,40742035148031,[(71, -779988532900),(15, -4288976469980)],[79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,3061151213573,0,22447316402829,[(71, 14465610421435),(23, -4288976469980)],[87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,3217148920153,0,23383302642309,[(87, -935986239480),(79, 17358732505722),(31, -5146771763976)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,3756382285525,0,27157936199913,[(79, 14123332313490),(47, -5146771763976)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,863260201238,0,6906081609904,[(111, 20251854590009),(95, 16477221032405),(63, -6004567057972)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 87 (default : Site)) (HAppend.hAppend [⟨20,2197891012335,0,17739125805260,[(87, 5179561207428)],[215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,2353888718915,0,18831109751320,[(215, -1091983946060),(95, 6042821408666)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(223, 18831109751320),(127, 6906081609904)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,215,223]⟩
def initial : Sparse.Cells := [(22, 86, 226230595960769),(21, 31, -461910347185385),(20, 7, -109324169381401),(19, 55, -275457947689486),(18, 15, -337921269481031),(17, 24, -489970003989548),(16, 7, -145581097833397),(15, 8, -272960299505114),(14, 3, -97181879827026),(13, 16, -50724724919210),(12, 7, -141920226136005),(11, 2, -26915276483102),(10, 9, -157425617144669),(9, 4, -74640143390756),(8, 1, -13725833744610),(7, 5, -151993571729488),(6, 2, -45746386234422),(5, 3, -86888336299074),(4, 1, -22405199997471),(3, 2, -44810399994942),(2, 1, -22412198529451),(1, 1, -22412198529451),(0, 1, -22415697795441)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,5,[]⟩,⟨5,6,[]⟩,⟨7,2,[]⟩,⟨11,2,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08584

namespace NOTTKernel.R08584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08584

namespace NOTTKernel.R08584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08584

namespace NOTTKernel.R08584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08584

namespace NOTTKernel.R08584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08584

namespace NOTTKernel.R08584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08584

namespace NOTTKernel.R08584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,7,87],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08584
