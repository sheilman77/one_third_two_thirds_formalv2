module

public import NOTT.KProof.BoardLink
public import NOTT.KProof.Compact
public import NOTT.KProof.Prices

@[expose] public section

namespace NOTTKernel.R10782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,2],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006066664668,[],[[909090909090900000,0,0,1],[9111131306470000000,1,2],[20222215560000000,1,0],[20222215560000000,1,1]]⟩
def wire : List Int := ([3,3,-7017656730564,6,0,0,0,915157573759,0,0,1,1,1,913135352203,0,1,0,2022221556,2,1,1,913135352203,0,1,0,9092931312465,3,2,1,911113130647,0,2,2,4044443112,1,4044443112,6,2,1,2022221556,0,1,2,1822226261294,7,3,1,0] ++ [0,2,6,6066664668,3,2733339391941])
def view : Image := ⟨[0,1,2,3,6,7],6,7,-7017656730564,((HAppend.hAppend (HAppend.hAppend [⟨0,915157573759,0,2739406056609,[],[0,1,2,3,6,7]⟩] (HAppend.hAppend [⟨1,913135352203,0,2737383835053,[(0, 2022221556)],[1,3,7]⟩] [⟨2,913135352203,0,1828292925962,[(0, 9092931312465)],[2,3,6,7]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,911113130647,0,2733339391941,[(2, 4044443112),(1, 4044443112)],[3,7]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨4,2022221556,0,6066664668,[(2, 1822226261294)],[6,7]⟩] [⟨5,0,0,0,[(6, 6066664668),(3, 2733339391941)],[7]⟩])))).toArray,[1,2,3,6]⟩
def batchB000 : List Choice := [⟨1,4,[1]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨6,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10782

namespace NOTTKernel.R10782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10782

namespace NOTTKernel.R10782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10782

namespace NOTTKernel.R10782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := by decide +kernel
end NOTTKernel.R10782

namespace NOTTKernel.R10782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  by decide +kernel
end NOTTKernel.R10782

namespace NOTTKernel.R10782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10782

namespace NOTTKernel.R10782
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,2],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10782
