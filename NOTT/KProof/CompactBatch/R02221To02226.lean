module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R02221
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,3,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035475273686,[],[[12123922160530000,7,2,3],[211534455800400000,4,3,4],[33361316129710000,7,4,5],[21204124542450000000,1,6],[1220787054967000000000,5,5,6],[50678962410000000,1,0],[50678962410000000,1,1],[50678962410000000,1,2],[50678962410000000,1,3],[50678962410000000,1,4],[50678962410000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,4,[]⟩,⟨9,8,[]⟩,⟨11,4,[]⟩,⟨13,6,[]⟩,⟨15,2,[]⟩,⟨19,4,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,3,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02221

namespace NOTTKernel.R02222
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,3,43],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040396252330,[],[[13658515300300000,7,2,3],[200416381879400000,4,3,4],[33149923255880000,7,4,5],[20099347119840000000,1,6],[1310828506794000000000,5,5,6],[57708931900000000,1,0],[57708931900000000,1,1],[57708931900000000,1,2],[57708931900000000,1,3],[57708931900000000,1,4],[57708931900000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,4,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨123,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,3,43],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02222

namespace NOTTKernel.R02223
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,3,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037369018120,[],[[16092679411480000,7,2,3],[173304675038600000,4,3,4],[33288426542330000,7,4,5],[17383851815460000000,1,6],[1595795903847000000000,5,5,6],[53384311600000000,1,0],[53384311600000000,1,1],[53384311600000000,1,2],[53384311600000000,1,3],[53384311600000000,1,4],[53384311600000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,4,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,3,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02223

namespace NOTTKernel.R02224
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,3,51],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033025294261,[],[[13463471707170000,7,2,3],[177669332117100000,4,3,4],[34384797540560000,7,4,5],[17814112203510000000,1,6],[1661786432886000000000,5,5,6],[47178991800000000,1,0],[47178991800000000,1,1],[47178991800000000,1,2],[47178991800000000,1,3],[47178991800000000,1,4],[47178991800000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨19,2,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,3,51],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02224

namespace NOTTKernel.R02225
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,3,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029819240934,[],[[14355068214660000,7,2,3],[175885940241800000,4,3,4],[76601277853000000000,5,1,4],[33645162491310000,7,4,5],[16865180161280000000,1,6],[1682258124566000000000,5,5,6],[42598915620000000,1,0],[42598915620000000,1,1],[42598915620000000,1,2],[42598915620000000,1,3],[42598915620000000,1,4],[42598915620000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,6,[1]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,3,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02225

namespace NOTTKernel.R02226
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,3,59],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032316566611,[],[[12623152063260000,7,2,3],[172825047852400000,4,3,4],[35047171575750000,7,4,5],[18150726069090000000,1,6],[1694261203039000000000,5,5,6],[46166523730000000,1,0],[46166523730000000,1,1],[46166523730000000,1,2],[46166523730000000,1,3],[46166523730000000,1,4],[46166523730000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨19,2,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨123,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,3,59],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02226
