import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006208917485,[],[[194057167465100000,0,1,2],[721968024977100000,0,3,4],[20993701889450000,2,1,2],[209937018894000000000,5,2,3],[2109718384750000000,1,5],[10348195810000000,1,0],[10348195810000000,1,1],[10348195810000000,1,2],[10348195810000000,1,3],[10348195810000000,1,4]]⟩
def wire : List Int := ([6,7,-4353018596012,12,0,0,0,216145936380,0,0,1,1,0,425048135693,0,1,0,-208902199313,2,1,0,-204762920990,0,1,0,420908857370,3,2,1,4139278323,0,2,2,-417804398626,1,841817714740,5,2,1,424013316113,0,1,1,1942641313811,7,3,1,3104458743] ++ ([0,2,5,1262726572110,3,3104458740,13,3,1,632915515426,0,1,5,-626706597939,15,4,1,212006658056,0,2,13,1683635429480,7,-835608797252,19,3,1,3104458742,0,1,3,7222784708514,23,4,1,2069639162,0,2,19,4139278320,7,7223819528095,31,5,1,210971838475,0,2] ++ [23,-1044510996565,15,5174097905,63,6,1,0,0,1,31,1265831030850]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,63],12,63,-4353018596012,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,216145936380,0,441605248987,[],[0,1,2,3,5,7,13,15,19,23,31,63]⟩] [⟨1,425048135693,0,1280318504983,[(0, -208902199313)],[1,3,5,7,13,15,19,23,31,63]⟩]) (HAppend.hAppend [⟨2,-204762920990,0,20696391617,[(0, 420908857370)],[2,3,7,15,19,23,31,63]⟩] (HAppend.hAppend [⟨3,4139278323,0,438500790243,[(2, -417804398626),(1, 841817714740)],[3,7,15,19,23,31,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,424013316113,0,1698122903613,[(1, 1942641313811)],[5,7,13,15,23,31,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3104458743,0,435396331503,[(5, 1262726572110),(3, 3104458740)],[7,15,23,31,63]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,632915515426,0,2954640558235,[(5, -626706597939)],[13,15,31,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,212006658056,0,1271005128755,[(13, 1683635429480),(7, -835608797252)],[15,31,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,3104458742,0,225459312605,[(3, 7222784708514)],[19,23,31,63]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2069639162,0,221320034285,[(19, 4139278320),(7, 7223819528095)],[23,31,63]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,210971838475,0,1265831030850,[(23, -1044510996565),(15, 5174097905)],[31,63]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,0,0,0,[(31, 1265831030850)],[63]⟩])))))).toArray,[3,5,7,13,15,19,23,31]⟩
def initial : Sparse.Cells := [(11, 9, 11336010565262),(10, 9, -56468712388),(9, 5, 18634928130323),(8, 2, 6375552199175),(7, 4, -13489538251506),(6, 1, -3245986079453),(5, 3, -9420361209777),(4, 1, -2619279481514),(3, 2, -8070017217853),(2, 1, -3932109738642),(1, 1, -4561920795325),(0, 1, -4353018596012)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,81,[1,2,3,4,17,18,27,28,29,31,35,36,37,39,40,41,45,51,52,53,57,58,59,60,62,63,67,68,69,71,72,73,77,78,79,80]⟩]
def batchB001 : List Choice := [⟨5,16,[9,14,15]⟩,⟨7,14,[1,5,6,7,9,10,11]⟩,⟨13,6,[1,4,5]⟩,⟨15,8,[1,2,3,4]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R09925

namespace NOTTKernel.R09925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09925

namespace NOTTKernel.R09925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09925

namespace NOTTKernel.R09925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09925

namespace NOTTKernel.R09925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09925

namespace NOTTKernel.R09925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09925

namespace NOTTKernel.R09925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R09925

namespace NOTTKernel.R09925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09925
