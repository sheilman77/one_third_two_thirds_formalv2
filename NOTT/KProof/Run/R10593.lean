import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,63,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030442378914,[],[[30611045348790000,7,4,5],[34694477325610000,7,5,6],[969508954651000000000,5,6,8],[12499693889545000000,32,8,200,1849,9245,3],[33824865460000000,1,0],[33824865460000000,1,1],[33824865460000000,1,2],[33824865460000000,1,3],[33824865460000000,1,4],[33824865460000000,1,5],[33824865460000000,1,6],[33824865460000000,1,7],[33824865460000000,1,8]]⟩
def wire : List Int := (([9,7,-21129894053795,21,0,0,0,2530381156821,0,0,1,1,0,2526998670275,0,1,0,3382486546,2,1,0,2526998670275,0,1,0,3382486546,3,2,1,2523616183729,0,2,2,6764973092,1,6764973092,5,2,1,2523616183729,0,1,1,6764973092,7,3,1,2520233697183] ++ [0,2,5,10147459638,3,10147459638,15,4,1,5109528931362,0,1,7,-10357180936716,31,5,1,1284204377793,0,1,15,19126622767845,47,5,1,3835472013206,0,1,15,6370284590780,63,6,1,10147459637,0,2,47,22951947321414,31,7644341508936,79,5,1,6636576268075,0,1,15,-7635236683565]) ++ ([95,6,1,2811251714506,0,2,79,22951947321414,31,-9162284020278,111,6,1,5362519349919,0,2,79,7644341508936,47,-9162284020278,127,7,1,1537194796350,0,3,111,26777271874983,95,8918398427092,63,-10689331356991,191,7,1,6764973091,0,1,63,23677405822,255,8,1,1533812309804,0,2,191,-12216378693704] ++ ([127,27059892368,335,6,1,5102763958271,0,1,79,9202873858824,351,7,1,1277439404702,0,2,335,26777271874983,95,10736686168628,367,7,1,3828707040115,0,2,335,8918398427092,111,10736686168628,383,8,1,3382486546,0,3,367,30602596428552,351,10192455345248,127,12270498478432,511,9,1,0,0,2] ++ [383,30442378914,255,13804310788236])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,335,351,367,383,511],21,511,-21129894053795,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2530381156821,0,18045687759695,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] [⟨1,2526998670275,0,18042305273149,[(0, 3382486546)],[1,3,5,7,15,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩]) (HAppend.hAppend [⟨2,2526998670275,0,18042305273149,[(0, 3382486546)],[2,3,7,15,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] [⟨3,2523616183729,0,18035540300057,[(2, 6764973092),(1, 6764973092)],[3,7,15,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2523616183729,0,18035540300057,[(1, 6764973092)],[5,7,15,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2520233697183,0,18025392840419,[(5, 10147459638),(3, 10147459638)],[7,15,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5109528931362,0,28382573777135,[(7, -10357180936716)],[15,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,1284204377793,0,9255951009290,[(15, 19126622767845)],[31,63,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,3835472013206,0,24563556821768,[(15, 6370284590780)],[47,63,111,127,191,255,367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,10147459637,0,1611609500354,[(47, 22951947321414),(31, 7644341508936)],[63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,6636576268075,0,43911531214204,[(15, -7635236683565)],[79,95,111,127,255,335,351,367,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,2811251714506,0,20959583892790,[(79, 22951947321414),(31, -9162284020278)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,5362519349919,0,39078212732329,[(79, 7644341508936),(47, -9162284020278)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1537194796350,0,12300940857346,[(111, 26777271874983),(95, 8918398427092),(63, -10689331356991)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨14,6764973091,0,1587932094532,[(63, 23677405822)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,1533812309804,0,13804310788236,[(191, -12216378693704),(127, 27059892368)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨16,5102763958271,0,37000169599145,[(79, 9202873858824)],[335,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,1277439404702,0,10222897724162,[(335, 26777271874983),(95, 10736686168628)],[351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3828707040115,0,30633038807466,[(335, 8918398427092),(111, 10736686168628)],[367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,3382486546,0,30442378914,[(367, 30602596428552),(351, 10192455345248),(127, 12270498478432)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(383, 30442378914),(255, 13804310788236)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,191,255,335,351,367,383]⟩
def initial : Sparse.Cells := [(20, 60, 212479183250475),(19, 36, 153859974917994),(18, 9, -195671480634675),(17, 9, -57903028322373),(16, 3, -89697428687928),(15, 24, -273780176226087),(14, 6, -20379027425553),(13, 18, -180589954700934),(12, 6, -197149364239791),(11, 6, -112957532271162),(10, 3, -117306050264400),(9, 6, -20521091860485),(8, 3, -75289486441365),(7, 3, -37020471910170),(6, 3, -94400340213705),(5, 3, -63328797403557),(4, 1, -21119746594157),(3, 2, -42239493188314),(2, 1, -21126511567249),(1, 1, -21126511567249),(0, 1, -21129894053795)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,4,[]⟩,⟨5,4,[]⟩,⟨7,3,[]⟩,⟨15,0,[]⟩,⟨31,10,[]⟩,⟨47,5,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10593

namespace NOTTKernel.R10593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10593

namespace NOTTKernel.R10593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10593

namespace NOTTKernel.R10593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10593

namespace NOTTKernel.R10593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10593

namespace NOTTKernel.R10593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10593

namespace NOTTKernel.R10593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,63,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10593
