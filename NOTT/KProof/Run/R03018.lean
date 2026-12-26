import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,15,15],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003678784243,[],[[251953574072900000,0,1,2],[606008090038800000,0,2,3],[114926937202100000,0,5,6],[1039962811130000000,1,5],[1681687869620000000,1,6],[5255406060000000,1,0],[5255406060000000,1,1],[5255406060000000,1,2],[5255406060000000,1,3],[5255406060000000,1,4]]⟩
def wire : List Int := (([7,2,-5429289745793,20,0,0,0,274792771105,0,0,1,1,0,274267230499,0,1,0,525540606,2,1,1,274267230499,0,1,0,525540606,3,2,1,273741689893,0,2,2,1051081212,1,1051081212,5,2,1,273741689893,0,1,1,2520586821941,7,3,1,273216149287] ++ [0,2,5,1576621818,3,1576621818,9,2,1,273741689893,0,1,1,6061131981600,11,3,1,273216149287,0,2,9,1576621818,3,6061657522206,13,3,1,273216149287,0,2,9,2521112362547,5,1576621818,15,4,1,272690608681,0,3,13,2102162424,11,2102162424,7,2102162424,19,3]) ++ ([1,273216149287,0,1,3,1576621818,23,4,1,272690608681,0,2,19,2102162424,7,2102162424,27,4,1,272690608681,0,2,19,6062183062812,11,2102162424,31,5,1,272165068075,0,3,27,2627703030,23,2627703030,15,2627703030,47,5,1,168694327568,0,1,15,519981405565,63,6] ++ [1,168168786962,0,2,47,3153243636,31,623977686678,79,5,1,104521821719,0,1,15,1990113306831,95,6,1,103996281113,0,2,79,3153243636,31,2158282093793,111,6,1,525540606,0,2,79,623977686678,47,1009012721772,127,7,1,0,0,3,111,3678784242,95,727973967791,63,1177181508734]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,79,95,111,127],20,127,-5429289745793,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,274792771105,0,1537928317639,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,79,95,111,127]⟩] [⟨1,274267230499,0,1537402777033,[(0, 525540606)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,274267230499,0,1537402777033,[(0, 525540606)],[2,3,7,11,15,19,23,27,31,47,63,79,95,111,127]⟩] [⟨3,273741689893,0,1536351695821,[(2, 1051081212),(1, 1051081212)],[3,7,11,15,19,23,27,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,273741689893,0,1536351695821,[(1, 2520586821941)],[5,7,13,15,23,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,273216149287,0,1534775074003,[(5, 1576621818),(3, 1576621818)],[7,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,273741689893,0,1536351695821,[(1, 6061131981600)],[9,11,13,15,27,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,273216149287,0,1534775074003,[(9, 1576621818),(3, 6061657522206)],[11,15,27,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,273216149287,0,1534775074003,[(9, 2521112362547),(5, 1576621818)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,272690608681,0,1532672911579,[(13, 2102162424),(11, 2102162424),(7, 2102162424)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,273216149287,0,1805889060866,[(3, 1576621818)],[19,23,27,31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,272690608681,0,1803786898442,[(19, 2102162424),(7, 2102162424)],[23,31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,272690608681,0,1803786898442,[(19, 6062183062812),(11, 2102162424)],[27,31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,272165068075,0,1801159195412,[(27, 2627703030),(23, 2627703030),(15, 2627703030)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,168694327568,0,1012691506014,[(15, 519981405565)],[47,63,111,127]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,168168786962,0,1177181508734,[(47, 3153243636),(31, 623977686678)],[63,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,104521821719,0,627656470920,[(15, 1990113306831)],[79,95,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,103996281113,0,727973967791,[(79, 3153243636),(31, 2158282093793)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,525540606,0,3678784242,[(79, 623977686678),(47, 1009012721772)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(111, 3678784242),(95, 727973967791),(63, 1177181508734)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,47,63,79,95,111]⟩
def initial : Sparse.Cells := [(19, 68, 40643197185120),(18, 16, 9957993178518),(17, 26, 10235417803639),(16, 8, 4327562560523),(15, 26, -29143116734559),(14, 8, -7433492649605),(13, 18, -32966448394246),(12, 5, 3180232803275),(11, 5, -24600635957936),(10, 2, -10852273004314),(9, 8, -11593343894125),(8, 2, 246879377532),(7, 3, 1901833194693),(6, 1, 632367776413),(5, 3, -13758873765742),(4, 1, -2908177383246),(3, 2, -10855426247950),(2, 1, -5428764205187),(1, 1, -5428764205187),(0, 1, -5429289745793)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,90,[43,44,45,46,54,60,69,85]⟩]
def batchB001 : List Choice := [⟨3,56,[18,19,20,30,52]⟩,⟨5,37,[10,28]⟩]
def batchB003 : List Choice := [⟨7,67,[1,2,3,14,17,25,26,29,36,42,45,48,51,52,58,61,64,66]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,8,[4]⟩,⟨23,13,[1,2,8]⟩,⟨27,0,[]⟩]
def batchB011 : List Choice := [⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB011))⟩
end NOTTKernel.R03018

namespace NOTTKernel.R03018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03018

namespace NOTTKernel.R03018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03018

namespace NOTTKernel.R03018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03018

namespace NOTTKernel.R03018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03018

namespace NOTTKernel.R03018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03018

namespace NOTTKernel.R03018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03018

namespace NOTTKernel.R03018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03018

namespace NOTTKernel.R03018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB011))
end NOTTKernel.R03018

namespace NOTTKernel.R03018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,15,15],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03018
