import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,23,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007884807039,[],[[225371690957300000,0,6,7],[25116140940490000,7,5,6],[261733449818900000,4,6,7],[26173344981890000000,32,8,100,997,9970,5],[8760896710000000,1,0],[8760896710000000,1,1],[8760896710000000,1,2],[8760896710000000,1,3],[8760896710000000,1,4],[8760896710000000,1,5],[8760896710000000,1,6],[8760896710000000,1,7],[8760896710000000,1,8]]⟩
def wire : List Int := (([9,7,-25042412040667,25,0,0,0,2625219305225,0,0,1,1,0,2624343215554,0,1,0,876089671,2,1,0,2624343215554,0,1,0,876089671,3,2,1,2623467125883,0,2,2,1752179342,1,1752179342,5,2,1,2623467125883,0,1,1,1752179342,7,3,1,2622591036212] ++ [0,2,5,2628269013,3,2628269013,11,3,1,3437394670757,0,1,3,-2441782634622,15,4,1,3436518581086,0,2,11,3504358684,7,-3255710179496,21,3,1,2622591036212,0,1,5,2628269013,23,4,1,2812256898010,0,2,21,-758663447192,7,-758663447192,31,5,1,3626184442884,0,2]) ++ ([23,-4069637724370,15,-948329308990,47,5,1,299766714291,0,1,15,15683759333975,63,6,1,489432576089,0,2,47,-1137995170788,31,18820511200770,75,4,1,3140256225478,0,1,11,1188553781116,79,5,1,3139380135807,0,2,75,4380448355,15,1485692226395,95,6,1,3329045997605,0,2,79,-1137995170788] ++ ([31,1782830671674,111,6,1,2628269012,0,2,79,18820511200770,47,1782830671674,127,7,1,192294130810,0,3,111,-1327661032586,95,21957263067565,63,2079969116953,151,5,1,5238173355060,0,1,23,-9875865375677,159,6,1,6052100899934,0,2,151,-4883565269244,31,-12301781832727,191,7,1,2915349033139,0,2] ++ [159,21957263067565,63,-14727698289777,223,7,1,5754962454655,0,2,159,2079969116953,95,-16981415199350,255,8,1,2618210587860,0,3,223,25094014934360,191,2377107562232,127,-19407331656400,447,8,1,297138445279,0,1,191,20945684702880,511,9,1,0,0,2,447,2674246007511,255,23563895290740])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,447,511],25,511,-25042412040667,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2625219305225,0,17045038965933,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,447,511]⟩] [⟨1,2624343215554,0,17044162876262,[(0, 876089671)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,2624343215554,0,17044162876262,[(0, 876089671)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,447,511]⟩] (HAppend.hAppend [⟨3,2623467125883,0,17042410696920,[(2, 1752179342),(1, 1752179342)],[3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2623467125883,0,17042410696920,[(1, 1752179342)],[5,7,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2622591036212,0,17039782427907,[(5, 2628269013),(3, 2628269013)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,3437394670757,0,20298996966087,[(3, -2441782634622)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3436518581086,0,20295492607403,[(11, 3504358684),(7, -3255710179496)],[15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2622591036212,0,20228742780501,[(5, 2628269013)],[21,23,31,63,95,127,151,159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2812256898010,0,20987406227693,[(21, -758663447192),(7, -758663447192)],[23,31,63,95,127,151,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,3626184442884,0,25057043952063,[(23, -4069637724370),(15, -948329308990)],[31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,299766714291,0,4611733273428,[(15, 15683759333975)],[47,63,111,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,489432576089,0,6236532751293,[(47, -1137995170788),(31, 18820511200770)],[63,127,191,255,447,511]⟩] (List.replicate 11 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3140256225478,0,21653794250879,[(11, 1188553781116)],[75,79,95,111,127,223,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,3139380135807,0,21649413802524,[(75, 4380448355),(15, 1485692226395)],[79,95,111,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,3329045997605,0,26113826701905,[(79, -1137995170788),(31, 1782830671674)],[95,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,2628269012,0,2828902601754,[(79, 18820511200770),(47, 1782830671674)],[111,127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,192294130810,0,4156563634340,[(111, -1327661032586),(95, 21957263067565),(63, 2079969116953)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,5238173355060,0,40693628508712,[(23, -9875865375677)],[151,159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,6052100899934,0,45577193777956,[(151, -4883565269244),(31, -12301781832727)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,2915349033139,0,23619930710391,[(159, 21957263067565),(63, -14727698289777)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,5754962454655,0,48657910225100,[(159, 2079969116953),(95, -16981415199350)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,2618210587860,0,23563895290740,[(223, 25094014934360),(191, 2377107562232),(127, -19407331656400)],[255,511]⟩] (List.replicate 191 (default : Site)))) (HAppend.hAppend [⟨23,297138445279,0,2674246007511,[(191, 20945684702880)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 2674246007511),(255, 23563895290740)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(24, 125, 118324058339781),(23, 27, -53944592359776),(22, 98, -2209197729995760),(21, 29, -1222580482823164),(20, 27, -619478079337536),(19, 13, -536975229256916),(18, 4, -142686737302040),(17, 42, -343939575542964),(16, 12, -105741717071190),(15, 16, -440942208897037),(14, 7, -184983524363230),(13, 2, -52586025250320),(12, 14, -161759493902087),(11, 5, -61415924471720),(10, 9, -264038194383357),(9, 4, -103183275799332),(8, 1, -25037155502641),(7, 5, -139834721141595),(6, 2, -54963132812552),(5, 3, -75111466507923),(4, 1, -25039783771654),(3, 2, -50079567543308),(2, 1, -25041535950996),(1, 1, -25041535950996),(0, 1, -25042412040667)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,60,[]⟩]
def batchB001 : List Choice := [⟨5,49,[]⟩,⟨7,39,[]⟩]
def batchB003 : List Choice := [⟨11,36,[]⟩,⟨15,28,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩]
def batchB008 : List Choice := [⟨47,20,[]⟩,⟨63,4,[]⟩,⟨75,7,[]⟩,⟨79,6,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R09194

namespace NOTTKernel.R09194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09194

namespace NOTTKernel.R09194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09194

namespace NOTTKernel.R09194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09194

namespace NOTTKernel.R09194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09194

namespace NOTTKernel.R09194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09194

namespace NOTTKernel.R09194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09194

namespace NOTTKernel.R09194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09194

namespace NOTTKernel.R09194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB008))
end NOTTKernel.R09194

namespace NOTTKernel.R09194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,23,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09194
