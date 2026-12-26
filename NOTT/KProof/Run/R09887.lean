import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09887
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,13,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015985073496,[],[[370810899036900000,4,1,2],[1717781489789000000000,5,2,3],[22870547599210000,7,5,6],[17197796239760000000,1,7],[569273270132000000000,5,6,7],[19981341870000000,1,0],[19981341870000000,1,1],[19981341870000000,1,2],[19981341870000000,1,3],[19981341870000000,1,4],[19981341870000000,1,5],[19981341870000000,1,6]]⟩
def wire : List Int := (([8,7,-13968091405506,20,0,0,0,2003716897781,0,0,1,1,0,3989450587882,0,1,0,-1985733690101,2,1,0,-1976340561273,0,1,0,3980057459054,3,2,1,9393128828,0,2,2,-3971467380202,1,7960114918108,5,2,1,3990048129988,0,1,1,-1195084212,7,3,1,9990670934] ++ [0,2,5,11940172377162,3,-1792626318,13,3,1,6843552216301,0,1,5,-8560512258939,15,4,1,2863494757247,0,2,13,15920229836216,7,-11414016345252,19,3,1,7394994641,0,1,3,5994402561,23,4,1,7992536747,0,2,19,-2390168424,7,7992536748,31,5,1,2861496623060,0,2]) ++ ([23,-14267520431565,15,9990670935,47,5,1,5994402561,0,1,15,14287501773430,63,6,1,3996268374,0,2,47,11988805122,31,17145002128116,77,4,1,7990062301771,0,1,13,-4586040341880,79,5,1,4010004842717,0,2,77,19900287295270,15,-5732550427350,95,6,1,4008006708530,0,2,79,11988805122] ++ [31,-6879060512820,111,6,1,1152504488031,0,2,79,17145002128116,47,-6879060512820,127,7,1,1150506353844,0,3,111,13986939309,95,20002502482802,63,-8025570598290,239,7,1,1998134187,0,1,111,8053544476908,255,8,1,0,0,2,239,15985073496,127,9204050830752]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,239,255],20,255,-13968091405506,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2003716897781,0,4068156242002,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,239,255]⟩] [⟨1,3989450587882,0,12019681081258,[(0, -1985733690101)],[1,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,-1976340561273,0,88098782948,[(0, 3980057459054)],[2,3,7,15,19,23,31,47,63,79,95,111,127,239,255]⟩] [⟨3,9393128828,0,4059566163150,[(2, -3971467380202),(1, 7960114918108)],[3,7,15,19,23,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3990048129988,0,16004126842923,[(1, -1195084212)],[5,7,13,15,23,31,47,63,77,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,9990670934,0,4063954465761,[(5, 11940172377162),(3, -1792626318)],[7,15,23,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6843552216301,0,31398200647230,[(5, -8560512258939)],[13,15,31,47,63,77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2863494757247,0,15477970811014,[(13, 15920229836216),(7, -11414016345252)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,7394994641,0,4053571760589,[(3, 5994402561)],[19,23,31,63,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨9,7992536747,0,4055961929013,[(19, -2390168424),(7, 7992536748)],[23,31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2861496623060,0,18323482360578,[(23, -14267520431565),(15, 9990670935)],[31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5994402561,0,1190469037584,[(15, 14287501773430)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3996268374,0,1178480232462,[(47, 11988805122),(31, 17145002128116)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨13,7990062301771,0,45114818973790,[(13, -4586040341880)],[77,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,4010004842717,0,25214531678520,[(77, 19900287295270),(15, -5732550427350)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4008006708530,0,29206553313554,[(79, 11988805122),(31, -6879060512820)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,1152504488031,0,8069529550404,[(79, 17145002128116),(47, -6879060512820)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1150506353844,0,9204050830752,[(111, 13986939309),(95, 20002502482802),(63, -8025570598290)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨18,1998134187,0,15985073496,[(111, 8053544476908)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(239, 15985073496),(127, 9204050830752)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(19, 45, 74919977454881),(18, 9, 18091196384936),(17, 36, -274660914498591),(16, 9, -54390703907236),(15, 14, -350792389639192),(14, 5, -100940483392512),(13, 1, -29101572780638),(12, 13, -45306320387402),(11, 4, -11658989104024),(10, 9, -188000305656910),(9, 5, -47893669985081),(8, 2, -21941222699031),(7, 4, -68808996197744),(6, 1, -24515532438758),(5, 3, -25971644559446),(4, 1, -15955020179819),(3, 2, -21953211504153),(2, 1, -9988033946452),(1, 1, -15953825095607),(0, 1, -13968091405506)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,60,[]⟩,⟨5,13,[]⟩,⟨7,19,[]⟩,⟨13,0,[]⟩]
def batchB004 : List Choice := [⟨15,6,[]⟩,⟨19,11,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R09887

namespace NOTTKernel.R09887
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09887

namespace NOTTKernel.R09887
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09887

namespace NOTTKernel.R09887
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09887

namespace NOTTKernel.R09887
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09887

namespace NOTTKernel.R09887
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09887

namespace NOTTKernel.R09887
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R09887

namespace NOTTKernel.R09887
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,13,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09887
