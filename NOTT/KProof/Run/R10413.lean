import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10413
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,31,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039047617566,[],[[334658685658300000,4,6,7],[32538933061550000,7,7,8],[6799039674524000000,32,8,500,4721,9442,3],[43386241740000000,1,0],[43386241740000000,1,1],[43386241740000000,1,2],[43386241740000000,1,3],[43386241740000000,1,4],[43386241740000000,1,5],[43386241740000000,1,6],[43386241740000000,1,7],[43386241740000000,1,8]]⟩
def wire : List Int := (([9,7,-28605515026372,27,0,0,0,3438567454826,0,0,1,1,0,3434228830652,0,1,0,4338624174,2,1,0,3434228830652,0,1,0,4338624174,3,2,1,3429890206478,0,2,2,8677248348,1,8677248348,5,2,1,3429890206478,0,1,1,8677248348,7,3,1,4234306763549] ++ ([0,2,5,-2413249671213,3,-2413249671213,15,4,1,4229968139375,0,1,7,17354496696,23,4,1,4229968139375,0,1,7,17354496696,31,5,1,4469261038361,0,2,23,-1196464494930,15,-1196464494930,47,5,1,4469261038361,0,1,15,-1196464494930,63,6,1,4708553937347,0,2,47,-1435757393916] ++ [31,-1435757393916,111,6,1,874704034445,0,1,47,21567342023496,127,7,1,1113996933431,0,2,111,-1675050292902,63,25161899027412,159,6,1,3505229260211,0,1,31,5784190668900,191,7,1,3744522159197,0,2,159,-1675050292902,63,6748222447050,255,8,1,149965155281,0,2,191,28756456031328,127,7712254225200])) ++ ([263,4,1,4084341608268,0,1,7,599860621124,271,5,1,4080002984094,0,2,263,21693120870,15,749825776405,279,5,1,4080002984094,0,2,263,21693120870,23,749825776405,287,6,1,4319295883080,0,3,279,-1435757393916,271,-1435757393916,31,899790931686,303,6,1,4319295883080,0,2,271,-1435757393916] ++ ([47,899790931686,319,7,1,4558588782066,0,3,303,-1675050292902,287,-1675050292902,63,1049756086967,367,7,1,724738879164,0,2,303,25161899027412,111,1049756086967,383,8,1,964031778150,0,3,367,-1914343191888,319,28756456031328,127,1199721242248,415,7,1,3355264104930,0,2,287,6748222447050,159,1049756086967,447,8] ++ [1,3594557003916,0,3,415,-1914343191888,319,7712254225200,191,1199721242248,511,9,1,0,0,3,447,32351013035244,383,8676286003350,255,1349686397529])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,159,191,255,263,271,279,287,303,319,367,383,415,447,511],27,511,-28605515026372,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3438567454826,0,25374888556398,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,159,191,255,263,271,279,287,303,319,367,383,415,447,511]⟩] (HAppend.hAppend [⟨1,3434228830652,0,25370549932224,[(0, 4338624174)],[1,3,5,7,15,23,31,47,63,111,127,159,191,255,263,271,279,287,303,319,367,383,415,447,511]⟩] [⟨2,3434228830652,0,25370549932224,[(0, 4338624174)],[2,3,7,15,23,31,47,63,111,127,159,191,255,263,271,279,287,303,319,367,383,415,447,511]⟩])) (HAppend.hAppend [⟨3,3429890206478,0,25361872683876,[(2, 8677248348),(1, 8677248348)],[3,7,15,23,31,47,63,111,127,159,191,255,263,271,279,287,303,319,367,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3429890206478,0,25361872683876,[(1, 8677248348)],[5,7,15,23,31,47,63,111,127,159,191,255,263,271,279,287,303,319,367,383,415,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4234306763549,0,27775122355089,[(5, -2413249671213),(3, -2413249671213)],[7,15,23,31,47,63,111,127,159,191,255,263,271,279,287,303,319,367,383,415,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,4229968139375,0,27757767858393,[(7, 17354496696)],[15,31,47,63,111,127,159,191,255,271,287,303,319,367,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4229968139375,0,31591617761295,[(7, 17354496696)],[23,31,63,127,159,191,255,279,287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4469261038361,0,32788082256225,[(23, -1196464494930),(15, -1196464494930)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,4469261038361,0,28954232353323,[(15, -1196464494930)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4708553937347,0,34223839650141,[(47, -1435757393916),(31, -1435757393916)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨11,874704034445,0,7386890329827,[(47, 21567342023496)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1113996933431,0,9061940622729,[(111, -1675050292902),(63, 25161899027412)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,3505229260211,0,28431092135955,[(31, 5784190668900)],[159,191,255,415,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3744522159197,0,30106142428857,[(159, -1675050292902),(63, 6748222447050)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,149965155281,0,1349686397529,[(191, 28756456031328),(127, 7712254225200)],[255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,4084341608268,0,30509777565828,[(7, 599860621124)],[263,271,279,287,303,319,367,383,415,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4080002984094,0,30488084444958,[(263, 21693120870),(15, 749825776405)],[271,287,303,319,367,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,4080002984094,0,34321934347860,[(263, 21693120870),(23, 749825776405)],[279,287,319,383,415,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,4319295883080,0,35757691741776,[(279, -1435757393916),(271, -1435757393916),(31, 899790931686)],[287,319,383,415,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4319295883080,0,31923841838874,[(271, -1435757393916),(47, 899790931686)],[303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,4558588782066,0,37432742034678,[(303, -1675050292902),(287, -1675050292902),(63, 1049756086967)],[319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨22,724738879164,0,6761942811462,[(303, 25161899027412),(111, 1049756086967)],[367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,964031778150,0,8676286003350,[(367, -1914343191888),(319, 28756456031328),(127, 1199721242248)],[383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,3355264104930,0,30436669843356,[(287, 6748222447050),(159, 1049756086967)],[415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,3594557003916,0,32351013035244,[(415, -1914343191888),(319, 7712254225200),(191, 1199721242248)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 32351013035244),(383, 8676286003350),(255, 1349686397529)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,111,127,159,191,255,263,271,279,287,303,319,367,383,415,447]⟩
def initial : Sparse.Cells := [(26, 162, 668310020513073),(25, 75, -1951304882635011),(24, 24, -599313546244524),(23, 60, -364311648000240),(22, 12, -86584229835216),(21, 36, -1191378215910834),(20, 9, -284338038943422),(19, 18, -568676077886844),(18, 6, -181868290905093),(17, 6, -181868290905093),(16, 3, -91217664611817),(15, 27, 581880570741),(14, 15, -410305854615261),(13, 6, -158404008926382),(12, 12, -113006155986318),(11, 3, -31852550399403),(10, 9, -302585545954917),(9, 3, -96554576469891),(8, 6, -193109152939782),(7, 3, -92965182985101),(6, 3, -92965182985101),(5, 3, -93017246475189),(4, 1, -28592499153850),(3, 2, -57184998307700),(2, 1, -28601176402198),(1, 1, -28601176402198),(0, 1, -28605515026372)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,3,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,0,[]⟩,⟨111,2,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10413

namespace NOTTKernel.R10413
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10413

namespace NOTTKernel.R10413
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10413

namespace NOTTKernel.R10413
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10413

namespace NOTTKernel.R10413
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10413

namespace NOTTKernel.R10413
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10413

namespace NOTTKernel.R10413
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,31,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10413
