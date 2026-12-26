import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,5,77],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041149076911,[],[[252987616649100000,4,4,5],[36380883052070000,7,5,6],[27289670241990000000,1,7],[914264915622000000000,5,6,7],[193947223094000,13,3,5,6],[51436346140000000,1,0],[51436346140000000,1,1],[51436346140000000,1,2],[51436346140000000,1,3],[51436346140000000,1,4],[51436346140000000,1,5],[51436346140000000,1,6]]⟩
def wire : List Int := ((([8,2,-23275562186599,38,0,0,0,2764972466494,0,0,1,1,0,2759828831880,0,1,0,5143634614,2,1,1,2759828831880,0,1,0,5143634614,3,2,1,2938860182187,0,2,2,-358062700614,1,-358062700614,5,2,1,4757371946069,0,1,1,-3995086228378,7,3,1,4936403296376] ++ [0,2,5,-537094050921,3,-5992629342567,9,2,1,2560737974172,0,1,1,398181715416,11,3,1,2739769324479,0,2,9,-537094050921,3,597272573124,13,3,1,4558281088361,0,2,9,-5992629342567,5,597272573124,15,4,1,4737312438668,0,3,13,-716125401228,11,-7990172456756,7,796363430832,19,3]) ++ ([1,219665396162,0,1,3,8157584358075,23,4,1,2217208510351,0,2,19,-7990172456756,7,10876779144100,27,4,1,20574538454,0,2,19,796363430832,11,10876779144100,31,5,1,2018117652643,0,3,27,-9987715570945,23,995454288540,15,13595973930125,37,3,1,2749541562654,0,1,5,6023491150245,39,4] ++ [1,2928572912961,0,2,37,-716125401228,7,8031321533660,45,4,1,2550450704946,0,2,37,796363430832,13,8031321533660,47,5,1,2729482055253,0,3,45,-895156751535,39,995454288540,15,10039151917075,55,5,1,209378126936,0,2,39,13595973930125,23,10039151917075,63,6,1,10287269228,0,3,55,1194545146248])) ++ (([47,16315168716150,31,12046982300490,69,3,1,6561786785418,0,1,5,-5413244518047,71,4,1,6740818135725,0,2,69,-716125401228,7,-7217659357396,77,4,1,6362695927710,0,2,69,796363430832,13,-7217659357396,79,5,1,6541727278017,0,3,77,-895156751535,71,995454288540,15,-9022074196745,87,5,1,4021623349700] ++ [0,2,71,13595973930125,23,-9022074196745,95,6,1,3822532491992,0,3,87,1194545146248,79,16315168716150,31,-10826489036094,101,4,1,4553956402003,0,2,69,8031321533660,37,-7217659357396,103,5,1,4732987752310,0,3,101,-895156751535,71,10039151917075,39,-9022074196745,109,5,1,4354865544295,0,3,101,995454288540]) ++ ([77,10039151917075,45,-9022074196745,111,6,1,4533896894602,0,4,109,-1074188101842,103,1194545146248,79,12046982300490,47,-10826489036094,119,6,1,2013792966285,0,3,103,16315168716150,87,12046982300490,55,-10826489036094,127,7,1,1814702108577,0,4,119,1393636003956,111,19034363502175,95,14054812683905,63,-12630903875443,205,5,1,4547993819133] ++ ([0,1,77,9073510542885,207,6,1,4727025169440,0,2,205,-1074188101842,79,10888212651462,223,7,1,2007830383415,0,2,207,19034363502175,95,12702914760039,237,6,1,2540163435718,0,2,205,12046982300490,109,10888212651462,239,7,1,2719194786025,0,3,237,-1253219452149,207,14054812683905,111,12702914760039,255,8] ++ [1,0,0,3,239,21753558288200,223,16062643067320,127,14517616868616]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,205,207,223,237,239,255],38,255,-23275562186599,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2764972466494,0,12547008445625,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,205,207,223,237,239,255]⟩] [⟨1,2759828831880,0,12541864811011,[(0, 5143634614)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,205,207,223,237,239,255]⟩]) (HAppend.hAppend [⟨2,2759828831880,0,12541864811011,[(0, 5143634614)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] [⟨3,2938860182187,0,12899927511625,[(2, -358062700614),(1, -358062700614)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4757371946069,0,21984597818563,[(1, -3995086228378)],[5,7,13,15,23,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,205,207,223,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4936403296376,0,23997189200596,[(5, -537094050921),(3, -5992629342567)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2560737974172,0,14285664815897,[(1, 398181715416)],[9,11,13,15,27,31,45,47,63,77,79,95,109,111,127,205,207,223,237,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2739769324479,0,14822758866818,[(9, -537094050921),(3, 597272573124)],[11,15,27,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4558281088361,0,25338046491448,[(9, -5992629342567),(5, 597272573124)],[13,15,31,45,47,63,77,79,95,109,111,127,205,207,223,237,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,4737312438668,0,27529669223788,[(13, -716125401228),(11, -7990172456756),(7, 796363430832)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,219665396162,0,4742343153550,[(3, 8157584358075)],[19,23,27,31,55,63,87,95,119,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,2217208510351,0,13120410056496,[(19, -7990172456756),(7, 10876779144100)],[23,31,55,63,87,95,119,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,20574538454,0,3945979722718,[(19, 796363430832),(11, 10876779144100)],[27,31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2018117652643,0,13933695293663,[(27, -9987715570945),(23, 995454288540),(15, 13595973930125)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,2749541562654,0,15961106668318,[(5, 6023491150245)],[37,39,45,47,55,63,101,103,109,111,119,127,237,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2928572912961,0,16677232069546,[(37, -716125401228),(7, 8031321533660)],[39,47,55,63,103,111,119,127,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨16,2550450704946,0,17306724957788,[(37, 796363430832),(13, 8031321533660)],[45,47,63,109,111,127,237,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2729482055253,0,18201881709323,[(45, -895156751535),(39, 995454288540),(15, 10039151917075)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,209378126936,0,3081258139421,[(39, 13595973930125),(23, 10039151917075)],[55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,10287269228,0,1886712993173,[(55, 1194545146248),(47, 16315168716150),(31, 12046982300490)],[63,127,255]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,6561786785418,0,39362586370847,[(5, -5413244518047)],[69,71,77,79,87,95,101,103,109,111,119,127,205,207,223,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,6740818135725,0,41554209103187,[(69, -716125401228),(7, -7217659357396)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨22,6362695927710,0,41427703404588,[(69, 796363430832),(13, -7217659357396)],[77,79,95,109,111,127,205,207,223,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,6541727278017,0,44887598268671,[(77, -895156751535),(71, 995454288540),(15, -9022074196745)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,4021623349700,0,27958235173062,[(71, 13595973930125),(23, -9022074196745)],[87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,3822532491992,0,28572429552521,[(87, 1194545146248),(79, 16315168716150),(31, -10826489036094)],[95,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨26,4553956402003,0,31331264837187,[(69, 8031321533660),(37, -7217659357396)],[101,103,109,111,119,127,237,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨27,4732987752310,0,32226421588722,[(101, -895156751535),(71, 10039151917075),(39, -9022074196745)],[103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨28,4354865544295,0,31388551487513,[(101, 995454288540),(77, 10039151917075),(45, -9022074196745)],[109,111,127,237,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨29,4533896894602,0,33551980370791,[(109, -1074188101842),(103, 1194545146248),(79, 12046982300490),(47, -10826489036094)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,2013792966285,0,15911252872572,[(103, 16315168716150),(87, 12046982300490),(55, -10826489036094)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,1814702108577,0,14517616868616,[(119, 1393636003956),(111, 19034363502175),(95, 14054812683905),(63, -12630903875443)],[127,255]⟩]) (HAppend.hAppend (List.replicate 77 (default : Site)) (HAppend.hAppend [⟨32,4547993819133,0,32547321136541,[(77, 9073510542885)],[205,207,223,237,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨33,4727025169440,0,35097006569495,[(205, -1074188101842),(79, 10888212651462)],[207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨34,2007830383415,0,16062643067320,[(207, 19034363502175),(95, 12702914760039)],[223,255]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨35,2540163435718,0,20500338836051,[(205, 12046982300490),(109, 10888212651462)],[237,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨36,2719194786025,0,21753558288200,[(237, -1253219452149),(207, 14054812683905),(111, 12702914760039)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨37,0,0,0,[(239, 21753558288200),(223, 16062643067320),(127, 14517616868616)],[255]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,205,207,223,237,239]⟩
def initial : Sparse.Cells := [(37, 297, 1190400005703073),(36, 77, -1090860322501730),(35, 11, -161215490728204),(34, 60, -650500910334237),(33, 18, -464416712844937),(32, 3, -74630271340090),(31, 160, -2029840032670120),(30, 28, -419516373864900),(29, 48, -1314169241747112),(28, 8, -209831867501280),(27, 10, -277830770619438),(26, 2, -53107100752264),(25, 42, -1062225160450088),(24, 9, -234155769348543),(23, 15, -549887066971251),(22, 3, -101850802968745),(21, 4, -142092672793442),(20, 1, -32678749298410),(19, 42, -246404682778592),(18, 9, -81665960437983),(17, 15, -298278882268827),(16, 3, -59916105518341),(15, 4, -84908994451982),(14, 1, -21242013630118),(13, 18, -338783958539084),(12, 5, -66190477741524),(11, 5, -101336621291876),(10, 2, -30941793789048),(9, 8, -235063344534659),(8, 2, -55533098386375),(7, 3, -69471748246440),(6, 1, -22872236836569),(5, 3, -87044820021616),(4, 1, -27265504780363),(3, 2, -47256962505198),(2, 1, -23270418551985),(1, 1, -23270418551985),(0, 1, -23275562186599)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,74,[]⟩]
def batchB001 : List Choice := [⟨3,58,[]⟩,⟨5,14,[]⟩,⟨7,14,[]⟩]
def batchB004 : List Choice := [⟨9,19,[]⟩,⟨11,13,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩,⟨19,42,[]⟩]
def batchB009 : List Choice := [⟨23,14,[]⟩,⟨27,8,[]⟩,⟨31,4,[]⟩,⟨37,8,[]⟩,⟨39,6,[]⟩,⟨45,3,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨237,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 batchB009))⟩
end NOTTKernel.R02250

namespace NOTTKernel.R02250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02250

namespace NOTTKernel.R02250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02250

namespace NOTTKernel.R02250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02250

namespace NOTTKernel.R02250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02250

namespace NOTTKernel.R02250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02250

namespace NOTTKernel.R02250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02250

namespace NOTTKernel.R02250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02250

namespace NOTTKernel.R02250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 passB009))
end NOTTKernel.R02250

namespace NOTTKernel.R02250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,5,77],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02250
