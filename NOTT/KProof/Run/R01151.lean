import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,31,127],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004370341006,[],[[870094623590700000,0,3,4],[6616574797900000,26,7,20000,163707],[58336113406800000000,26,8,20,177],[4855934450000000,1,0],[4855934450000000,1,1],[4855934450000000,1,2],[4855934450000000,1,3],[4855934450000000,1,4],[4855934450000000,1,5],[4855934450000000,1,6],[4855934450000000,1,7],[4855934450000000,1,8]]⟩
def wire : List Int := (([9,4,-14339972821162,26,0,0,0,1303424105099,0,0,1,1,1,1302938511654,0,1,0,485593445,2,1,1,1302938511654,0,1,0,485593445,3,2,1,1302452918209,0,2,2,971186890,1,971186890,5,2,1,1302452918209,0,1,1,971186890,7,3,1,1301967324764] ++ ([0,2,5,1456780335,3,1456780335,9,2,1,1302452918209,0,1,1,971186890,11,3,1,1301967324764,0,2,9,1456780335,3,1456780335,13,3,1,1301967324764,0,2,9,1456780335,5,1456780335,15,4,1,1301481731319,0,3,13,1942373780,11,1942373780,7,1942373780,23,4] ++ [1,1301481731319,0,1,7,8702888609687,31,5,1,1300996137874,0,2,23,2427967225,15,2427967225,39,4,1,1301481731319,0,1,7,1942373780,47,5,1,1300996137874,0,2,39,2427967225,15,2427967225,55,5,1,1300996137874,0,2,39,8703374203132,23,2427967225,63,6,1,1300510544429])) ++ ([0,3,55,2913560670,47,2913560670,31,2913560670,87,5,1,1300996137874,0,1,23,2427967225,95,6,1,1300510544429,0,2,87,2913560670,31,2913560670,119,6,1,1300510544429,0,2,87,2913560670,55,2913560670,127,7,1,1300024950984,0,3,119,3399154115,95,3399154115,63,3399154115] ++ ([159,6,1,1168179048471,0,1,31,796902536418,191,7,1,1167693455026,0,2,159,3399154115,63,929719625821,223,7,1,1167693455026,0,2,159,3399154115,95,929719625821,255,8,1,1167207861581,0,3,223,3884747560,191,3884747560,127,1062536715224,383,8,1,132817089403,0,1,127,9337662892648] ++ [511,9,1,0,0,2,383,1195353804627,255,10504870754229])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,383,511],26,511,-14339972821162,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1303424105099,0,10546613313735,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,383,511]⟩] (HAppend.hAppend [⟨1,1302938511654,0,10546127720290,[(0, 485593445)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,383,511]⟩] [⟨2,1302938511654,0,10546127720290,[(0, 485593445)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,383,511]⟩])) (HAppend.hAppend [⟨3,1302452918209,0,10545156533400,[(2, 971186890),(1, 971186890)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1302452918209,0,10545156533400,[(1, 971186890)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1301967324764,0,10543699753065,[(5, 1456780335),(3, 1456780335)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1302452918209,0,10545156533400,[(1, 971186890)],[9,11,13,15,31,47,63,95,127,159,191,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1301967324764,0,10543699753065,[(9, 1456780335),(3, 1456780335)],[11,15,31,47,63,95,127,159,191,223,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1301967324764,0,10543699753065,[(9, 1456780335),(5, 1456780335)],[13,15,31,47,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1301481731319,0,10541757379285,[(13, 1942373780),(11, 1942373780),(7, 1942373780)],[15,31,47,63,95,127,159,191,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1301481731319,0,10541757379285,[(7, 8702888609687)],[23,31,55,63,87,95,119,127,159,191,223,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,1300996137874,0,10539329412060,[(23, 2427967225),(15, 2427967225)],[31,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,1301481731319,0,10541757379285,[(7, 1942373780)],[39,47,55,63,119,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1300996137874,0,10539329412060,[(39, 2427967225),(15, 2427967225)],[47,63,127,191,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,1300996137874,0,10539329412060,[(39, 8703374203132),(23, 2427967225)],[55,63,119,127,191,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,1300510544429,0,10536415851390,[(55, 2913560670),(47, 2913560670),(31, 2913560670)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,1300996137874,0,10539329412060,[(23, 2427967225)],[87,95,119,127,223,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1300510544429,0,10536415851390,[(87, 2913560670),(31, 2913560670)],[95,127,223,255,383,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨18,1300510544429,0,10536415851390,[(87, 2913560670),(55, 2913560670)],[119,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1300024950984,0,10533016697275,[(119, 3399154115),(95, 3399154115),(63, 3399154115)],[127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,1168179048471,0,10512154655904,[(31, 796902536418)],[159,191,223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,1167693455026,0,10508755501789,[(159, 3399154115),(63, 929719625821)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,1167693455026,0,10508755501789,[(159, 3399154115),(95, 929719625821)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,1167207861581,0,10504870754229,[(223, 3884747560),(191, 3884747560),(127, 1062536715224)],[255,511]⟩] (List.replicate 127 (default : Site)))) (HAppend.hAppend [⟨24,132817089403,0,1195353804627,[(127, 9337662892648)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨25,0,0,0,[(383, 1195353804627),(255, 10504870754229)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,383]⟩
def initial : Sparse.Cells := [(25, 166, 78242042192783),(24, 51, -45601669252986),(23, 115, -1145179469326543),(22, 25, -258148523657275),(21, 39, -419646465211498),(20, 11, -122790811506038),(19, 51, -521822476778034),(18, 9, -50659462106190),(17, 14, -148411177607996),(16, 3, -16895228050740),(15, 28, -322925193923713),(14, 6, -33790456101480),(13, 11, -157659578114357),(12, 3, -43005350660136),(11, 11, -131556739406636),(10, 3, -16902511952415),(9, 8, -114680935093696),(8, 2, -28674118520984),(7, 3, -43011177781476),(6, 1, -14338516040827),(5, 3, -43011177781476),(4, 1, -14338516040827),(3, 2, -28677032081654),(2, 1, -14339487227717),(1, 1, -14339487227717),(0, 1, -14339972821162)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,38,[]⟩,⟨2,20,[]⟩,⟨3,12,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩]
def batchB005 : List Choice := [⟨9,12,[]⟩,⟨11,8,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨39,2,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R01151

namespace NOTTKernel.R01151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01151

namespace NOTTKernel.R01151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01151

namespace NOTTKernel.R01151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01151

namespace NOTTKernel.R01151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01151

namespace NOTTKernel.R01151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01151

namespace NOTTKernel.R01151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R01151

namespace NOTTKernel.R01151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,31,127],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01151
