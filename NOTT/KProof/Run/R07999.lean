import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,63,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015002328636,[],[[50000000000000000,7,5,6],[937625000000000000000,5,6,8],[203118750000000000000,26,8,20,177],[16669254040000000,1,0],[16669254040000000,1,1],[16669254040000000,1,2],[16669254040000000,1,3],[16669254040000000,1,4],[16669254040000000,1,5],[16669254040000000,1,6],[16669254040000000,1,7],[16669254040000000,1,8]]⟩
def wire : List Int := ([9,1,-34381683570140,16,0,0,0,4077377328636,0,0,1,1,1,4075710403232,0,1,0,1666925404,2,1,1,4075710403232,0,1,0,1666925404,3,2,1,4074043477828,0,2,2,3333850808,1,3333850808,5,2,1,4074043477828,0,1,1,3333850808,7,3,1,4072376552424] ++ ([0,2,5,5000776212,3,5000776212,15,4,1,4070709627020,0,1,7,6667701616,31,5,1,6249417701616,0,1,15,-10893540372980,63,6,1,5000776212,0,1,31,37466501552424,95,6,1,9372500776212,0,1,31,-18738498447576,127,7,1,3128083850808,0,2,95,43710918477828,63,-21861581522172] ++ [191,7,1,3333850808,0,1,63,11668477828,255,8,1,3126416925404,0,2,191,-24984664596768,127,13335403232,351,7,1,6246083850808,0,1,95,21884918477828,383,8,1,1666925404,0,2,351,49955335403232,127,25011335403232,511,9,1,0,0,2,383,15002328636,255,28137752328636]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,191,255,351,383,511],16,511,-34381683570140,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4077377328636,0,29754386643180,[],[0,1,2,3,5,7,15,31,63,95,127,191,255,351,383,511]⟩] (HAppend.hAppend [⟨1,4075710403232,0,29752719717776,[(0, 1666925404)],[1,3,5,7,15,31,63,95,127,191,255,351,383,511]⟩] [⟨2,4075710403232,0,29752719717776,[(0, 1666925404)],[2,3,7,15,31,63,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4074043477828,0,29749385866968,[(2, 3333850808),(1, 3333850808)],[3,7,15,31,63,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4074043477828,0,29749385866968,[(1, 3333850808)],[5,7,15,31,63,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4072376552424,0,29744385090756,[(5, 5000776212),(3, 5000776212)],[7,15,31,63,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4070709627020,0,29737717389140,[(7, 6667701616)],[15,31,63,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6249417701616,0,40631257762120,[(15, -10893540372980)],[31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,5000776212,0,3164756209696,[(31, 37466501552424)],[63,127,191,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨9,9372500776212,0,68737256209696,[(31, -18738498447576)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,3128083850808,0,25026337731868,[(95, 43710918477828),(63, -21861581522172)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,3333850808,0,3153087731868,[(63, 11668477828)],[191,255,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,3126416925404,0,28137752328636,[(191, -24984664596768),(127, 13335403232)],[255,511]⟩] (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨13,6246083850808,0,49970337731868,[(95, 21884918477828)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,1666925404,0,15002328636,[(351, 49955335403232),(127, 25011335403232)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,0,0,[(383, 15002328636),(255, 28137752328636)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,63,95,127,191,255,351,383]⟩
def initial : Sparse.Cells := [(15, 18, 29118655314720),(14, 9, 23778306699636),(13, 3, -126336403976484),(12, 9, -248034443300364),(11, 3, -23341153976484),(10, 6, -149819307952968),(9, 3, -191991159409968),(8, 3, -23376159409968),(7, 3, -135775664067240),(6, 3, -103095042948300),(5, 3, -103115046053148),(4, 1, -34376682793928),(3, 2, -68753365587856),(2, 1, -34380016644736),(1, 1, -34380016644736),(0, 1, -34381683570140)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,10,[]⟩,⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,8,[]⟩,⟨7,7,[]⟩,⟨15,6,[]⟩,⟨31,5,[]⟩,⟨63,4,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07999

namespace NOTTKernel.R07999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07999

namespace NOTTKernel.R07999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07999

namespace NOTTKernel.R07999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07999

namespace NOTTKernel.R07999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07999

namespace NOTTKernel.R07999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07999

namespace NOTTKernel.R07999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,63,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07999
