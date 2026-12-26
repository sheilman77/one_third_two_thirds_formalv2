import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,47,255],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027017170812,[],[[250000000000000000,2,6,7],[250000000000000000000,26,8,20,177],[30019078680000000,1,0],[30019078680000000,1,1],[30019078680000000,1,2],[30019078680000000,1,3],[30019078680000000,1,4],[30019078680000000,1,5],[30019078680000000,1,6],[30019078680000000,1,7],[30019078680000000,1,8]]⟩
def wire : List Int := (([9,1,-41098579216392,17,0,0,0,5027017170812,0,0,1,1,1,5024015262944,0,1,0,3001907868,2,1,1,5024015262944,0,1,0,3001907868,3,2,1,5021013355076,0,2,2,6003815736,1,6003815736,5,2,1,5021013355076,0,1,1,6003815736,7,3,1,5018011447208] ++ [0,2,5,9005723604,3,9005723604,15,4,1,5015009539340,0,1,7,12007631472,23,4,1,5015009539340,0,1,7,12007631472,31,5,1,5012007631472,0,2,23,15009539340,15,15009539340,47,5,1,5012007631472,0,1,15,15009539340,63,6,1,5009005723604,0,2,47,18011447208]) ++ ([31,18011447208,95,6,1,9005723604,0,1,31,30018011447208,127,7,1,6003815736,0,2,95,21013355076,63,35021013355076,175,6,1,10009005723604,0,1,47,-29981988552792,191,7,1,10006003815736,0,2,175,21013355076,63,-34978986644924,255,8,1,5003001907868,0,2,191,40024015262944,127,-39975984737056] ++ [511,9,1,0,0,1,255,45027017170812]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,511],17,511,-41098579216392,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5027017170812,0,35135085854060,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,511]⟩] (HAppend.hAppend [⟨1,5024015262944,0,35132083946192,[(0, 3001907868)],[1,3,5,7,15,23,31,47,63,95,127,175,191,255,511]⟩] [⟨2,5024015262944,0,35132083946192,[(0, 3001907868)],[2,3,7,15,23,31,47,63,95,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5021013355076,0,35126080130456,[(2, 6003815736),(1, 6003815736)],[3,7,15,23,31,47,63,95,127,175,191,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5021013355076,0,35126080130456,[(1, 6003815736)],[5,7,15,23,31,47,63,95,127,175,191,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5018011447208,0,35117074406852,[(5, 9005723604),(3, 9005723604)],[7,15,23,31,47,63,95,127,175,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,5015009539340,0,35105066775380,[(7, 12007631472)],[15,31,47,63,95,127,175,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5015009539340,0,35105066775380,[(7, 12007631472)],[23,31,63,95,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,5012007631472,0,35090057236040,[(23, 15009539340),(15, 15009539340)],[31,63,95,127,191,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,5012007631472,0,40090057236040,[(15, 15009539340)],[47,63,127,175,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5009005723604,0,40072045788832,[(47, 18011447208),(31, 18011447208)],[63,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,9005723604,0,5072045788832,[(31, 30018011447208)],[95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,6003815736,0,5051032433756,[(95, 21013355076),(63, 35021013355076)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,10009005723604,0,85072045788832,[(47, -29981988552792)],[175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,10006003815736,0,85051032433756,[(175, 21013355076),(63, -34978986644924)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,5003001907868,0,45027017170812,[(191, 40024015262944),(127, -39975984737056)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨16,0,0,0,[(255, 45027017170812)],[511]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,175,191,255]⟩
def initial : Sparse.Cells := [(16, 27, 78985679217036),(15, 27, -1136743784394888),(14, 12, -897174309553056),(13, 3, -213106617453492),(12, 15, -120217886941320),(11, 6, -66213234906984),(10, 9, -369319852360476),(9, 3, -123160651795116),(8, 6, -246321303590232),(7, 3, -123205680413136),(6, 3, -123205680413136),(5, 3, -123241703307552),(4, 1, -41089573492788),(3, 2, -82179146985576),(2, 1, -41095577308524),(1, 1, -41095577308524),(0, 1, -41098579216392)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,10,[]⟩,⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,8,[]⟩,⟨7,7,[]⟩,⟨15,5,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07801

namespace NOTTKernel.R07801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07801

namespace NOTTKernel.R07801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07801

namespace NOTTKernel.R07801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07801

namespace NOTTKernel.R07801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07801

namespace NOTTKernel.R07801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07801

namespace NOTTKernel.R07801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,47,255],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07801
