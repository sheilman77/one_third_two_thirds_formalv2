import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030251347637,[],[[119716073133600000,2,4,5],[38727994542260000,8,5,6],[373287908310200000,6,6],[43216210910000000,1,0],[43216210910000000,1,1],[43216210910000000,1,2],[43216210910000000,1,3],[43216210910000000,1,4],[43216210910000000,1,5],[43216210910000000,1,6]]⟩
def wire : List Int := (([7,3,-21567975698632,26,0,0,0,4110288185467,0,0,1,1,1,4105966564376,0,1,0,4321621091,2,1,1,4105966564376,0,1,0,4321621091,3,2,1,4101644943285,0,2,2,8643242182,1,8643242182,5,2,1,4101644943285,0,1,1,8643242182,7,3,1,4097323322194] ++ ([0,2,5,12964863273,3,12964863273,11,3,1,4097323322194,0,1,3,12964863273,15,4,1,4093001701103,0,2,11,17286484364,7,17286484364,21,3,1,1703001859522,0,1,5,7195929251289,23,4,1,1698680238431,0,2,21,17286484364,7,9594572335052,31,5,1,1694358617340,0,2] ++ [23,21608105455,15,11993215418815,47,5,1,2610202088458,0,1,15,7413998063225,63,6,1,211559004695,0,2,47,14391858502578,31,8896797675870,64,1,1,3898729180772,0,1,0,211559004695,65,2,1,3894407559681,0,2,64,8643242182,1,423118009390,66,2,1,3894407559681,0,2,64,8643242182])) ++ ([2,423118009390,67,3,1,3890085938590,0,3,66,12964863273,65,12964863273,3,634677014085,69,3,1,3890085938590,0,2,65,12964863273,5,634677014085,71,4,1,3885764317499,0,3,69,17286484364,67,17286484364,7,846236018780,75,4,1,3885764317499,0,2,67,17286484364,11,846236018780,79,5] ++ ([1,3881442696408,0,3,75,21608105455,71,21608105455,15,1057795023475,85,4,1,1491442854827,0,2,69,9594572335052,21,846236018780,87,5,1,1487121233736,0,3,85,21608105455,71,11993215418815,23,1057795023475,95,6,1,1482799612645,0,3,87,25929726546,79,14391858502578,31,1269354028170,111,6,1,2398643083763] ++ [0,2,79,8896797675870,47,1269354028170,127,7,1,0,0,3,111,16790501586341,95,10379597288515,63,1480913032865])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,64,65,66,67,69,71,75,79,85,87,95,111,127],26,127,-21567975698632,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4110288185467,0,17625499413116,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,64,65,66,67,69,71,75,79,85,87,95,111,127]⟩] [⟨1,4105966564376,0,17621177792025,[(0, 4321621091)],[1,3,5,7,11,15,21,23,31,47,63,65,67,69,71,75,79,85,87,95,111,127]⟩]) (HAppend.hAppend [⟨2,4105966564376,0,20015499254697,[(0, 4321621091)],[2,3,7,11,15,23,31,47,63,66,67,71,75,79,87,95,111,127]⟩] (HAppend.hAppend [⟨3,4101644943285,0,20006856012515,[(2, 8643242182),(1, 8643242182)],[3,7,11,15,23,31,47,63,67,71,75,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4101644943285,0,17612534549843,[(1, 8643242182)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4097323322194,0,19993891149242,[(5, 12964863273),(3, 12964863273)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,4097323322194,0,22388212611914,[(3, 12964863273)],[11,15,31,47,63,75,79,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4093001701103,0,22370926127550,[(11, 17286484364),(7, 17286484364)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,1703001859522,0,10416605298554,[(5, 7195929251289)],[21,23,31,63,85,87,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1698680238431,0,10399318814190,[(21, 17286484364),(7, 9594572335052)],[23,31,63,87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1694358617340,0,10377710708735,[(23, 21608105455),(15, 11993215418815)],[31,63,95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,2610202088458,0,15872771535443,[(15, 7413998063225)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,211559004695,0,1480913032865,[(47, 14391858502578),(31, 8896797675870)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3898729180772,0,20043315561023,[(0, 211559004695)],[64,65,66,67,69,71,75,79,85,87,95,111,127]⟩] [⟨14,3894407559681,0,20034672318841,[(64, 8643242182),(1, 423118009390)],[65,67,69,71,75,79,85,87,95,111,127]⟩]) (HAppend.hAppend [⟨15,3894407559681,0,22428993781513,[(64, 8643242182),(2, 423118009390)],[66,67,71,75,79,87,95,111,127]⟩] (HAppend.hAppend [⟨16,3890085938590,0,22416028918240,[(66, 12964863273),(65, 12964863273),(3, 634677014085)],[67,71,75,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,3890085938590,0,20021707455568,[(65, 12964863273),(5, 634677014085)],[69,71,79,85,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,3885764317499,0,22398742433876,[(69, 17286484364),(67, 17286484364),(7, 846236018780)],[71,79,87,95,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,3885764317499,0,24793063896548,[(67, 17286484364),(11, 846236018780)],[75,79,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3881442696408,0,24771455791093,[(75, 21608105455),(71, 21608105455),(15, 1057795023475)],[79,95,111,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨21,1491442854827,0,10427135120516,[(69, 9594572335052),(21, 846236018780)],[85,87,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,1487121233736,0,10405527015061,[(85, 21608105455),(71, 11993215418815),(23, 1057795023475)],[87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,1482799612645,0,10379597288515,[(87, 25929726546),(79, 14391858502578),(31, 1269354028170)],[95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,2398643083763,0,16790501586341,[(79, 8896797675870),(47, 1269354028170)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(111, 16790501586341),(95, 10379597288515),(63, 1480913032865)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,64,65,66,67,69,71,75,79,85,87,95,111]⟩
def initial : Sparse.Cells := [(25, 98, 254652073938984),(24, 30, -363823075871260),(23, 54, -450192094359618),(22, 20, -202139852988620),(21, 4, -48111842174768),(20, 25, -522035980786375),(19, 8, -168053328229696),(18, 12, -252079992344544),(17, 3, -63382713614634),(16, 6, -126765427229268),(15, 2, -42488309519906),(14, 2, -42488309519906),(13, 1, -21356416693937),(12, 14, -16278839460288),(11, 5, -70553807122485),(10, 9, -97755503933523),(9, 4, -50184216010808),(8, 1, -14359081584070),(7, 5, -107623797438610),(6, 2, -43084091944172),(5, 3, -64626137916258),(4, 1, -21555010835359),(3, 2, -43110021670718),(2, 1, -21563654077541),(1, 1, -21563654077541),(0, 1, -21567975698632)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,3,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,3,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨85,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00281

namespace NOTTKernel.R00281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00281

namespace NOTTKernel.R00281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00281

namespace NOTTKernel.R00281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00281

namespace NOTTKernel.R00281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00281

namespace NOTTKernel.R00281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00281

namespace NOTTKernel.R00281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00281
