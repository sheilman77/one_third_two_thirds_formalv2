module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09962
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,13,13],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004108409298,[],[[685260825657600000,0,1,2],[163373565711100000,4,1,2],[5299674140530000000,1,4],[6257434948530000000,1,5],[3597059242490000000,1,6],[5869156140000000,1,0],[5869156140000000,1,1],[5869156140000000,1,2],[5869156140000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨3,16,[]⟩,⟨5,3,[]⟩,⟨7,4,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,3,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,13,13],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09962

namespace NOTTKernel.R09963
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,13,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002835263914,[],[[777992453828800000,0,1,2],[164710313649000000,0,5,6],[1660800869260000000,1,4],[864406774010000000,1,5],[3216666740010000000,1,6],[4050377020000000,1,0],[4050377020000000,1,1],[4050377020000000,1,2],[4050377020000000,1,3]]⟩
def row : Evidence := ⟨key, packet, [⟨3,38,[1,21,37]⟩,⟨5,3,[]⟩,⟨7,4,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,3,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,13,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09963

namespace NOTTKernel.R09964
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,13,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002725970346,[],[[416436440508100000,0,1,2],[495964969991100000,0,3,4],[19067263475300000,0,5,6],[17132831506400000,2,1,2],[3430460544630000000,1,6],[3894243350000000,1,0],[3894243350000000,1,1],[3894243350000000,1,2],[3894243350000000,1,3],[3894243350000000,1,4],[3894243350000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,60,[1,23,33,46,47,57]⟩,⟨5,4,[]⟩,⟨7,9,[]⟩,⟨13,2,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,13,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09964

namespace NOTTKernel.R09965
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,13,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001373155476,[],[[929251573888100000,0,1,2],[4936967545390000000,1,5],[2141798367160000000,1,6],[1961650680000000,1,0],[1961650680000000,1,1],[1961650680000000,1,2],[1961650680000000,1,3],[1961650680000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨3,17,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,13,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09965

namespace NOTTKernel.R09966
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,13,45],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3780000000000,37841429852136540,[1,1,1,2,1,3,1,4,3,7,1,5,12,1,6,18],[[1669060082269566000000,4,1,2],[564555751507566000000,4,4,5],[98723764585152000000000,1,6],[186579458467290000000,20],[59185503052200000000,1,0],[59185503052200000000,1,1],[59185503052200000000,1,2],[59185503052200000000,1,3],[59185503052200000000,1,4],[59185503052200000000,1,5],[1,33,3,0,22389535016074800000000000],[1,34,3,1,11194767508037400000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨3,18,[]⟩,⟨5,3,[]⟩,⟨7,4,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,13,45],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09966

namespace NOTTKernel.R09967
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,5,7,13,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008811148927,[],[[621871267063200000,0,1,2],[152173207727900000,4,1,2],[84967048249000000,4,4,5],[14111435051600000000,1,6],[12587355610000000,1,0],[12587355610000000,1,1],[12587355610000000,1,2],[12587355610000000,1,3],[12587355610000000,1,4],[12587355610000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,16,[]⟩,⟨5,3,[]⟩,⟨7,4,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,5,7,13,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09967
