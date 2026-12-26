module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00353
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,15,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1227999310145713196643269,[],[[6073558845850000000000000000,7,5,6],[500000000000000000,24,6,1214711769170000,8602688867880647],[18982201393875995204670000000,1,0],[18982201393875995204670000000,1,1],[18982201393875995204670000000,1,2],[18982201393875995204670000000,1,3],[18982201393875995204670000000,1,4],[18982201393875995204670000000,1,5],[18982201393875995204670000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,15,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00353

namespace NOTTKernel.R00354
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,15,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052497064109,[],[[31549732670710000,7,4,5],[35758383037910000,7,5,6],[326918842913800000,6,6],[74995805870000000,1,0],[74995805870000000,1,1],[74995805870000000,1,2],[74995805870000000,1,3],[74995805870000000,1,4],[74995805870000000,1,5],[74995805870000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,15,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00354

namespace NOTTKernel.R00355
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,15,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1223150998874842814415028,[],[[2684743107146680411455550000,7,4,5],[4731187292276052438387640000,7,5,6],[389490528729200000,24,6,1214711769170000,8602688867880647],[12056042435663265131350000000,1,0],[12056042435663265131350000000,1,1],[12056042435663265131350000000,1,2],[12056042435663265131350000000,1,3],[12056042435663265131350000000,1,4],[12056042435663265131350000000,1,5],[12056042435663265131350000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,15,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00355

namespace NOTTKernel.R00356
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,15,2],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1220571440749061756333254,[],[[3282448753229240243266310000,7,4,5],[4432334469235987234251430000,7,5,6],[364887752117900000,24,6,1214711769170000,8602688867880647],[8370959398486121651910000000,1,0],[8370959398486121651910000000,1,1],[8370959398486121651910000000,1,2],[8370959398486121651910000000,1,3],[8370959398486121651910000000,1,4],[8370959398486121651910000000,1,5],[8370959398486121651910000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,15,2],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00356

namespace NOTTKernel.R00357
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,15,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219653826293571599300786,[],[[3718359705177180061880430000,7,4,5],[4214378993262017324944370000,7,5,6],[346944773256100000,24,6,1214711769170000,8602688867880647],[7060081604928754462670000000,1,0],[7060081604928754462670000000,1,1],[7060081604928754462670000000,1,2],[7060081604928754462670000000,1,3],[7060081604928754462670000000,1,4],[7060081604928754462670000000,1,5],[7060081604928754462670000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,15,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00357

namespace NOTTKernel.R00358
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,15,5],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219116318530455098837142,[],[[3718359705177180061880430000,7,4,5],[4214378993262017324944370000,7,5,6],[346944773256100000,24,6,1214711769170000,8602688867880647],[6292213371905182371750000000,1,0],[6292213371905182371750000000,1,1],[6292213371905182371750000000,1,2],[6292213371905182371750000000,1,3],[6292213371905182371750000000,1,4],[6292213371905182371750000000,1,5],[6292213371905182371750000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,15,5],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00358
