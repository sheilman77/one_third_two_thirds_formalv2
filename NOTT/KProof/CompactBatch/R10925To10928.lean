module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10925
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,7,11,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1224793120582580612434522,[],[[26645951550988189151468000000,4,4,5],[4741261268300590542426600000,7,5,6],[390319859298000000,24,6,1214711769170000,8602688867880647],[14401930589400874906460000000,1,0],[14401930589400874906460000000,1,1],[14401930589400874906460000000,1,2],[14401930589400874906460000000,1,3],[14401930589400874906460000000,1,4],[14401930589400874906460000000,1,5],[14401930589400874906460000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,7,11,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10925

namespace NOTTKernel.R10926
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,7,11,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022164154642,[],[[103092649590750000,2,4,5],[40062063091750000,7,5,6],[393194069901000000,6,6],[31663078060000000,1,0],[31663078060000000,1,1],[31663078060000000,1,2],[31663078060000000,1,3],[31663078060000000,1,4],[31663078060000000,1,5],[31663078060000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,4,[3]⟩,⟨47,2,[]⟩,⟨63,3,[1,2]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,7,11,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10926

namespace NOTTKernel.R10927
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,7,11,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1222255163739176047313375,[],[[20552549870192756473546000000,4,4,5],[5045931352340362176322700000,7,5,6],[415401536431000000,24,6,1214711769170000,8602688867880647],[10776277955965781876250000000,1,0],[10776277955965781876250000000,1,1],[10776277955965781876250000000,1,2],[10776277955965781876250000000,1,3],[10776277955965781876250000000,1,4],[10776277955965781876250000000,1,5],[10776277955965781876250000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,7,11,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10927

namespace NOTTKernel.R10928
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,7,11,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217909179552744570933989,[],[[34117088759002507340274200000,4,4,5],[4142185910286297425455270000,7,5,6],[378132740794400000,24,6,1214711769170000,8602688867880647],[4567729118032999652960000000,1,0],[4567729118032999652960000000,1,1],[4567729118032999652960000000,1,2],[4567729118032999652960000000,1,3],[4567729118032999652960000000,1,4],[4567729118032999652960000000,1,5],[4567729118032999652960000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,7,11,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10928
