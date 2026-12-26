import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,55],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000657799547,[],[[301158301158300000,0,1,2],[332046332046300000,0,2,3],[347490347490300000,0,3,4],[193050193050000000,27,7958],[939713640000000,1,0],[939713640000000,1,1],[939713640000000,1,2],[939713640000000,1,3],[939713640000000,1,4],[939713640000000,1,5],[939713640000000,1,6]]⟩
def wire : List Int := (([7,6,-4812398402449,16,0,0,0,193707992598,-1158301158300,0,1,1,0,193614021234,-1158301158300,1,0,93971364,2,1,1,193614021234,0,1,0,93971364,3,2,1,193520049870,0,2,2,187942728,1,187942728,5,2,1,193520049870,-1158301158300,1,1,3011770954311,7,3,1,193426078506] ++ [0,2,5,281914092,3,281914092,9,2,1,193520049870,-1158301158300,1,1,3320651263191,11,3,1,193426078506,0,2,9,281914092,3,3320745234555,13,3,1,193426078506,-1158301158300,2,9,3011864925675,5,281914092,15,4,1,193332107142,0,3,13,375885456,11,375885456,7,375885456,23,4]) ++ ([1,193332107142,0,1,7,3475279360359,31,5,1,193238135778,0,2,23,469856820,15,469856820,55,5,1,193238135778,0,1,23,469856820,63,6,1,193144164414,0,2,55,563828184,31,563828184,119,6,1,93971364,0,1,55,1158864986484,127,7,1,0,0,2] ++ [119,657799548,63,1352009150898]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,119,127],16,127,-4812398402449,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,193707992598,-1158301158300,1353982549542,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,119,127]⟩] (HAppend.hAppend [⟨1,193614021234,-1158301158300,1353888578178,[(0, 93971364)],[1,3,5,7,9,11,13,15,23,31,55,63,119,127]⟩] [⟨2,193614021234,0,1353888578178,[(0, 93971364)],[2,3,7,11,15,23,31,55,63,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,193520049870,0,1353700635450,[(2, 187942728),(1, 187942728)],[3,7,11,15,23,31,55,63,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,193520049870,-1158301158300,1353700635450,[(1, 3011770954311)],[5,7,13,15,23,31,55,63,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,193426078506,0,1353418721358,[(5, 281914092),(3, 281914092)],[7,15,23,31,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,193520049870,-1158301158300,1353700635450,[(1, 3320651263191)],[9,11,13,15,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,193426078506,0,1353418721358,[(9, 281914092),(3, 3320745234555)],[11,15,31,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,193426078506,-1158301158300,1353418721358,[(9, 3011864925675),(5, 281914092)],[13,15,31,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,193332107142,0,1353042835902,[(13, 375885456),(11, 375885456),(7, 375885456)],[15,31,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,193332107142,0,1159992642852,[(7, 3475279360359)],[23,31,55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,193238135778,0,1352572979082,[(23, 469856820),(15, 469856820)],[31,63,127]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,193238135778,0,1159522786032,[(23, 469856820)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,193144164414,0,1352009150898,[(55, 563828184),(31, 563828184)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨14,93971364,0,657799548,[(55, 1158864986484)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,0,0,0,[(119, 657799548),(63, 1352009150898)],[127]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,119]⟩
def initial : Sparse.Cells := [(15, 17, 3253262546908),(14, 3, 2479921899777),(13, 14, -18156760864085),(12, 3, -996673059675),(11, 11, -17167981398986),(10, 3, -998082630135),(9, 8, -16175067193871),(8, 2, -2596642121501),(7, 3, -4474113761406),(6, 1, -2649954326194),(5, 3, -11423920711212),(4, 1, -2958834635074),(3, 2, -9624232976714),(2, 1, -4812304431085),(1, 1, -5970605589385),(0, 1, -5970699560749)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,65,[52,57,58]⟩,⟨3,29,[]⟩]
def batchB002 : List Choice := [⟨5,17,[]⟩,⟨7,8,[]⟩,⟨9,7,[]⟩,⟨11,4,[]⟩,⟨13,3,[]⟩,⟨15,3,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R06487

namespace NOTTKernel.R06487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06487

namespace NOTTKernel.R06487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06487

namespace NOTTKernel.R06487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06487

namespace NOTTKernel.R06487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06487

namespace NOTTKernel.R06487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06487

namespace NOTTKernel.R06487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R06487

namespace NOTTKernel.R06487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,55],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06487
