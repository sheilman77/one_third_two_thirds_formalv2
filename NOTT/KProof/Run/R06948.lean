import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,21],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001079838577,[],[[630153239040900000,0,0,1],[312922578268100000,0,3,4],[31823712439200000,0,5,6],[729433981800000,4,3,4],[849286670400000,4,5,6],[11760874799750000000,25,6,20,157],[1542626540000000,1,0],[1542626540000000,1,1],[1542626540000000,1,2],[1542626540000000,1,3],[1542626540000000,1,4],[1542626540000000,1,5],[1542626540000000,1,6]]⟩
def wire : List Int := (([7,1,-5099345374494,20,0,0,0,236297334569,0,0,1,1,1,236143071915,0,1,0,154262654,2,1,1,236143071915,0,1,0,6301686653063,3,2,1,236519837200,0,2,2,-753530570,1,-753530570,5,2,1,236519837200,0,1,1,-753530570,7,3,1,237514883182] ++ [0,2,5,-2985137946,3,-2985137946,11,3,1,228540206790,0,1,3,23938891230,15,4,1,229535252772,0,2,11,-3980183928,7,31918521640,21,3,1,243747167123,0,1,5,3107543792912,23,4,1,244742213105,0,2,21,-3980183928,7,3100316462989,31,5,1,236762582695,0,2]) ++ ([23,39898152050,15,-36136649615,39,4,1,228249473128,0,1,7,37061640216,47,5,1,220269842718,0,2,39,39898152050,15,46327050270,55,5,1,235476803051,0,2,39,3093089133066,23,46327050270,63,6,1,227497172641,0,3,55,47877782460,47,-43363979538,31,55592460324,85,4,1,16249994482] ++ [0,1,21,1228225814956,87,5,1,17245040464,0,2,85,-4975229910,23,1455722987597,95,6,1,9265410054,0,2,87,47877782460,31,1683220160238,119,6,1,7979630410,0,2,87,55592460324,55,1364983035846,127,7,1,0,0,3,119,55857412870,95,64857870378,63,1592480208487]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,85,87,95,119,127],20,127,-5099345374494,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,236297334569,0,1614802718605,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,85,87,95,119,127]⟩] [⟨1,236143071915,0,1614648455951,[(0, 154262654)],[1,3,5,7,11,15,21,23,31,39,47,55,63,85,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,236143071915,0,1614648455951,[(0, 6301686653063)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩] [⟨3,236519837200,0,1615401986521,[(2, -753530570),(1, -753530570)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,236519837200,0,1623090883269,[(1, -753530570)],[5,7,15,21,23,31,39,47,55,63,85,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,237514883182,0,1626076021215,[(5, -2985137946),(3, -2985137946)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,228540206790,0,1591463095291,[(3, 23938891230)],[11,15,31,47,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,229535252772,0,1595443279219,[(11, -3980183928),(7, 31918521640)],[15,31,47,63,95,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,243747167123,0,1334700458240,[(5, 3107543792912)],[21,23,31,55,63,85,87,95,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,244742213105,0,1467167498986,[(21, -3980183928),(7, 3100316462989)],[23,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,236762582695,0,1648072668811,[(23, 39898152050),(15, -36136649615)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,228249473128,0,1589014380999,[(7, 37061640216)],[39,47,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,220269842718,0,1549116228949,[(39, 39898152050),(15, 46327050270)],[47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,235476803051,0,1420840448716,[(39, 3093089133066),(23, 46327050270)],[55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,227497172641,0,1592480208487,[(55, 47877782460),(47, -43363979538),(31, 55592460324)],[63,127]⟩] (List.replicate 21 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,16249994482,0,106474643284,[(21, 1228225814956)],[85,87,95,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨16,17245040464,0,111449873194,[(85, -4975229910),(23, 1455722987597)],[87,95,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,9265410054,0,64857870378,[(87, 47877782460),(31, 1683220160238)],[95,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,7979630410,0,55857412870,[(87, 55592460324),(55, 1364983035846)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,0,0,0,[(119, 55857412870),(95, 64857870378),(63, 1592480208487)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,39,47,55,63,85,87,95,119]⟩
def initial : Sparse.Cells := [(19, 50, 19639215577035),(18, 12, 12049711618509),(17, 14, 4245703344721),(16, 5, 3351053090818),(15, 1, -764175034542),(14, 24, -36454023529615),(13, 7, -1134185024851),(12, 8, -21314683188057),(11, 3, -8896072030011),(10, 9, -14493720100539),(9, 4, -1702688595118),(8, 1, -1992400849498),(7, 5, -12769940865546),(6, 2, -3850479111951),(5, 3, -9007256950659),(4, 1, -5099944642410),(3, 2, -3898356894411),(2, 1, 1202341278569),(1, 1, -5099191111840),(0, 1, -5099345374494)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [135,148,152,159,174,175,176,177,178,179,180]
def batchB000 : List Choice := [⟨1,183,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,7,[]⟩,⟨3,16,[]⟩,⟨5,49,[39,40,41,42,43,44,45,46]⟩,⟨7,12,[]⟩,⟨11,7,[4]⟩]
def batchB006 : List Choice := [⟨15,6,[3]⟩,⟨21,16,[4,5,6,7,8,9,10,11]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨85,17,[1,2,3,4,5,6,7,8,9,10,11]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB006))⟩
end NOTTKernel.R06948

namespace NOTTKernel.R06948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06948

namespace NOTTKernel.R06948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06948

namespace NOTTKernel.R06948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06948

namespace NOTTKernel.R06948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 18, 7216394397200339973500054467468322313146860071062959493568974564805195795236780748165695466044693631693591791339795283653774398571035160201698371545077005868420697140333802363173976905772127466292643077462353544981758762291355662897158668345759884443397634794897853989612173495040943752199467354545298934254956284593248122881847862324776026591226581195130737672510965687098687822656359538805086229094830177847096281571967754163779402525890922206097678048991100405171823154710889500629748397169171605201933287257204152088367222774025392084923991468546755821224156282844505902935605054337043)] 12 226029793500307699585015979675668715521)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 14, 49019366741932064787901968972990805361521746695749051108526087517952228421409102738321864300123349896148153622315050068143888685622703411059145216259628614354004292826377539802875758734009531691305804848628364912229580242797159717050694523777563640246897220754779871892500406156818478652858466591418326704600458004303697240453643748545580844886196069475360256348542731661656500783928281846702817390268983469431323903667445449671816748000927763)] 1 47),(Sparse.frame 126 [(1125899906842624, 14, 796401923731667257529027423097786222828198322892716558104566597337888290600716130959943533686274228261958928439216863875800405298660735821660451172837879848072438690218478200536574301651382884078983051722372628754705067326390408522466035032840447420392089022028864118250136530169057947874391140797048417872955584503461414420948428304418728535221289051373028533962645011189185664050593344612725222876914572016131772908975308799769001960187779255316036623101246918675)] 5 827167814473735),(Sparse.frame 127 [(562949953421312, 18, 7216394397200339973500054467468322313146860071062959493568974564805195795236780748165695466044693631693591791339795283653774398571035160201698371545077005868420697140333802363173976905772127466292643077462353544981758762291355662897158668345759884443397634794897853989612173495040943752199467354545298934254956284593248122881847862324776026591226581195130737672510965687098687822656359538805086229094830177847096281571967754163779402525890922206097678048991100405171823154710889500629748397169171605201933287257204152088367222774025392084923991468546755821224156282844505902935605054337043)] 10 53889702200962948700193400305669)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 183 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 87 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06948

namespace NOTTKernel.R06948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06948

namespace NOTTKernel.R06948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06948

namespace NOTTKernel.R06948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06948

namespace NOTTKernel.R06948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB006))
end NOTTKernel.R06948

namespace NOTTKernel.R06948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,21],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06948
