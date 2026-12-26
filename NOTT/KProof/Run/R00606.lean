import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00606
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,3,31],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003207976184,[],[[534844513316500000,0,2,3],[408798354127300000,0,3,4],[4427300913600000,3,5,6,5],[25964915821300000000,25,6,20,157],[4582823120000000,1,0],[4582823120000000,1,1],[4582823120000000,1,2],[4582823120000000,1,3],[4582823120000000,1,4],[4582823120000000,1,5],[4582823120000000,1,6]]⟩
def wire : List Int := (([7,4,-7223071834120,24,0,0,0,522506292609,0,0,1,1,1,522048010297,0,1,0,458282312,2,1,1,522048010297,0,1,0,458282312,3,2,1,525707117835,0,2,2,-7318215076,1,-7318215076,5,2,1,521589727985,0,1,1,916564624,7,3,1,525248835523] ++ [0,2,5,-10977322614,3,1374846936,9,2,1,521589727985,0,1,1,5349361697789,11,3,1,525248835523,0,2,9,-10977322614,3,5349819980101,13,3,1,521131445673,0,2,9,1374846936,5,1374846936,15,4,1,524790553211,0,3,13,-14636430152,11,1833129248,7,1833129248,19,3]) ++ ([1,525248835523,0,1,3,4089358388209,23,4,1,524790553211,0,2,19,1833129248,7,4089816670521,27,4,1,524790553211,0,2,19,5350278262413,11,1833129248,31,5,1,524332270899,0,3,27,2291411560,23,2291411560,15,2291411560,35,3,1,476858436538,0,1,3,146546043891,39,4] ++ ([1,476400154226,0,2,35,1833129248,7,195394725188,43,4,1,476400154226,0,2,35,5350278262413,11,195394725188,47,5,1,475941871914,0,3,43,2291411560,39,2291411560,15,244243406485,51,4,1,476400154226,0,2,35,4089816670521,19,195394725188,55,5,1,475941871914,0,3,51,2291411560] ++ [39,4090274952833,23,244243406485,59,5,1,475941871914,0,3,51,5350736544725,43,2291411560,27,244243406485,63,6,1,475483589602,0,4,59,2749693872,55,2749693872,47,2749693872,31,293092087782,95,6,1,48848681297,0,1,31,2852901537612,127,7,1,0,0,2,95,341940769079,63,3328385127214])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,95,127],24,127,-7223071834120,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,522506292609,0,3185246981971,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,95,127]⟩] [⟨1,522048010297,0,3184788699659,[(0, 458282312)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,95,127]⟩]) (HAppend.hAppend [⟨2,522048010297,0,3193023479359,[(0, 458282312)],[2,3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,95,127]⟩] (HAppend.hAppend [⟨3,525707117835,0,3200341694435,[(2, -7318215076),(1, -7318215076)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,521589727985,0,3183872135035,[(1, 916564624)],[5,7,13,15,23,31,39,47,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,525248835523,0,3198966847499,[(5, -10977322614),(3, 1374846936)],[7,15,23,31,39,47,55,63,95,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,521589727985,0,3183872135035,[(1, 5349361697789)],[9,11,13,15,27,31,43,47,59,63,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,525248835523,0,3198966847499,[(9, -10977322614),(3, 5349819980101)],[11,15,27,31,43,47,59,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,521131445673,0,3182497288099,[(9, 1374846936),(5, 1374846936)],[13,15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,524790553211,0,3197133718251,[(13, -14636430152),(11, 1833129248),(7, 1833129248)],[15,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,525248835523,0,3198966847499,[(3, 4089358388209)],[19,23,27,31,51,55,59,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,524790553211,0,3197133718251,[(19, 1833129248),(7, 4089816670521)],[23,31,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,524790553211,0,3197133718251,[(19, 5350278262413),(11, 1833129248)],[27,31,59,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,524332270899,0,3194842306691,[(27, 2291411560),(23, 2291411560),(15, 2291411560)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,476858436538,0,3335259361894,[(3, 146546043891)],[35,39,43,47,51,55,59,63,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,476400154226,0,3333426232646,[(35, 1833129248),(7, 195394725188)],[39,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,476400154226,0,3333426232646,[(35, 5350278262413),(11, 195394725188)],[43,47,59,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,475941871914,0,3331134821086,[(43, 2291411560),(39, 2291411560),(15, 244243406485)],[47,63,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,476400154226,0,3333426232646,[(35, 4089816670521),(19, 195394725188)],[51,55,59,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,475941871914,0,3331134821086,[(51, 2291411560),(39, 4090274952833),(23, 244243406485)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,475941871914,0,3331134821086,[(51, 5350736544725),(43, 2291411560),(27, 244243406485)],[59,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨21,475483589602,0,3328385127214,[(59, 2749693872),(55, 2749693872),(47, 2749693872),(31, 293092087782)],[63,127]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,48848681297,0,341940769079,[(31, 2852901537612)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(95, 341940769079),(63, 3328385127214)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,95]⟩
def initial : Sparse.Cells := [(23, 82, 50879077825239),(22, 18, -1968603278908),(21, 64, -166323900880971),(20, 14, 1014097766433),(19, 14, -41160265767693),(18, 4, -11877495411918),(17, 18, -78259045421975),(16, 5, -8524483495795),(15, 5, -35266709161620),(14, 2, -14166771445986),(13, 18, -53320830955924),(12, 5, -1219543594979),(11, 5, -15697818636985),(10, 2, -6281146757350),(9, 8, -36444714132040),(8, 2, -9092199147331),(7, 3, -5644452750199),(6, 1, -1873251854019),(5, 3, -21689788149694),(4, 1, -7221696987184),(3, 2, -14459863533768),(2, 1, -7222613551808),(1, 1, -7222613551808),(0, 1, -7223071834120)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,49,[]⟩,⟨2,35,[]⟩]
def batchB002 : List Choice := [⟨3,20,[]⟩,⟨5,43,[1,20,27]⟩,⟨7,10,[]⟩,⟨9,0,[]⟩,⟨11,2,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]
def batchB013 : List Choice := [⟨35,8,[]⟩,⟨39,4,[]⟩,⟨43,0,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB013))⟩
end NOTTKernel.R00606

namespace NOTTKernel.R00606
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00606

namespace NOTTKernel.R00606
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00606

namespace NOTTKernel.R00606
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00606

namespace NOTTKernel.R00606
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00606

namespace NOTTKernel.R00606
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00606

namespace NOTTKernel.R00606
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00606

namespace NOTTKernel.R00606
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB013))
end NOTTKernel.R00606

namespace NOTTKernel.R00606
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,3,31],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00606
