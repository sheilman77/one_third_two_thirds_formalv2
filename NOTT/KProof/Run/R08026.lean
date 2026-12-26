import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,127,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[117370894770000000,0,7,8],[44131455261500000,7,7,8],[44131455261500000000,25,8,100,943],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,1,-37438538531290,18,0,0,0,4504054617058,0,0,1,1,1,4493953606957,0,1,0,10101010101,2,1,1,4493953606957,0,1,0,10101010101,3,2,1,4483852596856,0,2,2,20202020202,1,20202020202,5,2,1,5580739917381,0,1,1,-2173572620848,7,3,1,5570638907280] ++ [0,2,5,30303030303,3,-3260358931272,15,4,1,5560537897179,0,1,7,40404040404,31,5,1,5550436887078,0,1,15,50505050505,63,6,1,5540335876977,0,1,31,60606060606,127,7,1,5530234866876,0,1,63,70707070707,255,8,1,10101010101,0,1,127,44161070854200,261,3]) ++ ([1,5570638907280,0,1,5,1204011978003,263,4,1,5560537897179,0,2,261,40404040404,7,1214112988104,271,5,1,5550436887078,0,2,263,50505050505,15,1224213998205,287,6,1,5540335876977,0,2,271,60606060606,31,1234315008306,319,7,1,5530234866876,0,2,287,70707070707,63,1244416018407,383,8] ++ [1,5520133856775,0,2,319,80808080808,127,1254517028508,511,9,1,0,0,2,383,49681204710975,255,90909090909]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,255,261,263,271,287,319,383,511],18,511,-37438538531290,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4504054617058,0,41244146266362,[],[0,1,2,3,5,7,15,31,63,127,255,261,263,271,287,319,383,511]⟩] [⟨1,4493953606957,0,41234045256261,[(0, 10101010101)],[1,3,5,7,15,31,63,127,255,261,263,271,287,319,383,511]⟩]) (HAppend.hAppend [⟨2,4493953606957,0,41234045256261,[(0, 10101010101)],[2,3,7,15,31,63,127,255,263,271,287,319,383,511]⟩] [⟨3,4483852596856,0,41213843236059,[(2, 20202020202),(1, 20202020202)],[3,7,15,31,63,127,255,263,271,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5580739917381,0,44504505197634,[(1, -2173572620848)],[5,7,15,31,63,127,255,261,263,271,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5570638907280,0,44474202167331,[(5, 30303030303),(3, -3260358931272)],[7,15,31,63,127,255,263,271,287,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5560537897179,0,44433798126927,[(7, 40404040404)],[15,31,63,127,255,271,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5550436887078,0,44383293076422,[(15, 50505050505)],[31,63,127,255,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,5540335876977,0,44322687015816,[(31, 60606060606)],[63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨9,5530234866876,0,44251979945109,[(63, 70707070707)],[127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨10,10101010101,0,90909090909,[(127, 44161070854200)],[255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,5570638907280,0,49984235014005,[(5, 1204011978003)],[261,263,271,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,5560537897179,0,49943830973601,[(261, 40404040404),(7, 1214112988104)],[263,271,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5550436887078,0,49893325923096,[(263, 50505050505),(15, 1224213998205)],[271,287,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,5540335876977,0,49832719862490,[(271, 60606060606),(31, 1234315008306)],[287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,5530234866876,0,49762012791783,[(287, 70707070707),(63, 1244416018407)],[319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,5520133856775,0,49681204710975,[(319, 80808080808),(127, 1254517028508)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(383, 49681204710975),(255, 90909090909)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,63,127,255,261,263,271,287,319,383]⟩
def initial : Sparse.Cells := [(17, 19, 186924626920027),(16, 16, -620488358981314),(15, 13, -505060185807756),(14, 10, -389046154048340),(13, 7, -272537172793975),(12, 4, -155624151135570),(11, 1, -38397998164034),(10, 3, 12240983253014),(9, 3, -120242229309586),(8, 3, -120454350521707),(7, 3, -120636168703525),(6, 3, -120787683855040),(5, 3, -120908895976252),(4, 1, -39602010142037),(3, 2, -74816471001974),(2, 1, -37428437521189),(1, 1, -37428437521189),(0, 1, -37438538531290)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08026

namespace NOTTKernel.R08026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08026

namespace NOTTKernel.R08026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08026

namespace NOTTKernel.R08026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08026

namespace NOTTKernel.R08026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08026

namespace NOTTKernel.R08026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08026

namespace NOTTKernel.R08026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,127,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08026
