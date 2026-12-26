import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,127,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10085805843247,[],[[50000000000000000,8,7,8],[250000000000000000000,26,8,20,177],[95339825830000000,1,0],[95339825830000000,1,1],[95339825830000000,1,2],[95339825830000000,1,3],[95339825830000000,1,4],[95339825830000000,1,5],[95339825830000000,1,6],[95339825830000000,1,7],[95339825830000000,1,8]]⟩
def wire : List Int := ([9,1,-33997225173137,16,0,0,0,5085805843247,0,0,1,1,1,5076271860664,0,1,0,9533982583,2,1,1,5076271860664,0,1,0,9533982583,3,2,1,5066737878081,0,2,2,19067965166,1,19067965166,5,2,1,5066737878081,0,1,1,19067965166,7,3,1,5057203895498] ++ ([0,2,5,28601947749,3,28601947749,15,4,1,5047669912915,0,1,7,38135930332,31,5,1,5038135930332,0,1,15,47669912915,63,6,1,5028601947749,0,1,31,57203895498,127,7,1,5019067965166,0,1,63,66737878081,255,8,1,9533982583,0,1,127,40076271860664,271,5] ++ [1,5038135930332,0,1,15,47669912915,287,6,1,5028601947749,0,2,271,57203895498,31,57203895498,319,7,1,5019067965166,0,2,287,66737878081,63,66737878081,383,8,1,5009533982583,0,2,319,76271860664,127,76271860664,511,9,1,0,0,2,383,45085805843247,255,85805843247]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,255,271,287,319,383,511],16,511,-33997225173137,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5085805843247,0,40429029216235,[],[0,1,2,3,5,7,15,31,63,127,255,271,287,319,383,511]⟩] (HAppend.hAppend [⟨1,5076271860664,0,40419495233652,[(0, 9533982583)],[1,3,5,7,15,31,63,127,255,271,287,319,383,511]⟩] [⟨2,5076271860664,0,40419495233652,[(0, 9533982583)],[2,3,7,15,31,63,127,255,271,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5066737878081,0,40400427268486,[(2, 19067965166),(1, 19067965166)],[3,7,15,31,63,127,255,271,287,319,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5066737878081,0,40400427268486,[(1, 19067965166)],[5,7,15,31,63,127,255,271,287,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5057203895498,0,40371825320737,[(5, 28601947749),(3, 28601947749)],[7,15,31,63,127,255,271,287,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5047669912915,0,40333689390405,[(7, 38135930332)],[15,31,63,127,255,271,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5038135930332,0,40286019477490,[(15, 47669912915)],[31,63,127,255,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,5028601947749,0,40228815581992,[(31, 57203895498)],[63,127,255,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨9,5019067965166,0,40162077703911,[(63, 66737878081)],[127,255,383,511]⟩] (List.replicate 127 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,9533982583,0,85805843247,[(127, 40076271860664)],[255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,5038135930332,0,45286019477490,[(15, 47669912915)],[271,287,319,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,5028601947749,0,45228815581992,[(271, 57203895498),(31, 57203895498)],[287,319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,5019067965166,0,45162077703911,[(287, 66737878081),(63, 66737878081)],[319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,5009533982583,0,45085805843247,[(319, 76271860664),(127, 76271860664)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,0,0,[(383, 45085805843247),(255, 85805843247)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,63,127,255,271,287,319,383]⟩
def initial : Sparse.Cells := [(15, 15, 156477060646470),(14, 12, -403848021601788),(13, 9, -303572462947317),(12, 6, -202782069233364),(11, 3, -101562646303176),(10, 3, 19037994599553),(9, 3, -101190820982439),(8, 3, -101391034616682),(7, 3, -101562646303176),(6, 3, -101705656041921),(5, 3, -101820063832917),(4, 1, -33968623225388),(3, 2, -67937246450776),(2, 1, -33987691190554),(1, 1, -33987691190554),(0, 1, -33997225173137)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08028

namespace NOTTKernel.R08028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08028

namespace NOTTKernel.R08028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08028

namespace NOTTKernel.R08028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08028

namespace NOTTKernel.R08028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08028

namespace NOTTKernel.R08028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08028

namespace NOTTKernel.R08028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,127,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08028
