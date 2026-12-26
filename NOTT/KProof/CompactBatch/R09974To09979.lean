module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09974
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,15,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002086197456,[],[[590060790350500000,0,1,2],[379337091922500000,0,3,4],[277248632180000000,1,5],[2788923704680000000,1,6],[2980282080000000,1,0],[2980282080000000,1,1],[2980282080000000,1,2],[2980282080000000,1,3],[2980282080000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,35,[25]⟩,⟨5,5,[]⟩,⟨7,8,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,15,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09974

namespace NOTTKernel.R09975
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,15,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000494687935,[],[[616514998175500000,0,1,2],[349932741465100000,0,3,4],[559785359710000000,1,5],[2796854070330000000,1,6],[706697050000000,1,0],[706697050000000,1,1],[706697050000000,1,2],[706697050000000,1,3],[706697050000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,32,[]⟩,⟨5,2,[]⟩,⟨7,6,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,15,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09975

namespace NOTTKernel.R09976
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,15,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004103132656,[],[[601771974819300000,0,1,2],[307764047563500000,0,4,5],[22615994404300000,2,1,2],[4529060498940000000,1,6],[5861618080000000,1,0],[5861618080000000,1,1],[5861618080000000,1,2],[5861618080000000,1,3],[5861618080000000,1,4],[5861618080000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,29,[]⟩,⟨5,3,[]⟩,⟨7,4,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,15,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09976

namespace NOTTKernel.R09977
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,15,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002633030575,[],[[943049601959600000,0,1,2],[5698801276290000000,1,6],[3761472250000000,1,0],[3761472250000000,1,1],[3761472250000000,1,2],[3761472250000000,1,3],[3761472250000000,1,4],[3761472250000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,10,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,15,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09977

namespace NOTTKernel.R09978
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007650893166,[],[[560428544368500000,0,1,2],[266908368859000000,0,3,4],[29831354144650000,2,1,2],[53337670193900000,4,3,4],[5979022317540000000,1,5],[12751488610000000,1,0],[12751488610000000,1,1],[12751488610000000,1,2],[12751488610000000,1,3],[12751488610000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,13,[]⟩,⟨5,0,[]⟩,⟨7,4,[]⟩,⟨13,0,[]⟩,⟨15,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09978

namespace NOTTKernel.R09979
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004357487587,[],[[412719381015300000,0,1,2],[508020381204000000,0,3,4],[19815059445200000,2,1,2],[3970274368350000000,1,5],[7262479310000000,1,0],[7262479310000000,1,1],[7262479310000000,1,2],[7262479310000000,1,3],[7262479310000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,16,[15]⟩,⟨5,4,[]⟩,⟨7,4,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09979
