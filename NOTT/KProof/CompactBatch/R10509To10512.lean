module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10509
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,3,35],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10111111111110,[],[[528525617970000000000,5,3,4],[47357371910150000,7,4,5],[23837416113800000000,1,6],[2367868595507000000000,5,5,6],[158730158730000000,1,0],[158730158730000000,1,1],[158730158730000000,1,2],[158730158730000000,1,3],[158730158730000000,1,4],[158730158730000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,3,35],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10509

namespace NOTTKernel.R10510
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,3,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10111111111111,[],[[40032926598840000,7,4,5],[9967073401160000,8,4,5],[25158730158730000000,1,6],[2500000000000000000000,5,5,6],[158730158730000000,1,0],[158730158730000000,1,1],[158730158730000000,1,2],[158730158730000000,1,3],[158730158730000000,1,4],[158730158730000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,3,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10510

namespace NOTTKernel.R10511
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,3,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10106376554445,[],[[50000000000000000,7,4,5],[25151966506350000000,1,6],[2500000000000000000000,5,5,6],[151966506350000000,1,0],[151966506350000000,1,1],[151966506350000000,1,2],[151966506350000000,1,3],[151966506350000000,1,4],[151966506350000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,3,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10511

namespace NOTTKernel.R10512
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,3,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090266744918,[],[[50000000000000000,7,4,5],[25128952492740000000,1,6],[2500000000000000000000,5,5,6],[128952492740000000,1,0],[128952492740000000,1,1],[128952492740000000,1,2],[128952492740000000,1,3],[128952492740000000,1,4],[128952492740000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,3,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10512
