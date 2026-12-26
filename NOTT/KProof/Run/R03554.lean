import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009376963729,[],[[607485279733900000,0,1,2],[109125115112000000,4,1,2],[8020695960700000,4,3,4],[142937404201100000,4,4,5],[233063898803000000000,5,5,6],[1091251151120000000,27,7958],[13395662470000000,1,0],[13395662470000000,1,1],[13395662470000000,1,2],[13395662470000000,1,3],[13395662470000000,1,4],[13395662470000000,1,5],[13395662470000000,1,6]]⟩
def wire : List Int := (([7,6,-9750151950482,20,0,0,0,1180071198646,-6547506906720,0,1,1,0,1264013782861,-6547506906720,1,0,-83942584215,2,1,1,8037397478,0,1,0,1172033801168,3,2,1,91979981693,0,2,2,-167885168430,1,2344067602336,5,2,1,2384379780851,-6547506906720,1,1,3834120801359,7,3,1,1549468308745] ++ [0,2,5,2504734416318,3,-4372464981156,9,2,1,1176628190348,-6547506906720,1,1,174771185026,11,3,1,4594389180,0,2,9,3516101403504,3,262156777539,13,3,1,2296994188338,-6547506906720,2,9,2713754803369,5,262156777539,15,4,1,1462082716232,0,3,13,3339645888424,11,-5829953308208,7,349542370052,21,3]) ++ ([1,923975635283,-6547506906720,1,5,4381212436704,23,4,1,89064163177,0,2,21,3339645888424,7,5841616582272,29,4,1,836590042770,-6547506906720,2,21,349542370052,13,5841616582272,31,5,1,1678570664,0,3,29,4174557360530,23,436927962565,15,7302020727840,39,4,1,2407316556645,0,1,7,-3431392991600,47,5] ++ [1,2319930964132,0,2,39,436927962565,15,-4289241239500,55,5,1,946912411077,0,2,39,7302020727840,23,-4289241239500,63,6,1,859526818564,0,3,55,524313555078,47,8762424873408,31,-5147089487400,111,6,1,1460404145568,0,1,47,5157160911384,127,7,1,0,0,2,111,10222829018976,63,6016687729948]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,111,127],20,127,-9750151950482,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1180071198646,-6547506906720,3607971072457,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,111,127]⟩] [⟨1,1264013782861,-6547506906720,4947890042055,[(0, -83942584215)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,111,127]⟩]) (HAppend.hAppend [⟨2,8037397478,0,2435937271289,[(0, 1172033801168)],[2,3,7,11,15,23,31,39,47,55,63,111,127]⟩] [⟨3,91979981693,0,2603822439719,[(2, -167885168430),(1, 2344067602336)],[3,7,11,15,23,31,39,47,55,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2384379780851,-6547506906720,9027384530241,[(1, 3834120801359)],[5,7,13,15,21,23,29,31,39,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1549468308745,0,7148142787385,[(5, 2504734416318),(3, -4372464981156)],[7,15,23,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1176628190348,-6547506906720,5857767065684,[(1, 174771185026)],[9,11,13,15,29,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4594389180,0,2341665662180,[(9, 3516101403504),(3, 262156777539)],[11,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2296994188338,-6547506906720,10885772185350,[(9, 2713754803369),(5, 262156777539)],[13,15,29,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,1462082716232,0,8171618970388,[(13, 3339645888424),(11, -5829953308208),(7, 349542370052)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,923975635283,-6547506906720,4646172093537,[(5, 4381212436704)],[21,23,29,31,55,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,89064163177,0,1306526205113,[(21, 3339645888424),(7, 5841616582272)],[23,31,55,63,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,836590042770,-6547506906720,5044155603078,[(21, 349542370052),(13, 5841616582272)],[29,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,1678570664,0,869598242548,[(29, 4174557360530),(23, 436927962565),(15, 7302020727840)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,2407316556645,0,13843022012866,[(7, -3431392991600)],[39,47,55,63,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2319930964132,0,14779112603356,[(39, 436927962565),(15, -4289241239500)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,946912411077,0,6541001285026,[(39, 7302020727840),(23, -4289241239500)],[55,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,859526818564,0,6016687729948,[(55, 524313555078),(47, 8762424873408),(31, -5147089487400)],[63,127]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨18,1460404145568,0,10222829018976,[(47, 5157160911384)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(111, 10222829018976),(63, 6016687729948)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,111]⟩
def initial : Sparse.Cells := [(19, 44, 46640634138190),(18, 11, -87821219217670),(17, 33, -176539960941160),(16, 7, -43251746469548),(15, 11, -144549989242894),(14, 3, -38770378504237),(13, 15, -11588751410752),(12, 3, -21911891984299),(11, 4, -9230465190831),(10, 1, -8166268203354),(9, 8, -72776464710352),(8, 2, -25778399315541),(7, 3, -21854938641194),(6, 1, -16206830256391),(5, 3, -28476199529437),(4, 1, -12547480640058),(3, 2, -16236030250105),(2, 1, -8578118149314),(1, 1, -16381601441417),(0, 1, -16297658857202)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,103,[]⟩]
def batchB001 : List Choice := [⟨3,40,[]⟩,⟨5,16,[]⟩,⟨7,4,[]⟩,⟨9,17,[]⟩,⟨11,6,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨21,14,[]⟩,⟨23,4,[]⟩,⟨29,4,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB008))⟩
end NOTTKernel.R03554

namespace NOTTKernel.R03554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03554

namespace NOTTKernel.R03554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03554

namespace NOTTKernel.R03554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03554

namespace NOTTKernel.R03554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 13, 124322221327684516652279557420235562878152190371200524819266588991287405845602765518996891661572937485098293101083330686779864893086891498998143271662785097687334384338797990812611266840695667773684578314681651804119744223034102759209191212856077936335085072162319339088456324343378373621495341203447905570734590815068862790740705613717813370383197660940466126419325121128327152321778020799611060017710415285153493681862851552111004820107283)] 7 2288225191448729884674)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 13, 124322221327684516652279557420235562878152190371200524819266588991287405845602765518996891661572937485098293101083330686779864893086891498998143271662785097687334384338797990812611266840695667773684578314681651804119744223034102759209191212856077936335085072162319339088456324343378373621495341203447905570734590815068862790740705613717813370383197660940466126419325121128327152321778020799611060017710415285153493681862851552111004820107283)] 3 130070543)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 103 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 7 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03554

namespace NOTTKernel.R03554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03554

namespace NOTTKernel.R03554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03554

namespace NOTTKernel.R03554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03554

namespace NOTTKernel.R03554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB008))
end NOTTKernel.R03554

namespace NOTTKernel.R03554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03554
