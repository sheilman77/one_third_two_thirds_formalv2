import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10068053225254,[],[[3982919254658000,12,2,5],[1017080745342000,12,3,5],[250000000000000000000,25,6,20,157],[97218893220000000,1,0],[97218893220000000,1,1],[97218893220000000,1,2],[97218893220000000,1,3],[97218893220000000,1,4],[97218893220000000,1,5],[97218893220000000,1,6]]⟩
def wire : List Int := (([7,4,-29244179117306,27,0,0,0,5068053225254,0,0,1,1,1,5058331335932,0,1,0,9721889322,2,1,1,5058331335932,0,1,0,9721889322,3,2,1,5048609446610,0,2,2,19443778644,1,19443778644,5,2,1,1065690191952,0,1,1,7985282287960,7,3,1,1055968302630] ++ ([0,2,5,29165667966,3,11977923431940,9,2,1,4031528701268,0,1,1,2053605269328,11,3,1,4021806811946,0,2,9,29165667966,3,3080407903992,13,3,1,38887557288,0,2,9,11977923431940,5,3080407903992,15,4,1,29165667966,0,3,13,38887557288,11,15970564575920,7,4107210538656,18,2] ++ [1,5048609446610,0,1,2,19443778644,19,3,1,5038887557288,0,2,18,29165667966,3,29165667966,23,4,1,1046246413308,0,2,19,15970564575920,7,38887557288,27,4,1,4012084922624,0,2,19,4107210538656,11,38887557288,31,5,1,19443778644,0,3,27,19963205719900,23,5134013173320,15,48609446610])) ++ ([34,2,1,10048609446610,0,1,2,-9980556221356,35,3,1,10038887557288,0,2,34,29165667966,3,-14970834332034,39,4,1,6046246413308,0,2,35,15970564575920,7,-19961112442712,43,4,1,9012084922624,0,2,35,4107210538656,11,-19961112442712,47,5,1,5019443778644,0,3,43,19963205719900,39,5134013173320] ++ ([15,-24951390553390,50,3,1,10038887557288,0,2,34,29165667966,18,-14970834332034,51,4,1,10029165667966,0,3,50,38887557288,35,38887557288,19,-19961112442712,55,5,1,6036524523986,0,3,51,19963205719900,39,48609446610,23,-24951390553390,59,5,1,9002363033302,0,3,51,5134013173320,43,48609446610,27,-24951390553390] ++ [63,6,1,5009721889322,0,4,59,23955846863880,55,6160815807984,47,58331335932,31,-29941668664068,119,6,1,1026802634664,0,1,55,30058331335932,127,7,1,0,0,2,119,7187618442648,63,35068053225254])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,119,127],27,127,-29244179117306,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5068053225254,0,16289293646358,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,119,127]⟩] [⟨1,5058331335932,0,16279571757036,[(0, 9721889322)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,119,127]⟩]) (HAppend.hAppend [⟨2,5058331335932,0,21279571757036,[(0, 9721889322)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,119,127]⟩] (HAppend.hAppend [⟨3,5048609446610,0,21260127978392,[(2, 19443778644),(1, 19443778644)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1065690191952,0,8294289469076,[(1, 7985282287960)],[5,7,13,15,23,31,39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1055968302630,0,9282204546452,[(5, 29165667966),(3, 11977923431940)],[7,15,23,31,39,47,55,63,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,4031528701268,0,17191804997024,[(1, 2053605269328)],[9,11,13,15,27,31,43,47,59,63,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4021806811946,0,21145558583716,[(9, 29165667966),(3, 3080407903992)],[11,15,27,31,43,47,59,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,38887557288,0,5213881565084,[(9, 11977923431940),(5, 3080407903992)],[13,15,31,47,63,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,29165667966,0,5174994007796,[(13, 38887557288),(11, 15970564575920),(7, 4107210538656)],[15,31,47,63,127]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,5048609446610,0,26260127978392,[(2, 19443778644)],[18,19,23,27,31,50,51,55,59,63,119,127]⟩] (HAppend.hAppend [⟨11,5038887557288,0,26230962310426,[(18, 29165667966),(3, 29165667966)],[19,23,27,31,51,55,59,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,1046246413308,0,10260397734506,[(19, 15970564575920),(7, 38887557288)],[23,31,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,4012084922624,0,25089590281086,[(19, 4107210538656),(11, 38887557288)],[27,31,59,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,19443778644,0,5126384561186,[(27, 19963205719900),(23, 5134013173320),(15, 48609446610)],[31,63,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨15,10048609446610,0,53294289469076,[(2, -9980556221356)],[34,35,39,43,47,50,51,55,59,63,119,127]⟩] (HAppend.hAppend [⟨16,10038887557288,0,53265123801110,[(34, 29165667966),(3, -14970834332034)],[35,39,43,47,51,55,59,63,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,6046246413308,0,37294559225190,[(35, 15970564575920),(7, -19961112442712)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,9012084922624,0,55089590281086,[(35, 4107210538656),(11, -19961112442712)],[43,47,59,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,5019443778644,0,35126384561186,[(43, 19963205719900),(39, 5134013173320),(15, -24951390553390)],[47,63,127]⟩] (List.replicate 2 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,10038887557288,0,57248043055768,[(34, 29165667966),(18, -14970834332034)],[50,51,55,59,63,119,127]⟩] (HAppend.hAppend [⟨21,10029165667966,0,57209155498480,[(50, 38887557288),(35, 38887557288),(19, -19961112442712)],[51,55,59,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨22,6036524523986,0,37245949778580,[(51, 19963205719900),(39, 48609446610),(23, -24951390553390)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,9002363033302,0,59023900089134,[(51, 5134013173320),(43, 48609446610),(27, -24951390553390)],[59,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨24,5009721889322,0,35068053225254,[(59, 23955846863880),(55, 6160815807984),(47, 58331335932),(31, -29941668664068)],[63,127]⟩] (List.replicate 55 (default : Site)))) (HAppend.hAppend [⟨25,1026802634664,0,7187618442648,[(55, 30058331335932)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,0,0,0,[(119, 7187618442648),(63, 35068053225254)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,119]⟩
def initial : Sparse.Cells := [(26, 100, 588828223091520),(25, 20, -37166848458240),(24, 80, -2323201555323520),(23, 20, -875600555922160),(22, 20, -638333475176880),(21, 8, -358175681792688),(20, 2, -83371695562748),(19, 20, -606967015549520),(18, 6, -254540146437676),(17, 6, -195223376251356),(16, 3, -127557543344122),(15, 1, -39215013449340),(14, 20, -206967015549520),(13, 6, -154540146437676),(12, 6, -95223376251356),(11, 3, -87557543344122),(10, 1, -29215013449340),(9, 8, -108175681792688),(8, 2, -33371695562748),(7, 3, -79420897381386),(6, 1, -27180851958656),(5, 3, -55694189306858),(4, 1, -21249174940024),(3, 2, -58430026898680),(2, 1, -29234457227984),(1, 1, -29234457227984),(0, 1, -29244179117306)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,112,[]⟩]
def batchB001 : List Choice := [⟨2,24,[]⟩,⟨3,22,[]⟩]
def batchB003 : List Choice := [⟨5,75,[]⟩]
def batchB004 : List Choice := [⟨7,20,[]⟩,⟨9,32,[]⟩,⟨11,6,[]⟩,⟨13,13,[]⟩,⟨15,4,[]⟩,⟨18,7,[]⟩,⟨19,6,[]⟩]
def batchB011 : List Choice := [⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB011)))⟩
end NOTTKernel.R00447

namespace NOTTKernel.R00447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00447

namespace NOTTKernel.R00447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00447

namespace NOTTKernel.R00447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00447

namespace NOTTKernel.R00447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 22, 2948596869814697792743485971051263597659809800827206614735898737443423731128733370846429110022660732313029056909067902937359135102956966294951444267801110898036970600488307023543607260054445269606636901280515527013099630718990919935046505507131679846116378595048876510857867470819050641556980096062262107334637076292332032138249063015938733453630185374360596682040930850446985718131613306077815815351848949177161686747322271275131751888418154276127434164250907938948303580372433251889253083149670431426409725226242947256882308180066621448420214659005246676151324947840855933408327774942397603511146013816937713024905780600496571336725730997973812599137374423620454809586447014250368320983497522222361468668096985575903299395073427113321808952793622404963039280298165015349728136785804134870866640922)] 12 82447198326324279713311236525094082561)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 6, 1013076805643605860612548547231124969574614768185068004772337714399262572040730784158302310942961960168719863334325539203178263913757457701993848910361990348691905229990195953690)] 3 130054157),(Sparse.frame 126 [(18014398509481984, 6, 2232487563168919979937223363512289232513399357654984675540856173225800204690833979190490430002537243815512058359399698434808779615225578087412510832680255701421625112662734673219205299624993094297071503362621466)] 2 63503),(Sparse.frame 127 [(36028797018963968, 22, 2948596869814697792743485971051263597659809800827206614735898737443423731128733370846429110022660732313029056909067902937359135102956966294951444267801110898036970600488307023543607260054445269606636901280515527013099630718990919935046505507131679846116378595048876510857867470819050641556980096062262107334637076292332032138249063015938733453630185374360596682040930850446985718131613306077815815351848949177161686747322271275131751888418154276127434164250907938948303580372433251889253083149670431426409725226242947256882308180066621448420214659005246676151324947840855933408327774942397603511146013816937713024905780600496571336725730997973812599137374423620454809586447014250368320983497522222361468668096985575903299395073427113321808952793622404963039280298165015349728136785804134870866640922)] 5 545589792118799)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 112 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 16 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00447

namespace NOTTKernel.R00447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00447

namespace NOTTKernel.R00447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00447

namespace NOTTKernel.R00447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00447

namespace NOTTKernel.R00447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00447

namespace NOTTKernel.R00447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00447

namespace NOTTKernel.R00447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB004 passB011)))
end NOTTKernel.R00447

namespace NOTTKernel.R00447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00447
