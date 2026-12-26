module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R08036
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,3,11],7)
def packet : Insertion.Rows.Replay.Packet := ⟨11340000000000,113417001500987520,[1,1,1,2,1,3,2,5,2,5,4,14,2,7,6,27],[[1539999999999972000000,0,4,5],[3012121212121098000000,15],[76391972198652600000000,1,5],[28335834979200000000,1,0],[28335834979200000000,1,1],[28335834979200000000,1,2],[28335834979200000000,1,3],[28335834979200000000,1,4],[1,33,5,0,90363636363632940000000000],[1,34,5,1,90363636363632940000000000],[1,33,7,0,90363636363632940000000000],[1,34,7,1,30121212121210980000000000],[1,33,15,0,90363636363632940000000000],[1,34,15,1,18072727272726588000000000],[1,33,23,0,90363636363632940000000000],[1,34,23,1,18072727272726588000000000],[1,33,31,0,180727272727265880000000000],[1,34,31,1,12909090909090420000000000],[1,33,47,0,90363636363632940000000000],[1,34,47,1,12909090909090420000000000],[1,33,63,0,271090909090898820000000000],[1,34,63,1,10040404040403660000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,14,[1]⟩,⟨7,3,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,3,11],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08036

namespace NOTTKernel.R08037
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,3,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨23940000000000,239417977796697420,[1,1,1,2,1,3,2,5,2,5,4,14,5,19],[[3207277251841068000000,0,4,5],[6404467734927528000000,15],[151961917332330000000000,1,5],[29962994455800000000,1,0],[29962994455800000000,1,1],[29962994455800000000,1,2],[29962994455800000000,1,3],[29962994455800000000,1,4],[1,33,5,0,192134032047825840000000000],[1,34,5,1,192134032047825840000000000],[1,33,7,0,192134032047825840000000000],[1,34,7,1,64044677349275280000000000],[1,33,15,0,192134032047825840000000000],[1,34,15,1,38426806409565168000000000],[1,33,23,0,192134032047825840000000000],[1,34,23,1,38426806409565168000000000],[1,33,31,0,384268064095651680000000000],[1,34,31,1,27447718863975120000000000],[1,33,47,0,192134032047825840000000000],[1,34,47,1,38426806409565168000000000],[1,33,63,0,576402096143477520000000000],[1,34,63,1,30336952428604080000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,18,[1,2]⟩,⟨7,3,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,3,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08037

namespace NOTTKernel.R08038
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,3,19],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30102009712572,[],[[408481679880800000,17],[51808227753060000,7,0,1],[62823634141350000,7,3,4],[51978243940680000000,1,5],[1101540638829000000000,5,4,5],[170016187620000000,1,0],[170016187620000000,1,1],[170016187620000000,1,2],[170016187620000000,1,3],[170016187620000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,2,[]⟩,⟨11,2,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,3,19],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08038

namespace NOTTKernel.R08039
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,3,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30064540635102,[],[[456245377263100000,17],[45898378725870000,7,0,1],[58614004047600000,7,3,4],[46005946451040000000,1,5],[1271562532173000000000,5,4,5],[107567725170000000,1,0],[107567725170000000,1,1],[107567725170000000,1,2],[107567725170000000,1,3],[107567725170000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,4,[]⟩,⟨11,2,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,3,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08039

namespace NOTTKernel.R08040
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,3,27],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30067904831934,[],[[347487526145000000,17],[47509930716060000,7,0,1],[74121905720220000,7,3,4],[47623105435950000000,1,5],[2661197500416000000000,5,4,5],[113174719890000000,1,0],[113174719890000000,1,1],[113174719890000000,1,2],[113174719890000000,1,3],[113174719890000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,2,[]⟩,⟨11,2,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,3,27],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08040

namespace NOTTKernel.R08041
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,3,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1260000000000,12622669355075220,[1,1,1,2,1,3,2,5,2,5,4,14,14],[[284060177587494000000,15],[10497012457730400000,7,0,1],[15142467133017000000,7,3,4],[10534794716187000000000,1,5],[464545467528660000000000,5,4,5],[37782258456600000000,1,0],[37782258456600000000,1,1],[37782258456600000000,1,2],[37782258456600000000,1,3],[37782258456600000000,1,4],[1,33,5,0,8521805327624820000000000],[1,34,5,1,8521805327624820000000000],[1,33,7,0,8521805327624820000000000],[1,34,7,1,2840601775874940000000000],[1,33,15,0,8521805327624820000000000],[1,34,15,1,1704361065524964000000000],[1,33,23,0,8521805327624820000000000],[1,34,23,1,1704361065524964000000000],[1,33,31,0,17043610655249640000000000],[1,34,31,1,1217400761089260000000000],[1,33,63,0,17043610655249640000000000],[1,34,63,1,1217400761089260000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,3,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08041
