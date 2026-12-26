import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,9,55],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024082715232,[],[[235328454043100000,4,1,2],[30939954690950000,7,4,5],[72936226069000000,4,6,7],[913677342385000000000,5,5,7],[2909680387399000000,27,8688],[30103394040000000,1,0],[30103394040000000,1,1],[30103394040000000,1,2],[30103394040000000,1,3],[30103394040000000,1,4],[30103394040000000,1,5],[30103394040000000,1,6],[30103394040000000,1,7]]⟩
def wire : List Int := (([8,6,-23190821995522,29,0,0,0,3105082217170,-17458082324394,0,1,1,0,3273390992310,-17458082324394,1,0,-168308775140,2,1,1,577468222792,0,1,0,2527613994378,3,2,1,745776997932,0,2,2,-336617550280,1,5055227988756,5,2,1,7135035995023,-17458082324394,1,1,-7723290005426,7,3,1,4607422000645] ++ ([0,2,5,7582841983134,3,-11584935008139,9,2,1,3323478225485,-17458082324394,1,1,-100174466350,11,3,1,795864231107,0,2,9,7582841983134,3,-150261699525,13,3,1,7185123228198,-17458082324394,2,9,-11584935008139,5,-150261699525,15,4,1,4657509233820,0,3,13,10110455977512,11,-15446580010852,7,-200348932700,23,4] ++ [1,741403618303,0,1,7,15464073529368,31,5,1,791490851478,0,2,23,-250436165875,15,19330091911710,37,3,1,8398666439944,-17458082324394,1,5,-3790891334763,39,4,1,5871052445566,0,2,37,10110455977512,7,-5054521779684,45,4,1,8448753673119,-17458082324394,2,37,-200348932700,13,-5054521779684,47,5,1,5921139678741])) ++ ([0,3,45,12638069971890,39,-250436165875,15,-6318152224605,55,5,1,2058131635803,0,2,39,19064604048815,23,-6583640087500,63,6,1,2108218868978,0,3,55,-300523399050,47,22877524858578,31,-7900368105000,73,3,1,2538008052813,-17458082324394,1,9,2356410518016,75,4,1,10394058435,0,2,73,10110455977512,11,3141880690688] ++ ([77,4,1,6399653055526,-17458082324394,2,73,-15446580010852,13,3141880690688,79,5,1,3872039061148,0,3,77,12638069971890,75,-19308225013565,15,3927350863360,95,6,1,6020678806,0,2,79,23196110294052,31,4712821036032,109,5,1,7663283500447,-17458082324394,2,77,-6318152224605,45,3927350863360,111,6,1,5135669506069,0,3] ++ [109,15165683966268,79,-7581782669526,47,4712821036032,127,7,1,1322748696306,0,3,111,26690445668341,95,-9217096122500,63,5498291208704,183,6,1,735382939497,0,1,55,7936492177836,191,7,1,785470172672,0,2,183,-350610632225,63,9259240874142,255,8,1,0,0,2,191,6283761381376,127,10581989570448])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,183,191,255],29,255,-23190821995522,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3105082217170,-17458082324394,10435394163696,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,183,191,255]⟩] (HAppend.hAppend [⟨1,3273390992310,-17458082324394,13299625708354,[(0, -168308775140)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,183,191,255]⟩] [⟨2,577468222792,0,7907780169318,[(0, 2527613994378)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,183,191,255]⟩])) (HAppend.hAppend [⟨3,745776997932,0,8244397719598,[(2, -336617550280),(1, 5055227988756)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,7135035995023,-17458082324394,28874193830607,[(1, -7723290005426)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4607422000645,0,21291351847473,[(5, 7582841983134),(3, -11584935008139)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3323478225485,-17458082324394,15977501402257,[(1, -100174466350)],[9,11,13,15,31,45,47,63,73,75,77,79,95,109,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,795864231107,0,8394659419123,[(9, 7582841983134),(3, -150261699525)],[11,15,31,47,63,75,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,7185123228198,-17458082324394,35518262373202,[(9, -11584935008139),(5, -150261699525)],[13,15,31,45,47,63,77,79,95,109,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4657509233820,0,25407806395690,[(13, 10110455977512),(11, -15446580010852),(7, -200348932700)],[15,31,47,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,741403618303,0,5827278318105,[(7, 15464073529368)],[23,31,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,791490851478,0,6077714483980,[(23, -250436165875),(15, 19330091911710)],[31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨12,8398666439944,-17458082324394,43044702953314,[(5, -3790891334763)],[37,39,45,47,55,63,109,111,127,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,5871052445566,0,32934246975802,[(37, 10110455977512),(7, -5054521779684)],[39,47,55,63,111,127,183,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,8448753673119,-17458082324394,51058597085986,[(37, -200348932700),(13, -5054521779684)],[45,47,63,109,111,127,191,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5921139678741,0,38420527114096,[(45, 12638069971890),(39, -250436165875),(15, -6318152224605)],[47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2058131635803,0,13869642926987,[(39, 19064604048815),(23, -6583640087500)],[55,63,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,2108218868978,0,15543002255518,[(55, -300523399050),(47, 22877524858578),(31, -7900368105000)],[63,127,191,255]⟩] (List.replicate 9 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,2538008052813,-17458082324394,15363234705947,[(9, 2356410518016)],[73,75,77,79,95,109,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,10394058435,0,5252778728435,[(73, 10110455977512),(11, 3141880690688)],[75,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,6399653055526,-17458082324394,37199073713890,[(73, -15446580010852),(13, 3141880690688)],[77,79,95,109,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,3872039061148,0,24561003742000,[(77, 12638069971890),(75, -19308225013565),(15, 3927350863360)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6020678806,0,1364893447948,[(79, 23196110294052),(31, 4712821036032)],[95,127,255]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,7663283500447,-17458082324394,52438119205057,[(77, -6318152224605),(45, 3927350863360)],[109,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨24,5135669506069,0,37272435238789,[(109, 15165683966268),(79, -7581782669526),(47, 4712821036032)],[111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1322748696306,0,10581989570448,[(111, 26690445668341),(95, -9217096122500),(63, 5498291208704)],[127,255]⟩] (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨26,735382939497,0,5933150749151,[(55, 7936492177836)],[183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,785470172672,0,6283761381376,[(183, -350610632225),(63, 9259240874142)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(191, 6283761381376),(127, 10581989570448)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,183,191]⟩
def initial : Sparse.Cells := [(28, 135, 323273474212331),(27, 40, -210719726569160),(26, 7, -53417613991799),(25, 95, -722646263666109),(24, 36, -1048598377071818),(23, 6, -319923161423018),(22, 26, -116300254358327),(21, 15, -395940720681840),(20, 3, -148916883042418),(19, 4, -57047511655678),(18, 1, -38560977043390),(17, 33, -460402786998472),(16, 7, -108973059236651),(15, 15, -485442668208522),(14, 3, -163833874296865),(13, 4, -125899598614953),(12, 1, -52331394435245),(11, 11, -120142219483619),(10, 3, -39580956554458),(9, 8, -234450689725216),(8, 2, -101193087369552),(7, 3, -55480714986258),(6, 1, -40917387561406),(5, 3, -85973177142562),(4, 1, -48540503100482),(3, 2, -39303728333330),(2, 1, -20663208001144),(1, 1, -40817213095056),(0, 1, -40648904319916)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,88,[]⟩]
def batchB001 : List Choice := [⟨3,42,[]⟩,⟨5,23,[]⟩,⟨7,11,[]⟩]
def batchB004 : List Choice := [⟨9,58,[]⟩,⟨11,10,[]⟩,⟨13,8,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,15,[]⟩,⟨31,4,[]⟩,⟨37,1,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,0,[]⟩,⟨73,13,[]⟩,⟨75,3,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨183,1,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 batchB008))⟩
end NOTTKernel.R05475

namespace NOTTKernel.R05475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05475

namespace NOTTKernel.R05475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05475

namespace NOTTKernel.R05475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05475

namespace NOTTKernel.R05475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05475

namespace NOTTKernel.R05475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05475

namespace NOTTKernel.R05475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05475

namespace NOTTKernel.R05475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05475

namespace NOTTKernel.R05475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 passB008))
end NOTTKernel.R05475

namespace NOTTKernel.R05475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,9,55],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05475
