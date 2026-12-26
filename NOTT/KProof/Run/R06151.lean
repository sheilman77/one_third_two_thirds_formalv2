import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,223],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041585080257,[],[[25000000000000000,7,6,7],[2500000000000000000000,5,7,8],[2500000000000000,12,5,7],[2500000000000000000,27,9418],[46205644730000000,1,0],[46205644730000000,1,1],[46205644730000000,1,2],[46205644730000000,1,3],[46205644730000000,1,4],[46205644730000000,1,5],[46205644730000000,1,6],[46205644730000000,1,7],[46205644730000000,1,8]]⟩
def wire : List Int := (([9,6,-19565106120477,26,0,0,0,2541585080257,-15000000000000,0,1,1,0,2536964515784,-15000000000000,1,0,4620564473,2,1,1,2536964515784,0,1,0,4620564473,3,2,1,2532343951311,0,2,2,9241128946,1,9241128946,5,2,1,2532343951311,-15000000000000,1,1,9241128946,7,3,1,2527723386838] ++ ([0,2,5,13861693419,3,13861693419,9,2,1,2532343951311,-15000000000000,1,1,9241128946,11,3,1,2527723386838,0,2,9,13861693419,3,13861693419,13,3,1,2527723386838,-15000000000000,2,9,13861693419,5,13861693419,15,4,1,2523102822365,0,3,13,18482257892,11,18482257892,7,18482257892,23,4] ++ [1,5644477822365,0,1,7,-12467017742108,31,5,1,5639857257892,0,2,23,23102822365,15,-15583772177635,39,4,1,23102822365,0,1,7,10018482257892,47,5,1,18482257892,0,2,39,23102822365,15,12523102822365,55,5,1,3139857257892,0,2,39,-15583772177635,23,12523102822365,63,6,1,3135236693419])) ++ ([0,3,55,27723386838,47,-18700526613162,31,15027723386838,95,6,1,2513861693419,0,1,31,18755973386838,127,7,1,9241128946,0,2,95,17532343951311,63,21881968951311,151,5,1,5639857257892,0,1,23,23102822365,159,6,1,5635236693419,0,2,151,27723386838,31,27723386838,183,6,1,3135236693419] ++ ([0,2,151,15027723386838,55,27723386838,191,7,1,3130616128946,0,3,183,32343951311,159,17532343951311,63,32343951311,223,7,1,2509241128946,0,2,159,21881968951311,95,32343951311,255,8,1,4620564473,0,3,223,20036964515784,191,25007964515784,127,36964515784,479,8,1,2504620564473,0,1,223,36964515784] ++ [511,9,1,0,0,2,479,22541585080257,255,41585080257])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511],26,511,-19565106120477,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2541585080257,-15000000000000,13329300401285,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩] (HAppend.hAppend [⟨1,2536964515784,-15000000000000,13324679836812,[(0, 4620564473)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩] [⟨2,2536964515784,0,13324679836812,[(0, 4620564473)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩])) (HAppend.hAppend [⟨3,2532343951311,0,13315438707866,[(2, 9241128946),(1, 9241128946)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2532343951311,-15000000000000,13315438707866,[(1, 9241128946)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2527723386838,0,13301577014447,[(5, 13861693419),(3, 13861693419)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2532343951311,-15000000000000,15815438707866,[(1, 9241128946)],[9,11,13,15,31,47,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2527723386838,0,15801577014447,[(9, 13861693419),(3, 13861693419)],[11,15,31,47,63,95,127,159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2527723386838,-15000000000000,15801577014447,[(9, 13861693419),(5, 13861693419)],[13,15,31,47,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2523102822365,0,15783094756555,[(13, 18482257892),(11, 18482257892),(7, 18482257892)],[15,31,47,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5644477822365,0,34511344756555,[(7, -12467017742108)],[23,31,55,63,95,127,151,159,183,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,5639857257892,0,36366866934190,[(23, 23102822365),(15, -15583772177635)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,23102822365,0,3283094756555,[(7, 10018482257892)],[39,47,55,63,127,183,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,18482257892,0,3259991934190,[(39, 23102822365),(15, 12523102822365)],[47,63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,3139857257892,0,21988241934190,[(39, -15583772177635),(23, 12523102822365)],[55,63,127,183,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,3135236693419,0,21960518547352,[(55, 27723386838),(47, -18700526613162),(31, 15027723386838)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,2513861693419,0,17610893547352,[(31, 18755973386838)],[95,127,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,9241128946,0,78549596041,[(95, 17532343951311),(63, 21881968951311)],[127,255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨18,5639857257892,0,40109616934190,[(23, 23102822365)],[151,159,183,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5635236693419,0,41960518547352,[(151, 27723386838),(31, 27723386838)],[159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,3135236693419,0,25081893547352,[(151, 15027723386838),(55, 27723386838)],[183,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,3130616128946,0,25049549596041,[(183, 32343951311),(159, 17532343951311),(63, 32343951311)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2509241128946,0,20078549596041,[(159, 21881968951311),(95, 32343951311)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,4620564473,0,41585080257,[(223, 20036964515784),(191, 25007964515784),(127, 36964515784)],[255,511]⟩] (List.replicate 223 (default : Site)))) (HAppend.hAppend [⟨24,2504620564473,0,22541585080257,[(223, 36964515784)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(479, 22541585080257),(255, 41585080257)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479]⟩
def initial : Sparse.Cells := [(25, 140, 629456074313120),(24, 25, -335143144986225),(23, 115, 396277308063365),(22, 25, -336067257880825),(21, 51, -1045323246076883),(20, 9, -184446293398896),(19, 14, -472321039731616),(18, 3, -95943892960146),(17, 39, -104107294087),(16, 11, -170449566931984),(15, 28, -635205454463232),(14, 6, -133751910920292),(13, 11, -84453774187202),(12, 3, -28556701427241),(11, 11, -376765274187202),(10, 3, -96013201427241),(9, 8, -156151203805976),(8, 2, -69074765467278),(7, 3, -58612148200917),(6, 1, -34551244427058),(5, 3, -58612148200917),(4, 1, -34551244427058),(3, 2, -39102488854116),(2, 1, -19560485556004),(1, 1, -34560485556004),(0, 1, -34565106120477)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,29,[]⟩,⟨3,22,[]⟩]
def batchB002 : List Choice := [⟨5,46,[]⟩,⟨7,12,[]⟩,⟨9,31,[]⟩,⟨11,3,[]⟩]
def batchB006 : List Choice := [⟨13,8,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R06151

namespace NOTTKernel.R06151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06151

namespace NOTTKernel.R06151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06151

namespace NOTTKernel.R06151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06151

namespace NOTTKernel.R06151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06151

namespace NOTTKernel.R06151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06151

namespace NOTTKernel.R06151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06151

namespace NOTTKernel.R06151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R06151

namespace NOTTKernel.R06151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,223],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06151
