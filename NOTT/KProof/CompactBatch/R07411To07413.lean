module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07411
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,15,11],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002355806466,[],[[942833432086300000,0,0,1],[9489675555500000,0,2,3],[3814664298660000000,1,4],[960877625380000000,1,5],[3926344110000000,1,0],[3926344110000000,1,1],[3926344110000000,1,2],[3926344110000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,19,[18]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,1,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,15,11],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07411

namespace NOTTKernel.R07412
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,15,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001125771689,[],[[912576310493000000,0,0,1],[43884427460000000,0,2,3],[3580114125640000000,1,4],[777564651350000000,1,5],[1876286150000000,1,0],[1876286150000000,1,1],[1876286150000000,1,2],[1876286150000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,31,[1,14,17,25,30]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,14,[1,9,13]⟩,⟨7,1,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,15,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07412

namespace NOTTKernel.R07413
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,15,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000787734600,[],[[886792452830200000,0,0,1],[75471698113200000,0,2,3],[3774897796660000000,1,5],[1312891000000000,1,0],[1312891000000000,1,1],[1312891000000000,1,2],[1312891000000000,1,3],[1312891000000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,15,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,1,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,15,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07413
