import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10664
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,95,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013794932411,[],[[206604324956150000,2,5,6],[223261250730550000,32,7,20000,171607,9245,3],[7013442431325000000,32,8,200,1849,9245,3],[15327702680000000,1,0],[15327702680000000,1,1],[15327702680000000,1,2],[15327702680000000,1,3],[15327702680000000,1,4],[15327702680000000,1,5],[15327702680000000,1,6],[15327702680000000,1,7],[15327702680000000,1,8]]⟩
def wire : List Int := (([9,7,-48622392998150,18,0,0,0,5881708433288,0,0,1,1,0,5880175663020,0,1,0,1532770268,2,1,0,5880175663020,0,1,0,1532770268,3,2,1,5878642892752,0,2,2,3065540536,1,3065540536,5,2,1,5878642892752,0,1,1,3065540536,7,3,1,5877110122484] ++ [0,2,5,4598310804,3,4598310804,15,4,1,5875577352216,0,1,7,6131081072,31,5,1,5874044581948,0,1,15,7663851340,47,5,1,1741958082825,0,1,15,20668096346955,63,6,1,1740425312557,0,2,47,9196621608,31,24801715616346,95,6,1,10004598310803,0,1,31,-24783322373130]) ++ ([127,7,1,5870979041412,0,2,95,28935334885737,63,-28913876101985,223,7,1,5537840525924,0,1,95,31267304494153,255,8,1,1404221256533,0,2,223,33068954155128,127,35734062279032,351,7,1,8600377054270,0,1,95,9829548795731,383,8,1,4466757784879,0,2,351,33068954155128,127,11233770052264,479,8] ++ [1,4133619269391,0,2,351,35734062279032,223,11233770052264,511,9,1,0,0,3,479,37202573424519,383,40200820063911,255,12637991308797]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,223,255,351,383,479,511],18,511,-48622392998150,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5881708433288,0,40150798157087,[],[0,1,2,3,5,7,15,31,47,63,95,127,223,255,351,383,479,511]⟩] [⟨1,5880175663020,0,40149265386819,[(0, 1532770268)],[1,3,5,7,15,31,47,63,95,127,223,255,351,383,479,511]⟩]) (HAppend.hAppend [⟨2,5880175663020,0,40149265386819,[(0, 1532770268)],[2,3,7,15,31,47,63,95,127,223,255,351,383,479,511]⟩] [⟨3,5878642892752,0,40146199846283,[(2, 3065540536),(1, 3065540536)],[3,7,15,31,47,63,95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5878642892752,0,40146199846283,[(1, 3065540536)],[5,7,15,31,47,63,95,127,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5877110122484,0,40141601535479,[(5, 4598310804),(3, 4598310804)],[7,15,31,47,63,95,127,223,255,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5875577352216,0,40135470454407,[(7, 6131081072)],[15,31,47,63,95,127,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5874044581948,0,44259893102190,[(15, 7663851340)],[31,63,95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,1741958082825,0,19467374107452,[(15, 20668096346955)],[47,63,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,1740425312557,0,19458177485844,[(47, 9196621608),(31, 24801715616346)],[63,127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,10004598310803,0,76974249958078,[(31, -24783322373130)],[95,127,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,5870979041412,0,48372053587829,[(95, 28935334885737),(63, -28913876101985)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨12,5537840525924,0,45706945463925,[(95, 31267304494153)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,1404221256533,0,12637991308797,[(223, 33068954155128),(127, 35734062279032)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨14,8600377054270,0,72936635703551,[(95, 9829548795731)],[351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,4466757784879,0,40200820063911,[(351, 33068954155128),(127, 11233770052264)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨16,4133619269391,0,37202573424519,[(351, 35734062279032),(223, 11233770052264)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(479, 37202573424519),(383, 40200820063911),(255, 12637991308797)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,95,127,223,255,351,383,479]⟩
def initial : Sparse.Cells := [(17, 30, 61281728117010),(16, 6, -176102286040020),(15, 12, -452356529999379),(14, 3, -190659525064587),(13, 12, -167540632863201),(12, 3, -126346257969321),(11, 9, -462007797870552),(10, 3, -220148171451780),(9, 6, -155182374464073),(8, 3, -83816906845545),(7, 3, -145798204332390),(6, 3, -145821195886410),(5, 3, -145839589129626),(4, 1, -48617794687346),(3, 2, -97235589374692),(2, 1, -48620860227882),(1, 1, -48620860227882),(0, 1, -48622392998150)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨15,4,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,3,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10664

namespace NOTTKernel.R10664
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10664

namespace NOTTKernel.R10664
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10664

namespace NOTTKernel.R10664
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10664

namespace NOTTKernel.R10664
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10664

namespace NOTTKernel.R10664
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10664

namespace NOTTKernel.R10664
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,95,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10664
