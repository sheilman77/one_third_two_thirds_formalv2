import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,127,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034841191734,[],[[50000000000000000,7,4,5],[212500714285700000,26,7,20000,163707],[37499285714300000000,26,8,20,177],[38712435260000000,1,0],[38712435260000000,1,1],[38712435260000000,1,2],[38712435260000000,1,3],[38712435260000000,1,4],[38712435260000000,1,5],[38712435260000000,1,6],[38712435260000000,1,7],[38712435260000000,1,8]]⟩
def wire : List Int := (([9,1,-39981067994464,17,0,0,0,5034841191734,0,0,1,1,1,5030969948208,0,1,0,3871243526,2,1,1,5030969948208,0,1,0,3871243526,3,2,1,5027098704682,0,2,2,7742487052,1,7742487052,5,2,1,5027098704682,0,1,1,7742487052,7,3,1,5023227461156] ++ [0,2,5,11613730578,3,11613730578,15,4,1,6262106217630,0,1,7,-4955515025896,31,5,1,15484974104,0,1,15,31233106217630,47,5,1,11258234974104,0,1,15,-24980643782370,63,6,1,5011613730578,0,2,47,37479727461156,31,-29976772538844,95,6,1,11613730578,0,1,31,23227461156]) ++ ([127,7,1,5007742487052,0,2,95,-34972901295318,63,27098704682,255,8,1,753856957812,0,1,127,34031084233920,303,6,1,10504378016292,0,1,47,4523141746872,319,7,1,4257756772766,0,2,303,43726348704682,63,5276998704684,383,8,1,4253885529240,0,2,319,30969948208,127,6030855662496,511,9] ++ [1,0,0,2,383,38284969763160,255,6784712620308]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,255,303,319,383,511],17,511,-39981067994464,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5034841191734,0,32166941672956,[],[0,1,2,3,5,7,15,31,47,63,95,127,255,303,319,383,511]⟩] (HAppend.hAppend [⟨1,5030969948208,0,32163070429430,[(0, 3871243526)],[1,3,5,7,15,31,47,63,95,127,255,303,319,383,511]⟩] [⟨2,5030969948208,0,32163070429430,[(0, 3871243526)],[2,3,7,15,31,47,63,95,127,255,303,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5027098704682,0,32155327942378,[(2, 7742487052),(1, 7742487052)],[3,7,15,31,47,63,95,127,255,303,319,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5027098704682,0,32155327942378,[(1, 7742487052)],[5,7,15,31,47,63,95,127,255,303,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5023227461156,0,32143714211800,[(5, 11613730578),(3, 11613730578)],[7,15,31,47,63,95,127,255,303,319,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,6262106217630,0,37099229237696,[(7, -4955515025896)],[15,31,47,63,95,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,15484974104,0,5866123020066,[(15, 31233106217630)],[31,63,95,127,255,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,11258234974104,0,78322623020066,[(15, -24980643782370)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,5011613730578,0,40842895558910,[(47, 37479727461156),(31, -29976772538844)],[63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,11613730578,0,5842895558910,[(31, 23227461156)],[95,127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,5007742487052,0,40815796854228,[(95, -34972901295318),(63, 27098704682)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,753856957812,0,6784712620308,[(127, 34031084233920)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,10504378016292,0,82042288416050,[(47, 4523141746872)],[303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,4257756772766,0,38315939711368,[(303, 43726348704682),(63, 5276998704684)],[319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,4253885529240,0,38284969763160,[(319, 30969948208),(127, 6030855662496)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,0,0,0,[(383, 38284969763160),(255, 6784712620308)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,255,303,319,383]⟩
def initial : Sparse.Cells := [(16, 27, 101660525033556),(15, 18, -580870043809752),(14, 9, -261485415724464),(13, 3, -196112572784106),(12, 9, -67661300476344),(11, 9, -373941058581624),(10, 3, -40971065641254),(9, 6, -228213881282508),(8, 3, -209681998024722),(7, 3, -41040748024722),(6, 3, -134740066677612),(5, 3, -119873521599924),(4, 1, -39969454263886),(3, 2, -79938908527772),(2, 1, -39977196750938),(1, 1, -39977196750938),(0, 1, -39981067994464)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,12,[]⟩,⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,14,[]⟩,⟨7,13,[]⟩,⟨15,8,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07961

namespace NOTTKernel.R07961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07961

namespace NOTTKernel.R07961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07961

namespace NOTTKernel.R07961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07961

namespace NOTTKernel.R07961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07961

namespace NOTTKernel.R07961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07961

namespace NOTTKernel.R07961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,127,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07961
