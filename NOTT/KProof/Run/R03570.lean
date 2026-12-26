import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,13,31],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003245308241,[],[[344636152428700000,0,1,2],[439552979474400000,0,2,3],[183488290584900000,0,5,6],[323225775120000000,27,7958],[4636154630000000,1,0],[4636154630000000,1,1],[4636154630000000,1,2],[4636154630000000,1,3],[4636154630000000,1,4],[4636154630000000,1,5],[4636154630000000,1,6]]⟩
def wire : List Int := (([7,6,-5818765139423,20,0,0,0,326471083361,-1939354650720,0,1,1,0,326007467898,-1939354650720,1,0,463615463,2,1,1,326007467898,0,1,0,463615463,3,2,1,325543852435,0,2,2,927230926,1,927230926,5,2,1,325543852435,-1939354650720,1,1,3447288755213,7,3,1,325080236972] ++ [0,2,5,1390846389,3,1390846389,9,2,1,325543852435,-1939354650720,1,1,4396457025670,11,3,1,325080236972,0,2,9,1390846389,3,4396920641133,13,3,1,325080236972,-1939354650720,2,9,3447752370676,5,1390846389,15,4,1,324616621509,0,3,13,1854461852,11,1854461852,7,1854461852,21,3]) ++ ([1,325080236972,-1939354650720,1,5,1390846389,23,4,1,324616621509,0,2,21,1854461852,7,1854461852,29,4,1,324616621509,-1939354650720,2,21,1854461852,13,1854461852,31,5,1,324153006046,0,3,29,2318077315,23,2318077315,15,2318077315,45,4,1,324616621509,-1939354650720,1,13,1854461852,47,5] ++ [1,324153006046,0,2,45,2318077315,15,2318077315,61,5,1,324153006046,-1939354650720,2,45,2318077315,29,2318077315,63,6,1,323689390583,0,3,61,2781692778,47,2781692778,31,2781692778,95,6,1,463615463,0,1,31,3777019249347,127,7,1,0,0,2,95,3245308241,63,2265825734081]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,95,127],20,127,-5818765139423,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,326471083361,-1939354650720,2275561658804,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,95,127]⟩] [⟨1,326007467898,-1939354650720,2275098043341,[(0, 463615463)],[1,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,95,127]⟩]) (HAppend.hAppend [⟨2,326007467898,0,2275098043341,[(0, 463615463)],[2,3,7,11,15,23,31,47,63,95,127]⟩] [⟨3,325543852435,0,2274170812415,[(2, 927230926),(1, 927230926)],[3,7,11,15,23,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,325543852435,-1939354650720,2274170812415,[(1, 3447288755213)],[5,7,13,15,21,23,29,31,45,47,61,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,325080236972,0,2272779966026,[(5, 1390846389),(3, 1390846389)],[7,15,23,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,325543852435,-1939354650720,2274170812415,[(1, 4396457025670)],[9,11,13,15,29,31,45,47,61,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,325080236972,0,2272779966026,[(9, 1390846389),(3, 4396920641133)],[11,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,325080236972,-1939354650720,2272779966026,[(9, 3447752370676),(5, 1390846389)],[13,15,29,31,45,47,61,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,324616621509,0,2270925504174,[(13, 1854461852),(11, 1854461852),(7, 1854461852)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,325080236972,-1939354650720,2272779966026,[(5, 1390846389)],[21,23,29,31,61,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,324616621509,0,2270925504174,[(21, 1854461852),(7, 1854461852)],[23,31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,324616621509,-1939354650720,2270925504174,[(21, 1854461852),(13, 1854461852)],[29,31,61,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,324153006046,0,2268607426859,[(29, 2318077315),(23, 2318077315),(15, 2318077315)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨14,324616621509,-1939354650720,2270925504174,[(13, 1854461852)],[45,47,61,63,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,324153006046,0,2268607426859,[(45, 2318077315),(15, 2318077315)],[47,63,127]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨16,324153006046,-1939354650720,2268607426859,[(45, 2318077315),(29, 2318077315)],[61,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,323689390583,0,2265825734081,[(61, 2781692778),(47, 2781692778),(31, 2781692778)],[63,127]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,463615463,0,3245308241,[(31, 3777019249347)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(95, 3245308241),(63, 2265825734081)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,95]⟩
def initial : Sparse.Cells := [(19, 45, 27560106475190),(18, 15, 19026666296051),(17, 30, -59490011466906),(16, 5, -12732960580067),(15, 10, -18908652479625),(14, 2, -4218714427708),(13, 15, -37628622444154),(12, 3, -8525836538934),(11, 4, -16363792890598),(10, 1, -4308976573078),(9, 8, -18591828126507),(8, 2, -4222423351412),(7, 3, -4261360955703),(6, 1, -3361199149010),(5, 3, -14001588815648),(4, 1, -4310367419467),(3, 2, -11634748586068),(2, 1, -5818301523960),(1, 1, -7757656174680),(0, 1, -7758119790143)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,58,[]⟩,⟨3,29,[]⟩]
def batchB002 : List Choice := [⟨5,32,[]⟩,⟨7,8,[]⟩,⟨9,1,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,9,[]⟩,⟨23,2,[]⟩,⟨29,2,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R03570

namespace NOTTKernel.R03570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03570

namespace NOTTKernel.R03570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03570

namespace NOTTKernel.R03570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03570

namespace NOTTKernel.R03570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03570

namespace NOTTKernel.R03570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03570

namespace NOTTKernel.R03570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R03570

namespace NOTTKernel.R03570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,13,31],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03570
