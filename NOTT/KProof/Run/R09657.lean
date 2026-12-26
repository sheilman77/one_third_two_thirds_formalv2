import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,47,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004777105445,[],[[720855106127400000,0,4,5],[96768741795600000,0,7,8],[5217461890500000,7,6,7],[5897127212550000,7,7,8],[7123026104640000000,32,8,100,997,9970,5],[5307894940000000,1,0],[5307894940000000,1,1],[5307894940000000,1,2],[5307894940000000,1,3],[5307894940000000,1,4],[5307894940000000,1,5],[5307894940000000,1,6],[5307894940000000,1,7],[5307894940000000,1,8]]⟩
def wire : List Int := (([9,7,-9490167671519,23,0,0,0,717079715908,0,0,1,1,0,716548926414,0,1,0,530789494,2,1,0,716548926414,0,1,0,530789494,3,2,1,716018136920,0,2,2,1061578988,1,1061578988,5,2,1,716018136920,0,1,1,1061578988,7,3,1,715487347426] ++ [0,2,5,1592368482,3,1592368482,11,3,1,715487347426,0,1,3,1592368482,15,4,1,714956557932,0,2,11,2123157976,7,2123157976,21,3,1,715487347426,0,1,5,1592368482,23,4,1,714956557932,0,2,21,2123157976,7,2123157976,31,5,1,714425768438,0,2]) ++ ([23,2653947470,15,2653947470,47,5,1,990678880595,0,1,15,5829939447959,63,6,1,990148091101,0,2,47,3184736964,31,-1654333935978,127,7,1,338191097269,0,1,63,4563698956824,175,6,1,775608462029,0,1,47,1290422511396,191,7,1,775077672535,0,2,175,3715526458,63,1505492929962] ++ ([255,8,1,123120678703,0,2,191,5215655950656,127,1720563348528,303,6,1,867558201892,0,1,47,1706411490174,319,7,1,867027412398,0,2,303,3715526458,63,1829532168877,383,8,1,215070418566,0,2,319,5215655950656,127,1952652847580,431,7,1,652487783326,0,2,303,1505492929962,175,861844750921] ++ [447,8,1,651956993832,0,3,431,4246315952,319,1720563348528,191,984965429624,511,9,1,0,0,3,447,5867612944488,383,1935633767094,255,1108086108327])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,175,191,255,303,319,383,431,447,511],23,511,-9490167671519,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,717079715908,0,5745976320111,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,175,191,255,303,319,383,431,447,511]⟩] [⟨1,716548926414,0,5745445530617,[(0, 530789494)],[1,3,5,7,11,15,21,23,31,47,63,127,175,191,255,303,319,383,431,447,511]⟩]) (HAppend.hAppend [⟨2,716548926414,0,5745445530617,[(0, 530789494)],[2,3,7,11,15,23,31,47,63,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend [⟨3,716018136920,0,5744383951629,[(2, 1061578988),(1, 1061578988)],[3,7,11,15,23,31,47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,716018136920,0,5744383951629,[(1, 1061578988)],[5,7,15,21,23,31,47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,715487347426,0,5742791583147,[(5, 1592368482),(3, 1592368482)],[7,15,23,31,47,63,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,715487347426,0,5742791583147,[(3, 1592368482)],[11,15,31,47,63,127,175,191,255,303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,714956557932,0,5740668425171,[(11, 2123157976),(7, 2123157976)],[15,31,47,63,127,175,191,255,303,319,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,715487347426,0,5742791583147,[(5, 1592368482)],[21,23,31,63,127,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,714956557932,0,5740668425171,[(21, 2123157976),(7, 2123157976)],[23,31,63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,714425768438,0,5738014477701,[(23, 2653947470),(15, 2653947470)],[31,63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,990678880595,0,7395533150643,[(15, 5829939447959)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,990148091101,0,7392348413679,[(47, 3184736964),(31, -1654333935978)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,338191097269,0,2828649456855,[(63, 4563698956824)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨14,775608462029,0,6327457585441,[(47, 1290422511396)],[175,191,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,775077672535,0,6323742058983,[(175, 3715526458),(63, 1505492929962)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,123120678703,0,1108086108327,[(191, 5215655950656),(127, 1720563348528)],[255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,867558201892,0,7155005244208,[(47, 1706411490174)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,867027412398,0,7151289717750,[(303, 3715526458),(63, 1829532168877)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,215070418566,0,1935633767094,[(319, 5215655950656),(127, 1952652847580)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨20,652487783326,0,5871859260440,[(303, 1505492929962),(175, 861844750921)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,651956993832,0,5867612944488,[(431, 4246315952),(319, 1720563348528),(191, 984965429624)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 5867612944488),(383, 1935633767094),(255, 1108086108327)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,175,191,255,303,319,383,431,447]⟩
def initial : Sparse.Cells := [(22, 114, 140610597631876),(21, 48, -170093433247677),(20, 10, -9728344873935),(19, 33, -30759199559668),(18, 19, -102598052039725),(17, 5, -9742544192230),(16, 33, -40624946785096),(15, 19, -109214546278425),(14, 5, -11822489086120),(13, 14, -54595750448527),(12, 14, -118487535844063),(11, 5, -18274601643100),(10, 9, -85339852461981),(9, 4, -37939439106316),(8, 1, -9486982934555),(7, 5, -47424298882895),(6, 2, -18973965869110),(5, 3, -28460948803665),(4, 1, -9488575303037),(3, 2, -18977150606074),(2, 1, -9489636882025),(1, 1, -9489636882025),(0, 1, -9490167671519)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,30,[]⟩,⟨5,33,[]⟩,⟨7,19,[]⟩]
def batchB003 : List Choice := [⟨11,11,[]⟩,⟨15,7,[]⟩]
def hB005P00000_1 : List Nat := [1,2,9,10,12,18,19,28,30,31,32,35,36,37,38,40,55,57,58,59,62,63,64,65,67,73,75,76,77,80,81,82,89,90,92,93,94,96]
def hB005P00000_2 : List Nat := [97,98,99,102,103,104]
def batchB005 : List Choice := [⟨21,105,(HAppend.hAppend hB005P00000_1 hB005P00000_2)⟩]
def batchB006 : List Choice := [⟨23,57,[1,16,18,19,20,23,24,25,27,30,32,33,36,37,38,45,49,50,51,54,55,56]⟩,⟨31,16,[8,10,11,14,15]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨127,3,[2]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB003) (HAppend.hAppend batchB005 batchB006))⟩
end NOTTKernel.R09657

namespace NOTTKernel.R09657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09657

namespace NOTTKernel.R09657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09657

namespace NOTTKernel.R09657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09657

namespace NOTTKernel.R09657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09657

namespace NOTTKernel.R09657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09657

namespace NOTTKernel.R09657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB005P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 11, 1179936066943362071298485116341180670233198757843964482788027845144217274379914259049574630684427150418263840833378470835410912238808264160263393140585791901020040335537363164197297587681065092403973266041420608101734446756523597880925145185096688572151541010347456827378519198244308422486884232123917938849585019872660343929272648214636535119111344327545405787438898429974)] 7 18822562690163288356885)]
theorem rootB005 : Sparse.beginGate view 21 = some sB005P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB005P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(1125899906842624, 2, 2940082777550899782950603105875700351662485032004126517563959934998)] 1 255),(Sparse.frame 127 [(2251799813685248, 11, 1179936066943362071298485116341180670233198757843964482788027845144217274379914259049574630684427150418263840833378470835410912238808264160263393140585791901020040335537363164197297587681065092403973266041420608101734446756523597880925145185096688572151541010347456827378519198244308422486884232123917938849585019872660343929272648214636535119111344327545405787438898429974)] 2 522431)]
theorem passB005P00000_1 : Sparse.Segment view sB005P00000_0 0 hB005P00000_1 sB005P00000_1 96 :=
  FilterStep.segment view sB005P00000_0 0 hB005P00000_1 sB005P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB005P00000_2 : Sparse.Segment view sB005P00000_1 96 hB005P00000_2 [] 105 :=
  FilterStep.segment view sB005P00000_1 96 hB005P00000_2 [] 9 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09657

namespace NOTTKernel.R09657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 21 rootB005 (Sparse.join passB005P00000_1 passB005P00000_2)
end NOTTKernel.R09657

namespace NOTTKernel.R09657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09657

namespace NOTTKernel.R09657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB003) (Sparse.both passB005 passB006))
end NOTTKernel.R09657

namespace NOTTKernel.R09657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,47,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09657
