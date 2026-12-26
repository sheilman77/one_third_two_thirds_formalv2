import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027473510106,[],[[45326857636270000,7,5,6],[46731423637300000,32,7,20000,171607,9245,3],[22663428818135000000,32,8,200,1849,9245,3],[30526122340000000,1,0],[30526122340000000,1,1],[30526122340000000,1,2],[30526122340000000,1,3],[30526122340000000,1,4],[30526122340000000,1,5],[30526122340000000,1,6],[30526122340000000,1,7],[30526122340000000,1,8]]⟩
def wire : List Int := (([9,7,-48588786573008,26,0,0,0,5494787746478,0,0,1,1,0,5491735134244,0,1,0,3052612234,2,1,0,5491735134244,0,1,0,3052612234,3,2,1,5488682522010,0,2,2,6105224468,1,6105224468,5,2,1,5488682522010,0,1,1,6105224468,7,3,1,5485629909776] ++ ([0,2,5,9157836702,3,9157836702,15,4,1,6609176344092,0,1,7,-4494185737264,23,4,1,5482577297542,0,1,7,12210448936,31,5,1,6606123731858,0,2,23,-5617732171580,15,15263061170,47,5,1,946838921682,0,1,15,28311687112050,63,6,1,943786309448,0,2,47,18315673404] ++ [31,33974024534460,79,5,1,11138809495485,0,1,15,-22648165756965,95,6,1,11135756883251,0,2,79,18315673404,31,-27177798908358,111,6,1,5476472073075,0,2,79,33974024534460,47,-27177798908358,127,7,1,5473419460841,0,3,111,21368285638,95,39636361956870,63,-31707432059751,151,5,1,4544896212562,0,1])) ++ ([23,4688405424900,159,6,1,5668442646878,0,2,151,-6741278605896,31,5626086509880,191,7,1,6105224468,0,2,159,39636361956870,63,6563767594860,223,7,1,10198075798271,0,2,159,-31707432059751,95,6563767594860,255,8,1,4535738375861,0,3,223,45298699379280,191,-36237065211144,127,7501448679840,335,6,1,6603071119624] ++ ([0,1,79,27214430255166,351,7,1,6600018507390,0,2,335,21368285638,95,31750168631027,367,7,1,940733697214,0,2,335,39636361956870,111,31750168631027,383,8,1,937681084980,0,3,367,24420897872,351,45298699379280,127,36285907006888,479,8,1,5662337422410,0,2,351,7501448679840,223,36285907006888,511,9] ++ [1,0,0,3,479,50961036801690,383,8439129764820,255,40821645382749])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,335,351,367,383,479,511],26,511,-48588786573008,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5494787746478,0,35002480488059,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,335,351,367,383,479,511]⟩] (HAppend.hAppend [⟨1,5491735134244,0,34999427875825,[(0, 3052612234)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,335,351,367,383,479,511]⟩] [⟨2,5491735134244,0,34999427875825,[(0, 3052612234)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,335,351,367,383,479,511]⟩])) (HAppend.hAppend [⟨3,5488682522010,0,34993322651357,[(2, 6105224468),(1, 6105224468)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,335,351,367,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5488682522010,0,34993322651357,[(1, 6105224468)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,335,351,367,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5485629909776,0,34984164814655,[(5, 9157836702),(3, 9157836702)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,335,351,367,383,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,6609176344092,0,39478350551919,[(7, -4494185737264)],[15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5482577297542,0,39504640129345,[(7, 12210448936)],[23,31,63,95,127,151,159,191,223,255,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6606123731858,0,45122372300925,[(23, -5617732171580),(15, 15263061170)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,946838921682,0,11166663439869,[(15, 28311687112050)],[47,63,111,127,191,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,943786309448,0,11148347766465,[(47, 18315673404),(31, 33974024534460)],[63,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,11138809495485,0,74187743828179,[(15, -22648165756965)],[79,95,111,127,223,255,335,351,367,383,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,11135756883251,0,84361398728578,[(79, 18315673404),(31, -27177798908358)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,5476472073075,0,40213719293719,[(79, 33974024534460),(47, -27177798908358)],[111,127,255,367,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,5473419460841,0,44725036771708,[(111, 21368285638),(95, 39636361956870),(63, -31707432059751)],[127,255,383,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨15,4544896212562,0,37479663522579,[(23, 4688405424900)],[151,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5668442646878,0,44220942128475,[(151, -6741278605896),(31, 5626086509880)],[159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,6105224468,0,4584580171605,[(159, 39636361956870),(63, 6563767594860)],[191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨18,10198075798271,0,86120344762029,[(159, -31707432059751),(95, 6563767594860)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,4535738375861,0,40821645382749,[(223, 45298699379280),(191, -36237065211144),(127, 7501448679840)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) (HAppend.hAppend [⟨20,6603071119624,0,48099912619562,[(79, 27214430255166)],[335,351,367,383,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,6600018507390,0,53737829144100,[(335, 21368285638),(95, 31750168631027)],[351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,940733697214,0,8463550662692,[(335, 39636361956870),(111, 31750168631027)],[367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,937681084980,0,8439129764820,[(367, 24420897872),(351, 45298699379280),(127, 36285907006888)],[383,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨24,5662337422410,0,50961036801690,[(351, 7501448679840),(223, 36285907006888)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(479, 50961036801690),(383, 8439129764820),(255, 40821645382749)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,335,351,367,383,479]⟩
def initial : Sparse.Cells := [(25, 135, 400260715531956),(24, 30, -1206214808621895),(23, 45, -387316420160814),(22, 9, -117093777636876),(21, 12, -571506026085117),(20, 3, -145495176416001),(19, 60, -2364098722117875),(18, 18, -1377872492818842),(17, 18, -215987847405300),(16, 9, -439753040429550),(15, 3, -131609565077304),(14, 24, -1113382565236341),(13, 6, -281008698877647),(12, 9, -711826472205273),(11, 3, -227138467181499),(10, 9, -192035972941320),(9, 3, -74258908574454),(8, 6, -321676158593838),(7, 3, -145674781352004),(6, 3, -159193969910604),(5, 3, -145711412698812),(4, 1, -48579628736306),(3, 2, -97159257472612),(2, 1, -48585733960774),(1, 1, -48585733960774),(0, 1, -48588786573008)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,29,[]⟩,⟨5,29,[]⟩,⟨7,24,[]⟩]
def batchB003 : List Choice := [⟨15,18,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨47,19,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,2,[]⟩,⟨127,0,[]⟩,⟨151,3,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨335,2,[]⟩,⟨351,0,[]⟩,⟨367,1,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R10275

namespace NOTTKernel.R10275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10275

namespace NOTTKernel.R10275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10275

namespace NOTTKernel.R10275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10275

namespace NOTTKernel.R10275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10275

namespace NOTTKernel.R10275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10275

namespace NOTTKernel.R10275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R10275

namespace NOTTKernel.R10275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10275
