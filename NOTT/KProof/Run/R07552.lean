import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,2,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003111096437,[],[[363766391717700000,0,0,1],[248661340577600000,0,3,4],[322247844466000000,0,4,5],[3266221161930000,7,0,1],[38640857940000000,1,4],[3237950625450000000,1,5],[5185160730000000,1,0],[5185160730000000,1,1],[5185160730000000,1,2],[5185160730000000,1,3]]⟩
def wire : List Int := ([6,1,-5425911385795,15,0,0,0,410915139610,0,0,1,1,1,2592580365,0,1,0,408322559245,2,1,1,737018739730,0,1,0,3311560317057,3,2,1,328696180485,0,2,2,816645118490,1,-652207200240,5,2,1,2074064292,0,1,1,1037032146,7,3,1,328177664412] ++ ([0,2,5,-978310800360,3,1555548219,15,4,1,327659148339,0,1,7,2074064292,18,2,1,733154653936,0,1,2,2494341577364,19,3,1,324832094691,0,2,18,1224967677735,3,2498205663158,23,4,1,324313578618,0,2,19,2074064292,7,2502069748952,31,5,1,323795062545,0,2] ++ [23,2592580365,15,19320428970,39,4,1,4382601867,0,1,7,4517658694840,47,5,1,3864085794,0,2,39,2592580365,15,4841453757385,55,5,1,518516073,0,2,39,2505933834746,23,1618975312725,63,6,1,0,0,3,55,3111096438,47,23184514764,31,1942770375270]))
def view : Image := ⟨[0,1,2,3,5,7,15,18,19,23,31,39,47,55,63],15,63,-5425911385795,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,410915139610,0,1395213659563,[],[0,1,2,3,5,7,15,18,19,23,31,39,47,55,63]⟩] (HAppend.hAppend [⟨1,2592580365,0,986891100318,[(0, 408322559245)],[1,3,5,7,15,19,23,31,39,47,55,63]⟩] [⟨2,737018739730,0,2782365535241,[(0, 3311560317057)],[2,3,7,15,18,19,23,31,39,47,55,63]⟩])) (HAppend.hAppend [⟨3,328696180485,0,1965720416751,[(2, 816645118490),(1, -652207200240)],[3,7,15,19,23,31,39,47,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2074064292,0,985854068172,[(1, 1037032146)],[5,7,15,23,31,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,328177664412,0,1964164868532,[(5, -978310800360),(3, 1555548219)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,327659148339,0,1962090804240,[(7, 2074064292)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨7,733154653936,0,2849128151190,[(2, 2494341577364)],[18,19,23,31,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,324832094691,0,1624160473455,[(18, 1224967677735),(3, 2498205663158)],[19,23,31,55,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,324313578618,0,1622086409163,[(19, 2074064292),(7, 2502069748952)],[23,31,55,63]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,323795062545,0,1942770375270,[(23, 2592580365),(15, 19320428970)],[31,63]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,4382601867,0,25777095129,[(7, 4517658694840)],[39,47,55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,3864085794,0,23184514764,[(39, 2592580365),(15, 4841453757385)],[47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,518516073,0,3111096438,[(39, 2505933834746),(23, 1618975312725)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,0,0,0,[(55, 3111096438),(47, 23184514764),(31, 1942770375270)],[63]⟩])))))).toArray,[1,2,3,5,7,15,18,19,23,31,39,47,55]⟩
def initial : Sparse.Cells := [(14, 24, 13144823150244),(13, 9, 12012421489751),(12, 6, 2172830339918),(11, 3, 593722609156),(10, 9, -18692469013381),(9, 6, -5812954499993),(8, 3, -366132464361),(7, 1, 379990508626),(6, 3, -12953031282488),(5, 3, -12959253475364),(4, 1, -5016551794404),(3, 2, -6967501977038),(2, 1, -2114351068738),(1, 1, -5017588826550),(0, 1, -5425911385795)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,82,[1,46,74,78]⟩,⟨2,9,[]⟩]
def batchB002 : List Choice := [⟨3,10,[]⟩,⟨5,26,[19,23]⟩,⟨7,8,[4]⟩,⟨15,6,[1,3,5]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R07552

namespace NOTTKernel.R07552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07552

namespace NOTTKernel.R07552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07552

namespace NOTTKernel.R07552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07552

namespace NOTTKernel.R07552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07552

namespace NOTTKernel.R07552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07552

namespace NOTTKernel.R07552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R07552

namespace NOTTKernel.R07552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,2,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07552
