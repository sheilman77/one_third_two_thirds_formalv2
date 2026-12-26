module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06762
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,15,31],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012452075118,[],[[304759698883000000,4,2,3],[34762015055850000,7,3,4],[18490731846150000000,1,6],[1628907188844000000000,5,4,6],[17788678740000000,1,0],[17788678740000000,1,1],[17788678740000000,1,2],[17788678740000000,1,3],[17788678740000000,1,4],[17788678740000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,14,[]⟩,⟨7,9,[]⟩,⟨11,3,[]⟩,⟨15,9,[1]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,3,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,15,31],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06762
