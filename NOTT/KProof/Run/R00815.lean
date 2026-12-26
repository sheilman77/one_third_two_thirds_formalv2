import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,15,9],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013028344743,[],[[195968581076900000,0,1,2],[552764600256300000,0,2,3],[20814713763700000,0,4,5],[59208592343300000,4,1,2],[5828633011710000,7,2,3],[922262226200000,4,4,5],[5282632787330000,7,5,6],[29604296171650000000,25,6,20,157],[18611921060000000,1,0],[18611921060000000,1,1],[18611921060000000,1,2],[18611921060000000,1,3],[18611921060000000,1,4],[18611921060000000,1,5],[18611921060000000,1,6]]⟩
def wire : List Int := (([7,4,-6681667049202,24,0,0,0,648218123395,0,0,1,1,1,834331460022,0,1,0,-186113336627,2,1,1,11167152631,0,1,0,637050970764,3,2,1,197280489258,0,2,2,-372226673254,1,1274101941528,5,2,1,654389768348,0,1,1,2319569194117,7,3,1,17338797584] ++ [0,2,5,1911152912292,3,539825075022,9,2,1,1546633407017,0,1,1,4103042108573,11,3,1,909582436253,0,2,9,1911152912292,3,3390740161578,13,3,1,1366691715343,0,2,9,2499510885791,5,-2136905840985,15,4,1,730312151480,0,3,13,2545518255452,11,717081139092,7,-2851893415584,21,3]) ++ ([1,642634547080,0,1,5,35265663804,23,4,1,5583576316,0,2,21,2548203883056,7,47020885072,29,4,1,1354936494075,0,2,21,-2849207787980,13,47020885072,31,5,1,718556930212,0,3,29,3181897819315,23,-3564866769480,15,58776106340,47,5,1,77439058074,0,1,15,3472512604667,63,6] ++ ([1,65683836806,0,2,47,70531327608,31,3917238560436,73,3,1,1480949570211,0,1,9,197051510418,75,4,1,843898599447,0,2,73,2548203883056,11,262735347224,77,4,1,1301007878537,0,2,73,2679452577465,13,262735347224,79,5,1,664628314674,0,3,77,3181897819315,75,896351423865,15,328419184030] ++ [93,5,1,1289252657269,0,2,77,58776106340,29,328419184030,95,6,1,652873093406,0,3,93,3818277383178,79,70531327608,31,394103020836,111,6,1,11755221268,0,2,79,4125385698073,47,394103020836,127,7,1,0,0,3,111,82286548876,95,4570111653842,63,459786857642])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,73,75,77,79,93,95,111,127],24,127,-6681667049202,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,648218123395,0,1663828906202,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,73,75,77,79,93,95,111,127]⟩] [⟨1,834331460022,0,2673106550220,[(0, -186113336627)],[1,3,5,7,9,11,13,15,21,23,29,31,47,63,73,75,77,79,93,95,111,127]⟩]) (HAppend.hAppend [⟨2,11167152631,0,1026777935438,[(0, 637050970764)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127]⟩] (HAppend.hAppend [⟨3,197280489258,0,1399004608692,[(2, -372226673254),(1, 1274101941528)],[3,7,11,15,23,31,47,63,75,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,654389768348,0,2770332445962,[(1, 2319569194117)],[5,7,13,15,21,23,29,31,47,63,77,79,93,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,17338797584,0,859179533670,[(5, 1911152912292),(3, 539825075022)],[7,15,23,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1546633407017,0,6577136225763,[(1, 4103042108573)],[9,11,13,15,29,31,47,63,73,75,77,79,93,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,909582436253,0,4665983313471,[(9, 1911152912292),(3, 3390740161578)],[11,15,31,47,63,75,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1366691715343,0,6494420429831,[(9, 2499510885791),(5, -2136905840985)],[13,15,29,31,47,63,77,79,93,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,730312151480,0,3948902174379,[(13, 2545518255452),(11, 717081139092),(7, -2851893415584)],[15,31,47,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,642634547080,0,3360362531654,[(5, 35265663804)],[21,23,29,31,63,93,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,5583576316,0,812158648598,[(21, 2548203883056),(7, 47020885072)],[23,31,63,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,1354936494075,0,7558923237393,[(21, -2849207787980),(13, 47020885072)],[29,31,63,93,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,718556930212,0,4377025418078,[(29, 3181897819315),(23, -3564866769480),(15, 58776106340)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,77439058074,0,476389569712,[(15, 3472512604667)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,65683836806,0,459786857642,[(47, 70531327608),(31, 3917238560436)],[63,127]⟩] (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨16,1480949570211,0,7652227553870,[(9, 197051510418)],[73,75,77,79,93,95,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,843898599447,0,5104023670814,[(73, 2548203883056),(11, 262735347224)],[75,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1301007878537,0,7389570066264,[(73, 2679452577465),(13, 262735347224)],[77,79,93,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,664628314674,0,4207672246949,[(77, 3181897819315),(75, 896351423865),(15, 328419184030)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨20,1289252657269,0,8388389037020,[(77, 58776106340),(29, 328419184030)],[93,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨21,652873093406,0,4570111653842,[(93, 3818277383178),(79, 70531327608),(31, 394103020836)],[95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,11755221268,0,82286548876,[(79, 4125385698073),(47, 394103020836)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(111, 82286548876),(95, 4570111653842),(63, 459786857642)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,73,75,77,79,93,95,111]⟩
def initial : Sparse.Cells := [(23, 82, 140487373045468),(22, 23, 41116551489958),(21, 36, -75041586531482),(20, 6, -19369978017883),(19, 15, -23782858679257),(18, 3, -6313107919087),(17, 4, -5313903079911),(16, 1, -2567686766838),(15, 23, -2579299801234),(14, 8, -134199468568),(13, 15, -61767929360070),(12, 3, -14218455969906),(11, 4, -15391608315005),(10, 1, -4512945527908),(9, 8, -27914300305904),(8, 2, -6950344424162),(7, 3, -6082626237801),(6, 1, -2764738277256),(5, 3, -13567929325369),(4, 1, -4548211191712),(3, 2, -12010521195993),(2, 1, -6044616078438),(1, 1, -6867780385829),(0, 1, -6681667049202)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,49,[]⟩]
def hB001P00000_1 : List Nat := [1,54,71,72,87,90,93]
def hB001P00000_2 : List Nat := [100]
def batchB001 : List Choice := [⟨2,106,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,20,[]⟩,⟨5,13,[]⟩,⟨7,10,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R00815

namespace NOTTKernel.R00815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00815

namespace NOTTKernel.R00815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00815

namespace NOTTKernel.R00815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00815

namespace NOTTKernel.R00815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00815

namespace NOTTKernel.R00815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 14, 6771877837863174315435106213133732726429235137938354266943071461298577069501225513962560225350254451395208102342853453996098310554565776546757811451780472307576645662153763298638977127736384372585401820305372924489885712803159135453934404868590761158470531793621497856938316555558651949080251739741358736021608513867389260862443445412159453668372090570050777589142215524354495551998650434602269056330993297594939317929460667749242343508954999665026891817853518413847)] 7 2288225191448729884674)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 10, 202481838401188958072325246882791345090647803273922852513019959417696331507491246595895412149208689813687341353344933572244872349062436837553425643361553193094717764063252672227067144806240508114928023982696861151666126544622245752147944605016459185315837804849808562819190898403663752819336068404204801225613634652262513875983406844746760937495)] 1 63),(Sparse.frame 127 [(1125899906842624, 14, 6771877837863174315435106213133732726429235137938354266943071461298577069501225513962560225350254451395208102342853453996098310554565776546757811451780472307576645662153763298638977127736384372585401820305372924489885712803159135453934404868590761158470531793621497856938316555558651949080251739741358736021608513867389260862443445412159453668372090570050777589142215524354495551998650434602269056330993297594939317929460667749242343508954999665026891817853518413847)] 4 266384472075)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 106 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 10 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00815

namespace NOTTKernel.R00815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R00815

namespace NOTTKernel.R00815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00815

namespace NOTTKernel.R00815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R00815

namespace NOTTKernel.R00815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,15,9],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00815
