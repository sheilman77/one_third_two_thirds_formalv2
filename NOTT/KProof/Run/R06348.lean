import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,15,23,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004994014879,[],[[655996083815700000,0,5,6],[114667972061400000,4,1,2],[11466797206140000,7,2,3],[1146679720614000000,27,8688],[6242518600000000,1,0],[6242518600000000,1,1],[6242518600000000,1,2],[6242518600000000,1,3],[6242518600000000,1,4],[6242518600000000,1,5],[6242518600000000,1,6],[6242518600000000,1,7]]⟩
def wire : List Int := (([8,6,-11352717189320,19,0,0,0,1235152019153,-6880078323684,0,1,1,0,1603013295513,-6880078323684,1,0,-367861276360,2,1,1,4369763019,0,1,0,1230782256134,3,2,1,372231039379,0,2,2,-735722552720,1,2461564512268,5,2,1,1233903515434,-6880078323684,1,1,738219560158,7,3,1,3121259300] ++ [0,2,5,3692346768402,3,1107329340237,9,2,1,2749068764267,-6880078323684,1,1,-2292110937508,11,3,1,1518286508133,0,2,9,3692346768402,3,-3438166406262,13,3,1,2379958984188,-6880078323684,2,9,1107329340237,5,-3438166406262,15,4,1,1149176728054,0,3,13,4923129024536,11,1476439120316,7,-4584221875016,23,4]) ++ ([1,2497007440,0,1,7,2497007440,31,5,1,1148552476194,0,2,23,-5730277343770,15,3121259300,47,5,1,1148552476194,0,1,15,3121259300,63,6,1,1147928224334,0,2,47,3745511160,31,3745511160,87,5,1,1872755580,0,1,23,6563082097457,95,6,1,1147928224334,0,2] ++ [87,-6876332812524,31,6563706349317,127,7,1,1147303972474,0,2,95,4369763020,63,4369763020,223,7,1,624251860,0,1,95,8031127807318,255,8,1,0,0,2,223,4994014880,127,9178431779792]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,47,63,87,95,127,223,255],19,255,-11352717189320,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1235152019153,-6880078323684,5061155761293,[],[0,1,2,3,5,7,9,11,13,15,23,31,47,63,87,95,127,223,255]⟩] [⟨1,1603013295513,-6880078323684,7027660570147,[(0, -367861276360)],[1,3,5,7,9,11,13,15,23,31,47,63,87,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,4369763019,0,3830373505159,[(0, 1230782256134)],[2,3,7,11,15,23,31,47,63,87,95,127,223,255]⟩] [⟨3,372231039379,0,4566096057879,[(2, -735722552720),(1, 2461564512268)],[3,7,11,15,23,31,47,63,87,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1233903515434,-6880078323684,7151113486044,[(1, 738219560158)],[5,7,13,15,23,31,47,63,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3121259300,0,3458766717642,[(5, 3692346768402),(3, 1107329340237)],[7,15,23,31,47,63,87,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2749068764267,-6880078323684,14358454201990,[(1, -2292110937508)],[9,11,13,15,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1518286508133,0,10666107433588,[(9, 3692346768402),(3, -3438166406262)],[11,15,31,47,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2379958984188,-6880078323684,14112797337808,[(9, 1107329340237),(5, -3438166406262)],[13,15,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1149176728054,0,9189668313272,[(13, 4923129024536),(11, 1476439120316),(7, -4584221875016)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2497007440,0,3456269710202,[(7, 2497007440)],[23,31,63,87,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,1148552476194,0,9186547053972,[(23, -5730277343770),(15, 3121259300)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1148552476194,0,9186547053972,[(15, 3121259300)],[47,63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,1147928224334,0,9182801542812,[(47, 3745511160),(31, 3745511160)],[63,127,255]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1872755580,0,1159789009674,[(23, 6563082097457)],[87,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,1147928224334,0,8036121822198,[(87, -6876332812524),(31, 6563706349317)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1147303972474,0,9178431779792,[(95, 4369763020),(63, 4369763020)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨17,624251860,0,4994014880,[(95, 8031127807318)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 4994014880),(127, 9178431779792)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,47,63,87,95,127,223]⟩
def initial : Sparse.Cells := [(18, 47, 23502681876210),(17, 14, 26853529923185),(16, 33, -306309012988431),(15, 14, -85582259379267),(14, 3, -5495287581273),(13, 19, -220870955788824),(12, 8, -89283377297955),(11, 11, -131658743202909),(10, 3, -25184533873644),(9, 8, -89308347372355),(8, 2, -41086042022103),(7, 3, -37313346886628),(6, 1, -20892767726872),(5, 3, -25192024895964),(4, 1, -17862437229206),(3, 2, -20116671439318),(2, 1, -10121934933186),(1, 1, -18600656789364),(0, 1, -18232795513004)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,148,[]⟩]
def batchB001 : List Choice := [⟨3,48,[]⟩]
def batchB002 : List Choice := [⟨5,73,[]⟩,⟨7,21,[]⟩]
def batchB004 : List Choice := [⟨9,7,[]⟩,⟨11,5,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨87,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R06348

namespace NOTTKernel.R06348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06348

namespace NOTTKernel.R06348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06348

namespace NOTTKernel.R06348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06348

namespace NOTTKernel.R06348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 14, 204568730773682455494665264833545222905989931627471087924862829774534668896826678721661766845540003833920401875019199769469787291512142513758383062567877850028950822443518288837220940252478609412480477697633077142025746633973879160224994752058017708037834790246322499540239727809280207814802177315356846529352752368666037504482672368395524168159091067868327651742033930721907135272817440721862765231457194575448048903489855265045482886897610462935690965457065679775831439523810873362)] 10 55162305770274139131831381923842)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 11, 5539821215114500207625488589597597782569974272941699749727094970196569017694309346227732388447416444923373349930397394901362127277108880032631353747714851693456778789864002440627947917539205729083093318807138186627029485092719981292436587833683523253865008027541644332896936141256428861114639881472372618386634196735002797185768484062827966470433006081865536786259723325788340719634)] 5 1530786570336263),(Sparse.frame 126 [(9007199254740992, 13, 18238850775967480508401305233413879089298174392660337397838307948745878191592869020956403722910770680899940577990943551675180930840868234421335575831268881122149893185600579552653332826312308716993982634181513763291751732955246543376142446286380207752159852175445402879599497440040622621006185879138985312959398930516797729416511154307016085433256426353986022164984667090275398850011605769815316428084863383851166536560596260130872899131881790361040334866)] 7 6421737578962247251979),(Sparse.frame 127 [(4503599627370496, 14, 204568730773682455494665264833545222905989931627471087924862829774534668896826678721661766845540003833920401875019199769469787291512142513758383062567877850028950822443518288837220940252478609412480477697633077142025746633973879160224994752058017708037834790246322499540239727809280207814802177315356846529352752368666037504482672368395524168159091067868327651742033930721907135272817440721862765231457194575448048903489855265045482886897610462935690965457065679775831439523810873362)] 8 13151718561714682372052999)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 148 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 52 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06348

namespace NOTTKernel.R06348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06348

namespace NOTTKernel.R06348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06348

namespace NOTTKernel.R06348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06348

namespace NOTTKernel.R06348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06348

namespace NOTTKernel.R06348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R06348

namespace NOTTKernel.R06348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,15,23,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06348
