import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,127,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032568180912,[],[[50000000000000000,8,7,8],[250000000000000000000,26,8,20,177],[36186867680000000,1,0],[36186867680000000,1,1],[36186867680000000,1,2],[36186867680000000,1,3],[36186867680000000,1,4],[36186867680000000,1,5],[36186867680000000,1,6],[36186867680000000,1,7],[36186867680000000,1,8]]⟩
def wire : List Int := ([9,1,-38642133640633,14,0,0,0,5032568180912,0,0,1,1,1,5028949494144,0,1,0,3618686768,2,1,1,5028949494144,0,1,0,3618686768,3,2,1,5025330807376,0,2,2,7237373536,1,7237373536,5,2,1,5025330807376,0,1,1,7237373536,7,3,1,5021712120608] ++ ([0,2,5,10856060304,3,10856060304,15,4,1,5018093433840,0,1,7,14474747072,31,5,1,5014474747072,0,1,15,18093433840,63,6,1,5010856060304,0,1,31,21712120608,127,7,1,5007237373536,0,1,63,25330807376,255,8,1,3618686768,0,1,127,40028949494144,319,7] ++ [1,5007237373536,0,1,63,25330807376,383,8,1,5003618686768,0,2,319,28949494144,127,28949494144,511,9,1,0,0,2,383,45032568180912,255,32568180912]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,255,319,383,511],14,511,-38642133640633,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5032568180912,0,40162840904560,[],[0,1,2,3,5,7,15,31,63,127,255,319,383,511]⟩] (HAppend.hAppend [⟨1,5028949494144,0,40159222217792,[(0, 3618686768)],[1,3,5,7,15,31,63,127,255,319,383,511]⟩] [⟨2,5028949494144,0,40159222217792,[(0, 3618686768)],[2,3,7,15,31,63,127,255,319,383,511]⟩])) (HAppend.hAppend [⟨3,5025330807376,0,40151984844256,[(2, 7237373536),(1, 7237373536)],[3,7,15,31,63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5025330807376,0,40151984844256,[(1, 7237373536)],[5,7,15,31,63,127,255,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5021712120608,0,40141128783952,[(5, 10856060304),(3, 10856060304)],[7,15,31,63,127,255,319,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,5018093433840,0,40126654036880,[(7, 14474747072)],[15,31,63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5014474747072,0,40108560603040,[(15, 18093433840)],[31,63,127,255,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,5010856060304,0,40086848482432,[(31, 21712120608)],[63,127,255,319,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨9,5007237373536,0,40061517675056,[(63, 25330807376)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨10,3618686768,0,32568180912,[(127, 40028949494144)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨11,5007237373536,0,45061517675056,[(63, 25330807376)],[319,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨12,5003618686768,0,45032568180912,[(319, 28949494144),(127, 28949494144)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨13,0,0,0,[(383, 45032568180912),(255, 32568180912)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,63,127,255,319,383]⟩
def initial : Sparse.Cells := [(13, 9, 43686365375343),(12, 6, -231071165501910),(11, 3, -115622431233387),(10, 3, 4464417249045),(9, 3, -115622431233387),(8, 3, -115698423655515),(7, 3, -115763560017339),(6, 3, -115817840318859),(5, 3, -115861264560075),(4, 1, -38631277580329),(3, 2, -77262555160658),(2, 1, -38638514953865),(1, 1, -38638514953865),(0, 1, -38642133640633)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08030

namespace NOTTKernel.R08030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08030

namespace NOTTKernel.R08030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08030

namespace NOTTKernel.R08030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08030

namespace NOTTKernel.R08030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08030

namespace NOTTKernel.R08030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08030

namespace NOTTKernel.R08030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,127,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08030
