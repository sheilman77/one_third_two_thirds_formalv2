import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002629703783,[],[[485227450367400000,0,1,2],[484133187431600000,0,3,4],[15319681100500000000,25,6,20,157],[3756719690000000,1,0],[3756719690000000,1,1],[3756719690000000,1,2],[3756719690000000,1,3],[3756719690000000,1,4],[3756719690000000,1,5],[3756719690000000,1,6]]⟩
def wire : List Int := ([7,1,-5654041603394,14,0,0,0,309023325793,0,0,1,1,1,308647653824,0,1,0,375671969,2,1,1,308647653824,0,1,0,375671969,3,2,1,308271981855,0,2,2,751343938,1,751343938,5,2,1,308271981855,0,1,1,4853025847612,7,3,1,307896309886] ++ ([0,2,5,1127015907,3,1127015907,13,3,1,307896309886,0,1,5,1127015907,15,4,1,307520637917,0,2,13,1502687876,7,1502687876,19,3,1,307896309886,0,1,3,4842458890223,23,4,1,307520637917,0,2,19,1502687876,7,4842834562192,31,5,1,307144965948,0,2] ++ [23,1878359845,15,1878359845,47,5,1,307144965948,0,1,15,1878359845,63,6,1,306769293979,0,2,47,2254031814,31,2254031814,127,7,1,0,0,1,63,2147385057853]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,127],14,127,-5654041603394,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,309023325793,0,2155274169202,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,127]⟩] (HAppend.hAppend [⟨1,308647653824,0,2154898497233,[(0, 375671969)],[1,3,5,7,13,15,19,23,31,47,63,127]⟩] [⟨2,308647653824,0,2154898497233,[(0, 375671969)],[2,3,7,15,19,23,31,47,63,127]⟩])) (HAppend.hAppend [⟨3,308271981855,0,2154147153295,[(2, 751343938),(1, 751343938)],[3,7,15,19,23,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,308271981855,0,2154147153295,[(1, 4853025847612)],[5,7,13,15,23,31,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,307896309886,0,2153020137388,[(5, 1127015907),(3, 1127015907)],[7,15,23,31,47,63,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨6,307896309886,0,2153020137388,[(5, 1127015907)],[13,15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,307520637917,0,2151517449512,[(13, 1502687876),(7, 1502687876)],[15,31,47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,307896309886,0,2153020137388,[(3, 4842458890223)],[19,23,31,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨9,307520637917,0,2151517449512,[(19, 1502687876),(7, 4842834562192)],[23,31,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,307144965948,0,2149639089667,[(23, 1878359845),(15, 1878359845)],[31,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,307144965948,0,2149639089667,[(15, 1878359845)],[47,63,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,306769293979,0,2147385057853,[(47, 2254031814),(31, 2254031814)],[63,127]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,0,0,0,[(63, 2147385057853)],[127]⟩])))))).toArray,[1,2,3,5,7,13,15,19,23,31,47,63]⟩
def initial : Sparse.Cells := [(13, 13, 2984055245454),(12, 13, -24931950506635),(11, 4, -12889077088088),(10, 9, -12072175832129),(9, 5, 807509456734),(8, 2, -1620911394528),(7, 4, -12896590527468),(6, 1, -799513067906),(5, 3, -12103088211066),(4, 1, -800640083813),(3, 2, -11305829174974),(2, 1, -5653665931425),(1, 1, -5653665931425),(0, 1, -5654041603394)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,30,[]⟩,⟨2,63,[]⟩]
def batchB002 : List Choice := [⟨3,25,[]⟩,⟨5,5,[]⟩,⟨7,8,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R07470

namespace NOTTKernel.R07470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07470

namespace NOTTKernel.R07470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07470

namespace NOTTKernel.R07470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07470

namespace NOTTKernel.R07470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07470

namespace NOTTKernel.R07470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07470

namespace NOTTKernel.R07470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R07470

namespace NOTTKernel.R07470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07470
