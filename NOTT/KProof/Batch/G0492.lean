module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06689
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,10],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011905157264,[],[[93324623000000,0,0,1],[49995333768850000,7,0,1],[2499766688442000000000,5,1,3],[25021477198950000000,1,4],[23810314530000000,1,0],[23810314530000000,1,1],[23810314530000000,1,2],[23810314530000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,21,[]⟩,⟨2,3,[]⟩,⟨3,4,[]⟩,⟨5,4,[]⟩,⟨7,1,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨26,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,10],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06689

namespace NOTTKernel.R06690
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,11],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008871960171,[],[[824525899905300000,0,0,1],[8773705004740000,7,0,1],[8791448925080000000,1,4],[17743920340000000,1,0],[17743920340000000,1,1],[17743920340000000,1,2],[17743920340000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,11,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,1,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,11],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06690

namespace NOTTKernel.R06691
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006483223194,[],[[913160250671400000,0,0,1],[17905102954300000,0,2,3],[6906431083810000000,1,4],[12966446390000000,1,0],[12966446390000000,1,1],[12966446390000000,1,2],[12966446390000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,1,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06691
