import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,2,27],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001653862973,[],[[469592693022400000,0,2,3],[422241540760200000,0,3,4],[59899127840700000,0,5,6],[4829026499060000000,1,6],[2362661390000000,1,0],[2362661390000000,1,1],[2362661390000000,1,2],[2362661390000000,1,3],[2362661390000000,1,4],[2362661390000000,1,5]]⟩
def wire : List Int := (([7,2,-7219889911567,27,0,0,0,484320246740,0,0,1,1,0,484083980601,0,1,0,236266139,2,1,1,484083980601,0,1,0,236266139,3,2,1,483847714462,0,2,2,472532278,1,472532278,5,2,1,483847714462,0,1,1,472532278,7,3,1,483611448323] ++ ([0,2,5,708798417,3,708798417,9,2,1,483847714462,0,1,1,4696399462502,11,3,1,483611448323,0,2,9,708798417,3,4696635728641,13,3,1,483611448323,0,2,9,708798417,5,708798417,15,4,1,483375182184,0,3,13,945064556,11,945064556,7,945064556,19,3] ++ [1,483611448323,0,1,3,4223124206019,23,4,1,483375182184,0,2,19,945064556,7,4223360472158,27,4,1,483375182184,0,2,19,4696871994780,11,945064556,31,5,1,483138916045,0,3,27,1181330695,23,1181330695,15,1181330695,34,2,1,483847714462,0,1,2,472532278,35,3])) ++ ([1,483611448323,0,2,34,708798417,3,708798417,39,4,1,483375182184,0,2,35,945064556,7,945064556,43,4,1,483375182184,0,2,35,4696871994780,11,945064556,47,5,1,483138916045,0,3,43,1181330695,39,1181330695,15,1181330695,51,4,1,483375182184,0,2,35,4223360472158] ++ ([19,945064556,55,5,1,483138916045,0,3,51,1181330695,39,4223596738297,23,1181330695,59,5,1,483138916045,0,3,51,4697108260919,43,1181330695,27,1181330695,63,6,1,482902649906,0,4,59,1417596834,55,1417596834,47,1417596834,31,1417596834,91,5,1,472532278,0,1,27,3013504527937] ++ [95,6,1,236266139,0,2,91,1417596834,31,3496407177843,123,6,1,236266139,0,2,91,1417596834,59,2897415899436,127,7,1,0,0,3,123,1653862973,95,1653862973,63,3380318549342])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,91,95,123,127],27,127,-7219889911567,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,484320246740,0,3385280138261,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,91,95,123,127]⟩] (HAppend.hAppend [⟨1,484083980601,0,3385043872122,[(0, 236266139)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,91,95,123,127]⟩] [⟨2,484083980601,0,3385043872122,[(0, 236266139)],[2,3,7,11,15,19,23,27,31,34,35,39,43,47,51,55,59,63,91,95,123,127]⟩])) (HAppend.hAppend [⟨3,483847714462,0,3384571339844,[(2, 472532278),(1, 472532278)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,483847714462,0,3384571339844,[(1, 472532278)],[5,7,13,15,23,31,39,47,55,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,483611448323,0,3383862541427,[(5, 708798417),(3, 708798417)],[7,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,483847714462,0,2901904956077,[(1, 4696399462502)],[9,11,13,15,27,31,43,47,59,63,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,483611448323,0,2901196157660,[(9, 708798417),(3, 4696635728641)],[11,15,27,31,43,47,59,63,91,95,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,483611448323,0,3383862541427,[(9, 708798417),(5, 708798417)],[13,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,483375182184,0,3382917476871,[(13, 945064556),(11, 945064556),(7, 945064556)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,483611448323,0,3383862541427,[(3, 4223124206019)],[19,23,27,31,51,55,59,63,91,95,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,483375182184,0,3382917476871,[(19, 945064556),(7, 4223360472158)],[23,31,55,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,483375182184,0,2900251093104,[(19, 4696871994780),(11, 945064556)],[27,31,59,63,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,483138916045,0,3381736146176,[(27, 1181330695),(23, 1181330695),(15, 1181330695)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨14,483847714462,0,3384571339844,[(2, 472532278)],[34,35,39,43,47,51,55,59,63,123,127]⟩] [⟨15,483611448323,0,3383862541427,[(34, 708798417),(3, 708798417)],[35,39,43,47,51,55,59,63,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,483375182184,0,3382917476871,[(35, 945064556),(7, 945064556)],[39,47,55,63,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,483375182184,0,2900251093104,[(35, 4696871994780),(11, 945064556)],[43,47,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,483138916045,0,3381736146176,[(43, 1181330695),(39, 1181330695),(15, 1181330695)],[47,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,483375182184,0,3382917476871,[(35, 4223360472158),(19, 945064556)],[51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,483138916045,0,3381736146176,[(51, 1181330695),(39, 4223596738297),(23, 1181330695)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,483138916045,0,2899069762409,[(51, 4697108260919),(43, 1181330695),(27, 1181330695)],[59,63,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,482902649906,0,3380318549342,[(59, 1417596834),(55, 1417596834),(47, 1417596834),(31, 1417596834)],[63,127]⟩] (List.replicate 27 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,472532278,0,3071459807,[(27, 3013504527937)],[91,95,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,236266139,0,1653862973,[(91, 1417596834),(31, 3496407177843)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 27 (default : Site)) [⟨25,236266139,0,1653862973,[(91, 1417596834),(59, 2897415899436)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,0,0,0,[(123, 1653862973),(95, 1653862973),(63, 3380318549342)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,91,95,123]⟩
def initial : Sparse.Cells := [(26, 114, 84953081595670),(25, 21, 46500298255356),(24, 23, 15772792715022),(23, 5, 10904351855124),(22, 70, -214015077799460),(21, 16, -10769795974914),(20, 16, -47902888190080),(19, 5, -14975559212875),(18, 20, -97367649087400),(17, 6, -15129601919718),(16, 6, -43305163501062),(15, 3, -21655416944199),(14, 1, -7219181113150),(13, 18, -58073976325446),(12, 5, -4163170784561),(11, 5, -14975559212875),(10, 2, -5992113814262),(9, 8, -38956510280520),(8, 2, -9741017699242),(7, 3, -7567636153527),(6, 1, -2523254182926),(5, 3, -21655416944199),(4, 1, -7219181113150),(3, 2, -14438362226300),(2, 1, -7219653645428),(1, 1, -7219653645428),(0, 1, -7219889911567)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,54,[]⟩,⟨3,24,[]⟩]
def batchB002 : List Choice := [⟨5,32,[15,21]⟩,⟨7,10,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,12,[]⟩,⟨35,8,[]⟩,⟨39,4,[]⟩]
def batchB015 : List Choice := [⟨43,2,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB015))⟩
end NOTTKernel.R02197

namespace NOTTKernel.R02197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02197

namespace NOTTKernel.R02197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02197

namespace NOTTKernel.R02197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02197

namespace NOTTKernel.R02197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02197

namespace NOTTKernel.R02197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02197

namespace NOTTKernel.R02197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02197

namespace NOTTKernel.R02197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB015))
end NOTTKernel.R02197

namespace NOTTKernel.R02197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,2,27],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02197
