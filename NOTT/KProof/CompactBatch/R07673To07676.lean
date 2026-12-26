module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07673
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,7,39],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052594582642,[],[[10526980651410000,7,4,5],[2500000000000000000000,5,5,6],[3947301934859000,12,3,5],[125000000000000000000,25,6,20,157],[75135118060000000,1,0],[75135118060000000,1,1],[75135118060000000,1,2],[75135118060000000,1,3],[75135118060000000,1,4],[75135118060000000,1,5],[75135118060000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,7,39],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07673

namespace NOTTKernel.R07674
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,7,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041917077342,[],[[8987005625870000,7,4,5],[2042848788823000000000,5,5,6],[4101299437413000,12,3,5],[147857560558850000000,25,6,20,157],[59881539060000000,1,0],[59881539060000000,1,1],[59881539060000000,1,2],[59881539060000000,1,3],[59881539060000000,1,4],[59881539060000000,1,5],[59881539060000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,7,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07674

namespace NOTTKernel.R07675
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,7,55],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047332315814,[],[[5882768195400000,7,4,5],[1397069204885000000000,5,5,6],[4411723180460000,12,3,5],[180146539755750000000,25,6,20,157],[67617594020000000,1,0],[67617594020000000,1,1],[67617594020000000,1,2],[67617594020000000,1,3],[67617594020000000,1,4],[67617594020000000,1,5],[67617594020000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,7,55],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07675

namespace NOTTKernel.R07676
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,7,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040955392030,[],[[10669749199410000,7,4,5],[2042277253614000000000,5,5,6],[3933025080059000,12,3,5],[147886137319300000000,25,6,20,157],[58507702900000000,1,0],[58507702900000000,1,1],[58507702900000000,1,2],[58507702900000000,1,3],[58507702900000000,1,4],[58507702900000000,1,5],[58507702900000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,7,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07676
