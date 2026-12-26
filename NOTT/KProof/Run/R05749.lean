import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,13,111],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10045508737263,[],[[201997023885700000,4,1,2],[35091388133560000,7,4,5],[1246616200976000000000,5,5,7],[480876067215000,12,4,6],[2743398679595000000,27,8688],[56885921580000000,1,0],[56885921580000000,1,1],[56885921580000000,1,2],[56885921580000000,1,3],[56885921580000000,1,4],[56885921580000000,1,5],[56885921580000000,1,6],[56885921580000000,1,7]]⟩
def wire : List Int := (([8,6,-21490489435852,23,0,0,0,2935961250245,-16460392077570,0,1,1,0,3077326491476,-16460392077570,1,0,-141365241231,2,1,1,763248585842,0,1,0,2172712664403,3,2,1,904613827073,0,2,2,-282730482462,1,4345425328806,5,2,1,4944554304787,-16460392077570,1,1,-3734455626622,7,3,1,4890654293420] ++ [0,2,5,161700034101,3,-11958121399041,9,2,1,3071637899318,-16460392077570,1,1,11377184316,11,3,1,898925234915,0,2,9,6518137993209,3,17065776474,13,3,1,4938865712629,-16460392077570,2,9,-5601683439933,5,17065776474,15,4,1,4884965701262,0,3,13,215600045468,11,-15944161865388,7,22754368632,23,4]) ++ ([1,22754368632,0,1,7,19471599699152,31,5,1,17065776474,0,2,23,28442960790,15,24339499623940,39,4,1,5900872112666,0,1,7,-4040871276984,47,5,1,5895183520508,0,2,39,28442960790,15,-5051089096230,55,5,1,1032972187878,0,2,39,24339499623940,23,-5051089096230,63,6,1,1027283595720] ++ ([0,3,55,34131552948,47,29207399548728,31,-6061306915476,77,4,1,5414053187686,-16460392077570,1,13,-1900749900228,79,5,1,5360153176319,0,2,77,269500056835,15,-2375937375285,95,6,1,492253251531,0,2,79,29207399548728,31,-2851124850342,111,6,1,6370370995565,0,2,79,-6061306915476,47,-2851124850342,127,7] ++ [1,1502471070777,0,3,111,34075299473516,95,-7071524734722,63,-3326312325399,239,7,1,4867899924788,0,1,111,10517297495439,255,8,1,0,0,2,239,38943199398304,127,12019768566216])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,239,255],23,255,-21490489435852,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2935961250245,-16460392077570,11529022423994,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,239,255]⟩] [⟨1,3077326491476,-16460392077570,13984465570859,[(0, -141365241231)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,763248585842,0,9356309759591,[(0, 2172712664403)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,904613827073,0,9639040242053,[(2, -282730482462),(1, 4345425328806)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4944554304787,-16460392077570,21758861675195,[(1, -3734455626622)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4890654293420,0,21597161641094,[(5, 161700034101),(3, -11958121399041)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3071637899318,-16460392077570,17010594732913,[(1, 11377184316)],[9,11,13,15,31,47,63,77,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,898925234915,0,10492456739704,[(9, 6518137993209),(3, 17065776474)],[11,15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4938865712629,-16460392077570,26652218650560,[(9, -5601683439933),(5, 17065776474)],[13,15,31,47,63,77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4884965701262,0,26436618605092,[(13, 215600045468),(11, -15944161865388),(7, 22754368632)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,22754368632,0,2125561941942,[(7, 19471599699152)],[23,31,55,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,17065776474,0,2097118981152,[(23, 28442960790),(15, 24339499623940)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5900872112666,0,33067087417705,[(7, -4040871276984)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,5895183520508,0,37900855789545,[(39, 28442960790),(15, -5051089096230)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1032972187878,0,8727587793765,[(39, 24339499623940),(23, -5051089096230)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1027283595720,0,8693456240817,[(55, 34131552948),(47, 29207399548728),(31, -6061306915476)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨16,5414053187686,-16460392077570,34425143437057,[(13, -1900749900228)],[77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,5360153176319,0,34155643380222,[(77, 269500056835),(15, -2375937375285)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,492253251531,0,4948243831494,[(79, 29207399548728),(31, -2851124850342)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,6370370995565,0,46095068039732,[(79, -6061306915476),(47, -2851124850342)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1502471070777,0,12019768566216,[(111, 34075299473516),(95, -7071524734722),(63, -3326312325399)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨21,4867899924788,0,38943199398304,[(111, 10517297495439)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 38943199398304),(127, 12019768566216)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(22, 91, 409303341084630),(21, 21, -560142110797466),(20, 70, -689745535117408),(19, 21, -781005358201685),(18, 21, -122656170869877),(17, 10, -312708766226932),(16, 2, -89293689415527),(15, 28, -260026530449348),(14, 6, -67858162490114),(13, 11, -376321149466231),(12, 3, -98130403500826),(11, 11, -70659026776463),(10, 3, -27592990572418),(9, 8, -237867362077935),(8, 2, -85492189615071),(7, 3, -51955144548798),(6, 1, -38080869570337),(5, 3, -86007789669874),(4, 1, -41826702381275),(3, 2, -36886936602188),(2, 1, -19317776771449),(1, 1, -38092246754653),(0, 1, -37950881513422)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,45,[]⟩,⟨3,28,[]⟩]
def batchB002 : List Choice := [⟨5,35,[]⟩,⟨7,14,[]⟩,⟨9,24,[]⟩,⟨11,5,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩]
def batchB008 : List Choice := [⟨23,19,[]⟩,⟨31,6,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R05749

namespace NOTTKernel.R05749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05749

namespace NOTTKernel.R05749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05749

namespace NOTTKernel.R05749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05749

namespace NOTTKernel.R05749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05749

namespace NOTTKernel.R05749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05749

namespace NOTTKernel.R05749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05749

namespace NOTTKernel.R05749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB008))
end NOTTKernel.R05749

namespace NOTTKernel.R05749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,13,111],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05749
