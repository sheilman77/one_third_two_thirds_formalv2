import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01345
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,127],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021749376573,[],[[50000000000000000,7,5,6],[2276193875381000000000,5,6,8],[136190306230950000000,26,8,20,177],[24165973970000000,1,0],[24165973970000000,1,1],[24165973970000000,1,2],[24165973970000000,1,3],[24165973970000000,1,4],[24165973970000000,1,5],[24165973970000000,1,6],[24165973970000000,1,7],[24165973970000000,1,8]]⟩
def wire : List Int := (([9,4,-22578260247905,20,0,0,0,2745555501192,0,0,1,1,1,2743138903795,0,1,0,2416597397,2,1,1,2743138903795,0,1,0,2416597397,3,2,1,2740722306398,0,2,2,4833194794,1,4833194794,5,2,1,2740722306398,0,1,1,4833194794,7,3,1,2738305709001] ++ [0,2,5,7249792191,3,7249792191,9,2,1,2740722306398,0,1,1,4833194794,11,3,1,2738305709001,0,2,9,7249792191,3,7249792191,13,3,1,2738305709001,0,2,9,7249792191,5,7249792191,15,4,1,2735889111604,0,3,13,9666389588,11,9666389588,7,9666389588,23,4]) ++ ([1,6254832986985,0,1,7,-14066109111936,31,5,1,6252416389588,0,2,23,12082986985,15,-17582636389920,63,6,1,7249792191,0,1,31,37470999584382,87,5,1,6700028638826,0,1,23,-2225978259205,95,6,1,6697612041429,0,2,87,14499584382,31,-2671173911046,127,7,1,452445444032,0,2] ++ [95,43716166181779,63,-3116369562887,191,7,1,4833194794,0,1,63,16916181779,255,8,1,450028846635,0,2,191,-3561565214728,127,19332779176,383,8,1,2416597397,0,1,127,3600230773080,511,9,1,0,0,2,383,21749376573,255,4050259619715]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,383,511],20,511,-22578260247905,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2745555501192,0,20418139755198,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,383,511]⟩] [⟨1,2743138903795,0,20415723157801,[(0, 2416597397)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,383,511]⟩]) (HAppend.hAppend [⟨2,2743138903795,0,20415723157801,[(0, 2416597397)],[2,3,7,11,15,23,31,63,87,95,127,191,255,383,511]⟩] [⟨3,2740722306398,0,20410889963007,[(2, 4833194794),(1, 4833194794)],[3,7,11,15,23,31,63,87,95,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2740722306398,0,20410889963007,[(1, 4833194794)],[5,7,13,15,23,31,63,87,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2738305709001,0,20403640170816,[(5, 7249792191),(3, 7249792191)],[7,15,23,31,63,87,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2740722306398,0,20410889963007,[(1, 4833194794)],[9,11,13,15,31,63,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2738305709001,0,20403640170816,[(9, 7249792191),(3, 7249792191)],[11,15,31,63,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2738305709001,0,20403640170816,[(9, 7249792191),(5, 7249792191)],[13,15,31,63,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,2735889111604,0,20393973781228,[(13, 9666389588),(11, 9666389588),(7, 9666389588)],[15,31,63,95,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6254832986985,0,37988693158133,[(7, -14066109111936)],[23,31,63,87,95,127,191,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6252416389588,0,37976610171148,[(23, 12082986985),(15, -17582636389920)],[31,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,7249792191,0,505610586766,[(31, 37470999584382)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,6700028638826,0,47352645915814,[(23, -2225978259205)],[87,95,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,6697612041429,0,47338146331432,[(87, 14499584382),(31, -2671173911046)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,452445444032,0,3621980149653,[(95, 43716166181779),(63, -3116369562887)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,4833194794,0,488694404987,[(63, 16916181779)],[191,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,450028846635,0,4050259619715,[(191, -3561565214728),(127, 19332779176)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨18,2416597397,0,21749376573,[(127, 3600230773080)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨19,0,0,0,[(383, 21749376573),(255, 4050259619715)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,383]⟩
def initial : Sparse.Cells := [(19, 61, 143336594032916),(18, 25, 72131656383475),(17, 36, -75148143074624),(16, 11, -18580132248491),(15, 25, -17874112943525),(14, 14, -576854164048614),(13, 3, -116567544103992),(12, 11, -18766210248060),(11, 11, -430947205676262),(10, 3, -109889609326377),(9, 8, -180432754191480),(8, 2, -45127521327046),(7, 3, -67691281990569),(6, 1, -22571010455714),(5, 3, -67691281990569),(4, 1, -22571010455714),(3, 2, -45142020911428),(2, 1, -22575843650508),(1, 1, -22575843650508),(0, 1, -22578260247905)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,4,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01345

namespace NOTTKernel.R01345
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01345

namespace NOTTKernel.R01345
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01345

namespace NOTTKernel.R01345
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01345

namespace NOTTKernel.R01345
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01345

namespace NOTTKernel.R01345
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01345

namespace NOTTKernel.R01345
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,127],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01345
