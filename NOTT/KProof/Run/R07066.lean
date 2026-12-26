import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07066
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,63,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010870978455,[],[[135539650800550000,2,6,7],[33048263397980000,7,7,8],[199219032209550000000,26,8,20,177],[12078864950000000,1,0],[12078864950000000,1,1],[12078864950000000,1,2],[12078864950000000,1,3],[12078864950000000,1,4],[12078864950000000,1,5],[12078864950000000,1,6],[12078864950000000,1,7],[12078864950000000,1,8]]⟩
def wire : List Int := (([9,1,-32428176660880,25,0,0,0,3995251622645,0,0,1,1,1,3994043736150,0,1,0,1207886495,2,1,1,3994043736150,0,1,0,1207886495,3,2,1,3992835849655,0,2,2,2415772990,1,2415772990,5,2,1,3992835849655,0,1,1,2415772990,7,3,1,3991627963160] ++ [0,2,5,3623659485,3,3623659485,11,3,1,3991627963160,0,1,3,3623659485,15,4,1,3990420076665,0,2,11,4831545980,7,4831545980,21,3,1,3991627963160,0,1,5,3623659485,23,4,1,4811834663422,0,2,21,-3280826801048,7,-3280826801048,31,5,1,4810626776927,0,2]) ++ ([23,6039432475,15,-4101033501310,43,4,1,3990420076665,0,1,11,4831545980,47,5,1,3989212190170,0,2,43,6039432475,15,6039432475,63,6,1,4809418890432,0,2,47,-4921240201572,31,7247318970,95,6,1,2098625874421,0,1,31,16272005415036,127,7,1,2097417987926,0,2,95,8455205465] ++ ([63,18984006317542,191,7,1,3392763093394,0,1,63,9916590579266,255,8,1,680762190888,0,2,191,21696007220048,127,11333246376304,279,5,1,4131072472534,0,1,23,3403810954440,287,6,1,4129864586039,0,2,279,7247318970,31,4084573145328,319,7,1,4128656699544,0,2,287,8455205465,63,4765335336216] ++ [351,7,1,1417863683533,0,2,287,18984006317542,95,4765335336216,383,8,1,1416655797038,0,3,351,9663091960,319,21696007220048,127,5446097527104,447,8,1,2712000902506,0,2,319,11333246376304,191,5446097527104,511,9,1,0,0,3,447,24408008122554,383,12749902173342,255,6126859717992])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,279,287,319,351,383,447,511],25,511,-32428176660880,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3995251622645,0,29651612078437,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩] [⟨1,3994043736150,0,29650404191942,[(0, 1207886495)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,3994043736150,0,29650404191942,[(0, 1207886495)],[2,3,7,11,15,23,31,43,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,3992835849655,0,29647988418952,[(2, 2415772990),(1, 2415772990)],[3,7,11,15,23,31,43,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3992835849655,0,29647988418952,[(1, 2415772990)],[5,7,15,21,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3991627963160,0,29644364759467,[(5, 3623659485),(3, 3623659485)],[7,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,3991627963160,0,29644364759467,[(3, 3623659485)],[11,15,31,43,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3990420076665,0,29639533213487,[(11, 4831545980),(7, 4831545980)],[15,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,3991627963160,0,30465779346224,[(5, 3623659485)],[21,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4811834663422,0,33746606147272,[(21, -3280826801048),(7, -3280826801048)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,4810626776927,0,33740566714797,[(23, 6039432475),(15, -4101033501310)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,3990420076665,0,31528911642741,[(11, 4831545980)],[43,47,63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,3989212190170,0,31522872210266,[(43, 6039432475),(15, 6039432475)],[47,63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,4809418890432,0,36444112411838,[(47, -4921240201572),(31, 7247318970)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,2098625874421,0,17468561299761,[(31, 16272005415036)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,2097417987926,0,17460106094296,[(95, 8455205465),(63, 18984006317542)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,3392763093394,0,27822866938040,[(63, 9916590579266)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨17,680762190888,0,6126859717992,[(191, 21696007220048),(127, 11333246376304)],[255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,4131072472534,0,31750818901814,[(23, 3403810954440)],[279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,4129864586039,0,31743571582844,[(279, 7247318970),(31, 4084573145328)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,4128656699544,0,34445909393390,[(287, 8455205465),(63, 4765335336216)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,1417863683533,0,12759565265302,[(287, 18984006317542),(95, 4765335336216)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,1416655797038,0,12749902173342,[(351, 9663091960),(319, 21696007220048),(127, 5446097527104)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,2712000902506,0,24408008122554,[(319, 11333246376304),(191, 5446097527104)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 24408008122554),(383, 12749902173342),(255, 6126859717992)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,279,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(24, 162, 187928137885686),(23, 45, -940192493658317),(22, 76, -931221220291082),(21, 22, -307010530937190),(20, 29, -928037260860462),(19, 13, -417770156498372),(18, 4, -129191780754072),(17, 41, -259212327291509),(16, 16, -427956938144335),(15, 25, -461722664075542),(14, 9, -178920474592808),(13, 16, -586622387412591),(12, 7, -226870408544185),(11, 2, -64832195591860),(10, 9, -325368523328132),(9, 4, -142807024571832),(8, 1, -32420929341910),(7, 5, -162080488979650),(6, 2, -64841858683820),(5, 3, -97262788025730),(4, 1, -32424553001395),(3, 2, -64849106002790),(2, 1, -32426968774385),(1, 1, -32426968774385),(0, 1, -32428176660880)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07066

namespace NOTTKernel.R07066
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07066

namespace NOTTKernel.R07066
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07066

namespace NOTTKernel.R07066
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07066

namespace NOTTKernel.R07066
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07066

namespace NOTTKernel.R07066
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07066

namespace NOTTKernel.R07066
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,63,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07066
