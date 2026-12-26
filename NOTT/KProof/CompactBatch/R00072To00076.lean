module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00072
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,3,15],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009008142799,[],[[48647994450170000,7,0,1],[2567600277491000000000,5,1,3],[22990007960860000000,1,4],[270401109965000000000,5,3,4],[18016285600000000,1,0],[18016285600000000,1,1],[18016285600000000,1,2],[18016285600000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,20,[]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩,⟨4,0,[]⟩,⟨5,3,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,3,15],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00072

namespace NOTTKernel.R00073
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,4],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10060642587852,[],[[30611045348790000,7,0,1],[34694477325610000,7,1,2],[17498845132430000000,1,3],[1734723866280000000000,5,2,3],[151606469630000000,1,0],[151606469630000000,1,1],[151606469630000000,1,2]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨12,0,[]⟩,⟨13,0,[]⟩,⟨14,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,4],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00073

namespace NOTTKernel.R00074
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,5],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10044227794128,[],[[31920682609810000,7,0,1],[34039658695090000,7,1,2],[17130398832870000000,1,3],[1701982934755000000000,5,2,3],[110569485320000000,1,0],[110569485320000000,1,1],[110569485320000000,1,2]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨13,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,5],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00074

namespace NOTTKernel.R00075
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,6],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047954687129,[],[[32197044504170000,7,0,1],[33901477747920000,7,1,2],[17070625591780000000,1,3],[1695073887396000000000,5,2,3],[119886717820000000,1,0],[119886717820000000,1,1],[119886717820000000,1,2]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨14,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,6],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00075

namespace NOTTKernel.R00076
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,0,7],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040754979627,[],[[30040763687060000,7,0,1],[34979618156470000,7,1,2],[17591696527300000000,1,3],[1748980907823000000000,5,2,3],[101887449070000000,1,0],[101887449070000000,1,1],[101887449070000000,1,2]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,0,7],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00076
