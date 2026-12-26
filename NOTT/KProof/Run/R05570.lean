import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039692676535,[],[[329476350971500000,4,1,2],[30525983917510000,7,4,5],[300019853392000,12,3,5],[3352618245143000000,27,7958],[56703823620000000,1,0],[56703823620000000,1,1],[56703823620000000,1,2],[56703823620000000,1,3],[56703823620000000,1,4],[56703823620000000,1,5],[56703823620000000,1,6]]⟩
def wire : List Int := (([7,6,-24185174976032,20,0,0,0,3632169705182,-20115709470858,0,1,1,0,3866358106328,-20115709470858,1,0,-234188401146,2,1,1,91877029598,0,1,0,3540292675584,3,2,1,326065430744,0,2,2,-468376802292,1,7080585351168,5,2,1,7674315780444,-20115709470858,1,1,-7615915348232,7,3,1,4134023104860] ++ [0,2,5,10620878026752,3,-11423873022348,9,2,1,3560667870574,-20115709470858,1,1,611380471508,11,3,1,20375194990,0,2,9,10620878026752,3,917070707262,13,3,1,7368625544690,-20115709470858,2,9,-11423873022348,5,917070707262,15,4,1,3828332869106,0,3,13,14161170702336,11,-15231830696464,7,1222760943016,23,4]) ++ ([1,317031000478,0,1,7,15267968417528,31,5,1,11340764724,0,2,23,1528451178770,15,19084960521910,37,3,1,11021263643225,-20115709470858,1,5,-10040843588343,39,4,1,7480970967641,0,2,37,14161170702336,7,-13387791451124,45,4,1,10715573407471,-20115709470858,2,37,1222760943016,13,-13387791451124,47,5,1,7175280731887] ++ [0,3,45,17701463377920,39,1528451178770,15,-16734739313905,55,5,1,3663978863259,0,2,39,19084960521910,23,-16734739313905,63,6,1,3358288627505,0,3,55,1834141414524,47,22901952626292,31,-20081687176686,111,6,1,3816992104382,0,1,47,20149731765030,127,7,1,0,0,2,111,26718944730674,63,23508020392535]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,111,127],20,127,-24185174976032,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3632169705182,-20115709470858,11268449621849,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,111,127]⟩] [⟨1,3866358106328,-20115709470858,15277119099725,[(0, -234188401146)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,111,127]⟩]) (HAppend.hAppend [⟨2,91877029598,0,7728156946265,[(0, 3540292675584)],[2,3,7,11,15,23,31,39,47,55,63,111,127]⟩] [⟨3,326065430744,0,8196533748557,[(2, -468376802292),(1, 7080585351168)],[3,7,11,15,23,31,39,47,55,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,7674315780444,-20115709470858,30843630838899,[(1, -7615915348232)],[5,7,13,15,23,31,37,39,45,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4134023104860,0,20222752812147,[(5, 10620878026752),(3, -11423873022348)],[7,15,23,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3560667870574,-20115709470858,17900341068047,[(1, 611380471508)],[9,11,13,15,31,45,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,20375194990,0,7279463041295,[(9, 10620878026752),(3, 917070707262)],[11,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,7368625544690,-20115709470858,36672464440095,[(9, -11423873022348),(5, 917070707262)],[13,15,31,45,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,3828332869106,0,22511293737759,[(13, 14161170702336),(11, -15231830696464),(7, 1222760943016)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,317031000478,0,4954784394619,[(7, 15267968417528)],[23,31,55,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,11340764724,0,3426333215849,[(23, 1528451178770),(15, 19084960521910)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,11021263643225,-20115709470858,58588293031305,[(5, -10040843588343)],[37,39,45,47,55,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,7480970967641,0,44427122328969,[(37, 14161170702336),(7, -13387791451124)],[39,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,10715573407471,-20115709470858,64111436396747,[(37, 1222760943016),(13, -13387791451124)],[45,47,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,7175280731887,0,46409973018827,[(45, 17701463377920),(39, 1528451178770),(15, -16734739313905)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,3663978863259,0,25342161807059,[(39, 19084960521910),(23, -16734739313905)],[55,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3358288627505,0,23508020392535,[(55, 1834141414524),(47, 22901952626292),(31, -20081687176686)],[63,127]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨18,3816992104382,0,26718944730674,[(47, 20149731765030)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(111, 26718944730674),(63, 23508020392535)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,111]⟩
def initial : Sparse.Cells := [(19, 48, 216467311285153),(18, 15, -269759377510080),(17, 33, -690322155118532),(16, 7, -161567164310488),(15, 15, -572005353985530),(14, 3, -194326136631725),(13, 4, -150792509836893),(12, 1, -62191831784611),(11, 11, -92219357175016),(10, 3, -36910278619520),(9, 8, -212574116267086),(8, 2, -106581482887882),(7, 3, -49805000593144),(6, 1, -43923692376528),(5, 3, -82714183872104),(4, 1, -52150988196268),(3, 2, -38452037128750),(2, 1, -20644882300448),(1, 1, -44535072848036),(0, 1, -44300884446890)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,67,[]⟩,⟨3,25,[]⟩]
def batchB002 : List Choice := [⟨5,22,[]⟩,⟨7,6,[]⟩,⟨9,23,[]⟩,⟨11,6,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R05570

namespace NOTTKernel.R05570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05570

namespace NOTTKernel.R05570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05570

namespace NOTTKernel.R05570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05570

namespace NOTTKernel.R05570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05570

namespace NOTTKernel.R05570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05570

namespace NOTTKernel.R05570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R05570

namespace NOTTKernel.R05570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05570
