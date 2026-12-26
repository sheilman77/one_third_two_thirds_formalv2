import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨357125260135980000000000,3572599429432201596435167580,[1,1,1,2,1,3,2,5,2,5,4,14],[[195943671056865364674463506000000,0,0,1],[88827797545779917653117152000000,0,3,4],[21438486539757722462918415000000000,10,0],[101472872288634000000,24,4,1214711769170000,6827272709332647],[2693656144088942350063200000000,1,0],[2693656144088942350063200000000,1,1],[2693656144088942350063200000000,1,2],[2693656144088942350063200000000,1,3],[2693656144088942350063200000000,1,4],[1,33,0,1,21438486539757722462918415000000000],[1,34,0,1,578839136573458506498797205000000000],[1,33,1,1,21438486539757722462918415000000000],[1,34,1,0,21438486539757722462918415000000000],[1,33,2,1,21438486539757722462918415000000000],[1,34,2,0,21438486539757722462918415000000000],[1,33,3,1,42876973079515444925836830000000000],[1,34,3,0,21438486539757722462918415000000000],[1,33,5,1,21438486539757722462918415000000000],[1,34,5,0,21438486539757722462918415000000000],[1,33,7,1,64315459619273167388755245000000000],[1,34,7,0,21438486539757722462918415000000000],[1,33,11,1,42876973079515444925836830000000000],[1,34,11,0,21438486539757722462918415000000000],[1,33,15,1,107192432698788612314592075000000000],[1,34,15,0,21438486539757722462918415000000000],[1,33,19,1,42876973079515444925836830000000000],[1,34,19,0,21438486539757722462918415000000000],[1,33,23,1,107192432698788612314592075000000000],[1,34,23,0,21438486539757722462918415000000000],[1,33,27,1,85753946159030889851673660000000000],[1,34,27,0,21438486539757722462918415000000000],[1,33,31,1,300138811556608114480857810000000000],[1,34,31,0,21438486539757722462918415000000000]]⟩
def wire : List Int := ([5,0,-4617252601454,12,0,0,1,348917128531,-1620829443297,0,1,1,1,348162867647,60030720122,1,0,754260884,2,1,1,348162867647,60030720122,1,0,5487447388731,3,2,1,347408606763,60030720122,2,2,1508521768,1,1508521768,5,2,1,347408606763,60030720122,1,1,1508521768,7,3,1,346654345879] ++ ([60030720122,2,5,2262782652,3,2262782652,11,3,1,346654345879,60030720122,1,3,2262782652,15,4,1,345900084995,60030720122,2,11,3017043536,7,3017043536,19,3,1,1508521768,60030720122,1,3,3525001139609,23,4,1,754260884,60030720122,2,19,3017043536,7,3870901224604,27,4,1,754260884,60030720122,2] ++ [19,3017043536,11,1383600339980,31,5,1,0,60030720122,3,27,3771304420,23,3771304420,15,1729500424975]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,19,23,27,31],12,31,-4617252601454,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,348917128531,-1620829443297,1391897209704,[],[0,1,2,3,5,7,11,15,19,23,27,31]⟩] [⟨1,348162867647,60030720122,1391142948820,[(0, 754260884)],[1,3,5,7,11,15,19,23,27,31]⟩]) (HAppend.hAppend [⟨2,348162867647,60030720122,1391142948820,[(0, 5487447388731)],[2,3,7,11,15,19,23,27,31]⟩] (HAppend.hAppend [⟨3,347408606763,60030720122,1389634427052,[(2, 1508521768),(1, 1508521768)],[3,7,11,15,19,23,27,31]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,347408606763,60030720122,1734780251163,[(1, 1508521768)],[5,7,15,23,31]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,346654345879,60030720122,1732517468511,[(5, 2262782652),(3, 2262782652)],[7,15,23,31]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,346654345879,60030720122,1387371644400,[(3, 2262782652)],[11,15,27,31]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,345900084995,60030720122,1729500424975,[(11, 3017043536),(7, 3017043536)],[15,31]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,1508521768,60030720122,6788347956,[(3, 3525001139609)],[19,23,27,31]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,754260884,60030720122,3771304420,[(19, 3017043536),(7, 3870901224604)],[23,31]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,754260884,60030720122,3771304420,[(19, 3017043536),(11, 1383600339980)],[27,31]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,0,60030720122,0,[(27, 3771304420),(23, 3771304420),(15, 1729500424975)],[31]⟩])))))).toArray,[0,1,2,3,5,7,11,15,19,23,27]⟩
def initial : Sparse.Cells := [(11, 14, 6361865380769),(10, 4, 2581312472528),(9, 5, 6874119150352),(8, 2, 3426777209705),(7, 5, -11775010106766),(6, 2, -3618699504209),(5, 3, -8171395820237),(4, 1, -4554959098680),(3, 2, -3623225069513),(2, 1, 930225507399),(1, 1, -4556467620448),(0, 1, -6238082044751)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,96,[1,16,29,31,40,43,45,46,61,64,76,79,83,89,92,95]⟩]
def batchB001 : List Choice := [⟨1,46,[1,2,12,15,23,26,33,39,42,45]⟩,⟨2,0,[]⟩,⟨3,4,[]⟩,⟨5,11,[1,7,10]⟩,⟨7,3,[2]⟩,⟨11,2,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R00271

namespace NOTTKernel.R00271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00271

namespace NOTTKernel.R00271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00271

namespace NOTTKernel.R00271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00271

namespace NOTTKernel.R00271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00271

namespace NOTTKernel.R00271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00271

namespace NOTTKernel.R00271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R00271

namespace NOTTKernel.R00271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00271
