module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R03617
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,29,21],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014702875131,[],[[500000000000000000,4,1,2],[38069672166540000000,1,5],[8297336048120000000,1,6],[1235595661750000,14],[243940433825000000,21],[21004107330000000,1,0],[21004107330000000,1,1],[21004107330000000,1,2],[21004107330000000,1,3],[21004107330000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,56,[1,29,30,32,43,54,55]⟩,⟨3,15,[14]⟩,⟨5,0,[]⟩,⟨7,3,[]⟩,⟨9,4,[]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨125,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,29,21],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03617

namespace NOTTKernel.R03618
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,29,23],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006738354119,[],[[619255024011400000,0,1,2],[94497957591800000,4,1,2],[55613573235100000,4,3,4],[2047074892330000000,1,5],[87467514217900000,4,5,6],[1227914442222000000,27,7958],[9626220170000000,1,0],[9626220170000000,1,1],[9626220170000000,1,2],[9626220170000000,1,3],[9626220170000000,1,4],[9626220170000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨2,38,[]⟩,⟨3,12,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨9,19,[]⟩,⟨11,5,[]⟩,⟨13,4,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨61,1,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,29,23],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03618

namespace NOTTKernel.R03619
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,29,29],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007918617055,[],[[484498052624900000,4,1,2],[43031725486830000000,1,5],[8541093870830000000,1,6],[11312310080000000,1,0],[11312310080000000,1,1],[11312310080000000,1,2],[11312310080000000,1,3],[11312310080000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨2,40,[1,23,38,39]⟩,⟨3,12,[11]⟩,⟨5,0,[]⟩,⟨7,3,[]⟩,⟨9,4,[]⟩,⟨11,4,[]⟩,⟨13,0,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨125,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,29,29],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03619

namespace NOTTKernel.R03620
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,29,31],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005675564496,[],[[828609376046600000,0,1,2],[728445491610000000,1,5],[71539858266600000,4,5,6],[926473902635000000,27,7958],[8107949280000000,1,0],[8107949280000000,1,1],[8107949280000000,1,2],[8107949280000000,1,3],[8107949280000000,1,4],[8107949280000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨2,18,[]⟩,⟨3,10,[]⟩,⟨5,7,[]⟩,⟨7,2,[]⟩,⟨9,10,[]⟩,⟨11,2,[]⟩,⟨13,4,[]⟩,⟨15,0,[]⟩,⟨21,3,[]⟩,⟨23,0,[]⟩,⟨29,2,[]⟩,⟨31,0,[]⟩,⟨61,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,29,31],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03620

namespace NOTTKernel.R03621
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,29,61],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006419053143,[],[[4430285230700000,0,1,2],[497784857384600000,4,1,2],[49787655814380000000,1,6],[9170075920000000,1,0],[9170075920000000,1,1],[9170075920000000,1,2],[9170075920000000,1,3],[9170075920000000,1,4],[9170075920000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨2,26,[]⟩,⟨3,10,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨9,4,[]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨125,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,29,61],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03621

namespace NOTTKernel.R03622
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,5,29,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020368830454,[],[[500000000000000000,4,1,2],[4682096774194000000,27,7958],[317903225806000000,21],[29098329220000000,1,0],[29098329220000000,1,1],[29098329220000000,1,2],[29098329220000000,1,3],[29098329220000000,1,4],[29098329220000000,1,5],[29098329220000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨2,23,[]⟩,⟨3,10,[]⟩,⟨5,8,[]⟩,⟨7,1,[]⟩,⟨9,10,[]⟩,⟨11,2,[]⟩,⟨13,3,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,0,[]⟩,⟨29,1,[]⟩,⟨31,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,5,29,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03622
