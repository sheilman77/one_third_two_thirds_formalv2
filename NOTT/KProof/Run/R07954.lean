import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,127,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[54030922913700000,0,7,8],[49417373985910000,8,7,8],[451795337227200000,6,8],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,3,-34489205192938,24,0,0,0,4608862463180,0,0,1,1,1,5018931116701,0,1,0,-410068653521,2,1,1,4598761453079,0,1,0,10101010101,3,2,1,5008830106600,0,2,2,-820137307042,1,20202020202,5,2,1,5008830106600,0,1,1,20202020202,7,3,1,4998729096499] ++ [0,2,5,30303030303,3,30303030303,15,4,1,4988628086398,0,1,7,40404040404,31,5,1,4978527076297,0,1,15,50505050505,47,5,1,4978527076297,0,1,15,50505050505,63,6,1,4968426066196,0,2,47,60606060606,31,60606060606,95,6,1,4968426066196,0,1,31,60606060606]) ++ ([127,7,1,4958325056095,0,2,95,70707070707,63,70707070707,255,8,1,6486647403,0,1,127,39614707269536,257,2,1,5012444469298,0,1,1,553282523943,259,3,1,5002343459197,0,2,257,30303030303,3,559769171346,261,3,1,5002343459197,0,2,257,30303030303,5,559769171346,263,4] ++ ([1,4992242449096,0,3,261,40404040404,259,40404040404,7,566255818749,271,5,1,4982141438995,0,2,263,50505050505,15,572742466152,287,6,1,4972040428894,0,2,271,60606060606,31,579229113555,303,6,1,4972040428894,0,2,271,60606060606,47,579229113555,319,7,1,4961939418793,0,3,303,70707070707] ++ [287,70707070707,63,585715760958,351,7,1,4961939418793,0,2,287,70707070707,95,585715760958,383,8,1,4951838408692,0,3,351,80808080808,319,80808080808,127,592202408361,511,9,1,0,0,2,383,44566545678228,255,58379826627])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,255,257,259,261,263,271,287,303,319,351,383,511],24,511,-34489205192938,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4608862463180,0,39115576051747,[],[0,1,2,3,5,7,15,31,47,63,95,127,255,257,259,261,263,271,287,303,319,351,383,511]⟩] [⟨1,5018931116701,0,39945814368890,[(0, -410068653521)],[1,3,5,7,15,31,47,63,95,127,255,257,259,261,263,271,287,303,319,351,383,511]⟩]) (HAppend.hAppend [⟨2,4598761453079,0,39105475041646,[(0, 10101010101)],[2,3,7,15,31,47,63,95,127,255,259,263,271,287,303,319,351,383,511]⟩] (HAppend.hAppend [⟨3,5008830106600,0,39925612348688,[(2, -820137307042),(1, 20202020202)],[3,7,15,31,47,63,95,127,255,259,263,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5008830106600,0,39925612348688,[(1, 20202020202)],[5,7,15,31,47,63,95,127,255,261,263,271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4998729096499,0,39895309318385,[(5, 30303030303),(3, 30303030303)],[7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,4988628086398,0,39854905277981,[(7, 40404040404)],[15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4978527076297,0,39804400227476,[(15, 50505050505)],[31,63,95,127,255,287,319,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,4978527076297,0,39804400227476,[(15, 50505050505)],[47,63,127,255,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,4968426066196,0,39743794166870,[(47, 60606060606),(31, 60606060606)],[63,127,255,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,4968426066196,0,39743794166870,[(31, 60606060606)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨11,4958325056095,0,39673087096163,[(95, 70707070707),(63, 70707070707)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,6486647403,0,58379826627,[(127, 39614707269536)],[255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,5012444469298,0,44899879011561,[(1, 553282523943)],[257,259,261,263,271,287,303,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,5002343459197,0,44869575981258,[(257, 30303030303),(3, 559769171346)],[259,263,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,5002343459197,0,44869575981258,[(257, 30303030303),(5, 559769171346)],[261,263,271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,4992242449096,0,44829171940854,[(261, 40404040404),(259, 40404040404),(7, 566255818749)],[263,271,287,303,319,351,383,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4982141438995,0,44778666890349,[(263, 50505050505),(15, 572742466152)],[271,287,303,319,351,383,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,4972040428894,0,44718060829743,[(271, 60606060606),(31, 579229113555)],[287,319,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,4972040428894,0,44718060829743,[(271, 60606060606),(47, 579229113555)],[303,319,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,4961939418793,0,44647353759036,[(303, 70707070707),(287, 70707070707),(63, 585715760958)],[319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,4961939418793,0,44647353759036,[(287, 70707070707),(95, 585715760958)],[351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,4951838408692,0,44566545678228,[(351, 80808080808),(319, 80808080808),(127, 592202408361)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨23,0,0,0,[(383, 44566545678228),(255, 58379826627)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,255,257,259,261,263,271,287,303,319,351,383]⟩
def initial : Sparse.Cells := [(23, 69, 669145448558595),(22, 60, -2049005647846098),(21, 17, -581852417829367),(20, 34, -1163704835658734),(19, 14, -480087533505200),(18, 14, -480087533505200),(17, 11, -377798138733774),(16, 8, -275075142605998),(15, 2, -68634990947124),(14, 3, -103374463265657),(13, 1, -34345991322516),(12, 9, 43632937271370),(11, 9, -312899428154454),(10, 3, -104511930596939),(9, 6, -209023861193878),(8, 3, -104693748778757),(7, 3, -104693748778757),(6, 3, -104845263930272),(5, 3, -104966476051484),(4, 1, -34879071826257),(3, 2, -70178313316136),(2, 1, -34479104182837),(1, 1, -34899273846459),(0, 1, -34489205192938)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨257,0,[]⟩,⟨259,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07954

namespace NOTTKernel.R07954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07954

namespace NOTTKernel.R07954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07954

namespace NOTTKernel.R07954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07954

namespace NOTTKernel.R07954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07954

namespace NOTTKernel.R07954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07954

namespace NOTTKernel.R07954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,127,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07954
