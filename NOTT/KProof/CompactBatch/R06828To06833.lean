module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06828
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,3,35],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10077759220456,[],[[277792471716200000,4,4,5],[2119986549483000000000,5,5,6],[2324164016194000,12,3,5],[138896235858100000000,25,6,20,157],[111084600650000000,1,0],[111084600650000000,1,1],[111084600650000000,1,2],[111084600650000000,1,3],[111084600650000000,1,4],[111084600650000000,1,5],[111084600650000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,3,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,3,35],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06828

namespace NOTTKernel.R06829
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,3,39],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10071841954149,[],[[261043512449000000,4,4,5],[2293631384685000000000,5,5,6],[2485498366335000,12,3,5],[130521756224500000000,25,6,20,157],[102631363070000000,1,0],[102631363070000000,1,1],[102631363070000000,1,2],[102631363070000000,1,3],[102631363070000000,1,4],[102631363070000000,1,5],[102631363070000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,3,39],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06829

namespace NOTTKernel.R06830
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,3,43],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10054862570105,[],[[178104451421500000,4,4,5],[2333847604000000000000,5,5,6],[3284408871682000,12,3,5],[130034950505150000000,25,6,20,157],[78375100150000000,1,0],[78375100150000000,1,1],[78375100150000000,1,2],[78375100150000000,1,3],[78375100150000000,1,4],[78375100150000000,1,5],[78375100150000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,3,43],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06830

namespace NOTTKernel.R06831
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,3,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047411892921,[],[[291263758955600000,4,4,5],[1467569270893000000000,5,5,6],[2194401841861000,12,3,5],[171269564884550000000,25,6,20,157],[67731275600000000,1,0],[67731275600000000,1,1],[67731275600000000,1,2],[67731275600000000,1,3],[67731275600000000,1,4],[67731275600000000,1,5],[67731275600000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,6,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,8,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,3,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06831

namespace NOTTKernel.R06832
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,3,55],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10050479277639,[],[[151311877383400000,4,4,5],[1694554145181000000000,5,5,6],[3542488341105000,12,3,5],[162491936994000000000,25,6,20,157],[72113253770000000,1,0],[72113253770000000,1,1],[72113253770000000,1,2],[72113253770000000,1,3],[72113253770000000,1,4],[72113253770000000,1,5],[72113253770000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,5,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,3,55],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06832

namespace NOTTKernel.R06833
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,3,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10045244478735,[],[[143190325162900000,4,4,5],[1993160237436000000000,5,5,6],[3620719192869000,12,3,5],[147710865903350000000,25,6,20,157],[64634969620000000,1,0],[64634969620000000,1,1],[64634969620000000,1,2],[64634969620000000,1,3],[64634969620000000,1,4],[64634969620000000,1,5],[64634969620000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨11,3,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,3,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06833
