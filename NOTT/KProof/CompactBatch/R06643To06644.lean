module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06643
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,5,7,39],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026627566609,[],[[304680498173400000,4,4,5],[1841224935187000000000,5,5,6],[2065165101345000,12,3,5],[152340249086700000000,25,6,20,157],[38039380870000000,1,0],[38039380870000000,1,1],[38039380870000000,1,2],[38039380870000000,1,3],[38039380870000000,1,4],[38039380870000000,1,5],[38039380870000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,14,[]⟩,⟨2,10,[]⟩,⟨3,6,[]⟩,⟨5,8,[]⟩,⟨7,4,[]⟩,⟨10,11,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,8,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,5,7,39],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06643

namespace NOTTKernel.R06644
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,5,7,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015320814348,[],[[5739925283290000,7,0,1],[224610549560600000,4,4,5],[1810361334937000000000,5,5,6],[2549442617193000,12,3,5],[141004901196750000000,25,6,20,157],[21886877640000000,1,0],[21886877640000000,1,1],[21886877640000000,1,2],[21886877640000000,1,3],[21886877640000000,1,4],[21886877640000000,1,5],[21886877640000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,14,[]⟩,⟨2,12,[]⟩,⟨3,6,[]⟩,⟨5,8,[]⟩,⟨7,4,[]⟩,⟨10,13,[]⟩,⟨11,6,[]⟩,⟨15,2,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,5,7,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06644
