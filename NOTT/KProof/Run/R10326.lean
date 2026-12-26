import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004163084991,[],[[144089297878200000,0,7,8],[210991203843200000,4,4,5],[32245974913930000,7,5,6],[814478204973000000000,5,6,8],[12050596432100000000,32,8,200,1849,9245,3],[4625649990000000,1,0],[4625649990000000,1,1],[4625649990000000,1,2],[4625649990000000,1,3],[4625649990000000,1,4],[4625649990000000,1,5],[4625649990000000,1,6],[4625649990000000,1,7],[4625649990000000,1,8]]⟩
def wire : List Int := (([9,7,-20894036574516,20,0,0,0,2414282371409,0,0,1,1,0,2413819806410,0,1,0,462564999,2,1,0,2413819806410,0,1,0,462564999,3,2,1,2413357241411,0,2,2,925129998,1,925129998,5,2,1,2413357241411,0,1,1,925129998,7,3,1,2566496272810] ++ [0,2,5,-459417094197,3,-459417094197,15,4,1,4335587215668,0,1,7,-7076363771432,23,4,1,302520072982,0,1,7,9055904799312,31,5,1,2071611015840,0,2,23,-8845454714290,15,11319880999140,47,5,1,2265363894825,0,1,15,10351116604215,63,6,1,1387694997,0,2,47,13583857198968]) ++ ([31,12421339925058,79,5,1,5930765732116,0,1,15,-7975892582240,95,6,1,3666789532288,0,2,79,13583857198968,31,-9571071098688,111,6,1,3860542411273,0,2,79,12421339925058,47,-9571071098688,127,7,1,1596566211445,0,3,111,15847833398796,95,14491563245901,63,-11166249615136,191,7,1,925129998,0,1] ++ [63,3237954993,255,8,1,1596103646446,0,2,191,-12761428131584,127,3700519992,367,7,1,2264438764827,0,1,111,12613618503904,383,8,1,462564999,0,2,367,18111809598624,127,14209722150350,511,9,1,0,0,2,383,4163084991,255,14364932818014]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,367,383,511],20,511,-20894036574516,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2414282371409,0,13780503252303,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,367,383,511]⟩] [⟨1,2413819806410,0,13780040687304,[(0, 462564999)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,367,383,511]⟩]) (HAppend.hAppend [⟨2,2413819806410,0,13780040687304,[(0, 462564999)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,367,383,511]⟩] [⟨3,2413357241411,0,13779115557306,[(2, 925129998),(1, 925129998)],[3,7,15,23,31,47,63,79,95,111,127,191,255,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2413357241411,0,13779115557306,[(1, 925129998)],[5,7,15,23,31,47,63,79,95,111,127,191,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2566496272810,0,14238532651503,[(5, -459417094197),(3, -459417094197)],[7,15,23,31,47,63,79,95,111,127,191,255,367,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4335587215668,0,25347963565621,[(7, -7076363771432)],[15,31,47,63,79,95,111,127,191,255,367,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,302520072982,0,5182627852191,[(7, 9055904799312)],[23,31,63,95,127,191,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2071611015840,0,14028082566481,[(23, -8845454714290),(15, 11319880999140)],[31,63,95,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,2265363894825,0,15190599840391,[(15, 10351116604215)],[47,63,111,127,191,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,1387694997,0,1606742641423,[(47, 13583857198968),(31, 12421339925058)],[63,127,191,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5930765732116,0,42289305680210,[(15, -7975892582240)],[79,95,111,127,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3666789532288,0,28705448481242,[(79, 13583857198968),(31, -9571071098688)],[95,127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,3860542411273,0,30061718634137,[(79, 12421339925058),(47, -9571071098688)],[111,127,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,1596566211445,0,14213885235341,[(111, 15847833398796),(95, 14491563245901),(63, -11166249615136)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,925129998,0,1603504686430,[(63, 3237954993)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,1596103646446,0,14364932818014,[(191, -12761428131584),(127, 3700519992)],[255,511]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2264438764827,0,18115972683615,[(111, 12613618503904)],[367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,462564999,0,4163084991,[(367, 18111809598624),(127, 14209722150350)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨19,0,0,0,[(383, 4163084991),(255, 14364932818014)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,191,255,367,383]⟩
def initial : Sparse.Cells := [(19, 63, 27780924718065),(18, 30, 46271385380376),(17, 6, -79212388902429),(16, 33, -492658136206503),(15, 9, -53673680584716),(14, 24, -324220414917339),(13, 6, -154894099925853),(12, 9, -240638315881494),(11, 3, -109212966982164),(10, 9, -53702822179653),(9, 3, -54231939422799),(8, 6, -114750493904106),(7, 3, -36888483523212),(6, 3, -85285289235444),(5, 3, -64056197921148),(4, 1, -20892648879519),(3, 2, -41785297759038),(2, 1, -20893574009517),(1, 1, -20893574009517),(0, 1, -20894036574516)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,51,[]⟩]
def batchB001 : List Choice := [⟨5,51,[]⟩,⟨7,42,[]⟩]
def batchB003 : List Choice := [⟨15,13,[]⟩,⟨23,30,[]⟩,⟨31,10,[]⟩,⟨47,8,[]⟩,⟨63,6,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[]⟩,⟨255,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R10326

namespace NOTTKernel.R10326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10326

namespace NOTTKernel.R10326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10326

namespace NOTTKernel.R10326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10326

namespace NOTTKernel.R10326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10326

namespace NOTTKernel.R10326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10326

namespace NOTTKernel.R10326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10326

namespace NOTTKernel.R10326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R10326

namespace NOTTKernel.R10326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10326
