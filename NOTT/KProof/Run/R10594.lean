import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,63,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024556942855,[],[[31771843832340000,7,4,5],[34066121347740000,7,5,6],[1311072868100000000000,5,6,8],[479567360900000,32,7,20000,171607,9245,3],[10477696333375000000,32,8,200,1849,9245,3],[27285492060000000,1,0],[27285492060000000,1,1],[27285492060000000,1,2],[27285492060000000,1,3],[27285492060000000,1,4],[27285492060000000,1,5],[27285492060000000,1,6],[27285492060000000,1,7],[27285492060000000,1,8]]⟩
def wire : List Int := (([9,7,-17418347993114,19,0,0,0,2129687556745,0,0,1,1,0,2126959007539,0,1,0,2728549206,2,1,0,2126959007539,0,1,0,2728549206,3,2,1,2124230458333,0,2,2,5457098412,1,5457098412,5,2,1,2124230458333,0,1,1,5457098412,7,3,1,2121501909127] ++ [0,2,5,8185647618,3,8185647618,15,4,1,5066248852573,0,1,7,-11778987773784,31,5,1,1096646741681,0,1,15,19848010554460,47,5,1,3987379105729,0,1,15,5394348734220,63,6,1,17776994837,0,2,47,23817612665352,31,6473218481064,79,5,1,5847986701941,0,1,15,-3908689246840]) ++ ([95,6,1,1878384591049,0,2,79,23817612665352,31,-4690427096208,111,6,1,4769116955097,0,2,79,6473218481064,47,-4690427096208,127,7,1,799514844205,0,3,111,27787214776244,95,7552088227908,63,-5472164945576,191,7,1,5457098413,0,1,63,86239274968,255,8,1,787194947781,0,2,191,-6253902794944] ++ [127,98559171392,351,7,1,1091189643268,0,1,95,5510364634467,383,8,1,12319896424,0,2,351,8630957974752,127,6297559582248,511,9,1,0,0,2,383,110879067816,255,7084754530029]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,351,383,511],19,511,-17418347993114,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2129687556745,0,15475703567029,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,351,383,511]⟩] [⟨1,2126959007539,0,15472975017823,[(0, 2728549206)],[1,3,5,7,15,31,47,63,79,95,111,127,191,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,2126959007539,0,15472975017823,[(0, 2728549206)],[2,3,7,15,31,47,63,79,95,111,127,191,255,351,383,511]⟩] [⟨3,2124230458333,0,15467517919411,[(2, 5457098412),(1, 5457098412)],[3,7,15,31,47,63,79,95,111,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2124230458333,0,15467517919411,[(1, 5457098412)],[5,7,15,31,47,63,79,95,111,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2121501909127,0,15459332271793,[(5, 8185647618),(3, 8185647618)],[7,15,31,47,63,79,95,111,127,191,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5066248852573,0,27238320045577,[(7, -11778987773784)],[15,31,47,63,79,95,111,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,1096646741681,0,7390309491117,[(15, 19848010554460)],[31,63,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,3987379105729,0,24734703675405,[(15, 5394348734220)],[47,63,111,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,17776994837,0,917091010053,[(47, 23817612665352),(31, 6473218481064)],[63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,5847986701941,0,37778139543324,[(15, -3908689246840)],[79,95,111,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,1878384591049,0,13960526877972,[(79, 23817612665352),(31, -4690427096208)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4769116955097,0,34195653426308,[(79, 6473218481064),(47, -4690427096208)],[111,127,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,799514844205,0,6408438650064,[(111, 27787214776244),(95, 7552088227908),(63, -5472164945576)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5457098413,0,830851735085,[(63, 86239274968)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,787194947781,0,7084754530029,[(191, -6253902794944),(127, 98559171392)],[255,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1091189643268,0,8741837042568,[(95, 5510364634467)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,12319896424,0,110879067816,[(351, 8630957974752),(127, 6297559582248)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(383, 110879067816),(255, 7084754530029)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,191,255,351,383]⟩
def initial : Sparse.Cells := [(18, 48, 128394641552550),(17, 24, 63867654349926),(16, 6, -36824078392878),(15, 24, -108168219145656),(14, 6, -7968779874876),(13, 18, -64450087586172),(12, 6, -165280434213264),(11, 6, -69886266199680),(10, 3, -99268961155506),(9, 6, -8486215524684),(8, 3, -71359847212326),(7, 3, -27998861751606),(6, 3, -87542893414986),(5, 3, -52205930093634),(4, 1, -17410162345496),(3, 2, -34820324690992),(2, 1, -17415619443908),(1, 1, -17415619443908),(0, 1, -17418347993114)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,8,[]⟩,⟨47,0,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10594

namespace NOTTKernel.R10594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10594

namespace NOTTKernel.R10594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10594

namespace NOTTKernel.R10594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10594

namespace NOTTKernel.R10594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10594

namespace NOTTKernel.R10594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10594

namespace NOTTKernel.R10594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,63,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10594
