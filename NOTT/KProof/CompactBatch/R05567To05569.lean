module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R05567
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,5,37],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036353180023,[],[[170673943396000000,4,1,2],[67496249306600000,3,3,4,3],[38091490364870000,7,4,5],[22614498900620000000,1,6],[1552892457856000000000,5,5,6],[51933114320000000,1,0],[51933114320000000,1,1],[51933114320000000,1,2],[51933114320000000,1,3],[51933114320000000,1,4],[51933114320000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,19,[]⟩,⟨3,10,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨9,7,[]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,5,37],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05567

namespace NOTTKernel.R05568
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,5,39],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041953337342,[],[[146928230977200000,4,1,2],[29249172706020000,7,4,5],[1563627210598000000000,5,5,6],[1340441574512000,12,3,5],[2701731634516000000,27,7958],[59933339060000000,1,0],[59933339060000000,1,1],[59933339060000000,1,2],[59933339060000000,1,3],[59933339060000000,1,4],[59933339060000000,1,5],[59933339060000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨2,12,[]⟩,⟨3,8,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨9,29,[]⟩,⟨11,3,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,5,39],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05568

namespace NOTTKernel.R05569
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,5,45],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029939885102,[],[[223450632715700000,4,1,2],[16423621504600000,3,3,4,3],[38006287288990000,7,4,5],[22387834536000000000,1,6],[1566122401742000000000,5,5,6],[42771264430000000,1,0],[42771264430000000,1,1],[42771264430000000,1,2],[42771264430000000,1,3],[42771264430000000,1,4],[42771264430000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,30,[]⟩,⟨3,12,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,2,[]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,5,45],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05569
