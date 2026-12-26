module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09998
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,5,19],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030881346838,[],[[49799341183950000,7,3,4],[445433841860000000,1,5],[27574627588190000000,1,6],[2226882980553000000000,5,4,6],[44116209770000000,1,0],[44116209770000000,1,1],[44116209770000000,1,2],[44116209770000000,1,3],[44116209770000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨15,25,[1,2,3,4,5,6]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,1,[]⟩,⟨39,0,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,5,19],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09998

namespace NOTTKernel.R09999
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,5,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027558987029,[],[[49733460920530000,7,3,4],[572448140420000000,1,5],[27410330865400000000,1,6],[2236250003659000000000,5,4,6],[39369981470000000,1,0],[39369981470000000,1,1],[39369981470000000,1,2],[39369981470000000,1,3],[39369981470000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨15,22,[1,2,3,4,5]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,1,[]⟩,⟨39,0,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,5,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09999

namespace NOTTKernel.R10000
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,5,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009552258234,[],[[49159610577140000,7,3,4],[1694424928920000000,1,5],[30146831721920000000,1,6],[1902642493841000000000,5,4,6],[13646083190000000,1,0],[13646083190000000,1,1],[13646083190000000,1,2],[13646083190000000,1,3],[13646083190000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,5,[]⟩,⟨5,8,[]⟩,⟨7,4,[]⟩,⟨15,13,[1,7,11,12]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,3,[]⟩,⟨39,0,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,5,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10000

namespace NOTTKernel.R10001
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,5,37],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048276887142,[],[[31962483536810000,7,3,4],[353166449328800000,4,4,5],[16429402746790000000,1,6],[1636043576516000000000,5,5,6],[68966981630000000,1,0],[68966981630000000,1,1],[68966981630000000,1,2],[68966981630000000,1,3],[68966981630000000,1,4],[68966981630000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,5,37],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10001

namespace NOTTKernel.R10002
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,5,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047327524082,[],[[31947044325280000,7,3,4],[353246590577300000,4,4,5],[16431759057180000000,1,6],[1636414830849000000000,5,5,6],[67610748690000000,1,0],[67610748690000000,1,1],[67610748690000000,1,2],[67610748690000000,1,3],[67610748690000000,1,4],[67610748690000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,5,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10002

namespace NOTTKernel.R10003
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,3,5,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037236997155,[],[[30543585791960000,7,3,4],[360531607620300000,4,4,5],[16754822433230000000,1,6],[1670162672301000000000,5,5,6],[53195710220000000,1,0],[53195710220000000,1,1],[53195710220000000,1,2],[53195710220000000,1,3],[53195710220000000,1,4],[53195710220000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,3,5,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10003
