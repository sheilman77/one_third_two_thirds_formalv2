import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07946
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,63,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008550498024,[],[[139300779826100000,2,6,7],[32810422663540000,7,7,8],[196647106856200000000,26,8,20,177],[9500553360000000,1,0],[9500553360000000,1,1],[9500553360000000,1,2],[9500553360000000,1,3],[9500553360000000,1,4],[9500553360000000,1,5],[9500553360000000,1,6],[9500553360000000,1,7],[9500553360000000,1,8]]⟩
def wire : List Int := (([9,1,-31916114593725,20,0,0,0,3941492635147,0,0,1,1,1,3940542579811,0,1,0,950055336,2,1,1,3940542579811,0,1,0,950055336,3,2,1,3939592524475,0,2,2,1900110672,1,1900110672,5,2,1,3939592524475,0,1,1,1900110672,7,3,1,3938642469139] ++ [0,2,5,2850166008,3,2850166008,15,4,1,3937692413803,0,1,7,3800221344,31,5,1,4752245413770,0,1,15,-4072764999835,47,5,1,3936742358467,0,1,15,4750276680,63,6,1,4751295358434,0,2,47,-4887317999802,31,5700332016,95,6,1,1965279761912,0,1,31,16721793911148]) ++ ([127,7,1,1964329706576,0,2,95,6650387352,63,19508759563006,191,7,1,3439815577964,0,1,63,9180358463290,255,8,1,652849926106,0,2,191,22295725214864,127,10491838243760,287,6,1,4099395487664,0,1,31,3917099556636,319,7,1,4098445432328,0,2,287,6650387352,63,4569949482742,351,7] ++ [1,1312429835806,0,2,287,19508759563006,95,4569949482742,383,8,1,1311479780470,0,3,351,7600442688,319,22295725214864,127,5222799408848,447,8,1,2786965651858,0,2,319,10491838243760,191,5222799408848,511,9,1,0,0,3,447,25082690866722,383,11803318024230,255,5875649334954]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,191,255,287,319,351,383,447,511],20,511,-31916114593725,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3941492635147,0,29032667430739,[],[0,1,2,3,5,7,15,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] [⟨1,3940542579811,0,29031717375403,[(0, 950055336)],[1,3,5,7,15,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,3940542579811,0,29031717375403,[(0, 950055336)],[2,3,7,15,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] [⟨3,3939592524475,0,29029817264731,[(2, 1900110672),(1, 1900110672)],[3,7,15,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3939592524475,0,29029817264731,[(1, 1900110672)],[5,7,15,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3938642469139,0,29026967098723,[(5, 2850166008),(3, 2850166008)],[7,15,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3937692413803,0,29023166877379,[(7, 3800221344)],[15,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,4752245413770,0,33095931877214,[(15, -4072764999835)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,3936742358467,0,30988929141918,[(15, 4750276680)],[47,63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,4751295358434,0,35876247141720,[(47, -4887317999802),(31, 5700332016)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,1965279761912,0,16374137966066,[(31, 16721793911148)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,1964329706576,0,16367487578714,[(95, 6650387352),(63, 19508759563006)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,3439815577964,0,28171374549818,[(63, 9180358463290)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,652849926106,0,5875649334954,[(191, 22295725214864),(127, 10491838243760)],[255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,4099395487664,0,31319678029924,[(31, 3917099556636)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4098445432328,0,34099043239094,[(287, 6650387352),(63, 4569949482742)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,1312429835806,0,11810918466918,[(287, 19508759563006),(95, 4569949482742)],[351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1311479780470,0,11803318024230,[(351, 7600442688),(319, 22295725214864),(127, 5222799408848)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,2786965651858,0,25082690866722,[(319, 10491838243760),(191, 5222799408848)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 25082690866722),(383, 11803318024230),(255, 5875649334954)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,191,255,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(19, 54, 49145767896450),(18, 15, -324478861795542),(17, 24, -280035742500342),(16, 6, -81723466700604),(15, 9, -287035771807197),(14, 3, -96186838450692),(13, 15, -93994363414326),(12, 6, -163206430635273),(11, 9, -158988828262077),(10, 3, -57772755387156),(9, 6, -218288581415013),(8, 3, -95705591291055),(7, 3, -107938137120600),(6, 3, -95719842121095),(5, 3, -95731242785127),(4, 1, -31913264427717),(3, 2, -63826528855434),(2, 1, -31915164538389),(1, 1, -31915164538389),(0, 1, -31916114593725)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,1,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07946

namespace NOTTKernel.R07946
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07946

namespace NOTTKernel.R07946
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07946

namespace NOTTKernel.R07946
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07946

namespace NOTTKernel.R07946
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07946

namespace NOTTKernel.R07946
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07946

namespace NOTTKernel.R07946
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,63,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07946
