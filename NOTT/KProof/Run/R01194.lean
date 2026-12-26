import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,223],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10054766898442,[],[[25000000000000000,7,6,7],[2500000000000000000000,5,7,8],[2500000000000000,12,5,7],[125000000000000000000,26,8,20,177],[60852109380000000,1,0],[60852109380000000,1,1],[60852109380000000,1,2],[60852109380000000,1,3],[60852109380000000,1,4],[60852109380000000,1,5],[60852109380000000,1,6],[60852109380000000,1,7],[60852109380000000,1,8]]⟩
def wire : List Int := (([9,4,-18228942484146,26,0,0,0,2554766898442,0,0,1,1,1,2548681687504,0,1,0,6085210938,2,1,1,2548681687504,0,1,0,6085210938,3,2,1,2542596476566,0,2,2,12170421876,1,12170421876,5,2,1,2542596476566,0,1,1,12170421876,7,3,1,2536511265628] ++ ([0,2,5,18255632814,3,18255632814,9,2,1,2542596476566,0,1,1,12170421876,11,3,1,2536511265628,0,2,9,18255632814,3,18255632814,13,3,1,2536511265628,0,2,9,18255632814,5,18255632814,15,4,1,2530426054690,0,3,13,24340843752,11,24340843752,7,24340843752,23,4] ++ [1,5651801054690,0,1,7,-12461159156248,31,5,1,5645715843752,0,2,23,30426054690,15,-15576448945310,39,4,1,30426054690,0,1,7,10024340843752,47,5,1,24340843752,0,2,39,30426054690,15,12530426054690,55,5,1,3145715843752,0,2,39,-15576448945310,23,12530426054690,63,6,1,3139630632814])) ++ ([0,3,55,36511265628,47,-18691738734372,31,15036511265628,95,6,1,2518255632814,0,1,31,18764761265628,127,7,1,12170421876,0,2,95,17542596476566,63,21892221476566,151,5,1,5645715843752,0,1,23,30426054690,159,6,1,5639630632814,0,2,151,36511265628,31,36511265628,183,6,1,3139630632814] ++ ([0,2,151,15036511265628,55,36511265628,191,7,1,3133545421876,0,3,183,42596476566,159,17542596476566,63,42596476566,223,7,1,2512170421876,0,2,159,21892221476566,95,42596476566,255,8,1,6085210938,0,3,223,20048681687504,191,25019681687504,127,48681687504,479,8,1,2506085210938,0,1,223,48681687504] ++ [511,9,1,0,0,2,479,22554766898442,255,54766898442])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511],26,511,-18228942484146,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2554766898442,0,13395209492210,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩] (HAppend.hAppend [⟨1,2548681687504,0,13389124281272,[(0, 6085210938)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩] [⟨2,2548681687504,0,13389124281272,[(0, 6085210938)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩])) (HAppend.hAppend [⟨3,2542596476566,0,13376953859396,[(2, 12170421876),(1, 12170421876)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2542596476566,0,13376953859396,[(1, 12170421876)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2536511265628,0,13358698226582,[(5, 18255632814),(3, 18255632814)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2542596476566,0,15876953859396,[(1, 12170421876)],[9,11,13,15,31,47,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2536511265628,0,15858698226582,[(9, 18255632814),(3, 18255632814)],[11,15,31,47,63,95,127,159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2536511265628,0,15858698226582,[(9, 18255632814),(5, 18255632814)],[13,15,31,47,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2530426054690,0,15834357382830,[(13, 24340843752),(11, 24340843752),(7, 24340843752)],[15,31,47,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5651801054690,0,34562607382830,[(7, -12461159156248)],[23,31,55,63,95,127,151,159,183,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,5645715843752,0,36410806328140,[(23, 30426054690),(15, -15576448945310)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,30426054690,0,3334357382830,[(7, 10024340843752)],[39,47,55,63,127,183,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,24340843752,0,3303931328140,[(39, 30426054690),(15, 12530426054690)],[47,63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,3145715843752,0,22032181328140,[(39, -15576448945310),(23, 12530426054690)],[55,63,127,183,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,3139630632814,0,21995670062512,[(55, 36511265628),(47, -18691738734372),(31, 15036511265628)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,2518255632814,0,17646045062512,[(31, 18764761265628)],[95,127,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,12170421876,0,103448585946,[(95, 17542596476566),(63, 21892221476566)],[127,255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨18,5645715843752,0,40153556328140,[(23, 30426054690)],[151,159,183,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5639630632814,0,41995670062512,[(151, 36511265628),(31, 36511265628)],[159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,3139630632814,0,25117045062512,[(151, 15036511265628),(55, 36511265628)],[183,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,3133545421876,0,25074448585946,[(183, 42596476566),(159, 17542596476566),(63, 42596476566)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2512170421876,0,20103448585946,[(159, 21892221476566),(95, 42596476566)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,6085210938,0,54766898442,[(223, 20048681687504),(191, 25019681687504),(127, 48681687504)],[255,511]⟩] (List.replicate 223 (default : Site)))) (HAppend.hAppend [⟨24,2506085210938,0,22554766898442,[(223, 48681687504)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(479, 22554766898442),(255, 54766898442)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479]⟩
def initial : Sparse.Cells := [(25, 140, 825746256128960),(24, 25, -300420872259450),(23, 115, 555999762606530),(22, 25, -301637914447050),(21, 51, -975087385471982),(20, 9, -172144002490032),(19, 14, -453184142762272),(18, 3, -91869492960228),(17, 39, 53605668462602),(16, 11, -155413433598928),(15, 28, -596931660524544),(14, 6, -125603110920456),(13, 11, -69514307520836),(12, 3, -24504271124298),(11, 11, -361825807520836),(10, 3, -91960771124298),(9, 8, -145344722998128),(8, 2, -36384862437036),(7, 3, -54577293655554),(6, 1, -18210686851332),(5, 3, -54577293655554),(4, 1, -18210686851332),(3, 2, -36421373702664),(2, 1, -18222857273208),(1, 1, -18222857273208),(0, 1, -18228942484146)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,12,[]⟩,⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01194

namespace NOTTKernel.R01194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01194

namespace NOTTKernel.R01194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01194

namespace NOTTKernel.R01194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01194

namespace NOTTKernel.R01194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01194

namespace NOTTKernel.R01194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01194

namespace NOTTKernel.R01194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,223],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01194
