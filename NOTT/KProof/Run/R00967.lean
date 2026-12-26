import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029186657977,[],[[49197729082020000,7,4,5],[2299299496428000000000,5,5,7],[8022709179850000,25,6,20000,159707],[131023670588700000000,25,7,20,173],[36483322470000000,1,0],[36483322470000000,1,1],[36483322470000000,1,2],[36483322470000000,1,3],[36483322470000000,1,4],[36483322470000000,1,5],[36483322470000000,1,6],[36483322470000000,1,7]]⟩
def wire : List Int := (([8,4,-22480389308233,23,0,0,0,2810114253346,0,0,1,1,1,2806465921099,0,1,0,3648332247,2,1,1,2806465921099,0,1,0,3648332247,3,2,1,6324926641614,0,2,2,-7036921441030,1,-7036921441030,5,2,1,2802817588852,0,1,1,7296664494,7,3,1,6321278309367] ++ [0,2,5,-10555382161545,3,10944996741,9,2,1,2802817588852,0,1,1,7296664494,11,3,1,6321278309367,0,2,9,-10555382161545,3,10944996741,13,3,1,2799169256605,0,2,9,10944996741,5,10944996741,15,4,1,6317629977120,0,3,13,-14073842882060,11,14593328988,7,14593328988,23,4]) ++ ([1,175047512585,0,1,7,24584923187128,31,5,1,171399180338,0,2,23,18241661235,15,30731153983910,35,3,1,6642452224713,0,1,3,-952576749297,39,4,1,6638803892466,0,2,35,14593328988,7,-1270102332396,43,4,1,6638803892466,0,2,35,14593328988,11,-1270102332396,47,5,1,6635155560219] ++ ([0,3,43,18241661235,39,18241661235,15,-1587627915495,55,5,1,492573095684,0,2,39,30731153983910,23,-1587627915495,63,6,1,488924763437,0,3,55,21889993482,47,36877384780692,31,-1905153498594,95,6,1,7296664494,0,1,31,984615095064,127,7,1,324822247593,0,2,95,-2222679081693,63,1148717610908] ++ [183,6,1,167750848091,0,1,55,1948933485558,191,7,1,164102515844,0,2,183,25538325729,63,2273755733151,255,8,1,0,0,2,191,1312820126752,127,2598577980744])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,183,191,255],23,255,-22480389308233,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2810114253346,0,15419241677674,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,183,191,255]⟩] [⟨1,2806465921099,0,15415593345427,[(0, 3648332247)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,2806465921099,0,18937702398189,[(0, 3648332247)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend [⟨3,6324926641614,0,25974623839219,[(2, -7036921441030),(1, -7036921441030)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2802817588852,0,15408296680933,[(1, 7296664494)],[5,7,13,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6321278309367,0,25963678842478,[(5, -10555382161545),(3, 10944996741)],[7,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2802817588852,0,18028770092706,[(1, 7296664494)],[9,11,13,15,31,43,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6321278309367,0,32106261307013,[(9, -10555382161545),(3, 10944996741)],[11,15,31,43,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2799169256605,0,18017825095965,[(9, 10944996741),(5, 10944996741)],[13,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6317629977120,0,32091667978025,[(13, -14073842882060),(11, 14593328988),(7, 14593328988)],[15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,175047512585,0,1378755655350,[(7, 24584923187128)],[23,31,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,171399180338,0,1360513994115,[(23, 18241661235),(15, 30731153983910)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,6642452224713,0,34033039250937,[(3, -952576749297)],[35,39,43,47,55,63,127,183,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,6638803892466,0,34018445921949,[(35, 14593328988),(7, -1270102332396)],[39,47,55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,6638803892466,0,40482202301830,[(35, 14593328988),(11, -1270102332396)],[43,47,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6635155560219,0,40463960640595,[(43, 18241661235),(39, 18241661235),(15, -1587627915495)],[47,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,492573095684,0,3287291938039,[(39, 30731153983910),(23, -1587627915495)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,488924763437,0,3586575859903,[(55, 21889993482),(47, 36877384780692),(31, -1905153498594)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,7296664494,0,375898899051,[(31, 984615095064)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,324822247593,0,2598577980744,[(95, -2222679081693),(63, 1148717610908)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨20,167750848091,0,1338358452481,[(55, 1948933485558)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,164102515844,0,1312820126752,[(183, 25538325729),(63, 2273755733151)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 1312820126752),(127, 2598577980744)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,183,191]⟩
def initial : Sparse.Cells := [(22, 93, 265945058194065),(21, 45, 78230007330121),(20, 8, -10534997680099),(19, 48, 3906402084392),(18, 11, -18578415898382),(17, 37, 4431736277801),(16, 8, -26126465564563),(15, 18, -583043973729328),(14, 5, -156743859985425),(13, 5, -156743859985425),(12, 2, -60932478332626),(11, 11, -29409181944086),(10, 3, -18275491752203),(9, 8, -257037647046868),(8, 2, -44916998629502),(7, 3, -92030261313587),(6, 1, -22469444311492),(5, 3, -92030261313587),(4, 1, -22469444311492),(3, 2, -59027324834032),(2, 1, -22476740975986),(1, 1, -22476740975986),(0, 1, -22480389308233)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,9,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,11,[]⟩,⟨7,9,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,27,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00967

namespace NOTTKernel.R00967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00967

namespace NOTTKernel.R00967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00967

namespace NOTTKernel.R00967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00967

namespace NOTTKernel.R00967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00967

namespace NOTTKernel.R00967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00967

namespace NOTTKernel.R00967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00967
