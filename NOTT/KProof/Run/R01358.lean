import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01358
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001349419631,[],[[607624414078900000,0,1,2],[195596073336100000,0,2,3],[98508033531400000,0,3,4],[83919530211800000,0,4,5],[57431343860000000,1,3],[1308291306790000000,1,5],[73970298960000,7,4,5],[2249032720000000,1,0],[2249032720000000,1,1],[2249032720000000,1,2],[2249032720000000,1,4]]⟩
def wire : List Int := (([6,5,-4284026248105,18,0,0,0,137471878152,0,0,1,1,0,137246974880,0,1,0,224903272,2,1,0,137246974880,0,1,0,224903272,3,2,0,137022071608,0,2,2,449806544,1,449806544,5,2,1,138860603389,0,1,1,6073016883771,7,3,1,138635700117] ++ [0,2,5,674709816,3,-4840885527,9,2,1,131503840494,0,1,1,1967447002133,11,3,1,131278937222,0,2,9,674709816,3,1973190136519,13,3,1,133117469003,0,2,9,6071403255262,5,17229403158,15,4,1,132892565731,0,3,13,899613088,11,-6454514036,7,22972537544,23,4]) ++ ([1,129175235169,0,1,7,1022922195106,31,5,1,123432100783,0,2,23,28715671930,15,47302324740,37,3,1,15428502606,0,1,5,1209491604467,39,4,1,15203599334,0,2,37,899613088,7,1332923705250,45,4,1,9685368220,0,2,37,22972537544,13,1332923705250,47,5,1,9460464948] ++ [0,3,45,1124516360,39,28715671930,15,1456355806033,55,5,1,5743134386,0,2,39,1032382660054,23,617160503915,63,6,1,0,0,3,55,34458806316,47,56762789688,31,740592604698]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63],18,63,-4284026248105,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,137471878152,0,806701291271,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63]⟩] [⟨1,137246974880,0,806476387999,[(0, 224903272)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63]⟩]) (HAppend.hAppend [⟨2,137246974880,0,806476387999,[(0, 224903272)],[2,3,7,11,15,23,31,39,47,55,63]⟩] [⟨3,137022071608,0,806026581455,[(2, 449806544),(1, 449806544)],[3,7,11,15,23,31,39,47,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,138860603389,0,806023945684,[(1, 6073016883771)],[5,7,13,15,23,31,37,39,45,47,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,138635700117,0,810867466982,[(5, 674709816),(3, -4840885527)],[7,15,23,31,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,131503840494,0,782115125218,[(1, 1967447002133)],[9,11,13,15,31,45,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,131278937222,0,781440415402,[(9, 674709816),(3, 1973190136519)],[11,15,31,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,133117469003,0,788794542526,[(9, 6071403255262),(5, 17229403158)],[13,15,31,45,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,132892565731,0,787894929438,[(13, 899613088),(11, -6454514036),(7, 22972537544)],[15,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,129175235169,0,651619310231,[(7, 1022922195106)],[23,31,55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,123432100783,0,740592604698,[(23, 28715671930),(15, 47302324740)],[31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,15428502606,0,80859843592,[(5, 1209491604467)],[37,39,45,47,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,15203599334,0,85478461618,[(37, 899613088),(7, 1332923705250)],[39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,9685368220,0,57887306048,[(37, 22972537544),(13, 1332923705250)],[45,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,9460464948,0,56762789688,[(45, 1124516360),(39, 28715671930),(15, 1456355806033)],[47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5743134386,0,34458806316,[(39, 1032382660054),(23, 617160503915)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,0,0,0,[(55, 34458806316),(47, 56762789688),(31, 740592604698)],[63]⟩])))))).toArray,[5,7,9,11,13,15,23,31,37,39,45,47,55]⟩
def initial : Sparse.Cells := [(17, 33, 15471864289774),(16, 7, 2475167411766),(15, 15, 15120337020592),(14, 3, 11249020946107),(13, 4, 211883273365),(12, 1, 2998707143405),(11, 11, -11362812283794),(10, 3, -3717728013560),(9, 8, -8109649883944),(8, 2, 5561493854658),(7, 3, -6936002436424),(6, 1, -2316354342700),(5, 3, -6786494598878),(4, 1, 1789215538938),(3, 2, -8566703076578),(2, 1, -4283801344833),(1, 1, -4283801344833),(0, 1, -4284026248105)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,2,[]⟩,⟨7,77,(steps [(8,51,0,1631184627416572902782954882175753676845784649)])⟩,⟨9,8,[]⟩]
def batchB003 : List Choice := [⟨11,29,[1,2,3,9,10,15,16,21,22,27,28]⟩,⟨13,0,[]⟩,⟨15,3,[2]⟩,⟨23,10,[1,2,3,5,9]⟩,⟨31,2,[1]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R01358

namespace NOTTKernel.R01358
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01358

namespace NOTTKernel.R01358
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01358

namespace NOTTKernel.R01358
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01358

namespace NOTTKernel.R01358
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01358

namespace NOTTKernel.R01358
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01358

namespace NOTTKernel.R01358
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R01358

namespace NOTTKernel.R01358
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01358
