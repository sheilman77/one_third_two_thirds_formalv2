import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,11],7)
def packet : Insertion.Rows.Replay.Packet := ⟨15120000000000,151243810032712320,[1,1,1,2,1,3,2,5,1,4,9,5,14,14,2,7,16,12,42,56],[[48120362790192000000,0,4,5],[4561766606581632000000,15],[78015230655415200000000,1,7],[60697513631966400000,7,6,7],[54762540890400000000,1,0],[54762540890400000000,1,1],[54762540890400000000,1,2],[54762540890400000000,1,3],[54762540890400000000,1,4],[54762540890400000000,1,5],[54762540890400000000,1,6],[1,33,5,0,136852998197448960000000000],[1,34,5,1,136852998197448960000000000],[1,33,7,0,136852998197448960000000000],[1,34,7,1,45617666065816320000000000],[1,33,15,0,136852998197448960000000000],[1,34,15,1,27370599639489792000000000],[1,33,21,0,136852998197448960000000000],[1,34,21,1,136852998197448960000000000],[1,33,23,0,273705996394897920000000000],[1,34,23,1,68426499098724480000000000],[1,33,31,0,410558994592346880000000000],[1,34,31,1,45617666065816320000000000],[1,33,47,0,136852998197448960000000000],[1,34,47,1,27370599639489792000000000],[1,33,63,0,547411992789795840000000000],[1,34,63,1,39100856627842560000000000],[1,33,127,0,547411992789795840000000000],[1,34,127,1,39100856627842560000000000],[1,33,143,0,136852998197448960000000000],[1,34,143,1,19550428313921280000000000],[1,33,159,0,547411992789795840000000000],[1,34,159,1,34213249549362240000000000],[1,33,175,0,273705996394897920000000000],[1,34,175,1,22808833032908160000000000],[1,33,191,0,1368529981974489600000000000],[1,34,191,1,32584047189868800000000000],[1,33,255,0,1915941974764285440000000000],[1,34,255,1,34213249549362240000000000]]⟩
def wire : List Int := (([8,7,-1625960891051,20,0,0,0,518509050539,0,0,1,1,0,518146864422,0,1,0,362186117,2,1,0,518146864422,0,1,0,362186117,3,2,1,517784678305,0,2,2,724372234,1,724372234,5,2,1,517784678305,-9051124219408,1,1,724372234,7,3,1,517422492188] ++ [-3017041406470,2,5,1086558351,3,1086558351,11,3,1,617200051800,0,1,3,-298246120485,15,4,1,616837865683,-1810224843882,2,11,1448744468,7,-397661493980,21,3,1,517422492188,-9051124219408,1,5,1086558351,23,4,1,517060306071,-4525562109704,2,21,1448744468,7,1448744468,31,5,1,616475679566,-3017041406470,2]) ++ ([23,-497076867475,15,1810930585,47,5,1,616475679566,-1810224843882,1,15,33636567351,63,6,1,616113493449,-2586035491260,2,47,2173116702,31,2173116702,127,7,1,114535165499,-2586035491260,1,63,3511048295650,139,4,1,502664886301,0,1,11,458140661996,143,5,1,502302700184,-1293017745630,2,139,1810930585,15,572675827495] ++ [159,6,1,501940514067,-2262781054852,2,143,2173116702,31,687210992994,175,6,1,501940514067,-1508520703235,2,143,33998753468,47,687210992994,191,7,1,501578327950,-2155029576050,3,175,2535302819,159,2535302819,63,801746158493,255,8,1,0,-2262781054852,2,191,4012626623600,127,916281323992]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,139,143,159,175,191,255],20,255,-1625960891051,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,518509050539,0,3936047730039,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,139,143,159,175,191,255]⟩] [⟨1,518146864422,0,3935685543922,[(0, 362186117)],[1,3,5,7,11,15,21,23,31,47,63,127,139,143,159,175,191,255]⟩]) (HAppend.hAppend [⟨2,518146864422,0,3935685543922,[(0, 362186117)],[2,3,7,11,15,23,31,47,63,127,139,143,159,175,191,255]⟩] [⟨3,517784678305,0,3934961171688,[(2, 724372234),(1, 724372234)],[3,7,11,15,23,31,47,63,127,139,143,159,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,517784678305,-9051124219408,3934961171688,[(1, 724372234)],[5,7,15,21,23,31,47,63,127,143,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,517422492188,-3017041406470,3933874613337,[(5, 1086558351),(3, 1086558351)],[7,15,23,31,47,63,127,143,159,175,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,617200051800,0,4432762411397,[(3, -298246120485)],[11,15,31,47,63,127,139,143,159,175,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,616837865683,-1810224843882,4431313666929,[(11, 1448744468),(7, -397661493980)],[15,31,47,63,127,143,159,175,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,517422492188,-9051124219408,3933874613337,[(5, 1086558351)],[21,23,31,63,127,159,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,517060306071,-4525562109704,3932425868869,[(21, 1448744468),(7, 1448744468)],[23,31,63,127,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,616475679566,-3017041406470,4429502736344,[(23, -497076867475),(15, 1810930585)],[31,63,127,159,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,616475679566,-1810224843882,4429502736344,[(15, 33636567351)],[47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,616113493449,-2586035491260,4427329619642,[(47, 2173116702),(31, 2173116702)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,114535165499,-2586035491260,916281323992,[(63, 3511048295650)],[127,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨14,502664886301,0,4019145973706,[(11, 458140661996)],[139,143,159,175,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,502302700184,-1293017745630,4017335043121,[(139, 1810930585),(15, 572675827495)],[143,159,175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,501940514067,-2262781054852,4015161926419,[(143, 2173116702),(31, 687210992994)],[159,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,501940514067,-1508520703235,4015161926419,[(143, 33998753468),(47, 687210992994)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,501578327950,-2155029576050,4012626623600,[(175, 2535302819),(159, 2535302819),(63, 801746158493)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,-2262781054852,0,[(191, 4012626623600),(127, 916281323992)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,139,143,159,175,191]⟩
def initial : Sparse.Cells := [(19, 56, 20738907507006),(18, 42, -145484143570812),(17, 12, -34138360391394),(16, 16, -58351336088846),(15, 7, -19021774025564),(14, 2, -2929959582378),(13, 14, -15135205649298),(12, 14, -64289881788398),(11, 5, -18790632605076),(10, 9, -45529672817150),(9, 4, -24591604558340),(8, 1, -10674911993757),(7, 5, -18958815441831),(6, 2, -3846240906370),(5, 3, -13922487542457),(4, 1, -10675998552108),(3, 2, -3249748665400),(2, 1, -1625598704934),(1, 1, -1625598704934),(0, 1, -1625960891051)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,57,[1,28,36,46,56]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,14,[13]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩]
def batchB012 : List Choice := [⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R09631

namespace NOTTKernel.R09631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09631

namespace NOTTKernel.R09631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09631

namespace NOTTKernel.R09631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09631

namespace NOTTKernel.R09631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09631

namespace NOTTKernel.R09631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09631

namespace NOTTKernel.R09631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R09631

namespace NOTTKernel.R09631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,11],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09631
