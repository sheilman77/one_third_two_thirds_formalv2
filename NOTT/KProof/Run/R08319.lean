import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,21,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004010201264,[],[[460202575174700000,0,3,4],[102633335444100000,0,5,6],[376294232142300000,0,6,7],[6091998475470000000,1,7],[5012751580000000,1,0],[5012751580000000,1,1],[5012751580000000,1,2],[5012751580000000,1,3],[5012751580000000,1,4],[5012751580000000,1,5],[5012751580000000,1,6]]⟩
def wire : List Int := (([8,7,-8854795713366,31,0,0,0,612708773653,0,0,1,1,0,612207498495,0,1,0,501275158,2,1,0,612207498495,0,1,0,501275158,3,2,1,611706223337,0,2,2,1002550316,1,1002550316,5,2,1,611706223337,0,1,1,1002550316,7,3,1,611204948179] ++ ([0,2,5,1503825474,3,1503825474,11,3,1,611204948179,0,1,3,1503825474,15,4,1,610703673021,0,2,11,2005100632,7,2005100632,21,3,1,611204948179,0,1,5,4603529577221,23,4,1,610703673021,0,2,21,2005100632,7,4604030852379,31,5,1,610202397863,0,2] ++ [23,2506375790,15,2506375790,37,3,1,611204948179,0,1,5,1503825474,39,4,1,610703673021,0,2,37,2005100632,7,2005100632,47,5,1,610202397863,0,2,39,2506375790,15,2506375790,53,4,1,610703673021,0,2,37,4604030852379,21,2005100632,55,5,1,610202397863,0,3])) ++ (([53,2506375790,39,4604532127537,23,2506375790,63,6,1,609701122705,0,3,55,3007650948,47,3007650948,31,3007650948,85,4,1,610703673021,0,1,21,1028338455073,87,5,1,610202397863,0,2,85,2506375790,23,1028839730231,95,6,1,609701122705,0,2,87,3007650948,31,1029341005389,117,5] ++ [1,610202397863,0,2,85,2506375790,53,2506375790,119,6,1,609701122705,0,3,117,3007650948,87,3007650948,55,3007650948,127,7,1,609199847547,0,3,119,3508926106,95,3508926106,63,3508926106,151,5,1,1503825474,0,1,23,6808941559158,159,6,1,1002550316,0,2,151,3007650948]) ++ ([31,7418141406705,183,6,1,1002550316,0,2,151,3007650948,55,7418141406705,191,7,1,501275158,0,3,183,3508926106,159,3508926106,63,8027341254252,215,6,1,1002550316,0,2,151,1029341005389,87,3655199085282,223,7,1,501275158,0,3,215,3508926106,159,1029842280547,95,4264398932829,247,7] ++ [1,501275158,0,3,215,3508926106,183,3508926106,119,4264398932829,255,8,1,0,0,4,247,4010201264,223,4010201264,191,4010201264,127,4873598780376])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,151,159,183,191,215,223,247,255],31,255,-8854795713366,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,612708773653,0,4887634484800,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,151,159,183,191,215,223,247,255]⟩] (HAppend.hAppend [⟨1,612207498495,0,4887133209642,[(0, 501275158)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,151,159,183,191,215,223,247,255]⟩] [⟨2,612207498495,0,4887133209642,[(0, 501275158)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,611706223337,0,4886130659326,[(2, 1002550316),(1, 1002550316)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,611706223337,0,4886130659326,[(1, 1002550316)],[5,7,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,151,159,183,191,215,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,611204948179,0,4884626833852,[(5, 1503825474),(3, 1503825474)],[7,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,611204948179,0,4884626833852,[(3, 1503825474)],[11,15,31,47,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,610703673021,0,4882621733220,[(11, 2005100632),(7, 2005100632)],[15,31,47,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,611204948179,0,4275928261463,[(5, 4603529577221)],[21,23,31,53,55,63,85,87,95,117,119,127,151,159,183,191,215,223,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,610703673021,0,4273923160831,[(21, 2005100632),(7, 4604030852379)],[23,31,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,610202397863,0,4880115357430,[(23, 2506375790),(15, 2506375790)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨11,611204948179,0,4884626833852,[(5, 1503825474)],[37,39,47,53,55,63,117,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,610703673021,0,4882621733220,[(37, 2005100632),(7, 2005100632)],[39,47,55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,610202397863,0,4880115357430,[(39, 2506375790),(15, 2506375790)],[47,63,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,610703673021,0,4273923160831,[(37, 4604030852379),(21, 2005100632)],[53,55,63,117,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,610202397863,0,4271416785041,[(53, 2506375790),(39, 4604532127537),(23, 2506375790)],[55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,609701122705,0,4877107706482,[(55, 3007650948),(47, 3007650948),(31, 3007650948)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨17,610703673021,0,3665224588442,[(21, 1028338455073)],[85,87,95,117,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,610202397863,0,3662718212652,[(85, 2506375790),(23, 1028839730231)],[87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,609701122705,0,4268409134093,[(87, 3007650948),(31, 1029341005389)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨20,610202397863,0,4271416785041,[(85, 2506375790),(53, 2506375790)],[117,119,127,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,609701122705,0,4268409134093,[(117, 3007650948),(87, 3007650948),(55, 3007650948)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,609199847547,0,4873598780376,[(119, 3508926106),(95, 3508926106),(63, 3508926106)],[127,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,1503825474,0,10526778318,[(23, 6808941559158)],[151,159,183,191,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,1002550316,0,7519127370,[(151, 3007650948),(31, 7418141406705)],[159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨25,1002550316,0,7519127370,[(151, 3007650948),(55, 7418141406705)],[183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,501275158,0,4010201264,[(183, 3508926106),(159, 3508926106),(63, 8027341254252)],[191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨27,1002550316,0,7519127370,[(151, 1029341005389),(87, 3655199085282)],[215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,501275158,0,4010201264,[(215, 3508926106),(159, 1029842280547),(95, 4264398932829)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨29,501275158,0,4010201264,[(215, 3508926106),(183, 3508926106),(119, 4264398932829)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,0,0,0,[(247, 4010201264),(223, 4010201264),(191, 4010201264),(127, 4873598780376)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,151,159,183,191,215,223,247]⟩
def initial : Sparse.Cells := [(30, 192, 173747954955585),(29, 41, 65166692088818),(28, 36, 37434412517935),(27, 9, 16543509445402),(26, 55, 99437454585497),(25, 14, 41985673724828),(24, 13, 15802654393637),(23, 4, 10244737396476),(22, 60, -321235877626073),(21, 18, -70202377172772),(20, 3, -11709419148306),(19, 14, -68032866362775),(18, 5, -16094587399040),(17, 1, -3221423855598),(16, 28, -183211169656886),(15, 10, -42452508342490),(14, 2, -8495514420078),(13, 9, -79625489273964),(12, 4, -35399131847144),(11, 1, -8851788062418),(10, 9, -61217386266976),(9, 4, -16991028840156),(8, 1, -4249762310671),(7, 5, -44248914808930),(6, 2, -17703576124836),(5, 3, -26555364187254),(4, 1, -8853291887892),(3, 2, -17706583775784),(2, 1, -8854294438208),(1, 1, -8854294438208),(0, 1, -8854795713366)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,59,[]⟩,⟨5,33,[]⟩]
def batchB002 : List Choice := [⟨7,24,[]⟩,⟨11,55,[1,20,23,25,36,39,51,54]⟩]
def batchB004 : List Choice := [⟨15,18,[14,17]⟩,⟨21,6,[]⟩,⟨23,4,[]⟩,⟨31,4,[]⟩,⟨37,13,[]⟩,⟨39,10,[]⟩,⟨47,6,[]⟩,⟨53,3,[]⟩,⟨55,2,[]⟩,⟨63,2,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R08319

namespace NOTTKernel.R08319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08319

namespace NOTTKernel.R08319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08319

namespace NOTTKernel.R08319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08319

namespace NOTTKernel.R08319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08319

namespace NOTTKernel.R08319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08319

namespace NOTTKernel.R08319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08319

namespace NOTTKernel.R08319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB004))
end NOTTKernel.R08319

namespace NOTTKernel.R08319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,21,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08319
