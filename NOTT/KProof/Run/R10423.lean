import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,31,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029264645556,[],[[250000000000000000,2,6,7],[25000000000000000000,32,8,200,1849,9245,3],[32516272840000000,1,0],[32516272840000000,1,1],[32516272840000000,1,2],[32516272840000000,1,3],[32516272840000000,1,4],[32516272840000000,1,5],[32516272840000000,1,6],[32516272840000000,1,7],[32516272840000000,1,8]]⟩
def wire : List Int := (([9,7,-43087873155766,17,0,0,0,5029264645556,0,0,1,1,0,5026013018272,0,1,0,3251627284,2,1,0,5026013018272,0,1,0,3251627284,3,2,1,5022761390988,0,2,2,6503254568,1,6503254568,5,2,1,5022761390988,0,1,1,6503254568,7,3,1,5019509763704] ++ [0,2,5,9754881852,3,9754881852,15,4,1,5016258136420,0,1,7,13006509136,23,4,1,5016258136420,0,1,7,13006509136,31,5,1,5013006509136,0,2,23,16258136420,15,16258136420,47,5,1,5013006509136,0,1,15,16258136420,63,6,1,5009754881852,0,2,47,19509763704]) ++ ([31,19509763704,111,6,1,9754881852,0,1,47,30019509763704,127,7,1,6503254568,0,2,111,22761390988,63,35022761390988,159,6,1,10009754881852,0,1,31,-29980490236296,191,7,1,10006503254568,0,2,159,22761390988,63,-34977238609012,255,8,1,5003251627284,0,2,191,40026013018272,127,-39973986981728] ++ [511,9,1,0,0,1,255,45029264645556]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,159,191,255,511],17,511,-43087873155766,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5029264645556,0,35146323227780,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,159,191,255,511]⟩] (HAppend.hAppend [⟨1,5026013018272,0,35143071600496,[(0, 3251627284)],[1,3,5,7,15,23,31,47,63,111,127,159,191,255,511]⟩] [⟨2,5026013018272,0,35143071600496,[(0, 3251627284)],[2,3,7,15,23,31,47,63,111,127,159,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5022761390988,0,35136568345928,[(2, 6503254568),(1, 6503254568)],[3,7,15,23,31,47,63,111,127,159,191,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5022761390988,0,35136568345928,[(1, 6503254568)],[5,7,15,23,31,47,63,111,127,159,191,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5019509763704,0,35126813464076,[(5, 9754881852),(3, 9754881852)],[7,15,23,31,47,63,111,127,159,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,5016258136420,0,35113806954940,[(7, 13006509136)],[15,31,47,63,111,127,159,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5016258136420,0,40113806954940,[(7, 13006509136)],[23,31,63,127,159,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,5013006509136,0,40097548818520,[(23, 16258136420),(15, 16258136420)],[31,63,127,159,191,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,5013006509136,0,35097548818520,[(15, 16258136420)],[47,63,111,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5009754881852,0,40078039054816,[(47, 19509763704),(31, 19509763704)],[63,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨11,9754881852,0,5078039054816,[(47, 30019509763704)],[111,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,6503254568,0,5055277663828,[(111, 22761390988),(63, 35022761390988)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,10009754881852,0,85078039054816,[(31, -29980490236296)],[159,191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,10006503254568,0,85055277663828,[(159, 22761390988),(63, -34977238609012)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,5003251627284,0,45029264645556,[(191, 40026013018272),(127, -39973986981728)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨16,0,0,0,[(255, 45029264645556)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,111,127,159,191,255]⟩
def initial : Sparse.Cells := [(16, 27, 85578151944378),(15, 27, -1130211993485634),(14, 15, -1139952413877210),(13, 6, -438117533896812),(12, 12, -110961931101768),(11, 3, -39058766948406),(10, 9, -387176300845218),(9, 3, -129117296239518),(8, 6, -258234592479036),(7, 3, -129166070648778),(6, 3, -129166070648778),(5, 3, -129205090176186),(4, 1, -43078118273914),(3, 2, -86156236547828),(2, 1, -43084621528482),(1, 1, -43084621528482),(0, 1, -43087873155766)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,11,[]⟩,⟨5,11,[]⟩,⟨7,10,[]⟩,⟨15,8,[]⟩,⟨23,4,[]⟩,⟨31,3,[]⟩,⟨47,6,[]⟩,⟨63,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10423

namespace NOTTKernel.R10423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10423

namespace NOTTKernel.R10423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10423

namespace NOTTKernel.R10423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10423

namespace NOTTKernel.R10423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10423

namespace NOTTKernel.R10423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10423

namespace NOTTKernel.R10423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,31,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10423
