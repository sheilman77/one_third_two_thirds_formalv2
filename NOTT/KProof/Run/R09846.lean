import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,13,15,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨343980000000000,3444259204653665580,[1,1,1,2,1,3,1,4,2,5,9,1,5,14,4,13,9,36,13,49],[[128905991502115464000000,4,1,2],[474196731560632080000000000,5,2,3],[74260202713339734000000,4,5,6],[4747541321422972800000000,1,7],[213824046578589720000000000,5,6,7],[8197351604864604000000,20],[5574005816652000000000,1,0],[5574005816652000000000,1,1],[5574005816652000000000,1,2],[5574005816652000000000,1,3],[5574005816652000000000,1,4],[5574005816652000000000,1,5],[5574005816652000000000,1,6],[1,33,3,0,983682192583752480000000000],[1,34,3,1,491841096291876240000000000],[1,33,19,0,983682192583752480000000000],[1,34,19,1,491841096291876240000000000],[1,33,23,0,983682192583752480000000000],[1,34,23,1,196736438516750496000000000],[1,33,31,0,983682192583752480000000000],[1,34,31,1,109298021398194720000000000],[1,33,63,0,983682192583752480000000000],[1,34,63,1,70263013755982320000000000],[1,33,95,0,983682192583752480000000000],[1,34,95,1,75667860967980960000000000],[1,33,127,0,1967364385167504960000000000],[1,34,127,1,54649010699097360000000000],[1,33,223,0,983682192583752480000000000],[1,34,223,1,75667860967980960000000000],[1,33,255,0,2951046577751257440000000000],[1,34,255,1,60225440362270560000000000]]⟩
def wire : List Int := (([8,7,-12594018741086,20,0,0,0,2379266370638,0,0,1,1,0,4029021858726,0,1,0,-1649755488088,2,1,0,-1642656059201,0,1,0,4021922429839,3,2,1,7099428887,-1429853759788,2,2,-3299510976176,1,8043844859678,5,2,1,4030024653537,0,1,1,-2005589622,7,3,1,8102223698] ++ [0,2,5,12065767289517,3,-3008384433,13,3,1,5564127678580,0,1,5,-4602309075129,15,4,1,2320987370242,0,2,13,12972561233352,7,-9251540586176,19,3,1,5478984147,-1429853759788,1,3,4861334220,23,4,1,6481778958,-571941503916,2,19,-4011179244,7,6481778960,31,5,1,2319366925502,-317745279953,2]) ++ ([23,-11564425732720,15,8102223700,45,4,1,3246490445921,0,1,13,9270548930636,47,5,1,3350137583,0,2,45,16215701541690,15,11588186163295,63,6,1,1729692843,-204264822827,2,47,9722668440,31,13905823395954,79,5,1,3077819470421,0,1,15,-3784160500895,95,6,1,3076199025681,-219977501506,2,79,9722668440] ++ [31,-4540992601074,111,6,1,760182237762,0,2,79,13905823395954,47,-4540992601074,127,7,1,758561793022,-158872639977,3,111,11343113180,95,16223460628613,63,-5297824701253,223,7,1,2317637232659,-219977501506,1,95,5309932551154,255,8,1,0,-175084133852,2,223,18541097861272,127,6068494344176]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,223,255],20,255,-12594018741086,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2379266370638,0,3835328914796,[],[0,1,2,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,223,255]⟩] [⟨1,4029021858726,0,11156762320811,[(0, -1649755488088)],[1,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,-1642656059201,0,-186593515043,[(0, 4021922429839)],[2,3,7,15,19,23,31,47,63,79,95,111,127,223,255]⟩] [⟨3,7099428887,-1429853759788,3112917461133,[(2, -3299510976176),(1, 8043844859678)],[3,7,15,19,23,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4030024653537,0,15182805177999,[(1, -2005589622)],[5,7,13,15,23,31,45,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,8102223698,0,3117037888482,[(5, 12065767289517),(3, -3008384433)],[7,15,23,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5564127678580,0,25341139708010,[(5, -4602309075129)],[13,15,31,45,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2320987370242,0,12368578474658,[(13, 12972561233352),(7, -9251540586176)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,5478984147,-1429853759788,3108056126913,[(3, 4861334220)],[19,23,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨9,6481778958,-571941503916,3112067306157,[(19, -4011179244),(7, 6481778960)],[23,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2319366925502,-317745279953,14676493038877,[(23, -11564425732720),(15, 8102223700)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨11,3246490445921,0,16996093853053,[(13, 9270548930636)],[45,47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,3350137583,0,780392311363,[(45, 16215701541690),(15, 11588186163295)],[47,63,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1729692843,-204264822827,770669642923,[(47, 9722668440),(31, 13905823395954)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,3077819470421,0,19985660853310,[(15, -3784160500895)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3076199025681,-219977501506,22291954972789,[(79, 9722668440),(31, -4540992601074)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,760182237762,0,6079837457356,[(79, 13905823395954),(47, -4540992601074)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,758561793022,-158872639977,6068494344176,[(111, 11343113180),(95, 16223460628613),(63, -5297824701253)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨18,2317637232659,-219977501506,18541097861272,[(95, 5309932551154)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,-175084133852,0,[(223, 18541097861272),(127, 6068494344176)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(19, 49, 74424001835842),(18, 13, -193670376576343),(17, 36, -191405690174689),(16, 9, -37002835941883),(15, 13, -262699499741345),(14, 4, -69024357377745),(13, 14, -28540884864492),(12, 5, -896809142584),(11, 1, -9577539963289),(10, 9, -152845099627693),(9, 5, -41167664484731),(8, 2, -20921521508055),(7, 4, -53887715374165),(6, 1, -18848088893925),(5, 3, -20257565955064),(4, 1, -14245779818796),(3, 2, -20931244176495),(2, 1, -8572096311247),(1, 1, -14243774229174),(0, 1, -12594018741086)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,79,[]⟩,⟨5,5,[]⟩]
def batchB002 : List Choice := [⟨7,17,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,20,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨45,3,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R09846

namespace NOTTKernel.R09846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09846

namespace NOTTKernel.R09846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09846

namespace NOTTKernel.R09846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09846

namespace NOTTKernel.R09846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09846

namespace NOTTKernel.R09846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09846

namespace NOTTKernel.R09846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R09846

namespace NOTTKernel.R09846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,13,15,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09846
