module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10949
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,15,15,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1227999310145713196643269,[],[[6073558845850000000000000000,7,5,6],[500000000000000000,24,6,1214711769170000,8602688867880647],[18982201393875995204670000000,1,0],[18982201393875995204670000000,1,1],[18982201393875995204670000000,1,2],[18982201393875995204670000000,1,3],[18982201393875995204670000000,1,4],[18982201393875995204670000000,1,5],[18982201393875995204670000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,15,15,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10949

namespace NOTTKernel.R10950
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,15,15,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052497064109,[],[[31549732670710000,7,4,5],[35758383037910000,7,5,6],[326918842913800000,6,6],[74995805870000000,1,0],[74995805870000000,1,1],[74995805870000000,1,2],[74995805870000000,1,3],[74995805870000000,1,4],[74995805870000000,1,5],[74995805870000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,15,15,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10950

namespace NOTTKernel.R10951
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,15,15,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1224719496553750412159649,[],[[2719400047080468040456290000,7,4,5],[4713858822309158623887270000,7,5,6],[388063978793100000,24,6,1214711769170000,8602688867880647],[14296753405531261909380000000,1,0],[14296753405531261909380000000,1,1],[14296753405531261909380000000,1,2],[14296753405531261909380000000,1,3],[14296753405531261909380000000,1,4],[14296753405531261909380000000,1,5],[14296753405531261909380000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,15,15,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10951

namespace NOTTKernel.R10952
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,15,15,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219939558578331129419142,[],[[3289749047056492640849630000,7,4,5],[4428684322322361035459770000,7,5,6],[364587257218100000,24,6,1214711769170000,8602688867880647],[7468270583156654631750000000,1,0],[7468270583156654631750000000,1,1],[7468270583156654631750000000,1,2],[7468270583156654631750000000,1,3],[7468270583156654631750000000,1,4],[7468270583156654631750000000,1,5],[7468270583156654631750000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,15,15,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10952

namespace NOTTKernel.R10953
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,15,15,5],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217421106536479679394641,[],[[3320829199084650792076580000,7,1,2],[2580606619450379093744060000,7,4,5],[2924852674080319322102780000,7,5,6],[273384129747400000,24,6,1214711769170000,8602688867880647],[3870481952113827706630000000,1,0],[3870481952113827706630000000,1,1],[3870481952113827706630000000,1,2],[3870481952113827706630000000,1,3],[3870481952113827706630000000,1,4],[3870481952113827706630000000,1,5],[3870481952113827706630000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,13,[]⟩,⟨1,8,[]⟩,⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,15,15,5],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10953

namespace NOTTKernel.R10954
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,15,15,7],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216788135151683371925245,[],[[3610683172722248704912480000,7,4,5],[4092338697962856161164080000,7,5,6],[365855994303300000,24,6,1214711769170000,8602688867880647],[2966237116517001069040000000,1,0],[2966237116517001069040000000,1,1],[2966237116517001069040000000,1,2],[2966237116517001069040000000,1,3],[2966237116517001069040000000,1,4],[2966237116517001069040000000,1,5],[2966237116517001069040000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,15,15,7],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10954
