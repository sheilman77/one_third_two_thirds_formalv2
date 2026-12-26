import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,47,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032750200953,[],[[50000000000000000,7,5,6],[32535250968480000000,1,8],[1750113814369000000000,5,6,8],[36389112170000000,1,0],[36389112170000000,1,1],[36389112170000000,1,2],[36389112170000000,1,3],[36389112170000000,1,4],[36389112170000000,1,5],[36389112170000000,1,6],[36389112170000000,1,7]]⟩
def wire : List Int := (([9,7,-32211362171231,28,0,0,0,3282636386584,0,0,1,1,0,3278997475367,0,1,0,3638911217,2,1,0,3278997475367,0,1,0,3638911217,3,2,1,3275358564150,0,2,2,7277822434,1,7277822434,5,2,1,6268222378519,0,1,1,-5978449806304,7,3,1,6264583467302] ++ ([0,2,5,10916733651,3,-8967674709456,11,3,1,3271719652933,0,1,3,10916733651,15,4,1,6260944556085,0,2,11,-11956899612608,7,14555644868,21,3,1,6264583467302,0,1,5,10916733651,23,4,1,6260944556085,0,2,21,14555644868,7,14555644868,31,5,1,6257305644868,0,2] ++ [23,18194556085,15,18194556085,47,5,1,14555644868,0,1,15,31231944556085,63,6,1,10916733651,0,2,47,21833467302,31,37478333467302,69,3,1,7764355838564,0,1,5,-4488400380135,71,4,1,7760716927347,0,2,69,14555644868,7,-5984533840180,79,5,1,7757078016130,0,2,71,18194556085])) ++ ([15,-7480667300225,85,4,1,7760716927347,0,2,69,14555644868,21,-5984533840180,87,5,1,7757078016130,0,3,85,18194556085,71,18194556085,23,-7480667300225,95,6,1,7753439104913,0,3,87,21833467302,79,21833467302,31,-8976800760270,111,6,1,1510689104913,0,2,79,37478333467302,47,-8976800760270,127,7] ++ ([1,1507050193696,0,3,111,25472378519,95,43724722378519,63,-10472934220315,175,6,1,10916733651,0,1,47,21833467302,191,7,1,7277822434,0,2,175,25472378519,63,25472378519,239,7,1,1507050193696,0,2,175,-10472934220315,111,25472378519,255,8,1,1503411282479,0,3,239,29111289736,191,-11969067680360] ++ [127,29111289736,351,7,1,6250027822434,0,1,95,10523878977353,383,8,1,3638911217,0,2,351,49971111289736,127,12027290259832,511,9,1,0,0,2,383,32750200953,255,13530701542311])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,351,383,511],28,511,-32211362171231,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3282636386584,0,20905818118551,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,351,383,511]⟩] (HAppend.hAppend [⟨1,3278997475367,0,20902179207334,[(0, 3638911217)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,351,383,511]⟩] [⟨2,3278997475367,0,20902179207334,[(0, 3638911217)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,351,383,511]⟩])) (HAppend.hAppend [⟨3,3275358564150,0,20894901384900,[(2, 7277822434),(1, 7277822434)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6268222378519,0,32866356642376,[(1, -5978449806304)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6264583467302,0,32855439908725,[(5, 10916733651),(3, -8967674709456)],[7,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,351,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3271719652933,0,20883984651249,[(3, 10916733651)],[11,15,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6260944556085,0,32840884263857,[(11, -11956899612608),(7, 14555644868)],[15,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6264583467302,0,39098189908725,[(5, 10916733651)],[21,23,31,63,85,87,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6260944556085,0,39083634263857,[(21, 14555644868),(7, 14555644868)],[23,31,63,87,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6257305644868,0,39065439707772,[(23, 18194556085),(15, 18194556085)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,14555644868,0,1608939707772,[(15, 31231944556085)],[47,63,111,127,175,191,239,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,10916733651,0,1587106240470,[(47, 21833467302),(31, 37478333467302)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,7764355838564,0,49596596507559,[(5, -4488400380135)],[69,71,79,85,87,95,111,127,239,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,7760716927347,0,49582040862691,[(69, 14555644868),(7, -5984533840180)],[71,79,87,95,111,127,239,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,7757078016130,0,49563846306606,[(71, 18194556085),(15, -7480667300225)],[79,95,111,127,239,255,351,383,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨16,7760716927347,0,55824790862691,[(69, 14555644868),(21, -5984533840180)],[85,87,95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,7757078016130,0,55806596306606,[(85, 18194556085),(71, 18194556085),(23, -7480667300225)],[87,95,127,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,7753439104913,0,55784762839304,[(87, 21833467302),(79, 21833467302),(31, -8976800760270)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,1510689104913,0,12085512839304,[(79, 37478333467302),(47, -8976800760270)],[111,127,239,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,1507050193696,0,12060040460785,[(111, 25472378519),(95, 43724722378519),(63, -10472934220315)],[127,255,383,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,10916733651,0,1587106240470,[(47, 21833467302)],[175,191,239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,7277822434,0,1561633861951,[(175, 25472378519),(63, 25472378519)],[191,255,511]⟩])) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨23,1507050193696,0,13559812832047,[(175, -10472934220315),(111, 25472378519)],[239,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,1503411282479,0,13530701542311,[(239, 29111289736),(191, -11969067680360),(127, 29111289736)],[255,511]⟩] (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨25,6250027822434,0,50003861490689,[(95, 10523878977353)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,3638911217,0,32750200953,[(351, 49971111289736),(127, 12027290259832)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨27,0,0,0,[(383, 32750200953),(255, 13530701542311)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,351,383]⟩
def initial : Sparse.Cells := [(27, 178, 613302628959242),(26, 84, 513196848683168),(25, 28, -1036536542016664),(24, 94, -1174531181581212),(23, 19, -291896180701857),(22, 19, -134420081719347),(21, 5, -52491796208274),(20, 56, -522985979963368),(19, 14, -187396326691274),(18, 28, -1331205153382548),(17, 10, -456386956167620),(16, 2, -86819807974432),(15, 9, -427216360550858),(14, 4, -181125115948864),(13, 1, -42674573446453),(12, 14, -82412260702934),(11, 5, -52600963544784),(10, 9, -367225465700378),(9, 4, -158628530379934),(8, 1, -38175256332667),(7, 5, -208760686325209),(6, 2, -64379057407858),(5, 3, -120511496626739),(4, 1, -38186173066318),(3, 2, -64400890875160),(2, 1, -32207723260014),(1, 1, -32207723260014),(0, 1, -32211362171231)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,51,[]⟩,⟨5,29,[]⟩]
def batchB002 : List Choice := [⟨7,35,[]⟩,⟨11,40,[]⟩]
def batchB004 : List Choice := [⟨15,30,[]⟩,⟨21,5,[]⟩,⟨23,4,[]⟩,⟨31,5,[]⟩,⟨47,37,[1]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩]
def batchB015 : List Choice := [⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,7,[]⟩,⟨191,1,[]⟩,⟨239,1,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 batchB015))⟩
end NOTTKernel.R09077

namespace NOTTKernel.R09077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09077

namespace NOTTKernel.R09077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09077

namespace NOTTKernel.R09077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09077

namespace NOTTKernel.R09077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09077

namespace NOTTKernel.R09077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09077

namespace NOTTKernel.R09077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09077

namespace NOTTKernel.R09077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09077

namespace NOTTKernel.R09077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 passB015))
end NOTTKernel.R09077

namespace NOTTKernel.R09077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,47,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09077
