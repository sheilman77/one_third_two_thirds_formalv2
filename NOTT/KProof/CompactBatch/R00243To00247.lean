module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00243
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,7,39],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1222982466407982492752152,[],[[5376381038967066315797240000,7,4,5],[201002867032314704837996000000000,5,5,6],[69717780688293368420276000,12,3,5],[334526286701200000,24,6,1214711769170000,8602688867880647],[11815281768546418217360000000,1,0],[11815281768546418217360000000,1,1],[11815281768546418217360000000,1,2],[11815281768546418217360000000,1,3],[11815281768546418217360000000,1,4],[11815281768546418217360000000,1,5],[11815281768546418217360000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,7,39],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00243

namespace NOTTKernel.R00244
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,7,47],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1223517419796113046366829,[],[[6073558845850000000000000000,7,4,5],[162465040976124218242676000000000,5,5,6],[366252188297200000,24,6,1214711769170000,8602688867880647],[12579500894447209095470000000,1,0],[12579500894447209095470000000,1,1],[12579500894447209095470000000,1,2],[12579500894447209095470000000,1,3],[12579500894447209095470000000,1,4],[12579500894447209095470000000,1,5],[12579500894447209095470000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,9,[]⟩,⟨1,7,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,7,47],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00244

namespace NOTTKernel.R00245
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,7,55],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219497762039489972381955,[],[[4052779467522079499230360000,7,4,5],[275872511872148991173827000000000,5,5,6],[202077937832792050076964000,12,3,5],[272890558176900000,24,6,1214711769170000,8602688867880647],[6837132670699960545650000000,1,0],[6837132670699960545650000000,1,1],[6837132670699960545650000000,1,2],[6837132670699960545650000000,1,3],[6837132670699960545650000000,1,4],[6837132670699960545650000000,1,5],[6837132670699960545650000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,8,[]⟩,⟨1,6,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,3,[]⟩,⟨11,1,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,7,55],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00245

namespace NOTTKernel.R00246
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,7,63],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219799518914755116496204,[],[[6073558845850000000000000000,7,4,5],[218740526699385302497479000000000,5,5,6],[319923925781300000,24,6,1214711769170000,8602688867880647],[7268213921078737851720000000,1,0],[7268213921078737851720000000,1,1],[7268213921078737851720000000,1,2],[7268213921078737851720000000,1,3],[7268213921078737851720000000,1,4],[7268213921078737851720000000,1,5],[7268213921078737851720000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,9,[]⟩,⟨1,7,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,7,63],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00246

namespace NOTTKernel.R00247
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,7,9],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215998604150916546472678,[],[[12612729948577387347845700000,4,1,2],[5442922348420523276723130000,7,2,3],[163972288237470669850703000000000,5,3,5],[313094806733100000,24,5,1214711769170000,7714446721778647],[2144724968194244121130000000,1,0],[2144724968194244121130000000,1,1],[2144724968194244121130000000,1,2],[2144724968194244121130000000,1,3],[2144724968194244121130000000,1,4],[2144724968194244121130000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,24,[]⟩,⟨1,15,[]⟩,⟨2,13,[]⟩,⟨3,8,[]⟩,⟨5,19,[10]⟩,⟨7,9,[1]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,7,9],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00247
