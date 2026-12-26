module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10144
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,5,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002229883146,[],[[531236379485700000,0,1,2],[322824349847500000,0,3,4],[71872729914300000,0,5,6],[18516635188150000,2,1,2],[3706512584980000000,1,6],[3185547350000000,1,0],[3185547350000000,1,1],[3185547350000000,1,2],[3185547350000000,1,3],[3185547350000000,1,4],[3185547350000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,39,[29]⟩,⟨5,6,[]⟩,⟨7,8,[]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,3,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,5,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10144

namespace NOTTKernel.R10145
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,5,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000956407290,[],[[388472454353100000,0,1,2],[195710105025900000,0,3,4],[232170454949400000,0,4,5],[162448075649700000,0,5,6],[2121257298310000000,1,6],[1366296130000000,1,0],[1366296130000000,1,1],[1366296130000000,1,2],[1366296130000000,1,3],[1366296130000000,1,4],[1366296130000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,38,[29,37]⟩,⟨5,16,[]⟩,⟨7,10,[]⟩,⟨15,6,[4]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,5,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10145

namespace NOTTKernel.R10146
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,5,37],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057437936339,[],[[10526980651410000,7,4,5],[25082054194770000000,1,6],[2500000000000000000000,5,5,6],[3947301934859000,28,3,5,3],[82054194770000000,1,0],[82054194770000000,1,1],[82054194770000000,1,2],[82054194770000000,1,3],[82054194770000000,1,4],[82054194770000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,5,37],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10146

namespace NOTTKernel.R10147
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,5,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055551722037,[],[[10526980651410000,7,4,5],[25079359602910000000,1,6],[2500000000000000000000,5,5,6],[3947301934859000,28,3,5,3],[79359602910000000,1,0],[79359602910000000,1,1],[79359602910000000,1,2],[79359602910000000,1,3],[79359602910000000,1,4],[79359602910000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,5,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10147

namespace NOTTKernel.R10148
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,5,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042578106929,[],[[32005486935930000,7,3,4],[33997256532040000,7,4,5],[17059454133060000000,1,6],[1699862826602000000000,5,5,6],[60825867040000000,1,0],[60825867040000000,1,1],[60825867040000000,1,2],[60825867040000000,1,3],[60825867040000000,1,4],[60825867040000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,5,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10148

namespace NOTTKernel.R10149
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,7,5,55],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10045677995294,[],[[28440743043730000,7,3,4],[35779628478140000,7,4,5],[17955068518060000000,1,6],[1788981423907000000000,5,5,6],[65254278990000000,1,0],[65254278990000000,1,1],[65254278990000000,1,2],[65254278990000000,1,3],[65254278990000000,1,4],[65254278990000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,7,5,55],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10149
