import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,11,13],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005897977547,[],[[503702041644800000,0,2,3],[350907756697500000,0,5,6],[31688945485500000,4,1,2],[5685062808610000,7,2,3],[28425314043050000000,25,6,20,157],[8425682210000000,1,0],[8425682210000000,1,1],[8425682210000000,1,2],[8425682210000000,1,3],[8425682210000000,1,4],[8425682210000000,1,5],[8425682210000000,1,6]]⟩
def wire : List Int := (([7,4,-7033584195023,20,0,0,0,597473810719,0,0,1,1,1,761003030921,0,1,0,-163529220202,2,1,1,256672235330,0,1,0,340801575389,3,2,1,420201455532,0,2,2,-327058440404,1,681603150778,5,2,1,344171848273,0,1,1,833662365296,7,3,1,3370272884] ++ [0,2,5,1022404726167,3,1250493547944,9,2,1,1328666743561,0,1,1,3901692991168,11,3,1,987865168172,0,2,9,1022404726167,3,3334029278528,13,3,1,911835560913,0,2,9,1250493547944,5,-1702991137920,15,4,1,571033985524,0,3,13,1363206301556,11,1667324730592,7,-2270654850560,23,4]) ++ ([1,2527704663,0,1,7,3370272884,31,5,1,570191417303,0,2,23,-2838318563200,15,4212841105,43,4,1,987022599951,0,1,11,3370272884,47,5,1,570191417303,0,2,43,2084155913240,15,4212841105,63,6,1,569348849082,0,2,47,5055409326,31,5055409326,77,4,1,342486711831] ++ [0,1,13,5786472963303,79,5,1,1685136442,0,2,77,1704007876945,15,6355821812385,95,6,1,842568221,0,2,79,5055409326,31,6925170661467,111,6,1,842568221,0,2,79,5055409326,47,3416093094492,127,7,1,0,0,3,111,5897977547,95,5897977547,63,3985441943574]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,77,79,95,111,127],20,127,-7033584195023,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,597473810719,0,2419785745513,[],[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,77,79,95,111,127]⟩] [⟨1,761003030921,0,3011616154047,[(0, -163529220202)],[1,3,5,7,9,11,13,15,23,31,43,47,63,77,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,256672235330,0,2078984170124,[(0, 340801575389)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127]⟩] [⟨3,420201455532,0,2406042610528,[(2, -327058440404),(1, 681603150778)],[3,7,11,15,23,31,43,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,344171848273,0,2177953788751,[(1, 833662365296)],[5,7,13,15,23,31,47,63,77,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3370272884,0,1155549062584,[(5, 1022404726167),(3, 1250493547944)],[7,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1328666743561,0,6039903762644,[(1, 3901692991168)],[9,11,13,15,31,43,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,987865168172,0,5093528643736,[(9, 1022404726167),(3, 3334029278528)],[11,15,31,43,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,911835560913,0,4789410214700,[(9, 1250493547944),(5, -1702991137920)],[13,15,31,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,571033985524,0,3426203913144,[(13, 1363206301556),(11, 1667324730592),(7, -2270654850560)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2527704663,0,1152178789700,[(7, 3370272884)],[23,31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,570191417303,0,3990497352900,[(23, -2838318563200),(15, 4212841105)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨12,987022599951,0,5506146985279,[(11, 3370272884)],[43,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,570191417303,0,3421991072039,[(43, 2084155913240),(15, 4212841105)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,569348849082,0,3985441943574,[(47, 5055409326),(31, 5055409326)],[63,127]⟩] (List.replicate 13 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,342486711831,0,1714961263818,[(13, 5786472963303)],[77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨16,1685136442,0,10953386873,[(77, 1704007876945),(15, 6355821812385)],[79,95,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,842568221,0,5897977547,[(79, 5055409326),(31, 6925170661467)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,842568221,0,5897977547,[(79, 5055409326),(47, 3416093094492)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(111, 5897977547),(95, 5897977547),(63, 3985441943574)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,43,47,63,77,79,95,111]⟩
def initial : Sparse.Cells := [(19, 64, 49680845778331),(18, 21, 21078386393315),(17, 21, 37675714113680),(16, 10, 21005501277182),(15, 2, 1461576862644),(14, 22, -97000692544266),(13, 11, -37554693016539),(12, 3, -9130197646667),(11, 11, -59557218532899),(10, 3, -16365299733707),(9, 8, -34710665838432),(8, 2, -10111369063962),(7, 3, -9140308465319),(6, 1, -3295420424057),(5, 3, -16375410552359),(4, 1, -6363451049929),(3, 2, -13535351324485),(2, 1, -6692782619634),(1, 1, -7197113415225),(0, 1, -7033584195023)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,77,[]⟩]
def batchB001 : List Choice := [⟨2,73,[]⟩]
def batchB002 : List Choice := [⟨3,32,[]⟩,⟨5,58,[1,29,32,46,57]⟩]
def batchB004 : List Choice := [⟨7,24,[1]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R01235

namespace NOTTKernel.R01235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01235

namespace NOTTKernel.R01235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01235

namespace NOTTKernel.R01235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01235

namespace NOTTKernel.R01235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01235

namespace NOTTKernel.R01235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01235

namespace NOTTKernel.R01235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01235

namespace NOTTKernel.R01235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01235

namespace NOTTKernel.R01235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R01235

namespace NOTTKernel.R01235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,11,13],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01235
