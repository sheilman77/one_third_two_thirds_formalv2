module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00310
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1221701592368526022405770,[],[[38286287128835611349776600000,4,1,2],[4159244489408219432511170000,7,3,4],[342405877260100000,24,4,1214711769170000,6827272709332647],[13979646397052044811540000000,1,0],[13979646397052044811540000000,1,1],[13979646397052044811540000000,1,2],[13979646397052044811540000000,1,3],[13979646397052044811540000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,2,[]⟩,⟨1,0,[]⟩,⟨2,3,[]⟩,⟨3,1,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨18,1,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00310

namespace NOTTKernel.R00311
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010042042670,[],[[309507880175300000,4,1,2],[34415828967900000,7,3,4],[346333830145700000,6,4],[20084085340000000,1,0],[20084085340000000,1,1],[20084085340000000,1,2],[20084085340000000,1,3],[20084085340000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,13,[8,9,10]⟩,⟨3,5,[3]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨13,0,[]⟩,⟨15,4,[1,2,3]⟩,⟨16,4,[]⟩,⟨17,2,[]⟩,⟨18,2,[]⟩,⟨19,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00311

namespace NOTTKernel.R00312
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218336273034237851254332,[],[[37937986276499534601911400000,4,1,2],[4112554814156853398916130000,7,3,4],[349116914607000000,24,4,1214711769170000,6827272709332647],[7249007728232760154830000000,1,0],[7249007728232760154830000000,1,1],[7249007728232760154830000000,1,2],[7249007728232760154830000000,1,3],[7249007728232760154830000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,4,[]⟩,⟨1,2,[]⟩,⟨2,12,[7,8,9,10]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨13,0,[]⟩,⟨15,3,[1,2]⟩,⟨17,0,[]⟩,⟨19,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00312
