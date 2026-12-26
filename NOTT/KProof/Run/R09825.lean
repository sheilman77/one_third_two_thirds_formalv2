import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,13,13,45],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002358717008,[],[[343866506866500000,0,1,2],[334808758246900000,0,3,4],[301327882422200000,0,4,5],[2002633642700000000,1,7],[2948396260000000,1,0],[2948396260000000,1,1],[2948396260000000,1,2],[2948396260000000,1,3],[2948396260000000,1,4],[2948396260000000,1,5],[2948396260000000,1,6]]⟩
def wire : List Int := (([8,7,-5155797985664,26,0,0,0,202327241652,0,0,1,1,0,202032402026,0,1,0,294839626,2,1,0,202032402026,0,1,0,294839626,3,2,1,201737562400,0,2,2,589679252,1,589679252,5,2,1,201737562400,0,1,1,3439254747917,7,3,1,201442722774] ++ ([0,2,5,884518878,3,884518878,13,3,1,201442722774,0,1,5,884518878,15,4,1,201147883148,0,2,13,1179358504,7,1179358504,19,3,1,201442722774,0,1,3,3348972101347,23,4,1,201147883148,0,2,19,1179358504,7,3349266940973,31,5,1,200853043522,0,2] ++ [23,1474198130,15,1474198130,45,4,1,201147883148,0,1,13,3014458182726,47,5,1,200853043522,0,2,45,1474198130,15,3014753022352,63,6,1,200558203896,0,2,47,1769037756,31,1769037756,77,4,1,201147883148,0,1,13,1179358504,79,5,1,200853043522,0,2,77,1474198130])) ++ ([15,1474198130,95,6,1,200558203896,0,2,79,1769037756,31,1769037756,109,5,1,200853043522,0,2,77,3014753022352,45,1474198130,111,6,1,200558203896,0,3,109,1769037756,79,3015047861978,47,1769037756,127,7,1,200263364270,0,3,111,2063877382,95,2063877382,63,2063877382,173,5] ++ ([1,884518878,0,1,45,1001316821350,175,6,1,589679252,0,2,173,1769037756,47,1201580185620,191,7,1,294839626,0,2,175,2063877382,63,1401843549890,237,6,1,589679252,0,2,173,1769037756,109,1201580185620,239,7,1,294839626,0,3,237,2063877382,175,2063877382,111,1401843549890] ++ [255,8,1,0,0,3,239,2358717008,191,2358717008,127,1602106914160])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,173,175,191,237,239,255],26,255,-5155797985664,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,202327241652,0,1410393899044,[],[0,1,2,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,173,175,191,237,239,255]⟩] (HAppend.hAppend [⟨1,202032402026,0,1410099059418,[(0, 294839626)],[1,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,173,175,191,237,239,255]⟩] [⟨2,202032402026,0,1410099059418,[(0, 294839626)],[2,3,7,15,19,23,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend [⟨3,201737562400,0,1409509380166,[(2, 589679252),(1, 589679252)],[3,7,15,19,23,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,201737562400,0,1409509380166,[(1, 3439254747917)],[5,7,13,15,23,31,45,47,63,77,79,95,109,111,127,173,175,191,237,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,201442722774,0,1408624861288,[(5, 884518878),(3, 884518878)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨6,201442722774,0,1408624861288,[(5, 884518878)],[13,15,31,45,47,63,77,79,95,109,111,127,173,175,191,237,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,201147883148,0,1407445502784,[(13, 1179358504),(7, 1179358504)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,201442722774,0,1408624861288,[(3, 3348972101347)],[19,23,31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨9,201147883148,0,1407445502784,[(19, 1179358504),(7, 3349266940973)],[23,31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,200853043522,0,1405971304654,[(23, 1474198130),(15, 1474198130)],[31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨11,201147883148,0,1007508453496,[(13, 3014458182726)],[45,47,63,109,111,127,173,175,191,237,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,200853043522,0,1206002780010,[(45, 1474198130),(15, 3014753022352)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,200558203896,0,1404202266898,[(47, 1769037756),(31, 1769037756)],[63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨14,201147883148,0,1607414027428,[(13, 1179358504)],[77,79,95,109,111,127,237,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,200853043522,0,1605939829298,[(77, 1474198130),(15, 1474198130)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,200558203896,0,1604170791542,[(79, 1769037756),(31, 1769037756)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨17,200853043522,0,1206002780010,[(77, 3014753022352),(45, 1474198130)],[109,111,127,237,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨18,200558203896,0,1404202266898,[(109, 1769037756),(79, 3015047861978),(47, 1769037756)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,200263364270,0,1602106914160,[(111, 2063877382),(95, 2063877382),(63, 2063877382)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 45 (default : Site)) (HAppend.hAppend [⟨20,884518878,0,6191632146,[(45, 1001316821350)],[173,175,191,237,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,589679252,0,4422594390,[(173, 1769037756),(47, 1201580185620)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,294839626,0,2358717008,[(175, 2063877382),(63, 1401843549890)],[191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 45 (default : Site)) (HAppend.hAppend [⟨23,589679252,0,4422594390,[(173, 1769037756),(109, 1201580185620)],[237,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨24,294839626,0,2358717008,[(237, 2063877382),(175, 2063877382),(111, 1401843549890)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 2358717008),(191, 2358717008),(127, 1602106914160)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,173,175,191,237,239]⟩
def initial : Sparse.Cells := [(25, 81, 53633480739786),(24, 21, 33956158691365),(23, 3, 7306477537055),(22, 20, 7918119920369),(21, 6, 7935593461424),(20, 1, 2300411124833),(19, 40, -52421781835676),(18, 12, 1873390197768),(17, 2, 2601137003226),(16, 14, -34722060624917),(15, 5, -15440881750375),(14, 1, -1714184520739),(13, 14, -19655666503807),(12, 5, -374487629265),(11, 1, 1299094303483),(10, 9, -19305945403126),(9, 5, -5585144966010),(8, 2, -3611882730878),(7, 4, -13734068220286),(6, 1, -1715363879243),(5, 3, -12023421775059),(4, 1, -1716248398121),(3, 2, -10309826933572),(2, 1, -5155503146038),(1, 1, -5155503146038),(0, 1, -5155797985664)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,61]
def hB000P00000_2 : List Nat := [105,111,116,117]
def batchB000 : List Choice := [⟨3,128,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,41,[]⟩,⟨7,29,[]⟩,⟨13,23,[]⟩]
def batchB004 : List Choice := [⟨15,12,[]⟩,⟨19,4,[]⟩,⟨23,3,[]⟩,⟨31,6,[1]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨77,8,[]⟩,⟨79,4,[]⟩,⟨95,1,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨173,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨237,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R09825

namespace NOTTKernel.R09825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09825

namespace NOTTKernel.R09825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09825

namespace NOTTKernel.R09825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09825

namespace NOTTKernel.R09825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 16, 74940443496321250914784020940613961840956827566804399361917723552992320499262431660818530406435763703027201636829590822094886459402202639650810835047030047301405902747728613511146022522512104386130234803923961135842020504975808167603938298281856071959144787827993443321314890169083301044083740279165610553156789095190754956350662262677996476078000194546787691823363164216595940152451849994616937068788269443871385024843647490444521760045198918029495704833695175000622365349885989457377110149522005070541279546466966196418542340726809)] 10 60237862350376717480075945064451)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(1125899906842624, 12, 253000453330513350686631469518996048876711544127963014258970646551975239709184937602612099358547238348629808414351039120945898929913541129020008331321315224131393920490302537908231353342763282999340510694111868942181786399164995242296618705149805259851182538048483888373090030348930499071279466843981816202929345668903321527972569772872495376045531050704073923265478681)] 1 95),(Sparse.frame 126 [(1125899906842624, 12, 301468828162271289927370087714878997533974067041425920798073924284737944769130657346768157112242285477472528902167297671339220871055259454519970774603087836196027701945306596307124949407294636904146729587392976434078067405406056017577840167447203078934562012598401492351765828021653216183219934443698883615197274932857810416170969395530254749223783278349232751097631518037451795972814171603195605017)] 5 1671936543389727),(Sparse.frame 127 [(1125899906842624, 16, 74940443496321250914784020940613961840956827566804399361917723552992320499262431660818530406435763703027201636829590822094886459402202639650810835047030047301405902747728613511146022522512104386130234803923961135842020504975808167603938298281856071959144787827993443321314890169083301044083740279165610553156789095190754956350662262677996476078000194546787691823363164216595940152451849994616937068788269443871385024843647490444521760045198918029495704833695175000622365349885989457377110149522005070541279546466966196418542340726809)] 7 7012610131685705562131)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 128 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 32 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09825

namespace NOTTKernel.R09825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09825

namespace NOTTKernel.R09825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09825

namespace NOTTKernel.R09825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09825

namespace NOTTKernel.R09825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R09825

namespace NOTTKernel.R09825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,13,13,45],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09825
