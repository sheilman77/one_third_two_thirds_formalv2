import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨648000000000,6480542487750840,[1,1,1,2,1,3,3,3,3,6,9,3,6,9,24],[[178311816506376000000,0,4,5],[189048602506550400000,0,5,6],[1326624083683200000,2,1,2],[16897799713680000000,1,5],[1822355216958240000000,1,6],[15118612542547200000,31],[27453730982241600000000,29,7],[774982501200000000,1,0],[774982501200000000,1,1],[774982501200000000,1,2],[774982501200000000,1,3],[774982501200000000,1,4],[1,34,3,1,680337564414624000000000],[1,34,5,1,1360675128829248000000000],[1,33,7,1,82361192946724800000000],[1,34,7,1,384352233751382400000000],[1,33,15,1,82361192946724800000000],[1,34,15,0,27453730982241600000000],[1,33,31,1,82361192946724800000000],[1,34,31,0,27453730982241600000000],[1,33,39,1,82361192946724800000000],[1,34,39,0,27453730982241600000000],[1,33,47,1,164722385893449600000000],[1,34,47,0,27453730982241600000000],[1,33,63,1,247083578840174400000000],[1,34,63,0,27453730982241600000000],[1,33,79,1,82361192946724800000000],[1,34,79,0,27453730982241600000000],[1,33,95,1,164722385893449600000000],[1,34,95,0,27453730982241600000000],[1,33,111,1,247083578840174400000000],[1,34,111,0,27453730982241600000000],[1,33,127,1,658889543573798400000000],[1,34,127,0,27453730982241600000000]]⟩
def wire : List Int := ([7,7,-4191549079831,15,0,0,0,284433322404,0,0,1,1,0,284313726339,0,1,0,119596065,2,1,0,243368538571,0,1,0,41064783833,3,2,1,243248942506,-1049903648788,2,2,239192130,1,82129567666,5,2,1,325139318042,-2099807297576,1,1,-81651183406,7,3,1,284074534209] ++ ([-593136163197,2,5,123194351499,3,-122476775109,15,4,1,283954938144,42366868799,1,7,478384260,31,5,1,283835342079,42366868799,1,15,597980325,39,4,1,281466849068,42366868799,1,7,2762156303934,47,5,1,281347253003,42366868799,2,39,597980325,15,2764763989075,63,6,1,281227656938,42366868799,2,47,717576390] ++ [31,15646110846,79,5,1,2727281206,42366868799,1,15,4323554990038,95,6,1,2607685141,42366868799,2,79,717576390,31,4604782646976,111,6,1,119596065,42366868799,2,79,2767371674216,47,1687365941628,127,7,1,0,42366868799,3,111,837172455,95,18253795987,63,1968593598566]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,79,95,111,127],15,127,-4191549079831,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,284433322404,0,1904143274851,[],[0,1,2,3,5,7,15,31,39,47,63,79,95,111,127]⟩] (HAppend.hAppend [⟨1,284313726339,0,1944968866554,[(0, 119596065)],[1,3,5,7,15,31,39,47,63,79,95,111,127]⟩] [⟨2,243368538571,0,1863078491018,[(0, 41064783833)],[2,3,7,15,31,39,47,63,79,95,111,127]⟩])) (HAppend.hAppend [⟨3,243248942506,-1049903648788,1862839298888,[(2, 239192130),(1, 82129567666)],[3,7,15,31,39,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,325139318042,-2099807297576,2108510425496,[(1, -81651183406)],[5,7,15,31,39,47,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,284074534209,-593136163197,1985316073997,[(5, 123194351499),(3, -122476775109)],[7,15,31,39,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,283954938144,42366868799,1984837689737,[(7, 478384260)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,283835342079,42366868799,1984239709412,[(15, 597980325)],[31,63,95,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,281466849068,42366868799,1688801094408,[(7, 2762156303934)],[39,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,281347253003,42366868799,1688203114083,[(39, 597980325),(15, 2764763989075)],[47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,281227656938,42366868799,1968593598566,[(47, 717576390),(31, 15646110846)],[63,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,2727281206,42366868799,18971372377,[(15, 4323554990038)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,2607685141,42366868799,18253795987,[(79, 717576390),(31, 4604782646976)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,119596065,42366868799,837172455,[(79, 2767371674216),(47, 1687365941628)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,0,42366868799,0,[(111, 837172455),(95, 18253795987),(63, 1968593598566)],[127]⟩])))))).toArray,[3,5,7,15,31,39,47,63,79,95,111]⟩
def initial : Sparse.Cells := [(14, 24, 9028818991669),(13, 9, 10400547929706),(12, 6, 1737261327823),(11, 3, 444815843432),(10, 9, -20943389980971),(9, 6, -8470578586142),(8, 3, -4240815367660),(7, 3, -12524055185707),(6, 3, -12525849126682),(5, 3, -14433793375450),(4, 1, -6372887964748),(3, 2, -10359352317544),(2, 1, -4150484295998),(1, 1, -4191429483766),(0, 1, -4191549079831)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,69,[1,28,32,56,57,59,61,65]⟩]
def batchB001 : List Choice := [⟨5,89,[1,34,38,42,44,45,46,47,48,49,50,51,52,73,74,76,78,82,84,85,86]⟩]
def batchB002 : List Choice := [⟨7,21,[13,17]⟩,⟨15,8,[4]⟩,⟨31,6,[1,3,5]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R10525

namespace NOTTKernel.R10525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10525

namespace NOTTKernel.R10525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10525

namespace NOTTKernel.R10525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10525

namespace NOTTKernel.R10525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10525

namespace NOTTKernel.R10525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10525

namespace NOTTKernel.R10525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10525

namespace NOTTKernel.R10525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R10525

namespace NOTTKernel.R10525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10525
