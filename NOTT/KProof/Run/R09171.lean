import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09171
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,21,149],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015670450791,[],[[29423441485820000,7,5,6],[338083224382800000,4,6,7],[7353647215180000000,32,8,500,5119,10238,5],[17411611990000000,1,0],[17411611990000000,1,1],[17411611990000000,1,2],[17411611990000000,1,3],[17411611990000000,1,4],[17411611990000000,1,5],[17411611990000000,1,6],[17411611990000000,1,7],[17411611990000000,1,8]]⟩
def wire : List Int := (([9,7,-35447936558829,30,0,0,0,3692494058379,0,0,1,1,0,3690752897180,0,1,0,1741161199,2,1,0,3690752897180,0,1,0,1741161199,3,2,1,3689011735981,0,2,2,3482322398,1,3482322398,5,2,1,3689011735981,0,1,1,3482322398,7,3,1,3687270574782] ++ ([0,2,5,5223483597,3,5223483597,11,3,1,4664714800263,0,1,3,-2927109192846,15,4,1,4662973639064,0,2,11,6964644796,7,-3902812257128,21,3,1,3933395162133,0,1,5,-733150278456,23,4,1,3931654000934,0,2,21,6964644796,7,-977533704608,31,5,1,4907357065216,0,2] ++ [23,-4878515321410,15,-1221917130760,47,5,1,987568691153,0,1,15,18377024739555,63,6,1,1231952117305,0,2,47,-1466300556912,31,22052429687466,75,4,1,3978360956468,0,1,11,2745415375180,79,5,1,3976619795269,0,2,75,8705805995,15,3431769218975,95,6,1,4221003221421,0,2,79,-1466300556912])) ++ ([31,4118123062770,111,6,1,301214847358,0,2,79,22052429687466,47,4118123062770,127,7,1,545598273510,0,3,111,-1710683983064,95,25727834635377,63,4804476906565,149,4,1,7066361657412,0,1,21,-12531865981116,151,5,1,7064620496213,0,2,149,8705805995,23,-15664832476395,159,6,1,8040323560495,0,2] ++ ([151,-5854218385692,31,-18797798971674,191,7,1,4364918612584,0,2,159,25727834635377,63,-21930765466953,223,7,1,7353969716700,0,2,159,4804476906565,95,-21930765466953,255,8,1,3678564768789,0,3,223,29403239583288,191,5490830750360,127,-25063731962232,405,5,1,3387796888623,0,1,149,18392823843945,407,6,1,3386055727424] ++ [0,2,405,10446967194,151,22071388612734,415,7,1,4361758791706,0,2,407,-6829921449974,159,25749953381523,447,8,1,686353843795,0,2,415,29403239583288,191,29428518150312,479,8,1,3675404947911,0,2,415,5490830750360,223,29428518150312,511,9,1,0,0,3,479,33078644531199,447,6177184594155,255,33107082919101])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,405,407,415,447,479,511],30,511,-35447936558829,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3692494058379,0,24935449486196,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,405,407,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3690752897180,0,24933708324997,[(0, 1741161199)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,405,407,415,447,479,511]⟩] [⟨2,3690752897180,0,24933708324997,[(0, 1741161199)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3689011735981,0,24930226002599,[(2, 3482322398),(1, 3482322398)],[3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3689011735981,0,24930226002599,[(1, 3482322398)],[5,7,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,405,407,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3687270574782,0,24925002519002,[(5, 5223483597),(3, 5223483597)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4664714800263,0,28834779420926,[(3, -2927109192846)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4662973639064,0,28827814776130,[(11, 6964644796),(7, -3902812257128)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,3933395162133,0,30028706874286,[(5, -733150278456)],[21,23,31,63,95,127,149,151,159,191,223,255,405,407,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3931654000934,0,30021742229490,[(21, 6964644796),(7, -977533704608)],[23,31,63,95,127,151,159,191,223,255,407,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,4907357065216,0,34900257550900,[(23, -4878515321410),(15, -1221917130760)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,987568691153,0,10450790036575,[(15, 18377024739555)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1231952117305,0,12847827863434,[(47, -1466300556912),(31, 22052429687466)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨13,3978360956468,0,28393802467266,[(11, 2745415375180)],[75,79,95,111,127,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,3976619795269,0,28385096661271,[(75, 8705805995),(15, 3431769218975)],[79,95,111,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,4221003221421,0,33771185592246,[(79, -1466300556912),(31, 4118123062770)],[95,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,301214847358,0,6332666973805,[(79, 22052429687466),(47, 4118123062770)],[111,127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,545598273510,0,8043350956869,[(111, -1710683983064),(95, 25727834635377),(63, 4804476906565)],[127,255,511]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨18,7066361657412,0,47153773538608,[(21, -12531865981116)],[149,151,159,191,223,255,405,407,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,7064620496213,0,50821891340203,[(149, 8705805995),(23, -15664832476395)],[151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,8040323560495,0,61330377558966,[(151, -5854218385692),(31, -18797798971674)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,4364918612584,0,35605702744467,[(159, 25727834635377),(63, -21930765466953)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,7353969716700,0,62507162681511,[(159, 4804476906565),(95, -21930765466953)],[223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,3678564768789,0,33107082919101,[(223, 29403239583288),(191, 5490830750360),(127, -25063731962232)],[255,511]⟩] (List.replicate 149 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,3387796888623,0,28760949694663,[(149, 18392823843945)],[405,407,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨25,3386055727424,0,28750502727469,[(405, 10446967194),(151, 22071388612734)],[407,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,4361758791706,0,35580424177443,[(407, -6829921449974),(159, 25749953381523)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,686353843795,0,6177184594155,[(415, 29403239583288),(191, 29428518150312)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,3675404947911,0,33078644531199,[(415, 5490830750360),(223, 29428518150312)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(479, 33078644531199),(447, 6177184594155),(255, 33107082919101)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,405,407,415,447,479]⟩
def initial : Sparse.Cells := [(29, 198, 233383692266858),(28, 50, -1377977521719357),(27, 48, -311498801711353),(26, 20, -678207859885977),(25, 6, -176719837492005),(24, 1, -30314905490859),(23, 100, -3338285363291922),(22, 30, -1692441821349940),(21, 28, -1045354241699872),(20, 14, -821007841035450),(19, 5, -256772322032010),(18, 1, -48707729334804),(17, 42, -583653006337086),(16, 12, -176723050840750),(15, 16, -587804409535152),(14, 7, -248819176871784),(13, 2, -71248813785796),(12, 14, -277505369022358),(11, 5, -102861497095078),(10, 9, -365784236329914),(9, 4, -145413968597621),(8, 1, -36175863353688),(7, 5, -194746620792853),(6, 2, -76739644536156),(5, 3, -106312468774905),(4, 1, -35442713075232),(3, 2, -70885426150464),(2, 1, -35446195397630),(1, 1, -35446195397630),(0, 1, -35447936558829)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,44,[]⟩,⟨5,37,[]⟩]
def batchB002 : List Choice := [⟨7,29,[]⟩,⟨11,28,[]⟩,⟨15,20,[]⟩,⟨21,8,[]⟩]
def batchB006 : List Choice := [⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,21,[]⟩,⟨63,4,[]⟩,⟨75,7,[]⟩,⟨79,6,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨405,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R09171

namespace NOTTKernel.R09171
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09171

namespace NOTTKernel.R09171
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09171

namespace NOTTKernel.R09171
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09171

namespace NOTTKernel.R09171
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09171

namespace NOTTKernel.R09171
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09171

namespace NOTTKernel.R09171
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09171

namespace NOTTKernel.R09171
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R09171

namespace NOTTKernel.R09171
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,21,149],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09171
