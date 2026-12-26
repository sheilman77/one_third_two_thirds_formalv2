module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R11071
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,15,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1229895666284382057646166,[],[[6034784013622208540892700000,8,4,5],[503192101469000000,24,5,1214711769170000,7714446721778647],[25306495190636762743610000000,1,0],[25306495190636762743610000000,1,1],[25306495190636762743610000000,1,2],[25306495190636762743610000000,1,3],[25306495190636762743610000000,1,4],[25306495190636762743610000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨32,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,15,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11071

namespace NOTTKernel.R11072
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,15,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10070202176608,[],[[52239946508740000,8,4,5],[477600534912600000,6,5],[117003627680000000,1,0],[117003627680000000,1,1],[117003627680000000,1,2],[117003627680000000,1,3],[117003627680000000,1,4],[117003627680000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨32,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,15,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11072

namespace NOTTKernel.R11073
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,15,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1225962594028833639665114,[],[[6073558845850000000000000000,8,4,5],[500000000000000000,24,5,1214711769170000,7714446721778647],[18751374764722732775190000000,1,0],[18751374764722732775190000000,1,1],[18751374764722732775190000000,1,2],[18751374764722732775190000000,1,3],[18751374764722732775190000000,1,4],[18751374764722732775190000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,15,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11073

namespace NOTTKernel.R11074
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,15,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1221625096905016848897542,[],[[6073558845850000000000000000,8,4,5],[500000000000000000,24,5,1214711769170000,7714446721778647],[11522212891694748162570000000,1,0],[11522212891694748162570000000,1,1],[11522212891694748162570000000,1,2],[11522212891694748162570000000,1,3],[11522212891694748162570000000,1,4],[11522212891694748162570000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,15,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11074

namespace NOTTKernel.R11075
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,15,7],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216941970268762006670356,[],[[5948330828409981656459150000,8,4,5],[510309278350500000,24,5,1214711769170000,7714446721778647],[3717001831270011117260000000,1,0],[3717001831270011117260000000,1,1],[3717001831270011117260000000,1,2],[3717001831270011117260000000,1,3],[3717001831270011117260000000,1,4],[3717001831270011117260000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,4,[1,2,3]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,15,7],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11075

namespace NOTTKernel.R11076
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,15,15,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1226329532325363857110746,[],[[1412434521583153650537150000,7,4,5],[5367341585057815818846840000,7,5,6],[441861330505200000,24,6,1214711769170000,8602688867880647],[16596804507836183268090000000,1,0],[16596804507836183268090000000,1,1],[16596804507836183268090000000,1,2],[16596804507836183268090000000,1,3],[16596804507836183268090000000,1,4],[16596804507836183268090000000,1,5],[16596804507836183268090000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,15,15,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11076
