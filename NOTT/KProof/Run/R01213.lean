import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01213
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,159],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10067239839709,[],[[50000000000000000,7,6,7],[2276041800443000000000,5,7,8],[136197909977850000000,26,8,20,177],[74710933010000000,1,0],[74710933010000000,1,1],[74710933010000000,1,2],[74710933010000000,1,3],[74710933010000000,1,4],[74710933010000000,1,5],[74710933010000000,1,6],[74710933010000000,1,7],[74710933010000000,1,8]]⟩
def wire : List Int := (([9,4,-22868925456696,26,0,0,0,2791198039266,0,0,1,1,1,2783726945965,0,1,0,7471093301,2,1,1,2783726945965,0,1,0,7471093301,3,2,1,2776255852664,0,2,2,14942186602,1,14942186602,5,2,1,2776255852664,0,1,1,14942186602,7,3,1,2768784759363] ++ ([0,2,5,22413279903,3,22413279903,9,2,1,2776255852664,0,1,1,14942186602,11,3,1,2768784759363,0,2,9,22413279903,3,22413279903,13,3,1,2768784759363,0,2,9,22413279903,5,22413279903,15,4,1,2761313666062,0,3,13,29884373204,11,29884373204,7,29884373204,23,4] ++ [1,2761313666062,0,1,7,29884373204,31,5,1,6272634373204,0,2,23,-17556603535710,15,-17556603535710,39,4,1,2761313666062,0,1,7,29884373204,47,5,1,2753842572761,0,2,39,37355466505,15,37355466505,55,5,1,2753842572761,0,2,39,37355466505,23,37355466505,63,6,1,6265163279903])) ++ ([0,3,55,-21067924242852,47,-21067924242852,31,44826559806,95,6,1,22413279903,0,1,31,37501326559806,127,7,1,14942186602,0,2,95,52297653107,63,43751547653107,159,6,1,6713079679017,0,1,31,-2642671834878,191,7,1,6705608585716,0,2,159,52297653107,63,-3083117140691,223,7,1,462858585716] ++ ([0,2,159,43751547653107,95,-3083117140691,255,8,1,455387492415,0,3,223,59768746408,191,50001768746408,127,-3523562446504,415,7,1,6257692186602,0,1,159,3187712446905,447,8,1,6250221093301,0,2,415,59768746408,191,3643099939320,479,8,1,7471093301,0,2,415,50001768746408,223,3643099939320,511,9] ++ [1,0,0,3,479,67239839709,447,56251989839709,255,4098487431735])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,415,447,479,511],26,511,-22868925456696,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2791198039266,0,20646656595444,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2783726945965,0,20639185502143,[(0, 7471093301)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,415,447,479,511]⟩] [⟨2,2783726945965,0,20639185502143,[(0, 7471093301)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,2776255852664,0,20624243315541,[(2, 14942186602),(1, 14942186602)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2776255852664,0,20624243315541,[(1, 14942186602)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2768784759363,0,20601830035638,[(5, 22413279903),(3, 22413279903)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2776255852664,0,20624243315541,[(1, 14942186602)],[9,11,13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2768784759363,0,20601830035638,[(9, 22413279903),(3, 22413279903)],[11,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2768784759363,0,20601830035638,[(9, 22413279903),(5, 22413279903)],[13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2761313666062,0,20571945662434,[(13, 29884373204),(11, 29884373204),(7, 29884373204)],[15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2761313666062,0,20571945662434,[(7, 29884373204)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6272634373204,0,38128549198144,[(23, -17556603535710),(15, -17556603535710)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,2761313666062,0,23295903861991,[(7, 29884373204)],[39,47,55,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2753842572761,0,23258548395486,[(39, 37355466505),(15, 37355466505)],[47,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,2753842572761,0,23258548395486,[(39, 37355466505),(23, 37355466505)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,6265163279903,0,44326472638338,[(55, -21067924242852),(47, -21067924242852),(31, 44826559806)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,22413279903,0,627222638338,[(31, 37501326559806)],[95,127,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,14942186602,0,574924985231,[(95, 52297653107),(63, 43751547653107)],[127,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨18,6713079679017,0,47461887432136,[(31, -2642671834878)],[159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,6705608585716,0,54100256178143,[(159, 52297653107),(63, -3083117140691)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,462858585716,0,3710339779029,[(159, 43751547653107),(95, -3083117140691)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,455387492415,0,4098487431735,[(223, 59768746408),(191, 50001768746408),(127, -3523562446504)],[255,511]⟩] (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨22,6257692186602,0,50069008586117,[(159, 3187712446905)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,6250221093301,0,56251989839709,[(415, 59768746408),(191, 3643099939320)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,7471093301,0,67239839709,[(415, 50001768746408),(223, 3643099939320)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(479, 67239839709),(447, 56251989839709),(255, 4098487431735)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(25, 183, 1333722638475261),(24, 33, 135384043258541),(23, 50, -2042192815265327),(22, 11, -437863551921059),(21, 100, 15864260612700),(20, 22, -56920059695928),(19, 39, -1747067617188236),(18, 11, -472928388837014),(17, 39, 5886979379632),(16, 11, -31344406495490),(15, 28, -1188387222596051),(14, 6, -136541154343086),(13, 11, -250325449628991),(12, 3, -68382643571058),(11, 11, -443858998653356),(10, 3, -68382643571058),(9, 8, -182353716189488),(8, 2, -45648197793780),(7, 3, -68472296690670),(6, 1, -22846512176793),(5, 3, -68472296690670),(4, 1, -22846512176793),(3, 2, -45693024353586),(2, 1, -22861454363395),(1, 1, -22861454363395),(0, 1, -22868925456696)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,8,[1,2]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01213

namespace NOTTKernel.R01213
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01213

namespace NOTTKernel.R01213
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01213

namespace NOTTKernel.R01213
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01213

namespace NOTTKernel.R01213
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01213

namespace NOTTKernel.R01213
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01213

namespace NOTTKernel.R01213
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,159],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01213
