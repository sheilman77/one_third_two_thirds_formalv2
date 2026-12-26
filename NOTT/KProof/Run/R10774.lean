import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10774
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,127,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10059340889755,[],[[52239946508740000,7,7,8],[477600534912600000,6,8],[65934321950000000,1,0],[65934321950000000,1,1],[65934321950000000,1,2],[65934321950000000,1,3],[65934321950000000,1,4],[65934321950000000,1,5],[65934321950000000,1,6],[65934321950000000,1,7],[65934321950000000,1,8]]⟩
def wire : List Int := (([9,7,-46430738711752,18,0,0,0,4835346238879,0,0,1,1,0,4828752806684,0,1,0,6593432195,2,1,0,4828752806684,0,1,0,6593432195,3,2,1,6564751742433,0,2,2,-3471997871498,1,-3471997871498,5,2,1,4822159374489,0,1,1,13186864390,7,3,1,6558158310238] ++ [0,2,5,-5207996807247,3,19780296585,15,4,1,6551564878043,0,1,7,26373728780,31,5,1,6544971445848,0,1,15,32967160975,63,6,1,6538378013653,0,1,31,39560593170,127,7,1,6531784581458,0,1,63,46154025365,255,8,1,2772627915,0,1,127,52232095628344,259,3]) ++ ([1,6561979114518,0,1,3,8317883745,263,4,1,6555385682323,0,2,259,26373728780,7,11090511660,271,5,1,6548792250128,0,2,263,32967160975,15,13863139575,287,6,1,6542198817933,0,2,271,39560593170,31,16635767490,319,7,1,6535605385738,0,2,287,46154025365,63,19408395405,383,8] ++ [1,6529011953543,0,2,319,52747457560,127,22181023320,511,9,1,0,0,2,383,58761107581887,255,24953651235]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,255,259,263,271,287,319,383,511],18,511,-46430738711752,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4835346238879,0,47213888277207,[],[0,1,2,3,5,7,15,31,63,127,255,259,263,271,287,319,383,511]⟩] [⟨1,4828752806684,0,47207294845012,[(0, 6593432195)],[1,3,5,7,15,31,63,127,255,259,263,271,287,319,383,511]⟩]) (HAppend.hAppend [⟨2,4828752806684,0,48949887212956,[(0, 6593432195)],[2,3,7,15,31,63,127,255,259,263,271,287,319,383,511]⟩] [⟨3,6564751742433,0,52421885084454,[(2, -3471997871498),(1, -3471997871498)],[3,7,15,31,63,127,255,259,263,271,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4822159374489,0,47194107980622,[(1, 13186864390)],[5,7,15,31,63,127,255,263,271,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6558158310238,0,52402104787869,[(5, -5207996807247),(3, 19780296585)],[7,15,31,63,127,255,263,271,287,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6551564878043,0,52375731059089,[(7, 26373728780)],[15,31,63,127,255,271,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6544971445848,0,52342763898114,[(15, 32967160975)],[31,63,127,255,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,6538378013653,0,52303203304944,[(31, 39560593170)],[63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨9,6531784581458,0,52257049279579,[(63, 46154025365)],[127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨10,2772627915,0,24953651235,[(127, 52232095628344)],[255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,6561979114518,0,58958910547737,[(3, 8317883745)],[259,263,271,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,6555385682323,0,58932536818957,[(259, 26373728780),(7, 11090511660)],[263,271,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,6548792250128,0,58899569657982,[(263, 32967160975),(15, 13863139575)],[271,287,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,6542198817933,0,58860009064812,[(271, 39560593170),(31, 16635767490)],[287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,6535605385738,0,58813855039447,[(287, 46154025365),(63, 19408395405)],[319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,6529011953543,0,58761107581887,[(319, 52747457560),(127, 22181023320)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(383, 58761107581887),(255, 24953651235)],[511]⟩])))))).toArray,[3,5,7,15,31,63,127,255,259,263,271,287,319,383]⟩
def initial : Sparse.Cells := [(17, 20, 151158185167192),(16, 17, -853615277157140),(15, 14, -703483770226456),(14, 11, -552974713209107),(13, 8, -402147446994848),(12, 5, -251061312473434),(11, 2, -99775650534620),(10, 3, 5759772478548),(9, 3, -150936514406484),(8, 3, -151074976482579),(7, 3, -151193658262089),(6, 3, -151292559745014),(5, 3, -151371680931354),(4, 1, -46410958415167),(3, 2, -99792286302110),(2, 1, -46424145279557),(1, 1, -46424145279557),(0, 1, -46430738711752)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10774

namespace NOTTKernel.R10774
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10774

namespace NOTTKernel.R10774
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10774

namespace NOTTKernel.R10774
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10774

namespace NOTTKernel.R10774
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10774

namespace NOTTKernel.R10774
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10774

namespace NOTTKernel.R10774
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,127,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10774
