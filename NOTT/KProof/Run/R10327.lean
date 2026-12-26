import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10327
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002628367380,[],[[761227840664300000,0,5,6],[93434011406600000,0,7,8],[69423013661200000,4,4,5],[3795756713395000000,32,8,200,1849,9245,3],[2920408200000000,1,0],[2920408200000000,1,1],[2920408200000000,1,2],[2920408200000000,1,3],[2920408200000000,1,4],[2920408200000000,1,5],[2920408200000000,1,6],[2920408200000000,1,7],[2920408200000000,1,8]]⟩
def wire : List Int := (([9,7,-9617091089839,19,0,0,0,761779710057,0,0,1,1,0,761487669237,0,1,0,292040820,2,1,0,761487669237,0,1,0,292040820,3,2,1,761195628417,0,2,2,584081640,1,584081640,5,2,1,761195628417,0,1,1,584081640,7,3,1,811443541543] ++ [0,2,5,-150743739378,3,-150743739378,15,4,1,861691454669,0,1,7,-200991652504,23,4,1,66381410166,0,1,7,2980248525508,31,5,1,116629323292,0,2,23,-251239565630,15,3725310656885,47,5,1,1505089596516,0,1,15,-3216990709235,63,6,1,760027465139,0,2,47,4470372788262]) ++ ([31,-3860388851082,79,5,1,861399413849,0,1,15,7613738610743,95,6,1,116337282472,0,2,79,4470372788262,31,7614030651563,111,6,1,1504797555696,0,2,79,-3860388851082,47,1752244920,127,7,1,759735424319,0,3,111,5215434919639,95,-4503786992929,63,2044285740,191,7,1,759735424319,0,1] ++ [63,2044285740,255,8,1,759443383499,0,2,191,2336326560,127,2336326560,383,8,1,292040820,0,1,127,7009887182058,511,9,1,0,0,2,383,2628367380,255,6834990451491]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,383,511],19,511,-9617091089839,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,761779710057,0,5558123555669,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,383,511]⟩] [⟨1,761487669237,0,5557831514849,[(0, 292040820)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,383,511]⟩]) (HAppend.hAppend [⟨2,761487669237,0,5557831514849,[(0, 292040820)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,383,511]⟩] [⟨3,761195628417,0,5557247433209,[(2, 584081640),(1, 584081640)],[3,7,15,23,31,47,63,79,95,111,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,761195628417,0,5557247433209,[(1, 584081640)],[5,7,15,23,31,47,63,79,95,111,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,811443541543,0,5707991172587,[(5, -150743739378),(3, -150743739378)],[7,15,23,31,47,63,79,95,111,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,861691454669,0,6704292869594,[(7, -200991652504)],[15,31,47,63,79,95,111,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,66381410166,0,2727742647079,[(7, 2980248525508)],[23,31,63,95,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,116629323292,0,2978982212709,[(23, -251239565630),(15, 3725310656885)],[31,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1505089596516,0,11309743852053,[(15, -3216990709235)],[47,63,111,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,760027465139,0,6839371063791,[(47, 4470372788262),(31, -3860388851082)],[63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,861399413849,0,6803912573384,[(15, 7613738610743)],[79,95,111,127,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,116337282472,0,2333539785122,[(79, 4470372788262),(31, 7614030651563)],[95,127,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,1504797555696,0,12052761697690,[(79, -3860388851082),(47, 1752244920)],[111,127,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,759735424319,0,6837326778051,[(111, 5215434919639),(95, -4503786992929),(63, 2044285740)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,759735424319,0,6837326778051,[(63, 2044285740)],[191,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,759443383499,0,6834990451491,[(191, 2336326560),(127, 2336326560)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨17,292040820,0,2628367380,[(127, 7009887182058)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(383, 2628367380),(255, 6834990451491)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,191,255,383]⟩
def initial : Sparse.Cells := [(18, 57, 16056047677878),(17, 24, 23863941638883),(16, 33, -233425659677328),(15, 9, -89129407723299),(14, 24, -144373350730509),(13, 6, -58193368269528),(12, 9, 12190898680845),(11, 3, -7062635245554),(10, 9, -89147806294959),(9, 3, -39554823205488),(8, 6, -39841768347765),(7, 3, -20360130543747),(6, 3, -29903851077783),(5, 3, -29300876120271),(4, 1, -9616214967379),(3, 2, -19232429934758),(2, 1, -9616799049019),(1, 1, -9616799049019),(0, 1, -9617091089839)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,70,[]⟩]
def batchB001 : List Choice := [⟨5,70,[]⟩]
def batchB002 : List Choice := [⟨7,42,[]⟩,⟨15,18,[]⟩,⟨23,23,[]⟩,⟨31,8,[]⟩]
def batchB006 : List Choice := [⟨47,3,[]⟩,⟨63,6,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R10327

namespace NOTTKernel.R10327
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10327

namespace NOTTKernel.R10327
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10327

namespace NOTTKernel.R10327
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10327

namespace NOTTKernel.R10327
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10327

namespace NOTTKernel.R10327
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10327

namespace NOTTKernel.R10327
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10327

namespace NOTTKernel.R10327
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10327

namespace NOTTKernel.R10327
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB006))
end NOTTKernel.R10327

namespace NOTTKernel.R10327
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10327
