module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R11050
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1224787557415130902262355,[],[[6073558845850000000000000000,8,3,4],[500000000000000000,24,4,1214711769170000,6827272709332647],[20151576490261804524710000000,1,0],[20151576490261804524710000000,1,1],[20151576490261804524710000000,1,2],[20151576490261804524710000000,1,3],[20151576490261804524710000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11050

namespace NOTTKernel.R11051
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015462565425,[],[[49967152347850000,8,3,4],[500328476521500000,6,4],[30925130850000000,1,0],[30925130850000000,1,1],[30925130850000000,1,2],[30925130850000000,1,3],[30925130850000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,3,[1,2]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11051

namespace NOTTKernel.R11052
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219830417845713984916965,[],[[6073558845850000000000000000,8,3,4],[500000000000000000,24,4,1214711769170000,6827272709332647],[10237297351427969833930000000,1,0],[10237297351427969833930000000,1,1],[10237297351427969833930000000,1,2],[10237297351427969833930000000,1,3],[10237297351427969833930000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11052

namespace NOTTKernel.R11053
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨5101789430514000000000,51034566951652047342344304,[1,1,1,1,1,1,2,3],[[71520412577324335966338060000,8,3,4],[1277150224594713014439571500000000,10,0],[6672897196261800000,24,4,1214711769170000,6827272709332647],[33345293013891105827580000000,1,0],[33345293013891105827580000000,1,1],[33345293013891105827580000000,1,2],[33345293013891105827580000000,1,3],[33345293013891105827580000000,1,4],[1,33,0,1,1277150224594713014439571500000000],[1,34,0,1,34483056064057251389868430500000000],[1,33,1,1,1277150224594713014439571500000000],[1,34,1,0,1277150224594713014439571500000000],[1,33,3,1,1277150224594713014439571500000000],[1,34,3,0,1277150224594713014439571500000000],[1,33,7,1,1277150224594713014439571500000000],[1,34,7,0,1277150224594713014439571500000000],[1,33,15,1,1277150224594713014439571500000000],[1,34,15,0,1277150224594713014439571500000000],[1,33,19,1,1277150224594713014439571500000000],[1,34,19,0,1277150224594713014439571500000000],[1,33,23,1,2554300449189426028879143000000000],[1,34,23,0,1277150224594713014439571500000000],[1,33,31,1,3831450673784139043318714500000000],[1,34,31,0,1277150224594713014439571500000000]]⟩
def row : Evidence := ⟨key, packet, [⟨0,13,[10,11,12]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,2,[1]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11053

namespace NOTTKernel.R11054
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,7,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1223647478308886565192973,[],[[3718359705177180061880430000,7,3,4],[4214378993262017324944370000,7,4,5],[346944773256100000,24,5,1214711769170000,7714446721778647],[14892848564608490026760000000,1,0],[14892848564608490026760000000,1,1],[14892848564608490026760000000,1,2],[14892848564608490026760000000,1,3],[14892848564608490026760000000,1,4],[14892848564608490026760000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨32,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,7,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11054

namespace NOTTKernel.R11055
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,7,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023631786492,[],[[33491744116140000,7,3,4],[33730896010440000,7,4,5],[327773598734200000,6,5],[39386310820000000,1,0],[39386310820000000,1,1],[39386310820000000,1,2],[39386310820000000,1,3],[39386310820000000,1,4],[39386310820000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,3,[2]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨32,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,7,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11055
