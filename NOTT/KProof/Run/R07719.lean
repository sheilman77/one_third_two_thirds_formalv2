import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,191],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10050405593500,[],[[5000000000000000,12,5,7],[250000000000000000000,26,8,20,177],[56006215000000000,1,0],[56006215000000000,1,1],[56006215000000000,1,2],[56006215000000000,1,3],[56006215000000000,1,4],[56006215000000000,1,5],[56006215000000000,1,6],[56006215000000000,1,7],[56006215000000000,1,8]]⟩
def wire : List Int := (([9,1,-37747579584711,22,0,0,0,5050405593500,0,0,1,1,1,5044804972000,0,1,0,5600621500,2,1,1,5044804972000,0,1,0,5600621500,3,2,1,5039204350500,0,2,2,11201243000,1,11201243000,5,2,1,5039204350500,0,1,1,11201243000,7,3,1,5033603729000] ++ [0,2,5,16801864500,3,16801864500,15,4,1,5028003107500,0,1,7,22402486000,23,4,1,5028003107500,0,1,7,22402486000,31,5,1,5022402486000,0,2,23,28003107500,15,28003107500,47,5,1,22402486000,0,1,15,25028003107500,63,6,1,16801864500,0,2,47,33603729000]) ++ ([31,30033603729000,79,5,1,5022402486000,0,1,15,28003107500,95,6,1,5016801864500,0,2,79,33603729000,31,33603729000,111,6,1,16801864500,0,2,79,30033603729000,47,33603729000,127,7,1,11201243000,0,3,111,39204350500,95,35039204350500,63,39204350500,151,5,1,10022402486000,0,1] ++ ([23,-24971996892500,159,6,1,10016801864500,0,2,151,33603729000,31,-29966396271000,191,7,1,5011201243000,0,2,159,35039204350500,63,-34960795649500,223,7,1,10011201243000,0,2,159,39204350500,95,-34960795649500,255,8,1,5005600621500,0,3,223,40044804972000,191,44804972000,127,-39955195028000,447,8,1,5600621500] ++ [0,1,191,40044804972000,511,9,1,0,0,2,447,50405593500,255,45050405593500])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511],22,511,-37747579584711,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5050405593500,0,30252027967500,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩] [⟨1,5044804972000,0,30246427346000,[(0, 5600621500)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,5044804972000,0,30246427346000,[(0, 5600621500)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩] (HAppend.hAppend [⟨3,5039204350500,0,30235226103000,[(2, 11201243000),(1, 11201243000)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5039204350500,0,30235226103000,[(1, 11201243000)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5033603729000,0,30218424238500,[(5, 16801864500),(3, 16801864500)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5028003107500,0,30196021752500,[(7, 22402486000)],[15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5028003107500,0,35196021752500,[(7, 22402486000)],[23,31,63,95,127,151,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,5022402486000,0,35168018645000,[(23, 28003107500),(15, 28003107500)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,22402486000,0,5168018645000,[(15, 25028003107500)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,16801864500,0,5134414916000,[(47, 33603729000),(31, 30033603729000)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5022402486000,0,35168018645000,[(15, 28003107500)],[79,95,111,127,223,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5016801864500,0,40134414916000,[(79, 33603729000),(31, 33603729000)],[95,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,16801864500,0,5134414916000,[(79, 30033603729000),(47, 33603729000)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,11201243000,0,5095210565500,[(111, 39204350500),(95, 35039204350500),(63, 39204350500)],[127,255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨15,10022402486000,0,75168018645000,[(23, -24971996892500)],[151,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,10016801864500,0,75134414916000,[(151, 33603729000),(31, -29966396271000)],[159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,5011201243000,0,40095210565500,[(159, 35039204350500),(63, -34960795649500)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,10011201243000,0,85095210565500,[(159, 39204350500),(95, -34960795649500)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5005600621500,0,45050405593500,[(223, 40044804972000),(191, 44804972000),(127, -39955195028000)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨20,5600621500,0,50405593500,[(191, 40044804972000)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 50405593500),(255, 45050405593500)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(21, 78, 420346973857542),(20, 18, 44172770207202),(19, 60, -2327757432642660),(18, 18, -1246633719288798),(17, 18, -676633719288798),(16, 9, -593669698798899),(15, 3, -187990710786633),(14, 24, -167178292385064),(13, 6, -60779799199266),(12, 9, -338669698798899),(11, 3, -112990710786633),(10, 9, -83669698798899),(9, 3, -37990710786633),(8, 6, -225981421573266),(7, 3, -113074720109133),(6, 3, -113074720109133),(5, 3, -113141927567133),(4, 1, -37730777720211),(3, 2, -75461555440422),(2, 1, -37741978963211),(1, 1, -37741978963211),(0, 1, -37747579584711)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,27,[]⟩,⟨2,26,[]⟩,⟨3,25,[]⟩]
def batchB003 : List Choice := [⟨5,25,[]⟩,⟨7,24,[]⟩,⟨15,22,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩]
def batchB008 : List Choice := [⟨47,20,[]⟩,⟨63,4,[]⟩,⟨79,4,[]⟩,⟨95,0,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R07719

namespace NOTTKernel.R07719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07719

namespace NOTTKernel.R07719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07719

namespace NOTTKernel.R07719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07719

namespace NOTTKernel.R07719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07719

namespace NOTTKernel.R07719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07719

namespace NOTTKernel.R07719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07719

namespace NOTTKernel.R07719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB008))
end NOTTKernel.R07719

namespace NOTTKernel.R07719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,191],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07719
