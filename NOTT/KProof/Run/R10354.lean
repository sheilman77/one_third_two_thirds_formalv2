import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10354
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,23,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨486000000000,4860148561544826,[1,1,1,2,1,3,3,3,6,3,9,3,9,18,9,27],[[184944539385329400000,0,3,4],[71779174376819400000,0,6,7],[977281992123300000,2,1,2],[1238076225289440000000,1,7],[23882535224442000000,31],[185701931640000000,1,0],[185701931640000000,1,1],[185701931640000000,1,2],[185701931640000000,1,3],[185701931640000000,1,4],[185701931640000000,1,5],[185701931640000000,1,6],[1,34,3,1,1074714085099890000000000],[1,34,5,1,2149428170199780000000000]]⟩
def wire : List Int := ([8,7,-4025216423653,16,0,0,0,255015666422,0,0,1,1,0,254977456148,0,1,0,38210274,2,1,0,214760090217,0,1,0,40255576205,3,2,1,214721879943,-2211345854115,2,2,76420548,1,80511152410,5,2,1,295156611805,-4422691708230,1,1,-80358311314,7,3,1,254901035600] ++ ([0,2,5,120766728615,3,-120537466971,15,4,1,254862825326,0,1,7,152841096,23,4,1,254862825326,0,1,7,3805596038325,31,5,1,254824615052,0,2,23,191051370,15,191051370,47,5,1,254824615052,0,1,15,191051370,63,6,1,254786404778,0,2,47,229261644] ++ [31,229261644,87,5,1,254824615052,0,1,23,191051370,95,6,1,254786404778,0,2,87,229261644,31,229261644,127,7,1,254748194504,0,2,95,267471918,63,267471918,191,7,1,38210274,0,1,63,3260175105907,255,8,1,0,0,2,191,305682192,127,2037985556032]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,87,95,127,191,255],16,255,-4025216423653,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,255015666422,0,1958620711842,[],[0,1,2,3,5,7,15,23,31,47,63,87,95,127,191,255]⟩] (HAppend.hAppend [⟨1,254977456148,0,1998799867499,[(0, 38210274)],[1,3,5,7,15,23,31,47,63,87,95,127,191,255]⟩] [⟨2,214760090217,0,1918365135637,[(0, 40255576205)],[2,3,7,15,23,31,47,63,87,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,214721879943,-2211345854115,1918288715089,[(2, 76420548),(1, 80511152410)],[3,7,15,23,31,47,63,87,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,295156611805,-4422691708230,2159592910675,[(1, -80358311314)],[5,7,15,23,31,47,63,87,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,254901035600,0,2038826182060,[(5, 120766728615),(3, -120537466971)],[7,15,23,31,47,63,87,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,254862825326,0,2038673340964,[(7, 152841096)],[15,31,47,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,254862825326,0,2038673340964,[(7, 3805596038325)],[23,31,63,87,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,254824615052,0,2038482289594,[(23, 191051370),(15, 191051370)],[31,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,254824615052,0,2038482289594,[(15, 191051370)],[47,63,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,254786404778,0,2038253027950,[(47, 229261644),(31, 229261644)],[63,127,191,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨11,254824615052,0,2038482289594,[(23, 191051370)],[87,95,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,254786404778,0,2038253027950,[(87, 229261644),(31, 229261644)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,254748194504,0,2037985556032,[(95, 267471918),(63, 267471918)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,38210274,0,305682192,[(63, 3260175105907)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,0,0,0,[(191, 305682192),(127, 2037985556032)],[255]⟩])))))).toArray,[3,5,7,15,23,31,47,63,87,95,127,191]⟩
def initial : Sparse.Cells := [(15, 27, 2315109162708),(14, 9, 4296875278173),(13, 18, -38668257263769),(12, 9, -13628371083303),(11, 3, -738034948804),(10, 9, -25044700674990),(9, 3, -12154364540491),(8, 6, -12892399489295),(7, 3, -738608102914),(6, 3, -12154937694601),(5, 3, -12155396217889),(4, 1, -8528228232923),(3, 2, -12352243196099),(2, 1, -3984960847448),(1, 1, -4025178213379),(0, 1, -4025216423653)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,94,[84]⟩]
def hB001P00000_2 : List Nat := [106]
def batchB001 : List Choice := [⟨5,116,(HAppend.hAppend [] hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨7,18,[]⟩,⟨15,15,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨47,6,[]⟩,⟨63,2,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R10354

namespace NOTTKernel.R10354
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10354

namespace NOTTKernel.R10354
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10354

namespace NOTTKernel.R10354
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10354

namespace NOTTKernel.R10354
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10354

namespace NOTTKernel.R10354
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 12, 163439276097119605509357866465489935479439996421204352496462314371694436221912930409182895206462173174522813021529108411217262361792638343408663058341235425488071469412357013855404260521124421628309238870551810322628627608333601576670524408587578952886403046033220082161093673489670356784478665425226068330281958146344114168151740330623515429943761447738988502561507109207012048365411417894927)] 10 80525227342144156491251879786501)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 8, 6539896802344533359644784353705992195352213211721089950397207432495899854095587118106867087207089911563161861468395768497042982651986436976065269978211185224267163015377139748956772613548590510849048287554809433017124772816486468693778521892061615411773809830101007)] 4 1091320281135),(Sparse.frame 127 [(562949953421312, 12, 163439276097119605509357866465489935479439996421204352496462314371694436221912930409182895206462173174522813021529108411217262361792638343408663058341235425488071469412357013855404260521124421628309238870551810322628627608333601576670524408587578952886403046033220082161093673489670356784478665425226068330281958146344114168151740330623515429943761447738988502561507109207012048365411417894927)] 7 9374370256222802737175)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 116 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 20 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10354

namespace NOTTKernel.R10354
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R10354

namespace NOTTKernel.R10354
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10354

namespace NOTTKernel.R10354
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R10354

namespace NOTTKernel.R10354
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,23,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10354
