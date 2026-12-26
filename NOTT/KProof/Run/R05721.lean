import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,23,255],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009469552222,[],[[114700216059000000,4,5,6],[142571896321000000,4,6,7],[2187016230930000000000,5,7,8],[3053246414341000,12,4,7],[2187016230930000000,27,9418],[10521724690000000,1,0],[10521724690000000,1,1],[10521724690000000,1,2],[10521724690000000,1,3],[10521724690000000,1,4],[10521724690000000,1,5],[10521724690000000,1,6],[10521724690000000,1,7],[10521724690000000,1,8]]⟩
def wire : List Int := (([9,6,-12771027341725,28,0,0,0,2196485783148,-13122097385580,0,1,1,0,2195433610679,-13122097385580,1,0,1052172469,2,1,1,2195433610679,0,1,0,1052172469,3,2,1,2194381438210,0,2,2,2104344938,1,2104344938,5,2,1,2194381438210,-13122097385580,1,1,2104344938,7,3,1,2276831023032] ++ ([0,2,5,-247348754466,3,-247348754466,9,2,1,2194381438210,-13122097385580,1,1,2104344938,11,3,1,2380623363554,0,2,9,-558725776032,3,-558725776032,13,3,1,2193329265741,-13122097385580,2,9,3156517407,5,3156517407,15,4,1,2463072948376,0,3,13,-1078974730540,11,-329798339288,7,-744967701376,23,4] ++ [1,1513341007674,0,1,7,3053960061432,31,5,1,1699582933018,0,2,23,-931209626720,15,3817450076790,39,4,1,1045274932683,0,1,7,4926224361396,47,5,1,1231516858027,0,2,39,-931209626720,15,6157780451745,55,5,1,281784917325,0,2,39,3817450076790,23,6157780451745,63,6,1,468026842669])) ++ ([0,3,55,-1117451552064,47,4580940092148,31,7389336542094,75,4,1,1913560290653,0,1,11,1868252291604,79,5,1,1996009875475,0,2,75,-412247924110,15,2335315364505,95,6,1,1232519860117,0,2,79,4580940092148,31,2802378437406,111,6,1,764453785126,0,2,79,7389336542094,47,2802378437406,127,7] ++ ([1,963769768,0,3,111,5344430107506,95,8620892632443,63,3269441510307,151,5,1,1513429410375,0,1,23,-442013505,159,6,1,1699671335719,0,2,151,-1117451552064,31,-530416206,183,6,1,281873320026,0,2,151,7389336542094,55,-530416206,191,7,1,468115245370,0,3,183,-1303693477408,159,8620892632443] ++ [63,-618818907,223,7,1,1232608262818,0,2,159,3269441510307,95,-618818907,255,8,1,1052172469,0,3,223,9852448722792,191,3736504583208,127,-707221608,511,9,1,0,0,1,255,9469552221])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,511],28,511,-12771027341725,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2196485783148,-13122097385580,10660234489983,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,511]⟩] (HAppend.hAppend [⟨1,2195433610679,-13122097385580,10659182317514,[(0, 1052172469)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,511]⟩] [⟨2,2195433610679,0,10659182317514,[(0, 1052172469)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,511]⟩])) (HAppend.hAppend [⟨3,2194381438210,0,10657077972576,[(2, 2104344938),(1, 2104344938)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2194381438210,-13122097385580,10657077972576,[(1, 2104344938)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2276831023032,0,10904426727042,[(5, -247348754466),(3, -247348754466)],[7,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2194381438210,-13122097385580,12941106171680,[(1, 2104344938)],[9,11,13,15,31,47,63,75,79,95,111,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2380623363554,0,13687126045525,[(9, -558725776032),(3, -558725776032)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2193329265741,-13122097385580,12937949654273,[(9, 3156517407),(5, 3156517407)],[13,15,31,47,63,79,95,111,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2463072948376,0,14016924384813,[(13, -1078974730540),(11, -329798339288),(7, -744967701376)],[15,31,47,63,79,95,111,127,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1513341007674,0,8318532740601,[(7, 3053960061432)],[23,31,55,63,95,127,151,159,183,191,223,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1699582933018,0,10667540383014,[(23, -931209626720),(15, 3817450076790)],[31,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1045274932683,0,5978202365646,[(7, 4926224361396)],[39,47,55,63,111,127,183,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1231516858027,0,7859143933068,[(39, -931209626720),(15, 6157780451745)],[47,63,111,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,281784917325,0,2160752288856,[(39, 3817450076790),(23, 6157780451745)],[55,63,127,183,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,468026842669,0,3278203840920,[(55, -1117451552064),(47, 4580940092148),(31, 7389336542094)],[63,127,191,255,511]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨16,1913560290653,0,12330281056103,[(11, 1868252291604)],[75,79,95,111,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,1996009875475,0,12742528980213,[(75, -412247924110),(15, 2335315364505)],[79,95,111,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,1232519860117,0,8629654963056,[(79, 4580940092148),(31, 2802378437406)],[95,127,223,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,764453785126,0,5353192438119,[(79, 7389336542094),(47, 2802378437406)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,963769768,0,8762330613,[(111, 5344430107506),(95, 8620892632443),(63, 3269441510307)],[127,255,511]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,1513429410375,0,9831617200115,[(23, -442013505)],[151,159,183,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1699671335719,0,12366866767872,[(151, -1117451552064),(31, -530416206)],[159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨23,281873320026,0,2442280658021,[(151, 7389336542094),(55, -530416206)],[183,191,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,468115245370,0,3745974135429,[(183, -1303693477408),(159, 8620892632443),(63, -618818907)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,1232608262818,0,9861918275013,[(159, 3269441510307),(95, -618818907)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1052172469,0,9469552221,[(223, 9852448722792),(191, 3736504583208),(127, -707221608)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨27,0,0,0,[(255, 9469552221)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255]⟩
def initial : Sparse.Cells := [(27, 159, 161527829893647),(26, 159, 160022171090508),(25, 36, -257284464494799),(24, 51, -167388812992416),(23, 9, -31945350082140),(22, 14, -145318225379221),(21, 3, -29885104592571),(20, 72, 39496480769379),(19, 22, -102493009394984),(18, 22, -157724806243922),(17, 11, -126866378516824),(16, 3, -34375032926238),(15, 28, -99067166159189),(14, 6, -24225072618615),(13, 11, -87735495652660),(12, 3, -24266985652164),(11, 11, -112074931552192),(10, 3, -29883778552056),(9, 8, -109937124734296),(8, 2, -51773623384982),(7, 3, -39979789801050),(6, 1, -25889968209898),(5, 3, -39045658736352),(4, 1, -25889968209898),(3, 2, -25535741648636),(2, 1, -12769975169256),(1, 1, -25892072554836),(0, 1, -25893124727305)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,32,[24]⟩,⟨7,4,[]⟩,⟨9,7,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨39,8,[]⟩,⟨47,0,[]⟩,⟨55,5,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨151,2,[]⟩,⟨159,0,[]⟩]
def batchB021 : List Choice := [⟨183,1,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB021)⟩
end NOTTKernel.R05721

namespace NOTTKernel.R05721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05721

namespace NOTTKernel.R05721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05721

namespace NOTTKernel.R05721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05721

namespace NOTTKernel.R05721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05721

namespace NOTTKernel.R05721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB021 : batchB021.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05721

namespace NOTTKernel.R05721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB021)
end NOTTKernel.R05721

namespace NOTTKernel.R05721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,23,255],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05721
