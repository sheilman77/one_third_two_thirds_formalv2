import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,5,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000058180492,[],[[460260642389900000,0,0,1],[169215700061300000,0,3,4],[220834418420300000,0,4,5],[130880869187500000,0,5,6],[9404184970450000000,25,6,20,157],[83114990000000,1,0],[83114990000000,1,1],[83114990000000,1,2],[83114990000000,1,3],[83114990000000,1,4],[83114990000000,1,5],[83114990000000,1,6]]⟩
def wire : List Int := (([7,1,-4751005367311,17,0,0,0,188141879902,0,0,1,1,1,188133568403,0,1,0,8311499,2,1,1,188133568403,0,1,0,4602614735398,3,2,1,188125256904,0,2,2,16622998,1,16622998,5,2,1,188125256904,0,1,1,16622998,7,3,1,188116945405] ++ [0,2,5,24934497,3,24934497,11,3,1,188116945405,0,1,3,24934497,15,4,1,188108633906,0,2,11,33245996,7,33245996,23,4,1,188108633906,0,1,7,1692190246609,31,5,1,188100322407,0,2,23,41557495,15,41557495,37,3,1,188116945405,0,1]) ++ ([5,2208369118700,39,4,1,188108633906,0,2,37,33245996,7,2208377430199,47,5,1,188100322407,0,2,39,41557495,15,2208385741698,55,5,1,188100322407,0,2,39,1692198558108,23,41557495,63,6,1,188092010908,0,3,55,49868994,47,49868994,31,49868994,95,6,1,8311499] ++ [0,1,31,2437360757323,127,7,1,0,0,2,95,58180493,63,1316644076356]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,37,39,47,55,63,95,127],17,127,-4751005367311,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,188141879902,0,1316818617835,[],[0,1,2,3,5,7,11,15,23,31,37,39,47,55,63,95,127]⟩] (HAppend.hAppend [⟨1,188133568403,0,1316810306336,[(0, 8311499)],[1,3,5,7,11,15,23,31,37,39,47,55,63,95,127]⟩] [⟨2,188133568403,0,1316810306336,[(0, 4602614735398)],[2,3,7,11,15,23,31,39,47,55,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,188125256904,0,1316793683338,[(2, 16622998),(1, 16622998)],[3,7,11,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,188125256904,0,1316793683338,[(1, 16622998)],[5,7,15,23,31,37,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,188116945405,0,1316768748841,[(5, 24934497),(3, 24934497)],[7,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,188116945405,0,1316768748841,[(3, 24934497)],[11,15,31,47,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,188108633906,0,1316735502845,[(11, 33245996),(7, 33245996)],[15,31,47,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,188108633906,0,1316735502845,[(7, 1692190246609)],[23,31,55,63,95,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,188100322407,0,1316693945350,[(23, 41557495),(15, 41557495)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,188116945405,0,1316768748841,[(5, 2208369118700)],[37,39,47,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,188108633906,0,1316735502845,[(37, 33245996),(7, 2208377430199)],[39,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,188100322407,0,1316693945350,[(39, 41557495),(15, 2208385741698)],[47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,188100322407,0,1316693945350,[(39, 1692198558108),(23, 41557495)],[55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,188092010908,0,1316644076356,[(55, 49868994),(47, 49868994),(31, 49868994)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,8311499,0,58180493,[(31, 2437360757323)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(95, 58180493),(63, 1316644076356)],[127]⟩])))))).toArray,[1,2,3,5,7,11,15,23,31,37,39,47,55,63,95]⟩
def initial : Sparse.Cells := [(16, 32, 407010021993),(15, 8, 376130773512),(14, 24, -31569044028007),(13, 7, -3372476274881),(12, 9, -9075009323910),(11, 4, -5567705848573),(10, 1, -2542611314114),(9, 8, -19122755285072),(8, 3, -4573689331225),(7, 5, -14549398413807),(6, 2, -4899304572735),(5, 3, -9650260071052),(4, 1, -4750980432814),(3, 2, -4899354441729),(2, 1, -148390631913),(1, 1, -4750997055812),(0, 1, -4751005367311)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [135,148,158]
def batchB000 : List Choice := [⟨1,162,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,18,[]⟩,⟨3,21,[]⟩,⟨5,35,[]⟩,⟨7,10,[]⟩]
def batchB005 : List Choice := [⟨11,12,[8]⟩,⟨15,8,[]⟩,⟨23,2,[]⟩,⟨31,2,[]⟩,⟨37,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB005))⟩
end NOTTKernel.R07333

namespace NOTTKernel.R07333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07333

namespace NOTTKernel.R07333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07333

namespace NOTTKernel.R07333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07333

namespace NOTTKernel.R07333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 15, 24765128992344053368251517032702038389468629063116026260424323105087180055165183858594531297225181423570188503644354651219920981206102961169176167105568251172741637073549098369609042498182266403292760118038848535829775799778320572830369316796082099947335532799020942862626916370207185694238004565864817121187427570342799021582156228083209690840251225216572875123288545267733763197823959519468560576977699562923323849461675795571624277078309442062468015948807075289828462836196421138937368592)] 10 24730642336099055183727341606913)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(1125899906842624, 10, 13943588977756469340817806952262818375929653903153843305153271936358077176823716562309961331748252589155931544698224421130404090600563268054340256201587061448363267532631138147916108139033971955732153888111223617860716302245783031864180650680879024204022341479683743460129412989186973360271120398108071700420010142633436517954908176)] 3 130070543),(Sparse.frame 126 [(1125899906842624, 12, 93983756062111325536798443816459642723809864407682714396670192245057631197857791029238028043760810343809095093450826827426309194801429871122898839733959369242758040319729166682772586901321453362295932649491121382430367852286236148159190308923148188401900468346315847732772245869280306506492904526785396477211640929760330618295949843314455634709431416417455655764700972754712007790287846518871486480)] 4 266384472075),(Sparse.frame 127 [(562949953421312, 15, 24765128992344053368251517032702038389468629063116026260424323105087180055165183858594531297225181423570188503644354651219920981206102961169176167105568251172741637073549098369609042498182266403292760118038848535829775799778320572830369316796082099947335532799020942862626916370207185694238004565864817121187427570342799021582156228083209690840251225216572875123288545267733763197823959519468560576977699562923323849461675795571624277078309442062468015948807075289828462836196421138937368592)] 8 5896244606041683002406917)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 162 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 66 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07333

namespace NOTTKernel.R07333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07333

namespace NOTTKernel.R07333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07333

namespace NOTTKernel.R07333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07333

namespace NOTTKernel.R07333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB005))
end NOTTKernel.R07333

namespace NOTTKernel.R07333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,5,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07333
