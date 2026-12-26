import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,39],5)
def packet : Insertion.Rows.Replay.Packet := ⟨471240000000000,4713205663235805120,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,6,28,3,14,9,51,3,14,9,51,18,120],[[53124122631330828000000,0,3,4],[253856204590973292000000,0,4,5],[1528621683882678000000000,1,7],[148983526729316664000000,23],[1007079044756400000000,1,0],[1007079044756400000000,1,1],[1007079044756400000000,1,2],[1007079044756400000000,1,3],[1007079044756400000000,1,4],[1007079044756400000000,1,5],[1007079044756400000000,1,6],[1,33,11,0,4469505801879499920000000000],[1,34,11,1,1489835267293166640000000000],[1,33,13,1,5959341069172666560000000000],[1,34,13,0,2979670534586333280000000000],[1,33,15,1,1489835267293166640000000000],[1,34,15,0,186229408411645830000000000],[1,33,31,1,1489835267293166640000000000],[1,34,31,0,135439569753924240000000000],[1,33,47,1,1489835267293166640000000000],[1,34,47,0,135439569753924240000000000],[1,33,63,1,2979670534586333280000000000],[1,34,63,0,106416804806654760000000000],[1,33,95,1,1489835267293166640000000000],[1,34,95,0,106416804806654760000000000],[1,33,127,1,4469505801879499920000000000],[1,34,127,0,87637368664303920000000000],[1,33,175,1,1489835267293166640000000000],[1,34,175,0,106416804806654760000000000],[1,33,191,1,4469505801879499920000000000],[1,34,191,0,87637368664303920000000000],[1,33,255,1,8939011603758999840000000000],[1,34,255,0,74491763364658332000000000]]⟩
def wire : List Int := (([8,5,-5221544504156,26,0,0,0,325878795772,0,0,1,1,0,325665087461,0,1,0,213708311,2,1,0,325665087461,0,1,0,213708311,3,2,0,325451379150,0,2,2,427416622,1,427416622,5,2,1,325451379150,0,1,1,427416622,7,3,1,325237670839] ++ ([0,2,5,641124933,3,641124933,9,2,1,325451379150,0,1,1,427416622,11,3,1,325237670839,-3161521236086,2,9,641124933,3,641124933,13,3,1,325237670839,6323042472172,2,9,641124933,5,641124933,15,4,1,325023962528,395190154510,3,13,854833244,11,854833244,7,854833244,23,4] ++ [1,325023962528,0,1,7,1128181092291,31,5,1,324810254217,287411021462,2,23,1068541555,15,1068541555,39,4,1,325023962528,0,1,7,5387838208827,47,5,1,324810254217,287411021462,2,39,1068541555,15,5388051917138,55,5,1,324810254217,0,2,39,1128394800602,23,1068541555,63,6,1,324596545906])) ++ ([225822945434,3,55,1282249866,47,1282249866,31,1282249866,87,5,1,324810254217,0,1,23,1068541555,95,6,1,324596545906,225822945434,2,87,1282249866,31,1282249866,119,6,1,324596545906,0,2,87,1282249866,55,1282249866,127,7,1,324382837595,185971837416,3,119,1495958177,95,1495958177,63,1495958177] ++ ([167,5,1,641124933,0,1,39,1621914187975,175,6,1,427416622,225822945434,2,167,1282249866,47,1946297025570,183,6,1,427416622,0,2,167,1128608508913,55,1946297025570,191,7,1,213708311,185971837416,3,183,1495958177,175,1495958177,63,2270679863165,247,7,1,213708311,0,2,183,1495958177] ++ [119,2270679863165,255,8,1,0,158076061804,3,247,1709666488,191,1709666488,127,2595062700760])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255],26,255,-5221544504156,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,325878795772,0,2276877404184,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (HAppend.hAppend [⟨1,325665087461,0,2276663695873,[(0, 213708311)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] [⟨2,325665087461,0,2276663695873,[(0, 213708311)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩])) (HAppend.hAppend [⟨3,325451379150,0,2276236279251,[(2, 427416622),(1, 427416622)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,325451379150,0,2276236279251,[(1, 427416622)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,325237670839,0,2275595154318,[(5, 641124933),(3, 641124933)],[7,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,325451379150,0,2276236279251,[(1, 427416622)],[9,11,13,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,325237670839,-3161521236086,2275595154318,[(9, 641124933),(3, 641124933)],[11,15,31,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,325237670839,6323042472172,2275595154318,[(9, 641124933),(5, 641124933)],[13,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,325023962528,395190154510,2274740321074,[(13, 854833244),(11, 854833244),(7, 854833244)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,325023962528,0,1950571191790,[(7, 1128181092291)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,324810254217,287411021462,2273671779519,[(23, 1068541555),(15, 1068541555)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,325023962528,0,1626402062506,[(7, 5387838208827)],[39,47,55,63,119,127,167,175,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,324810254217,287411021462,1949502650235,[(39, 1068541555),(15, 5388051917138)],[47,63,127,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,324810254217,0,1949502650235,[(39, 1128394800602),(23, 1068541555)],[55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,324596545906,225822945434,2272389529653,[(55, 1282249866),(47, 1282249866),(31, 1282249866)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,324810254217,0,2273671779519,[(23, 1068541555)],[87,95,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,324596545906,225822945434,2596558658937,[(87, 1282249866),(31, 1282249866)],[95,127,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨18,324596545906,0,2272389529653,[(87, 1282249866),(55, 1282249866)],[119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,324382837595,185971837416,2595062700760,[(119, 1495958177),(95, 1495958177),(63, 1495958177)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 39 (default : Site)) (HAppend.hAppend [⟨20,641124933,0,4487874531,[(39, 1621914187975)],[167,175,183,191,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,427416622,225822945434,3205624665,[(167, 1282249866),(47, 1946297025570)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,427416622,0,3205624665,[(167, 1128608508913),(55, 1946297025570)],[183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,213708311,185971837416,1709666488,[(183, 1495958177),(175, 1495958177),(63, 2270679863165)],[191,255]⟩] (List.replicate 55 (default : Site)))) (HAppend.hAppend [⟨24,213708311,0,1709666488,[(183, 1495958177),(119, 2270679863165)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,158076061804,0,[(247, 1709666488),(191, 1709666488),(127, 2595062700760)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247]⟩
def initial : Sparse.Cells := [(25, 120, 59709344790480),(24, 18, 11849911695405),(23, 51, 53267751302188),(22, 9, 12046952511780),(21, 14, 31798195151492),(20, 3, 5368470427536),(19, 51, -137874482933593),(18, 9, -20646623208453),(17, 14, -63113314024392),(16, 3, -12273037861332),(15, 28, -54190839567763),(14, 6, -8385125595915),(13, 11, 5016610693094),(12, 3, 502727863611),(11, 11, -50858227661178),(10, 3, -12276243485997),(9, 8, -38593738132288),(8, 2, 2205560435764),(7, 3, -25145350471128),(6, 1, -5220903379223),(5, 3, -15660786762870),(4, 1, -5220903379223),(3, 2, -10441806758446),(2, 1, -5221330795845),(1, 1, -5221330795845),(0, 1, -5221544504156)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,40,[26]⟩,⟨7,29,[12,23]⟩]
def batchB002 : List Choice := [⟨9,59,[51]⟩]
def batchB003 : List Choice := [⟨11,95,[1,2,23,42,43,44,52,58,71,72,73,74,84,90,91]⟩]
def batchB004 : List Choice := [⟨13,14,[]⟩,⟨15,11,[5]⟩,⟨23,38,[1,2,9,19,20,29,34]⟩,⟨31,16,[1,2,3,13]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def batchB012 : List Choice := [⟨87,10,[1,6]⟩,⟨95,4,[1]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB012)))⟩
end NOTTKernel.R01761

namespace NOTTKernel.R01761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01761

namespace NOTTKernel.R01761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01761

namespace NOTTKernel.R01761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01761

namespace NOTTKernel.R01761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01761

namespace NOTTKernel.R01761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01761

namespace NOTTKernel.R01761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01761

namespace NOTTKernel.R01761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01761

namespace NOTTKernel.R01761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01761

namespace NOTTKernel.R01761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 (Sparse.both passB004 passB012)))
end NOTTKernel.R01761

namespace NOTTKernel.R01761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,39],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01761
