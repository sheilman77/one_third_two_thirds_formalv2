import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,43,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004151269629,[],[[463275200798900000,0,4,5],[475091751884200000,0,7,8],[6163304731690000000,32,8,100,997,9970,5],[4612521810000000,1,0],[4612521810000000,1,1],[4612521810000000,1,2],[4612521810000000,1,3],[4612521810000000,1,4],[4612521810000000,1,5],[4612521810000000,1,6],[4612521810000000,1,7],[4612521810000000,1,8]]⟩
def wire : List Int := (([9,7,-9302547423444,27,0,0,0,620481742798,0,0,1,1,0,620020490617,0,1,0,461252181,2,1,0,620020490617,0,1,0,461252181,3,2,1,619559238436,0,2,2,922504362,1,922504362,5,2,1,619559238436,0,1,1,922504362,7,3,1,619097986255] ++ ([0,2,5,1383756543,3,1383756543,11,3,1,619097986255,0,1,3,1383756543,15,4,1,618636734074,0,2,11,1845008724,7,1845008724,21,3,1,619097986255,0,1,5,1383756543,23,4,1,618636734074,0,2,21,1845008724,7,1845008724,31,5,1,618175481893,0,2] ++ [23,2306260905,15,2306260905,43,4,1,618636734074,0,1,11,4634597016713,47,5,1,618175481893,0,2,43,2306260905,15,4635058268894,63,6,1,617714229712,0,2,47,2767513086,31,2767513086,79,5,1,618175481893,0,1,15,2306260905,95,6,1,617714229712,0,2,79,2767513086])) ++ ([31,2767513086,111,6,1,617714229712,0,2,79,4635519521075,47,2767513086,127,7,1,617252977531,0,3,111,3228765267,95,3228765267,63,3228765267,171,5,1,618175481893,0,1,43,2306260905,175,6,1,617714229712,0,2,171,2767513086,47,2767513086,191,7,1,617252977531,0,2] ++ ([175,3228765267,63,3228765267,239,7,1,617252977531,0,2,175,3228765267,111,3228765267,255,8,1,616791725350,0,3,239,3690017448,191,3690017448,127,3690017448,367,7,1,922504362,0,1,111,9068459596292,383,8,1,461252181,0,2,367,3690017448,127,9685251321642,495,8,1,461252181] ++ [0,2,367,3690017448,239,4934333802800,511,9,1,0,0,3,495,4151269629,383,4151269629,255,5551125528150])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,367,383,495,511],27,511,-9302547423444,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,620481742798,0,5567730606666,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,367,383,495,511]⟩] (HAppend.hAppend [⟨1,620020490617,0,5567269354485,[(0, 461252181)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,367,383,495,511]⟩] [⟨2,620020490617,0,5567269354485,[(0, 461252181)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,171,175,191,239,255,367,383,495,511]⟩])) (HAppend.hAppend [⟨3,619559238436,0,5566346850123,[(2, 922504362),(1, 922504362)],[3,7,11,15,23,31,43,47,63,79,95,111,127,171,175,191,239,255,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,619559238436,0,5566346850123,[(1, 922504362)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,367,383,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,619097986255,0,5564963093580,[(5, 1383756543),(3, 1383756543)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,367,383,495,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,619097986255,0,5564963093580,[(3, 1383756543)],[11,15,31,43,47,63,79,95,111,127,171,175,191,239,255,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,618636734074,0,5563118084856,[(11, 1845008724),(7, 1845008724)],[15,31,47,63,79,95,111,127,175,191,239,255,367,383,495,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,619097986255,0,5564963093580,[(5, 1383756543)],[21,23,31,63,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,618636734074,0,5563118084856,[(21, 1845008724),(7, 1845008724)],[23,31,63,95,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,618175481893,0,5560811823951,[(23, 2306260905),(15, 2306260905)],[31,63,95,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨11,618636734074,0,4946787611687,[(11, 4634597016713)],[43,47,63,111,127,171,175,191,239,255,367,383,495,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,618175481893,0,4944481350782,[(43, 2306260905),(15, 4635058268894)],[47,63,111,127,175,191,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,617714229712,0,5558044310865,[(47, 2767513086),(31, 2767513086)],[63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,618175481893,0,5560811823951,[(15, 2306260905)],[79,95,111,127,239,255,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,617714229712,0,5558044310865,[(79, 2767513086),(31, 2767513086)],[95,127,255,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,617714229712,0,4941713837696,[(79, 4635519521075),(47, 2767513086)],[111,127,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,617252977531,0,5554815545598,[(111, 3228765267),(95, 3228765267),(63, 3228765267)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨18,618175481893,0,4944481350782,[(43, 2306260905)],[171,175,191,239,255,495,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,617714229712,0,4941713837696,[(171, 2767513086),(47, 2767513086)],[175,191,239,255,495,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,617252977531,0,5554815545598,[(175, 3228765267),(63, 3228765267)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨21,617252977531,0,4938485072429,[(175, 3228765267),(111, 3228765267)],[239,255,495,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,616791725350,0,5551125528150,[(239, 3690017448),(191, 3690017448),(127, 3690017448)],[255,511]⟩] (List.replicate 111 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,922504362,0,7841287077,[(111, 9068459596292)],[367,383,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,461252181,0,4151269629,[(367, 3690017448),(127, 9685251321642)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨25,461252181,0,4151269629,[(367, 3690017448),(239, 4934333802800)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(495, 4151269629),(383, 4151269629),(255, 5551125528150)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,367,383,495]⟩
def initial : Sparse.Cells := [(26, 175, 147485171744343),(25, 33, 58771008345705),(24, 54, 157582770369995),(23, 12, 52900205719656),(22, 88, -557728813906280),(21, 21, -97794487442127),(20, 25, -158116776931576),(19, 9, -41940982076886),(18, 2, -9325753265480),(17, 42, -302142271068001),(16, 12, -55921309435848),(15, 14, -130100055787002),(14, 5, -46478143203645),(13, 16, -116256513986365),(12, 7, -32640136429180),(11, 2, -9330365787290),(10, 9, -83660657766561),(9, 4, -37191739606536),(8, 1, -9299779910358),(7, 5, -46489674508170),(6, 2, -18599559820716),(5, 3, -27899339731074),(4, 1, -9301163666901),(3, 2, -18602327333802),(2, 1, -9302086171263),(1, 1, -9302086171263),(0, 1, -9302547423444)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,94,[]⟩]
def batchB001 : List Choice := [⟨5,93,[]⟩]
def batchB002 : List Choice := [⟨7,49,[]⟩,⟨11,30,[]⟩]
def batchB004 : List Choice := [⟨15,22,[]⟩]
def hB005P00000_1 : List Nat := [1,33,36,38,61,64,66,81,84,96]
def hB005P00000_2 : List Nat := [99]
def batchB005 : List Choice := [⟨21,100,(HAppend.hAppend hB005P00000_1 hB005P00000_2)⟩]
def batchB006 : List Choice := [⟨23,63,[1,24,27,29,44,47,59,62]⟩,⟨31,31,[1,12,15,27,30]⟩]
def batchB008 : List Choice := [⟨43,5,[]⟩,⟨47,4,[]⟩,⟨63,4,[]⟩,⟨79,8,[]⟩,⟨95,6,[5]⟩,⟨111,2,[]⟩,⟨127,2,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,2,[]⟩,⟨239,0,[]⟩,⟨255,1,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB005) (HAppend.hAppend batchB006 batchB008)))⟩
end NOTTKernel.R08723

namespace NOTTKernel.R08723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08723

namespace NOTTKernel.R08723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08723

namespace NOTTKernel.R08723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08723

namespace NOTTKernel.R08723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08723

namespace NOTTKernel.R08723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08723

namespace NOTTKernel.R08723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08723

namespace NOTTKernel.R08723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08723

namespace NOTTKernel.R08723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB005P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 10, 58954787443270091221754275283034949858534464147069271986251974553488971823376336300561211257133726947761543321163857253272242687385675924390286193305089614903102923261178201059704365405835429677109608109653584701078038287512872997326772958138200043557614043840133103702090026343666871408642658034936693805939616130049796123618298416794880426010)] 8 38548608390017639419787285)]
theorem rootB005 : Sparse.beginGate view 21 = some sB005P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB005P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 3, 10708939822210482681128423789378051946613661485864467005157781298838252733310633832103086641923585630234)] 2 522431),(Sparse.frame 127 [(4503599627370496, 10, 58954787443270091221754275283034949858534464147069271986251974553488971823376336300561211257133726947761543321163857253272242687385675924390286193305089614903102923261178201059704365405835429677109608109653584701078038287512872997326772958138200043557614043840133103702090026343666871408642658034936693805939616130049796123618298416794880426010)] 1 255)]
theorem passB005P00000_1 : Sparse.Segment view sB005P00000_0 0 hB005P00000_1 sB005P00000_1 96 :=
  FilterStep.segment view sB005P00000_0 0 hB005P00000_1 sB005P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB005P00000_2 : Sparse.Segment view sB005P00000_1 96 hB005P00000_2 [] 100 :=
  FilterStep.segment view sB005P00000_1 96 hB005P00000_2 [] 4 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08723

namespace NOTTKernel.R08723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 21 rootB005 (Sparse.join passB005P00000_1 passB005P00000_2)
end NOTTKernel.R08723

namespace NOTTKernel.R08723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08723

namespace NOTTKernel.R08723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08723

namespace NOTTKernel.R08723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB004 passB005) (Sparse.both passB006 passB008)))
end NOTTKernel.R08723

namespace NOTTKernel.R08723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,43,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08723
