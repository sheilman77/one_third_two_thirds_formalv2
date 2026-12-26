import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,7,31,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005028614567,[],[[393431993524600000,0,4,5],[23411316528620000,7,3,4],[18443097707370000,7,4,5],[365574472380000000,1,6],[12638180656260000000,1,7],[581120281932000000000,5,5,7],[6285768210000000,1,0],[6285768210000000,1,1],[6285768210000000,1,2],[6285768210000000,1,3],[6285768210000000,1,4],[6285768210000000,1,5]]⟩
def wire : List Int := (([8,7,-12071789415395,17,0,0,0,1304146973788,0,0,1,1,0,1303518396967,0,1,0,628576821,2,1,0,1303518396967,0,1,0,628576821,3,2,1,1302889820146,0,2,2,1257153642,1,1257153642,5,2,1,1302889820146,0,1,1,1257153642,7,3,1,2923672991093] ++ [0,2,5,-4862349512841,3,-4862349512841,15,4,1,24489092,0,1,7,11694594008004,23,4,1,2961463102881,0,1,7,-151160447152,31,5,1,37814600880,0,2,23,14618242510005,15,-188950558940,39,4,1,3605113621145,0,1,7,1208557415038,47,5,1,681465119144,0,2,39,14618242510005]) ++ ([15,527116784986,55,5,1,3642903732933,0,2,39,-188950558940,23,-3407203150260,63,6,1,719255230932,0,3,55,17541891012006,47,-226740670728,31,-4088643780312,95,6,1,1257153642,0,1,31,219344683428,127,7,1,682697783694,0,2,95,-4770084410364,63,255902130666,191,7,1,36557447238,0,1] ++ [63,4778884485858,255,8,1,0,0,2,191,292459577904,127,5461582269552]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,39,47,55,63,95,127,191,255],17,255,-12071789415395,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1304146973788,0,7556022209302,[],[0,1,2,3,5,7,15,23,31,39,47,55,63,95,127,191,255]⟩] (HAppend.hAppend [⟨1,1303518396967,0,7555393632481,[(0, 628576821)],[1,3,5,7,15,23,31,39,47,55,63,95,127,191,255]⟩] [⟨2,1303518396967,0,7555393632481,[(0, 628576821)],[2,3,7,15,23,31,39,47,55,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1302889820146,0,7554136478839,[(2, 1257153642),(1, 1257153642)],[3,7,15,23,31,39,47,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1302889820146,0,7554136478839,[(1, 1257153642)],[5,7,15,23,31,39,47,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2923672991093,0,12416485991680,[(5, -4862349512841),(3, -4862349512841)],[7,15,23,31,39,47,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,24489092,0,721891983676,[(7, 11694594008004)],[15,31,47,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2961463102881,0,15529085052621,[(7, -151160447152)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,37814600880,0,910842542616,[(23, 14618242510005),(15, -188950558940)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3605113621145,0,19462845903039,[(7, 1208557415038)],[39,47,55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,681465119144,0,4844603393034,[(39, 14618242510005),(15, 527116784986)],[47,63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3642903732933,0,22613235075768,[(39, -188950558940),(23, -3407203150260)],[55,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,719255230932,0,5071344063762,[(55, 17541891012006),(47, -226740670728),(31, -4088643780312)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,1257153642,0,691497859188,[(31, 219344683428)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,682697783694,0,5461582269552,[(95, -4770084410364),(63, 255902130666)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,36557447238,0,292459577904,[(63, 4778884485858)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,0,0,[(191, 292459577904),(127, 5461582269552)],[255]⟩])))))).toArray,[3,5,7,15,23,31,39,47,55,63,95,127,191]⟩
def initial : Sparse.Cells := [(16, 42, 34040465500029),(15, 18, 15045841017234),(14, 24, -117347622388725),(13, 6, -22359274550319),(12, 18, -70974079728210),(11, 6, -109209789410580),(10, 6, -17447987032539),(9, 3, -47171087348205),(8, 6, -23675342650887),(7, 3, -51250240934775),(6, 3, -15712977569307),(5, 3, -50796759593319),(4, 1, -12069903684932),(3, 2, -24139807369864),(2, 1, -12071160838574),(1, 1, -12071160838574),(0, 1, -12071789415395)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,30,[]⟩,⟨5,30,[]⟩,⟨7,23,[]⟩]
def batchB003 : List Choice := [⟨15,14,[]⟩,⟨23,8,[]⟩,⟨31,5,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R10178

namespace NOTTKernel.R10178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10178

namespace NOTTKernel.R10178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10178

namespace NOTTKernel.R10178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10178

namespace NOTTKernel.R10178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10178

namespace NOTTKernel.R10178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10178

namespace NOTTKernel.R10178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R10178

namespace NOTTKernel.R10178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,7,31,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10178
