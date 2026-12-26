module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10517
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,5,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000676923631,[],[[423392040478700000,0,1,2],[308086017320200000,0,4,5],[245908339009400000,0,5,6],[2262327352920000000,1,6],[967033760000000,1,0],[967033760000000,1,1],[967033760000000,1,2],[967033760000000,1,3],[967033760000000,1,4],[967033760000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,78,[1,2,29,47,48,51,64,65,72,73]⟩,⟨5,14,[13]⟩,⟨7,15,[13,14]⟩,⟨15,6,[4,5]⟩,⟨31,6,[1,2]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,5,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10517

namespace NOTTKernel.R10518
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,5,37],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10099253626339,[],[[50000000000000000,7,4,5],[25141790894770000000,1,6],[2500000000000000000000,5,5,6],[141790894770000000,1,0],[141790894770000000,1,1],[141790894770000000,1,2],[141790894770000000,1,3],[141790894770000000,1,4],[141790894770000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,5,37],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10518

namespace NOTTKernel.R10519
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,5,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10097211332225,[],[[50000000000000000,7,4,5],[25138873331750000000,1,6],[2500000000000000000000,5,5,6],[138873331750000000,1,0],[138873331750000000,1,1],[138873331750000000,1,2],[138873331750000000,1,3],[138873331750000000,1,4],[138873331750000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,5,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10519

namespace NOTTKernel.R10520
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,5,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10089965554441,[],[[50000000000000000,7,4,5],[25128522220630000000,1,6],[2500000000000000000000,5,5,6],[128522220630000000,1,0],[128522220630000000,1,1],[128522220630000000,1,2],[128522220630000000,1,3],[128522220630000000,1,4],[128522220630000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,5,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10520

namespace NOTTKernel.R10521
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,5,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10074243118544,[],[[50000000000000000,7,4,5],[25106061597920000000,1,6],[2500000000000000000000,5,5,6],[106061597920000000,1,0],[106061597920000000,1,1],[106061597920000000,1,2],[106061597920000000,1,3],[106061597920000000,1,4],[106061597920000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,5,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10521
