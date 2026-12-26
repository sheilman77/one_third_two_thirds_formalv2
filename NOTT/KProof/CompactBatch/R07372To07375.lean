module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07372
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,15,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000253838543,[],[[844031519320000000,0,0,1],[124575671670300000,0,5,6],[15696404504850000000,25,6,20,157],[362626490000000,1,0],[362626490000000,1,1],[362626490000000,1,2],[362626490000000,1,3],[362626490000000,1,4],[362626490000000,1,5],[362626490000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,70,[]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,18,[]⟩,⟨7,6,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,3,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,15,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07372

namespace NOTTKernel.R07373
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,15,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003544112670,[],[[719211323104200000,0,0,1],[206413104741800000,0,4,5],[3718778607700000,7,0,1],[18593893038500000000,25,6,20,157],[5063018100000000,1,0],[5063018100000000,1,1],[5063018100000000,1,2],[5063018100000000,1,3],[5063018100000000,1,4],[5063018100000000,1,5],[5063018100000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,63,[]⟩,⟨2,0,[]⟩,⟨3,6,[]⟩,⟨5,23,[]⟩,⟨7,4,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,15,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07373

namespace NOTTKernel.R07374
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,15,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002291578108,[],[[730850242364600000,0,0,1],[188573626193300000,0,4,5],[4028806572110000,7,0,1],[20144032860550000000,25,6,20,157],[3273683010000000,1,0],[3273683010000000,1,1],[3273683010000000,1,2],[3273683010000000,1,3],[3273683010000000,1,4],[3273683010000000,1,5],[3273683010000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,63,[]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,14,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,15,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07374

namespace NOTTKernel.R07375
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001276179864,[],[[683518593744200000,0,0,1],[283799254034500000,0,3,4],[3270342188570000000,1,5],[2126966440000000,1,0],[2126966440000000,1,1],[2126966440000000,1,2],[2126966440000000,1,3],[2126966440000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,43,[35,39]⟩,⟨2,0,[]⟩,⟨3,4,[]⟩,⟨5,8,[]⟩,⟨7,2,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07375
