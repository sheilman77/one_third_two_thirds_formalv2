import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,23,47,87],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009575928990,[],[[49999333342220000,7,3,4],[2500033332889000000000,5,4,6],[133331556000000000,5,6,8],[12499500006665000000,32,8,200,1849,9245,3],[10639921100000000,1,0],[10639921100000000,1,1],[10639921100000000,1,2],[10639921100000000,1,3],[10639921100000000,1,4],[10639921100000000,1,5],[10639921100000000,1,6],[10639921100000000,1,7],[10639921100000000,1,8]]⟩
def wire : List Int := (([9,7,-21506750640414,21,0,0,0,2509475930322,0,0,1,1,0,2508411938212,0,1,0,1063992110,2,1,0,2508411938212,0,1,0,1063992110,3,2,1,2507347946102,0,2,2,2127984220,1,2127984220,5,2,1,2507347946102,0,1,1,2127984220,7,3,1,6249050717102] ++ [0,2,5,-11225108313000,3,-11225108313000,15,4,1,5319960550,0,1,7,24974923026208,23,4,1,6247986724992,0,1,7,4255968440,31,5,1,4255968440,0,2,23,31218653782760,15,5319960550,47,5,1,4255968440,0,1,15,5319960550,63,6,1,3191976330,0,2,47,6383952660]) ++ ([31,6383952660,87,5,1,8746689402659,0,1,23,-12493513388335,95,6,1,2502958646107,0,2,87,37462384539312,31,-14992216066002,127,7,1,2501894653997,0,2,95,7447944770,63,-17490918743669,175,6,1,3191976330,0,1,47,6383952660,191,7,1,2127984220,0,2,175,7447944770,63,7447944770] ++ [255,8,1,2500830661887,0,2,191,-19989621421336,127,8511936880,343,6,1,6245858740772,0,1,87,15004983971322,351,7,1,2127984220,0,2,343,43706115295864,95,17505814633209,383,8,1,1063992110,0,2,351,8511936880,127,20006645295096,511,9,1,0,0,2,383,9575928990,255,22507475956983]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,87,95,127,175,191,255,343,351,383,511],21,511,-21506750640414,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2509475930322,0,16290013083165,[],[0,1,2,3,5,7,15,23,31,47,63,87,95,127,175,191,255,343,351,383,511]⟩] [⟨1,2508411938212,0,16288949091055,[(0, 1063992110)],[1,3,5,7,15,23,31,47,63,87,95,127,175,191,255,343,351,383,511]⟩]) (HAppend.hAppend [⟨2,2508411938212,0,16288949091055,[(0, 1063992110)],[2,3,7,15,23,31,47,63,87,95,127,175,191,255,343,351,383,511]⟩] [⟨3,2507347946102,0,16286821106835,[(2, 2127984220),(1, 2127984220)],[3,7,15,23,31,47,63,87,95,127,175,191,255,343,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2507347946102,0,16286821106835,[(1, 2127984220)],[5,7,15,23,31,47,63,87,95,127,175,191,255,343,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6249050717102,0,27511929419835,[(5, -11225108313000),(3, -11225108313000)],[7,15,23,31,47,63,87,95,127,175,191,255,343,351,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5319960550,0,2537006393627,[(7, 24974923026208)],[15,31,47,63,95,127,175,191,255,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,6247986724992,0,33750340215837,[(7, 4255968440)],[23,31,63,87,95,127,191,255,343,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4255968440,0,2531686433077,[(23, 31218653782760),(15, 5319960550)],[31,63,95,127,191,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,4255968440,0,2531686433077,[(15, 5319960550)],[47,63,127,175,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,3191976330,0,2525302480417,[(47, 6383952660),(31, 6383952660)],[63,127,191,255,383,511]⟩] (List.replicate 23 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,8746689402659,0,54986287038391,[(23, -12493513388335)],[87,95,127,255,343,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,2502958646107,0,17523902499079,[(87, 37462384539312),(31, -14992216066002)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2501894653997,0,20016221224086,[(95, 7447944770),(63, -17490918743669)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨14,3191976330,0,2525302480417,[(47, 6383952660)],[175,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,2127984220,0,2517854535647,[(175, 7447944770),(63, 7447944770)],[191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,2500830661887,0,22507475956983,[(191, -19989621421336),(127, 8511936880)],[255,511]⟩]) (HAppend.hAppend (List.replicate 87 (default : Site)) (HAppend.hAppend [⟨17,6245858740772,0,43724203161734,[(87, 15004983971322)],[343,351,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,2127984220,0,18087865870,[(343, 43706115295864),(95, 17505814633209)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,1063992110,0,9575928990,[(351, 8511936880),(127, 20006645295096)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(383, 9575928990),(255, 22507475956983)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,87,95,127,175,191,255,343,351,383]⟩
def initial : Sparse.Cells := [(20, 60, 80405251104915),(19, 30, 67987098392745),(18, 12, 57049396691859),(17, 3, -90638821276971),(16, 30, -663093403867020),(15, 12, -74087104821426),(14, 3, -23226120112998),(13, 18, -349284056853402),(12, 9, -140982459617643),(11, 3, -135653773190937),(10, 9, -50950360045668),(9, 3, -23245271970978),(8, 6, -27762543648630),(7, 3, -98173233025932),(6, 3, -23261231852628),(5, 3, -98186000931252),(4, 1, -21503558664084),(3, 2, -43007117328168),(2, 1, -21505686648304),(1, 1, -21505686648304),(0, 1, -21506750640414)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,94,[]⟩]
def batchB001 : List Choice := [⟨5,94,[]⟩]
def batchB002 : List Choice := [⟨7,86,[]⟩]
def batchB003 : List Choice := [⟨15,83,[]⟩,⟨23,9,[]⟩]
def batchB005 : List Choice := [⟨31,13,[]⟩,⟨47,20,[]⟩,⟨63,4,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,4,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB005)))⟩
end NOTTKernel.R10348

namespace NOTTKernel.R10348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10348

namespace NOTTKernel.R10348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10348

namespace NOTTKernel.R10348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10348

namespace NOTTKernel.R10348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10348

namespace NOTTKernel.R10348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10348

namespace NOTTKernel.R10348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10348

namespace NOTTKernel.R10348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10348

namespace NOTTKernel.R10348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10348

namespace NOTTKernel.R10348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB005)))
end NOTTKernel.R10348

namespace NOTTKernel.R10348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,23,47,87],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10348
