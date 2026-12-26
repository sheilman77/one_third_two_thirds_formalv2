import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,21,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005047649616,[],[[297200011233800000,0,3,4],[659482971052600000,0,4,5],[226393272310000000,1,6],[4117927623090000000,1,7],[6309562020000000,1,0],[6309562020000000,1,1],[6309562020000000,1,2],[6309562020000000,1,3],[6309562020000000,1,4],[6309562020000000,1,5]]⟩
def wire : List Int := (([8,7,-7254494835609,26,0,0,0,438217826752,0,0,1,1,0,437586870550,0,1,0,630956202,2,1,0,437586870550,0,1,0,630956202,3,2,1,436955914348,0,2,2,1261912404,1,1261912404,5,2,1,436955914348,0,1,1,1261912404,7,3,1,436324958146] ++ ([0,2,5,1892868606,3,1892868606,11,3,1,436324958146,0,1,3,1892868606,15,4,1,435694001944,0,2,11,2523824808,7,2523824808,21,3,1,436324958146,0,1,5,2973892980944,23,4,1,435694001944,0,2,21,2523824808,7,2974523937146,31,5,1,435063045742,0,2] ++ [23,3154781010,15,3154781010,37,3,1,436324958146,0,1,5,6596722579132,39,4,1,435694001944,0,2,37,2523824808,7,6597353535334,47,5,1,435063045742,0,2,39,3154781010,15,6597984491536,53,4,1,435694001944,0,2,37,2974523937146,21,2523824808,55,5,1,435063045742,0,3])) ++ ([53,3154781010,39,2975154893348,23,3154781010,63,6,1,434432089540,0,3,55,3785737212,47,3785737212,31,3785737212,85,4,1,413685630915,0,1,21,90557308924,87,5,1,413054674713,0,2,85,3154781010,23,113196636155,95,6,1,412423718511,0,2,87,3785737212,31,135835963386,117,5] ++ ([1,413054674713,0,2,85,3154781010,53,113196636155,119,6,1,412423718511,0,3,117,3785737212,87,3785737212,55,135835963386,127,7,1,411792762309,0,3,119,4416693414,95,4416693414,63,158475290617,175,6,1,23270283433,0,1,47,2470756573854,191,7,1,22639327231,0,2,175,4416693414] ++ [63,2882549336163,255,8,1,0,0,2,191,181114617848,127,3294342098472])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,175,191,255],26,255,-7254494835609,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,438217826752,0,3076914034253,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,175,191,255]⟩] (HAppend.hAppend [⟨1,437586870550,0,3076283078051,[(0, 630956202)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,175,191,255]⟩] [⟨2,437586870550,0,3076283078051,[(0, 630956202)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩])) (HAppend.hAppend [⟨3,436955914348,0,3075021165647,[(2, 1261912404),(1, 1261912404)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,436955914348,0,3075021165647,[(1, 1261912404)],[5,7,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,436324958146,0,3073128297041,[(5, 1892868606),(3, 1892868606)],[7,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,436324958146,0,3073128297041,[(3, 1892868606)],[11,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,435694001944,0,3070604472233,[(11, 2523824808),(7, 2523824808)],[15,31,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,436324958146,0,3073128297041,[(5, 2973892980944)],[21,23,31,53,55,63,85,87,95,117,119,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,435694001944,0,3070604472233,[(21, 2523824808),(7, 2974523937146)],[23,31,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,435063045742,0,3067449691223,[(23, 3154781010),(15, 3154781010)],[31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,436324958146,0,2661966490934,[(5, 6596722579132)],[37,39,47,53,55,63,117,119,127,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,435694001944,0,2659442666126,[(37, 2523824808),(7, 6597353535334)],[39,47,55,63,119,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,435063045742,0,2656287885116,[(39, 3154781010),(15, 6597984491536)],[47,63,127,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,435694001944,0,3070604472233,[(37, 2974523937146),(21, 2523824808)],[53,55,63,117,119,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,435063045742,0,3067449691223,[(53, 3154781010),(39, 2975154893348),(23, 3154781010)],[55,63,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,434432089540,0,3063663954011,[(55, 3785737212),(47, 3785737212),(31, 3785737212)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨17,413685630915,0,3305699310108,[(21, 90557308924)],[85,87,95,117,119,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨18,413054674713,0,3302544529098,[(85, 3154781010),(23, 113196636155)],[87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,412423718511,0,3298758791886,[(87, 3785737212),(31, 135835963386)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨20,413054674713,0,3302544529098,[(85, 3154781010),(53, 113196636155)],[117,119,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,412423718511,0,3298758791886,[(117, 3785737212),(87, 3785737212),(55, 135835963386)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,411792762309,0,3294342098472,[(119, 4416693414),(95, 4416693414),(63, 158475290617)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨23,23270283433,0,185531311262,[(47, 2470756573854)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,22639327231,0,181114617848,[(175, 4416693414),(63, 2882549336163)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(191, 181114617848),(127, 3294342098472)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,175,191]⟩
def initial : Sparse.Cells := [(25, 97, 60404694040001),(24, 37, 28316898149319),(23, 9, 16385002126209),(22, 60, -172273970878014),(21, 18, -35120604950524),(20, 3, -5916144235791),(19, 14, -72912772623834),(18, 5, -20836950996509),(17, 1, -4188151677135),(16, 28, -68819235630180),(15, 10, -9756155249780),(14, 2, -1957540611976),(13, 9, -5851807038477),(12, 4, -2613422252252),(11, 1, -655879387871),(10, 9, -53317273983859),(9, 4, -17104740645004),(8, 1, -4278708986059),(7, 5, -36240926367945),(6, 2, -14501418196794),(5, 3, -21752127295191),(4, 1, -7252601967003),(3, 2, -14505203934006),(2, 1, -7253863879407),(1, 1, -7253863879407),(0, 1, -7254494835609)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,66,[]⟩]
def batchB001 : List Choice := [⟨5,39,[]⟩,⟨7,22,[]⟩,⟨11,27,[21]⟩]
def batchB004 : List Choice := [⟨15,10,[5]⟩,⟨21,6,[]⟩,⟨23,4,[]⟩,⟨31,5,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨85,3,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R08323

namespace NOTTKernel.R08323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08323

namespace NOTTKernel.R08323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08323

namespace NOTTKernel.R08323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08323

namespace NOTTKernel.R08323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08323

namespace NOTTKernel.R08323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08323

namespace NOTTKernel.R08323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08323

namespace NOTTKernel.R08323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R08323

namespace NOTTKernel.R08323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,21,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08323
