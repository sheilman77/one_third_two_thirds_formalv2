import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,0,11],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003920668236,[],[[67136648166500000,0,1,2],[282605260844200000,0,2,3],[369028399134700000,0,3,4],[259706579911000000,0,4,5],[2158845641420000000,1,5],[6534447060000000,1,0],[6534447060000000,1,1],[6534447060000000,1,2],[6534447060000000,1,3],[6534447060000000,1,4]]⟩
def wire : List Int := (([6,3,-4868332872125,24,0,0,0,219151787672,0,0,1,1,1,218498342966,0,1,0,653444706,2,1,1,218498342966,0,1,0,653444706,3,2,1,217844898260,0,2,2,1306889412,1,1306889412,5,2,1,217844898260,0,1,1,672673371077,7,3,1,217191453554] ++ ([0,2,5,1960334118,3,1960334118,9,2,1,217844898260,0,1,1,2827359497854,11,3,1,217191453554,0,2,9,1960334118,3,2828012942560,13,3,1,217191453554,0,2,9,673326815783,5,1960334118,15,4,1,216538008848,0,3,13,2613778824,11,2613778824,7,2613778824,16,1] ++ [1,218498342966,0,1,0,3690937436053,17,2,1,217844898260,0,2,16,1306889412,1,3691590880759,18,2,1,217844898260,0,2,16,1306889412,2,3691590880759,19,3,1,217191453554,0,3,18,1960334118,17,1960334118,3,3692244325465,21,3,1,217191453554,0,2,17,673326815783,5,3692244325465])) ++ ([23,4,1,216538008848,0,3,21,2613778824,19,2613778824,7,3692897770171,25,3,1,217191453554,0,2,17,2828012942560,9,1960334118,27,4,1,216538008848,0,3,25,2613778824,19,2828666387266,11,2613778824,29,4,1,216538008848,0,3,25,673980260489,21,2613778824,13,2613778824,31,5] ++ ([1,215884564142,0,4,29,3267223530,27,3267223530,23,3267223530,15,3267223530,43,4,1,1306889412,0,1,11,3460604055678,47,5,1,653444706,0,2,43,3267223530,15,3676488619820,59,5,1,653444706,0,2,43,3267223530,27,1079422820710,63,6,1,0,0,3,59,3920668236] ++ [47,3920668236,31,1295307384852])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,43,47,59,63],24,63,-4868332872125,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,219151787672,0,1305109055442,[],[0,1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,43,47,59,63]⟩] [⟨1,218498342966,0,1304455610736,[(0, 653444706)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,43,47,59,63]⟩]) (HAppend.hAppend [⟨2,218498342966,0,1304455610736,[(0, 653444706)],[2,3,7,11,15,18,19,23,27,31,43,47,59,63]⟩] (HAppend.hAppend [⟨3,217844898260,0,1303148721324,[(2, 1306889412),(1, 1306889412)],[3,7,11,15,19,23,27,31,43,47,59,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,217844898260,0,1303148721324,[(1, 672673371077)],[5,7,13,15,21,23,29,31,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,217191453554,0,1301188387206,[(5, 1960334118),(3, 1960334118)],[7,15,23,31,47,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,217844898260,0,1087917601888,[(1, 2827359497854)],[9,11,13,15,25,27,29,31,43,47,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,217191453554,0,1085957267770,[(9, 1960334118),(3, 2828012942560)],[11,15,27,31,43,47,59,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,217191453554,0,1301188387206,[(9, 673326815783),(5, 1960334118)],[13,15,29,31,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,216538008848,0,1298574608382,[(13, 2613778824),(11, 2613778824),(7, 2613778824)],[15,31,47,63]⟩] [⟨10,218498342966,0,1304455610736,[(0, 3690937436053)],[16,17,18,19,21,23,25,27,29,31,59,63]⟩]) (HAppend.hAppend [⟨11,217844898260,0,1303148721324,[(16, 1306889412),(1, 3691590880759)],[17,19,21,23,25,27,29,31,59,63]⟩] (HAppend.hAppend [⟨12,217844898260,0,1303148721324,[(16, 1306889412),(2, 3691590880759)],[18,19,23,27,31,59,63]⟩] [⟨13,217191453554,0,1301188387206,[(18, 1960334118),(17, 1960334118),(3, 3692244325465)],[19,23,27,31,59,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,217191453554,0,1301188387206,[(17, 673326815783),(5, 3692244325465)],[21,23,29,31,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,216538008848,0,1298574608382,[(21, 2613778824),(19, 2613778824),(7, 3692897770171)],[23,31,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨16,217191453554,0,1085957267770,[(17, 2828012942560),(9, 1960334118)],[25,27,29,31,59,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨17,216538008848,0,1083343488946,[(25, 2613778824),(19, 2828666387266),(11, 2613778824)],[27,31,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,216538008848,0,1298574608382,[(25, 673980260489),(21, 2613778824),(13, 2613778824)],[29,31,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,215884564142,0,1295307384852,[(29, 3267223530),(27, 3267223530),(23, 3267223530),(15, 3267223530)],[31,63]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨20,1306889412,0,7187891766,[(11, 3460604055678)],[43,47,59,63]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨21,653444706,0,3920668236,[(43, 3267223530),(15, 3676488619820)],[47,63]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨22,653444706,0,3920668236,[(43, 3267223530),(27, 1079422820710)],[59,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,0,0,0,[(59, 3920668236),(47, 3920668236),(31, 1295307384852)],[63]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,43,47,59]⟩
def initial : Sparse.Cells := [(23, 66, 46856931403495),(22, 15, 22322931031103),(21, 11, 8112366488086),(20, 3, 4266733380693),(19, 40, -35492598883910),(18, 8, -3767825156697),(17, 12, 5093322131300),(16, 3, 1265489196353),(15, 12, -11372707277956),(14, 3, -1508285192631),(13, 6, -7044769275252),(12, 2, -2352177093320),(11, 2, -2352177093320),(10, 1, -1177395436072),(9, 8, -25576077521757),(8, 2, -5560038836006),(7, 3, -6115078786341),(6, 1, -2040319929565),(5, 3, -13921870130002),(4, 1, -4195006056342),(3, 2, -9732745076014),(2, 1, -4867679427419),(1, 1, -4867679427419),(0, 1, -4868332872125)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,56,[]⟩,⟨2,34,[33]⟩]
def batchB002 : List Choice := [⟨3,13,[12]⟩,⟨5,21,[18]⟩,⟨7,9,[6]⟩,⟨9,4,[]⟩,⟨11,2,[]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R00164

namespace NOTTKernel.R00164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00164

namespace NOTTKernel.R00164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00164

namespace NOTTKernel.R00164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00164

namespace NOTTKernel.R00164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00164

namespace NOTTKernel.R00164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00164

namespace NOTTKernel.R00164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R00164

namespace NOTTKernel.R00164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,0,11],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00164
