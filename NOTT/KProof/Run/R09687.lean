import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,127,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3780000000000,37807341318888120,[1,1,1,2,1,3,2,5,1,4,9,5,14,14,14,14],[[1202727272727330000000,15],[17181818181801000000000,32,8,100,953,9530,5],[8157020986800000000,1,0],[8157020986800000000,1,1],[8157020986800000000,1,2],[8157020986800000000,1,3],[8157020986800000000,1,4],[8157020986800000000,1,5],[8157020986800000000,1,6],[8157020986800000000,1,7],[8157020986800000000,1,8],[1,33,5,0,36081818181819900000000000],[1,34,5,1,36081818181819900000000000],[1,33,7,0,36081818181819900000000000],[1,34,7,1,12027272727273300000000000],[1,33,15,0,36081818181819900000000000],[1,34,15,1,7216363636363980000000000],[1,33,21,0,36081818181819900000000000],[1,34,21,1,36081818181819900000000000],[1,33,23,0,72163636363639800000000000],[1,34,23,1,18040909090909950000000000],[1,33,31,0,108245454545459700000000000],[1,34,31,1,12027272727273300000000000],[1,33,47,0,36081818181819900000000000],[1,34,47,1,7216363636363980000000000],[1,33,63,0,144327272727279600000000000],[1,34,63,1,10309090909091400000000000],[1,33,127,0,144327272727279600000000000],[1,34,127,1,10309090909091400000000000],[1,33,255,0,144327272727279600000000000],[1,34,255,1,10309090909091400000000000],[1,33,511,0,144327272727279600000000000],[1,34,511,1,10309090909091400000000000]]⟩
def wire : List Int := ([9,7,-1169352070349,16,0,0,0,456487602399,0,0,1,1,0,456271808193,0,1,0,215794206,2,1,0,456271808193,0,1,0,215794206,3,2,1,456056013987,0,2,2,431588412,1,431588412,5,2,1,456056013987,-9545454545455,1,1,431588412,7,3,1,455840219781] ++ ([-3181818181819,2,5,647382618,3,647382618,11,3,1,455840219781,0,1,3,647382618,15,4,1,455624425575,-1909090909091,2,11,863176824,7,863176824,21,3,1,455840219781,-9545454545455,1,5,647382618,23,4,1,455624425575,-4772727272728,2,21,863176824,7,863176824,31,5,1,455408631369,-3181818181819,2] ++ [23,1078971030,15,1078971030,47,5,1,455408631369,-1909090909091,1,15,1078971030,63,6,1,455192837163,-2727272727273,2,47,1294765236,31,1294765236,127,7,1,454977042957,-2727272727273,1,63,1510559442,255,8,1,454761248751,-2727272727273,1,127,1726353648,511,9,1,0,-2727272727273,1,255,4092851238759]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,255,511],16,511,-1169352070349,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,456487602399,0,4100619830175,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,255,511]⟩] (HAppend.hAppend [⟨1,456271808193,0,4100404035969,[(0, 215794206)],[1,3,5,7,11,15,21,23,31,47,63,127,255,511]⟩] [⟨2,456271808193,0,4100404035969,[(0, 215794206)],[2,3,7,11,15,23,31,47,63,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,456056013987,0,4099972447557,[(2, 431588412),(1, 431588412)],[3,7,11,15,23,31,47,63,127,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,456056013987,-9545454545455,4099972447557,[(1, 431588412)],[5,7,15,21,23,31,47,63,127,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,455840219781,-3181818181819,4099325064939,[(5, 647382618),(3, 647382618)],[7,15,23,31,47,63,127,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,455840219781,0,4099325064939,[(3, 647382618)],[11,15,31,47,63,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,455624425575,-1909090909091,4098461888115,[(11, 863176824),(7, 863176824)],[15,31,47,63,127,255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,455840219781,-9545454545455,4099325064939,[(5, 647382618)],[21,23,31,63,127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,455624425575,-4772727272728,4098461888115,[(21, 863176824),(7, 863176824)],[23,31,63,127,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,455408631369,-3181818181819,4097382917085,[(23, 1078971030),(15, 1078971030)],[31,63,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,455408631369,-1909090909091,4097382917085,[(15, 1078971030)],[47,63,127,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,455192837163,-2727272727273,4096088151849,[(47, 1294765236),(31, 1294765236)],[63,127,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,454977042957,-2727272727273,4094577592407,[(63, 1510559442)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,454761248751,-2727272727273,4092851238759,[(127, 1726353648)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨15,0,-2727272727273,0,[(255, 4092851238759)],[511]⟩])))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,255]⟩
def initial : Sparse.Cells := [(15, 14, 2855930455742),(14, 14, -54443986886884),(13, 14, -54468155837956),(12, 14, -54489303670144),(11, 5, -15376030331750),(10, 9, -39131400051702),(9, 4, -23759685604068),(8, 1, -10713511850568),(7, 5, -15381425186900),(6, 2, -2336114610226),(5, 3, -13049626460796),(4, 1, -10714159233186),(3, 2, -2337409375462),(2, 1, -1169136276143),(1, 1, -1169136276143),(0, 1, -1169352070349)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,49,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,13,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09687

namespace NOTTKernel.R09687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09687

namespace NOTTKernel.R09687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09687

namespace NOTTKernel.R09687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09687

namespace NOTTKernel.R09687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09687

namespace NOTTKernel.R09687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09687

namespace NOTTKernel.R09687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,127,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09687
