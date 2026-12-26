import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,31,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023522398775,[],[[9954245975790000,7,5,6],[158681847916600000,4,6,7],[1799786433092000000000,5,7,8],[2973784801153000,28,4,7,3],[13220928445045000000,32,8,200,1849,9245,3],[26135998640000000,1,0],[26135998640000000,1,1],[26135998640000000,1,2],[26135998640000000,1,3],[26135998640000000,1,4],[26135998640000000,1,5],[26135998640000000,1,6],[26135998640000000,1,7],[26135998640000000,1,8]]⟩
def wire : List Int := (([9,7,-16939582887856,22,0,0,0,2667708087783,0,0,1,1,0,2665094487919,0,1,0,2613599864,2,1,0,2665094487919,0,1,0,2613599864,3,2,1,2662480888055,0,2,2,5227199728,1,5227199728,5,2,1,2662480888055,0,1,1,5227199728,7,3,1,2659867288191] ++ [0,2,5,7840799592,3,7840799592,15,4,1,3020186857339,0,1,7,-1441278276592,31,5,1,1959095274698,0,1,15,5305457913205,47,5,1,1774735876168,0,1,15,6227254905855,63,6,1,713644293527,0,2,47,6366549495846,31,7472705887026,79,5,1,2310658990605,0,1,15,3547639333670]) ++ ([95,6,1,1249567407964,0,2,79,6366549495846,31,4257167200404,111,6,1,1065208009434,0,2,79,7472705887026,47,4257167200404,127,7,1,4116426793,0,3,111,7427641078487,95,8718156868197,63,4966695067138,159,6,1,2801991703686,0,1,31,-5057378573928,191,7,1,1556540722515,0,2,159,8718156868197] ++ ([63,-5900275002916,223,7,1,2092463836952,0,2,159,4966695067138,95,-5900275002916,255,8,1,847012855781,0,3,223,9963607849368,191,5676222933872,127,-6743171431904,415,7,1,1954978847905,0,1,159,5929089990467,447,8,1,709527866734,0,2,415,9963607849368,191,6776102846248,479,8,1,1245450981171,0,2] ++ [415,5676222933872,223,6776102846248,511,9,1,0,0,3,479,11209058830539,447,6385750800606,255,7623115702029])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511],22,511,-16939582887856,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2667708087783,0,17014847061556,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] [⟨1,2665094487919,0,17012233461692,[(0, 2613599864)],[1,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,2665094487919,0,17012233461692,[(0, 2613599864)],[2,3,7,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨3,2662480888055,0,17007006261964,[(2, 5227199728),(1, 5227199728)],[3,7,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2662480888055,0,17007006261964,[(1, 5227199728)],[5,7,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2659867288191,0,16999165462372,[(5, 7840799592),(3, 7840799592)],[7,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3020186857339,0,18440443738964,[(7, -1441278276592)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,1959095274698,0,13319345224289,[(15, 5305457913205)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,1774735876168,0,12213188833109,[(15, 6227254905855)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,713644293527,0,5846639337263,[(47, 6366549495846),(31, 7472705887026)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,2310658990605,0,15780291235638,[(15, 3547639333670)],[79,95,111,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1249567407964,0,9598101138322,[(79, 6366549495846),(31, 4257167200404)],[95,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1065208009434,0,8307585348612,[(79, 7472705887026),(47, 4257167200404)],[111,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,4116426793,0,879944270125,[(111, 7427641078487),(95, 8718156868197),(63, 4966695067138)],[127,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,2801991703686,0,21880010515051,[(31, -5057378573928)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,1556540722515,0,13161853646854,[(159, 8718156868197),(63, -5900275002916)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,2092463836952,0,17586723551397,[(159, 4966695067138),(95, -5900275002916)],[223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,847012855781,0,7623115702029,[(223, 9963607849368),(191, 5676222933872),(127, -6743171431904)],[255,511]⟩]) (HAppend.hAppend (List.replicate 159 (default : Site)) (HAppend.hAppend [⟨18,1954978847905,0,16349358649974,[(159, 5929089990467)],[415,447,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,709527866734,0,6385750800606,[(415, 9963607849368),(191, 6776102846248)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,1245450981171,0,11209058830539,[(415, 5676222933872),(223, 6776102846248)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(479, 11209058830539),(447, 6385750800606),(255, 7623115702029)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(21, 60, 147300620749140),(20, 12, -85163937344964),(19, 12, -43361934418878),(18, 3, -36564030706560),(17, 36, -209743388333802),(16, 9, -126613501056252),(15, 9, -97673652876654),(14, 3, -54351300677961),(13, 18, -4837625675784),(12, 6, -45676775410719),(11, 6, -51760635562209),(10, 3, -44452620694782),(9, 6, -34075172785788),(8, 3, -36413773978227),(7, 3, -39179164956177),(6, 3, -55095538695792),(5, 3, -50771703866016),(4, 1, -16931742088264),(3, 2, -33863484176528),(2, 1, -16936969287992),(1, 1, -16936969287992),(0, 1, -16939582887856)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10581

namespace NOTTKernel.R10581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10581

namespace NOTTKernel.R10581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10581

namespace NOTTKernel.R10581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10581

namespace NOTTKernel.R10581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10581

namespace NOTTKernel.R10581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10581

namespace NOTTKernel.R10581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,31,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10581
