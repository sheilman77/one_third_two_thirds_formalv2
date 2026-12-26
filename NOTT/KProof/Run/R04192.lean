import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,43],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047442278616,[],[[50000000000000000,7,4,5],[30859794988950000000,1,7],[1919950785932000000000,5,5,7],[59302848270000000,1,0],[59302848270000000,1,1],[59302848270000000,1,2],[59302848270000000,1,3],[59302848270000000,1,4],[59302848270000000,1,5],[59302848270000000,1,6]]⟩
def wire : List Int := (([8,2,-27441522406414,25,0,0,0,3127491492684,0,0,1,1,0,3121561207857,0,1,0,5930284827,2,1,1,6284261993789,0,1,0,-3156770501105,3,2,1,6278331708962,0,2,2,11860569654,1,-6313541002210,5,2,1,3115630923030,0,1,1,11860569654,7,3,1,6272401424135] ++ [0,2,5,-9470311503315,3,17790854481,9,2,1,3115630923030,0,1,1,11860569654,11,3,1,6272401424135,0,2,9,-9470311503315,3,17790854481,13,3,1,3109700638203,0,2,9,17790854481,5,17790854481,15,4,1,6266471139308,0,3,13,-12627082004420,11,23721139308,7,23721139308,23,4]) ++ ([1,23721139308,0,1,7,24994721139308,31,5,1,17790854481,0,2,23,29651424135,15,31243401424135,34,2,1,7438430137098,0,1,2,-2308336286618,35,3,1,7432499852271,0,2,34,17790854481,3,-3462504429927,39,4,1,7426569567444,0,2,35,23721139308,7,-4616672573236,43,4,1,7426569567444] ++ ([0,2,35,23721139308,11,-4616672573236,47,5,1,7420639282617,0,3,43,29651424135,39,29651424135,15,-5770840716545,55,5,1,1177889282617,0,2,39,31243401424135,23,-5770840716545,63,6,1,1171958997790,0,3,55,35581708962,47,37492081708962,31,-6925008859854,95,6,1,11860569654,0,1,31,35581708962] ++ [127,7,1,1166028712963,0,2,95,-8079177003163,63,41511993789,171,5,1,6260540854481,0,1,43,5830143564815,175,6,1,6254610569654,0,2,171,35581708962,47,6996172277778,191,7,1,5930284827,0,2,175,43740761993789,63,8162200990741,255,8,1,0,0,2,191,47442278616,127,9328229703704])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,171,175,191,255],25,255,-27441522406414,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3127491492684,0,16856486324112,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,171,175,191,255]⟩] [⟨1,3121561207857,0,16850556039285,[(0, 5930284827)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,171,175,191,255]⟩]) (HAppend.hAppend [⟨2,6284261993789,0,26338658397081,[(0, -3156770501105)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,171,175,191,255]⟩] (HAppend.hAppend [⟨3,6278331708962,0,26326797827427,[(2, 11860569654),(1, -6313541002210)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,171,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3115630923030,0,16838695469631,[(1, 11860569654)],[5,7,13,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6272401424135,0,26309006972946,[(5, -9470311503315),(3, 17790854481)],[7,15,23,31,39,47,55,63,95,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3115630923030,0,19918744683699,[(1, 11860569654)],[9,11,13,15,31,43,47,63,95,127,171,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6272401424135,0,32551756972946,[(9, -9470311503315),(3, 17790854481)],[11,15,31,43,47,63,95,127,171,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3109700638203,0,19900953829218,[(9, 17790854481),(5, 17790854481)],[13,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6266471139308,0,32528035833638,[(13, -12627082004420),(11, 23721139308),(7, 23721139308)],[15,31,47,63,95,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,23721139308,0,1314285833638,[(7, 24994721139308)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,17790854481,0,1284634409503,[(23, 29651424135),(15, 31243401424135)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,7438430137098,0,39530138396243,[(2, -2308336286618)],[34,35,39,43,47,55,63,127,171,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,7432499852271,0,39512347541762,[(34, 17790854481),(3, -3462504429927)],[35,39,43,47,55,63,127,171,175,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,7426569567444,0,39488626402454,[(35, 23721139308),(7, -4616672573236)],[39,47,55,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,7426569567444,0,45731376402454,[(35, 23721139308),(11, -4616672573236)],[43,47,63,127,171,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,7420639282617,0,45701724978319,[(43, 29651424135),(39, 29651424135),(15, -5770840716545)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,1177889282617,0,8245224978319,[(39, 31243401424135),(23, -5770840716545)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,1171958997790,0,8209643269357,[(55, 35581708962),(47, 37492081708962),(31, -6925008859854)],[63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,11860569654,0,1249052700541,[(31, 35581708962)],[95,127,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,1166028712963,0,9328229703704,[(95, -8079177003163),(63, 41511993789)],[127,255]⟩] (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨21,6260540854481,0,43823785981367,[(43, 5830143564815)],[171,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,6254610569654,0,43788204272405,[(171, 35581708962),(47, 6996172277778)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,5930284827,0,47442278616,[(175, 43740761993789),(63, 8162200990741)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 47442278616),(127, 9328229703704)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,171,175,191]⟩
def initial : Sparse.Cells := [(24, 117, 534841979529870),(23, 66, 427325849586212),(22, 26, -810371764941022),(21, 6, -184141432382014),(20, 51, -371354775333902),(19, 11, -58094071109749),(18, 40, -226050236940920),(17, 9, -75184270765753),(16, 20, -766367268368340),(15, 6, -219122293770904),(14, 6, -219122293770904),(13, 3, -104149412661172),(12, 1, -32906629194137),(11, 11, -58485469908331),(10, 3, -26209863390024),(9, 8, -282311772183792),(8, 2, -54811881394904),(7, 3, -101194026807948),(6, 1, -27423731551933),(5, 3, -101194026807948),(4, 1, -27423731551933),(3, 2, -64335565461662),(2, 1, -30598292907519),(1, 1, -27435592121587),(0, 1, -27441522406414)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,15,[]⟩,⟨3,15,[]⟩,⟨5,17,[]⟩,⟨7,15,[]⟩,⟨9,8,[]⟩,⟨11,6,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩]
def batchB008 : List Choice := [⟨23,22,[1]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R04192

namespace NOTTKernel.R04192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04192

namespace NOTTKernel.R04192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04192

namespace NOTTKernel.R04192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04192

namespace NOTTKernel.R04192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04192

namespace NOTTKernel.R04192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04192

namespace NOTTKernel.R04192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R04192

namespace NOTTKernel.R04192
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,43],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04192
