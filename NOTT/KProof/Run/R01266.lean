import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,15,31],4)
def packet : Insertion.Rows.Replay.Packet := ⟨25080000000000,250834360688020560,[1,1,1,2,1,3,1,3,2,8,3,11,8,19,11,30],[[5389302448962960000000,0,1,2],[10775052678198996000000,0,2,3],[2781416276131680000000,0,5,6],[1393290620701881000000000,11,1],[280533056950674000000000,25,6,20,157],[49086697136400000000,1,0],[49086697136400000000,1,1],[49086697136400000000,1,2],[49086697136400000000,1,3],[49086697136400000000,1,4],[49086697136400000000,1,5],[49086697136400000000,1,6],[1,33,1,1,1393290620701881000000000],[1,34,1,1,54338334207373359000000000],[1,33,3,1,1393290620701881000000000],[1,34,3,0,696645310350940500000000],[1,33,5,1,1393290620701881000000000],[1,34,5,0,1393290620701881000000000],[1,33,7,1,2786581241403762000000000],[1,34,7,0,928860413801254000000000],[1,33,9,1,1393290620701881000000000],[1,34,9,0,1393290620701881000000000],[1,33,11,1,2786581241403762000000000],[1,34,11,0,928860413801254000000000],[1,33,13,1,2786581241403762000000000],[1,34,13,0,1393290620701881000000000],[1,33,15,1,8359743724211286000000000],[1,34,15,0,1044967965526410750000000],[1,33,23,1,2786581241403762000000000],[1,34,23,0,928860413801254000000000],[1,33,31,1,11146324965615048000000000],[1,34,31,0,1013302269601368000000000],[1,33,47,1,8359743724211286000000000],[1,34,47,0,1044967965526410750000000],[1,33,63,1,19506068689826334000000000],[1,34,63,0,1026635194201386000000000],[1,33,95,1,11146324965615048000000000],[1,34,95,0,1013302269601368000000000],[1,33,127,1,30652393655441382000000000],[1,34,127,0,1021746455181379400000000]]⟩
def wire : List Int := (([7,4,-4284286389655,16,0,0,0,225080615112,0,0,1,1,1,224884894629,-2166600247503,1,0,195720483,2,1,1,224884894629,0,1,0,195720483,3,2,1,224689174146,27776926250,2,2,391440966,1,391440966,5,2,1,224689174146,55553852500,1,1,2149236117586,7,3,1,224493453663] ++ [37035901666,2,5,587161449,3,587161449,9,2,1,224689174146,55553852500,1,1,4296664438653,11,3,1,224493453663,37035901666,2,9,587161449,3,4296860159136,13,3,1,224493453663,55553852500,2,9,2149431838069,5,587161449,15,4,1,224297733180,41665389375,3,13,782881932,11,782881932,7,782881932,23,4]) ++ ([1,224297733180,37035901666,1,7,782881932,31,5,1,224102012697,40402801818,2,23,978602415,15,978602415,47,5,1,224102012697,41665389375,1,15,978602415,63,6,1,223906292214,40934417631,2,47,1174322898,31,1174322898,95,6,1,195720483,40402801818,1,31,2452455407244,127,7,1,0,40739491833,2] ++ [95,1370043381,63,1567344045498]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,47,63,95,127],16,127,-4284286389655,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,225080615112,0,1571454175641,[],[0,1,2,3,5,7,9,11,13,15,23,31,47,63,95,127]⟩] (HAppend.hAppend [⟨1,224884894629,-2166600247503,1571258455158,[(0, 195720483)],[1,3,5,7,9,11,13,15,23,31,47,63,95,127]⟩] [⟨2,224884894629,0,1571258455158,[(0, 195720483)],[2,3,7,11,15,23,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,224689174146,27776926250,1570867014192,[(2, 391440966),(1, 391440966)],[3,7,11,15,23,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,224689174146,55553852500,1570867014192,[(1, 2149236117586)],[5,7,13,15,23,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,224493453663,37035901666,1570279852743,[(5, 587161449),(3, 587161449)],[7,15,23,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,224689174146,55553852500,1570867014192,[(1, 4296664438653)],[9,11,13,15,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,224493453663,37035901666,1570279852743,[(9, 587161449),(3, 4296860159136)],[11,15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,224493453663,55553852500,1570279852743,[(9, 2149431838069),(5, 587161449)],[13,15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,224297733180,41665389375,1569496970811,[(13, 782881932),(11, 782881932),(7, 782881932)],[15,31,47,63,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,224297733180,37035901666,1569496970811,[(7, 782881932)],[23,31,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,224102012697,40402801818,1568518368396,[(23, 978602415),(15, 978602415)],[31,63,95,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,224102012697,41665389375,1568518368396,[(15, 978602415)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,223906292214,40934417631,1567344045498,[(47, 1174322898),(31, 1174322898)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,195720483,40402801818,1370043381,[(31, 2452455407244)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,0,40739491833,0,[(95, 1370043381),(63, 1567344045498)],[127]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,47,63,95]⟩
def initial : Sparse.Cells := [(15, 30, 4768163654153),(14, 11, 6107054590400),(13, 19, -31133498277903),(12, 8, -10285855523672),(11, 11, -20869954889284),(10, 3, -10587035172857),(9, 8, -10293684342992),(8, 2, 138845922413),(7, 3, 150590497788),(6, 1, 68127621981),(5, 3, -10589383818653),(4, 1, -2079300699086),(3, 2, -8511844603912),(2, 1, -4284090669172),(1, 1, -6450690916675),(0, 1, -4284286389655)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,101,[]⟩]
def batchB001 : List Choice := [⟨2,57,[]⟩,⟨3,26,[]⟩]
def batchB003 : List Choice := [⟨5,20,[]⟩,⟨7,15,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R01266

namespace NOTTKernel.R01266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01266

namespace NOTTKernel.R01266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01266

namespace NOTTKernel.R01266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01266

namespace NOTTKernel.R01266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 14, 52062998435104218624779206314513544328567486485840992061318050851407818122977813445751231386430110467916526090245483755765255505436334851499156065708368590247187989415964155820823081849896636828174547698401090605197692219383583891902234355093875704634019338918646720162383240702250609178079331226124827660616171635160407254581603205797605170562637443914968729028488080286564105349370153667789538218822808295449515093612400164277700167860660443348028820856847)] 12 167543756612691910669500527126394181633)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(281474976710656, 5, 1971766363477020296247092608087474611990397048426432670028721626936121462219212171906628172601814618797842828695864999930486324797479986472951995238640514146319)] 2 129055),(Sparse.frame 127 [(562949953421312, 14, 52062998435104218624779206314513544328567486485840992061318050851407818122977813445751231386430110467916526090245483755765255505436334851499156065708368590247187989415964155820823081849896636828174547698401090605197692219383583891902234355093875704634019338918646720162383240702250609178079331226124827660616171635160407254581603205797605170562637443914968729028488080286564105349370153667789538218822808295449515093612400164277700167860660443348028820856847)] 3 264337439)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 101 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 5 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01266

namespace NOTTKernel.R01266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R01266

namespace NOTTKernel.R01266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01266

namespace NOTTKernel.R01266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01266

namespace NOTTKernel.R01266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R01266

namespace NOTTKernel.R01266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,15,31],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01266
