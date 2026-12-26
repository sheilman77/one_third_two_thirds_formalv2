import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,15,23,87],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004051814191,[],[[698409007871900000,0,5,6],[150795496064000000,4,1,2],[1507954960640000000,27,8688],[5064767740000000,1,0],[5064767740000000,1,1],[5064767740000000,1,2],[5064767740000000,1,3],[5064767740000000,1,4],[5064767740000000,1,5],[5064767740000000,1,6],[5064767740000000,1,7]]⟩
def wire : List Int := (([8,6,-14869003514286,20,0,0,0,1621785895965,-9047729763840,0,1,1,0,1731058540326,-9047729763840,1,0,-109272644361,2,1,1,3545337417,0,1,0,1618240558548,3,2,1,112817981778,0,2,2,-218545288722,1,3236481117096,5,2,1,3128727903058,-9047729763840,1,1,-2795338725464,7,3,1,1510487344510] ++ [0,2,5,4854721675644,3,-4193008088196,9,2,1,1730552063552,-9047729763840,1,1,1012953548,11,3,1,112311505004,0,2,9,4854721675644,3,1519430322,13,3,1,3128221426284,-9047729763840,2,9,-4193008088196,5,1519430322,15,4,1,1509980867736,0,3,13,6472962234192,11,-5590677450928,7,2025907096,23,4]) ++ ([1,1509980867736,0,1,7,2025907096,31,5,1,1509474390962,0,2,23,2532383870,15,2532383870,47,5,1,1509474390962,0,1,15,2532383870,63,6,1,1508967914188,0,2,47,3038860644,31,3038860644,87,5,1,1509474390962,0,1,23,6986622462589,95,6,1,1508967914188,0,2] ++ [87,3038860644,31,6987128939363,127,7,1,1508461437414,0,2,95,3545337418,63,3545337418,215,6,1,1012953548,0,1,87,9050768624484,223,7,1,506476774,0,2,215,3545337418,95,10559230061898,255,8,1,0,0,2,223,4051814192,127,12067691499312]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,47,63,87,95,127,215,223,255],20,255,-14869003514286,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1621785895965,-9047729763840,7887345330464,[],[0,1,2,3,5,7,9,11,13,15,23,31,47,63,87,95,127,215,223,255]⟩] [⟨1,1731058540326,-9047729763840,9724131177734,[(0, -109272644361)],[1,3,5,7,9,11,13,15,23,31,47,63,87,95,127,215,223,255]⟩]) (HAppend.hAppend [⟨2,3545337417,0,6269104771916,[(0, 1618240558548)],[2,3,7,11,15,23,31,47,63,87,95,127,215,223,255]⟩] [⟨3,112817981778,0,6487650060638,[(2, -218545288722),(1, 3236481117096)],[3,7,11,15,23,31,47,63,87,95,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3128727903058,-9047729763840,16933555663984,[(1, -2795338725464)],[5,7,13,15,23,31,47,63,87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1510487344510,0,12078833988340,[(5, 4854721675644),(3, -4193008088196)],[7,15,23,31,47,63,87,95,127,215,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1730552063552,-9047729763840,11340852305960,[(1, 1012953548)],[9,11,13,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,112311505004,0,6486130630316,[(9, 4854721675644),(3, 1519430322)],[11,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,3128221426284,-9047729763840,18549770315436,[(9, -4193008088196),(5, 1519430322)],[13,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,1509980867736,0,12076808081244,[(13, 6472962234192),(11, -5590677450928),(7, 2025907096)],[15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1509980867736,0,12076808081244,[(7, 2025907096)],[23,31,63,87,95,127,215,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1509474390962,0,12074275697374,[(23, 2532383870),(15, 2532383870)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1509474390962,0,12074275697374,[(15, 2532383870)],[47,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1508967914188,0,12071236836730,[(47, 3038860644),(31, 3038860644)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨14,1509474390962,0,9058365776094,[(23, 6986622462589)],[87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1508967914188,0,10563281876090,[(87, 3038860644),(31, 6987128939363)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,1508461437414,0,12067691499312,[(95, 3545337418),(63, 3545337418)],[127,255]⟩] (List.replicate 87 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1012953548,0,7597151610,[(87, 9050768624484)],[215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,506476774,0,4051814192,[(215, 3545337418),(95, 10559230061898)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 4051814192),(127, 12067691499312)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,47,63,87,95,127,215,223]⟩
def initial : Sparse.Cells := [(19, 50, 20692425448645),(18, 17, 31668468280673),(17, 3, 1602238311637),(16, 33, -409278743150588),(15, 14, -117773626909790),(14, 3, -25550067561815),(13, 19, -291622112375592),(12, 8, -122588756464928),(11, 11, -169091094262900),(10, 3, -46509934949582),(9, 8, -122609015535888),(8, 2, -55037826274764),(7, 3, -35330605954822),(6, 1, -24024992968939),(5, 3, -46516012670870),(4, 1, -26821344647951),(3, 2, -25211103286011),(2, 1, -13250762955738),(1, 1, -24026005922487),(0, 1, -23916733278126)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,52,[]⟩,⟨3,31,[]⟩]
def batchB002 : List Choice := [⟨5,22,[]⟩,⟨7,6,[]⟩,⟨9,28,[]⟩,⟨11,5,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,3,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R06347

namespace NOTTKernel.R06347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06347

namespace NOTTKernel.R06347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06347

namespace NOTTKernel.R06347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06347

namespace NOTTKernel.R06347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06347

namespace NOTTKernel.R06347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06347

namespace NOTTKernel.R06347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R06347

namespace NOTTKernel.R06347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,15,23,87],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06347
