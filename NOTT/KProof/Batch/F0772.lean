module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10844
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,0,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005509615219,[],[[231772067054200000,0,1,2],[330209070073300000,0,2,3],[410435773518400000,0,3,4],[95694602420000,7,2,3],[2511601551170000000,1,4],[1620320122500000,4,3,4],[11019230440000000,1,0],[11019230440000000,1,1],[11019230440000000,1,2],[11019230440000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,44,[12,18,22,25,31,32,34,36,38]⟩,⟨3,42,[1,2,6,8,9,12,13,15,16,18,19,21,22,25,26,28,29,33,34,36,37,40,41]⟩,⟨5,11,[5,7,10]⟩,⟨7,12,[1,2,4,5,7,8,10,11]⟩,⟨8,11,[1,5,7]⟩,⟨9,4,[1]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,1,[]⟩,⟨17,5,[4]⟩,⟨19,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,0,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10844

namespace NOTTKernel.R10845
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,0,3],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002411715265,[],[[165578239281700000,0,1,2],[435070060170200000,0,2,3],[378699217679100000,0,3,4],[2022000389820000000,1,4],[480713276100000,4,3,4],[4823430530000000,1,0],[4823430530000000,1,1],[4823430530000000,1,2],[4823430530000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,63,[1,20,21,26,30,31,32,34,36,39,45,46,52,53,54,58,60]⟩,⟨3,44,[1,5,6,7,11,12,14,15,17,20,22,23,24,25,27,28,30,31,33,34,36,37,41]⟩,⟨5,38,[1,2,11,14,16,20,23,25,26,27,29,31,32,34,37]⟩,⟨7,17,[1,2,3,7,8,10,11,13,14,16]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,11,[1,2,3,4,5,6,7,8,9,10]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,0,3],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10845

namespace NOTTKernel.R10846
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,0,5],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003394311950,[],[[277446695801900000,0,1,2],[404582174546400000,0,2,3],[286231404229000000,0,3,4],[3180761166170000000,1,4],[6788623900000000,1,0],[6788623900000000,1,1],[6788623900000000,1,2],[6788623900000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,14,[]⟩,⟨3,6,[4]⟩,⟨5,2,[]⟩,⟨7,3,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,0,5],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10846

namespace NOTTKernel.R10847
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,0,7],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001864848125,[],[[282994096610900000,0,1,2],[418705031588300000,0,2,3],[270020652723500000,0,3,4],[2831751603980000000,1,4],[3729696250000000,1,0],[3729696250000000,1,1],[3729696250000000,1,2],[3729696250000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,14,[]⟩,⟨3,8,[4]⟩,⟨5,2,[]⟩,⟨7,3,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,0,7],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10847

namespace NOTTKernel.R10848
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,0,8],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10112833205540,[],[[30611045348790000,7,1,2],[34694477325610000,7,2,3],[17572905073880000000,1,4],[1734723866280000000000,5,3,4],[225666411080000000,1,0],[225666411080000000,1,1],[225666411080000000,1,2],[225666411080000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨24,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,0,8],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10848

namespace NOTTKernel.R10849
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,0,9],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10109492690185,[],[[30611045348790000,7,1,2],[34694477325610000,7,2,3],[17566224043170000000,1,4],[1734723866280000000000,5,3,4],[218985380370000000,1,0],[218985380370000000,1,1],[218985380370000000,1,2],[218985380370000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,0,9],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10849

namespace NOTTKernel.R10850
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,0,11],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10094187665534,[],[[14469195298310000,7,1,2],[42765402350840000,7,2,3],[21571076506490000000,1,4],[2138270117542000000000,5,3,4],[188375331070000000,1,0],[188375331070000000,1,1],[188375331070000000,1,2],[188375331070000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,0,11],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10850

namespace NOTTKernel.R10851
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,0,13],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10097672170490,[],[[28374685407200000,7,1,2],[35812657296400000,7,2,3],[18101672989180000000,1,4],[1790632864820000000000,5,3,4],[195344340980000000,1,0],[195344340980000000,1,1],[195344340980000000,1,2],[195344340980000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,0,13],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10851

namespace NOTTKernel.R10852
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,0,15],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10089806694754,[],[[30005152454790000,7,1,2],[34997423772600000,7,2,3],[17678325275810000000,1,4],[1749871188630000000000,5,3,4],[179613389510000000,1,0],[179613389510000000,1,1],[179613389510000000,1,2],[179613389510000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,0,15],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10852

namespace NOTTKernel.R10853
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,1,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218723708384327842718067,[],[[2794382034274317146801480000,7,1,2],[3167145160269990413098930000,7,2,3],[3092795248578453575934380000,7,3,4],[254611449981400000,24,4,1214711769170000,6827272709332647],[8023878428412743082300000000,1,0],[8023878428412743082300000000,1,1],[8023878428412743082300000000,1,2],[8023878428412743082300000000,1,3],[8023878428412743082300000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,1,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10853

namespace NOTTKernel.R10854
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,1,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008478443935,[],[[235655613542100000,0,1,2],[314207484722800000,0,2,3],[422100319599100000,0,3,4],[177915823390000,7,3,4],[26257423902100000,6,4],[16956887870000000,1,0],[16956887870000000,1,1],[16956887870000000,1,2],[16956887870000000,1,3],[16956887870000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,58,[12,13,21,23,25,26,29,30,37,41,42,44,45,48,52,53]⟩,⟨3,52,[1,2,8,10,11,14,15,17,21,22,23,26,27,28,30,31,35,36,37,39,40,41,43,45,46,48,49,50]⟩,⟨5,14,[6,8,9,12,13]⟩,⟨7,12,[1,5,6,7,9,10,11]⟩,⟨9,8,[1,2,5]⟩,⟨11,5,[1,4]⟩,⟨13,3,[2]⟩,⟨15,3,[1,2]⟩,⟨16,52,[1,2,3,11,12,21,22,23,25,29,30,31,33,34,35,39,43,44,45,47,48,49]⟩,⟨17,10,[6,7]⟩,⟨19,4,[1]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,1,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10854

namespace NOTTKernel.R10855
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,1,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215692578561425545827750,[],[[25295378874437072159602000000,0,3,4],[2251089385858746823715890000,7,1,2],[2553326074324361266093020000,7,2,3],[2205825196842637689406150000,7,3,4],[214646734592200000,24,4,1214711769170000,6827272709332647],[1961618782851091655500000000,1,0],[1961618782851091655500000000,1,1],[1961618782851091655500000000,1,2],[1961618782851091655500000000,1,3],[1961618782851091655500000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,5,[]⟩,⟨1,4,[]⟩,⟨3,6,[4,5]⟩,⟨5,2,[]⟩,⟨7,4,[2,3]⟩,⟨9,0,[]⟩,⟨11,3,[2]⟩,⟨13,0,[]⟩,⟨15,2,[1]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,1,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10855

namespace NOTTKernel.R10857
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,1,5],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216692583032906449100645,[],[[5804448017327007266950600000,7,1,2],[2691108285229927330494000000,4,3,4],[170921566342831126718672000000000,5,2,4],[359290433598400000,24,4,1214711769170000,6827272709332647],[3961627725812898201290000000,1,0],[3961627725812898201290000000,1,1],[3961627725812898201290000000,1,2],[3961627725812898201290000000,1,3],[3961627725812898201290000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,7,[]⟩,⟨1,6,[]⟩,⟨3,14,[1,7,8,12,13]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,1,5],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10857

namespace NOTTKernel.R10858
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,1,7],0)
def packet : Insertion.Rows.Replay.Packet := ⟨20407157722056000000000,204176724574320260099565480,[1,1,1,1,2,1,2,2,6,2,8],[[4912076925665872883010451200000,0,1,2],[1870792834331132651566334400000,0,3,4],[196176297435600801014665200000,7,1,2],[4455600642279337772995200000,4,3,4],[3461375290023021601912902000000000,10,0],[16186708854724800000,24,4,1214711769170000,6827272709332647],[210294707520520199130960000000,1,0],[210294707520520199130960000000,1,1],[210294707520520199130960000000,1,2],[210294707520520199130960000000,1,3],[210294707520520199130960000000,1,4],[1,33,0,1,3461375290023021601912902000000000],[1,34,0,1,93457132830621583251648354000000000],[1,33,1,1,3461375290023021601912902000000000],[1,34,1,0,3461375290023021601912902000000000],[1,33,3,1,3461375290023021601912902000000000],[1,34,3,0,3461375290023021601912902000000000],[1,33,5,1,3461375290023021601912902000000000],[1,34,5,0,3461375290023021601912902000000000],[1,33,7,1,6922750580046043203825804000000000],[1,34,7,0,3461375290023021601912902000000000],[1,33,9,1,3461375290023021601912902000000000],[1,34,9,0,3461375290023021601912902000000000],[1,33,11,1,6922750580046043203825804000000000],[1,34,11,0,3461375290023021601912902000000000],[1,33,13,1,6922750580046043203825804000000000],[1,34,13,0,3461375290023021601912902000000000],[1,33,15,1,20768251740138129611477412000000000],[1,34,15,0,3461375290023021601912902000000000],[1,33,23,1,6922750580046043203825804000000000],[1,34,23,0,3461375290023021601912902000000000],[1,33,31,1,27691002320184172815303216000000000],[1,34,31,0,3461375290023021601912902000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨0,39,[]⟩,⟨1,12,[]⟩,⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,1,7],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10858

namespace NOTTKernel.R10859
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,1,9],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1224297920069848678805860,[],[[1278724729109260015502970000,7,2,3],[159832918790241359112014000000000,5,3,4],[479483411674073998449703000,12,1,3],[368419058045800000,24,4,1214711769170000,6827272709332647],[19172301799697357611720000000,1,0],[19172301799697357611720000000,1,1],[19172301799697357611720000000,1,2],[19172301799697357611720000000,1,3],[19172301799697357611720000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,1,9],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10859

namespace NOTTKernel.R10860
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,1,11],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1222661962777995871748690,[],[[1091662150334129082042790000,7,2,3],[248147246641797805198691000000000,5,3,4],[498189669551587091795721000,12,1,3],[295715121117700000,24,4,1214711769170000,6827272709332647],[15900387215991743497380000000,1,0],[15900387215991743497380000000,1,1],[15900387215991743497380000000,1,2],[15900387215991743497380000000,1,3],[15900387215991743497380000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨27,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,1,11],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10860

namespace NOTTKernel.R10861
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,1,13],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1223980765324411645096190,[],[[101225980764126176274361000000000,5,3,4],[607355884585000000000000000,12,1,3],[416666666666700000,24,4,1214711769170000,6827272709332647],[18537992308823290192380000000,1,0],[18537992308823290192380000000,1,1],[18537992308823290192380000000,1,2],[18537992308823290192380000000,1,3],[18537992308823290192380000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,5,[]⟩,⟨1,4,[]⟩,⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨29,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,1,13],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10861

namespace NOTTKernel.R10862
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,1,15],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1222541144806866539954925,[],[[1278724729109260015502970000,7,2,3],[223764040346800755062230000000000,5,3,4],[479483411674073998449703000,12,1,3],[315788365581000000,24,4,1214711769170000,6827272709332647],[15658751273733079909850000000,1,0],[15658751273733079909850000000,1,1],[15658751273733079909850000000,1,2],[15658751273733079909850000000,1,3],[15658751273733079909850000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,1,15],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10862
