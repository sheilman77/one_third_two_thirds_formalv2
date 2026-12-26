import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07865
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨6000000000,60001469977956,[1,1,1,2,1,3,3,3,6,6],[[2239439480097600000,0,1,2],[1941510966693600000,0,3,4],[14563782213480000000,1,5],[418359057676650000000,11,1],[2449963260000000,1,0],[2449963260000000,1,1],[2449963260000000,1,2],[2449963260000000,1,3],[2449963260000000,1,4],[1,33,1,1,418359057676650000000],[1,34,1,1,16316003249389350000000],[1,33,3,1,418359057676650000000],[1,34,3,0,209179528838325000000],[1,33,5,1,418359057676650000000],[1,34,5,0,418359057676650000000],[1,33,7,1,836718115353300000000],[1,34,7,0,278906038451100000000],[1,33,15,1,836718115353300000000],[1,34,15,0,278906038451100000000],[1,33,23,1,836718115353300000000],[1,34,23,0,278906038451100000000],[1,33,31,1,1673436230706600000000],[1,34,31,0,278906038451100000000],[1,33,63,1,1673436230706600000000],[1,34,63,0,278906038451100000000]]⟩
def wire : List Int := ([6,1,-4112686054996,10,0,0,0,242933867163,0,0,1,1,1,242893034442,-2719333874899,1,0,40832721,2,1,1,242893034442,0,1,0,40832721,3,2,1,242852201721,34863254806,2,2,81665442,1,81665442,5,2,1,242852201721,69726509612,1,1,3732480798938,7,3,1,242811369000] ++ [46484339741,2,5,122498163,3,122498163,15,4,1,242770536279,46484339741,1,7,163330884,23,4,1,242770536279,46484339741,1,7,3236014942040,31,5,1,242729703558,46484339741,2,23,204163605,15,204163605,63,6,1,0,46484339741,1,31,1456378221348])
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,63],10,63,-4112686054996,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,242933867163,0,1456990712163,[],[0,1,2,3,5,7,15,23,31,63]⟩] [⟨1,242893034442,-2719333874899,1456949879442,[(0, 40832721)],[1,3,5,7,15,23,31,63]⟩]) (HAppend.hAppend [⟨2,242893034442,0,1456949879442,[(0, 40832721)],[2,3,7,15,23,31,63]⟩] [⟨3,242852201721,34863254806,1456868214000,[(2, 81665442),(1, 81665442)],[3,7,15,23,31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,242852201721,69726509612,1456868214000,[(1, 3732480798938)],[5,7,15,23,31,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,242811369000,46484339741,1456745715837,[(5, 122498163),(3, 122498163)],[7,15,23,31,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,242770536279,46484339741,1456582384953,[(7, 163330884)],[15,31,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,242770536279,46484339741,1456582384953,[(7, 3236014942040)],[23,31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,242729703558,46484339741,1456378221348,[(23, 204163605),(15, 204163605)],[31,63]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,0,46484339741,0,[(31, 1456378221348)],[63]⟩]))))).toArray,[1,2,3,5,7,15,23,31]⟩
def initial : Sparse.Cells := [(9, 6, 1517087081908),(8, 6, -7221182246180),(7, 3, 1242573802829),(6, 3, -8464981030639),(5, 3, -8465471023291),(4, 1, -310437913725),(3, 2, -8155400604054),(2, 1, -4112645222275),(1, 1, -6831979097174),(0, 1, -4112686054996)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,77,[1,41,45,60,71,72,73]⟩]
def batchB001 : List Choice := [⟨2,50,[1,27,31,39,44,45,46]⟩,⟨3,18,[15]⟩,⟨5,3,[]⟩,⟨7,6,[]⟩,⟨15,4,[1]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R07865

namespace NOTTKernel.R07865
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07865

namespace NOTTKernel.R07865
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07865

namespace NOTTKernel.R07865
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07865

namespace NOTTKernel.R07865
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07865

namespace NOTTKernel.R07865
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07865

namespace NOTTKernel.R07865
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R07865

namespace NOTTKernel.R07865
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07865
