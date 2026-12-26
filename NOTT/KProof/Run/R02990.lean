import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003525102804,[],[[337562013367500000,0,2,3],[305105106191500000,0,3,4],[331800432315700000,0,4,5],[1515112581300000,4,4,5],[2406769415540000000,1,6],[5035861150000000,1,0],[5035861150000000,1,1],[5035861150000000,1,2],[5035861150000000,1,3],[5035861150000000,1,4],[5035861150000000,1,5]]⟩
def wire : List Int := (([7,2,-5272649760286,22,0,0,0,243698458242,0,0,1,1,0,243194872127,0,1,0,503586115,2,1,1,243194872127,0,1,0,503586115,3,2,1,243794287972,0,2,2,-1198831690,1,-1198831690,5,2,1,242691286012,0,1,1,1007172230,7,3,1,244393703817] ++ [0,2,5,-5107253415,3,-1798247535,9,2,1,242691286012,0,1,1,3376627305905,11,3,1,243290701857,0,2,9,-1798247535,3,3377130892020,13,3,1,242187699897,0,2,9,1510758345,5,1510758345,15,4,1,243890117702,0,3,13,-6809671220,11,-2397663380,7,2014344460,19,3]) ++ ([1,227036574085,0,1,3,3101324203576,23,4,1,227635989930,0,2,19,-2397663380,7,3118081917463,27,4,1,226532987970,0,2,19,3377634478135,11,67030855548,31,5,1,227132403815,0,3,27,-2997079225,23,2517930575,15,83788569435,39,4,1,257938241556,0,1,7,3263826172201,47,5] ++ ([1,257434655441,0,2,39,2517930575,15,3250281634462,55,5,1,241180527669,0,2,39,3134839631350,23,-67722688695,63,6,1,240676941554,0,3,55,3021516690,47,100546283322,31,-81267226434,103,5,1,17261300002,0,1,39,1203384707770,111,6,1,16757713887,0,2,103,3021516690,47,1444061649324] ++ [119,6,1,503586115,0,2,103,3151597345237,55,1444061649324,127,7,1,0,0,3,119,3525102805,111,117303997209,63,1684738590878])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,103,111,119,127],22,127,-5272649760286,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,243698458242,0,1683471779349,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,103,111,119,127]⟩] [⟨1,243194872127,0,1682968193234,[(0, 503586115)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,243194872127,0,1686277199114,[(0, 503586115)],[2,3,7,11,15,19,23,27,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend [⟨3,243794287972,0,1687476030804,[(2, -1198831690),(1, -1198831690)],[3,7,11,15,19,23,27,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,242691286012,0,1681961021004,[(1, 1007172230)],[5,7,13,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,244393703817,0,1689274278339,[(5, -5107253415),(3, -1798247535)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,242691286012,0,1665706893232,[(1, 3376627305905)],[9,11,13,15,27,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,243290701857,0,1667505140767,[(9, -1798247535),(3, 3377130892020)],[11,15,27,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,242187699897,0,1680450262659,[(9, 1510758345),(5, 1510758345)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,243890117702,0,1687259933879,[(13, -6809671220),(11, -2397663380),(7, 2014344460)],[15,31,47,63,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,227036574085,0,1377466400054,[(3, 3101324203576)],[19,23,27,31,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,227635989930,0,1379864063434,[(19, -2397663380),(7, 3118081917463)],[23,31,55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,226532987970,0,1600474285219,[(19, 3377634478135),(11, 67030855548)],[27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,227132403815,0,1603471364444,[(27, -2997079225),(23, 2517930575),(15, 83788569435)],[31,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,257938241556,0,1323710221669,[(7, 3263826172201)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,257434655441,0,1561365646533,[(39, 2517930575),(15, 3250281634462)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,241180527669,0,1447586752129,[(39, 3134839631350),(23, -67722688695)],[55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,240676941554,0,1684738590878,[(55, 3021516690),(47, 100546283322),(31, -81267226434)],[63,127]⟩]) (HAppend.hAppend (List.replicate 39 (default : Site)) (HAppend.hAppend [⟨18,17261300002,0,120325513899,[(39, 1203384707770)],[103,111,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,16757713887,0,117303997209,[(103, 3021516690),(47, 1444061649324)],[111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,503586115,0,3525102805,[(103, 3151597345237),(55, 1444061649324)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,0,0,0,[(119, 3525102805),(111, 117303997209),(63, 1684738590878)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,103,111,119]⟩
def initial : Sparse.Cells := [(21, 62, 20789230749576),(20, 11, 10792112372009),(19, 14, 4748911433927),(18, 3, -2424900122235),(17, 37, -58768153010627),(16, 8, -7790272736059),(15, 11, -8719931136472),(14, 3, -6035054245545),(13, 18, -41925320312346),(12, 5, -3077425425139),(11, 5, -10821123941089),(10, 2, -4344041604570),(9, 8, -28694683758348),(8, 2, -7163636353517),(7, 3, -5689745343483),(6, 1, -1895518868266),(5, 3, -15826532762148),(4, 1, -5271139001941),(3, 2, -10546690011722),(2, 1, -5272146174171),(1, 1, -5272146174171),(0, 1, -5272649760286)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,36,37,38,39,40,44,64,65,66,67,68,72,84,85,86,87,88,89]
def hB000P00000_2 : List Nat := [104,105,106,107,108,109,110,111,112,113,114]
def batchB000 : List Choice := [⟨2,117,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨3,74,[1,21,22,23,24,25,29,41,42,43,44,45,46,61,62,63,64,65,66,67,68,69,70,71]⟩]
def batchB002 : List Choice := [⟨5,93,[1,39,40,41,42,43,44,46,58,59,60,61,62,63,81,82,83,84,85,86,87,88,89,90,91,92]⟩]
def batchB003 : List Choice := [⟨7,43,[1,13,14,15,16,17,18,30,31,32,33,34,35,36,37,38,39,40,41]⟩,⟨9,11,[]⟩,⟨11,6,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨19,2,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩]
def batchB012 : List Choice := [⟨39,32,[4,5,6,7,8,9,10,11,12,13,14,15,16,18,19,21,22,24,25,27,29]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def hB016P00000_1 : List Nat := (steps [(8,86,0,66167128991493997330365627659041108999746211399589826637629192486527275668041)])
def hB016P00000_2 : List Nat := [97,98,100,101,102,103,104,105,106,107,109,110,111,112,113,114,115,117,118,119,120,121,122,124,125,126,127,128,130,131,132]
def batchB016 : List Choice := [⟨103,134,(HAppend.hAppend hB016P00000_1 hB016P00000_2)⟩]
def batchB017 : List Choice := [⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB012) (HAppend.hAppend batchB016 batchB017)))⟩
end NOTTKernel.R02990

namespace NOTTKernel.R02990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02990

namespace NOTTKernel.R02990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02990

namespace NOTTKernel.R02990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02990

namespace NOTTKernel.R02990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 17, 11497928499321767404795703278429275352446165952670931879662396170184438813822885859728406325610614712989141960794577441743974812490420892984275173678283167703861289705414186964673473044443255706733270738443632651680437986305445083516995218178766174610447880918585468950317739034301909271597910120585726308597942787123949719105022990146123919820924692358431518558856361484738564355659003702287246995304684311429543327560525421010095667025849073554288762378817741195229004183328747141774224365686564562868954936434307181497190720131915141653059908476903800853)] 11 133726372892093388796151872071145474)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 17, 11497928499321767404795703278429275352446165952670931879662396170184438813822885859728406325610614712989141960794577441743974812490420892984275173678283167703861289705414186964673473044443255706733270738443632651680437986305445083516995218178766174610447880918585468950317739034301909271597910120585726308597942787123949719105022990146123919820924692358431518558856361484738564355659003702287246995304684311429543327560525421010095667025849073554288762378817741195229004183328747141774224365686564562868954936434307181497190720131915141653059908476903800853)] 4 884926904347)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 117 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 21 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02990

namespace NOTTKernel.R02990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02990

namespace NOTTKernel.R02990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02990

namespace NOTTKernel.R02990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02990

namespace NOTTKernel.R02990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02990

namespace NOTTKernel.R02990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02990

namespace NOTTKernel.R02990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB016P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 4, 91314003997081655220485655266974830412157987913698744916206463178788102095468402877981050204217606117312586735689464241573909)] 1 103)]
theorem rootB016 : Sparse.beginGate view 103 = some sB016P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB016P00000_1 : Sparse.Jobs := [(Sparse.frame 111 [(1125899906842624, 2, 81313047160515409183691432766181497947060241490995388026181083157)] 1 111),(Sparse.frame 119 [(1125899906842624, 4, 158069603741148246162850780319873136669206813983198628614742589774260420851080360283683087715695882176635531371631092512927080697877)] 1 111),(Sparse.frame 120 [(1125899906842624, 4, 162248321537315688818613424205780042158984600041940134544377512521467252983573643520343463840612313007397013112567061194557242597397)] 1 111),(Sparse.frame 121 [(1125899906842624, 4, 166427039333483131474376068091686944476553744835626213909520886054160472460572333768367949108226740895514644988323784302105441423381)] 1 111),(Sparse.frame 122 [(562949953421312, 4, 1332857477575395110391708689007225849988374294099055277597427958800872543679000752171553046651615456329819747437401024302259970069)] 1 111),(Sparse.frame 123 [(562949953421312, 4, 1365503710357953256139854344365872295220326930960341061669538272707757920289683403045504651375948516822929869920440075863440052245)] 1 111),(Sparse.frame 124 [(562949953421312, 4, 1398149943140511401887999999724518641320759528288644765601287673661152721113138693804918757778007869747516807305665943346682388501)] 1 111)]
theorem passB016P00000_1 : Sparse.Segment view sB016P00000_0 0 hB016P00000_1 sB016P00000_1 96 :=
  FilterStep.segment view sB016P00000_0 0 hB016P00000_1 sB016P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB016P00000_2 : Sparse.Segment view sB016P00000_1 96 hB016P00000_2 [] 134 :=
  FilterStep.segment view sB016P00000_1 96 hB016P00000_2 [] 38 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02990

namespace NOTTKernel.R02990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 103 rootB016 (Sparse.join passB016P00000_1 passB016P00000_2)
end NOTTKernel.R02990

namespace NOTTKernel.R02990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02990

namespace NOTTKernel.R02990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB012) (Sparse.both passB016 passB017)))
end NOTTKernel.R02990

namespace NOTTKernel.R02990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02990
