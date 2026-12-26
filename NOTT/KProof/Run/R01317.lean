import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,11],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004947240552,[],[[28886263822800000,0,1,2],[747624361458400000,0,2,3],[59738822903200000,4,1,2],[5973882290320000,7,2,3],[4427290600940000,7,5,6],[29869411451600000000,25,6,20,157],[7067486500000000,1,0],[7067486500000000,1,1],[7067486500000000,1,2],[7067486500000000,1,3],[7067486500000000,1,4],[7067486500000000,1,5],[7067486500000000,1,6]]⟩
def wire : List Int := (([7,4,-6728391416675,17,0,0,0,645825332653,0,0,1,1,1,837089291403,0,1,0,-191263958750,2,1,1,4240491898,0,1,0,641584840755,3,2,1,195504450648,0,2,2,-382527917500,1,1283169681510,5,2,1,644411835354,0,1,1,674217550326,7,3,1,2826994599] ++ [0,2,5,1924754522265,3,578032368147,9,2,1,1433770771785,0,1,1,6282880653820,11,3,1,902226238917,0,2,9,1594633598604,3,5356078249777,13,3,1,1241093315736,0,2,9,866895006375,5,-1790044441146,15,4,1,709548782868,0,3,13,2126178131472,11,770709824196,7,-2826887153076,23,4]) ++ ([1,2120245949,0,1,7,2826994600,31,5,1,708842034218,0,2,23,-3533608941345,15,3533743250,63,6,1,155365917588,0,1,31,3320856699780,75,4,1,746860321329,0,1,11,621463670352,79,5,1,554182865280,0,2,75,963387280245,15,776829587940,95,6,1,553476116630,0,2] ++ [79,4240491900,31,932195505528,127,7,1,0,0,2,95,3874332816410,63,1087561423116]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,75,79,95,127],17,127,-6728391416675,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,645825332653,0,1714725467553,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,75,79,95,127]⟩] (HAppend.hAppend [⟨1,837089291403,0,2738838225808,[(0, -191263958750)],[1,3,5,7,9,11,13,15,23,31,63,75,79,95,127]⟩] [⟨2,4240491898,0,1073140626798,[(0, 641584840755)],[2,3,7,11,15,23,31,63,75,79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,195504450648,0,1455668544298,[(2, -382527917500),(1, 1283169681510)],[3,7,11,15,23,31,63,75,79,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,644411835354,0,2802390698416,[(1, 674217550326)],[5,7,13,15,23,31,63,79,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2826994599,0,877636176151,[(5, 1924754522265),(3, 578032368147)],[7,15,23,31,63,79,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1433770771785,0,6777295288946,[(1, 6282880653820)],[9,11,13,15,31,63,75,79,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,902226238917,0,5182661690342,[(9, 1594633598604),(3, 5356078249777)],[11,15,31,63,75,79,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1241093315736,0,6538129997618,[(9, 866895006375),(5, -1790044441146)],[13,15,31,63,79,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,709548782868,0,4411951866146,[(13, 2126178131472),(11, 770709824196),(7, -2826887153076)],[15,31,63,79,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2120245949,0,874809181551,[(7, 2826994600)],[23,31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,708842034218,0,4408418122896,[(23, -3533608941345),(15, 3533743250)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,155365917588,0,1087561423116,[(31, 3320856699780)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨13,746860321329,0,4841960588555,[(11, 621463670352)],[75,79,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,554182865280,0,3878573308310,[(75, 963387280245),(15, 776829587940)],[79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,553476116630,0,3874332816410,[(79, 4240491900),(31, 932195505528)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(95, 3874332816410),(63, 1087561423116)],[127]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,75,79,95]⟩
def initial : Sparse.Cells := [(16, 33, 26609728923409),(15, 22, -55855896471529),(14, 11, -14894396525299),(13, 3, 1428586200274),(12, 11, -14732872220358),(11, 11, -51262295917938),(10, 3, -15261957770075),(9, 8, -25427781269828),(8, 2, -7805361981475),(7, 3, -435804810782),(6, 1, -636774721605),(5, 3, -15270438753875),(4, 1, -6245437825099),(3, 2, -12105820187335),(2, 1, -6086806575920),(1, 1, -6919655375425),(0, 1, -6728391416675)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,49,[]⟩]
def batchB001 : List Choice := [⟨2,82,[45,46,59,62,65,68,72,78,81]⟩]
def batchB002 : List Choice := [⟨3,23,[]⟩,⟨5,48,[1,18,20,33,37,43,46,47]⟩]
def batchB004 : List Choice := [⟨7,54,[1,2,3,10,11,19,20,23,29,30,33,34,37,38,44,45,48,49,52,53]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,15,[1,2,5,6,9,10,13,14]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R01317

namespace NOTTKernel.R01317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01317

namespace NOTTKernel.R01317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01317

namespace NOTTKernel.R01317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01317

namespace NOTTKernel.R01317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01317

namespace NOTTKernel.R01317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01317

namespace NOTTKernel.R01317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01317

namespace NOTTKernel.R01317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01317

namespace NOTTKernel.R01317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R01317

namespace NOTTKernel.R01317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,11],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01317
