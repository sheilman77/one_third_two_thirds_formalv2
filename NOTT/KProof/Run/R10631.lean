import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039501705276,[],[[39346068344120000,7,6,7],[1065393165588000,28,5,7,3],[25000000000000000000,32,8,200,1849,9245,3],[43890783640000000,1,0],[43890783640000000,1,1],[43890783640000000,1,2],[43890783640000000,1,3],[43890783640000000,1,4],[43890783640000000,1,5],[43890783640000000,1,6],[43890783640000000,1,7],[43890783640000000,1,8]]⟩
def wire : List Int := (([9,7,-43711581074950,18,0,0,0,5039501705275,0,0,1,1,0,5035112626911,0,1,0,4389078364,2,1,0,5035112626911,0,1,0,4389078364,3,2,1,5030723548547,0,2,2,8778156728,1,8778156728,5,2,1,5030723548547,0,1,1,8778156728,7,3,1,5026334470183] ++ [0,2,5,13167235092,3,13167235092,15,4,1,5021945391819,0,1,7,17556313456,31,5,1,5995502842149,0,1,15,-4867787251650,47,5,1,3952163147867,0,1,15,5348911219760,63,6,1,4925720598197,0,2,47,-5841344701980,31,6418693463712,95,6,1,1078560400680,0,1,31,29501654648814]) ++ ([127,7,1,8778156728,0,2,95,7488475707664,63,34418597090283,159,6,1,10991113763785,0,1,31,-29973665529816,191,7,1,9921331519833,0,2,159,7488475707664,63,-34969276451452,223,7,1,6074171322316,0,2,159,34418597090283,95,-34969276451452,255,8,1,5004389078364,0,3,223,8558257951616,191,39335539531752] ++ [127,-39964887373088,447,8,1,4916942441469,0,1,191,40035112626912,511,9,1,0,0,2,447,44252481973221,255,45039501705276]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,447,511],18,511,-43711581074950,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5039501705275,0,37240848220656,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,447,511]⟩] [⟨1,5035112626911,0,37236459142292,[(0, 4389078364)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,5035112626911,0,37236459142292,[(0, 4389078364)],[2,3,7,15,31,47,63,95,127,159,191,223,255,447,511]⟩] [⟨3,5030723548547,0,37227680985564,[(2, 8778156728),(1, 8778156728)],[3,7,15,31,47,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5030723548547,0,37227680985564,[(1, 8778156728)],[5,7,15,31,47,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5026334470183,0,37214513750472,[(5, 13167235092),(3, 13167235092)],[7,15,31,47,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5021945391819,0,37196957437016,[(7, 17556313456)],[15,31,47,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5995502842149,0,42064744688666,[(15, -4867787251650)],[31,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,3952163147867,0,33651866720491,[(15, 5348911219760)],[47,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,4925720598197,0,39493211422471,[(47, -5841344701980),(31, 6418693463712)],[63,127,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,1078560400680,0,12563090039852,[(31, 29501654648814)],[95,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,8778156728,0,5074614332188,[(95, 7488475707664),(63, 34418597090283)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,10991113763785,0,88016356747175,[(31, -29973665529816)],[159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,9921331519833,0,84287594600133,[(159, 7488475707664),(63, -34969276451452)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,6074171322316,0,53597759656892,[(159, 34418597090283),(95, -34969276451452)],[223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,5004389078364,0,45039501705276,[(223, 8558257951616),(191, 39335539531752),(127, -39964887373088)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨16,4916942441469,0,44252481973221,[(191, 40035112626912)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(447, 44252481973221),(255, 45039501705276)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,95,127,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(17, 33, 140568922180374),(16, 9, -321392370720174),(15, 24, -1017259085785065),(14, 6, -294280935984273),(13, 9, -681708384362382),(12, 3, -235527429218328),(11, 9, -86955182576082),(10, 3, -57101468682438),(9, 6, -258830723558334),(8, 3, -114956337214650),(7, 3, -145606432628880),(6, 3, -131003070873930),(5, 3, -131055739814298),(4, 1, -43698413839858),(3, 2, -87396827679716),(2, 1, -43707191996586),(1, 1, -43707191996586),(0, 1, -43711581074950)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,10,[]⟩,⟨5,10,[]⟩,⟨7,9,[]⟩,⟨15,8,[]⟩,⟨31,6,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10631

namespace NOTTKernel.R10631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10631

namespace NOTTKernel.R10631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10631

namespace NOTTKernel.R10631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10631

namespace NOTTKernel.R10631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10631

namespace NOTTKernel.R10631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10631

namespace NOTTKernel.R10631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10631
