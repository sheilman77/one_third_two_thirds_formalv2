module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00185
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,9],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217681877879761538751382,[],[[7686061938320533695950700000,4,1,2],[5264770571734217703982860000,7,2,3],[116530451111089438642613000000000,5,3,5],[34945341600650000,24,4,2429423538340000,13814177088799613],[337484674526900000,24,5,1214711769170000,7714446721778647],[4950181182935897918970000000,1,0],[4950181182935897918970000000,1,1],[4950181182935897918970000000,1,2],[4950181182935897918970000000,1,3],[4950181182935897918970000000,1,4],[4950181182935897918970000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,16,[]⟩,⟨1,13,[]⟩,⟨2,8,[]⟩,⟨3,6,[]⟩,⟨5,15,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,3,[]⟩,⟨19,2,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,9],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00185

namespace NOTTKernel.R00186
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,11],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218124163913919626469477,[],[[6006022352873738973581800000,7,2,3],[76131635979066835334815000000000,5,3,5],[5559878046050000,24,4,2429423538340000,13814177088799613],[431765471134500000,24,5,1214711769170000,7714446721778647],[5687324572996925487600000000,1,0],[5687324572996925487600000000,1,1],[5687324572996925487600000000,1,2],[5687324572996925487600000000,1,3],[5687324572996925487600000000,1,4],[5687324572996925487600000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,24,[]⟩,⟨1,16,[]⟩,⟨2,8,[]⟩,⟨3,6,[]⟩,⟨5,36,[1,17,18,19,20,21,31,32,33,34,35]⟩,⟨7,5,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,3,[]⟩,⟨19,2,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,11],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00186

namespace NOTTKernel.R00187
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,13],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216129193569624447577283,[],[[17353541848629013678053400000,0,4,5],[10512302558242867600200400000,4,1,2],[4680266625506405936087310000,7,2,3],[147645591997080569534553000000000,5,3,5],[263750692703300000,24,5,1214711769170000,7714446721778647],[2362373999576531257000000000,1,0],[2362373999576531257000000000,1,1],[2362373999576531257000000000,1,2],[2362373999576531257000000000,1,3],[2362373999576531257000000000,1,4],[2362373999576531257000000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,19,[]⟩,⟨1,16,[]⟩,⟨2,8,[]⟩,⟨3,6,[]⟩,⟨5,13,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,3,[]⟩,⟨19,2,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,13],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00187

namespace NOTTKernel.R00188
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,15],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216221763861202699706596,[],[[5615678029888836427826860000,7,2,3],[176991719542837047295286000000000,5,3,5],[37694606044200000,24,4,2429423538340000,13814177088799613],[316598631220000000,24,5,1214711769170000,7714446721778647],[2516657818671166177660000000,1,0],[2516657818671166177660000000,1,1],[2516657818671166177660000000,1,2],[2516657818671166177660000000,1,3],[2516657818671166177660000000,1,4],[2516657818671166177660000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,19,[]⟩,⟨1,16,[]⟩,⟨2,8,[]⟩,⟨3,6,[]⟩,⟨5,16,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,3,[]⟩,⟨19,2,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,15],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00188

namespace NOTTKernel.R00189
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,18],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1222058338066946662794368,[],[[14390614490819809172488800000,4,3,4],[1410280220063025353355000000000,5,1,4],[463449739676801908275112000,12,2,4],[498839000118500000,24,5,1214711769170000,7714446721778647],[12244281494911104657280000000,1,0],[12244281494911104657280000000,1,1],[12244281494911104657280000000,1,2],[12244281494911104657280000000,1,3],[12244281494911104657280000000,1,4],[12244281494911104657280000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,24,[]⟩,⟨1,24,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,18,[]⟩,⟨7,4,[]⟩,⟨9,6,[]⟩,⟨11,2,[]⟩,⟨13,4,[]⟩,⟨15,1,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,18],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00189

namespace NOTTKernel.R00190
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,2,19],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1221960647355782021727848,[],[[14390614490819809172488800000,4,3,4],[5288550825327448457769000000000,5,1,4],[463449739676801908275112000,12,2,4],[495646250444300000,24,5,1214711769170000,7714446721778647],[12081463642970036213080000000,1,0],[12081463642970036213080000000,1,1],[12081463642970036213080000000,1,2],[12081463642970036213080000000,1,3],[12081463642970036213080000000,1,4],[12081463642970036213080000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,24,[]⟩,⟨1,24,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,18,[]⟩,⟨7,4,[]⟩,⟨9,6,[]⟩,⟨11,2,[]⟩,⟨13,4,[]⟩,⟨15,1,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,2,19],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00190
