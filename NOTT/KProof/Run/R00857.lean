import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00857
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,1,41],3)
def packet : Insertion.Rows.Replay.Packet := ⟨15958800000000000,161361200000014185600,[1,1,1,2,1,3,1,3,2,8,3,11,1,3,2,8,2,8,6,30,11,52,2,10,8,48,100],[[501193637238608028000000,7,4,5],[253129961476524132000000000,1,6],[25059681861938380800000000000,5,5,6],[159541055248060200000000000,9,0,0],[2533142857140324000000000,1,0],[2533142857140324000000000,1,1],[2533142857140324000000000,1,2],[2533142857140324000000000,1,3],[2533142857140324000000000,1,4],[2533142857140324000000000,1,5],[1,34,0,0,15954105524806020000000000000],[1,34,1,1,59349272552278394400000000000]]⟩
def wire : List Int := (([7,3,-12022593367852,27,0,0,0,1681384681926,999705837832,0,1,1,1,4016368228922,-3718905716738,1,0,-2334983546996,2,1,1,1665511666053,0,1,0,15873015873,3,2,1,4000495213049,0,2,2,-4669967093992,1,31746031746,5,2,1,4000495213049,0,1,1,31746031746,7,3,1,3984622197176] ++ ([0,2,5,47619047619,3,47619047619,9,2,1,4000495213049,0,1,1,31746031746,11,3,1,3984622197176,0,2,9,47619047619,3,47619047619,13,3,1,3984622197176,0,2,9,47619047619,5,47619047619,15,4,1,3968749181303,0,3,13,63492063492,11,63492063492,7,63492063492,23,4] ++ [1,47619047620,0,1,7,15748012598224,31,5,1,31746031747,0,2,23,79365079365,15,19685015747780,33,2,1,4000495213048,0,1,1,31746031748,35,3,1,3984622197175,0,2,33,47619047619,3,47619047622,37,3,1,3984622197175,0,2,33,47619047619,5,47619047622,39,4,1,3968749181302])) ++ ([0,3,37,63492063492,35,63492063492,7,63492063496,41,3,1,3984622197175,0,2,33,47619047619,9,47619047622,43,4,1,3968749181302,0,3,41,63492063492,35,63492063492,11,63492063496,45,4,1,3968749181302,0,3,41,63492063492,37,63492063492,13,63492063496,47,5,1,3952876165429,0,4] ++ ([45,79365079365,43,79365079365,39,79365079365,15,79365079370,55,5,1,31746031746,0,2,39,19685015747780,23,79365079370,63,6,1,15873015873,0,3,55,95238095238,47,23622018897336,31,95238095244,105,4,1,3968749181302,0,1,41,63492063492,107,5,1,3952876165429,0,2,105,79365079365,43,79365079365] ++ [109,5,1,3952876165429,0,2,105,79365079365,45,79365079365,111,6,1,3937003149556,0,3,109,95238095238,107,95238095238,47,95238095238,127,7,1,0,0,2,111,27559022046892,63,111111111111])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,33,35,37,39,41,43,45,47,55,63,105,107,109,111,127],27,127,-12022593367852,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1681384681926,999705837832,11427251853443,[],[0,1,2,3,5,7,9,11,13,15,23,31,33,35,37,39,41,43,45,47,55,63,105,107,109,111,127]⟩] (HAppend.hAppend [⟨1,4016368228922,-3718905716738,16113091963308,[(0, -2334983546996)],[1,3,5,7,9,11,13,15,23,31,33,35,37,39,41,43,45,47,55,63,105,107,109,111,127]⟩] [⟨2,1665511666053,0,11411378837570,[(0, 15873015873)],[2,3,7,11,15,23,31,35,39,43,47,55,63,107,111,127]⟩])) (HAppend.hAppend [⟨3,4000495213049,0,16081345931562,[(2, -4669967093992),(1, 31746031746)],[3,7,11,15,23,31,35,39,43,47,55,63,107,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4000495213049,0,16081345931562,[(1, 31746031746)],[5,7,13,15,23,31,37,39,45,47,55,63,109,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3984622197176,0,16033726883943,[(5, 47619047619),(3, 47619047619)],[7,15,23,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4000495213049,0,20002476065246,[(1, 31746031746)],[9,11,13,15,31,41,43,45,47,63,105,107,109,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3984622197176,0,19954857017627,[(9, 47619047619),(3, 47619047619)],[11,15,31,43,47,63,107,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3984622197176,0,19954857017627,[(9, 47619047619),(5, 47619047619)],[13,15,31,45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3968749181303,0,19891364954135,[(13, 63492063492),(11, 63492063492),(7, 63492063492)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,47619047620,0,285714285719,[(7, 15748012598224)],[23,31,55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,31746031747,0,206349206355,[(23, 79365079365),(15, 19685015747780)],[31,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4000495213048,0,20002476065240,[(1, 31746031748)],[33,35,37,39,41,43,45,47,55,63,105,107,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,3984622197175,0,19954857017621,[(33, 47619047619),(3, 47619047622)],[35,39,43,47,55,63,107,111,127]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3984622197175,0,19954857017621,[(33, 47619047619),(5, 47619047622)],[37,39,45,47,55,63,109,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,3968749181302,0,19891364954129,[(37, 63492063492),(35, 63492063492),(7, 63492063496)],[39,47,55,63,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,3984622197175,0,23875987151304,[(33, 47619047619),(9, 47619047622)],[41,43,45,47,63,105,107,109,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,3968749181302,0,23812495087812,[(41, 63492063492),(35, 63492063492),(11, 63492063496)],[43,47,63,107,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,3968749181302,0,23812495087812,[(41, 63492063492),(37, 63492063492),(13, 63492063496)],[45,47,63,109,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,3952876165429,0,23733130008447,[(45, 79365079365),(43, 79365079365),(39, 79365079365),(15, 79365079370)],[47,63,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,31746031746,0,206349206349,[(39, 19685015747780),(23, 79365079370)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,15873015873,0,111111111111,[(55, 95238095238),(47, 23622018897336),(31, 95238095244)],[63,127]⟩])) (HAppend.hAppend (List.replicate 41 (default : Site)) (HAppend.hAppend [⟨22,3968749181302,0,27733625221495,[(41, 63492063492)],[105,107,109,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,3952876165429,0,27654260142130,[(105, 79365079365),(43, 79365079365)],[107,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,3952876165429,0,27654260142130,[(105, 79365079365),(45, 79365079365)],[109,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,3937003149556,0,27559022046892,[(109, 95238095238),(107, 95238095238),(47, 95238095238)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(111, 27559022046892),(63, 111111111111)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,33,35,37,39,41,43,45,47,55,63,105,107,109,111]⟩
def initial : Sparse.Cells := [(26, 100, 991183002998755),(25, 48, -692732449177415),(24, 8, -113082837540985),(23, 10, -146055260051968),(22, 2, -28429439543977),(21, 52, 355304616147582),(20, 11, 41357295644063),(19, 30, -438165780155886),(18, 6, -85288318631928),(17, 8, -118419471301641),(16, 2, -28556423670961),(15, 8, -118419471301641),(14, 2, -28556423670961),(13, 3, -45185492069310),(12, 1, -14325830883100),(11, 11, 41357295644023),(10, 3, 2058545725354),(9, 8, -118419471301666),(8, 2, -28556423670966),(7, 3, -45185492069318),(6, 1, -14325830883102),(5, 3, -45185492069318),(4, 1, -14325830883102),(3, 2, -31002518329073),(2, 1, -12006720351979),(1, 1, -18076482631586),(0, 1, -11022887530020)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨105,0,[]⟩,⟨107,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00857

namespace NOTTKernel.R00857
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00857

namespace NOTTKernel.R00857
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00857

namespace NOTTKernel.R00857
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00857

namespace NOTTKernel.R00857
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00857

namespace NOTTKernel.R00857
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00857

namespace NOTTKernel.R00857
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,1,41],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00857
