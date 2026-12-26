module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06705
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,5,23],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025804305583,[],[[184560197409700000,4,2,3],[40771990129510000,7,3,4],[24390872163940000000,1,6],[1641798125927000000000,5,4,6],[36863293690000000,1,0],[36863293690000000,1,1],[36863293690000000,1,2],[36863293690000000,1,3],[36863293690000000,1,4],[36863293690000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,5,[]⟩,⟨7,6,[]⟩,⟨11,8,[]⟩,⟨15,4,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,1,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,5,23],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06705

namespace NOTTKernel.R06706
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,5,27],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022656691064,[],[[149762958309800000,4,2,3],[42208933624040000,7,3,4],[638203622460000000,1,5],[21640842939950000000,1,6],[2060045738561000000000,5,4,6],[32366701520000000,1,0],[32366701520000000,1,1],[32366701520000000,1,2],[32366701520000000,1,3],[32366701520000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,3,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,29,[1,13,14,21,25]⟩,⟨15,14,[1,2,9]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,5,27],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06706

namespace NOTTKernel.R06707
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,1,5,31],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020905615493,[],[[168454876960100000,4,2,3],[41245308285900000,7,3,4],[693760897180000000,1,5],[21181181444420000000,1,6],[2009399200647000000000,5,4,6],[29865164990000000,1,0],[29865164990000000,1,1],[29865164990000000,1,2],[29865164990000000,1,3],[29865164990000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨11,15,[5]⟩,⟨15,13,[1,2]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,1,5,31],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06707
