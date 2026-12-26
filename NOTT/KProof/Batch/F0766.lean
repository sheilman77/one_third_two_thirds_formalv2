module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10783
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,3,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002508414276,[],[[551648162749900000,0,0,1],[405478183397800000,0,2,3],[4159360021260000000,1,3],[134276399660000,7,2,3],[6271035690000000,1,0],[6271035690000000,1,1],[6271035690000000,1,2]]⟩
def row : Evidence := ⟨key, packet, [⟨1,33,[1,2,8,9,14,15,18,20,21,23,24,26,27,28,29,30]⟩,⟨2,3,[]⟩,⟨3,3,[2]⟩,⟨7,2,[1]⟩,⟨9,14,[1,2,3,4,5,6,7,8,9,10,11]⟩,⟨11,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,3,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10783

namespace NOTTKernel.R10784
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,3,2],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022687111763,[],[[789187673091200000,0,0,1],[10540616345440000,7,0,1],[9396206460390000000,1,2],[1257845443860000000,1,3],[56717779410000000,1,0],[56717779410000000,1,1]]⟩
def row : Evidence := ⟨key, packet, [⟨1,13,[1,2,8,11]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,3,2],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10784

namespace NOTTKernel.R10785
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,3,3],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009100493724,[],[[762464893134800000,0,0,1],[11876755343260000,7,0,1],[8984500019780000000,1,2],[2937757792100000000,1,3],[22751234310000000,1,0],[22751234310000000,1,1]]⟩
def row : Evidence := ⟨key, packet, [⟨1,5,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,3,3],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10785

namespace NOTTKernel.R10786
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,3,7],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011859496848,[],[[45505311200150000,7,0,1],[2724734439993000000000,5,1,2],[18287615542340000000,1,3],[898937759970000000000,5,2,3],[29648742120000000,1,0],[29648742120000000,1,1],[29648742120000000,1,2]]⟩
def row : Evidence := ⟨key, packet, [⟨1,4,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,3,7],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10786
