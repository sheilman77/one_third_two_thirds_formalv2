import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,31,9],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009479399602,[],[[267098141141900000,4,1,2],[26709814114190000,7,2,3],[26723356113620000000,1,6],[19870557657440000,7,5,6],[13541999430000000,1,0],[13541999430000000,1,1],[13541999430000000,1,2],[13541999430000000,1,3],[13541999430000000,1,4],[13541999430000000,1,5]]⟩
def wire : List Int := (([7,6,-19789644434861,22,0,0,0,2874908257768,0,0,1,1,0,3731873934386,0,1,0,-856965676618,2,1,1,8125199655,0,1,0,2866783058113,3,2,1,865090876273,0,2,2,-1713931353236,1,5733566116226,5,2,1,2872199857884,0,1,1,1719348153004,7,3,1,5416799771] ++ [0,2,5,8600349174339,3,2579022229506,9,2,1,6895383856438,0,1,1,-6327019844104,11,3,1,4028600798325,0,2,9,8600349174339,3,-9490529766156,13,3,1,6035709779936,0,2,9,2579022229506,5,-9490529766156,15,4,1,3168926721823,0,3,13,11467132232452,11,3438696306008,7,-12654039688208,21,3]) ++ ([1,2870845657941,0,1,5,4062599829,23,4,1,4062599828,0,2,21,11467132232452,7,5416799772,29,4,1,6034355579993,0,2,21,-12654039688208,13,5416799772,31,5,1,3167572521880,0,3,29,14333915290565,23,-15817549610260,15,6770999715,63,6,1,685279845618,0,1,31,14893756057572,73,3] ++ ([1,6210104010820,0,1,9,2055839536854,75,4,1,3343320952707,0,2,73,11467132232452,11,2741119382472,77,4,1,5350429934318,0,2,73,3438696306008,13,2741119382472,79,5,1,2483646876205,0,3,77,14333915290565,75,4298370382510,15,3426399228090,93,5,1,5349075734375,0,2,77,6770999715,29,3426399228090] ++ [95,6,1,2482292676262,0,3,93,17200698348678,79,8125199658,31,4111679073708,127,7,1,0,0,2,95,17376048733834,63,4796958919326])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,63,73,75,77,79,93,95,127],22,127,-19789644434861,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2874908257768,0,7610456100793,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,63,73,75,77,79,93,95,127]⟩] [⟨1,3731873934386,0,12191170512142,[(0, -856965676618)],[1,3,5,7,9,11,13,15,21,23,29,31,63,73,75,77,79,93,95,127]⟩]) (HAppend.hAppend [⟨2,8125199655,0,4743673042680,[(0, 2866783058113)],[2,3,7,11,15,23,31,63,75,79,95,127]⟩] (HAppend.hAppend [⟨3,865090876273,0,6457604395916,[(2, -1713931353236),(1, 5733566116226)],[3,7,11,15,23,31,63,75,79,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2872199857884,0,12478931340749,[(1, 1719348153004)],[5,7,13,15,21,23,29,31,63,77,79,93,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5416799771,0,3878582166410,[(5, 8600349174339),(3, 2579022229506)],[7,15,23,31,63,79,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,6895383856438,0,31736531456960,[(1, -6327019844104)],[9,11,13,15,29,31,63,73,75,77,79,93,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4028600798325,0,23136182282621,[(9, 8600349174339),(3, -9490529766156)],[11,15,31,63,75,79,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,6035709779936,0,31164618209065,[(9, 2579022229506),(5, -9490529766156)],[13,15,29,31,63,77,79,93,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3168926721823,0,19697485976613,[(13, 11467132232452),(11, 3438696306008),(7, -12654039688208)],[15,31,63,79,95,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨10,2870845657941,0,15340297599090,[(5, 4062599829)],[21,23,29,31,63,93,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,4062599828,0,3873165366638,[(21, 11467132232452),(7, 5416799772)],[23,31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,6034355579993,0,34024630267463,[(21, -12654039688208),(13, 5416799772)],[29,31,63,93,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,3167572521880,0,19690714976898,[(29, 14333915290565),(23, -15817549610260),(15, 6770999715)],[31,63,95,127]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,685279845618,0,4796958919326,[(31, 14893756057572)],[63,127]⟩] (List.replicate 9 (default : Site))) (HAppend.hAppend [⟨15,6210104010820,0,33149676548454,[(9, 2055839536854)],[73,75,77,79,93,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,3343320952707,0,21682544316002,[(73, 11467132232452),(11, 2741119382472)],[75,79,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,5350429934318,0,31718089224057,[(73, 3438696306008),(13, 2741119382472)],[77,79,93,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,2483646876205,0,17384173933492,[(77, 14333915290565),(75, 4298370382510),(15, 3426399228090)],[79,95,127]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5349075734375,0,34576747082512,[(77, 6770999715),(29, 3426399228090)],[93,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨20,2482292676262,0,17376048733834,[(93, 17200698348678),(79, 8125199658),(31, 4111679073708)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(95, 17376048733834),(63, 4796958919326)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,63,73,75,77,79,93,95]⟩
def initial : Sparse.Cells := [(21, 51, 82732509442842),(20, 36, -520267311160212),(19, 6, -142888549013088),(18, 15, -224481357871242),(17, 3, -68809254798485),(16, 4, -76131477077654),(15, 1, -24917790418729),(14, 15, -94492317604860),(13, 15, -317898658468440),(12, 3, -84378804898018),(11, 4, -46158521777239),(10, 1, -18923199358646),(9, 8, -167147047221558),(8, 2, -52812399450708),(7, 3, -70904177038793),(6, 1, -26973629955583),(5, 3, -38718705050361),(4, 1, -18927261958475),(3, 2, -33549836725237),(2, 1, -16922861376748),(1, 1, -20646610111479),(0, 1, -19789644434861)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,79,[1,46,48,65,77,78]⟩]
def batchB001 : List Choice := [⟨3,18,[17]⟩,⟨5,12,[]⟩,⟨7,8,[7]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,3,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨63,2,[1]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R03627

namespace NOTTKernel.R03627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03627

namespace NOTTKernel.R03627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03627

namespace NOTTKernel.R03627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03627

namespace NOTTKernel.R03627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03627

namespace NOTTKernel.R03627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03627

namespace NOTTKernel.R03627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R03627

namespace NOTTKernel.R03627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,31,9],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03627
