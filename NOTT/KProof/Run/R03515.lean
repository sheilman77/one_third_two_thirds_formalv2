import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03515
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,23],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000629639444,[],[[605435766501900000,0,1,2],[214627497998400000,0,3,4],[124661220117100000,0,5,6],[552755153826000000,27,7958],[899484920000000,1,0],[899484920000000,1,1],[899484920000000,1,2],[899484920000000,1,3],[899484920000000,1,4],[899484920000000,1,5],[899484920000000,1,6]]⟩
def wire : List Int := (([7,6,-7554745996737,22,0,0,0,553384793270,-3316530922956,0,1,1,0,553294844778,-3316530922956,1,0,89948492,2,1,1,553294844778,0,1,0,89948492,3,2,1,553204896286,0,2,2,179896984,1,179896984,5,2,1,553204896286,-3316530922956,1,1,6054537562003,7,3,1,553114947794] ++ [0,2,5,269845476,3,269845476,9,2,1,553204896286,-3316530922956,1,1,179896984,11,3,1,553114947794,0,2,9,269845476,3,269845476,13,3,1,553114947794,-3316530922956,2,9,6054627510495,5,269845476,15,4,1,553024999302,0,3,13,359793968,11,359793968,7,359793968,21,3]) ++ ([1,553114947794,-3316530922956,1,5,2146544825460,23,4,1,553024999302,0,2,21,359793968,7,2146634773952,29,4,1,553024999302,-3316530922956,2,21,359793968,13,359793968,31,5,1,552935050810,0,3,29,449742460,23,449742460,15,449742460,39,4,1,553024999302,0,1,7,359793968,47,5] ++ ([1,552935050810,0,2,39,449742460,15,449742460,55,5,1,552935050810,0,2,39,2146724722444,23,449742460,63,6,1,552845102318,0,3,55,539690952,47,539690952,31,539690952,87,5,1,179896984,0,1,23,4010837712761,95,6,1,89948492,0,2,87,539690952,31,4563682815079] ++ [119,6,1,89948492,0,2,87,539690952,55,3317070613908,127,7,1,0,0,3,119,629639444,95,629639444,63,3869915716226])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,87,95,119,127],22,127,-7554745996737,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,553384793270,-3316530922956,3871804634558,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,87,95,119,127]⟩] [⟨1,553294844778,-3316530922956,3871714686066,[(0, 89948492)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,553294844778,0,3871714686066,[(0, 89948492)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend [⟨3,553204896286,0,3871534789082,[(2, 179896984),(1, 179896984)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,553204896286,-3316530922956,3871534789082,[(1, 6054537562003)],[5,7,13,15,21,23,29,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,553114947794,0,3871264943606,[(5, 269845476),(3, 269845476)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,553204896286,-3316530922956,3871534789082,[(1, 179896984)],[9,11,13,15,29,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,553114947794,0,3871264943606,[(9, 269845476),(3, 269845476)],[11,15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,553114947794,-3316530922956,3871264943606,[(9, 6054627510495),(5, 269845476)],[13,15,29,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,553024999302,0,3870905149638,[(13, 359793968),(11, 359793968),(7, 359793968)],[15,31,47,63,95,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨10,553114947794,-3316530922956,3318509789780,[(5, 2146544825460)],[21,23,29,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,553024999302,0,3318149995812,[(21, 359793968),(7, 2146634773952)],[23,31,55,63,87,95,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,553024999302,-3316530922956,3870905149638,[(21, 359793968),(13, 359793968)],[29,31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,552935050810,0,3870455407178,[(29, 449742460),(23, 449742460),(15, 449742460)],[31,63,95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,553024999302,0,3870905149638,[(7, 359793968)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,552935050810,0,3870455407178,[(39, 449742460),(15, 449742460)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,552935050810,0,3317700253352,[(39, 2146724722444),(23, 449742460)],[55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,552845102318,0,3869915716226,[(55, 539690952),(47, 539690952),(31, 539690952)],[63,127]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,179896984,0,1169330396,[(23, 4010837712761)],[87,95,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,89948492,0,629639444,[(87, 539690952),(31, 4563682815079)],[95,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨20,89948492,0,629639444,[(87, 539690952),(55, 3317070613908)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,0,0,0,[(119, 629639444),(95, 629639444),(63, 3869915716226)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(21, 63, 25953608274326),(20, 11, 10056653584360),(19, 19, 20844465723460),(18, 4, 6521780053750),(17, 33, -132673618852272),(16, 7, -19686779530554),(15, 11, -58869933802851),(14, 3, -16607181870432),(13, 15, -54134715320283),(12, 3, -12301784329278),(11, 4, -9521570797294),(10, 1, -2670104583738),(9, 8, -42267699099479),(8, 2, -9632759127444),(7, 3, -22662618917355),(6, 1, -10871007074217),(5, 3, -16608261252336),(4, 1, -4816649409198),(3, 2, -15108952302522),(2, 1, -7554656048245),(1, 1, -10871186971201),(0, 1, -10871276919693)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,72,[50,68]⟩]
def batchB001 : List Choice := [⟨3,29,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨9,26,[]⟩,⟨11,9,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩]
def batchB015 : List Choice := [⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB015))⟩
end NOTTKernel.R03515

namespace NOTTKernel.R03515
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03515

namespace NOTTKernel.R03515
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03515

namespace NOTTKernel.R03515
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03515

namespace NOTTKernel.R03515
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03515

namespace NOTTKernel.R03515
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03515

namespace NOTTKernel.R03515
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03515

namespace NOTTKernel.R03515
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB015))
end NOTTKernel.R03515

namespace NOTTKernel.R03515
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,23],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03515
