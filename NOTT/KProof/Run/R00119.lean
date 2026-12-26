import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,0,5,23],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005481834480,[],[[126579158272700000,0,1,2],[506466337746600000,0,2,3],[357154011245900000,0,3,4],[989185664280000000,1,5],[9136390800000000,1,0],[9136390800000000,1,1],[9136390800000000,1,2],[9136390800000000,1,3],[9136390800000000,1,4]]⟩
def wire : List Int := (([6,3,-4052253746604,18,0,0,0,103486761828,0,0,1,1,1,102573122748,0,1,0,913639080,2,1,1,102573122748,0,1,0,913639080,3,2,1,101659483668,0,2,2,1827278160,1,1827278160,5,2,1,101659483668,0,1,1,1267618860887,7,3,1,100745844588] ++ [0,2,5,2740917240,3,2740917240,8,1,1,102573122748,0,1,0,5065577016546,9,2,1,101659483668,0,2,8,1827278160,1,5066490655626,10,2,1,101659483668,0,2,8,1827278160,2,5066490655626,11,3,1,100745844588,0,3,10,2740917240,9,2740917240,3,5067404294706,13,3]) ++ ([1,100745844588,0,2,9,1268532499967,5,2740917240,15,4,1,99832205508,0,3,13,3654556320,11,3654556320,7,3654556320,21,3,1,100745844588,0,1,5,3574281029699,23,4,1,99832205508,0,2,21,3654556320,7,3575194668779,29,4,1,99832205508,0,2,21,3654556320,13,3654556320] ++ [31,5,1,98918566428,0,3,29,4568195400,23,4568195400,15,4568195400,55,5,1,913639080,0,1,23,494592832140,63,6,1,0,0,2,55,5481834480,31,593511398568]))
def view : Image := ⟨[0,1,2,3,5,7,8,9,10,11,13,15,21,23,29,31,55,63],18,63,-4052253746604,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,103486761828,0,607215984768,[],[0,1,2,3,5,7,8,9,10,11,13,15,21,23,29,31,55,63]⟩] (HAppend.hAppend [⟨1,102573122748,0,606302345688,[(0, 913639080)],[1,3,5,7,9,11,13,15,21,23,29,31,55,63]⟩] [⟨2,102573122748,0,606302345688,[(0, 913639080)],[2,3,7,10,11,15,23,31,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,101659483668,0,604475067528,[(2, 1827278160),(1, 1827278160)],[3,7,11,15,23,31,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,101659483668,0,604475067528,[(1, 1267618860887)],[5,7,13,15,21,23,29,31,55,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,100745844588,0,601734150288,[(5, 2740917240),(3, 2740917240)],[7,15,23,31,55,63]⟩] (HAppend.hAppend [⟨6,102573122748,0,606302345688,[(0, 5065577016546)],[8,9,10,11,13,15,29,31,63]⟩] [⟨7,101659483668,0,604475067528,[(8, 1827278160),(1, 5066490655626)],[9,11,13,15,29,31,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨8,101659483668,0,604475067528,[(8, 1827278160),(2, 5066490655626)],[10,11,15,31,63]⟩] [⟨9,100745844588,0,601734150288,[(10, 2740917240),(9, 2740917240),(3, 5067404294706)],[11,15,31,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,100745844588,0,601734150288,[(9, 1268532499967),(5, 2740917240)],[13,15,29,31,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,99832205508,0,598079593968,[(13, 3654556320),(11, 3654556320),(7, 3654556320)],[15,31,63]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,100745844588,0,503729222940,[(5, 3574281029699)],[21,23,29,31,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,99832205508,0,500074666620,[(21, 3654556320),(7, 3575194668779)],[23,31,55,63]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,99832205508,0,598079593968,[(21, 3654556320),(13, 3654556320)],[29,31,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,98918566428,0,593511398568,[(29, 4568195400),(23, 4568195400),(15, 4568195400)],[31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,913639080,0,5481834480,[(23, 494592832140)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,0,0,0,[(55, 5481834480),(31, 593511398568)],[63]⟩])))))).toArray,[1,2,3,5,7,8,9,10,11,13,15,21,23,29,31,55]⟩
def initial : Sparse.Cells := [(17, 24, 14907067786059),(16, 4, 2623645520634),(15, 20, 391266956145),(14, 4, 2591563775083),(13, 4, 645274192074),(12, 1, 790559783062),(11, 12, -2936934919012),(10, 3, 1786385766741),(9, 6, 6107348792052),(8, 2, 2030301096204),(7, 2, 2030301096204),(6, 1, 1013323269942),(5, 3, -10874524153645),(4, 1, -2783721246637),(3, 2, -8099025658728),(2, 1, -4051340107524),(1, 1, -4051340107524),(0, 1, -4052253746604)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,96,[1,38,39,40,47,53,54,55,62,77,78,86,87,88]⟩]
def batchB001 : List Choice := [⟨2,87,[1,2,19,20,21,28,34,35,36,43,44,45,46,54,62,63,64,65,73,74,75,76,80,82]⟩]
def batchB002 : List Choice := [⟨3,32,[1,7,8,9,18,19,20,21,25,27]⟩,⟨5,44,[1,18,19,31,32,33,37]⟩]
def batchB004 : List Choice := [⟨7,23,[1,2,3,4,8,12,16]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R00119

namespace NOTTKernel.R00119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00119

namespace NOTTKernel.R00119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00119

namespace NOTTKernel.R00119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00119

namespace NOTTKernel.R00119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00119

namespace NOTTKernel.R00119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00119

namespace NOTTKernel.R00119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00119

namespace NOTTKernel.R00119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00119

namespace NOTTKernel.R00119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R00119

namespace NOTTKernel.R00119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,0,5,23],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00119
