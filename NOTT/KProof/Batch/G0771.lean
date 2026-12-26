module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10840
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,4],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10114570831668,[],[[50000000000000000,7,1,2],[25286427079170000000,1,3],[2500000000000000000000,5,2,3],[286427079170000000,1,0],[286427079170000000,1,1],[286427079170000000,1,2]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨12,0,[]⟩,⟨13,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,4],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10840

namespace NOTTKernel.R10841
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,5],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10105642974524,[],[[50000000000000000,7,1,2],[25264107436310000000,1,3],[2500000000000000000000,5,2,3],[264107436310000000,1,0],[264107436310000000,1,1],[264107436310000000,1,2]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨13,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,5],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10841

namespace NOTTKernel.R10842
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,0,7],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10083333331668,[],[[50000000000000000,8,1,2],[25208333329170000000,1,3],[2500000000000000000000,5,2,3],[208333329170000000,1,0],[208333329170000000,1,1],[208333329170000000,1,2]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,0,7],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10842
