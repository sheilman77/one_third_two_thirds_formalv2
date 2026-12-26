import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,47,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003387550204,[],[[672151341897700000,0,6,7],[14106847541310000,7,7,8],[93390091344650000000,26,8,20,177],[3763944670000000,1,0],[3763944670000000,1,1],[3763944670000000,1,2],[3763944670000000,1,3],[3763944670000000,1,4],[3763944670000000,1,5],[3763944670000000,1,6],[3763944670000000,1,7],[3763944670000000,1,8]]⟩
def wire : List Int := (([9,1,-18324590399372,25,0,0,0,1871189377095,0,0,1,1,1,1870812982628,0,1,0,376394467,2,1,1,1870812982628,0,1,0,376394467,3,2,1,1870436588161,0,2,2,752788934,1,752788934,5,2,1,1870436588161,0,1,1,752788934,7,3,1,1870060193694] ++ [0,2,5,1129183401,3,1129183401,11,3,1,1870060193694,0,1,3,1129183401,15,4,1,1869683799227,0,2,11,1505577868,7,1505577868,21,3,1,1870060193694,0,1,5,1129183401,23,4,1,1869683799227,0,2,21,1505577868,7,1505577868,31,5,1,1869307404760,0,2]) ++ ([23,1881972335,15,1881972335,47,5,1,2219933100400,0,1,15,-1751246505865,63,6,1,2219556705933,0,2,47,2258366802,31,-2101495807038,87,5,1,1869307404760,0,1,23,1881972335,95,6,1,1868931010293,0,2,87,2258366802,31,2258366802,127,7,1,2219180311466,0,2,95,-2451745108211] ++ ([63,2634761269,175,6,1,458246256163,0,1,47,17291634484399,191,7,1,457869861696,0,2,175,2634761269,63,19053321328636,255,8,1,457493467229,0,2,191,3011155736,127,14093494753896,303,6,1,1762439633171,0,1,47,2744960803374,319,7,1,1762063238704,0,2,303,2634761269,63,3202454270603] ++ [383,8,1,1761686844237,0,2,319,3011155736,127,3659947737832,431,7,1,752788934,0,2,303,19053321328636,175,3202454270603,447,8,1,376394467,0,3,431,3011155736,319,20815008172873,191,3659947737832,511,9,1,0,0,3,447,3387550203,383,15855181598133,255,4117441205061])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,303,319,383,431,447,511],25,511,-18324590399372,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1871189377095,0,15767095134553,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,303,319,383,431,447,511]⟩] [⟨1,1870812982628,0,15766718740086,[(0, 376394467)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,303,319,383,431,447,511]⟩]) (HAppend.hAppend [⟨2,1870812982628,0,15766718740086,[(0, 376394467)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend [⟨3,1870436588161,0,15765965951152,[(2, 752788934),(1, 752788934)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1870436588161,0,15765965951152,[(1, 752788934)],[5,7,15,21,23,31,47,63,87,95,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1870060193694,0,15764836767751,[(5, 1129183401),(3, 1129183401)],[7,15,23,31,47,63,87,95,127,175,191,255,303,319,383,431,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,1870060193694,0,15764836767751,[(3, 1129183401)],[11,15,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,1869683799227,0,15763331189883,[(11, 1505577868),(7, 1505577868)],[15,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1870060193694,0,15764836767751,[(5, 1129183401)],[21,23,31,63,87,95,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1869683799227,0,15763331189883,[(21, 1505577868),(7, 1505577868)],[23,31,63,87,95,127,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,1869307404760,0,15761449217548,[(23, 1881972335),(15, 1881972335)],[31,63,95,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,2219933100400,0,18215829087028,[(15, -1751246505865)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,2219556705933,0,18213570720226,[(47, 2258366802),(31, -2101495807038)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 23 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,1869307404760,0,15761449217548,[(23, 1881972335)],[87,95,127,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,1868931010293,0,15759190850746,[(87, 2258366802),(31, 2258366802)],[95,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,2219180311466,0,18210935958957,[(95, -2451745108211),(63, 2634761269)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨16,458246256163,0,3208852976542,[(47, 17291634484399)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,457869861696,0,3663335288035,[(175, 2634761269),(63, 19053321328636)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,457493467229,0,4117441205061,[(191, 3011155736),(127, 14093494753896)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨19,1762439633171,0,15860827515138,[(47, 2744960803374)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,1762063238704,0,15858192753869,[(303, 2634761269),(63, 3202454270603)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,1761686844237,0,15855181598133,[(319, 3011155736),(127, 3659947737832)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨22,752788934,0,6398705939,[(303, 19053321328636),(175, 3202454270603)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,376394467,0,3387550203,[(431, 3011155736),(319, 20815008172873),(191, 3659947737832)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 3387550203),(383, 15855181598133),(255, 4117441205061)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,303,319,383,431,447]⟩
def initial : Sparse.Cells := [(24, 140, 51591274968435),(23, 48, 118598780378436),(22, 10, 10741124829390),(21, 46, -781131016708992),(20, 19, -325921062764648),(19, 5, -86635560785965),(18, 46, -204779740057677),(17, 19, -31275555547061),(16, 5, -13902192380840),(15, 27, -554085754824792),(14, 13, -238116919502345),(13, 4, -73275777929468),(12, 14, -284133035573470),(11, 5, -100360364802835),(10, 9, -164870500341303),(9, 4, -73283305818808),(8, 1, -18322332032570),(7, 5, -91604132273510),(6, 2, -36644664065140),(5, 3, -54966996097710),(4, 1, -18323461215971),(3, 2, -36646922431942),(2, 1, -18324214004905),(1, 1, -18324214004905),(0, 1, -18324590399372)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,14,[]⟩,⟨2,12,[]⟩,⟨3,11,[]⟩,⟨5,11,[]⟩,⟨7,9,[]⟩,⟨11,7,[]⟩,⟨15,6,[]⟩,⟨21,7,[]⟩,⟨23,6,[]⟩]
def batchB009 : List Choice := [⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨87,4,[]⟩,⟨95,3,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R07225

namespace NOTTKernel.R07225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07225

namespace NOTTKernel.R07225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07225

namespace NOTTKernel.R07225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07225

namespace NOTTKernel.R07225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07225

namespace NOTTKernel.R07225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07225

namespace NOTTKernel.R07225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R07225

namespace NOTTKernel.R07225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,47,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07225
