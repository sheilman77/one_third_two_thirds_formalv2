module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R08049
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,3,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1239840000000000,12400410682490937120,[1,1,1,2,1,3,2,5,1,4,9,2,5,4,14,9,32,9,41],[[349475785535787120000000,0,3,4],[238823540796768480000000,0,4,5],[169862409436598928000000,0,5,6],[152523403463616192000000,15],[2413677787547544000000000,1,6],[2872403560252800000000,1,0],[2872403560252800000000,1,1],[2872403560252800000000,1,2],[2872403560252800000000,1,3],[2872403560252800000000,1,4],[2872403560252800000000,1,5],[1,33,5,0,4575702103908485760000000000],[1,34,5,1,4575702103908485760000000000],[1,33,7,0,4575702103908485760000000000],[1,34,7,1,1525234034636161920000000000],[1,33,15,0,4575702103908485760000000000],[1,34,15,1,915140420781697152000000000],[1,33,21,0,4575702103908485760000000000],[1,34,21,1,4575702103908485760000000000],[1,33,23,0,9151404207816971520000000000],[1,34,23,1,2287851051954242880000000000],[1,33,31,0,13727106311725457280000000000],[1,34,31,1,1525234034636161920000000000],[1,33,39,0,4575702103908485760000000000],[1,34,39,1,915140420781697152000000000],[1,33,47,0,9151404207816971520000000000],[1,34,47,1,653671729129783680000000000],[1,33,55,0,13727106311725457280000000000],[1,34,55,1,1525234034636161920000000000],[1,33,63,0,36605616831267886080000000000],[1,34,63,1,1143925525977121440000000000],[1,33,95,0,13727106311725457280000000000],[1,34,95,1,1525234034636161920000000000],[1,33,127,0,50332723142993343360000000000],[1,34,127,1,1227627393731544960000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨3,21,[]⟩,⟨5,48,[36]⟩,⟨7,10,[]⟩,⟨11,8,[]⟩,⟨15,6,[]⟩,⟨21,5,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,3,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08049

namespace NOTTKernel.R08050
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,3,35],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046629618672,[],[[142400044293400000,4,4,5],[24804953659570000000,1,6],[2473833991861000000000,5,5,6],[3628331573344000,28,3,5,5],[66613740960000000,1,0],[66613740960000000,1,1],[66613740960000000,1,2],[66613740960000000,1,3],[66613740960000000,1,4],[66613740960000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,3,35],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08050

namespace NOTTKernel.R08051
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,3,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10044076267816,[],[[143960067438600000,4,4,5],[24798439472960000000,1,6],[2473547337608000000000,5,5,6],[3613304650398000,28,3,5,5],[62966096880000000,1,0],[62966096880000000,1,1],[62966096880000000,1,2],[62966096880000000,1,3],[62966096880000000,1,4],[62966096880000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,3,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08051

namespace NOTTKernel.R08052
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,3,43],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033908327559,[],[[245489137105700000,4,4,5],[24597354178510000000,1,6],[2454891371057000000000,5,5,6],[2635325886830000,28,3,5,5],[48440467940000000,1,0],[48440467940000000,1,1],[48440467940000000,1,2],[48440467940000000,1,3],[48440467940000000,1,4],[48440467940000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,10,[1,2,3,4,5,6,7,8,9]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,3,43],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08052

namespace NOTTKernel.R08053
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,3,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033129295312,[],[[245489137105700000,4,4,5],[24596241275300000000,1,6],[2454891371057000000000,5,5,6],[2635325886830000,28,3,5,5],[47327564730000000,1,0],[47327564730000000,1,1],[47327564730000000,1,2],[47327564730000000,1,3],[47327564730000000,1,4],[47327564730000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,12,[1,2,3,4,5,6,7,8,9]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,3,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08053

namespace NOTTKernel.R08054
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,5,3,55],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035256670791,[],[[166020056030100000,4,4,5],[24745304819600000000,1,6],[2469493814704000000000,5,5,6],[3400811810290000,28,3,5,5],[50366672560000000,1,0],[50366672560000000,1,1],[50366672560000000,1,2],[50366672560000000,1,3],[50366672560000000,1,4],[50366672560000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,5,3,55],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08054
