import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,63,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062989781552,[],[[38459644912150000,7,6,7],[30770177543920000,7,7,8],[30770177543920000000,25,8,100,943],[69988646170000000,1,0],[69988646170000000,1,1],[69988646170000000,1,2],[69988646170000000,1,3],[69988646170000000,1,4],[69988646170000000,1,5],[69988646170000000,1,6],[69988646170000000,1,7],[69988646170000000,1,8]]⟩
def wire : List Int := (([9,1,-25187672514814,24,0,0,0,3140007535943,0,0,1,1,1,3133008671326,0,1,0,6998864617,2,1,1,3133008671326,0,1,0,6998864617,3,2,1,3890802569564,0,2,2,-1515587796476,1,-1515587796476,5,2,1,3126009806709,0,1,1,13997729234,7,3,1,3883803704947] ++ [0,2,5,-2273381694714,3,20996593851,15,4,1,3876804840330,0,1,7,27995458468,23,4,1,3876804840330,0,1,7,27995458468,31,5,1,3869805975713,0,2,23,34994323085,15,34994323085,47,5,1,3869805975713,0,1,15,34994323085,63,6,1,4818721585388,0,2,47,-5693493658050]) ++ ([31,-5693493658050,127,7,1,9843755265,0,1,63,33662144810861,191,7,1,4815876694740,0,1,63,19914234536,255,8,1,6998864617,0,2,191,38471022640984,127,22759125184,259,3,1,3883803704947,0,1,3,20996593851,263,4,1,3876804840330,0,2,259,27995458468,7,27995458468,271,5] ++ ([1,3869805975713,0,2,263,34994323085,15,34994323085,279,5,1,3869805975713,0,2,263,34994323085,23,34994323085,287,6,1,3862807111096,0,3,279,41993187702,271,41993187702,31,41993187702,303,6,1,3862807111096,0,2,271,41993187702,47,41993187702,319,7,1,4811722720771,0,3,303,-6642409267725] ++ [287,-6642409267725,63,48992052319,383,8,1,2844890648,0,2,319,38471022640984,127,55990916936,447,8,1,4808877830123,0,2,319,22759125184,191,55990916936,511,9,1,0,0,3,447,43279900471107,383,25604015832,255,62989781553])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,191,255,259,263,271,279,287,303,319,383,447,511],24,511,-25187672514814,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3140007535943,0,25860850766269,[],[0,1,2,3,5,7,15,23,31,47,63,127,191,255,259,263,271,279,287,303,319,383,447,511]⟩] [⟨1,3133008671326,0,25853851901652,[(0, 6998864617)],[1,3,5,7,15,23,31,47,63,127,191,255,259,263,271,279,287,303,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,3133008671326,0,26618644664507,[(0, 6998864617)],[2,3,7,15,23,31,47,63,127,191,255,259,263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend [⟨3,3890802569564,0,28134232460983,[(2, -1515587796476),(1, -1515587796476)],[3,7,15,23,31,47,63,127,191,255,259,263,271,279,287,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3126009806709,0,25839854172418,[(1, 13997729234)],[5,7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3883803704947,0,28113235867132,[(5, -2273381694714),(3, 20996593851)],[7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,3876804840330,0,28085240408664,[(7, 27995458468)],[15,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3876804840330,0,28085240408664,[(7, 27995458468)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,3869805975713,0,28050246085579,[(23, 34994323085),(15, 34994323085)],[31,63,127,191,255,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,3869805975713,0,28050246085579,[(15, 34994323085)],[47,63,127,191,255,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,4818721585388,0,33743739743629,[(47, -5693493658050),(31, -5693493658050)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨11,9843755265,0,81594932768,[(63, 33662144810861)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,4815876694740,0,38534012422537,[(63, 19914234536)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,6998864617,0,62989781553,[(191, 38471022640984),(127, 22759125184)],[255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,3883803704947,0,31959200358346,[(3, 20996593851)],[259,263,271,279,287,303,319,383,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3876804840330,0,31931204899878,[(259, 27995458468),(7, 27995458468)],[263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3869805975713,0,31896210576793,[(263, 34994323085),(15, 34994323085)],[271,287,303,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3869805975713,0,31896210576793,[(263, 34994323085),(23, 34994323085)],[279,287,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,3862807111096,0,31854217389091,[(279, 41993187702),(271, 41993187702),(31, 41993187702)],[287,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,3862807111096,0,31854217389091,[(271, 41993187702),(47, 41993187702)],[303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,4811722720771,0,38496626656816,[(303, -6642409267725),(287, -6642409267725),(63, 48992052319)],[319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨21,2844890648,0,25604015832,[(319, 38471022640984),(127, 55990916936)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,4808877830123,0,43279900471107,[(319, 22759125184),(191, 55990916936)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 43279900471107),(383, 25604015832),(255, 62989781553)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,191,255,259,263,271,279,287,303,319,383,447]⟩
def initial : Sparse.Cells := [(23, 120, 816982504408869),(22, 51, -1686914578471356),(21, 51, 230692564379169),(20, 42, -1395507311239896),(19, 11, -294567479007802),(18, 22, -589134958015604),(17, 8, -214427786095862),(16, 8, -214427786095862),(15, 5, -134001139734625),(14, 2, -53350529705644),(13, 18, 63489973599213),(12, 9, -292867068741612),(11, 9, 9913006445313),(10, 9, -293046296852436),(9, 3, -80601617976662),(8, 6, -161203235953324),(7, 3, -80706600945917),(6, 3, -80706600945917),(5, 3, -80790587321321),(4, 1, -25166675920963),(3, 2, -53392522893346),(2, 1, -25180673650197),(1, 1, -25180673650197),(0, 1, -25187672514814)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07841

namespace NOTTKernel.R07841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07841

namespace NOTTKernel.R07841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07841

namespace NOTTKernel.R07841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07841

namespace NOTTKernel.R07841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07841

namespace NOTTKernel.R07841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07841

namespace NOTTKernel.R07841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07841
