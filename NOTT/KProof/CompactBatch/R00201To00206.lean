module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00201
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,9],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217883695321696781766730,[],[[7909892408096954470240100000,4,1,2],[5220327053592286640784960000,7,2,3],[115182705328773498843127000000000,5,3,5],[37682780678550000,24,4,2429423538340000,13814177088799613],[334935422835700000,24,5,1214711769170000,7714446721778647],[5286543586161302944550000000,1,0],[5286543586161302944550000000,1,1],[5286543586161302944550000000,1,2],[5286543586161302944550000000,1,3],[5286543586161302944550000000,1,4],[5286543586161302944550000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,13,[]⟩,⟨1,11,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,14,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,2,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,9],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00201

namespace NOTTKernel.R00202
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,11],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218169120408522254684260,[],[[5438938646607462878837560000,7,2,3],[81200281443471339843374000000000,5,3,5],[52244508973150000,24,4,2429423538340000,13814177088799613],[380908125664700000,24,5,1214711769170000,7714446721778647],[5762252064203757807100000000,1,0],[5762252064203757807100000000,1,1],[5762252064203757807100000000,1,2],[5762252064203757807100000000,1,3],[5762252064203757807100000000,1,4],[5762252064203757807100000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,18,[]⟩,⟨1,16,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,15,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,2,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,11],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00202

namespace NOTTKernel.R00203
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,13],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216326142515420072190736,[],[[12237983528026537006974000000,4,1,2],[5232027447938710925170700000,7,2,3],[200058332181727018909324000000000,5,3,5],[18904255918050000,24,4,2429423538340000,13814177088799613],[266025587973700000,24,5,1214711769170000,7714446721778647],[2690622242366786984560000000,1,0],[2690622242366786984560000000,1,1],[2690622242366786984560000000,1,2],[2690622242366786984560000000,1,3],[2690622242366786984560000000,1,4],[2690622242366786984560000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,11,[]⟩,⟨1,9,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,10,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,2,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,13],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00203

namespace NOTTKernel.R00204
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,15],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216316398905998472833371,[],[[5599211139478878007948120000,7,2,3],[175375529232038535326218000000000,5,3,5],[39050227256400000,24,4,2429423538340000,13814177088799613],[316573523428300000,24,5,1214711769170000,7714446721778647],[2674382893128336094090000000,1,0],[2674382893128336094090000000,1,1],[2674382893128336094090000000,1,2],[2674382893128336094090000000,1,3],[2674382893128336094090000000,1,4],[2674382893128336094090000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,15,[]⟩,⟨1,16,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,16,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,2,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,15],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00204

namespace NOTTKernel.R00205
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,19],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219520256617558517976202,[],[[14390614490819809172488800000,4,3,4],[5288550825327448457769000000000,5,1,4],[463449739676801908275112000,12,2,4],[495646250444300000,24,5,1214711769170000,7714446721778647],[8014145745930863293670000000,1,0],[8014145745930863293670000000,1,1],[8014145745930863293670000000,1,2],[8014145745930863293670000000,1,3],[8014145745930863293670000000,1,4],[8014145745930863293670000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,24,[]⟩,⟨1,24,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,18,[]⟩,⟨7,4,[]⟩,⟨9,6,[]⟩,⟨11,2,[]⟩,⟨13,4,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,19],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00205

namespace NOTTKernel.R00206
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,3,23],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217854594904280165901250,[],[[3268190491875057605995990000,7,2,3],[40553378672076722920816800000,4,3,4],[53315939932404678211082000000000,5,1,4],[76825146540959780984065000000000,5,4,5],[289960018275800000,24,5,1214711769170000,7714446721778647],[5238042890466943168750000000,1,0],[5238042890466943168750000000,1,1],[5238042890466943168750000000,1,2],[5238042890466943168750000000,1,3],[5238042890466943168750000000,1,4],[5238042890466943168750000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,16,[]⟩,⟨1,14,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,18,[]⟩,⟨7,4,[]⟩,⟨9,6,[]⟩,⟨11,2,[]⟩,⟨13,4,[]⟩,⟨15,1,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,3,23],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00206
