import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10415
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,31,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004551638705,[],[[408424536427000000,0,6,7],[473569652451600000,0,7,8],[2672013295330000,7,7,8],[4564283908400000000,32,8,200,1849,9245,3],[5057376340000000,1,0],[5057376340000000,1,1],[5057376340000000,1,2],[5057376340000000,1,3],[5057376340000000,1,4],[5057376340000000,1,5],[5057376340000000,1,6],[5057376340000000,1,7],[5057376340000000,1,8]]⟩
def wire : List Int := (([9,7,-11322505864161,23,0,0,0,917408420385,0,0,1,1,0,916902682751,0,1,0,505737634,2,1,0,916902682751,0,1,0,505737634,3,2,1,916396945117,0,2,2,1011475268,1,1011475268,5,2,1,916396945117,0,1,1,1011475268,7,3,1,915891207483] ++ [0,2,5,1517212902,3,1517212902,15,4,1,915385469849,0,1,7,2022950536,23,4,1,981798360305,0,1,7,-263628611288,31,5,1,981292622671,0,2,23,2528688170,15,-329535764110,47,5,1,914879732215,0,1,15,2528688170,63,6,1,980786885037,0,2,47,-395442916932]) ++ ([31,3034425804,111,6,1,914373994581,0,1,47,3034425804,127,7,1,980281147403,0,2,111,-461350069754,63,3540163438,159,6,1,647172665049,0,1,31,6088965110002,191,7,1,646666927415,0,2,159,3540163438,63,6423085067624,255,8,1,646161189781,0,2,191,4045901072,127,2672959660976] ++ ([279,5,1,335637170524,0,1,23,7966502473421,287,6,1,335131432890,0,2,279,3034425804,31,8612663663202,319,7,1,334625695256,0,2,287,3540163438,63,9258824852983,383,8,1,334119957622,0,2,319,4045901072,127,9904986042764,415,7,1,1011475268,0,2,287,6423085067624,159,4523128328467] ++ [447,8,1,505737634,0,3,415,4045901072,319,6757205025246,191,5169289518248,511,9,1,0,0,3,447,4551638706,383,3007079618598,255,5815450708029])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,159,191,255,279,287,319,383,415,447,511],23,511,-11322505864161,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,917408420385,0,8037680789565,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,159,191,255,279,287,319,383,415,447,511]⟩] [⟨1,916902682751,0,8037175051931,[(0, 505737634)],[1,3,5,7,15,23,31,47,63,111,127,159,191,255,279,287,319,383,415,447,511]⟩]) (HAppend.hAppend [⟨2,916902682751,0,8037175051931,[(0, 505737634)],[2,3,7,15,23,31,47,63,111,127,159,191,255,279,287,319,383,415,447,511]⟩] (HAppend.hAppend [⟨3,916396945117,0,8036163576663,[(2, 1011475268),(1, 1011475268)],[3,7,15,23,31,47,63,111,127,159,191,255,279,287,319,383,415,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,916396945117,0,8036163576663,[(1, 1011475268)],[5,7,15,23,31,47,63,111,127,159,191,255,279,287,319,383,415,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,915891207483,0,8034646363761,[(5, 1517212902),(3, 1517212902)],[7,15,23,31,47,63,111,127,159,191,255,279,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,915385469849,0,8032623413225,[(7, 2022950536)],[15,31,47,63,111,127,159,191,255,287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,981798360305,0,8497513646417,[(7, -263628611288)],[23,31,63,127,159,191,255,279,287,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,981292622671,0,8494984958247,[(23, 2528688170),(15, -329535764110)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,914879732215,0,8030094725055,[(15, 2528688170)],[47,63,111,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,980786885037,0,8491950532443,[(47, -395442916932),(31, 3034425804)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨11,914373994581,0,8027060299251,[(47, 3034425804)],[111,127,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,980281147403,0,8488410369005,[(111, -461350069754),(63, 3540163438)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,647172665049,0,4531725868245,[(31, 6088965110002)],[159,191,255,415,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,646666927415,0,5173841156954,[(159, 3540163438),(63, 6423085067624)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,646161189781,0,5815450708029,[(191, 4045901072),(127, 2672959660976)],[255,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨16,335637170524,0,3017700108912,[(23, 7966502473421)],[279,287,319,383,415,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,335131432890,0,3014665683108,[(279, 3034425804),(31, 8612663663202)],[287,319,383,415,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,334625695256,0,3011125519670,[(287, 3540163438),(63, 9258824852983)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,334119957622,0,3007079618598,[(319, 4045901072),(127, 9904986042764)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,1011475268,0,8597539778,[(287, 6423085067624),(159, 4523128328467)],[415,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,505737634,0,4551638706,[(415, 4045901072),(319, 6757205025246),(191, 5169289518248)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 4551638706),(383, 3007079618598),(255, 5815450708029)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,111,127,159,191,255,279,287,319,383,415,447]⟩
def initial : Sparse.Cells := [(22, 105, 79736008502583),(21, 48, 91782951205449),(20, 15, 22950285086946),(19, 30, -71432372162160),(18, 18, -50281637599620),(17, 9, -28847374312266),(16, 3, -10849792728672),(15, 27, -188062606873317),(14, 15, -80115418026105),(13, 6, -33148876180206),(12, 12, -140083393295004),(11, 3, -33935656121541),(10, 9, -104795548435143),(9, 3, -33944759398953),(8, 6, -69682666840218),(7, 3, -34749300148935),(6, 3, -33952345463463),(5, 3, -33958414315071),(4, 1, -11320988651259),(3, 2, -22641977302518),(2, 1, -11322000126527),(1, 1, -11322000126527),(0, 1, -11322505864161)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,46,[]⟩,⟨5,46,[]⟩]
def batchB002 : List Choice := [⟨7,36,[]⟩,⟨15,19,[]⟩,⟨23,14,[]⟩,⟨31,6,[]⟩,⟨47,10,[]⟩,⟨63,4,[]⟩]
def batchB008 : List Choice := [⟨111,4,[3]⟩,⟨127,3,[2]⟩,⟨159,1,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨279,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R10415

namespace NOTTKernel.R10415
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10415

namespace NOTTKernel.R10415
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10415

namespace NOTTKernel.R10415
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10415

namespace NOTTKernel.R10415
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10415

namespace NOTTKernel.R10415
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10415

namespace NOTTKernel.R10415
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10415

namespace NOTTKernel.R10415
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB008))
end NOTTKernel.R10415

namespace NOTTKernel.R10415
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,31,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10415
