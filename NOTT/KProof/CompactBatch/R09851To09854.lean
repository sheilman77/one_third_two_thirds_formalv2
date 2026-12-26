module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09851
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,13,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003030039908,[],[[510974708320300000,0,1,2],[463939729228800000,0,3,4],[206123893350000000,1,5],[2311089608620000000,1,6],[4328628440000000,1,0],[4328628440000000,1,1],[4328628440000000,1,2],[4328628440000000,1,3],[4328628440000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,47,[1,25,41]⟩,⟨5,6,[]⟩,⟨7,9,[]⟩,⟨13,2,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,13,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09851

namespace NOTTKernel.R09852
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,13,45],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003156389523,[],[[269076136241400000,0,1,2],[423870552950900000,0,3,4],[289329865319500000,0,4,5],[1776853676710000000,1,6],[4509127890000000,1,0],[4509127890000000,1,1],[4509127890000000,1,2],[4509127890000000,1,3],[4509127890000000,1,4],[4509127890000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,24,[17]⟩,⟨5,22,[]⟩,⟨7,10,[]⟩,⟨13,8,[]⟩,⟨15,6,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,13,45],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09852

namespace NOTTKernel.R09853
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,13,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002960453546,[],[[285354212921200000,0,1,2],[420434339544500000,0,3,4],[275851905813900000,0,4,5],[1840183391400000000,1,6],[4229219350000000,1,0],[4229219350000000,1,1],[4229219350000000,1,2],[4229219350000000,1,3],[4229219350000000,1,4],[4229219350000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,24,[]⟩,⟨5,17,[]⟩,⟨7,10,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,13,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09853

namespace NOTTKernel.R09854
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,3,13,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002285599442,[],[[504984423676000000,0,1,2],[466043613707200000,0,3,4],[2900461403740000000,1,6],[3265142060000000,1,0],[3265142060000000,1,1],[3265142060000000,1,2],[3265142060000000,1,3],[3265142060000000,1,4],[3265142060000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,28,[]⟩,⟨5,4,[]⟩,⟨7,8,[]⟩,⟨13,2,[]⟩,⟨15,2,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,3,13,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09854
