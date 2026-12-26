import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,2,103],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10098255695391,[],[[35477394165120000,7,4,5],[30770177543920000,7,5,6],[15507908391200000000,1,7],[1538508877196000000000,5,6,7],[298225074703000,13,3,5,6],[122819619240000000,1,0],[122819619240000000,1,1],[122819619240000000,1,2],[122819619240000000,1,3],[122819619240000000,1,4],[122819619240000000,1,5],[122819619240000000,1,6]]⟩
def wire : List Int := (([8,2,-12362225687224,31,0,0,0,1636764572586,0,0,1,1,0,1624482610662,0,1,0,12281961924,2,1,1,3927784250713,0,1,0,-2291019678127,3,2,1,3915502288789,0,2,2,24563923848,1,-4582039356254,5,2,1,1612200648738,0,1,1,24563923848,7,3,1,4785010958840] ++ ([0,2,5,-9518430930306,3,-2608526010153,9,2,1,1313975574035,0,1,1,621014073254,11,3,1,3604995252162,0,2,9,-6873059034381,3,931521109881,13,3,1,1301693612111,0,2,9,36845885772,5,931521109881,15,4,1,4474503922213,0,3,13,-12691241240408,11,-3478034680204,7,1242028146508,23,4] ++ [1,343198948430,0,1,7,17767248041640,31,5,1,32691911803,0,2,23,1552535183135,15,22209060052050,39,4,1,4776882970885,0,1,7,32511951820,47,5,1,4466375934258,0,2,39,1552535183135,15,40639939775,55,5,1,335070960475,0,2,39,22209060052050,23,40639939775,63,6,1,24563923848])) ++ (([0,3,55,1863042219762,47,26650872062460,31,48767927730,66,2,1,3915502288789,0,1,2,24563923848,67,3,1,3903220326865,0,2,66,36845885772,3,36845885772,71,4,1,4772728996916,0,2,67,-3478034680204,7,49127847696,75,4,1,3592713290238,0,2,67,1242028146508,11,49127847696,79,5] ++ [1,4462221960289,0,3,75,-4347543350255,71,1552535183135,15,61409809620,87,5,1,330916986506,0,2,71,22209060052050,23,61409809620,95,6,1,20409949879,0,3,87,1863042219762,79,26650872062460,31,73691771544,103,5,1,4764601008961,0,2,71,40639939775,39,61409809620,111,6,1,4454093972334,0,3]) ++ ([103,1863042219762,79,48767927730,47,73691771544,119,6,1,322788998551,0,3,103,26650872062460,87,48767927730,55,73691771544,127,7,1,12281961924,0,4,119,2173549256389,111,31092684072870,95,56895915685,63,85973733468,231,6,1,4752319047037,0,1,103,73691771544,239,7,1,4441812010410,0,2,231,2173549256389] ++ [111,85973733468,247,7,1,310507036627,0,2,231,31092684072870,119,85973733468,255,8,1,0,0,3,247,2484056293016,239,35534496083280,127,98255695392])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,231,239,247,255],31,255,-12362225687224,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1636764572586,0,10067041562862,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend [⟨1,1624482610662,0,10054759600938,[(0, 12281961924)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,231,239,247,255]⟩] [⟨2,3927784250713,0,16964664521091,[(0, -2291019678127)],[2,3,7,11,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3915502288789,0,16940100597243,[(2, 24563923848),(1, -4582039356254)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1612200648738,0,10030195677090,[(1, 24563923848)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4785010958840,0,19548626607396,[(5, -9518430930306),(3, -2608526010153)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1313975574035,0,9783508080035,[(1, 621014073254)],[9,11,13,15,31,47,63,75,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3604995252162,0,18959868754467,[(9, -6873059034381),(3, 931521109881)],[11,15,31,47,63,75,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1301693612111,0,9746662194263,[(9, 36845885772),(5, 931521109881)],[13,15,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4474503922213,0,22437903434671,[(13, -12691241240408),(11, -3478034680204),(7, 1242028146508)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,343198948430,0,1781378565756,[(7, 17767248041640)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,32691911803,0,228843382621,[(23, 1552535183135),(15, 22209060052050)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4776882970885,0,24256331700672,[(7, 32511951820)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4466375934258,0,26835101491320,[(39, 1552535183135),(15, 40639939775)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,335070960475,0,2047271648622,[(39, 22209060052050),(23, 40639939775)],[55,63,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,24563923848,0,184229428860,[(55, 1863042219762),(47, 26650872062460),(31, 48767927730)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨16,3915502288789,0,20786065088457,[(2, 24563923848)],[66,67,71,75,79,87,95,103,111,119,127,231,239,247,255]⟩] [⟨17,3903220326865,0,20749219202685,[(66, 36845885772),(3, 36845885772)],[67,71,75,79,87,95,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,4772728996916,0,24227253882889,[(67, -3478034680204),(7, 49127847696)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3592713290238,0,22458480323282,[(67, 1242028146508),(11, 49127847696)],[75,79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,4462221960289,0,26806023673537,[(75, -4347543350255),(71, 1552535183135),(15, 61409809620)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,330916986506,0,2018193830839,[(71, 22209060052050),(23, 61409809620)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,20409949879,0,155151611077,[(87, 1863042219762),(79, 26650872062460),(31, 73691771544)],[95,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,4764601008961,0,28922677014241,[(71, 40639939775),(39, 61409809620)],[103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,4454093972334,0,31190939768262,[(103, 1863042219762),(79, 48767927730),(47, 73691771544)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,322788998551,0,2271804951781,[(103, 26650872062460),(87, 48767927730),(55, 73691771544)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,12281961924,0,98255695392,[(119, 2173549256389),(111, 31092684072870),(95, 56895915685),(63, 85973733468)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 103 (default : Site)) [⟨27,4752319047037,0,33576740365886,[(103, 73691771544)],[231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,4441812010410,0,35534496083280,[(231, 2173549256389),(111, 85973733468)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,310507036627,0,2484056293016,[(231, 31092684072870),(119, 85973733468)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,0,0,0,[(247, 2484056293016),(239, 35534496083280),(127, 98255695392)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,231,239,247]⟩
def initial : Sparse.Cells := [(30, 214, 2057885843149347),(29, 33, 193170781796535),(28, 49, -903455700135764),(27, 9, -172419752488144),(26, 132, 932036843946584),(25, 24, 83693008025617),(24, 40, -754036840293841),(23, 9, -173082978432040),(22, 40, 194771540511529),(21, 9, 13131750511070),(20, 20, -383868360724595),(19, 6, -90504951314354),(18, 6, -114987056079889),(17, 3, -46078808307244),(16, 1, -14628681441503),(15, 28, 107053489470639),(14, 6, 2905325405613),(13, 11, -215638849156648),(12, 3, -58523991419661),(11, 11, 14912720011012),(10, 3, -5319783150201),(9, 8, -162097582804592),(8, 2, -23085942457845),(7, 3, -48299610989722),(6, 1, -11728929652046),(5, 3, -58621527275121),(4, 1, -12325379801452),(3, 2, -31560664523057),(2, 1, -14653245365351),(1, 1, -12349943725300),(0, 1, -12362225687224)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05594

namespace NOTTKernel.R05594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05594

namespace NOTTKernel.R05594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05594

namespace NOTTKernel.R05594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05594

namespace NOTTKernel.R05594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05594

namespace NOTTKernel.R05594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05594

namespace NOTTKernel.R05594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,2,103],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05594
