module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R01006
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,5,37],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10086956757629,[],[[48941738180290000,7,4,5],[2132292862666000000000,5,5,6],[105826181971000,12,3,5],[143385356866700000000,25,6,20,157],[124223939470000000,1,0],[124223939470000000,1,1],[124223939470000000,1,2],[124223939470000000,1,3],[124223939470000000,1,4],[124223939470000000,1,5],[124223939470000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,7,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,3,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,7,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,5,37],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01006

namespace NOTTKernel.R01007
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,5,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10073725714776,[],[[41973228553530000,7,4,5],[2198205245137000000000,5,5,6],[802677144647000,12,3,5],[140089737743150000000,25,6,20,157],[105322449680000000,1,0],[105322449680000000,1,1],[105322449680000000,1,2],[105322449680000000,1,3],[105322449680000000,1,4],[105322449680000000,1,5],[105322449680000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,4,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,5,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01007

namespace NOTTKernel.R01008
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,5,45],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10087969819651,[],[[50000000000000000,7,4,5],[2146252172564000000000,5,5,6],[142687391371800000000,25,6,20,157],[125671170930000000,1,0],[125671170930000000,1,1],[125671170930000000,1,2],[125671170930000000,1,3],[125671170930000000,1,4],[125671170930000000,1,5],[125671170930000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,7,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,5,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,5,45],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01008

namespace NOTTKernel.R01009
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,5,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10071140940577,[],[[50000000000000000,7,4,5],[1279599786800000000000,5,5,6],[186020010660000000000,25,6,20,157],[101629915110000000,1,0],[101629915110000000,1,1],[101629915110000000,1,2],[101629915110000000,1,3],[101629915110000000,1,4],[101629915110000000,1,5],[101629915110000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,9,[]⟩,⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,5,[]⟩,⟨7,6,[]⟩,⟨9,2,[]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,5,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01009

namespace NOTTKernel.R01010
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,5,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040623705003,[],[[95797992238100000,4,1,2],[30535448036920000,7,4,5],[2099720024499000000000,5,5,6],[1467465235118000,12,3,5],[121064500715500000000,25,6,20,157],[58033864290000000,1,0],[58033864290000000,1,1],[58033864290000000,1,2],[58033864290000000,1,3],[58033864290000000,1,4],[58033864290000000,1,5],[58033864290000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,12,[]⟩,⟨2,8,[]⟩,⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,5,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01010
