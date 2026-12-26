import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10054723649203,[],[[21856676318100000,3,6,7,6],[47694748601600000,7,7,8],[10023916753318000000,32,8,500,4721,9442,3],[60804054670000000,1,0],[60804054670000000,1,1],[60804054670000000,1,2],[60804054670000000,1,3],[60804054670000000,1,4],[60804054670000000,1,5],[60804054670000000,1,6],[60804054670000000,1,7],[60804054670000000,1,8]]⟩
def wire : List Int := (([9,7,-43005038939004,29,0,0,0,5066682025860,0,0,1,1,0,5060601620393,0,1,0,6080405467,2,1,0,5060601620393,0,1,0,6080405467,3,2,1,5054521214926,0,2,2,12160810934,1,12160810934,5,2,1,5054521214926,0,1,1,12160810934,7,3,1,6233893785952] ++ ([0,2,5,-3538117713078,3,-3538117713078,15,4,1,6248140089461,0,1,7,-56985214036,23,4,1,6227813380485,0,1,7,24321621868,31,5,1,6242059683994,0,2,23,-71231517545,15,30402027335,47,5,1,6242059683994,0,1,15,30402027335,63,6,1,6235979278527,0,2,47,36482432802] ++ [31,36482432802,79,5,1,6003166211838,0,1,15,1224869388115,95,6,1,5997085806371,0,2,79,36482432802,31,1469843265738,111,6,1,5997085806371,0,2,79,36482432802,47,1469843265738,127,7,1,5991005400904,0,3,111,42562838269,95,42562838269,63,1714817143361,191,7,1,493537799589,0,1])) ++ ([63,40197090352566,255,8,1,248563921966,0,2,191,1959791020984,127,45939531831504,263,4,1,5985329863986,0,1,7,994255687864,271,5,1,5999576167495,0,2,263,-71231517545,15,1242819609830,279,5,1,5979249458519,0,2,263,30402027335,23,1242819609830,287,6,1,5993495762028,0,3,279,-85477821054] ++ ([271,36482432802,31,1491383531796,303,6,1,5993495762028,0,2,271,36482432802,47,1491383531796,319,7,1,5987415356561,0,3,303,42562838269,287,42562838269,63,1739947453762,335,6,1,5754602289872,0,2,271,1469843265738,79,1491383531796,351,7,1,5748521884405,0,3,335,42562838269,287,1714817143361,95,1739947453762] ++ [367,7,1,5748521884405,0,3,335,42562838269,303,1714817143361,111,1739947453762,383,8,1,5742441478938,0,4,367,48643243736,351,48643243736,319,1959791020984,127,1988511375728,447,8,1,244973877623,0,2,319,45939531831504,191,1988511375728,511,9,1,0,0,3,447,2204764898607,383,51681973310442,255,2237075297694])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511],29,511,-43005038939004,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5066682025860,0,40860062667349,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,5060601620393,0,40853982261882,[(0, 6080405467)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] [⟨2,5060601620393,0,40853982261882,[(0, 6080405467)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend [⟨3,5054521214926,0,40841821450948,[(2, 12160810934),(1, 12160810934)],[3,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5054521214926,0,40841821450948,[(1, 12160810934)],[5,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6233893785952,0,44379939164026,[(5, -3538117713078),(3, -3538117713078)],[7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,6248140089461,0,44457251087038,[(7, -56985214036)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,6227813380485,0,44355617542158,[(7, 24321621868)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6242059683994,0,44426849059703,[(23, -71231517545),(15, 30402027335)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,6242059683994,0,44426849059703,[(15, 30402027335)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6235979278527,0,44390366626901,[(47, 36482432802),(31, 36482432802)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6003166211838,0,48255652400269,[(15, 1224869388115)],[79,95,111,127,255,335,351,367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,5997085806371,0,48219169967467,[(79, 36482432802),(31, 1469843265738)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,5997085806371,0,48219169967467,[(79, 36482432802),(47, 1469843265738)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,5991005400904,0,48176607129198,[(111, 42562838269),(95, 42562838269),(63, 1714817143361)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,493537799589,0,4193276274335,[(63, 40197090352566)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,248563921966,0,2237075297694,[(191, 1959791020984),(127, 45939531831504)],[255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,5985329863986,0,48131783774661,[(7, 994255687864)],[263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,5999576167495,0,48223342001182,[(263, -71231517545),(15, 1242819609830)],[271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5979249458519,0,48101381747326,[(263, 30402027335),(23, 1242819609830)],[279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,5993495762028,0,48186859568380,[(279, -85477821054),(271, 36482432802),(31, 1491383531796)],[287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,5993495762028,0,48186859568380,[(271, 36482432802),(47, 1491383531796)],[303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,5987415356561,0,48144296730111,[(303, 42562838269),(287, 42562838269),(63, 1739947453762)],[319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,5754602289872,0,51773179392447,[(271, 1469843265738),(79, 1491383531796)],[335,351,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,5748521884405,0,51730616554178,[(335, 42562838269),(287, 1714817143361),(95, 1739947453762)],[351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,5748521884405,0,51730616554178,[(335, 42562838269),(303, 1714817143361),(111, 1739947453762)],[367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,5742441478938,0,51681973310442,[(367, 48643243736),(351, 48643243736),(319, 1959791020984),(127, 1988511375728)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,244973877623,0,2204764898607,[(319, 45939531831504),(191, 1988511375728)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 2204764898607),(383, 51681973310442),(255, 2237075297694)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(28, 198, 1143123811858671),(27, 45, -10686989740176),(26, 120, -5203984971121920),(25, 24, -1048335676100520),(24, 36, -1571016713744250),(23, 9, -395600800510737),(22, 36, -1625484425395818),(21, 9, -407784367590693),(20, 18, -815812655689098),(19, 6, -272274095773395),(18, 6, -272822916915747),(17, 3, -136591979243451),(16, 33, -17078929793490),(15, 9, -56922312660054),(14, 24, -1080343500278388),(13, 6, -271206612556332),(12, 9, -406512558753192),(11, 3, -136071093784806),(10, 9, -418696125833148),(9, 3, -139654495867146),(8, 6, -279369971861220),(7, 3, -139501781441439),(6, 3, -139745701949151),(5, 3, -139574746307043),(4, 1, -42986797722603),(3, 2, -85973595445206),(2, 1, -42998958533537),(1, 1, -42998958533537),(0, 1, -43005038939004)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10318

namespace NOTTKernel.R10318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10318

namespace NOTTKernel.R10318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10318

namespace NOTTKernel.R10318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10318

namespace NOTTKernel.R10318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10318

namespace NOTTKernel.R10318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10318

namespace NOTTKernel.R10318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10318
