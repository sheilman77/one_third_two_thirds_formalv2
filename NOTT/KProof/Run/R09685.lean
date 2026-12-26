import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,127,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3780000000000,37814681930058180,[1,1,1,2,1,3,2,5,1,4,9,5,14,14,14,14,28,42],[[1161658536585372000000,15],[14751219512194200000,8,7,8],[14751219512194200000000,32,8,100,953,9530,5],[16313255620200000000,1,0],[16313255620200000000,1,1],[16313255620200000000,1,2],[16313255620200000000,1,3],[16313255620200000000,1,4],[16313255620200000000,1,5],[16313255620200000000,1,6],[16313255620200000000,1,7],[16313255620200000000,1,8],[1,33,5,0,34849756097561160000000000],[1,34,5,1,34849756097561160000000000],[1,33,7,0,34849756097561160000000000],[1,34,7,1,11616585365853720000000000],[1,33,15,0,34849756097561160000000000],[1,34,15,1,6969951219512232000000000],[1,33,21,0,34849756097561160000000000],[1,34,21,1,34849756097561160000000000],[1,33,23,0,69699512195122320000000000],[1,34,23,1,17424878048780580000000000],[1,33,31,0,104549268292683480000000000],[1,34,31,1,11616585365853720000000000],[1,33,47,0,34849756097561160000000000],[1,34,47,1,6969951219512232000000000],[1,33,63,0,139399024390244640000000000],[1,34,63,1,9957073170731760000000000],[1,33,127,0,139399024390244640000000000],[1,34,127,1,9957073170731760000000000],[1,33,255,0,139399024390244640000000000],[1,34,255,1,9957073170731760000000000],[1,33,319,0,139399024390244640000000000],[1,34,319,1,9957073170731760000000000],[1,33,383,0,278798048780489280000000000],[1,34,383,1,9957073170731760000000000],[1,33,511,0,418197073170733920000000000],[1,34,511,1,9957073170731760000000000]]⟩
def wire : List Int := (([9,7,-223463915553,18,0,0,0,394128010920,0,0,1,1,0,393696443311,0,1,0,431567609,2,1,0,393696443311,0,1,0,431567609,3,2,1,393264875702,0,2,2,863135218,1,863135218,5,2,1,393264875702,-9219512195122,1,1,863135218,7,3,1,392833308093] ++ [-3073170731708,2,5,1294702827,3,1294702827,11,3,1,392833308093,0,1,3,1294702827,15,4,1,392401740484,-1843902439025,2,11,1726270436,7,1726270436,21,3,1,392833308093,-9219512195122,1,5,1294702827,23,4,1,392401740484,-4609756097561,2,21,1726270436,7,1726270436,31,5,1,391970172875,-3073170731708,2]) ++ ([23,2157838045,15,2157838045,47,5,1,391970172875,-1843902439025,1,15,2157838045,63,6,1,391538605266,-2634146341464,2,47,2589405654,31,2589405654,127,7,1,391107037657,-2634146341464,1,63,3020973263,255,8,1,431567609,-2634146341464,1,127,3125403760384,319,7,1,391107037657,-2634146341464,1,63,3020973263,383,8] ++ [1,390675470048,-2634146341464,2,319,3452540872,127,3452540872,511,9,1,0,-2634146341464,2,383,3516079230432,255,3884108481]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,255,319,383,511],18,511,-223463915553,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,394128010920,0,3141371761917,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,255,319,383,511]⟩] [⟨1,393696443311,0,3140940194308,[(0, 431567609)],[1,3,5,7,11,15,21,23,31,47,63,127,255,319,383,511]⟩]) (HAppend.hAppend [⟨2,393696443311,0,3140940194308,[(0, 431567609)],[2,3,7,11,15,23,31,47,63,127,255,319,383,511]⟩] [⟨3,393264875702,0,3140077059090,[(2, 863135218),(1, 863135218)],[3,7,11,15,23,31,47,63,127,255,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,393264875702,-9219512195122,3140077059090,[(1, 863135218)],[5,7,15,21,23,31,47,63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,392833308093,-3073170731708,3138782356263,[(5, 1294702827),(3, 1294702827)],[7,15,23,31,47,63,127,255,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,392833308093,0,3138782356263,[(3, 1294702827)],[11,15,31,47,63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,392401740484,-1843902439025,3137056085827,[(11, 1726270436),(7, 1726270436)],[15,31,47,63,127,255,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,392833308093,-9219512195122,3138782356263,[(5, 1294702827)],[21,23,31,63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,392401740484,-4609756097561,3137056085827,[(21, 1726270436),(7, 1726270436)],[23,31,63,127,255,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,391970172875,-3073170731708,3134898247782,[(23, 2157838045),(15, 2157838045)],[31,63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,391970172875,-1843902439025,3134898247782,[(15, 2157838045)],[47,63,127,255,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,391538605266,-2634146341464,3132308842128,[(47, 2589405654),(31, 2589405654)],[63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,391107037657,-2634146341464,3129287868865,[(63, 3020973263)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,431567609,-2634146341464,3884108481,[(127, 3125403760384)],[255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,391107037657,-2634146341464,3519531771304,[(63, 3020973263)],[319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,390675470048,-2634146341464,3516079230432,[(319, 3452540872),(127, 3452540872)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,-2634146341464,0,[(383, 3516079230432),(255, 3884108481)],[511]⟩])))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,255,319,383]⟩
def initial : Sparse.Cells := [(17, 42, 22844812474092),(16, 28, -79578067046604),(15, 14, -39837369095510),(14, 14, 3918283549866),(13, 14, -39837369095510),(12, 14, -39879662721192),(11, 5, -10304464202215),(10, 9, -29611450198134),(9, 4, -19315617348096),(8, 1, -9440386705021),(7, 5, -10315253392440),(6, 2, -441749019798),(5, 3, -9882135724821),(4, 1, -9441681407848),(3, 2, -444338425452),(2, 1, -223032347944),(1, 1, -223032347944),(0, 1, -223463915553)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,53,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,17,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09685

namespace NOTTKernel.R09685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09685

namespace NOTTKernel.R09685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09685

namespace NOTTKernel.R09685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09685

namespace NOTTKernel.R09685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09685

namespace NOTTKernel.R09685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09685

namespace NOTTKernel.R09685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,127,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09685
