import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,63,15],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001143128034,[],[[579995518949800000,0,1,2],[208364411167300000,0,3,4],[138773515535700000,0,6,7],[3427504012280000,7,7,8],[385915142244000000,27,9418],[1270142260000000,1,0],[1270142260000000,1,1],[1270142260000000,1,2],[1270142260000000,1,3],[1270142260000000,1,4],[1270142260000000,1,5],[1270142260000000,1,6],[1270142260000000,1,7],[1270142260000000,1,8]]⟩
def wire : List Int := (([9,6,-6621476125926,25,0,0,0,387058270277,-2315490853464,0,1,1,0,386931256051,-2315490853464,1,0,127014226,2,1,1,386931256051,0,1,0,127014226,3,2,1,386804241825,0,2,2,254028452,1,254028452,5,2,1,386804241825,-2315490853464,1,1,5800209217950,7,3,1,386677227599] ++ [0,2,5,381042678,3,381042678,9,2,1,386804241825,-2315490853464,1,1,254028452,11,3,1,386677227599,0,2,9,381042678,3,381042678,13,3,1,386677227599,-2315490853464,2,9,5800336232176,5,381042678,15,4,1,471740825599,0,3,13,-340254392000,11,-340254392000,7,-340254392000,23,4]) ++ ([1,386550213373,0,1,7,2084152168577,31,5,1,471613811373,0,2,23,-425317990000,15,635071130,55,5,1,386423199147,0,1,23,635071130,63,6,1,471486797147,0,2,55,-510381588000,31,762085356,95,6,1,471486797147,0,1,31,762085356,127,7,1,471359782921,0,2] ++ ([95,889099582,63,889099582,191,7,1,43418769468,0,1,63,4384211349110,255,8,1,43291755242,0,2,191,1016113808,127,3424544221432,271,5,1,428449070357,0,1,15,216458776210,287,6,1,428322056131,0,2,271,762085356,31,259750531452,319,7,1,428195041905,0,2,287,889099582] ++ [63,303042286694,351,7,1,428195041905,0,2,287,889099582,95,303042286694,383,8,1,428068027679,0,3,351,1016113808,319,1016113808,127,346334041936,447,8,1,127014226,0,2,319,4812279376789,191,346334041936,511,9,1,0,0,3,447,1143128034,383,3852612249111,255,389625797178])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,271,287,319,351,383,447,511],25,511,-6621476125926,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,387058270277,-2315490853464,3476963968034,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,271,287,319,351,383,447,511]⟩] [⟨1,386931256051,-2315490853464,3476836953808,[(0, 127014226)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,386931256051,0,3476836953808,[(0, 127014226)],[2,3,7,11,15,23,31,55,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,386804241825,0,3476582925356,[(2, 254028452),(1, 254028452)],[3,7,11,15,23,31,55,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,386804241825,-2315490853464,3476582925356,[(1, 5800209217950)],[5,7,13,15,23,31,55,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,386677227599,0,3476201882678,[(5, 381042678),(3, 381042678)],[7,15,23,31,55,63,95,127,191,255,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,386804241825,-2315490853464,3476582925356,[(1, 254028452)],[9,11,13,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,386677227599,0,3476201882678,[(9, 381042678),(3, 381042678)],[11,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,386677227599,-2315490853464,3476201882678,[(9, 5800336232176),(5, 381042678)],[13,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,471740825599,0,3816456274678,[(13, -340254392000),(11, -340254392000),(7, -340254392000)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,386550213373,0,3305312601322,[(7, 2084152168577)],[23,31,55,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,471613811373,0,3815821203548,[(23, -425317990000),(15, 635071130)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨12,386423199147,0,3304677530192,[(23, 635071130)],[55,63,127,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,471486797147,0,3815059118192,[(55, -510381588000),(31, 762085356)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,471486797147,0,3815059118192,[(31, 762085356)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,471359782921,0,3814170018610,[(95, 889099582),(63, 889099582)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,43418769468,0,347477169970,[(63, 4384211349110)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨17,43291755242,0,389625797178,[(191, 1016113808),(127, 3424544221432)],[255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,428449070357,0,3855279547857,[(15, 216458776210)],[271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,428322056131,0,3854517462501,[(271, 762085356),(31, 259750531452)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,428195041905,0,3853628362919,[(287, 889099582),(63, 303042286694)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,428195041905,0,3853628362919,[(287, 889099582),(95, 303042286694)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,428068027679,0,3852612249111,[(351, 1016113808),(319, 1016113808),(127, 346334041936)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,127014226,0,1143128034,[(319, 4812279376789),(191, 346334041936)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 1143128034),(383, 3852612249111),(255, 389625797178)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,271,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(24, 174, 21496025502201),(23, 47, 34832849426018),(22, 88, -353886604163372),(21, 30, -125071089607972),(20, 33, -133500932724981),(19, 19, -81061344873073),(18, 8, -36556211682386),(17, 39, -13729230789753),(16, 14, 4679886129858),(15, 25, -104036948048723),(14, 11, -47360102780591),(13, 14, -56699072757682),(12, 3, -7807825213091),(11, 11, -47368485719507),(10, 3, -7809730426481),(9, 8, -38287881892066),(8, 2, -6272499409072),(7, 3, -19862142121710),(6, 1, -8936585936712),(5, 3, -14062186932212),(4, 1, -3136630747214),(3, 2, -13242190166496),(2, 1, -6621349111700),(1, 1, -8936839965164),(0, 1, -8936966979390)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,95,[]⟩]
def batchB001 : List Choice := [⟨3,35,[]⟩,⟨5,5,[]⟩,⟨7,3,[]⟩,⟨9,26,[]⟩,⟨11,15,[]⟩,⟨13,5,[]⟩]
def batchB007 : List Choice := [⟨15,7,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,2,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB007))⟩
end NOTTKernel.R06476

namespace NOTTKernel.R06476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06476

namespace NOTTKernel.R06476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06476

namespace NOTTKernel.R06476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06476

namespace NOTTKernel.R06476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06476

namespace NOTTKernel.R06476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06476

namespace NOTTKernel.R06476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06476

namespace NOTTKernel.R06476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB007))
end NOTTKernel.R06476

namespace NOTTKernel.R06476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,63,15],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06476
