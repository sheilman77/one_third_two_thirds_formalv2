import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009876014101,[],[[185387635226800000,4,5,6],[23990362898710000,7,6,7],[26067529121850000,7,7,8],[157016722283850000000,26,8,20,177],[10973349000000000,1,0],[10973349000000000,1,1],[10973349000000000,1,2],[10973349000000000,1,3],[10973349000000000,1,4],[10973349000000000,1,5],[10973349000000000,1,6],[10973349000000000,1,7],[10973349000000000,1,8]]⟩
def wire : List Int := (([9,1,-25466120117866,24,0,0,0,3150210459773,0,0,1,1,1,3149113124873,0,1,0,1097334900,2,1,1,3149113124873,0,1,0,1097334900,3,2,1,3148015789973,0,2,2,2194669800,1,2194669800,5,2,1,3148015789973,0,1,1,2194669800,7,3,1,3146918455073] ++ [0,2,5,3292004700,3,3292004700,15,4,1,3280783318619,0,1,7,-535459454184,31,5,1,4658837088337,0,1,15,-6890268848590,47,5,1,1290847433006,0,1,15,9949679428065,63,6,1,2668901202724,0,2,47,-8268322618308,31,11939615313678,95,6,1,3381337147542,0,1,31,7664999644770]) ++ ([127,7,1,1391401261929,0,2,95,13929551199291,63,8942499585565,159,6,1,3802114694800,0,1,31,5140334361222,191,7,1,1812178809187,0,2,159,13929551199291,63,5997056754759,223,7,1,2524614754005,0,2,159,8942499585565,95,5997056754759,255,8,1,534678868392,0,3,223,15919487084904,191,10219999526360] ++ ([127,6853779148296,287,6,1,4124158219945,0,1,31,3208073210352,319,7,1,2134222334332,0,2,287,13929551199291,63,3742752078744,351,7,1,2846658279150,0,2,287,8942499585565,95,3742752078744,383,8,1,856722393537,0,3,351,15919487084904,319,10219999526360,127,4277430947136,415,7,1,3267435826408,0,2] ++ [287,5997056754759,159,3742752078744,447,8,1,1277499940795,0,3,415,15919487084904,319,6853779148296,191,4277430947136,479,8,1,1989935885613,0,3,415,10219999526360,351,6853779148296,223,4277430947136,511,9,1,0,0,4,479,17909422970517,447,11497499467155,383,7710501541833,255,4812109815528])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511],24,511,-25466120117866,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3150210459773,0,21760869914362,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] [⟨1,3149113124873,0,21759772579462,[(0, 1097334900)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,3149113124873,0,21759772579462,[(0, 1097334900)],[2,3,7,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨3,3148015789973,0,21757577909662,[(2, 2194669800),(1, 2194669800)],[3,7,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3148015789973,0,21757577909662,[(1, 2194669800)],[5,7,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3146918455073,0,21754285904962,[(5, 3292004700),(3, 3292004700)],[7,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,3280783318619,0,22289745359146,[(7, -535459454184)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4658837088337,0,32548003863067,[(15, -6890268848590)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,1290847433006,0,12340065931081,[(15, 9949679428065)],[47,63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,2668901202724,0,20608388549389,[(47, -8268322618308),(31, 11939615313678)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,3381337147542,0,25595440163115,[(31, 7664999644770)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨11,1391401261929,0,11665888963824,[(95, 13929551199291),(63, 8942499585565)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,3802114694800,0,28961660541179,[(31, 5140334361222)],[159,191,223,255,415,447,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,1812178809187,0,15032109341888,[(159, 13929551199291),(63, 5997056754759)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,2524614754005,0,20731596900432,[(159, 8942499585565),(95, 5997056754759)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,534678868392,0,4812109815528,[(223, 15919487084904),(191, 10219999526360),(127, 6853779148296)],[255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,4124158219945,0,31860052267484,[(31, 3208073210352)],[287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,2134222334332,0,17930501068193,[(287, 13929551199291),(63, 3742752078744)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,2846658279150,0,23629988626737,[(287, 8942499585565),(95, 3742752078744)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,856722393537,0,7710501541833,[(351, 15919487084904),(319, 10219999526360),(127, 4277430947136)],[383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,3267435826408,0,27416986552059,[(287, 5997056754759),(159, 3742752078744)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,1277499940795,0,11497499467155,[(415, 15919487084904),(319, 6853779148296),(191, 4277430947136)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,1989935885613,0,17909422970517,[(415, 10219999526360),(351, 6853779148296),(223, 4277430947136)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(479, 17909422970517),(447, 11497499467155),(383, 7710501541833),(255, 4812109815528)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(23, 90, 94709265732882),(22, 18, -255653207859096),(21, 24, -249155054542581),(20, 6, -143046937252209),(19, 24, -177202093961463),(18, 6, -126636612909147),(17, 9, -160564271083692),(16, 3, -89031573602664),(15, 24, -122132651161668),(14, 6, -114076915428492),(13, 9, -141241659574992),(12, 3, -83234790150054),(11, 9, -115995006739512),(10, 3, -75660794299410),(9, 6, -135777863551365),(8, 3, -48135948403755),(7, 3, -98655793233720),(6, 3, -77984986687950),(5, 3, -76378608325398),(4, 1, -25462828113166),(3, 2, -50925656226332),(2, 1, -25465022782966),(1, 1, -25465022782966),(0, 1, -25466120117866)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,6,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,4,[]⟩,⟨7,3,[]⟩,⟨15,2,[]⟩,⟨31,0,[]⟩,⟨47,3,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07930

namespace NOTTKernel.R07930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07930

namespace NOTTKernel.R07930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07930

namespace NOTTKernel.R07930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07930

namespace NOTTKernel.R07930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07930

namespace NOTTKernel.R07930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07930

namespace NOTTKernel.R07930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07930
