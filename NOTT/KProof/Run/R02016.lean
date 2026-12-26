import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,7,71],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025241156727,[],[[117571876509900000,4,3,4],[225711631647800000,4,4,5],[32835824592110000,7,5,6],[22602714610690000000,1,7],[1026466142733000000000,5,6,7],[31551445910000000,1,0],[31551445910000000,1,1],[31551445910000000,1,2],[31551445910000000,1,3],[31551445910000000,1,4],[31551445910000000,1,5],[31551445910000000,1,6]]⟩
def wire : List Int := ((([8,2,-18845566851174,35,0,0,0,2282357473203,0,0,1,1,0,2364794654712,0,1,0,-82437181509,2,1,1,2529112722551,0,1,0,-246755249348,3,2,1,2611549904060,0,2,2,-164874363018,1,-493510498696,5,2,1,2361639510121,0,1,1,6310289182,7,3,1,4615313390279] ++ [0,2,5,-6761021640474,3,-6011290458657,9,2,1,1100328418923,0,1,1,2528932471578,11,3,1,1347083668271,0,2,9,-740265748044,3,3793398707367,13,3,1,1097173274332,0,2,9,9465433773,5,3793398707367,15,4,1,3350847154490,0,3,13,-9014695520632,11,-8015053944876,7,5057864943156,18,2]) ++ ([1,1194649632643,0,1,2,2668926179816,19,3,1,1277086814152,0,2,18,-247311544527,3,4003389269724,23,4,1,3280850300371,0,2,19,-8015053944876,7,5337852359632,27,4,1,12620578363,0,2,19,5057864943156,11,5337852359632,31,5,1,2016384064582,0,3,27,-10018817431095,23,6322331178945,15,6672315449540] ++ [39,4,1,2605239614879,0,1,7,8040295101600,47,5,1,1340773379090,0,2,39,6322331178945,15,10050368877000,55,5,1,1270776524971,0,2,39,6672315449540,23,10050368877000,63,6,1,6310289182,0,3,55,7586797414734,47,8006778539448,31,12060442652400,71,4,1,5842808419433,0,1,7,-4909980116616])) ++ (([79,5,1,4578342183644,0,2,71,6322331178945,15,-6137475145770,87,5,1,4508345329525,0,2,71,6672315449540,23,-6137475145770,95,6,1,3243879093736,0,3,87,7586797414734,79,8006778539448,31,-7364970174924,103,5,1,3832734644033,0,2,71,10050368877000,39,-6137475145770,111,6,1,2568268408244,0,3] ++ [103,7586797414734,79,12060442652400,47,-7364970174924,119,6,1,2498271554125,0,3,103,8006778539448,87,12060442652400,55,-7364970174924,127,7,1,1233805318336,0,4,119,8851263650523,111,9341241629356,95,14070516427800,63,-8592465204078,199,5,1,4609003101097,0,1,71,6169026591680,207,6,1,3344536865308,0,2,199,7586797414734]) ++ ([79,7402831910016,215,6,1,3274540011189,0,2,199,8006778539448,87,7402831910016,223,7,1,2010073775400,0,3,215,8851263650523,207,9341241629356,95,8636637228352,231,6,1,2598929325697,0,2,199,12060442652400,103,7402831910016,239,7,1,1334463089908,0,3,231,8851263650523,207,14070516427800,111,8636637228352,247,7] ++ [1,1264466235789,0,3,231,9341241629356,215,14070516427800,119,8636637228352,255,8,1,0,0,4,247,10115729886312,239,10675704719264,223,16080590203200,127,9870442546688])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255],35,255,-18845566851174,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2282357473203,0,10363684465572,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] [⟨1,2364794654712,0,10446121647081,[(0, -82437181509)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]) (HAppend.hAppend [⟨2,2529112722551,0,10799082142360,[(0, -246755249348)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] [⟨3,2611549904060,0,12380856776795,[(2, -164874363018),(1, -493510498696)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2361639510121,0,14113827945793,[(1, 6310289182)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4615313390279,0,23577385308484,[(5, -6761021640474),(3, -6011290458657)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1100328418923,0,7917189175503,[(1, 2528932471578)],[9,11,13,15,27,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1347083668271,0,8657454923547,[(9, -740265748044),(3, 3793398707367)],[11,15,27,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1097173274332,0,10320429238426,[(9, 9465433773),(5, 3793398707367)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3350847154490,0,19335124759058,[(13, -9014695520632),(11, -8015053944876),(7, 5057864943156)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,1194649632643,0,8130155962544,[(2, 2668926179816)],[18,19,23,27,31,55,63,87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend [⟨11,1277086814152,0,8377467507071,[(18, -247311544527),(3, 4003389269724)],[19,23,27,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3280850300371,0,18915143634344,[(19, -8015053944876),(7, 5337852359632)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,12620578363,0,3319602563915,[(19, 5057864943156),(11, 5337852359632)],[27,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2016384064582,0,13338419995010,[(27, -10018817431095),(23, 6322331178945),(15, 6672315449540)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,2605239614879,0,15537090206884,[(7, 8040295101600)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1340773379090,0,9284755882058,[(39, 6322331178945),(15, 10050368877000)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,1270776524971,0,8864774757344,[(39, 6672315449540),(23, 10050368877000)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,6310289182,0,1277977342610,[(55, 7586797414734),(47, 8006778539448),(31, 12060442652400)],[63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,5842808419433,0,36778853613659,[(7, -4909980116616)],[71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,4578342183644,0,31272126828444,[(71, 6322331178945),(15, -6137475145770)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,4508345329525,0,30782148849611,[(71, 6672315449540),(23, -6137475145770)],[87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,3243879093736,0,23940958974488,[(87, 7586797414734),(79, 8006778539448),(31, -7364970174924)],[95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,3832734644033,0,26728484736659,[(71, 10050368877000),(39, -6137475145770)],[103,111,119,127,231,239,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,2568268408244,0,19211684176044,[(103, 7586797414734),(79, 12060442652400),(47, -7364970174924)],[111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,2498271554125,0,18721706197211,[(103, 8006778539448),(87, 12060442652400),(55, -7364970174924)],[119,127,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,1233805318336,0,9870442546688,[(119, 8851263650523),(111, 9341241629356),(95, 14070516427800),(63, -8592465204078)],[127,255]⟩] (List.replicate 71 (default : Site))) (HAppend.hAppend [⟨27,4609003101097,0,31517414168068,[(71, 6169026591680)],[199,207,215,223,231,239,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,3344536865308,0,24746221147064,[(199, 7586797414734),(79, 7402831910016)],[207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨29,3274540011189,0,24186246314112,[(199, 8006778539448),(87, 7402831910016)],[215,223,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,2010073775400,0,16080590203200,[(215, 8851263650523),(207, 9341241629356),(95, 8636637228352)],[223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨31,2598929325697,0,19456971515668,[(199, 12060442652400),(103, 7402831910016)],[231,239,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,1334463089908,0,10675704719264,[(231, 8851263650523),(207, 14070516427800),(111, 8636637228352)],[239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨33,1264466235789,0,10115729886312,[(231, 9341241629356),(215, 14070516427800),(119, 8636637228352)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨34,0,0,0,[(247, 10115729886312),(239, 10675704719264),(223, 16080590203200),(127, 9870442546688)],[255]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247]⟩
def initial : Sparse.Cells := [(34, 294, 707548460248346),(33, 45, -269812204234404),(32, 51, -352544263155134),(31, 9, -123646936897494),(30, 66, -794763452577128),(29, 12, -221641149207228),(28, 14, -272696197287451),(27, 3, -72606867871016),(26, 132, -1239217774925508),(25, 24, -384720783407934),(24, 28, -474675574207952),(23, 6, -131638388443774),(22, 40, -882884141833789),(21, 9, -239680104144700),(20, 11, -304280872670813),(19, 3, -91113947646056),(18, 40, -190044417659233),(17, 9, -103702214353432),(16, 11, -135927294834005),(15, 3, -52263121991408),(14, 20, -347979502186330),(13, 6, -64386738901674),(12, 6, -131758251972644),(11, 3, -47342639920704),(10, 1, -16423395920706),(9, 8, -183034117395432),(8, 2, -31517901163466),(7, 3, -48231250889334),(6, 1, -16399071561105),(5, 3, -76384007296208),(4, 1, -18921693743501),(3, 2, -38678710994919),(2, 1, -19092322100522),(1, 1, -18928004032683),(0, 1, -18845566851174)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,43,[]⟩,⟨3,23,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩]
def batchB004 : List Choice := [⟨9,38,[]⟩,⟨11,19,[]⟩,⟨13,7,[]⟩,⟨15,4,[]⟩]
def batchB008 : List Choice := [⟨18,27,[]⟩,⟨19,17,[]⟩,⟨23,4,[]⟩,⟨27,8,[]⟩,⟨31,4,[]⟩,⟨39,4,[]⟩,⟨47,4,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩]
def batchB031 : List Choice := [⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB004) (HAppend.hAppend batchB008 batchB031))⟩
end NOTTKernel.R02016

namespace NOTTKernel.R02016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02016

namespace NOTTKernel.R02016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02016

namespace NOTTKernel.R02016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02016

namespace NOTTKernel.R02016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02016

namespace NOTTKernel.R02016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02016

namespace NOTTKernel.R02016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02016

namespace NOTTKernel.R02016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB031 : batchB031.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02016

namespace NOTTKernel.R02016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB004) (Sparse.both passB008 passB031))
end NOTTKernel.R02016

namespace NOTTKernel.R02016
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,7,71],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02016
