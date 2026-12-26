module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07631
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,1,33],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10111111111110,[],[[11626088534950000,7,3,4],[44186955732520000,7,4,5],[28272319040970000000,1,6],[1607336685028000000000,5,5,6],[158730158730000000,1,0],[158730158730000000,1,1],[158730158730000000,1,2],[158730158730000000,1,3],[158730158730000000,1,4],[158730158730000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨97,0,[]⟩,⟨99,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,1,33],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07631

namespace NOTTKernel.R07632
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,1,35],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10111111111111,[],[[28196425925770000,7,3,4],[35901787037110000,7,4,5],[18109623677290000000,1,6],[1795089351856000000000,5,5,6],[158730158730000000,1,0],[158730158730000000,1,1],[158730158730000000,1,2],[158730158730000000,1,3],[158730158730000000,1,4],[158730158730000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,1,35],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07632

namespace NOTTKernel.R07633
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,1,37],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10111111111110,[],[[26617127238740000,7,3,4],[36691436380630000,7,4,5],[18504448349040000000,1,6],[1834571819031000000000,5,5,6],[158730158730000000,1,0],[158730158730000000,1,1],[158730158730000000,1,2],[158730158730000000,1,3],[158730158730000000,1,4],[158730158730000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,1,37],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07633

namespace NOTTKernel.R07634
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,1,39],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10111111111112,[],[[19072107795700000,7,3,4],[40463946102150000,7,4,5],[20390703209810000000,1,6],[2023197305108000000000,5,5,6],[158730158730000000,1,0],[158730158730000000,1,1],[158730158730000000,1,2],[158730158730000000,1,3],[158730158730000000,1,4],[158730158730000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,1,39],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07634

namespace NOTTKernel.R07635
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,1,47],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10101166564085,[],[[14615413208910000,7,3,4],[42692293395540000,7,4,5],[21490670360750000000,1,6],[2134614669777000000000,5,5,6],[144523662980000000,1,0],[144523662980000000,1,1],[144523662980000000,1,2],[144523662980000000,1,3],[144523662980000000,1,4],[144523662980000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,1,47],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07635

namespace NOTTKernel.R07636
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,1,55],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10099185810751,[],[[28253559449260000,7,3,4],[35873220275370000,7,4,5],[18078304153040000000,1,6],[1793661013768000000000,5,5,6],[141694015360000000,1,0],[141694015360000000,1,1],[141694015360000000,1,2],[141694015360000000,1,3],[141694015360000000,1,4],[141694015360000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,1,55],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07636
