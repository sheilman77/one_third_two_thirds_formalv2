import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,3,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002459802828,[],[[470923676103600000,0,0,1],[222776158105600000,0,3,4],[169218374091300000,0,4,5],[118620490724800000,0,5,6],[9230650487350000000,25,6,20,157],[3514004040000000,1,0],[3514004040000000,1,1],[3514004040000000,1,2],[3514004040000000,1,3],[3514004040000000,1,4],[3514004040000000,1,5],[3514004040000000,1,6]]⟩
def wire : List Int := (([7,1,-4737791318322,21,0,0,0,187072812575,0,0,1,1,1,186721412171,0,1,0,351400404,2,1,1,186721412171,0,1,0,4709588161440,3,2,1,186370011767,0,2,2,702800808,1,702800808,5,2,1,186370011767,0,1,1,702800808,7,3,1,186018611363] ++ [0,2,5,1054201212,3,1054201212,11,3,1,186018611363,0,1,3,1054201212,15,4,1,185667210959,0,2,11,1405601616,7,1405601616,21,3,1,186018611363,0,1,5,2228815782268,23,4,1,185667210959,0,2,21,1405601616,7,2229167182672,31,5,1,185315810555,0,2]) ++ ([23,1757002020,15,1757002020,35,3,1,186018611363,0,1,3,1693237942125,39,4,1,185667210959,0,2,35,1405601616,7,1693589342529,43,4,1,185667210959,0,2,35,1405601616,11,1693589342529,47,5,1,185315810555,0,3,43,1757002020,39,1757002020,15,1693940742933,55,5,1,185315810555] ++ ([0,2,39,2229518583076,23,1757002020,63,6,1,184964410151,0,3,55,2108402424,47,2108402424,31,2108402424,87,5,1,702800808,0,1,23,2111026958003,95,6,1,351400404,0,2,87,2108402424,31,2295991368154,119,6,1,351400404,0,2,87,2108402424,55,1109786460906,127,7] ++ [1,0,0,3,119,2459802828,95,2459802828,63,1294750871057])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,35,39,43,47,55,63,87,95,119,127],21,127,-4737791318322,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,187072812575,0,1302130279541,[],[0,1,2,3,5,7,11,15,21,23,31,35,39,43,47,55,63,87,95,119,127]⟩] [⟨1,186721412171,0,1301778879137,[(0, 351400404)],[1,3,5,7,11,15,21,23,31,35,39,43,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,186721412171,0,1301778879137,[(0, 4709588161440)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127]⟩] [⟨3,186370011767,0,1301076078329,[(2, 702800808),(1, 702800808)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,186370011767,0,1301076078329,[(1, 702800808)],[5,7,15,21,23,31,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,186018611363,0,1300021877117,[(5, 1054201212),(3, 1054201212)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,186018611363,0,1300021877117,[(3, 1054201212)],[11,15,31,43,47,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,185667210959,0,1298616275501,[(11, 1405601616),(7, 1405601616)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,186018611363,0,1115408867370,[(5, 2228815782268)],[21,23,31,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,185667210959,0,1114003265754,[(21, 1405601616),(7, 2229167182672)],[23,31,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,185315810555,0,1296859273481,[(23, 1757002020),(15, 1757002020)],[31,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,186018611363,0,1300021877117,[(3, 1693237942125)],[35,39,43,47,55,63,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,185667210959,0,1298616275501,[(35, 1405601616),(7, 1693589342529)],[39,47,55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,185667210959,0,1298616275501,[(35, 1405601616),(11, 1693589342529)],[43,47,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,185315810555,0,1296859273481,[(43, 1757002020),(39, 1757002020),(15, 1693940742933)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,185315810555,0,1112246263734,[(39, 2229518583076),(23, 1757002020)],[55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,184964410151,0,1294750871057,[(55, 2108402424),(47, 2108402424),(31, 2108402424)],[63,127]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨17,702800808,0,4568205252,[(23, 2111026958003)],[87,95,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,351400404,0,2459802828,[(87, 2108402424),(31, 2295991368154)],[95,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨19,351400404,0,2459802828,[(87, 2108402424),(55, 1109786460906)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,0,0,0,[(119, 2459802828),(95, 2459802828),(63, 1294750871057)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,35,39,43,47,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(20, 58, 25161339601056),(19, 13, 13169593824813),(18, 13, 4245711380200),(17, 4, 3127281660144),(16, 32, -33749948351309),(15, 9, 45800406819),(14, 14, -14309291432670),(13, 4, -2749900771404),(12, 5, -5791994344773),(11, 2, -1377761588934),(10, 9, -19553926203026),(9, 4, -5316826171868),(8, 1, -2507921334842),(7, 5, -14252913049338),(6, 2, -4762129070760),(5, 3, -9497811986658),(4, 1, -4736737117110),(3, 2, -4764237473184),(2, 1, -28203156882),(1, 1, -4737439917918),(0, 1, -4737791318322)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,125,[]⟩]
def batchB001 : List Choice := [⟨2,18,[]⟩,⟨3,21,[]⟩,⟨5,35,[]⟩,⟨7,10,[]⟩]
def batchB005 : List Choice := [⟨11,8,[]⟩,⟨15,4,[]⟩,⟨21,5,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB005))⟩
end NOTTKernel.R06826

namespace NOTTKernel.R06826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06826

namespace NOTTKernel.R06826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06826

namespace NOTTKernel.R06826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06826

namespace NOTTKernel.R06826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 19, 4382896351189523803168146493534091857696487529374491442144110885855020344535408042103601670568933932268476338706120359320875832089888207836592795239713752409252970468976007584765919891440328385381431172740999834509952962674749789436083437958269964620356103469364307177814520144624496544421138406138416912300919885236621256207852719507302214488845176626019551631443087319963615050966911053046767251654533078038481647789158476338684277350509840219067975704734405735231776084050733356946061461012964663145571160551353471416716042849602344109720876642909185375841129255929700593229390447893364432094925091961495830758176595988)] 9 9597512516260216910429296641)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 12, 519709590098546287022798884033747386523487553468909798890057910164498162613187065619711185602309158554622693515133603373117917535222625368772025607677380057055917323398920783200882015340396362525258643380908052321788926990351500305875429156652894857357843070790428468690367959181130706646404449384838656171816960810675955132569112627309528094916000663004446110596196096953439447066659233065106027173068820)] 3 130070543),(Sparse.frame 126 [(1125899906842624, 14, 418359372175689014711852000736424392469245288091809962934704855523161799958983108304324515535688528424004752467865249894138390753428462821265822736919287071607315184354101650768079301564086947790956707071241598185538097807434626607094337503938850729181688129608907012243223653750498714033174454737716741315338346268960371985250125476773910401941368713554318500523066613164076069541161690839936535075010441549708323369296708140821263697196510041949941864669380288532)] 5 686361640216591),(Sparse.frame 127 [(562949953421312, 19, 4382896351189523803168146493534091857696487529374491442144110885855020344535408042103601670568933932268476338706120359320875832089888207836592795239713752409252970468976007584765919891440328385381431172740999834509952962674749789436083437958269964620356103469364307177814520144624496544421138406138416912300919885236621256207852719507302214488845176626019551631443087319963615050966911053046767251654533078038481647789158476338684277350509840219067975704734405735231776084050733356946061461012964663145571160551353471416716042849602344109720876642909185375841129255929700593229390447893364432094925091961495830758176595988)] 6 1117297508318468103)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 125 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 29 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06826

namespace NOTTKernel.R06826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06826

namespace NOTTKernel.R06826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06826

namespace NOTTKernel.R06826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06826

namespace NOTTKernel.R06826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB005))
end NOTTKernel.R06826

namespace NOTTKernel.R06826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,3,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06826
