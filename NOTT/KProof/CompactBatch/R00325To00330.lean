module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00325
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1223647478308886565192973,[],[[3718359705177180061880430000,7,3,4],[4214378993262017324944370000,7,4,5],[346944773256100000,24,5,1214711769170000,7714446721778647],[14892848564608490026760000000,1,0],[14892848564608490026760000000,1,1],[14892848564608490026760000000,1,2],[14892848564608490026760000000,1,3],[14892848564608490026760000000,1,4],[14892848564608490026760000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨32,0,[]⟩,⟨33,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00325

namespace NOTTKernel.R00326
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023631786492,[],[[33491744116140000,7,3,4],[33730896010440000,7,4,5],[327773598734200000,6,5],[39386310820000000,1,0],[39386310820000000,1,1],[39386310820000000,1,2],[39386310820000000,1,3],[39386310820000000,1,4],[39386310820000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,3,[2]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨32,0,[]⟩,⟨33,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00326

namespace NOTTKernel.R00327
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219208852383838526466297,[],[[3718359705177180061880430000,7,3,4],[4214378993262017324944370000,7,4,5],[346944773256100000,24,5,1214711769170000,7714446721778647],[7495138689528425482300000000,1,0],[7495138689528425482300000000,1,1],[7495138689528425482300000000,1,2],[7495138689528425482300000000,1,3],[7495138689528425482300000000,1,4],[7495138689528425482300000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00327

namespace NOTTKernel.R00328
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,2],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217134906127191787133938,[],[[3230449822170214014812980000,7,0,1],[2665334743260301486178380000,7,3,4],[3020883304099270484195660000,7,4,5],[265943732839400000,24,5,1214711769170000,7714446721778647],[4038561595319645223230000000,1,0],[4038561595319645223230000000,1,1],[4038561595319645223230000000,1,2],[4038561595319645223230000000,1,3],[4038561595319645223230000000,1,4],[4038561595319645223230000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,8,[]⟩,⟨1,7,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,3,[]⟩,⟨7,0,[]⟩,⟨15,5,[2,3,4]⟩,⟨23,0,[]⟩,⟨31,4,[1,2,3]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,2],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00328

namespace NOTTKernel.R00329
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215789703782475553399822,[],[[3563273601340794698754290000,7,3,4],[4038604815942662707924900000,7,4,5],[374182533649300000,24,5,1214711769170000,7714446721778647],[1796557687459255666370000000,1,0],[1796557687459255666370000000,1,1],[1796557687459255666370000000,1,2],[1796557687459255666370000000,1,3],[1796557687459255666370000000,1,4],[1796557687459255666370000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,4,[2,3]⟩,⟨23,0,[]⟩,⟨31,3,[1,2]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00329

namespace NOTTKernel.R00330
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,5],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215731902098649949154103,[],[[16806188288232537194652100000,2,1,2],[2542724826093097955344500000,7,3,4],[2881917550315101878563830000,7,4,5],[276710717962600000,24,5,1214711769170000,7714446721778647],[1700221547547463295310000000,1,0],[1700221547547463295310000000,1,1],[1700221547547463295310000000,1,2],[1700221547547463295310000000,1,3],[1700221547547463295310000000,1,4],[1700221547547463295310000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,12,[]⟩,⟨1,2,[]⟩,⟨2,8,[]⟩,⟨3,3,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,4,[2,3]⟩,⟨23,0,[]⟩,⟨31,3,[1,2]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,5],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00330
