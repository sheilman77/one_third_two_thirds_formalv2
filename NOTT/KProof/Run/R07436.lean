import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,3,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008972635021,[],[[869492636200400000,0,3,4],[23185592931150000,2,1,2],[9046168100000000,4,5,6],[37545004918650000000,25,6,20,157],[12818050030000000,1,0],[12818050030000000,1,1],[12818050030000000,1,2],[12818050030000000,1,3],[12818050030000000,1,4],[12818050030000000,1,5],[12818050030000000,1,6]]⟩
def wire : List Int := (([7,1,-8500769398376,21,0,0,0,759872733392,0,0,1,1,1,758590928389,0,1,0,1281805003,2,1,1,294879069766,0,1,0,464993663626,3,2,1,300182875140,0,2,2,-10607610748,1,916816106498,5,2,1,1221020982009,0,1,1,-924860107240,7,3,1,762612928760] ++ [0,2,5,1375224159747,3,-1387290160860,13,3,1,1219739177006,0,1,5,3845415009,15,4,1,761331123757,0,2,13,1833632212996,7,5127220012,19,3,1,298901070137,0,1,3,8698771777013,23,4,1,767916734134,0,2,19,-1876062655988,7,8673711140508,31,5,1,766634929131,0,2]) ++ ([23,6409025015,15,-26519026870,35,3,1,201853778761,0,1,3,294987289137,39,4,1,664283832381,0,2,35,-1849720214480,7,393316385516,47,5,1,663002027378,0,2,39,6409025015,15,491645481895,51,4,1,200571973758,0,2,35,8700053582016,19,393316385516,55,5,1,669587637755,0,3] ++ ([51,-2345078319985,39,8668407335134,23,491645481895,63,6,1,668305832752,0,3,55,7690830018,47,-31822832244,31,589974578274,87,5,1,99610901382,0,1,23,3341529163760,95,6,1,98329096379,0,2,87,7690830018,31,4009834996512,119,6,1,1281805003,0,2,87,589974578274,55,4009834996512,127,7] ++ [1,0,0,3,119,8972635021,95,688303674653,63,4678140829264])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,87,95,119,127],21,127,-8500769398376,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,759872733392,0,3552380149570,[],[0,1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,87,95,119,127]⟩] [⟨1,758590928389,0,4014810203190,[(0, 1281805003)],[1,3,5,7,13,15,19,23,31,35,39,47,51,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,294879069766,0,3087386485944,[(0, 464993663626)],[2,3,7,15,19,23,31,35,39,47,51,55,63,87,95,119,127]⟩] [⟨3,300182875140,0,3097994096692,[(2, -10607610748),(1, 916816106498)],[3,7,15,19,23,31,35,39,47,51,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1221020982009,0,6051971024054,[(1, -924860107240)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,762612928760,0,4676746864307,[(5, 1375224159747),(3, -1387290160860)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1219739177006,0,6505251857291,[(5, 3845415009)],[13,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,761331123757,0,4671619644295,[(13, 1833632212996),(7, 5127220012)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,298901070137,0,2064413721067,[(3, 8698771777013)],[19,23,31,51,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,767916734134,0,3940476377055,[(19, -1876062655988),(7, 8673711140508)],[23,31,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,766634929131,0,4698138671165,[(23, 6409025015),(15, -26519026870)],[31,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,201853778761,0,2803006807555,[(3, 294987289137)],[35,39,47,51,55,63,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,664283832381,0,4652727022035,[(35, -1849720214480),(7, 393316385516)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,663002027378,0,4646317997020,[(39, 6409025015),(15, 491645481895)],[47,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,200571973758,0,1673729311548,[(35, 8700053582016),(19, 393316385516)],[51,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,669587637755,0,4018807631533,[(51, -2345078319985),(39, 8668407335134),(23, 491645481895)],[55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,668305832752,0,4678140829264,[(55, 7690830018),(47, -31822832244),(31, 589974578274)],[63,127]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨17,99610901382,0,598947213295,[(23, 3341529163760)],[87,95,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,98329096379,0,688303674653,[(87, 7690830018),(31, 4009834996512)],[95,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨19,1281805003,0,8972635021,[(87, 589974578274),(55, 4009834996512)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,0,0,0,[(119, 8972635021),(95, 688303674653),(63, 4678140829264)],[127]⟩]))))))).toArray,[1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(20, 65, 129192559314287),(19, 19, 68289453920175),(18, 14, 13905813120046),(17, 5, 14292383955042),(16, 32, -112509945772923),(15, 14, -5090492877405),(14, 4, 4916148402618),(13, 9, -76036950276346),(12, 5, -44011330221470),(11, 2, -15039080254099),(10, 9, -36513539953694),(9, 5, -2415261863758),(8, 2, 1768488721653),(7, 4, -34024247107531),(6, 1, -9420502285604),(5, 3, -26452758694959),(4, 1, -9424347700613),(3, 2, -15629054832373),(2, 1, -8035775734750),(1, 1, -8499487593373),(0, 1, -8500769398376)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,79,[]⟩]
def batchB001 : List Choice := [⟨2,68,[]⟩]
def batchB002 : List Choice := [⟨3,34,[]⟩,⟨5,18,[]⟩,⟨7,10,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,8,[]⟩,⟨39,4,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩]
def batchB017 : List Choice := [⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB017))⟩
end NOTTKernel.R07436

namespace NOTTKernel.R07436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07436

namespace NOTTKernel.R07436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07436

namespace NOTTKernel.R07436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07436

namespace NOTTKernel.R07436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07436

namespace NOTTKernel.R07436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07436

namespace NOTTKernel.R07436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07436

namespace NOTTKernel.R07436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07436

namespace NOTTKernel.R07436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB017))
end NOTTKernel.R07436

namespace NOTTKernel.R07436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,3,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07436
