import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10821
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,0,3,3,15,5],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012730945569,[],[[846149831341200000,0,1,2],[6049296079730000,8,1,2],[6067483144830000000,1,6],[3286424706410000,7,5,6],[18187065100000000,1,0],[18187065100000000,1,1],[18187065100000000,1,2],[18187065100000000,1,3],[18187065100000000,1,4],[18187065100000000,1,5]]⟩
def wire : List Int := (([7,3,-7136031014942,21,0,0,0,617660553542,0,0,1,1,1,615841847032,0,1,0,1818706510,3,2,1,9093532549,0,1,1,1213496628966,4,1,1,1220771455005,0,1,0,7858387411949,5,2,1,1300636834573,0,2,4,-159730759136,1,7091908338330,7,3,1,693888520090] ++ [0,2,5,1820244943449,3,-2054384962623,11,3,1,7274826039,0,1,3,5456119530,15,4,1,692069813580,0,2,11,-2739179950164,7,7274826040,19,3,1,7274826039,0,1,3,5456119530,23,4,1,692069813580,0,2,19,-2739179950164,7,7274826040,27,4,1,5456119529,0,2]) ++ ([19,7274826040,11,7274826040,31,5,1,690251107070,0,3,27,-3423974937705,23,9093532550,15,9093532550,47,5,1,279924550352,0,1,15,2060726316140,63,6,1,278105843842,0,2,47,10912239060,31,2472871579368,69,3,1,1022530990731,0,1,5,834317531526,71,4,1,415782676248,0,2] ++ ([69,2426993257932,7,1112423375368,79,5,1,413963969738,0,2,71,9093532550,15,1390529219210,87,5,1,413963969738,0,2,71,9093532550,23,1390529219210,95,6,1,412145263228,0,3,87,10912239060,79,10912239060,31,1668635063052,111,6,1,1818706510,0,2,79,2472871579368,47,1668635063052,127,7] ++ [1,0,0,3,111,12730945570,95,2885016842596,63,1946740906894])))
def view : Image := ⟨[0,1,3,4,5,7,11,15,19,23,27,31,47,63,69,71,79,87,95,111,127],21,127,-7136031014942,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,617660553542,0,2223683829603,[],[0,1,3,4,5,7,11,15,19,23,27,31,47,63,69,71,79,87,95,111,127]⟩] [⟨1,615841847032,0,2221865123093,[(0, 1818706510)],[1,3,5,7,11,15,19,23,27,31,47,63,69,71,79,87,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨2,9093532549,0,1008368494127,[(1, 1213496628966)],[3,7,11,15,19,23,27,31,47,63,71,79,87,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1220771455005,0,5267633617169,[(0, 7858387411949)],[4,5,7,15,23,31,47,63,69,71,79,87,95,111,127]⟩] [⟨4,1300636834573,0,5427364376305,[(4, -159730759136),(1, 7091908338330)],[5,7,15,23,31,47,63,69,71,79,87,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,693888520090,0,3607119432856,[(5, 1820244943449),(3, -2054384962623)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,7274826039,0,1002912374597,[(3, 5456119530)],[11,15,27,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,692069813580,0,3742092324762,[(11, -2739179950164),(7, 7274826040)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,7274826039,0,1002912374597,[(3, 5456119530)],[19,23,27,31,63,87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,692069813580,0,4286458300866,[(19, -2739179950164),(7, 7274826040)],[23,31,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,5456119529,0,995637548557,[(19, 7274826040),(11, 7274826040)],[27,31,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,690251107070,0,4419612486262,[(27, -3423974937705),(23, 9093532550),(15, 9093532550)],[31,63,95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,279924550352,0,1681366008622,[(15, 2060726316140)],[47,63,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,278105843842,0,1946740906894,[(47, 10912239060),(31, 2472871579368)],[63,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,1022530990731,0,4921689315420,[(5, 834317531526)],[69,71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,415782676248,0,2494696057488,[(69, 2426993257932),(7, 1112423375368)],[71,79,87,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,413963969738,0,2485602524938,[(71, 9093532550),(15, 1390529219210)],[79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,413963969738,0,2895929081656,[(71, 9093532550),(23, 1390529219210)],[87,95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,412145263228,0,2885016842596,[(87, 10912239060),(79, 10912239060),(31, 1668635063052)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,1818706510,0,12730945570,[(79, 2472871579368),(47, 1668635063052)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(111, 12730945570),(95, 2885016842596),(63, 1946740906894)],[127]⟩]))))))).toArray,[1,3,4,5,7,11,15,19,23,27,31,47,63,69,71,79,87,95,111]⟩
def initial : Sparse.Cells := [(20, 55, 82587724495423),(19, 13, 24452990317233),(18, 28, -27148998976896),(17, 9, -273395294445),(16, 9, -273395294445),(15, 5, 6565924285367),(14, 2, 2188956730821),(13, 14, -22916613426528),(12, 4, -4203998854842),(11, 10, -43484979321606),(10, 2, -11815969467792),(9, 4, -12446904119402),(8, 1, -5915259559936),(7, 4, -12446904119402),(6, 1, -5915259559936),(5, 3, -3814289087422),(4, 2, 520321667769),(3, 1, 722356397007),(2, 1, -5920715679466),(1, 1, -7134212308432),(0, 1, -7136031014942)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,65,[]⟩]
def batchB001 : List Choice := [⟨3,38,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,10,[]⟩,⟨15,0,[]⟩,⟨19,10,[]⟩,⟨23,0,[]⟩,⟨27,4,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R10821

namespace NOTTKernel.R10821
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10821

namespace NOTTKernel.R10821
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10821

namespace NOTTKernel.R10821
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10821

namespace NOTTKernel.R10821
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10821

namespace NOTTKernel.R10821
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10821

namespace NOTTKernel.R10821
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R10821

namespace NOTTKernel.R10821
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,0,3,3,15,5],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10821
