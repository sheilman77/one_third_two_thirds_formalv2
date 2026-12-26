import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10499
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,127,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013924170711,[],[[49065420560750000,8,7,8],[25467289719625000000,32,8,200,1849,9245,3],[15471300790000000,1,0],[15471300790000000,1,1],[15471300790000000,1,2],[15471300790000000,1,3],[15471300790000000,1,4],[15471300790000000,1,5],[15471300790000000,1,6],[15471300790000000,1,7],[15471300790000000,1,8]]⟩
def wire : List Int := ([9,7,-41471268016108,16,0,0,0,5107382114636,0,0,1,1,0,5105834984557,0,1,0,1547130079,2,1,0,5105834984557,0,1,0,1547130079,3,2,1,5104287854478,0,2,2,3094260158,1,3094260158,5,2,1,5104287854478,0,1,1,3094260158,7,3,1,5102740724399] ++ ([0,2,5,4641390237,3,4641390237,15,4,1,5101193594320,0,1,7,6188520316,23,4,1,5101193594320,0,1,7,6188520316,31,5,1,5099646464241,0,2,23,7735650395,15,7735650395,47,5,1,5099646464241,0,1,15,7735650395,63,6,1,5098099334162,0,2,47,9282780474] ++ [31,9282780474,127,7,1,5096552204083,0,1,63,10829910553,255,8,1,188463017929,0,1,127,39264713489232,319,7,1,4909636316233,0,1,63,1319241125503,383,8,1,4908089186154,0,2,319,12377040632,127,1507704143432,511,9,1,0,0,2,383,44172802675386,255,1696167161361]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,255,319,383,511],16,511,-41471268016108,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5107382114636,0,41004200292805,[],[0,1,2,3,5,7,15,23,31,47,63,127,255,319,383,511]⟩] (HAppend.hAppend [⟨1,5105834984557,0,41002653162726,[(0, 1547130079)],[1,3,5,7,15,23,31,47,63,127,255,319,383,511]⟩] [⟨2,5105834984557,0,41002653162726,[(0, 1547130079)],[2,3,7,15,23,31,47,63,127,255,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5104287854478,0,40999558902568,[(2, 3094260158),(1, 3094260158)],[3,7,15,23,31,47,63,127,255,319,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5104287854478,0,40999558902568,[(1, 3094260158)],[5,7,15,23,31,47,63,127,255,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5102740724399,0,40994917512331,[(5, 4641390237),(3, 4641390237)],[7,15,23,31,47,63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5101193594320,0,40988728992015,[(7, 6188520316)],[15,31,47,63,127,255,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5101193594320,0,40988728992015,[(7, 6188520316)],[23,31,63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5099646464241,0,40980993341620,[(23, 7735650395),(15, 7735650395)],[31,63,127,255,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,5099646464241,0,40980993341620,[(15, 7735650395)],[47,63,127,255,319,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5098099334162,0,40971710561146,[(47, 9282780474),(31, 9282780474)],[63,127,255,319,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,5096552204083,0,40960880650593,[(63, 10829910553)],[127,255,383,511]⟩] (List.replicate 127 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,188463017929,0,1696167161361,[(127, 39264713489232)],[255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,4909636316233,0,44185179716018,[(63, 1319241125503)],[319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,4908089186154,0,44172802675386,[(319, 12377040632),(127, 1507704143432)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,0,0,[(383, 44172802675386),(255, 1696167161361)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,127,255,319,383]⟩
def initial : Sparse.Cells := [(15, 27, 70660199508219),(14, 18, -720246639139002),(13, 9, -361075834430514),(12, 9, -19469113961976),(11, 9, -372851535365064),(10, 9, -372949004560041),(9, 3, -124344183194769),(8, 6, -248688366389538),(7, 3, -124367390145954),(6, 3, -124367390145954),(5, 3, -124385955706902),(4, 1, -41466626625871),(3, 2, -82933253251742),(2, 1, -41469720886029),(1, 1, -41469720886029),(0, 1, -41471268016108)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,2,[1]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10499

namespace NOTTKernel.R10499
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10499

namespace NOTTKernel.R10499
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10499

namespace NOTTKernel.R10499
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10499

namespace NOTTKernel.R10499
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10499

namespace NOTTKernel.R10499
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10499

namespace NOTTKernel.R10499
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,127,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10499
