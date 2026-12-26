import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012945748725,[],[[200958956918900000,4,4,5],[39952052154050000,7,5,6],[1388490958809000000000,5,6,8],[13033571282985000000,32,8,200,1849,9245,3],[14384165250000000,1,0],[14384165250000000,1,1],[14384165250000000,1,2],[14384165250000000,1,3],[14384165250000000,1,4],[14384165250000000,1,5],[14384165250000000,1,6],[14384165250000000,1,7],[14384165250000000,1,8]]⟩
def wire : List Int := (([9,7,-22068876273174,22,0,0,0,2619660005320,0,0,1,1,0,2618221588795,0,1,0,1438416525,2,1,0,2618221588795,0,1,0,1438416525,3,2,1,2616783172270,0,2,2,2876833050,1,2876833050,5,2,1,2616783172270,0,1,1,2876833050,7,3,1,2761642876382] ++ [0,2,5,-434579112336,3,-434579112336,15,4,1,5288001795592,0,1,7,-10105435676840,23,4,1,604316770032,0,1,7,8629304425400,31,5,1,3130675689242,0,2,23,-12631794596050,15,10786630531750,47,5,1,2161641355926,0,1,15,15631802198330,63,6,1,4315249576,0,2,47,12943956638100]) ++ ([31,18758162637996,79,5,1,6504786676854,0,1,15,-6083924406310,95,6,1,4347460570504,0,2,79,12943956638100,31,-7300709287572,111,6,1,3378426237188,0,2,79,18758162637996,47,-7300709287572,127,7,1,1221100130838,0,3,111,15101282744450,95,21884523077662,63,-8517494168834,191,7,1,2876833051,0,1] ++ ([63,10068915675,255,8,1,1219661714313,0,2,191,-9734279050096,127,11507332200,335,6,1,5285124962541,0,1,79,7317970285878,351,7,1,3127798856191,0,2,335,15101282744450,95,8537632000191,367,7,1,2158764522875,0,2,335,21884523077662,111,8537632000191,383,8,1,1438416525,0,3,367,17258608850800] ++ [351,25010883517328,127,9757293714504,511,9,1,0,0,2,383,12945748725,255,10976955428817])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,335,351,367,383,511],22,511,-22068876273174,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2619660005320,0,15578153898980,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] [⟨1,2618221588795,0,15576715482455,[(0, 1438416525)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩]) (HAppend.hAppend [⟨2,2618221588795,0,15576715482455,[(0, 1438416525)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] (HAppend.hAppend [⟨3,2616783172270,0,15573838649405,[(2, 2876833050),(1, 2876833050)],[3,7,15,23,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2616783172270,0,15573838649405,[(1, 2876833050)],[5,7,15,23,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2761642876382,0,16008417761741,[(5, -434579112336),(3, -434579112336)],[7,15,23,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5288001795592,0,29828504130825,[(7, -10105435676840)],[15,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,604316770032,0,7379113336341,[(7, 8629304425400)],[23,31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,3130675689242,0,20010907932391,[(23, -12631794596050),(15, 10786630531750)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2161641355926,0,14196701932495,[(15, 15631802198330)],[47,63,111,127,191,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,4315249576,0,1252745294395,[(47, 12943956638100),(31, 18758162637996)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6504786676854,0,43629684845675,[(15, -6083924406310)],[79,95,111,127,255,335,351,367,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4347460570504,0,31654762540891,[(79, 12943956638100),(31, -7300709287572)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,3378426237188,0,24871522207679,[(79, 18758162637996),(47, -7300709287572)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,1221100130838,0,9770239463229,[(111, 15101282744450),(95, 21884523077662),(63, -8517494168834)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,2876833051,0,1242676378721,[(63, 10068915675)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,1219661714313,0,10976955428817,[(191, -9734279050096),(127, 11507332200)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨17,5285124962541,0,39156077677187,[(79, 7317970285878)],[335,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,3127798856191,0,25023829266053,[(335, 15101282744450),(95, 8537632000191)],[351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2158764522875,0,17271554599525,[(335, 21884523077662),(111, 8537632000191)],[367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,1438416525,0,12945748725,[(367, 17258608850800),(351, 25010883517328),(127, 9757293714504)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 12945748725),(255, 10976955428817)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,191,255,335,351,367,383]⟩
def initial : Sparse.Cells := [(21, 78, 108521305148820),(20, 45, 109630454304384),(19, 9, -109843690014807),(18, 12, -237965666795769),(17, 3, -94111589799621),(16, 33, -363931236999150),(15, 9, -44405581622814),(14, 24, -232193319898272),(13, 6, -132611461449318),(12, 9, -265996613231217),(11, 3, -116065500657255),(10, 9, -44496201863889),(9, 3, -50918320843335),(8, 6, -144958726762830),(7, 3, -41609507131605),(6, 3, -97813727438325),(5, 3, -67497420407805),(4, 1, -22064561023599),(3, 2, -44129122047198),(2, 1, -22067437856649),(1, 1, -22067437856649),(0, 1, -22068876273174)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,25,[]⟩,⟨5,23,[]⟩,⟨7,19,[]⟩,⟨15,10,[]⟩]
def batchB004 : List Choice := [⟨23,15,[]⟩,⟨31,8,[]⟩,⟨47,8,[]⟩,⟨63,5,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R10324

namespace NOTTKernel.R10324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10324

namespace NOTTKernel.R10324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10324

namespace NOTTKernel.R10324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10324

namespace NOTTKernel.R10324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10324

namespace NOTTKernel.R10324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10324

namespace NOTTKernel.R10324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R10324

namespace NOTTKernel.R10324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10324
