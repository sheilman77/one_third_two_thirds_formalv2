module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06900
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,5,37],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10061258681337,[],[[30861006274760000,7,4,5],[2388995317707000000000,5,5,6],[1913899372524000,12,3,5],[130550234114650000000,25,6,20,157],[87512401910000000,1,0],[87512401910000000,1,1],[87512401910000000,1,2],[87512401910000000,1,3],[87512401910000000,1,4],[87512401910000000,1,5],[87512401910000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,5,37],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06900

namespace NOTTKernel.R06901
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,5,39],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10056080062717,[],[[27057415604060000,7,4,5],[2500000000000000000000,5,5,6],[2294258439594000,12,3,5],[125000000000000000000,25,6,20,157],[80114375310000000,1,0],[80114375310000000,1,1],[80114375310000000,1,2],[80114375310000000,1,3],[80114375310000000,1,4],[80114375310000000,1,5],[80114375310000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,4,[1,2,3]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,5,39],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06901

namespace NOTTKernel.R06902
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,5,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037452292927,[],[[17606346373620000,7,4,5],[1760634637362000000000,5,5,6],[3239365362638000,12,3,5],[161968268131900000000,25,6,20,157],[53503275610000000,1,0],[53503275610000000,1,1],[53503275610000000,1,2],[53503275610000000,1,3],[53503275610000000,1,4],[53503275610000000,1,5],[53503275610000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,11,[]⟩,⟨2,13,[]⟩,⟨3,9,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,8,[]⟩,⟨15,2,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,5,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06902

namespace NOTTKernel.R06903
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,5,53],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039320246651,[],[[21541060601010000,7,4,5],[1513674175616000000000,5,5,6],[2845893939899000,12,3,5],[174316291219200000000,25,6,20,157],[56171780930000000,1,0],[56171780930000000,1,1],[56171780930000000,1,2],[56171780930000000,1,3],[56171780930000000,1,4],[56171780930000000,1,5],[56171780930000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,6,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,4,[]⟩,⟨11,6,[]⟩,⟨15,2,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,5,53],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06903

namespace NOTTKernel.R06904
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,5,55],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038926262494,[],[[21186067235960000,7,4,5],[1522053340330000000000,5,5,6],[2881393276404000,12,3,5],[173897332983500000000,25,6,20,157],[55608946420000000,1,0],[55608946420000000,1,1],[55608946420000000,1,2],[55608946420000000,1,3],[55608946420000000,1,4],[55608946420000000,1,5],[55608946420000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,6,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,6,[]⟩,⟨15,2,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,5,55],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06904

namespace NOTTKernel.R06905
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,5,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034274289371,[],[[20044502865880000,7,4,5],[1813913485700000000000,5,5,6],[2995549713412000,12,3,5],[159304325715000000000,25,6,20,157],[48963270530000000,1,0],[48963270530000000,1,1],[48963270530000000,1,2],[48963270530000000,1,3],[48963270530000000,1,4],[48963270530000000,1,5],[48963270530000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,3,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,6,[]⟩,⟨15,2,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,5,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06905
