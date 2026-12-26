import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,31,31,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005318803971,[],[[103001111759500000,0,5,6],[29689671503500000,0,6,7],[21678235460710000,7,4,5],[213154628836100000,4,5,6],[16754065993720000,7,6,7],[13594767707720000,7,7,8],[133883896279400000,6,8],[5909782190000000,1,0],[5909782190000000,1,1],[5909782190000000,1,2],[5909782190000000,1,3],[5909782190000000,1,4],[5909782190000000,1,5],[5909782190000000,1,6],[5909782190000000,1,7],[5909782190000000,1,8]]⟩
def wire : List Int := (([9,7,-11514440250349,30,0,0,0,1344157766760,0,0,1,1,0,1343566788541,0,1,0,590978219,2,1,0,1343566788541,0,1,0,590978219,3,2,1,1805385785238,0,2,2,-923637993394,1,-923637993394,5,2,1,1342975810322,0,1,1,1181956438,7,3,1,2498783919188] ++ ([0,2,5,-3467424326598,3,-2080194401850,15,4,1,2498192940969,0,1,7,2363912876,31,5,1,362564754371,0,1,15,10678140932990,39,4,1,2379293628887,0,1,7,477961161204,47,5,1,2378702650668,0,2,39,2954891095,15,597451451505,63,6,1,243074464070,0,2,47,12813769119588] ++ [31,716941741806,95,6,1,246514585075,0,1,31,1726312133371,127,7,1,127024294774,0,2,95,836432032107,63,812351185072,159,6,1,340005653377,0,1,31,432251320999,191,7,1,220515363076,0,2,159,836432032107,63,454810421993,223,7,1,223955484081,0,2,159,1842362302667,95,157913706958])) ++ (([255,8,1,104465193780,0,3,223,955922322408,191,928401354368,127,180472807952,259,3,1,1700920591458,0,1,3,313395581340,263,4,1,2394318725408,0,2,259,-2773592535800,7,417860775120,271,5,1,2393727747189,0,2,263,2954891095,15,522325968900,287,6,1,258099560591,0,2,271,12813769119588] ++ [31,626791162680,295,5,1,2274828435107,0,2,263,597451451505,39,522325968900,303,6,1,2274237456888,0,3,295,3545869314,271,716941741806,47,626791162680,319,7,1,138609270290,0,3,303,14949397306186,287,836432032107,63,731256356460,351,7,1,142049391295,0,2,287,1842362302667,95,731256356460,383,8]) ++ ([1,22559100994,0,3,351,955922322408,319,928401354368,127,835721550240,415,7,1,235540459597,0,2,287,454810421993,159,731256356460,447,8,1,116050169296,0,3,415,955922322408,319,477369522987,191,835721550240,479,8,1,119490290301,0,3,415,1958412471963,351,180472807952,223,835721550240,511,9,1,0] ++ [0,4,479,1075412612709,447,1044451523664,383,203031908946,255,940186744020])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,259,263,271,287,295,303,319,351,383,415,447,479,511],30,511,-11514440250349,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1344157766760,0,9782899839989,[],[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,259,263,271,287,295,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,1343566788541,0,9782308861770,[(0, 590978219)],[1,3,5,7,15,31,39,47,63,95,127,159,191,223,255,259,263,271,287,295,303,319,351,383,415,447,479,511]⟩] [⟨2,1343566788541,0,10244718836686,[(0, 590978219)],[2,3,7,15,31,39,47,63,95,127,159,191,223,255,259,263,271,287,295,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1805385785238,0,11168356830080,[(2, -923637993394),(1, -923637993394)],[3,7,15,31,39,47,63,95,127,159,191,223,255,259,263,271,287,295,303,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1342975810322,0,9781126905332,[(1, 1181956438)],[5,7,15,31,39,47,63,95,127,159,191,223,255,263,271,287,295,303,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2498783919188,0,13248551231930,[(5, -3467424326598),(3, -2080194401850)],[7,15,31,39,47,63,95,127,159,191,223,255,263,271,287,295,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,2498192940969,0,13246187319054,[(7, 2363912876)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,362564754371,0,2568046386064,[(15, 10678140932990)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,2379293628887,0,14667828654941,[(7, 477961161204)],[39,47,63,127,191,255,295,303,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,2378702650668,0,14664873763846,[(39, 2954891095),(15, 597451451505)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,243074464070,0,1851104644258,[(47, 12813769119588),(31, 716941741806)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,246514585075,0,1875185491293,[(31, 1726312133371)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,127024294774,0,1038753459186,[(95, 836432032107),(63, 812351185072)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,340005653377,0,2705020130495,[(31, 432251320999)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,220515363076,0,1868588098388,[(159, 836432032107),(63, 454810421993)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,223955484081,0,1896109066428,[(159, 1842362302667),(95, 157913706958)],[223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,104465193780,0,940186744020,[(223, 955922322408),(191, 928401354368),(127, 180472807952)],[255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1700920591458,0,12010996770304,[(3, 313395581340)],[259,263,271,287,295,303,319,351,383,415,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,2394318725408,0,14784589306104,[(259, -2773592535800),(7, 417860775120)],[263,271,287,295,303,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2393727747189,0,14781634415009,[(263, 2954891095),(15, 522325968900)],[271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,258099560591,0,1967865295421,[(271, 12813769119588),(31, 626791162680)],[287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2274828435107,0,16084376438814,[(263, 597451451505),(39, 522325968900)],[295,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,2274237456888,0,16080830569500,[(295, 3545869314),(271, 716941741806),(47, 626791162680)],[303,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,138609270290,0,1131433263314,[(303, 14949397306186),(287, 836432032107),(63, 731256356460)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,142049391295,0,1158954231354,[(287, 1842362302667),(95, 731256356460)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,22559100994,0,203031908946,[(351, 955922322408),(319, 928401354368),(127, 835721550240)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,235540459597,0,2000373846072,[(287, 454810421993),(159, 731256356460)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,116050169296,0,1044451523664,[(415, 955922322408),(319, 477369522987),(191, 835721550240)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,119490290301,0,1075412612709,[(415, 1958412471963),(351, 180472807952),(223, 835721550240)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(479, 1075412612709),(447, 1044451523664),(383, 203031908946),(255, 940186744020)],[511]⟩]))))))).toArray,[3,5,7,15,31,39,47,63,95,127,159,191,223,255,259,263,271,287,295,303,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(29, 200, 154685966411170),(28, 34, -9462923597549),(27, 68, -850669521808),(26, 14, -26047768727717),(25, 68, 44337969825551),(24, 14, -6902515603187),(23, 42, 3539820906578),(22, 22, -300832497227724),(21, 8, -110584577420847),(20, 11, -22567265962577),(19, 8, -114983851967881),(18, 5, -72557241091646),(17, 2, -24248183368368),(16, 30, -28936914865210),(15, 6, -11471362486895),(14, 12, -21803812782715),(13, 3, -10677186476443),(12, 12, -14703763477888),(11, 3, -6795004039327),(10, 9, -17729216200530),(9, 6, -84788715704036),(8, 3, -42581571493426),(7, 3, -11973940439440),(6, 3, -44008363238410),(5, 3, -44015454977038),(4, 1, -11512667315692),(3, 2, -24874974531048),(2, 1, -11513849272130),(1, 1, -11513849272130),(0, 1, -11514440250349)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,6,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨159,1,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨295,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10530

namespace NOTTKernel.R10530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10530

namespace NOTTKernel.R10530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10530

namespace NOTTKernel.R10530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10530

namespace NOTTKernel.R10530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10530

namespace NOTTKernel.R10530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10530

namespace NOTTKernel.R10530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,31,31,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10530
