import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,5,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040504491560,[],[[234171658964500000,4,3,4],[37441476706490000,7,4,5],[1750511305020000000,1,6],[23467796510900000000,1,7],[1402431081004000000000,5,5,7],[50630614450000000,1,0],[50630614450000000,1,1],[50630614450000000,1,2],[50630614450000000,1,3],[50630614450000000,1,4],[50630614450000000,1,5]]⟩
def wire : List Int := ((([8,2,-21418867488787,36,0,0,0,2552209150259,0,0,1,1,0,2717623056541,0,1,0,-165413906282,2,1,1,2547146088814,0,1,0,5063061445,3,2,1,5045598979640,0,2,2,-4996905781652,1,-4655951846198,5,2,1,2712559995096,0,1,1,10126122890,7,3,1,5211012885922] ++ [0,2,5,-7495358672478,3,-496241718846,9,2,1,200366437725,0,1,1,5034513237632,11,3,1,2528342360824,0,2,9,-6983927769297,3,7551769856448,13,3,1,195303376280,0,2,9,15189184335,5,7551769856448,15,4,1,2693756267106,0,3,13,-9993811563304,11,-661655625128,7,10069026475264,23,4]) ++ ([1,2702433872208,0,1,7,10034316054856,31,5,1,185177253392,0,2,23,12586283094080,15,12542895068570,35,3,1,5979821426836,0,1,3,-2802667341588,39,4,1,6145235333118,0,2,35,-661655625128,7,-3736889788784,43,4,1,3462564808020,0,2,35,10069026475264,11,-3736889788784,47,5,1,3627978714302] ++ [0,3,43,-827069531410,39,12586283094080,15,-4671112235980,55,5,1,3636656319404,0,2,39,12542895068570,23,-4671112235980,63,6,1,1119399700588,0,3,55,15103539712896,47,15051474082284,31,-5605334683176,69,3,1,2537508864594,0,1,5,525153391506,71,4,1,5035961755420,0,2,69,-9993811563304,7,700204522008])) ++ (([77,4,1,20252245778,0,2,69,10069026475264,13,700204522008,79,5,1,2518705136604,0,3,77,-12492264454130,71,12586283094080,15,875255652510,87,5,1,2527382741706,0,2,71,12542895068570,23,875255652510,95,6,1,10126122890,0,3,87,15103539712896,79,15051474082284,31,1050306783012,103,5,1,5970184202616] ++ [0,2,71,-4671112235980,39,875255652510,111,6,1,3452927583800,0,3,103,15103539712896,79,-5605334683176,47,1050306783012,119,6,1,3461605188902,0,3,103,15051474082284,87,-5605334683176,55,1050306783012,127,7,1,944348570086,0,4,119,17620796331712,111,17560053095998,95,-6539557130372,63,1225357913514,167,5,1,5200886763032]) ++ ([0,1,39,4721742850430,175,6,1,2683630144216,0,2,167,15103539712896,47,5666091420516,183,6,1,2692307749318,0,2,167,15051474082284,55,5666091420516,191,7,1,175051130502,0,3,183,17620796331712,175,17560053095998,63,6610439990602,231,6,1,5025835632530,0,2,167,1050306783012,103,5666091420516,239,7] ++ [1,2508579013714,0,3,231,17620796331712,175,1225357913514,111,6610439990602,247,7,1,2517256618816,0,3,231,17560053095998,183,1225357913514,119,6610439990602,255,8,1,0,0,4,247,20138052950528,239,20068632109712,191,1400409044016,127,7554788560688])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255],36,255,-21418867488787,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2552209150259,0,9158934096163,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩] [⟨1,2717623056541,0,9324348002445,[(0, -165413906282)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩]) (HAppend.hAppend [⟨2,2547146088814,0,16501641731566,[(0, 5063061445)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩] [⟨3,5045598979640,0,21498547513218,[(2, -4996905781652),(1, -4655951846198)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2712559995096,0,11826415436926,[(1, 10126122890)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5211012885922,0,24677459757162,[(5, -7495358672478),(3, -496241718846)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,200366437725,0,4289834764813,[(1, 5034513237632)],[9,11,13,15,31,43,47,63,77,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2528342360824,0,13946777656770,[(9, -6983927769297),(3, 7551769856448)],[11,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,195303376280,0,4274645580478,[(9, 15189184335),(5, 7551769856448)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2693756267106,0,14608433281898,[(13, -9993811563304),(11, -661655625128),(7, 10069026475264)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2702433872208,0,14651821307408,[(7, 10034316054856)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,185177253392,0,2065538213328,[(23, 12586283094080),(15, 12542895068570)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5979821426836,0,32304280060756,[(3, -2802667341588)],[35,39,43,47,55,63,103,111,119,127,167,175,183,191,231,239,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,6145235333118,0,35648606210982,[(35, -661655625128),(7, -3736889788784)],[39,47,55,63,103,111,119,127,167,175,183,191,231,239,247,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3462564808020,0,22235253585492,[(35, 10069026475264),(11, -3736889788784)],[43,47,63,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,3627978714302,0,23062323116902,[(43, -827069531410),(39, 12586283094080),(15, -4671112235980)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,3636656319404,0,23114388747514,[(39, 12542895068570),(23, -4671112235980)],[55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,1119399700588,0,8010849034618,[(55, 15103539712896),(47, 15051474082284),(31, -5605334683176)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨18,2537508864594,0,13643467533734,[(5, 525153391506)],[69,71,77,79,87,95,103,111,119,127,231,239,247,255]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,5035961755420,0,28652988606680,[(69, -9993811563304),(7, 700204522008)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,20252245778,0,3574441058470,[(69, 10069026475264),(13, 700204522008)],[77,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,2518705136604,0,16066705512600,[(77, -12492264454130),(71, 12586283094080),(15, 875255652510)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,2527382741706,0,16118771143212,[(71, 12542895068570),(23, 875255652510)],[87,95,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,10126122890,0,1015231430316,[(87, 15103539712896),(79, 15051474082284),(31, 1050306783012)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,5970184202616,0,40218381369582,[(71, -4671112235980),(39, 875255652510)],[103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,3452927583800,0,25114841656686,[(103, 15103539712896),(79, -5605334683176),(47, 1050306783012)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨26,3461605188902,0,25175584892400,[(103, 15051474082284),(87, -5605334683176),(55, 1050306783012)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,944348570086,0,7554788560688,[(119, 17620796331712),(111, 17560053095998),(95, -6539557130372),(63, 1225357913514)],[127,255]⟩] (List.replicate 39 (default : Site))) (HAppend.hAppend [⟨28,5200886763032,0,34064001852910,[(39, 4721742850430)],[167,175,183,191,231,239,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,2683630144216,0,18960462140014,[(167, 15103539712896),(47, 5666091420516)],[175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨30,2692307749318,0,19021205375728,[(167, 15051474082284),(55, 5666091420516)],[183,191,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,175051130502,0,1400409044016,[(183, 17620796331712),(175, 17560053095998),(63, 6610439990602)],[191,255]⟩] (List.replicate 39 (default : Site))) (HAppend.hAppend [⟨32,5025835632530,0,37689428441424,[(167, 1050306783012),(103, 5666091420516)],[231,239,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,2508579013714,0,20068632109712,[(231, 17620796331712),(175, 1225357913514),(111, 6610439990602)],[239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨34,2517256618816,0,20138052950528,[(231, 17560053095998),(183, 1225357913514),(119, 6610439990602)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨35,0,0,0,[(247, 20138052950528),(239, 20068632109712),(191, 1400409044016),(127, 7554788560688)],[255]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,167,175,183,191,231,239,247]⟩
def initial : Sparse.Cells := [(35, 339, 1322619496971168),(34, 51, -543132093296781),(33, 79, -1076940953607015),(32, 14, -353114639605389),(31, 73, 33284813895082),(30, 13, -166720437170744),(29, 23, -360989680528984),(28, 5, -129894485330505),(27, 136, -832736011631030),(26, 24, -443717972514750),(25, 42, -915349493732716),(24, 9, -279466510974588),(23, 33, -147079823296636),(22, 7, -111467786146795),(21, 15, -298037802688521),(20, 3, -40136530750226),(19, 4, -111655140710563),(18, 1, -21049001880673),(17, 37, -316542921577674),(16, 8, -157412053615787),(15, 18, -408602539332247),(14, 5, -110409994213360),(13, 5, -153503199582655),(12, 2, -58256278133437),(11, 11, -80624498298984),(10, 3, -52609992668042),(9, 8, -166116515461742),(8, 2, -30556964388833),(7, 3, -61081099664099),(6, 1, -16549768157437),(5, 3, -82712940832610),(4, 1, -21574155272179),(3, 2, -52650943450261),(2, 1, -21413804427342),(1, 1, -21584281395069),(0, 1, -21418867488787)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,13,[]⟩,⟨3,12,[]⟩,⟨5,34,[]⟩,⟨7,10,[]⟩]
def batchB004 : List Choice := [⟨9,89,[]⟩]
def batchB005 : List Choice := [⟨11,20,[]⟩,⟨13,29,[]⟩,⟨15,12,[]⟩,⟨23,6,[]⟩,⟨31,7,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def batchB016 : List Choice := [⟨69,11,[]⟩,⟨71,4,[]⟩,⟨77,8,[]⟩,⟨79,2,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB004) (HAppend.hAppend batchB005 batchB016))⟩
end NOTTKernel.R04218

namespace NOTTKernel.R04218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04218

namespace NOTTKernel.R04218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04218

namespace NOTTKernel.R04218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04218

namespace NOTTKernel.R04218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04218

namespace NOTTKernel.R04218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04218

namespace NOTTKernel.R04218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04218

namespace NOTTKernel.R04218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04218

namespace NOTTKernel.R04218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB004) (Sparse.both passB005 passB016))
end NOTTKernel.R04218

namespace NOTTKernel.R04218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,5,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04218
