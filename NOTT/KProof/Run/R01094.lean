import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01094
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,15,79],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027882747791,[],[[27165895542200000,7,4,5],[344494822872100000,4,5,6],[323358841574000000000,5,3,6],[393513988337000000000,5,6,7],[156079469357350000000,25,7,20,173],[34853434740000000,1,0],[34853434740000000,1,1],[34853434740000000,1,2],[34853434740000000,1,3],[34853434740000000,1,4],[34853434740000000,1,5],[34853434740000000,1,6],[34853434740000000,1,7]]⟩
def wire : List Int := (([8,4,-24920368934773,24,0,0,0,3149472134936,0,0,1,1,1,3469345633036,0,1,0,-319873498100,2,1,1,3145986791462,0,1,0,3485343474,3,2,1,3465860289562,0,2,2,-639746996200,1,6970686948,5,2,1,3465860289562,0,1,1,6970686948,7,3,1,4388375510841] ++ [0,2,5,-2767545663837,3,-2767545663837,9,2,1,2819142606414,0,1,1,1300406053244,11,3,1,2815657262940,0,2,9,10456030422,3,1950609079866,13,3,1,2815657262940,0,2,9,10456030422,5,1950609079866,15,4,1,4382478703607,0,3,13,-6267285762668,11,-6267285762668,7,23587228936,23,4]) ++ ([1,993092279446,0,1,7,13581132925580,31,5,1,987195472212,0,2,23,29484036170,15,16976416156975,39,4,1,3405739261816,0,1,7,3930544996100,47,5,1,3399842454582,0,2,39,29484036170,15,4913181245125,55,5,1,10456030421,0,2,39,16976416156975,23,4913181245125,63,6,1,4559223187] ++ ([0,3,55,35380843404,47,20371699388370,31,5895817494150,79,5,1,7109480222704,0,1,15,-13635007595485,95,6,1,3714196991309,0,2,79,20371699388370,31,-16362009114582,111,6,1,6126843973679,0,2,79,5895817494150,47,-16362009114582,127,7,1,2731560742284,0,3,111,23766982619765,95,6878453743175,63,-19089010633679] ++ [207,6,1,4377919480420,0,1,79,16389364453704,223,7,1,982636249025,0,2,207,23766982619765,95,19120925195988,239,7,1,3395283231395,0,2,207,6878453743175,111,19120925195988,255,8,1,0,0,3,239,27162265851160,223,7861089992200,127,21852485938272])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255],24,255,-24920368934773,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3149472134936,0,17889363002139,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] [⟨1,3469345633036,0,18532595341813,[(0, -319873498100)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,3145986791462,0,17885877658665,[(0, 3485343474)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,3465860289562,0,18525624654865,[(2, -639746996200),(1, 6970686948)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3465860289562,0,18525624654865,[(1, 6970686948)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4388375510841,0,21293170318702,[(5, -2767545663837),(3, -2767545663837)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2819142606414,0,19378879223472,[(1, 1300406053244)],[9,11,13,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2815657262940,0,19368423193050,[(9, 10456030422),(3, 1950609079866)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2815657262940,0,19368423193050,[(9, 10456030422),(5, 1950609079866)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4382478703607,0,25635708955718,[(13, -6267285762668),(11, -6267285762668),(7, 23587228936)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,993092279446,0,7712037393122,[(7, 13581132925580)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,987195472212,0,8659292798743,[(23, 29484036170),(15, 16976416156975)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,3405739261816,0,19775272304972,[(7, 3930544996100)],[39,47,55,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3399842454582,0,23135174692963,[(39, 29484036170),(15, 4913181245125)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,10456030421,0,2798856147997,[(39, 16976416156975),(23, 4913181245125)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,4559223187,0,2763475304593,[(55, 35380843404),(47, 20371699388370),(31, 5895817494150)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,7109480222704,0,47353714576558,[(15, -13635007595485)],[79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,3714196991309,0,26982015188188,[(79, 20371699388370),(31, -16362009114582)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,6126843973679,0,45619468558037,[(79, 5895817494150),(47, -16362009114582)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,2731560742284,0,21852485938272,[(111, 23766982619765),(95, 6878453743175),(63, -19089010633679)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨20,4377919480420,0,31628072611965,[(79, 16389364453704)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,982636249025,0,7861089992200,[(207, 23766982619765),(95, 19120925195988)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,3395283231395,0,27162265851160,[(207, 6878453743175),(111, 19120925195988)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 27162265851160),(223, 7861089992200),(127, 21852485938272)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(23, 120, 328305087897780),(22, 27, -535540588755879),(21, 27, -159167659506159),(20, 8, -211586730869805),(19, 66, -1364881343536854),(18, 19, -742279066555246),(17, 19, -501014368318246),(16, 8, -342701646499437),(15, 28, -169358901816210),(14, 6, -50447796170380),(13, 11, -266761859748607),(12, 3, -72534176082560),(11, 11, -141304216665367),(10, 3, -43582412294120),(9, 8, -233621585735557),(8, 2, -47212043015266),(7, 3, -70818064522899),(6, 1, -23939836379629),(5, 3, -84325811070860),(4, 1, -25233271745925),(3, 2, -50789902333424),(2, 1, -24916883591299),(1, 1, -25240242432873),(0, 1, -24920368934773)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,24,[]⟩,⟨2,21,[]⟩,⟨3,20,[]⟩,⟨5,20,[]⟩]
def batchB004 : List Choice := [⟨7,18,[]⟩,⟨9,9,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,18,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def batchB018 : List Choice := [⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB018))⟩
end NOTTKernel.R01094

namespace NOTTKernel.R01094
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01094

namespace NOTTKernel.R01094
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01094

namespace NOTTKernel.R01094
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01094

namespace NOTTKernel.R01094
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01094

namespace NOTTKernel.R01094
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01094

namespace NOTTKernel.R01094
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01094

namespace NOTTKernel.R01094
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB018))
end NOTTKernel.R01094

namespace NOTTKernel.R01094
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,15,79],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01094
