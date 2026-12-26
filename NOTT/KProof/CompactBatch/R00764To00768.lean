module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00764
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,3,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037196960088,[],[[164131067401300000,4,1,2],[289506231722500000,4,4,5],[1549159928237000000000,5,5,6],[1390675885927000,12,3,5],[126189559729950000000,25,6,20,157],[53138514410000000,1,0],[53138514410000000,1,1],[53138514410000000,1,2],[53138514410000000,1,3],[53138514410000000,1,4],[53138514410000000,1,5],[53138514410000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,10,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨9,8,[]⟩,⟨11,3,[]⟩,⟨13,6,[]⟩,⟨15,2,[]⟩,⟨21,12,[]⟩,⟨23,2,[]⟩,⟨29,4,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,3,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00764

namespace NOTTKernel.R00765
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,3,43],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024931399725,[],[[214373314678300000,4,1,2],[287411742436000000,4,4,5],[1567718669692000000000,5,5,6],[1159639817594000,12,3,5],[112739547078600000000,25,6,20,157],[35616285320000000,1,0],[35616285320000000,1,1],[35616285320000000,1,2],[35616285320000000,1,3],[35616285320000000,1,4],[35616285320000000,1,5],[35616285320000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,4,[]⟩,⟨2,6,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,5,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,6,[]⟩,⟨23,2,[]⟩,⟨29,4,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨107,1,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,3,43],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00765

namespace NOTTKernel.R00766
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,3,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027168302091,[],[[204349351723200000,4,1,2],[249894695381100000,4,4,5],[1842923423599000000000,5,5,6],[1571142588126000,12,3,5],[102174675861600000000,25,6,20,157],[38811860130000000,1,0],[38811860130000000,1,1],[38811860130000000,1,2],[38811860130000000,1,3],[38811860130000000,1,4],[38811860130000000,1,5],[38811860130000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,4,[]⟩,⟨2,8,[]⟩,⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,7,[]⟩,⟨11,2,[]⟩,⟨13,4,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,0,[]⟩,⟨29,7,[1]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,3,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00766

namespace NOTTKernel.R00767
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,3,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020115526255,[],[[219063228140900000,4,1,2],[246992606043400000,4,4,5],[1623281795165000000000,5,5,6],[1525527581582000,12,3,5],[109531614070450000000,25,6,20,157],[28736466080000000,1,0],[28736466080000000,1,1],[28736466080000000,1,2],[28736466080000000,1,3],[28736466080000000,1,4],[28736466080000000,1,5],[28736466080000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,4,[]⟩,⟨2,10,[]⟩,⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,9,[]⟩,⟨11,4,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,2,[]⟩,⟨29,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,3,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00767

namespace NOTTKernel.R00768
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,3,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016407142317,[],[[204182544537500000,4,1,2],[239951009246200000,4,4,5],[1849079836039000000000,5,5,6],[1667759180748000,12,3,5],[102091272268750000000,25,6,20,157],[23438774740000000,1,0],[23438774740000000,1,1],[23438774740000000,1,2],[23438774740000000,1,3],[23438774740000000,1,4],[23438774740000000,1,5],[23438774740000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,6,[]⟩,⟨2,8,[]⟩,⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,12,[]⟩,⟨11,2,[]⟩,⟨13,4,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,0,[]⟩,⟨29,7,[1]⟩,⟨31,1,[]⟩,⟨35,2,[]⟩,⟨39,0,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,3,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00768
