import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,127,7],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10078157402578,[],[[50000000000000000,7,7,8],[5000000000000000000,27,9418],[86841558420000000,1,0],[86841558420000000,1,1],[86841558420000000,1,2],[86841558420000000,1,3],[86841558420000000,1,4],[86841558420000000,1,5],[86841558420000000,1,6],[86841558420000000,1,7],[86841558420000000,1,8]]⟩
def wire : List Int := (([9,6,-42796831090475,30,0,0,0,5078157402578,-30000000000000,0,1,1,0,5069473246736,-30000000000000,1,0,8684155842,2,1,1,5069473246736,0,1,0,8684155842,3,2,1,5060789090894,0,2,2,17368311684,1,17368311684,5,2,1,5060789090894,-30000000000000,1,1,17368311684,7,3,1,6294854935052] ++ ([0,2,5,-3702197532474,3,-3702197532474,9,2,1,5060789090894,-30000000000000,1,1,17368311684,11,3,1,5052104935052,0,2,9,26052467526,3,26052467526,13,3,1,5052104935052,-30000000000000,2,9,26052467526,5,26052467526,15,4,1,6286170779210,0,3,13,-4936263376632,11,-4936263376632,7,34736623368,23,4] ++ [1,6286170779210,0,1,7,34736623368,31,5,1,6277486623368,0,2,23,43420779210,15,43420779210,39,4,1,6286170779210,0,1,7,34736623368,47,5,1,6277486623368,0,2,39,43420779210,15,43420779210,55,5,1,6277486623368,0,2,39,43420779210,23,43420779210,63,6,1,6268802467526])) ++ (([0,3,55,52104935052,47,52104935052,31,52104935052,95,6,1,6268802467526,0,1,31,52104935052,127,7,1,6260118311684,0,2,95,60789090894,63,60789090894,255,8,1,8684155842,0,1,127,50011473246736,263,4,1,6286170779210,0,1,7,34736623368,271,5,1,6277486623368,0,2] ++ [263,43420779210,15,43420779210,279,5,1,6277486623368,0,2,263,43420779210,23,43420779210,287,6,1,6268802467526,0,3,279,52104935052,271,52104935052,31,52104935052,295,5,1,6277486623368,0,2,263,43420779210,39,43420779210,303,6,1,6268802467526,0,3,295,52104935052,271,52104935052,47,52104935052]) ++ ([311,6,1,6268802467526,0,3,295,52104935052,279,52104935052,55,52104935052,319,7,1,6260118311684,0,4,311,60789090894,303,60789090894,287,60789090894,63,60789090894,351,7,1,6260118311684,0,2,287,60789090894,95,60789090894,383,8,1,6251434155842,0,3,351,69473246736,319,69473246736,127,69473246736] ++ [511,9,1,0,0,2,383,56262907402578,255,78157402578])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,263,271,279,287,295,303,311,319,351,383,511],30,511,-42796831090475,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5078157402578,-30000000000000,45361787012890,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,263,271,279,287,295,303,311,319,351,383,511]⟩] (HAppend.hAppend [⟨1,5069473246736,-30000000000000,45353102857048,[(0, 8684155842)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,263,271,279,287,295,303,311,319,351,383,511]⟩] [⟨2,5069473246736,0,45353102857048,[(0, 8684155842)],[2,3,7,11,15,23,31,39,47,55,63,95,127,255,263,271,279,287,295,303,311,319,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5060789090894,0,45335734545364,[(2, 17368311684),(1, 17368311684)],[3,7,11,15,23,31,39,47,55,63,95,127,255,263,271,279,287,295,303,311,319,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5060789090894,-30000000000000,45335734545364,[(1, 17368311684)],[5,7,13,15,23,31,39,47,55,63,95,127,255,263,271,279,287,295,303,311,319,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6294854935052,0,50280682077838,[(5, -3702197532474),(3, -3702197532474)],[7,15,23,31,39,47,55,63,95,127,255,263,271,279,287,295,303,311,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,5060789090894,-30000000000000,45335734545364,[(1, 17368311684)],[9,11,13,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5052104935052,0,45309682077838,[(9, 26052467526),(3, 26052467526)],[11,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5052104935052,-30000000000000,45309682077838,[(9, 26052467526),(5, 26052467526)],[13,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6286170779210,0,50245945454470,[(13, -4936263376632),(11, -4936263376632),(7, 34736623368)],[15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6286170779210,0,50245945454470,[(7, 34736623368)],[23,31,55,63,95,127,255,279,287,311,319,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,6277486623368,0,50202524675260,[(23, 43420779210),(15, 43420779210)],[31,63,95,127,255,287,319,351,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,6286170779210,0,50245945454470,[(7, 34736623368)],[39,47,55,63,127,255,295,303,311,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,6277486623368,0,50202524675260,[(39, 43420779210),(15, 43420779210)],[47,63,127,255,303,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,6277486623368,0,50202524675260,[(39, 43420779210),(23, 43420779210)],[55,63,127,255,311,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6268802467526,0,50150419740208,[(55, 52104935052),(47, 52104935052),(31, 52104935052)],[63,127,255,319,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,6268802467526,0,50150419740208,[(31, 52104935052)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,6260118311684,0,50089630649314,[(95, 60789090894),(63, 60789090894)],[127,255,383,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨18,8684155842,0,78157402578,[(127, 50011473246736)],[255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6286170779210,0,56488695454470,[(7, 34736623368)],[263,271,279,287,295,303,311,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,6277486623368,0,56445274675260,[(263, 43420779210),(15, 43420779210)],[271,287,303,319,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,6277486623368,0,56445274675260,[(263, 43420779210),(23, 43420779210)],[279,287,311,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,6268802467526,0,56393169740208,[(279, 52104935052),(271, 52104935052),(31, 52104935052)],[287,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,6277486623368,0,56445274675260,[(263, 43420779210),(39, 43420779210)],[295,303,311,319,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,6268802467526,0,56393169740208,[(295, 52104935052),(271, 52104935052),(47, 52104935052)],[303,319,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,6268802467526,0,56393169740208,[(295, 52104935052),(279, 52104935052),(55, 52104935052)],[311,319,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,6260118311684,0,56332380649314,[(311, 60789090894),(303, 60789090894),(287, 60789090894),(63, 60789090894)],[319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,6260118311684,0,56332380649314,[(287, 60789090894),(95, 60789090894)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,6251434155842,0,56262907402578,[(351, 69473246736),(319, 69473246736),(127, 69473246736)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨29,0,0,0,[(383, 56262907402578),(255, 78157402578)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,263,271,279,287,295,303,311,319,351,383]⟩
def initial : Sparse.Cells := [(29, 219, 1864376347008885),(28, 180, -8392806266429340),(27, 39, -1823636314349061),(26, 102, -4758038822143698),(25, 18, -834168848720274),(24, 28, -1310023486898204),(23, 6, -278368912517070),(22, 28, -1310023486898204),(21, 6, -278368912517070),(20, 11, -516556756281295),(19, 3, -139314718596165),(18, 39, 126811142273643),(17, 39, -1823636314349061),(16, 11, -515983601995723),(15, 28, -1310023486898204),(14, 6, -278368912517070),(13, 11, -516556756281295),(12, 3, -139314718596165),(11, 11, -516556756281295),(10, 3, -139314718596165),(9, 8, -377719666256440),(8, 2, -145489452310846),(7, 3, -128234178466269),(6, 1, -72770778622949),(5, 3, -139418928466269),(4, 1, -72770778622949),(3, 2, -85541557245898),(2, 1, -42788146934633),(1, 1, -72788146934633),(0, 1, -72796831090475)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨295,0,[]⟩,⟨303,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06267

namespace NOTTKernel.R06267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06267

namespace NOTTKernel.R06267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06267

namespace NOTTKernel.R06267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06267

namespace NOTTKernel.R06267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06267

namespace NOTTKernel.R06267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06267

namespace NOTTKernel.R06267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,127,7],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06267
