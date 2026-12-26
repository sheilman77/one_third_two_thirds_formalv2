module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09953
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,7,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004713527727,[],[[514353434228100000,0,1,2],[405552993492200000,0,3,4],[3614794115200000,0,5,6],[19119694541100000,2,1,2],[3830672519260000000,1,6],[6733611040000000,1,0],[6733611040000000,1,1],[6733611040000000,1,2],[6733611040000000,1,3],[6733611040000000,1,4],[6733611040000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,52,[1,22,23,40,41]⟩,⟨5,6,[]⟩,⟨7,8,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,7,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09953

namespace NOTTKernel.R09954
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,7,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002260918079,[],[[559033953466600000,0,1,2],[401587241919000000,0,3,4],[6403721598800000,0,5,6],[354137577910000000,1,5],[2949830489590000000,1,6],[3229882970000000,1,0],[3229882970000000,1,1],[3229882970000000,1,2],[3229882970000000,1,3],[3229882970000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,38,[]⟩,⟨5,6,[]⟩,⟨7,10,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,7,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09954

namespace NOTTKernel.R09955
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,7,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025567495955,[],[[106123203895650000,2,1,2],[8436062103240000,7,4,5],[21261165773350000000,1,6],[1816303883131000000000,5,5,6],[3095161750720000,28,3,5,3],[36524994220000000,1,0],[36524994220000000,1,1],[36524994220000000,1,2],[36524994220000000,1,3],[36524994220000000,1,4],[36524994220000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,1,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,7,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09955

namespace NOTTKernel.R09956
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,7,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017555012790,[],[[104205072597300000,2,1,2],[7098749816340000,7,4,5],[20866093109160000000,1,6],[1873847822081000000000,5,5,6],[3248074292393000,28,3,5,3],[25078589700000000,1,0],[25078589700000000,1,1],[25078589700000000,1,2],[25078589700000000,1,3],[25078589700000000,1,4],[25078589700000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,1,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,7,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09956

namespace NOTTKernel.R09957
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,7,55],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020435091670,[],[[105045018616800000,2,1,2],[10017965896910000,7,4,5],[21038196711460000000,1,6],[1848649441496000000000,5,5,6],[2947753224141000,28,3,5,3],[29192988100000000,1,0],[29192988100000000,1,1],[29192988100000000,1,2],[29192988100000000,1,3],[29192988100000000,1,4],[29192988100000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,1,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,7,55],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09957

namespace NOTTKernel.R09958
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,7,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016733853326,[],[[112998262550800000,2,1,2],[7728056619870000,7,4,5],[22623558014910000000,1,6],[1610052123477000000000,5,5,6],[3097211712505000,28,3,5,3],[23905504750000000,1,0],[23905504750000000,1,1],[23905504750000000,1,2],[23905504750000000,1,3],[23905504750000000,1,4],[23905504750000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,3,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,7,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09958
