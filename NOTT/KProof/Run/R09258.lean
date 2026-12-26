import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,21,149],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014474050469,[],[[29177941031860000,7,5,6],[339747021248300000,4,6,7],[7369471368660000000,32,8,500,5119,10238,5],[16082278300000000,1,0],[16082278300000000,1,1],[16082278300000000,1,2],[16082278300000000,1,3],[16082278300000000,1,4],[16082278300000000,1,5],[16082278300000000,1,6],[16082278300000000,1,7],[16082278300000000,1,8]]⟩
def wire : List Int := (([9,7,-35523039636064,29,0,0,0,3699209734797,0,0,1,1,0,3697601506967,0,1,0,1608227830,2,1,0,3697601506967,0,1,0,1608227830,3,2,1,3695993279137,0,2,2,3216455660,1,3216455660,5,2,1,3695993279137,0,1,1,3216455660,7,3,1,3694385051307] ++ ([0,2,5,4824683490,3,4824683490,11,3,1,3694385051307,0,1,3,4824683490,15,4,1,4665330379293,0,2,11,-3883781311944,7,-3883781311944,21,3,1,3941720882776,0,1,5,-737182810917,23,4,1,3940112654946,0,2,21,6432911320,7,-982910414556,31,5,1,4911057982932,0,2] ++ [23,-4854726639930,15,-1228638018195,47,5,1,1020710323931,0,1,15,18223100276810,63,6,1,1266437927570,0,2,47,-1474365621834,31,21867720332172,79,5,1,3936710210698,0,1,15,3643100842975,95,6,1,4182437814337,0,2,79,-1474365621834,31,4371721011570,111,6,1,292090155336,0,2,79,21867720332172])) ++ ([47,4371721011570,127,7,1,537817758975,0,3,111,-1720093225473,95,25512340387534,63,5100341180165,149,4,1,7090247035961,0,1,21,-12594104612740,151,5,1,7088638808131,0,2,149,8041139150,23,-15742630765925,159,6,1,8059584136117,0,2,151,-5825671967916,31,-18891156919110,191,7,1,4414964080755,0,2] ++ ([159,25512340387534,63,-22039683072295,223,7,1,7330963967522,0,2,159,5100341180165,95,-22039683072295,255,8,1,3686343912160,0,3,223,29156960442896,191,5828961348760,127,-25188209225480,405,5,1,3403903123801,0,1,149,18431719560800,407,6,1,3402294895971,0,2,405,9649366980,151,22118063472960,415,7,1,4373240223957] ++ [0,2,407,-6796617295902,159,25804407385120,447,8,1,728620168595,0,2,415,29156960442896,191,29490751297280,479,8,1,3644620055362,0,2,415,5828961348760,223,29490751297280,511,9,1,0,0,3,479,32801580498258,447,6557581517355,255,33177095209440])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,405,407,415,447,479,511],29,511,-35523039636064,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3699209734797,0,24989482101903,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,405,407,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3697601506967,0,24987873874073,[(0, 1608227830)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,405,407,415,447,479,511]⟩] [⟨2,3697601506967,0,24987873874073,[(0, 1608227830)],[2,3,7,11,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3695993279137,0,24984657418413,[(2, 3216455660),(1, 3216455660)],[3,7,11,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3695993279137,0,24984657418413,[(1, 3216455660)],[5,7,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,405,407,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3694385051307,0,24979832734923,[(5, 4824683490),(3, 4824683490)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3694385051307,0,24979832734923,[(3, 4824683490)],[11,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4665330379293,0,28863614046867,[(11, -3883781311944),(7, -3883781311944)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3941720882776,0,30108653767687,[(5, -737182810917)],[21,23,31,63,95,127,149,151,159,191,223,255,405,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3940112654946,0,30102220856367,[(21, 6432911320),(7, -982910414556)],[23,31,63,95,127,151,159,191,223,255,407,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4911057982932,0,34956947496297,[(23, -4854726639930),(15, -1228638018195)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1020710323931,0,10640513770057,[(15, 18223100276810)],[47,63,111,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,1266437927570,0,13089227164125,[(47, -1474365621834),(31, 21867720332172)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,3936710210698,0,28136513090659,[(15, 3643100842975)],[79,95,111,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,4182437814337,0,33501226371494,[(79, -1474365621834),(31, 4371721011570)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,292090155336,0,6268792758487,[(79, 21867720332172),(47, 4371721011570)],[111,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,537817758975,0,7988885983960,[(111, -1720093225473),(95, 25512340387534),(63, 5100341180165)],[127,255,511]⟩])) (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨17,7090247035961,0,47359293592129,[(21, -12594104612740)],[149,151,159,191,223,255,405,407,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,7088638808131,0,51035988137309,[(149, 8041139150),(23, -15742630765925)],[151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,8059584136117,0,61518949345371,[(151, -5825671967916),(31, -18891156919110)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,4414964080755,0,36048332814635,[(159, 25512340387534),(63, -22039683072295)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,7330963967522,0,62292331795538,[(159, 5100341180165),(95, -22039683072295)],[223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,3686343912160,0,33177095209440,[(223, 29156960442896),(191, 5828961348760),(127, -25188209225480)],[255,511]⟩] (List.replicate 149 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,3403903123801,0,28927574031329,[(149, 18431719560800)],[405,407,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨24,3402294895971,0,28917924664349,[(405, 9649366980),(151, 22118063472960)],[407,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,4373240223957,0,35714541960251,[(407, -6796617295902),(159, 25804407385120)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,728620168595,0,6557581517355,[(415, 29156960442896),(191, 29490751297280)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,3644620055362,0,32801580498258,[(415, 5828961348760),(223, 29490751297280)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(479, 32801580498258),(447, 6557581517355),(255, 33177095209440)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,405,407,415,447,479]⟩
def initial : Sparse.Cells := [(28, 190, 199325916812850),(27, 48, -1316767594565002),(26, 48, -334075632724523),(25, 20, -681870112445623),(24, 6, -177367667287523),(23, 1, -30417782815431),(22, 94, -3157717582334409),(21, 28, -1577217745418419),(20, 28, -1061085765460660),(19, 14, -824984444774368),(18, 5, -257549851203872),(17, 1, -48849502376231),(16, 38, -541867931053458),(15, 10, -153443503492645),(14, 14, -515082514154231),(13, 5, -178770353690265),(12, 14, -284718523099638),(11, 5, -105870356521090),(10, 9, -368285821458926),(9, 4, -145737866903091),(8, 1, -36255397763491),(7, 5, -196985857905140),(6, 2, -71026780538168),(5, 3, -106540170807252),(4, 1, -35518214952574),(3, 2, -71036429905148),(2, 1, -35521431408234),(1, 1, -35521431408234),(0, 1, -35523039636064)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,43,[]⟩,⟨5,37,[]⟩]
def batchB002 : List Choice := [⟨7,29,[]⟩,⟨11,28,[]⟩,⟨15,22,[]⟩,⟨21,8,[]⟩]
def batchB006 : List Choice := [⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,21,[]⟩,⟨63,4,[]⟩,⟨79,6,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨405,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R09258

namespace NOTTKernel.R09258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09258

namespace NOTTKernel.R09258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09258

namespace NOTTKernel.R09258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09258

namespace NOTTKernel.R09258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09258

namespace NOTTKernel.R09258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09258

namespace NOTTKernel.R09258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09258

namespace NOTTKernel.R09258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R09258

namespace NOTTKernel.R09258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,21,149],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09258
