import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,13,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003292072343,[],[[471757322175700000,0,1,2],[496338912133900000,0,3,4],[15951882845200000000,25,6,20,157],[4702960490000000,1,0],[4702960490000000,1,1],[4702960490000000,1,2],[4702960490000000,1,3],[4702960490000000,1,4],[4702960490000000,1,5],[4702960490000000,1,6]]⟩
def wire : List Int := ([7,1,-5752628258350,15,0,0,0,322329729247,0,0,1,1,1,321859433198,0,1,0,470296049,2,1,1,321859433198,0,1,0,470296049,3,2,1,321389137149,0,2,2,940592098,1,940592098,5,2,1,321389137149,0,1,1,4718513813855,7,3,1,320918841100] ++ ([0,2,5,1410888147,3,1410888147,13,3,1,320918841100,0,1,5,1410888147,15,4,1,320448545051,0,2,13,1881184196,7,1881184196,19,3,1,320918841100,0,1,3,4964800009486,23,4,1,320448545051,0,2,19,1881184196,7,4965270305535,31,5,1,319978249002,0,2] ++ [23,2351480245,15,2351480245,45,4,1,320448545051,0,1,13,1881184196,47,5,1,319978249002,0,2,45,2351480245,15,2351480245,63,6,1,319507952953,0,2,47,2821776294,31,2821776294,127,7,1,0,0,1,63,2236555670671]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,45,47,63,127],15,127,-5752628258350,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,322329729247,0,2246431887700,[],[0,1,2,3,5,7,13,15,19,23,31,45,47,63,127]⟩] (HAppend.hAppend [⟨1,321859433198,0,2245961591651,[(0, 470296049)],[1,3,5,7,13,15,19,23,31,45,47,63,127]⟩] [⟨2,321859433198,0,2245961591651,[(0, 470296049)],[2,3,7,15,19,23,31,47,63,127]⟩])) (HAppend.hAppend [⟨3,321389137149,0,2245020999553,[(2, 940592098),(1, 940592098)],[3,7,15,19,23,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,321389137149,0,2245020999553,[(1, 4718513813855)],[5,7,13,15,23,31,45,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,320918841100,0,2243610111406,[(5, 1410888147),(3, 1410888147)],[7,15,23,31,47,63,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,320918841100,0,2243610111406,[(5, 1410888147)],[13,15,31,45,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,320448545051,0,2241728927210,[(13, 1881184196),(7, 1881184196)],[15,31,47,63,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,320918841100,0,2243610111406,[(3, 4964800009486)],[19,23,31,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,320448545051,0,2241728927210,[(19, 1881184196),(7, 4965270305535)],[23,31,63,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,319978249002,0,2239377446965,[(23, 2351480245),(15, 2351480245)],[31,63,127]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,320448545051,0,2241728927210,[(13, 1881184196)],[45,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,319978249002,0,2239377446965,[(45, 2351480245),(15, 2351480245)],[47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,319507952953,0,2236555670671,[(47, 2821776294),(31, 2821776294)],[63,127]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,0,0,0,[(63, 2236555670671)],[127]⟩])))))).toArray,[1,2,3,5,7,13,15,19,23,31,45,47,63]⟩
def initial : Sparse.Cells := [(14, 14, 4035635748137),(13, 14, -27276143641257),(12, 5, -14575149422804),(11, 1, -1030352076103),(10, 9, -12740499086569),(9, 5, 794892339152),(8, 2, -1572834721434),(7, 4, -13556554747926),(6, 1, -1032233260299),(5, 3, -12531846224411),(4, 1, -1033644148446),(3, 2, -11502434740406),(2, 1, -5752157962301),(1, 1, -5752157962301),(0, 1, -5752628258350)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,28,[]⟩,⟨2,53,[]⟩]
def batchB002 : List Choice := [⟨3,25,[]⟩,⟨5,6,[]⟩,⟨7,8,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨45,2,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R07458

namespace NOTTKernel.R07458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07458

namespace NOTTKernel.R07458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07458

namespace NOTTKernel.R07458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07458

namespace NOTTKernel.R07458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07458

namespace NOTTKernel.R07458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07458

namespace NOTTKernel.R07458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R07458

namespace NOTTKernel.R07458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,13,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07458
