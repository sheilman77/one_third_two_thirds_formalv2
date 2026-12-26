module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00066
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,3,3],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003378729965,[],[[595316616732000000,0,0,1],[54947029968200000,0,2,3],[308778584276800000,0,3,4],[4102534362230000000,1,4],[6757459930000000,1,0],[6757459930000000,1,1],[6757459930000000,1,2],[6757459930000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,54,[1,2,13,16,28,31,38,44,49,50,53]⟩,⟨2,0,[]⟩,⟨3,4,[]⟩,⟨4,10,[]⟩,⟨5,11,[1,7,10]⟩,⟨6,0,[]⟩,⟨7,2,[]⟩,⟨11,2,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,3,3],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00066

namespace NOTTKernel.R00067
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,3,4],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017109531020,[],[[30611045348790000,7,0,1],[34694477325610000,7,1,2],[19342320935890000000,1,4],[1538637545175000000000,5,2,4],[34219062040000000,1,0],[34219062040000000,1,1],[34219062040000000,1,2],[34219062040000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,15,[7]⟩,⟨2,5,[]⟩,⟨3,9,[1]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨11,3,[]⟩,⟨15,0,[]⟩,⟨20,0,[]⟩,⟨21,0,[]⟩,⟨22,0,[]⟩,⟨23,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,3,4],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00067

namespace NOTTKernel.R00068
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,3,5],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008882464364,[],[[458073275294600000,0,1,2],[20842309400570000,7,0,1],[16675181534980000,7,1,2],[11771370235420000000,1,4],[492157622829000000000,5,2,4],[17764928730000000,1,0],[17764928730000000,1,1],[17764928730000000,1,2],[17764928730000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,18,[10]⟩,⟨2,8,[]⟩,⟨3,5,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,3,5],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00068

namespace NOTTKernel.R00069
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,3,6],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010826664285,[],[[34100048410450000,7,0,1],[32949975794780000,7,1,2],[19699054500880000000,1,4],[1327257462246000000000,5,2,4],[21653328570000000,1,0],[21653328570000000,1,1],[21653328570000000,1,2],[21653328570000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,13,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨22,0,[]⟩,⟨23,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,3,6],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00069

namespace NOTTKernel.R00070
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,3,7],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007183735099,[],[[393431993524600000,0,1,2],[23411316528620000,7,0,1],[18443097707370000,7,1,2],[373656174370000000,1,3],[12646262358250000000,1,4],[581120281932000000000,5,2,4],[14367470200000000,1,0],[14367470200000000,1,1],[14367470200000000,1,2]]⟩
def row : Evidence := ⟨key, packet, [⟨1,14,[]⟩,⟨2,8,[]⟩,⟨3,5,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,3,7],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00070

namespace NOTTKernel.R00071
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,3,11],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006113396650,[],[[727907515310500000,0,0,1],[132193165841900000,0,2,3],[6994965942380000,7,0,1],[7007192735680000000,1,4],[12226793300000000,1,0],[12226793300000000,1,1],[12226793300000000,1,2],[12226793300000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,14,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨4,6,[]⟩,⟨5,4,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,3,11],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00071
