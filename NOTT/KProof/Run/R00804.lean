import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014245829541,[],[[317379374532700000,4,1,2],[354332014257600000,4,4,5],[109092366769000000000,5,5,6],[158689687266350000000,25,6,20,157],[20351185060000000,1,0],[20351185060000000,1,1],[20351185060000000,1,2],[20351185060000000,1,3],[20351185060000000,1,4],[20351185060000000,1,5],[20351185060000000,1,6]]⟩
def wire : List Int := (([7,4,-22378352966171,20,0,0,0,3419091759525,0,0,1,1,1,3648108825679,0,1,0,-229017066154,2,1,1,12210711033,0,1,0,3406881048492,3,2,1,241227777187,0,2,2,-458034132308,1,6813762096984,5,2,1,6846768974221,0,1,1,-6397320297084,7,3,1,3806933998878] ++ [0,2,5,9119504926029,3,-10697118665073,9,2,1,3646073707173,0,1,1,4070237012,11,3,1,239192658681,0,2,9,10220643145476,3,6105355518,13,3,1,6844733855715,0,2,9,-9595980445626,5,6105355518,15,4,1,3804898880372,0,3,13,12159339901372,11,-14262824886764,7,8140474024,21,3]) ++ ([1,3043460006760,0,1,5,11409926902383,23,4,1,3625031417,0,2,21,12159339901372,7,15213235869844,29,4,1,3041424888254,0,2,21,8140474024,13,15213235869844,31,5,1,1589912911,0,3,29,15199174876715,23,10175592530,15,19016544837305,39,4,1,6872080583031,0,1,7,-12260586336612,47,5] ++ [1,6870045464525,0,2,39,10175592530,15,-15325732920765,55,5,1,3068771615570,0,2,39,19016544837305,23,-15325732920765,63,6,1,3066736497064,0,3,55,12210711036,47,22819853804766,31,-18390879504918,111,6,1,3803308967461,0,1,47,18400418982384,127,7,1,0,0,2,111,26623162772227,63,21467155479448]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,111,127],20,127,-22378352966171,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3419091759525,0,10551415688015,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,111,127]⟩] [⟨1,3648108825679,0,14416330868815,[(0, -229017066154)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,111,127]⟩]) (HAppend.hAppend [⟨2,12210711033,0,7144534639523,[(0, 3406881048492)],[2,3,7,11,15,23,31,39,47,55,63,111,127]⟩] [⟨3,241227777187,0,7602568771831,[(2, -458034132308),(1, 6813762096984)],[3,7,11,15,23,31,39,47,55,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6846768974221,0,26655718370815,[(1, -6397320297084)],[5,7,13,15,21,23,29,31,39,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3806933998878,0,18299687436904,[(5, 9119504926029),(3, -10697118665073)],[7,15,23,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3646073707173,0,18050639070547,[(1, 4070237012)],[9,11,13,15,29,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,239192658681,0,7829995925071,[(9, 10220643145476),(3, 6105355518)],[11,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,6844733855715,0,33488686721089,[(9, -9595980445626),(5, 6105355518)],[13,15,29,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,3804898880372,0,22092820811835,[(13, 12159339901372),(11, -14262824886764),(7, 8140474024)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,3043460006760,0,15245791468432,[(5, 11409926902383)],[21,23,29,31,55,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,3625031417,0,3086451567060,[(21, 12159339901372),(7, 15213235869844)],[23,31,55,63,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,3041424888254,0,18275450851245,[(21, 8140474024),(13, 15213235869844)],[29,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,1589912911,0,3076275974530,[(29, 15199174876715),(23, 10175592530),(15, 19016544837305)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,6872080583031,0,40495911027789,[(7, -12260586336612)],[39,47,55,63,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6870045464525,0,44287009284214,[(39, 10175592530),(15, -15325732920765)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,3068771615570,0,21479366190484,[(39, 19016544837305),(23, -15325732920765)],[55,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3066736497064,0,21467155479448,[(55, 12210711036),(47, 22819853804766),(31, -18390879504918)],[63,127]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨18,3803308967461,0,26623162772227,[(47, 18400418982384)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(111, 26623162772227),(63, 21467155479448)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,111]⟩
def initial : Sparse.Cells := [(19, 44, 55257404964880),(18, 11, -237194358804285),(17, 33, -708819157547116),(16, 7, -153835845534811),(15, 11, -439598967610509),(14, 3, -113284295728690),(13, 15, -90625018657704),(12, 3, -48358016428144),(11, 4, -36298252634976),(10, 1, -17594763427026),(9, 8, -203739335293289),(8, 2, -61197865214830),(7, 3, -47593559924129),(6, 1, -22603299795313),(5, 3, -76502536718854),(4, 1, -29004690329409),(3, 2, -35223113985328),(2, 1, -18971471917679),(1, 1, -22607370032325),(0, 1, -22378352966171)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,20,[]⟩,⟨2,67,[]⟩]
def batchB002 : List Choice := [⟨3,25,[]⟩,⟨5,6,[]⟩,⟨7,6,[]⟩,⟨9,2,[]⟩,⟨11,6,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨21,6,[]⟩,⟨23,4,[]⟩,⟨29,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R00804

namespace NOTTKernel.R00804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00804

namespace NOTTKernel.R00804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00804

namespace NOTTKernel.R00804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00804

namespace NOTTKernel.R00804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00804

namespace NOTTKernel.R00804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00804

namespace NOTTKernel.R00804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R00804

namespace NOTTKernel.R00804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00804
