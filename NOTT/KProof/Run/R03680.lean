import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03680
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,11,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057649603273,[],[[49226946077450000,7,4,5],[1618169849200000000,1,6],[26643653073230000000,1,7],[2265535500831000000000,5,5,7],[72062004090000000,1,0],[72062004090000000,1,1],[72062004090000000,1,2],[72062004090000000,1,3],[72062004090000000,1,4],[72062004090000000,1,5]]⟩
def wire : List Int := (([8,2,-24861386375889,28,0,0,0,2869419494696,0,0,1,1,0,2862213294287,0,1,0,7206200409,2,1,1,6351284539874,0,1,0,-3481865045178,3,2,1,6344078339465,0,2,2,14412400818,1,-6963730090356,5,2,1,2855007093878,0,1,1,14412400818,7,3,1,6336872139056] ++ ([0,2,5,-10445595135534,3,21618601227,9,2,1,2855007093878,0,1,1,14412400818,11,3,1,6336872139056,0,2,9,-10445595135534,3,21618601227,13,3,1,2847800893469,0,2,9,21618601227,5,21618601227,15,4,1,6329665938647,0,3,13,-13927460180712,11,28824801636,7,28824801636,23,4] ++ [1,183435586147,0,1,7,24613746211636,31,5,1,176229385738,0,2,23,36031002045,15,30767182764545,34,2,1,6735701945548,0,1,2,-768834811348,35,3,1,6728495745139,0,2,34,21618601227,3,-1153252217022,39,4,1,6721289544730,0,2,35,28824801636,7,-1537669622696,43,4,1,6721289544730])) ++ ([0,2,35,28824801636,11,-1537669622696,47,5,1,6714083344321,0,3,43,36031002045,39,36031002045,15,-1922087028370,55,5,1,567852991821,0,2,39,30767182764545,23,-1922087028370,63,6,1,560646791412,0,3,55,43237202454,47,36920619317454,31,-2306504434044,75,4,1,6175055154136,0,1,11,647267939680] ++ ([79,5,1,6167848953727,0,2,75,36031002045,15,809084924600,95,6,1,14412400818,0,2,79,36920619317454,31,970901909520,107,5,1,6559472559810,0,2,75,-1922087028370,43,809084924600,111,6,1,6552266359401,0,3,107,43237202454,79,-2306504434044,47,970901909520,127,7,1,398829806492,0,3] ++ [111,43074055870363,95,-2690921839718,63,1132718894440,183,6,1,169023185329,0,1,55,2392978838952,191,7,1,161816984920,0,2,183,50443402863,63,2791808645444,255,8,1,0,0,2,191,1294535879360,127,3190638451936])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,183,191,255],28,255,-24861386375889,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2869419494696,0,15696419201112,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,183,191,255]⟩] (HAppend.hAppend [⟨1,2862213294287,0,15689213000703,[(0, 7206200409)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,183,191,255]⟩] [⟨2,6351284539874,0,26156426737464,[(0, -3481865045178)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,183,191,255]⟩])) (HAppend.hAppend [⟨3,6344078339465,0,26142014336646,[(2, 14412400818),(1, -6963730090356)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2855007093878,0,15674800599885,[(1, 14412400818)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6336872139056,0,26120395735419,[(5, -10445595135534),(3, 21618601227)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2855007093878,0,18331959706798,[(1, 14412400818)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6336872139056,0,32266626087919,[(9, -10445595135534),(3, 21618601227)],[11,15,31,43,47,63,75,79,95,107,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2847800893469,0,18310341105571,[(9, 21618601227),(5, 21618601227)],[13,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6329665938647,0,32237801286283,[(13, -13927460180712),(11, 28824801636),(7, 28824801636)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,183435586147,0,1506649523783,[(7, 24613746211636)],[23,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,176229385738,0,1470618521738,[(23, 36031002045),(15, 30767182764545)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,6735701945548,0,34555584288583,[(2, -768834811348)],[34,35,39,43,47,55,63,107,111,127,183,191,255]⟩] [⟨13,6728495745139,0,34533965687356,[(34, 21618601227),(3, -1153252217022)],[35,39,43,47,55,63,107,111,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,6721289544730,0,34505140885720,[(35, 28824801636),(7, -1537669622696)],[39,47,55,63,111,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,6721289544730,0,41042994844303,[(35, 28824801636),(11, -1537669622696)],[43,47,63,107,111,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,6714083344321,0,41006963842258,[(43, 36031002045),(39, 36031002045),(15, -1922087028370)],[47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,567852991821,0,3737958121175,[(39, 30767182764545),(23, -1922087028370)],[55,63,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,560646791412,0,4086344524804,[(55, 43237202454),(47, 36920619317454),(31, -2306504434044)],[63,127,191,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6175055154136,0,37456366931717,[(11, 647267939680)],[75,79,95,107,111,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨20,6167848953727,0,37420335929672,[(75, 36031002045),(15, 809084924600)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,14412400818,0,499716612218,[(79, 36920619317454),(31, 970901909520)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨22,6559472559810,0,46307931524753,[(75, -1922087028370),(43, 809084924600)],[107,111,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,6552266359401,0,46264694322299,[(107, 43237202454),(79, -2306504434044),(47, 970901909520)],[111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,398829806492,0,3190638451936,[(111, 43074055870363),(95, -2690921839718),(63, 1132718894440)],[127,255]⟩] (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨25,169023185329,0,1344979282223,[(55, 2392978838952)],[183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,161816984920,0,1294535879360,[(183, 50443402863),(63, 2791808645444)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(191, 1294535879360),(127, 3190638451936)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,183,191]⟩
def initial : Sparse.Cells := [(27, 151, 843391032511505),(26, 49, 69396548232855),(25, 9, -12633122114515),(24, 102, 385117104092538),(23, 40, -1312303253645803),(22, 9, -285817953520621),(21, 22, 18446313716174),(20, 11, -354962318657984),(19, 3, -93447071174787),(18, 40, -30096666096157),(17, 9, -34169931665083),(16, 20, -665958605705200),(15, 6, -191459130808324),(14, 6, -191459130808324),(13, 3, -91543721351317),(12, 1, -29112086232415),(11, 11, -43398101122556),(10, 3, -21547636358919),(9, 8, -268096019886132),(8, 2, -49636298346870),(7, 3, -95388874993827),(6, 1, -24839767774662),(5, 3, -95388874993827),(4, 1, -24839767774662),(3, 2, -60146749286085),(2, 1, -28343251421067),(1, 1, -24854180175480),(0, 1, -24861386375889)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,5,[]⟩,⟨5,13,[]⟩,⟨7,9,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,36,[1]⟩,⟨31,3,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def batchB023 : List Choice := [⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB023)⟩
end NOTTKernel.R03680

namespace NOTTKernel.R03680
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03680

namespace NOTTKernel.R03680
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03680

namespace NOTTKernel.R03680
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03680

namespace NOTTKernel.R03680
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03680

namespace NOTTKernel.R03680
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB023 : batchB023.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03680

namespace NOTTKernel.R03680
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB023)
end NOTTKernel.R03680

namespace NOTTKernel.R03680
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,11,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03680
