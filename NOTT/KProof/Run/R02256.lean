import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,5,109],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030378930296,[],[[266152486329200000,4,4,5],[35326179869570000,7,5,6],[29385613923730000000,1,7],[597853960870000000000,5,6,7],[273239162795000,13,3,5,6],[37973662870000000,1,0],[37973662870000000,1,1],[37973662870000000,1,2],[37973662870000000,1,3],[37973662870000000,1,4],[37973662870000000,1,5],[37973662870000000,1,6]]⟩
def wire : List Int := ((([8,2,-25062590962491,35,0,0,0,2965142956379,0,0,1,1,0,2961345590092,0,1,0,3797366287,2,1,1,2961345590092,0,1,0,3797366287,3,2,1,3151307233853,0,2,2,-379923287522,1,-379923287522,5,2,1,4627193395382,0,1,1,-3331695610580,7,3,1,4817155039143] ++ [0,2,5,-569884931283,3,-4997543415870,9,2,1,2684309061010,0,1,1,554073058164,11,3,1,2874270704771,0,2,9,-569884931283,3,831109587246,13,3,1,4350156866300,0,2,9,-4997543415870,5,831109587246,15,4,1,4540118510061,0,3,13,-759846575044,11,-6663391221160,7,1108146116328,19,3]) ++ ([1,292225994227,0,1,3,8577243718878,23,4,1,1958073799517,0,2,19,-6663391221160,7,11436324958504,27,4,1,15189465145,0,2,19,1108146116328,11,11436324958504,31,5,1,1681037270435,0,3,27,-8329239026450,23,1385182645410,15,14295406198130,37,3,1,2953750857520,0,1,5,5020327613586,39,4] ++ [1,3143712501281,0,2,37,-759846575044,7,6693770151448,45,4,1,2676714328438,0,2,37,1108146116328,13,6693770151448,47,5,1,2866675972199,0,3,45,-949808218805,39,1385182645410,15,8367212689310,55,5,1,284631261655,0,2,39,14295406198130,23,8367212689310,63,6,1,7594732573,0,3,55,1662219174492])) ++ (([47,17154487437756,31,10040655227172,69,3,1,6960306094312,0,1,5,-6999338096790,71,4,1,7150267738073,0,2,69,-759846575044,7,-9332450795720,77,4,1,6683269565230,0,2,69,1108146116328,13,-9332450795720,79,5,1,6873231208991,0,3,77,-949808218805,71,1385182645410,15,-11665563494650,87,5,1,4291186498447] ++ [0,2,71,14295406198130,23,-11665563494650,95,6,1,4014149969365,0,3,87,1662219174492,79,17154487437756,31,-13998676193580,101,4,1,5286863556450,0,2,69,6693770151448,37,-9332450795720,103,5,1,5476825200211,0,3,101,-949808218805,71,8367212689310,39,-11665563494650,109,5,1,5009827027368,0,3,101,1385182645410]) ++ ([77,8367212689310,45,-11665563494650,111,6,1,5199788671129,0,4,109,-1139769862566,103,1662219174492,79,10040655227172,47,-13998676193580,119,6,1,2617743960585,0,3,103,17154487437756,87,10040655227172,55,-13998676193580,127,7,1,2340707431503,0,4,119,1939255703574,111,20013568677382,95,11714097765034,63,-16331788892510,237,6,1,2669119595865] ++ [0,1,109,14044244589018,239,7,1,2859081239626,0,2,237,-1329731506327,111,16384952020521,255,8,1,0,0,2,239,22872649917008,127,18725659452024])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,237,239,255],35,255,-25062590962491,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2965142956379,0,13414550674207,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,237,239,255]⟩] [⟨1,2961345590092,0,13410753307920,[(0, 3797366287)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,237,239,255]⟩]) (HAppend.hAppend [⟨2,2961345590092,0,13410753307920,[(0, 3797366287)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] [⟨3,3151307233853,0,13790676595442,[(2, -379923287522),(1, -379923287522)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4627193395382,0,22611976970678,[(1, -3331695610580)],[5,7,13,15,23,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4817155039143,0,23859627381820,[(5, -569884931283),(3, -4997543415870)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2684309061010,0,14971726787457,[(1, 554073058164)],[9,11,13,15,27,31,45,47,63,77,79,95,109,111,127,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2874270704771,0,15541611718740,[(9, -569884931283),(3, 831109587246)],[11,15,27,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4350156866300,0,25292319929913,[(9, -4997543415870),(5, 831109587246)],[13,15,31,45,47,63,77,79,95,109,111,127,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4540118510061,0,26729931984816,[(13, -759846575044),(11, -6663391221160),(7, 1108146116328)],[15,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,292225994227,0,5213432876564,[(3, 8577243718878)],[19,23,27,31,55,63,87,95,119,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,1958073799517,0,12423302423316,[(19, -6663391221160),(7, 11436324958504)],[23,31,55,63,87,95,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,15189465145,0,4105286760236,[(19, 1108146116328),(11, 11436324958504)],[27,31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1681037270435,0,12434525786686,[(27, -8329239026450),(23, 1385182645410),(15, 14295406198130)],[31,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,2953750857520,0,17591649357092,[(5, 5020327613586)],[37,39,45,47,55,63,101,103,109,111,119,127,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,3143712501281,0,18351495932136,[(37, -759846575044),(7, 6693770151448)],[39,47,55,63,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,2676714328438,0,18598549778465,[(37, 1108146116328),(13, 6693770151448)],[45,47,63,109,111,127,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,2866675972199,0,19548357997270,[(45, -949808218805),(39, 1385182645410),(15, 8367212689310)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,284631261655,0,4056089734006,[(39, 14295406198130),(23, 8367212689310)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,7594732573,0,2393870559514,[(55, 1662219174492),(47, 17154487437756),(31, 10040655227172)],[63,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,6960306094312,0,43563364525997,[(5, -6999338096790)],[69,71,77,79,87,95,101,103,109,111,119,127,237,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨21,7150267738073,0,45000976580900,[(69, -759846575044),(7, -9332450795720)],[71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,6683269565230,0,43954375689009,[(69, 1108146116328),(13, -9332450795720)],[77,79,95,109,111,127,237,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨23,6873231208991,0,47594244654814,[(77, -949808218805),(71, 1385182645410),(15, -11665563494650)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,4291186498447,0,30705570382770,[(71, 14295406198130),(23, -11665563494650)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,4014149969365,0,30439757217058,[(87, 1662219174492),(79, 17154487437756),(31, -13998676193580)],[95,127,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,5286863556450,0,36869594374549,[(69, 6693770151448),(37, -9332450795720)],[101,103,109,111,119,127,237,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨27,5476825200211,0,37819402593354,[(101, -949808218805),(71, 8367212689310),(39, -11665563494650)],[103,111,119,127,239,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,5009827027368,0,35587162999699,[(101, 1385182645410),(77, 8367212689310),(45, -11665563494650)],[109,111,127,237,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨29,5199788671129,0,38739228129406,[(109, -1139769862566),(103, 1662219174492),(79, 10040655227172),(47, -13998676193580)],[111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,2617743960585,0,20664915155598,[(103, 17154487437756),(87, 10040655227172),(55, -13998676193580)],[119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨31,2340707431503,0,18725659452024,[(119, 1939255703574),(111, 20013568677382),(95, 11714097765034),(63, -16331788892510)],[127,255]⟩] (List.replicate 109 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,2669119595865,0,21542918410681,[(109, 14044244589018)],[237,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨33,2859081239626,0,22872649917008,[(237, -1329731506327),(111, 16384952020521)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨34,0,0,0,[(239, 22872649917008),(127, 18725659452024)],[255]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,237,239]⟩
def initial : Sparse.Cells := [(34, 216, 636713293236960),(33, 56, -900510713012168),(32, 8, -132113745053656),(31, 160, -2739749901427160),(30, 28, -543567832137700),(29, 48, -1544236812892904),(28, 8, -244467701765800),(27, 10, -324353202654208),(26, 2, -61398669541044),(25, 42, -1165177752965230),(24, 9, -257699762317530),(23, 15, -593991136224720),(22, 3, -110008226352134),(21, 4, -153979921003037),(20, 1, -35389827303574),(19, 42, -307774932291742),(18, 9, -97437552845850),(17, 15, -329558490596448),(16, 3, -65936118747422),(15, 4, -93881592451157),(14, 1, -23370161593198),(13, 18, -333787967075308),(12, 5, -71487499283811),(11, 5, -102573648633763),(10, 2, -33722946329696),(9, 8, -239369786837574),(8, 2, -57061643573448),(7, 3, -74289820062283),(6, 1, -24504720538040),(5, 3, -89832894737259),(4, 1, -28390489206784),(3, 2, -50877433767452),(2, 1, -25058793596204),(1, 1, -25058793596204),(0, 1, -25062590962491)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,84,[]⟩]
def batchB001 : List Choice := [⟨3,62,[]⟩,⟨5,22,[]⟩]
def batchB003 : List Choice := [⟨7,18,[]⟩,⟨9,19,[]⟩,⟨11,13,[]⟩,⟨13,8,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨19,49,[]⟩,⟨23,14,[]⟩,⟨27,13,[]⟩,⟨31,4,[]⟩,⟨37,8,[]⟩]
def batchB013 : List Choice := [⟨39,6,[]⟩,⟨45,3,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨237,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB008 batchB013)))⟩
end NOTTKernel.R02256

namespace NOTTKernel.R02256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02256

namespace NOTTKernel.R02256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02256

namespace NOTTKernel.R02256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02256

namespace NOTTKernel.R02256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02256

namespace NOTTKernel.R02256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02256

namespace NOTTKernel.R02256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02256

namespace NOTTKernel.R02256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02256

namespace NOTTKernel.R02256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02256

namespace NOTTKernel.R02256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB008 passB013)))
end NOTTKernel.R02256

namespace NOTTKernel.R02256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,5,109],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02256
