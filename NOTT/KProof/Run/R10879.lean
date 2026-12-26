import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,3,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004047067830,[],[[76969096417400000,0,2,3],[294274078670500000,0,3,4],[585861636654000000,0,4,5],[75221105680000,7,4,5],[42142977201300000,6,5],[6745113050000000,1,0],[6745113050000000,1,1],[6745113050000000,1,2],[6745113050000000,1,3],[6745113050000000,1,4],[6745113050000000,1,5]]⟩
def wire : List Int := (([6,3,-6544937320750,22,0,0,0,466539429221,0,0,1,1,1,465864917916,0,1,0,674511305,3,2,1,465190406611,0,1,1,1349022610,5,2,1,465190406611,0,1,1,1349022610,7,3,1,464515895306,0,2,5,2023533915,3,2023533915,11,3,1,464515895306] ++ [0,1,3,771714498089,15,4,1,463841384001,0,2,11,2698045220,7,2698045220,19,3,1,455124164157,0,1,3,2972939514067,23,4,1,454449652852,0,2,19,2698045220,7,2983005756521,27,4,1,454449652852,0,2,19,772389009394,11,40264969816,31,5,1,453775141547,0,3]) ++ ([27,3372556525,23,3372556525,15,50331212270,32,1,1,12764287674,0,1,0,6312391508087,33,2,1,12089776369,0,2,32,1349022610,1,6766166649634,35,3,1,11415265064,0,2,33,2023533915,3,7219941791181,37,3,1,11415265064,0,2,33,2023533915,5,7219941791181,39,4,1,10740753759] ++ ([0,3,37,2698045220,35,2698045220,7,7673716932728,43,4,1,10740753759,0,2,35,772389009394,11,7673716932728,47,5,1,10066242454,0,3,43,3372556525,39,3372556525,15,8127492074275,51,4,1,1349022610,0,2,35,2983005756521,19,1815100566188,55,5,1,674511305,0,3,51,3372556525] ++ [39,2993071998975,23,2268875707735,59,5,1,674511305,0,3,51,773063520699,43,50331212270,27,2268875707735,63,6,1,0,0,4,59,4047067830,55,4047067830,47,60397454724,31,2722650849282])))
def view : Image := ⟨[0,1,3,5,7,11,15,19,23,27,31,32,33,35,37,39,43,47,51,55,59,63],22,63,-6544937320750,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,466539429221,0,2779727174602,[],[0,1,3,5,7,11,15,19,23,27,31,32,33,35,37,39,43,47,51,55,59,63]⟩] [⟨1,465864917916,0,2779052663297,[(0, 674511305)],[1,3,5,7,11,15,19,23,27,31,33,35,37,39,43,47,51,55,59,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨2,465190406611,0,2777703640687,[(1, 1349022610)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨3,465190406611,0,2777703640687,[(1, 1349022610)],[5,7,15,23,31,37,39,47,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,464515895306,0,2775680106772,[(5, 2023533915),(3, 2023533915)],[7,15,23,31,39,47,55,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨5,464515895306,0,2313187745381,[(3, 771714498089)],[11,15,27,31,43,47,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,463841384001,0,2772982061552,[(11, 2698045220),(7, 2698045220)],[15,31,47,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨7,455124164157,0,1822520190543,[(3, 2972939514067)],[19,23,27,31,51,55,59,63]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨8,454449652852,0,2272922775565,[(19, 2698045220),(7, 2983005756521)],[23,31,55,63]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨9,454449652852,0,2272922775565,[(19, 772389009394),(11, 40264969816)],[27,31,59,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,453775141547,0,2722650849282,[(27, 3372556525),(23, 3372556525),(15, 50331212270)],[31,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,12764287674,0,69840612994,[(0, 6312391508087)],[32,33,35,37,39,43,47,51,55,59,63]⟩] [⟨12,12089776369,0,68491590384,[(32, 1349022610),(1, 6766166649634)],[33,35,37,39,43,47,51,55,59,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,11415265064,0,66468056469,[(33, 2023533915),(3, 7219941791181)],[35,39,43,47,51,55,59,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,11415265064,0,66468056469,[(33, 2023533915),(5, 7219941791181)],[37,39,47,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,10740753759,0,63770011249,[(37, 2698045220),(35, 2698045220),(7, 7673716932728)],[39,47,55,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,10740753759,0,54378280100,[(35, 772389009394),(11, 7673716932728)],[43,47,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,10066242454,0,60397454724,[(43, 3372556525),(39, 3372556525),(15, 8127492074275)],[47,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,1349022610,0,7419624355,[(35, 2983005756521),(19, 1815100566188)],[51,55,59,63]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,674511305,0,4047067830,[(51, 3372556525),(39, 2993071998975),(23, 2268875707735)],[55,63]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨20,674511305,0,4047067830,[(51, 773063520699),(43, 50331212270),(27, 2268875707735)],[59,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,0,0,0,[(59, 4047067830),(55, 4047067830),(47, 60397454724),(31, 2722650849282)],[63]⟩]))))))).toArray,[1,3,5,7,11,15,19,23,27,31,32,33,35,37,39,43,47,51,55,59]⟩
def initial : Sparse.Cells := [(21, 48, 42627868107387),(20, 10, 12060203244813),(19, 15, 31572979681614),(18, 4, 7865925685295),(17, 15, 14094933912235),(16, 4, 4891466794476),(15, 8, 3625405875560),(14, 3, 671782122312),(13, 3, 671782122312),(12, 2, -9292949864),(11, 1, -232545812663),(10, 8, -37888594042141),(9, 2, -8528519582304),(8, 3, -10683045220346),(7, 1, -3569974272768),(6, 3, -18844885658926),(5, 1, -5771199288746),(4, 2, -13081780505840),(3, 1, -6542913786835),(2, 1, -6542913786835),(1, 1, -6544262809445),(0, 1, -6544937320750)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,33,36,37,40,45,51,52,55,57,58,60,83,89,90,93,95,96]
def hB000P00000_2 : List Nat := [98,114,115,117,127,128,130,131,134,135,138,140,141,146,147,148,151,153,154,155,157,161,162,163,165,166,169,172,174,176,178,179,180,183,185,186,188,189,190]
def batchB000 : List Choice := [⟨1,191,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def hB001P00000_1 : List Nat := [1,20,26,27,30,32,33,35,43,44,46,53,54,55,58,60,61,63,65,66,67,69,70,76,79,81,83,85,86,87,90,92,93,95,96]
def hB001P00000_2 : List Nat := [97]
def batchB001 : List Choice := [⟨3,98,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨5,51,[1,13,15,16,19,20,22,32,33,35,39,40,41,43,45,46,48,49,50]⟩,⟨7,30,[1,11,12,14,18,19,20,22,24,25,27,28,29]⟩]
def batchB004 : List Choice := [⟨11,53,[1,2,5,6,7,10,12,13,16,17,18,21,23,24,26,27,28,30,32,33,34,36,37,38,39,42,43,45,46,47,49,50,51,52]⟩,⟨15,11,[1,3,4,5,7,8,9,10]⟩,⟨19,19,[1,2,7,9,11,12,15,17,18]⟩,⟨23,7,[1,3,5,6]⟩]
def batchB008 : List Choice := [⟨27,12,[1,2,3,6,7,9,10,11]⟩,⟨31,4,[1,2,3]⟩,⟨32,12,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB008)))⟩
end NOTTKernel.R10879

namespace NOTTKernel.R10879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10879

namespace NOTTKernel.R10879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10879

namespace NOTTKernel.R10879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10879

namespace NOTTKernel.R10879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 20, 2088861820422179843165126221708332930230916031540837050992138385363387170763960445359414494706030678884367376244565664721600697190946275491629817706345515612175300049106872871672068290949574819618277448201842944968000317634733876240457976080355356053657370693945605890870444467021607364065921757625965952934322973870524243853154225022549877760840838200979703733813122210030693788991622010394106705326320113701063801440160530862804978351187352924892546469010077196624254074109694433236029227448145329065224479538712511932913290693293162206687888685455248103918775191864102157131576089555989902174219185140415048494365184024454107834423446604825177973469177679638003733)] 10 19656943875866956607244753442817)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(2251799813685248, 2, 29967786711309691207629354195032746257248114637020695391606250110997)] 1 31),(Sparse.frame 127 [(1125899906842624, 20, 2088861820422179843165126221708332930230916031540837050992138385363387170763960445359414494706030678884367376244565664721600697190946275491629817706345515612175300049106872871672068290949574819618277448201842944968000317634733876240457976080355356053657370693945605890870444467021607364065921757625965952934322973870524243853154225022549877760840838200979703733813122210030693788991622010394106705326320113701063801440160530862804978351187352924892546469010077196624254074109694433236029227448145329065224479538712511932913290693293162206687888685455248103918775191864102157131576089555989902174219185140415048494365184024454107834423446604825177973469177679638003733)] 8 4686580628363360549746693)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 191 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 95 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10879

namespace NOTTKernel.R10879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10879

namespace NOTTKernel.R10879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 16, 21409847602376095882629981887676852947000991777375330870986367430189631665540175497597150005461805705828055557785910172669463448235868357041814018175692013113780482002832253300993109646535407538444375422107863380886065964555076178765396977214684066879866169958038727634085501569430128704897109139654708346153569128821961987861949294565449553060253160355669865620691947604129859650269904640075420983617255771094943147976136969459001529626288225515188556024415108579098442734387057185646014524320179806406814564497015947730965)] 8 4686580628363360549746691)]
theorem rootB001 : Sparse.beginGate view 3 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 2, 150410598692045285822111126221521225621900630701310088563049685013)] 1 31)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 98 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 2 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10879

namespace NOTTKernel.R10879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R10879

namespace NOTTKernel.R10879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10879

namespace NOTTKernel.R10879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10879

namespace NOTTKernel.R10879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10879

namespace NOTTKernel.R10879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB008)))
end NOTTKernel.R10879

namespace NOTTKernel.R10879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,3,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10879
