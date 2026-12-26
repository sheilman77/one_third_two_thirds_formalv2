import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,15,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002666787154,[],[[218085078877800000,0,0,1],[460208979083700000,0,1,2],[295118339129000000,0,4,5],[2591306741570000000,1,5],[71898194620000,7,4,5],[4444645260000000,1,0],[4444645260000000,1,1],[4444645260000000,1,2],[4444645260000000,1,3],[4444645260000000,1,4]]⟩
def wire : List Int := ([6,1,-5162772979203,14,0,0,0,261352996786,0,0,1,1,1,260908532260,0,1,0,444464526,2,1,1,262695561888,0,1,0,2179508223676,3,2,1,262251097362,0,2,2,888929052,1,-2685130204,5,2,1,260464067734,0,1,1,4602978719889,7,3,1,261806632836] ++ ([0,2,5,-4027695306,3,1333393578,13,3,1,260019603208,0,1,5,1333393578,15,4,1,261362168310,0,2,13,-5370260408,7,1777858104,31,5,1,251940854695,0,1,15,47106568075,34,2,1,10754707193,0,1,2,3455065100680,35,3,1,10310242667,0,2,34,1333393578] ++ [3,3707005955375,39,4,1,9865778141,0,2,35,1777858104,7,3958946810070,47,5,1,9421313615,0,2,39,2222322630,15,4210887664765,63,6,1,0,0,2,47,56527881690,31,1511645128170]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,31,34,35,39,47,63],14,63,-5162772979203,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,261352996786,0,1559622282249,[],[0,1,2,3,5,7,13,15,31,34,35,39,47,63]⟩] [⟨1,260908532260,0,1559177817723,[(0, 444464526)],[1,3,5,7,13,15,31,35,39,47,63]⟩]) (HAppend.hAppend [⟨2,262695561888,0,1562751876979,[(0, 2179508223676)],[2,3,7,15,31,34,35,39,47,63]⟩] (HAppend.hAppend [⟨3,262251097362,0,1561862947927,[(2, 888929052),(1, -2685130204)],[3,7,15,31,35,39,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,260464067734,0,1554714829415,[(1, 4602978719889)],[5,7,13,15,31,39,47,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,261806632836,0,1560529554349,[(5, -4027695306),(3, 1333393578)],[7,15,31,39,47,63]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨6,260019603208,0,1553381435837,[(5, 1333393578)],[13,15,31,47,63]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,261362168310,0,1558751696245,[(13, -5370260408),(7, 1777858104)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,251940854695,0,1511645128170,[(15, 47106568075)],[31,63]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨9,10754707193,0,61861456002,[(2, 3455065100680)],[34,35,39,47,63]⟩] [⟨10,10310242667,0,60528062424,[(34, 1333393578),(3, 3707005955375)],[35,39,47,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,9865778141,0,58750204320,[(35, 1777858104),(7, 3958946810070)],[39,47,63]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,9421313615,0,56527881690,[(39, 2222322630),(15, 4210887664765)],[47,63]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,0,0,0,[(47, 56527881690),(31, 1511645128170)],[63]⟩])))))).toArray,[1,2,3,5,7,13,15,31,34,35,39,47]⟩
def initial : Sparse.Cells := [(13, 14, 8038693681873),(12, 10, 10504561341593),(11, 6, 2913830008353),(10, 3, -260243821875),(9, 1, 471800345153),(8, 4, -9077726989300),(7, 4, -9266153261600),(6, 1, -558016401210),(5, 3, -8708100174294),(4, 1, -559349794788),(3, 2, -8147389471356),(2, 1, -2983264755527),(1, 1, -5162328514677),(0, 1, -5162772979203)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,74,[1,20,21,22,23,24,28,29,40,50,52,53,66,68,69,70,71]⟩]
def hB001P00000_1 : List Nat := [1,2,3,20,21,23,34,35,37,40,41,46,47,48,50,51,62,63,65,71,72,77,78,79,81,82,85,86,91,92,93,95]
def hB001P00000_2 : List Nat := [97,98,100,101,102,104,105,106,117,118,120,126,127,132,133,134,136,137,140,141,146,147,148,150,152,153,155,156,157,159,160,166,167,172,173,174,176,178,179,181,182,183]
def batchB001 : List Choice := [⟨2,184,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,82,[1,2,3,14,15,17,23,24,29,30,31,33,34,37,38,43,44,45,47,49,50,52,53,54,56,57,63,64,69,70,71,73,75,76,78,79,80]⟩,⟨5,5,[]⟩]
def batchB004 : List Choice := [⟨7,11,[1,4,9,10]⟩,⟨13,4,[3]⟩,⟨15,3,[2]⟩,⟨31,3,[1,2]⟩,⟨34,0,[]⟩,⟨35,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R07530

namespace NOTTKernel.R07530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07530

namespace NOTTKernel.R07530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07530

namespace NOTTKernel.R07530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07530

namespace NOTTKernel.R07530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07530

namespace NOTTKernel.R07530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 10, 466418129188712885075737667581638598069332993541526971221327240214741118565417128444027539406641326653802721889213394026267824221193793667504390008201906131220249102096013943777864987163947019798836394083052850062093041588509718532645700590096745299876470530810790733345346819761006782050333330536460101555486736397)] 5 545486645762050)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 4, 29826067070146109536705438417045103135979686615023922330389812533969536101216222936081964359137455475604140687169065740091807768589)] 1 31),(Sparse.frame 126 [(281474976710656, 10, 220925127707849089145692820476627605256080854663557602457098183863765290563322302208449702888924890685870377983499652186390265909203422191547806441936948879324187239554629486298624268997934571229890852043490004827320123512349347263842516941075654910679262382271323386952809452060328460800794474370690226475896470005149709)] 1 31),(Sparse.frame 127 [(140737488355328, 10, 466418129188712885075737667581638598069332993541526971221327240214741118565417128444027539406641326653802721889213394026267824221193793667504390008201906131220249102096013943777864987163947019798836394083052850062093041588509718532645700590096745299876470530810790733345346819761006782050333330536460101555486736397)] 4 266350901251)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  Sparse.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 184 :=
  Sparse.segment view sB001P00000_1 96 hB001P00000_2 [] 88 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07530

namespace NOTTKernel.R07530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R07530

namespace NOTTKernel.R07530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07530

namespace NOTTKernel.R07530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07530

namespace NOTTKernel.R07530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R07530

namespace NOTTKernel.R07530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,15,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07530
