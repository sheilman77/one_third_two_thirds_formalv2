module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10678
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,15,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003370369261,[],[[909090909090900000,0,4,5],[9095723904140000000,1,6],[4814813230000000,1,0],[4814813230000000,1,1],[4814813230000000,1,2],[4814813230000000,1,3],[4814813230000000,1,4],[4814813230000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,15,[]⟩,⟨5,15,[]⟩,⟨7,10,[]⟩,⟨15,4,[]⟩,⟨31,4,[1]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,15,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10678

namespace NOTTKernel.R10679
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,15,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨54000000000,540053279778132,[1,1,1,2,1,3,3,3,3,6,6],[[19641385357299000000,0,4,5],[164237176675800000,2,1,2],[208109871092880000000,1,6],[3549978079789800000,31],[76113968760000000,1,0],[76113968760000000,1,1],[76113968760000000,1,2],[76113968760000000,1,3],[76113968760000000,1,4],[76113968760000000,1,5],[1,34,3,1,159749013590541000000000],[1,34,5,1,319498027181082000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨3,28,[26]⟩,⟨5,28,[26]⟩,⟨7,8,[]⟩,⟨15,4,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,15,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10679
