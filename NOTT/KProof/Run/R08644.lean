import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08644
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,11,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014626095136,[],[[26778531574400000,2,2,3],[194329957899200000,4,4,5],[37605648947600000,7,5,6],[24806984723720000000,1,7],[1281694684280000000000,5,6,7],[18282618920000000,1,0],[18282618920000000,1,1],[18282618920000000,1,2],[18282618920000000,1,3],[18282618920000000,1,4],[18282618920000000,1,5],[18282618920000000,1,6]]⟩
def wire : List Int := (([8,7,-20923385676427,21,0,0,0,2493496305614,0,0,1,1,0,2491668043722,0,1,0,1828261892,2,1,0,2491668043722,0,1,0,1828261892,3,2,1,2489839781830,0,2,2,3656523784,1,3656523784,5,2,1,2095741359693,0,1,1,791853368058,7,3,1,2093913097801] ++ [0,2,5,5484785676,3,1187780052087,11,3,1,5381437449650,0,1,3,-8674793003460,15,4,1,4985510765621,0,2,11,1583706736116,7,-11566390671280,21,3,1,9141309459,0,1,5,6259800150702,23,4,1,7313047567,0,2,21,7313047568,7,8346400200936,31,5,1,2898910715387,0,2]) ++ ([23,-14457988339100,15,10433000251170,43,4,1,2486183258047,0,1,11,11581016766412,47,5,1,2090256574018,0,2,43,1979633420145,15,14476270958015,63,6,1,3656523784,0,2,47,12519600301404,31,17371525149618,75,4,1,6576784713958,0,1,11,-4781389057232,79,5,1,6180858029929,0,2,75,1979633420145] ++ ([15,-5976736321540,95,6,1,4094257979695,0,2,79,12519600301404,31,-7172083585848,107,5,1,3681530522355,0,2,75,14476270958015,43,-5976736321540,111,6,1,3285603838326,0,3,107,2375560104174,79,17371525149618,47,-7172083585848,127,7,1,1199003788092,0,3,111,14606200351638,95,20266779341221,63,-8367430850156,255,8] ++ [1,0,0,1,127,9592030304736])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,255],21,255,-20923385676427,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2493496305614,0,11198931093318,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,255]⟩] [⟨1,2491668043722,0,11197102831426,[(0, 1828261892)],[1,3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,255]⟩]) (HAppend.hAppend [⟨2,2491668043722,0,13675973041905,[(0, 1828261892)],[2,3,7,11,15,23,31,43,47,63,75,79,95,107,111,127,255]⟩] [⟨3,2489839781830,0,13672316518121,[(2, 3656523784),(1, 3656523784)],[3,7,11,15,23,31,43,47,63,75,79,95,107,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2095741359693,0,10405249463368,[(1, 791853368058)],[5,7,15,21,23,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2093913097801,0,12484536466034,[(5, 5484785676),(3, 1187780052087)],[7,15,23,31,47,63,79,95,111,127,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5381437449650,0,27304849942541,[(3, -8674793003460)],[11,15,31,43,47,63,75,79,95,107,111,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4985510765621,0,28220470713999,[(11, 1583706736116),(7, -11566390671280)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,9141309459,0,4145449312666,[(5, 6259800150702)],[21,23,31,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,7313047567,0,4138136265098,[(21, 7313047568),(7, 8346400200936)],[23,31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2898910715387,0,18596124604198,[(23, -14457988339100),(15, 10433000251170)],[31,63,95,127,255]⟩] (List.replicate 11 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,2486183258047,0,15723833176129,[(11, 11581016766412)],[43,47,63,107,111,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,2090256574018,0,13744199755984,[(43, 1979633420145),(15, 14476270958015)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,3656523784,0,1224599454580,[(47, 12519600301404),(31, 17371525149618)],[63,127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨14,6576784713958,0,41050061718563,[(11, -4781389057232)],[75,79,95,107,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6180858029929,0,41569755805992,[(75, 1979633420145),(15, -5976736321540)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4094257979695,0,29858809645957,[(79, 12519600301404),(31, -7172083585848)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨17,3681530522355,0,26573790760548,[(75, 14476270958015),(43, -5976736321540)],[107,111,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3285603838326,0,24198230656374,[(107, 2375560104174),(79, 17371525149618),(47, -7172083585848)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,1199003788092,0,9592030304736,[(111, 14606200351638),(95, 20266779341221),(63, -8367430850156)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(127, 9592030304736)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127]⟩
def initial : Sparse.Cells := [(20, 50, 74428079426294),(19, 50, -405173435810506),(18, 18, -361832647354295),(17, 4, -87772450885534),(16, 16, -426262148653496),(15, 7, -244974187938455),(14, 2, -68748165902886),(13, 16, -70379821989239),(12, 7, -109984339893392),(11, 2, -36023354255598),(10, 9, -204376410552237),(9, 4, -48407851183528),(8, 1, -13869903895775),(7, 5, -150301607268159),(6, 2, -59185387788422),(5, 3, -59584460938129),(4, 1, -20129704046477),(3, 2, -41835801781502),(2, 1, -20921557414535),(1, 1, -20921557414535),(0, 1, -20923385676427)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,14,[]⟩,⟨5,23,[]⟩,⟨7,11,[]⟩,⟨11,0,[]⟩,⟨15,4,[]⟩,⟨21,20,[]⟩,⟨23,8,[]⟩,⟨31,2,[]⟩,⟨43,3,[]⟩]
def batchB009 : List Choice := [⟨47,2,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R08644

namespace NOTTKernel.R08644
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08644

namespace NOTTKernel.R08644
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08644

namespace NOTTKernel.R08644
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08644

namespace NOTTKernel.R08644
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08644

namespace NOTTKernel.R08644
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08644

namespace NOTTKernel.R08644
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R08644

namespace NOTTKernel.R08644
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,11,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08644
