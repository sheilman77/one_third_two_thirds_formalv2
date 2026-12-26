module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09940
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,3,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002411049369,[],[[346393097138000000,0,1,2],[250545980869300000,0,3,4],[241475083080100000,0,4,5],[142400154146700000,0,5,6],[1922012832840000000,1,6],[3444356240000000,1,0],[3444356240000000,1,1],[3444356240000000,1,2],[3444356240000000,1,3],[3444356240000000,1,4],[3444356240000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,40,[28]⟩,⟨5,19,[]⟩,⟨7,13,[]⟩,⟨13,8,[]⟩,⟨15,6,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨35,6,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,3,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09940

namespace NOTTKernel.R09941
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,3,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001444677983,[],[[343808388779200000,0,1,2],[195227926566800000,0,3,4],[277945208417400000,0,4,5],[165679421706900000,0,5,6],[1735969278660000000,1,6],[2063825690000000,1,0],[2063825690000000,1,1],[2063825690000000,1,2],[2063825690000000,1,3],[2063825690000000,1,4],[2063825690000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,45,[42]⟩,⟨5,21,[]⟩,⟨7,14,[]⟩,⟨13,9,[8]⟩,⟨15,5,[4]⟩,⟨23,2,[]⟩,⟨31,3,[]⟩,⟨35,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,3,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09941

namespace NOTTKernel.R09942
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,3,35],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10056831253255,[],[[25000000000000000,7,4,5],[25081187504650000000,1,6],[2500000000000000000000,5,5,6],[2500000000000000,28,3,5,3],[81187504650000000,1,0],[81187504650000000,1,1],[81187504650000000,1,2],[81187504650000000,1,3],[81187504650000000,1,4],[81187504650000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,3,35],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09942

namespace NOTTKernel.R09943
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,3,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053658702482,[],[[25000000000000000,7,4,5],[25076655289260000000,1,6],[2500000000000000000000,5,5,6],[2500000000000000,28,3,5,3],[76655289260000000,1,0],[76655289260000000,1,1],[76655289260000000,1,2],[76655289260000000,1,3],[76655289260000000,1,4],[76655289260000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,3,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09943

namespace NOTTKernel.R09944
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,3,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041463420831,[],[[34654360950300000,7,4,5],[27470492571780000000,1,6],[2258874088655000000000,5,5,6],[1534563904970000,28,3,5,3],[59233458330000000,1,0],[59233458330000000,1,1],[59233458330000000,1,2],[59233458330000000,1,3],[59233458330000000,1,4],[59233458330000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,3,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09944

namespace NOTTKernel.R09945
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,3,55],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040836989879,[],[[19359220587680000,7,4,5],[30699117969290000000,1,6],[1935922058768000000000,5,5,6],[3064077941232000,28,3,5,3],[58338556970000000,1,0],[58338556970000000,1,1],[58338556970000000,1,2],[58338556970000000,1,3],[58338556970000000,1,4],[58338556970000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨13,6,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,3,55],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09945
