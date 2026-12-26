module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07647
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,3,35],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10085270408559,[],[[10526980651410000,7,4,5],[2500000000000000000000,5,5,6],[3947301934859000,12,3,5],[125000000000000000000,25,6,20,157],[121814869370000000,1,0],[121814869370000000,1,1],[121814869370000000,1,2],[121814869370000000,1,3],[121814869370000000,1,4],[121814869370000000,1,5],[121814869370000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,3,35],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07647

namespace NOTTKernel.R07648
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,3,39],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10082365139122,[],[[10526980651410000,7,4,5],[2500000000000000000000,5,5,6],[3947301934859000,12,3,5],[125000000000000000000,25,6,20,157],[117664484460000000,1,0],[117664484460000000,1,1],[117664484460000000,1,2],[117664484460000000,1,3],[117664484460000000,1,4],[117664484460000000,1,5],[117664484460000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,3,39],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07648

namespace NOTTKernel.R07649
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,3,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10068821175157,[],[[8837964274000000,7,4,5],[1989037785748000000000,5,5,6],[4116203572600000,12,3,5],[150548110712600000000,25,6,20,157],[98315964510000000,1,0],[98315964510000000,1,1],[98315964510000000,1,2],[98315964510000000,1,3],[98315964510000000,1,4],[98315964510000000,1,5],[98315964510000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,3,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07649

namespace NOTTKernel.R07650
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,3,55],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10074369548862,[],[[11697410045650000,7,4,5],[1549679103706000000000,5,5,6],[3830258995435000,12,3,5],[172516044814700000000,25,6,20,157],[106242212660000000,1,0],[106242212660000000,1,1],[106242212660000000,1,2],[106242212660000000,1,3],[106242212660000000,1,4],[106242212660000000,1,5],[106242212660000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,3,55],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07650

namespace NOTTKernel.R07651
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,3,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10068203927988,[],[[10789966452140000,7,4,5],[1969130945465000000000,5,5,6],[3921003354786000,12,3,5],[151543452726750000000,25,6,20,157],[97434182840000000,1,0],[97434182840000000,1,1],[97434182840000000,1,2],[97434182840000000,1,3],[97434182840000000,1,4],[97434182840000000,1,5],[97434182840000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,3,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07651
