module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10042
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,19],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053890495530,[],[[50000000000000000,7,3,4],[27069624657300000000,1,5],[2302019283525000000000,5,4,5],[89817492550000000,1,0],[89817492550000000,1,1],[89817492550000000,1,2],[89817492550000000,1,3],[89817492550000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,19],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10042

namespace NOTTKernel.R10043
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048983027232,[],[[50000000000000000,7,3,4],[25978596112530000000,1,5],[2410304226619000000000,5,4,5],[81638378720000000,1,0],[81638378720000000,1,1],[81638378720000000,1,2],[81638378720000000,1,3],[81638378720000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,3,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10043

namespace NOTTKernel.R10044
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033020932974,[],[[50000000000000000,7,3,4],[25687794263290000000,1,5],[2436724062500000000000,5,4,5],[55034888290000000,1,0],[55034888290000000,1,1],[55034888290000000,1,2],[55034888290000000,1,3],[55034888290000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,4,[1]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10044
