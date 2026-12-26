module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10052
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,5,3,35],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10063683004400,[],[[102525149792500000,4,4,5],[24902585757830000000,1,6],[2481161003726000000000,5,5,6],[4012426494624000,28,3,5,3],[90975720570000000,1,0],[90975720570000000,1,1],[90975720570000000,1,2],[90975720570000000,1,3],[90975720570000000,1,4],[90975720570000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,5,3,35],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10052

namespace NOTTKernel.R10053
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,5,3,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10060961091275,[],[[102822287069400000,4,4,5],[24898151320760000000,1,6],[2481106404751000000000,5,5,6],[4009564319804000,28,3,5,3],[87087273250000000,1,0],[87087273250000000,1,1],[87087273250000000,1,2],[87087273250000000,1,3],[87087273250000000,1,4],[87087273250000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,5,3,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10053

namespace NOTTKernel.R10054
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,5,3,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048206707990,[],[[83011710242000000,4,4,5],[24916332708130000000,1,6],[2484746598243000000000,5,5,6],[4200389701094000,28,3,5,3],[68866725700000000,1,0],[68866725700000000,1,1],[68866725700000000,1,2],[68866725700000000,1,3],[68866725700000000,1,4],[68866725700000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,5,3,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10054

namespace NOTTKernel.R10055
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,5,3,55],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10051410620422,[],[[89703986387900000,4,4,5],[24908612668470000000,1,6],[2483516892501000000000,5,5,6],[4135926351119000,28,3,5,3],[73443743460000000,1,0],[73443743460000000,1,1],[73443743460000000,1,2],[73443743460000000,1,3],[73443743460000000,1,4],[73443743460000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,5,3,55],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10055

namespace NOTTKernel.R10056
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,5,3,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10045578059513,[],[[72971346325100000,4,4,5],[24931026664720000000,1,6],[2486591515113000000000,5,5,6],[4297103506523000,28,3,5,3],[65111513590000000,1,0],[65111513590000000,1,1],[65111513590000000,1,2],[65111513590000000,1,3],[65111513590000000,1,4],[65111513590000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,5,3,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10056
