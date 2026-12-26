import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,15,63,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003982446261,[],[[757731644183900000,0,5,6],[152520100237700000,0,7,8],[897482555784000000,27,9418],[4424940290000000,1,0],[4424940290000000,1,1],[4424940290000000,1,2],[4424940290000000,1,3],[4424940290000000,1,4],[4424940290000000,1,5],[4424940290000000,1,6],[4424940290000000,1,7],[4424940290000000,1,8]]⟩
def wire : List Int := (([9,6,-11515329149733,21,0,0,0,901465002045,-5384895334704,0,1,1,0,901022508016,-5384895334704,1,0,442494029,2,1,1,901022508016,0,1,0,442494029,3,2,1,900580013987,0,2,2,884988058,1,884988058,5,2,1,900580013987,-5384895334704,1,1,884988058,7,3,1,900137519958] ++ [0,2,5,1327482087,3,1327482087,9,2,1,900580013987,-5384895334704,1,1,884988058,11,3,1,900137519958,0,2,9,1327482087,3,1327482087,13,3,1,900137519958,-5384895334704,2,9,1327482087,5,1327482087,15,4,1,899695025929,0,3,13,1769976116,11,1769976116,7,1769976116,23,4]) ++ ([1,899695025929,0,1,7,1769976116,31,5,1,899252531900,0,2,23,2212470145,15,2212470145,55,5,1,899252531900,0,1,23,2212470145,63,6,1,898810037871,0,2,55,2654964174,31,2654964174,79,5,1,899252531900,0,1,15,7579528911984,95,6,1,898810037871,0,2] ++ ([79,2654964174,31,7579971406013,127,7,1,898367543842,0,2,95,3097458203,63,3097458203,191,7,1,898367543842,0,1,63,3097458203,255,8,1,897925049813,0,2,191,3539952232,127,3539952232,383,8,1,442494029,0,1,127,8708601400881,511,9,1,0,0,2,383,3982446261] ++ [255,8081325448317])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,383,511],21,511,-11515329149733,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,901465002045,-5384895334704,8097255233361,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,383,511]⟩] [⟨1,901022508016,-5384895334704,8096812739332,[(0, 442494029)],[1,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,383,511]⟩]) (HAppend.hAppend [⟨2,901022508016,0,8096812739332,[(0, 442494029)],[2,3,7,11,15,23,31,55,63,79,95,127,191,255,383,511]⟩] [⟨3,900580013987,0,8095927751274,[(2, 884988058),(1, 884988058)],[3,7,11,15,23,31,55,63,79,95,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,900580013987,-5384895334704,8095927751274,[(1, 884988058)],[5,7,13,15,23,31,55,63,79,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,900137519958,0,8094600269187,[(5, 1327482087),(3, 1327482087)],[7,15,23,31,55,63,79,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,900580013987,-5384895334704,8095927751274,[(1, 884988058)],[9,11,13,15,31,63,79,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,900137519958,0,8094600269187,[(9, 1327482087),(3, 1327482087)],[11,15,31,63,79,95,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,900137519958,-5384895334704,8094600269187,[(9, 1327482087),(5, 1327482087)],[13,15,31,63,79,95,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,899695025929,0,8092830293071,[(13, 1769976116),(11, 1769976116),(7, 1769976116)],[15,31,63,79,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,899695025929,0,8092830293071,[(7, 1769976116)],[23,31,55,63,95,127,191,255,383,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,899252531900,0,8090617822926,[(23, 2212470145),(15, 2212470145)],[31,63,95,127,191,255,383,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨12,899252531900,0,8090617822926,[(23, 2212470145)],[55,63,127,191,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,898810037871,0,8087962858752,[(55, 2654964174),(31, 2654964174)],[63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,899252531900,0,8090617822926,[(15, 7579528911984)],[79,95,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,898810037871,0,8087962858752,[(79, 2654964174),(31, 7579971406013)],[95,127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,898367543842,0,8084865400549,[(95, 3097458203),(63, 3097458203)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,898367543842,0,8084865400549,[(63, 3097458203)],[191,255,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,897925049813,0,8081325448317,[(191, 3539952232),(127, 3539952232)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨19,442494029,0,3982446261,[(127, 8708601400881)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(383, 3982446261),(255, 8081325448317)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,383]⟩
def initial : Sparse.Cells := [(20, 80, 35206820217691),(19, 33, 51755861165621),(18, 47, -396502757745442),(17, 14, -161041150436894),(16, 33, -235627985063452),(15, 19, -74645686332415),(14, 8, -31451002379672),(13, 14, -161084514851736),(12, 3, -34526075217894),(11, 11, -126595609132278),(10, 3, -34532712628329),(9, 8, -92087233675544),(8, 2, -33795139040526),(7, 3, -34538022556677),(6, 1, -16898897002350),(5, 3, -34538022556677),(4, 1, -16898897002350),(3, 2, -23028003335292),(2, 1, -11514886655704),(1, 1, -16899781990408),(0, 1, -16900224484437)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,58,[]⟩]
def batchB001 : List Choice := [⟨3,47,[]⟩]
def batchB002 : List Choice := [⟨5,88,[]⟩]
def batchB003 : List Choice := [⟨7,31,[]⟩]
def batchB004 : List Choice := [⟨9,69,[]⟩,⟨11,19,[]⟩]
def batchB006 : List Choice := [⟨13,19,[]⟩,⟨15,13,[]⟩,⟨23,18,[]⟩,⟨31,8,[]⟩,⟨55,8,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB006)))⟩
end NOTTKernel.R06432

namespace NOTTKernel.R06432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06432

namespace NOTTKernel.R06432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06432

namespace NOTTKernel.R06432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06432

namespace NOTTKernel.R06432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06432

namespace NOTTKernel.R06432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06432

namespace NOTTKernel.R06432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06432

namespace NOTTKernel.R06432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06432

namespace NOTTKernel.R06432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06432

namespace NOTTKernel.R06432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06432

namespace NOTTKernel.R06432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB006)))
end NOTTKernel.R06432

namespace NOTTKernel.R06432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,15,63,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06432
