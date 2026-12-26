module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09980
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,13,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003449367408,[],[[503284416492000000,0,1,2],[441928721174000000,0,4,5],[536846080550000000,1,4],[4953338044210000000,1,5],[5748945680000000,1,0],[5748945680000000,1,1],[5748945680000000,1,2],[5748945680000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨3,48,[1,2,13,16,19,24,25,30,36,37,42,43,45]⟩,⟨5,6,[]⟩,⟨7,7,[6]⟩,⟨13,4,[]⟩,⟨15,3,[2]⟩,⟨29,2,[]⟩,⟨31,1,[]⟩,⟨35,12,[1,2,3,4]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,13,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09980

namespace NOTTKernel.R09981
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,13,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30089622163800,[],[[877434361311900000,3,1,2,1],[87892806404190000000,1,5],[72467125995480000,7,4,5],[173486672473800000,16],[149370273000000000,1,0],[149370273000000000,1,1],[149370273000000000,1,2],[149370273000000000,1,3],[149370273000000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,13,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09981

namespace NOTTKernel.R09982
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,13,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005513523732,[],[[300748520536700000,0,1,2],[541110036913300000,0,4,5],[39535360637500000,2,1,2],[1287240416160000000,1,4],[6638210123780000000,1,5],[9189206220000000,1,0],[9189206220000000,1,1],[9189206220000000,1,2],[9189206220000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨3,39,[1,2,13,15,18,23,24,26,32,37,38]⟩,⟨5,4,[]⟩,⟨7,7,[6]⟩,⟨13,2,[]⟩,⟨15,3,[2]⟩,⟨29,0,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,13,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09982

namespace NOTTKernel.R09983
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,13,13],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30061010893692,[],[[1049433359121900000,4,1,2],[87299523030720000000,1,4],[17847182527110000000,1,5],[300377760585400000,16],[101684822820000000,1,0],[101684822820000000,1,1],[101684822820000000,1,2],[101684822820000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨3,10,[1,5,9]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,13,13],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09983

namespace NOTTKernel.R09984
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,13,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008287197534,[],[[694835565237000000,0,1,2],[152582217381500000,4,1,2],[13132652207920000000,1,4],[2153193522010000000,1,5],[13811995890000000,1,0],[13811995890000000,1,1],[13811995890000000,1,2],[13811995890000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨3,9,[1]⟩,⟨5,0,[]⟩,⟨7,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,13,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09984

namespace NOTTKernel.R09985
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,13,29],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30055871470659,[],[[1156102459305300000,4,1,2],[115703365048290000000,1,5],[229265027129900000,16],[93119117760000000,1,0],[93119117760000000,1,1],[93119117760000000,1,2],[93119117760000000,1,3],[93119117760000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,5,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,13,29],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09985
