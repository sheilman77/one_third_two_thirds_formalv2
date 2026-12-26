import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00892
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,127],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046040684216,[],[[50000000000000000,7,4,5],[2357084301716000000000,5,5,7],[132145784914200000000,25,7,20,173],[57550855270000000,1,0],[57550855270000000,1,1],[57550855270000000,1,2],[57550855270000000,1,3],[57550855270000000,1,4],[57550855270000000,1,5],[57550855270000000,1,6],[57550855270000000,1,7]]⟩
def wire : List Int := (([8,4,-21465269209709,22,0,0,0,2688956382500,0,0,1,1,1,2683201296973,0,1,0,5755085527,2,1,1,6283035598689,0,1,0,-3594079216189,3,2,1,6277280513162,0,2,2,11510171054,1,-7188158432378,5,2,1,2677446211446,0,1,1,11510171054,7,3,1,6271525427635] ++ [0,2,5,-10782237648567,3,17265256581,9,2,1,2677446211446,0,1,1,11510171054,11,3,1,6271525427635,0,2,9,-10782237648567,3,17265256581,13,3,1,2671691125919,0,2,9,17265256581,5,17265256581,15,4,1,6265770342108,0,3,13,-14376316864756,11,23020342108,7,23020342108,23,4]) ++ ([1,23020342108,0,1,7,24994020342108,31,5,1,17265256581,0,2,23,28775427635,15,31242525427635,34,2,1,6563111909730,0,1,2,-560152622082,35,3,1,6557356824203,0,2,34,17265256581,3,-840228933123,39,4,1,6551601738676,0,2,35,23020342108,7,-1120305244164,43,4,1,6551601738676] ++ ([0,2,35,23020342108,11,-1120305244164,47,5,1,6545846653149,0,3,43,28775427635,39,28775427635,15,-1400381555205,55,5,1,303096653149,0,2,39,31242525427635,23,-1400381555205,63,6,1,297341567622,0,3,55,34530513162,47,37491030513162,31,-1680457866246,95,6,1,11510171054,0,1,31,34530513162] ++ [127,7,1,291586482095,0,2,95,-1960534177287,63,40285598689,255,8,1,0,0,1,127,2332691856760])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,255],22,255,-21465269209709,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2688956382500,0,14664511570392,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,255]⟩] [⟨1,2683201296973,0,14658756484865,[(0, 5755085527)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,255]⟩]) (HAppend.hAppend [⟨2,6283035598689,0,25458259390013,[(0, -3594079216189)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,255]⟩] [⟨3,6277280513162,0,25446749218959,[(2, 11510171054),(1, -7188158432378)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2677446211446,0,14647246313811,[(1, 11510171054)],[5,7,13,15,23,31,39,47,55,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6271525427635,0,25429483962378,[(5, -10782237648567),(3, 17265256581)],[7,15,23,31,39,47,55,63,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2677446211446,0,17290162012095,[(1, 11510171054)],[9,11,13,15,31,43,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6271525427635,0,31672233962378,[(9, -10782237648567),(3, 17265256581)],[11,15,31,43,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2671691125919,0,17272896755514,[(9, 17265256581),(5, 17265256581)],[13,15,31,47,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6265770342108,0,31649213620270,[(13, -14376316864756),(11, 23020342108),(7, 23020342108)],[15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,23020342108,0,435463620270,[(7, 24994020342108)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,17265256581,0,406688192635,[(23, 28775427635),(15, 31242525427635)],[31,63,95,127,255]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨12,6563111909730,0,33690318994935,[(2, -560152622082)],[34,35,39,43,47,55,63,127,255]⟩] (HAppend.hAppend [⟨13,6557356824203,0,33673053738354,[(34, 17265256581),(3, -840228933123)],[35,39,43,47,55,63,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,6551601738676,0,33650033396246,[(35, 23020342108),(7, -1120305244164)],[39,47,55,63,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,6551601738676,0,39892783396246,[(35, 23020342108),(11, -1120305244164)],[43,47,63,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,6545846653149,0,39864007968611,[(43, 28775427635),(39, 28775427635),(15, -1400381555205)],[47,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,303096653149,0,2407507968611,[(39, 31242525427635),(23, -1400381555205)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,297341567622,0,2372977455449,[(55, 34530513162),(47, 37491030513162),(31, -1680457866246)],[63,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,11510171054,0,372157679473,[(31, 34530513162)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,291586482095,0,2332691856760,[(95, -1960534177287),(63, 40285598689)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(127, 2332691856760)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127]⟩
def initial : Sparse.Cells := [(21, 51, 230501712232285),(20, 51, 111534427537525),(19, 11, -3761228394678),(18, 40, 135250107934800),(17, 9, 2183565951428),(16, 20, -594438742330160),(15, 6, -170161281075154),(14, 6, -170161281075154),(13, 3, -80978204469049),(12, 1, -25619501047980),(11, 11, -4141064039460),(10, 3, -10909160873613),(9, 8, -243258432869832),(8, 2, -42861477393094),(7, 3, -85891221899937),(6, 1, -21448003953128),(5, 3, -85891221899937),(4, 1, -21448003953128),(3, 2, -53695510811404),(2, 1, -25059348425898),(1, 1, -21459514124182),(0, 1, -21465269209709)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,11,[]⟩,⟨7,2,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,16,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00892

namespace NOTTKernel.R00892
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00892

namespace NOTTKernel.R00892
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00892

namespace NOTTKernel.R00892
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00892

namespace NOTTKernel.R00892
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00892

namespace NOTTKernel.R00892
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00892

namespace NOTTKernel.R00892
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,127],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00892
