module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07586
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,15,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009770090210,[],[[23296252199590000,7,0,1],[38351873900200000,7,3,4],[1505562170061000000000,5,4,6],[116481260997950000000,25,6,20,157],[13957271730000000,1,0],[13957271730000000,1,1],[13957271730000000,1,2],[13957271730000000,1,3],[13957271730000000,1,4],[13957271730000000,1,5],[13957271730000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,0,[]⟩,⟨3,4,[]⟩,⟨5,10,[]⟩,⟨7,5,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,15,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07586

namespace NOTTKernel.R07587
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,19],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053890495530,[],[[50000000000000000,7,3,4],[27069624657300000000,1,5],[2302019283525000000000,5,4,5],[89817492550000000,1,0],[89817492550000000,1,1],[89817492550000000,1,2],[89817492550000000,1,3],[89817492550000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,19],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07587

namespace NOTTKernel.R07588
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048983027232,[],[[50000000000000000,7,3,4],[25978596112530000000,1,5],[2410304226619000000000,5,4,5],[81638378720000000,1,0],[81638378720000000,1,1],[81638378720000000,1,2],[81638378720000000,1,3],[81638378720000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,3,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07588

namespace NOTTKernel.R07589
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033020932974,[],[[50000000000000000,7,3,4],[25687794263290000000,1,5],[2436724062500000000000,5,4,5],[55034888290000000,1,0],[55034888290000000,1,1],[55034888290000000,1,2],[55034888290000000,1,3],[55034888290000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,2,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,4,[1]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07589
