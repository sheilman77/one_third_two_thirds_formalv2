module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00346
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1229895666284382057646166,[],[[2288548251306612448685750000,7,4,5],[3785010594543387551314250000,8,4,5],[500000000000000000,24,5,1214711769170000,7714446721778647],[25306495190636762743610000000,1,0],[25306495190636762743610000000,1,1],[25306495190636762743610000000,1,2],[25306495190636762743610000000,1,3],[25306495190636762743610000000,1,4],[25306495190636762743610000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨32,0,[]⟩,⟨33,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00346

namespace NOTTKernel.R00347
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10070202176608,[],[[52239946508740000,8,4,5],[477600534912600000,6,5],[117003627680000000,1,0],[117003627680000000,1,1],[117003627680000000,1,2],[117003627680000000,1,3],[117003627680000000,1,4],[117003627680000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨32,0,[]⟩,⟨33,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00347

namespace NOTTKernel.R00348
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1223110120002327018106208,[],[[6073558845850000000000000000,7,4,5],[500000000000000000,24,5,1214711769170000,7714446721778647],[13997251387211696843680000000,1,0],[13997251387211696843680000000,1,1],[13997251387211696843680000000,1,2],[13997251387211696843680000000,1,3],[13997251387211696843680000000,1,4],[13997251387211696843680000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00348

namespace NOTTKernel.R00349
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,2],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219937001836479300342430,[],[[6073558845850000000000000000,7,4,5],[500000000000000000,24,5,1214711769170000,7714446721778647],[8708721110798833904050000000,1,0],[8708721110798833904050000000,1,1],[8708721110798833904050000000,1,2],[8708721110798833904050000000,1,3],[8708721110798833904050000000,1,4],[8708721110798833904050000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,52,(steps [(2,51,0,2251799813685247)])⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,2],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00349

namespace NOTTKernel.R00350
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218726328583815733827832,[],[[5999894918599458990845340000,7,4,5],[506064313289800000,24,5,1214711769170000,7714446721778647],[6690932356359556379720000000,1,0],[6690932356359556379720000000,1,1],[6690932356359556379720000000,1,2],[6690932356359556379720000000,1,3],[6690932356359556379720000000,1,4],[6690932356359556379720000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,6,[1,2,3,4,5]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00350

namespace NOTTKernel.R00351
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,5],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217668727770432015067204,[],[[5903760967119096247379400000,7,4,5],[513978450118000000,24,5,1214711769170000,7714446721778647],[4928264334053358445340000000,1,0],[4928264334053358445340000000,1,1],[4928264334053358445340000000,1,2],[4928264334053358445340000000,1,3],[4928264334053358445340000000,1,4],[4928264334053358445340000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,4,[1,2,3]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,5],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00351

namespace NOTTKernel.R00352
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,7],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216941970268762006670356,[],[[5948330828409981656459150000,8,4,5],[510309278350500000,24,5,1214711769170000,7714446721778647],[3717001831270011117260000000,1,0],[3717001831270011117260000000,1,1],[3717001831270011117260000000,1,2],[3717001831270011117260000000,1,3],[3717001831270011117260000000,1,4],[3717001831270011117260000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,4,[1,2,3]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,7],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00352
