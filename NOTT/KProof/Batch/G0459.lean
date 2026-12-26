module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06281
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,7,39],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015588049372,[],[[90602856477600000,4,3,4],[45469857176120000,7,4,5],[1713689631896000000000,5,5,6],[2833296085716000000,27,7958],[22268641960000000,1,0],[22268641960000000,1,1],[22268641960000000,1,2],[22268641960000000,1,3],[22268641960000000,1,4],[22268641960000000,1,5],[22268641960000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,17,[]⟩,⟨7,4,[]⟩,⟨9,31,[]⟩,⟨11,3,[]⟩,⟨13,6,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,7,39],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06281

namespace NOTTKernel.R06282
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,7,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011676887832,[],[[59866023826100000,4,3,4],[47006698808700000,7,4,5],[1035851418298000000000,5,5,6],[3664818462572000000,27,7958],[16681268330000000,1,0],[16681268330000000,1,1],[16681268330000000,1,2],[16681268330000000,1,3],[16681268330000000,1,4],[16681268330000000,1,5],[16681268330000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,23,[]⟩,⟨7,6,[]⟩,⟨9,31,[]⟩,⟨11,3,[]⟩,⟨13,6,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,7,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06282

namespace NOTTKernel.R06283
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,7,55],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004971575784,[],[[79436924036400000,4,3,4],[46028153798180000,7,4,5],[1718722692792000000000,5,5,6],[2884092687026000000,27,7958],[7102251120000000,1,0],[7102251120000000,1,1],[7102251120000000,1,2],[7102251120000000,1,3],[7102251120000000,1,4],[7102251120000000,1,5],[7102251120000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,17,[]⟩,⟨7,6,[]⟩,⟨9,23,[]⟩,⟨11,3,[]⟩,⟨13,6,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,7,55],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06283

namespace NOTTKernel.R06284
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,7,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004826761129,[],[[336563562944000000,0,3,4],[33171821852800000,7,4,5],[1248830490779000000000,5,5,6],[2068351694502000000,27,7958],[6895373040000000,1,0],[6895373040000000,1,1],[6895373040000000,1,2],[6895373040000000,1,3],[6895373040000000,1,4],[6895373040000000,1,5],[6895373040000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,17,[]⟩,⟨7,4,[]⟩,⟨9,15,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,7,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06284
