import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08398
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,15,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033990680340,[],[[50000000000000000,7,6,7],[28296252769740000000,1,8],[2174151465286000000000,5,7,8],[37767422600000000,1,0],[37767422600000000,1,1],[37767422600000000,1,2],[37767422600000000,1,3],[37767422600000000,1,4],[37767422600000000,1,5],[37767422600000000,1,6],[37767422600000000,1,7]]⟩
def wire : List Int := (([9,7,-27826221556634,26,0,0,0,2859839215054,0,0,1,1,0,2856062472794,0,1,0,3776742260,2,1,0,2856062472794,0,1,0,3776742260,3,2,1,2852285730534,0,2,2,7553484520,1,7553484520,5,2,1,2852285730534,0,1,1,7553484520,7,3,1,2848508988274] ++ ([0,2,5,11330226780,3,11330226780,11,3,1,2848508988274,0,1,3,11330226780,15,4,1,6261633711300,0,2,11,-13652498892104,7,-13652498892104,21,3,1,2848508988274,0,1,5,11330226780,23,4,1,2844732246014,0,2,21,15106969040,7,15106969040,31,5,1,6257856969040,0,2] ++ [23,-17065623615130,15,18883711300,37,3,1,2848508988274,0,1,5,11330226780,39,4,1,2844732246014,0,2,37,15106969040,7,15106969040,47,5,1,6257856969040,0,2,39,-17065623615130,15,18883711300,53,4,1,2844732246014,0,2,37,15106969040,21,15106969040,55,5,1,2840955503754,0,3])) ++ ([53,18883711300,39,18883711300,23,18883711300,63,6,1,6254080226780,0,3,55,-20478748338156,47,22660453560,31,22660453560,95,6,1,11330226780,0,1,31,37479160453560,127,7,1,7553484520,0,2,95,26437195820,63,43725687195820,143,5,1,6909554038468,0,1,15,-3239601635840,159,6,1,6905777296208] ++ ([0,2,143,22660453560,31,-3887521963008,175,6,1,6905777296208,0,2,143,22660453560,47,-3887521963008,191,7,1,6902000553948,0,3,175,26437195820,159,26437195820,63,-4535442290176,223,7,1,659250553948,0,2,159,43725687195820,95,-4535442290176,255,8,1,655473811688,0,3,223,30213938080,191,49972213938080] ++ [127,-5183362617344,511,9,1,0,0,1,255,5899264305192])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,511],26,511,-27826221556634,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2859839215054,0,21193643144698,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend [⟨1,2856062472794,0,21189866402438,[(0, 3776742260)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,511]⟩] [⟨2,2856062472794,0,21189866402438,[(0, 3776742260)],[2,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,511]⟩])) (HAppend.hAppend [⟨3,2852285730534,0,21182312917918,[(2, 7553484520),(1, 7553484520)],[3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2852285730534,0,21182312917918,[(1, 7553484520)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2848508988274,0,21170982691138,[(5, 11330226780),(3, 11330226780)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,2848508988274,0,24587884156424,[(3, 11330226780)],[11,15,31,47,63,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6261633711300,0,38240383048528,[(11, -13652498892104),(7, -13652498892104)],[15,31,47,63,95,127,143,159,175,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2848508988274,0,21170982691138,[(5, 11330226780)],[21,23,31,53,55,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2844732246014,0,21155875722098,[(21, 15106969040),(7, 15106969040)],[23,31,55,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6257856969040,0,38221499337228,[(23, -17065623615130),(15, 18883711300)],[31,63,95,127,159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,2848508988274,0,23996831225852,[(5, 11330226780)],[37,39,47,53,55,63,127,175,191,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,2844732246014,0,23981724256812,[(37, 15106969040),(7, 15106969040)],[39,47,55,63,127,175,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,6257856969040,0,44464249337228,[(39, -17065623615130),(15, 18883711300)],[47,63,127,175,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,2844732246014,0,23981724256812,[(37, 15106969040),(21, 15106969040)],[53,55,63,127,191,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,2840955503754,0,23962840545512,[(53, 18883711300),(39, 18883711300),(23, 18883711300)],[55,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,6254080226780,0,44441588883668,[(55, -20478748338156),(47, 22660453560),(31, 22660453560)],[63,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,11330226780,0,742338883668,[(31, 37479160453560)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨18,7553484520,0,715901687848,[(95, 26437195820),(63, 43725687195820)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,6909554038468,0,49677825892652,[(15, -3239601635840)],[143,159,175,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,6905777296208,0,49655165439092,[(143, 22660453560),(31, -3887521963008)],[159,191,223,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,6905777296208,0,55897915439092,[(143, 22660453560),(47, -3887521963008)],[175,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6902000553948,0,55871478243272,[(175, 26437195820),(159, 26437195820),(63, -4535442290176)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,659250553948,0,5929478243272,[(159, 43725687195820),(95, -4535442290176)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,655473811688,0,5899264305192,[(223, 30213938080),(191, 49972213938080),(127, -5183362617344)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨25,0,0,0,[(255, 5899264305192)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255]⟩
def initial : Sparse.Cells := [(25, 116, 417311264269072),(24, 116, -267003395133200),(23, 23, -122904004174518),(22, 56, -2671441618859696),(21, 14, -644954895970408),(20, 14, -644954895970408),(19, 5, -223478308155090),(18, 37, -80012256365578),(17, 9, -49289748334006),(16, 28, -1255279684276912),(15, 10, -277695704227340),(14, 2, -55576908268068),(13, 9, -386602192416046),(12, 4, -111153816536136),(11, 1, -27803561103074),(10, 9, -386602192416046),(9, 4, -111153816536136),(8, 1, -27803561103074),(7, 5, -207280299975890),(6, 2, -55607122206148),(5, 3, -83410683309222),(4, 1, -27814891329854),(3, 2, -55629782659708),(2, 1, -27822444814374),(1, 1, -27822444814374),(0, 1, -27826221556634)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,11,[]⟩,⟨5,13,[]⟩,⟨7,9,[]⟩,⟨11,6,[]⟩,⟨15,5,[]⟩,⟨21,8,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨37,4,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,2,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,10,[1]⟩]
def batchB015 : List Choice := [⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB015)⟩
end NOTTKernel.R08398

namespace NOTTKernel.R08398
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08398

namespace NOTTKernel.R08398
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08398

namespace NOTTKernel.R08398
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08398

namespace NOTTKernel.R08398
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08398

namespace NOTTKernel.R08398
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08398

namespace NOTTKernel.R08398
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB015)
end NOTTKernel.R08398

namespace NOTTKernel.R08398
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,15,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08398
