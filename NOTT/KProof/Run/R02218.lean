import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,3,27],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001490862836,[],[[464510803464000000,0,2,3],[425692017306800000,0,3,4],[63317423596700000,0,5,6],[4650105367310000000,1,6],[2129804050000000,1,0],[2129804050000000,1,1],[2129804050000000,1,2],[2129804050000000,1,3],[2129804050000000,1,4],[2129804050000000,1,5]]⟩
def wire : List Int := (([7,2,-7075595661137,26,0,0,0,466288419161,0,0,1,1,0,466075438756,0,1,0,212980405,2,1,1,466075438756,0,1,0,212980405,3,2,1,465862458351,0,2,2,425960810,1,425960810,5,2,1,465862458351,0,1,1,425960810,7,3,1,465649477946] ++ ([0,2,5,638941215,3,638941215,9,2,1,465862458351,0,1,1,4645533995450,11,3,1,465649477946,0,2,9,638941215,3,4645746975855,13,3,1,465649477946,0,2,9,638941215,5,638941215,15,4,1,465436497541,0,3,13,851921620,11,851921620,7,851921620,19,3] ++ [1,465649477946,0,1,3,4257559114283,23,4,1,465436497541,0,2,19,851921620,7,4257772094688,27,4,1,465436497541,0,2,19,4645959956260,11,851921620,31,5,1,465223517136,0,3,27,1064902025,23,1064902025,15,1064902025,35,3,1,465649477946,0,1,3,638941215,39,4])) ++ ([1,465436497541,0,2,35,851921620,7,851921620,43,4,1,465436497541,0,2,35,4645959956260,11,851921620,47,5,1,465223517136,0,3,43,1064902025,39,1064902025,15,1064902025,51,4,1,465436497541,0,2,35,4257772094688,19,851921620,55,5,1,465223517136,0,3,51,1064902025] ++ ([39,4257985075093,23,1064902025,59,5,1,465223517136,0,3,51,4646172936665,43,1064902025,27,1064902025,63,6,1,465010536731,0,4,59,1277882430,55,1277882430,47,1277882430,31,1277882430,91,5,1,425960810,0,1,27,2958226919622,95,6,1,212980405,0,2,91,1277882430,31,3423237456353] ++ [123,6,1,212980405,0,2,91,1277882430,59,2790063220386,127,7,1,0,0,3,123,1490862835,95,1490862835,63,3255073757117])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,91,95,123,127],26,127,-7075595661137,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,466288419161,0,3259546345622,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,91,95,123,127]⟩] (HAppend.hAppend [⟨1,466075438756,0,3259333365217,[(0, 212980405)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,91,95,123,127]⟩] [⟨2,466075438756,0,3259333365217,[(0, 212980405)],[2,3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,91,95,123,127]⟩])) (HAppend.hAppend [⟨3,465862458351,0,3258907404407,[(2, 425960810),(1, 425960810)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,465862458351,0,3258907404407,[(1, 425960810)],[5,7,13,15,23,31,39,47,55,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,465649477946,0,3258268463192,[(5, 638941215),(3, 638941215)],[7,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,465862458351,0,2794109848081,[(1, 4645533995450)],[9,11,13,15,27,31,43,47,59,63,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,465649477946,0,2793470906866,[(9, 638941215),(3, 4645746975855)],[11,15,27,31,43,47,59,63,91,95,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,465649477946,0,3258268463192,[(9, 638941215),(5, 638941215)],[13,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,465436497541,0,3257416541572,[(13, 851921620),(11, 851921620),(7, 851921620)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,465649477946,0,3258268463192,[(3, 4257559114283)],[19,23,27,31,51,55,59,63,91,95,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,465436497541,0,3257416541572,[(19, 851921620),(7, 4257772094688)],[23,31,55,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,465436497541,0,2792618985246,[(19, 4645959956260),(11, 851921620)],[27,31,59,63,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,465223517136,0,3256351639547,[(27, 1064902025),(23, 1064902025),(15, 1064902025)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,465649477946,0,3258268463192,[(3, 638941215)],[35,39,43,47,51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,465436497541,0,3257416541572,[(35, 851921620),(7, 851921620)],[39,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,465436497541,0,2792618985246,[(35, 4645959956260),(11, 851921620)],[43,47,59,63,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,465223517136,0,3256351639547,[(43, 1064902025),(39, 1064902025),(15, 1064902025)],[47,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,465436497541,0,3257416541572,[(35, 4257772094688),(19, 851921620)],[51,55,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,465223517136,0,3256351639547,[(51, 1064902025),(39, 4257985075093),(23, 1064902025)],[55,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,465223517136,0,2791554083221,[(51, 4646172936665),(43, 1064902025),(27, 1064902025)],[59,63,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,465010536731,0,3255073757117,[(59, 1277882430),(55, 1277882430),(47, 1277882430),(31, 1277882430)],[63,127]⟩] (HAppend.hAppend (List.replicate 27 (default : Site)) [⟨22,425960810,0,2768745265,[(27, 2958226919622)],[91,95,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,212980405,0,1490862835,[(91, 1277882430),(31, 3423237456353)],[95,127]⟩] (List.replicate 27 (default : Site)))) (HAppend.hAppend [⟨24,212980405,0,1490862835,[(91, 1277882430),(59, 2790063220386)],[123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,0,0,0,[(123, 1490862835),(95, 1490862835),(63, 3255073757117)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,91,95,123]⟩
def initial : Sparse.Cells := [(25, 106, 78294688100126),(24, 19, 41789880482065),(23, 23, 17089045790635),(22, 5, 11163185832011),(21, 64, -188971574867132),(20, 14, -8440579847500),(19, 14, -39416730947916),(18, 4, -11266182736076),(17, 18, -85497244879356),(16, 5, -12141789112235),(15, 5, -35367329285435),(14, 2, -14148635557414),(13, 18, -55698803667880),(12, 5, -3627948766099),(11, 5, -14082728420095),(10, 2, -5634795211278),(9, 8, -38007294718136),(8, 2, -9503527522774),(7, 3, -7287629232201),(6, 1, -2429848685282),(5, 3, -21222953336121),(4, 1, -7074956719922),(3, 2, -14149913439844),(2, 1, -7075382680732),(1, 1, -7075382680732),(0, 1, -7075595661137)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,43,[]⟩,⟨3,24,[]⟩]
def batchB002 : List Choice := [⟨5,43,[25]⟩,⟨7,10,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨35,8,[]⟩,⟨39,4,[]⟩,⟨43,2,[]⟩]
def batchB015 : List Choice := [⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB015))⟩
end NOTTKernel.R02218

namespace NOTTKernel.R02218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02218

namespace NOTTKernel.R02218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02218

namespace NOTTKernel.R02218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02218

namespace NOTTKernel.R02218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02218

namespace NOTTKernel.R02218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02218

namespace NOTTKernel.R02218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02218

namespace NOTTKernel.R02218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB015))
end NOTTKernel.R02218

namespace NOTTKernel.R02218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,3,27],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02218
