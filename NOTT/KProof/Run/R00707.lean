import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00707
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,13,45],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017843597010,[],[[227093217283500000,0,4,5],[57067209629000000,4,1,2],[34380629935040000,7,2,3],[1860166368686000000000,5,3,5],[282269743868000000000,5,5,6],[78894831240900000000,25,6,20,157],[25490852870000000,1,0],[25490852870000000,1,1],[25490852870000000,1,2],[25490852870000000,1,3],[25490852870000000,1,4],[25490852870000000,1,5],[25490852870000000,1,6]]⟩
def wire : List Int := (([7,4,-11872615196350,20,0,0,0,1637285150435,0,0,1,1,1,4390977919480,0,1,0,-2753692769045,2,1,1,1022519040249,0,1,0,614766110186,3,2,1,3776211809294,0,2,2,-5507385538090,1,1229532220372,5,2,1,624962451334,0,1,1,7532030936292,7,3,1,10196341148] ++ [0,2,5,1844298330558,3,11298046404438,9,2,1,4106159090325,0,1,1,569637658310,11,3,1,3491392980139,0,2,9,1844298330558,3,854456487465,13,3,1,622413366047,0,2,9,10451237172834,5,7647255861,15,4,1,7647255861,0,3,13,2459064440744,11,13934982897112,7,10196341148,19,3]) ++ ([1,3773662724007,0,1,3,7647255861,23,4,1,7647255861,0,2,19,15064061872584,7,10196341148,27,4,1,3488843894852,0,2,19,1139275316620,11,10196341148,31,5,1,5098170574,0,3,27,17418728621390,23,12745426435,15,12745426435,45,4,1,1915491161710,0,1,13,-2901379009817,47,5] ++ [1,1300725051524,0,2,45,3073830550930,15,-4194456805480,63,6,1,1298175966237,0,2,47,15294511722,31,-7758466773978,109,5,1,617315195473,0,1,45,6490879831185,111,6,1,2549085287,0,2,109,3688596661116,47,7789055797422,127,7,1,0,0,2,111,17843597009,63,9087231763659]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,109,111,127],20,127,-11872615196350,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1637285150435,0,7757133733798,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,109,111,127]⟩] [⟨1,4390977919480,0,10728036024114,[(0, -2753692769045)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,109,111,127]⟩]) (HAppend.hAppend [⟨2,1022519040249,0,7142367623612,[(0, 614766110186)],[2,3,7,11,15,19,23,27,31,47,63,111,127]⟩] [⟨3,3776211809294,0,12649753161702,[(2, -5507385538090),(1, 1229532220372)],[3,7,11,15,19,23,27,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,624962451334,0,3196005087822,[(1, 7532030936292)],[5,7,13,15,23,31,45,47,63,109,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,10196341148,0,1351706757264,[(5, 1844298330558),(3, 11298046404438)],[7,15,23,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4106159090325,0,14251812029694,[(1, 569637658310)],[9,11,13,15,27,31,45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3491392980139,0,15276493313228,[(9, 1844298330558),(3, 854456487465)],[11,15,27,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,622413366047,0,3800574856860,[(9, 10451237172834),(5, 7647255861)],[13,15,31,45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,7647255861,0,1341510416116,[(13, 2459064440744),(11, 13934982897112),(7, 10196341148)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,3773662724007,0,16405572288700,[(3, 7647255861)],[19,23,27,31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,7647255861,0,1341510416116,[(19, 15064061872584),(7, 10196341148)],[23,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3488843894852,0,18747493611071,[(19, 1139275316620),(11, 10196341148)],[27,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,5098170574,0,1328764989681,[(27, 17418728621390),(23, 12745426435),(15, 12745426435)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨14,1915491161710,0,10197320089310,[(13, -2901379009817)],[45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1300725051524,0,7806899394431,[(45, 3073830550930),(15, -4194456805480)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,1298175966237,0,9087231763659,[(47, 15294511722),(31, -7758466773978)],[63,127]⟩] (List.replicate 45 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,617315195473,0,3706440258125,[(45, 6490879831185)],[109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,2549085287,0,17843597009,[(109, 3688596661116),(47, 7789055797422)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(111, 17843597009),(63, 9087231763659)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,109,111]⟩
def initial : Sparse.Cells := [(19, 40, 62799320133493),(18, 12, 20432113821543),(17, 2, -3513061264757),(16, 28, -212289406234610),(15, 10, -61322576210152),(14, 2, -16494820927127),(13, 18, -11467373210074),(12, 5, -68503045571745),(11, 5, -12803899347889),(10, 2, -30146715857555),(9, 8, -17419761941045),(8, 2, -10692062907493),(7, 3, -40665469370874),(6, 1, -14056670307085),(5, 3, -12815896258946),(4, 1, -7094277029103),(3, 2, -30162010369277),(2, 1, -11257849086164),(1, 1, -14626307965395),(0, 1, -11872615196350)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,35,[]⟩,⟨2,15,[]⟩,⟨3,13,[]⟩]
def batchB003 : List Choice := [⟨5,75,[]⟩]
def batchB004 : List Choice := [⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,9,[]⟩,⟨15,3,[]⟩,⟨19,0,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R00707

namespace NOTTKernel.R00707
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00707

namespace NOTTKernel.R00707
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00707

namespace NOTTKernel.R00707
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00707

namespace NOTTKernel.R00707
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00707

namespace NOTTKernel.R00707
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00707

namespace NOTTKernel.R00707
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00707

namespace NOTTKernel.R00707
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB004))
end NOTTKernel.R00707

namespace NOTTKernel.R00707
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,13,45],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00707
