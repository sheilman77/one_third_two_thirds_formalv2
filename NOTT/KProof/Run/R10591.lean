import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10591
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,63,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023581971594,[],[[47319052296050000,7,4,5],[214475816316400000,32,6,2500,19701,9245,3],[143995089386700000,32,7,20000,171607,9245,3],[9260017209350000000,32,8,200,1849,9245,3],[26202190660000000,1,0],[26202190660000000,1,1],[26202190660000000,1,2],[26202190660000000,1,3],[26202190660000000,1,4],[26202190660000000,1,5],[26202190660000000,1,6],[26202190660000000,1,7],[26202190660000000,1,8]]⟩
def wire : List Int := (([9,7,-44631272303840,22,0,0,0,5291676741988,0,0,1,1,0,5289056522922,0,1,0,2620219066,2,1,0,5289056522922,0,1,0,2620219066,3,2,1,5286436303856,0,2,2,5240438132,1,5240438132,5,2,1,5286436303856,0,1,1,5240438132,7,3,1,5283816084790] ++ [0,2,5,7860657198,3,7860657198,15,4,1,6457310910543,0,1,7,-4693979303012,31,5,1,546670417054,0,1,15,29553202467445,47,5,1,11186595921082,0,1,15,-23646425052695,63,6,1,5275955427593,0,2,47,35463842960934,31,-28375710063234,79,5,1,5918501150686,0,1,15,2694048799285]) ++ ([95,6,1,7860657197,0,2,79,35463842960934,31,3232858559142,111,6,1,10647786161225,0,2,79,-28375710063234,47,3232858559142,127,7,1,4737145667736,0,3,111,41374483454423,95,-33104995073773,63,3771668318999,191,7,1,2393433420793,0,1,63,20177654047600,255,8,1,1854623660936,0,2,191,4310478078856] ++ ([127,23060176054400,303,6,1,9331972260146,0,1,47,11127741965616,319,7,1,3421331766657,0,2,303,41374483454423,63,12982365626552,367,7,1,8793162500289,0,2,303,3771668318999,111,12982365626552,383,8,1,2882522006800,0,3,367,47285123947912,319,4310478078856,127,14836989287488,447,8,1,538809759857,0,2] ++ [319,23060176054400,191,14836989287488,511,9,1,0,0,3,447,4849287838713,383,25942698061200,255,16691612948424])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511],22,511,-44631272303840,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5291676741988,0,34754596967022,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511]⟩] [⟨1,5289056522922,0,34751976747956,[(0, 2620219066)],[1,3,5,7,15,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511]⟩]) (HAppend.hAppend [⟨2,5289056522922,0,34751976747956,[(0, 2620219066)],[2,3,7,15,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend [⟨3,5286436303856,0,34746736309824,[(2, 5240438132),(1, 5240438132)],[3,7,15,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5286436303856,0,34746736309824,[(1, 5240438132)],[5,7,15,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5283816084790,0,34738875652626,[(5, 7860657198),(3, 7860657198)],[7,15,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6457310910543,0,39432854955638,[(7, -4693979303012)],[15,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,546670417054,0,9879652488193,[(15, 29553202467445)],[31,63,95,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,11186595921082,0,75327774134735,[(15, -23646425052695)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5275955427593,0,39863931173801,[(47, 35463842960934),(31, -28375710063234)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,5918501150686,0,42110636889985,[(15, 2694048799285)],[79,95,111,127,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,7860657197,0,6646793929051,[(79, 35463842960934),(31, 3232858559142)],[95,127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,10647786161225,0,81126272457247,[(79, -28375710063234),(47, 3232858559142)],[111,127,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,4737145667736,0,39751789002824,[(111, 41374483454423),(95, -33104995073773),(63, 3771668318999)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,2393433420793,0,19686277126201,[(63, 20177654047600)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,1854623660936,0,16691612948424,[(191, 4310478078856),(127, 23060176054400)],[255,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨16,9331972260146,0,69283947347536,[(47, 11127741965616)],[303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,3421331766657,0,27909463893113,[(303, 41374483454423),(63, 12982365626552)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨18,8793162500289,0,73227822009112,[(303, 3771668318999),(111, 12982365626552)],[367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2882522006800,0,25942698061200,[(367, 47285123947912),(319, 4310478078856),(127, 14836989287488)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,538809759857,0,4849287838713,[(319, 23060176054400),(191, 14836989287488)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 4849287838713),(383, 25942698061200),(255, 16691612948424)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,191,255,303,319,367,383,447]⟩
def initial : Sparse.Cells := [(21, 75, 189913290366597),(20, 15, -79582453150668),(19, 36, -741125226908304),(18, 9, -530418306449538),(17, 9, -240339446833410),(16, 3, -185484640138605),(15, 24, -396654188120502),(14, 6, -135806526531786),(13, 18, -701793699041052),(12, 6, -434142865027242),(11, 6, -83025323394318),(10, 3, -139846444479513),(9, 6, -256872450817386),(8, 3, -218867866035453),(7, 3, -59268983475033),(6, 3, -147928590877368),(5, 3, -133846652968332),(4, 1, -44623411646642),(3, 2, -89246823293284),(2, 1, -44628652084774),(1, 1, -44628652084774),(0, 1, -44631272303840)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[]⟩,⟨5,8,[]⟩,⟨7,7,[]⟩,⟨15,6,[]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10591

namespace NOTTKernel.R10591
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10591

namespace NOTTKernel.R10591
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10591

namespace NOTTKernel.R10591
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10591

namespace NOTTKernel.R10591
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10591

namespace NOTTKernel.R10591
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10591

namespace NOTTKernel.R10591
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,63,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10591
