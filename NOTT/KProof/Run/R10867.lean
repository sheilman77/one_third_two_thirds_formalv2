import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10867
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,0,7],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003034820220,[],[[58472454900600000,0,2,3],[534076090011700000,0,3,4],[372805464626700000,0,4,5],[3236170577540000000,1,5],[2334865022600000,4,4,5],[5058033700000000,1,0],[5058033700000000,1,1],[5058033700000000,1,2],[5058033700000000,1,3],[5058033700000000,1,4]]⟩
def wire : List Int := (([6,3,-5605154108298,18,0,0,0,327845856339,0,0,1,1,1,327340052969,0,1,0,505803370,3,2,1,326834249599,0,1,1,1011606740,5,2,1,326834249599,0,1,1,1011606740,7,3,1,328028227966,0,2,5,-3581935101,3,-3581935101,11,3,1,326328446229] ++ [0,1,3,586241959116,15,4,1,327522424596,0,2,11,-4775913468,7,2023213480,16,1,1,302291621007,0,1,0,5366315135449,17,2,1,301785817637,0,2,16,1011606740,1,5391869370781,19,3,1,301280014267,0,2,17,1517410110,3,5417423606113,21,3,1,301280014267,0,2]) ++ ([17,1517410110,5,5417423606113,23,4,1,302473992634,0,3,21,-4775913468,19,-4775913468,7,5442977841445,27,4,1,300774210897,0,2,19,586747762486,11,102216941328,31,5,1,301968189264,0,3,27,-5969891835,23,2529016850,15,127771176660,39,4,1,26060038702,0,1,7,4935927403323,47,5] ++ [1,25554235332,0,2,39,2529016850,15,5237895592587,55,5,1,505803370,0,2,39,5468532076777,23,1509840946320,63,6,1,0,0,3,55,3034820220,47,153325411992,31,1811809135584]))
def view : Image := ⟨[0,1,3,5,7,11,15,16,17,19,21,23,27,31,39,47,55,63],18,63,-5605154108298,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,327845856339,0,1939539000733,[],[0,1,3,5,7,11,15,16,17,19,21,23,27,31,39,47,55,63]⟩] [⟨1,327340052969,0,1939033197363,[(0, 505803370)],[1,3,5,7,11,15,17,19,21,23,27,31,39,47,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨2,326834249599,0,1938021590623,[(1, 1011606740)],[3,7,11,15,19,23,27,31,39,47,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨3,326834249599,0,1938021590623,[(1, 1011606740)],[5,7,15,21,23,31,39,47,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,328028227966,0,1941603525724,[(5, -3581935101),(3, -3581935101)],[7,15,23,31,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨5,326328446229,0,1908056185077,[(3, 586241959116)],[11,15,27,31,47,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,327522424596,0,1939580312244,[(11, -4775913468),(7, 2023213480)],[15,31,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨7,302291621007,0,1510628869922,[(0, 5366315135449)],[16,17,19,21,23,27,31,55,63]⟩] [⟨8,301785817637,0,1509617263182,[(16, 1011606740),(1, 5391869370781)],[17,19,21,23,27,31,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,301280014267,0,1508099853072,[(17, 1517410110),(3, 5417423606113)],[19,23,27,31,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,301280014267,0,1508099853072,[(17, 1517410110),(5, 5417423606113)],[21,23,31,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,302473992634,0,1512875766540,[(21, -4775913468),(19, -4775913468),(7, 5442977841445)],[23,31,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,300774210897,0,1805839243749,[(19, 586747762486),(11, 102216941328)],[27,31,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,301968189264,0,1811809135584,[(27, -5969891835),(23, 2529016850),(15, 127771176660)],[31,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,26060038702,0,155854428842,[(7, 4935927403323)],[39,47,55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,25554235332,0,153325411992,[(39, 2529016850),(15, 5237895592587)],[47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,505803370,0,3034820220,[(39, 5468532076777),(23, 1509840946320)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,0,0,0,[(55, 3034820220),(47, 153325411992),(31, 1811809135584)],[63]⟩])))))).toArray,[1,3,5,7,11,15,16,17,19,21,23,27,31,39,47,55]⟩
def initial : Sparse.Cells := [(17, 30, 24899895524922),(16, 10, 20048503055464),(15, 5, -1856399140629),(14, 2, -1342582459932),(13, 15, -21266320685833),(12, 4, -3788719082397),(11, 8, -1624706208718),(10, 3, -633784572111),(9, 3, -633784572111),(8, 2, -450606300256),(7, 1, -238838972849),(6, 3, -16232561492158),(5, 1, -5017394739072),(4, 2, -11214437266578),(3, 1, -5603636698188),(2, 1, -5603636698188),(1, 1, -5604648304928),(0, 1, -5605154108298)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,62,[49,50,52,53,54,58,60]⟩]
def batchB001 : List Choice := [⟨3,40,[13,22,23,25,26,27,28,30,31,33,34,36,37,39]⟩,⟨5,44,[13,14,16,17,18,19,21,22,23,24,26,27,28,29,31,32,33,34,36,37,38,39,41,42,43]⟩]
def batchB003 : List Choice := [⟨7,37,[4,5,7,8,9,10,14,15,16,17,19,20,21,22,24,25,26,27,29,30,31,32,34,35,36]⟩,⟨11,16,[1,12]⟩,⟨15,6,[1,2]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]
def hB013P00000_1 : List Nat := (steps [(8,86,0,66168674982674238600154120969891931308638771808809066645406762471766840611401)])
def hB013P00000_2 : List Nat := [97,98,99,100]
def batchB013 : List Choice := [⟨39,101,(HAppend.hAppend hB013P00000_1 hB013P00000_2)⟩]
def batchB014 : List Choice := [⟨47,8,[1,2,3,4,5,6,7]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB013 batchB014)))⟩
end NOTTKernel.R10867

namespace NOTTKernel.R10867
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10867

namespace NOTTKernel.R10867
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10867

namespace NOTTKernel.R10867
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10867

namespace NOTTKernel.R10867
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10867

namespace NOTTKernel.R10867
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10867

namespace NOTTKernel.R10867
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10867

namespace NOTTKernel.R10867
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB013P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 4, 49655084758361853246606623126638745542741969864992156526346983642838431470028048577784245989157848737710150299658134059421713)] 2 96295)]
theorem rootB013 : Sparse.beginGate view 39 = some sB013P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB013P00000_1 : Sparse.Jobs := [(Sparse.frame 121 [(140737488355328, 2, 45382652406802081369064287288176108189636673067942955769507857)] 1 47)]
theorem passB013P00000_1 : Sparse.Segment view sB013P00000_0 0 hB013P00000_1 sB013P00000_1 96 :=
  FilterStep.segment view sB013P00000_0 0 hB013P00000_1 sB013P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB013P00000_2 : Sparse.Segment view sB013P00000_1 96 hB013P00000_2 [] 101 :=
  FilterStep.segment view sB013P00000_1 96 hB013P00000_2 [] 5 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10867

namespace NOTTKernel.R10867
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 39 rootB013 (Sparse.join passB013P00000_1 passB013P00000_2)
end NOTTKernel.R10867

namespace NOTTKernel.R10867
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10867

namespace NOTTKernel.R10867
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB013 passB014)))
end NOTTKernel.R10867

namespace NOTTKernel.R10867
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,0,7],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10867
