module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,1,15],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10059591690650,[],[[50000000000000000,7,1,2],[38474969671620000000,1,4],[1164421370968000000000,5,2,4],[119183381300000000,1,0],[119183381300000000,1,1],[119183381300000000,1,2],[119183381300000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,2694993934324,0,16158045267814,[(5,18764005014390),(3,-7977716759802)],[7,15,31]⟩ (.node 3 ⟨2,35755014390,0,2849932330014,[(1,12509336676260)],[3,7,11,15,31]⟩ (.node 1 ⟨1,6290423352520,0,21613937344404,[(0,11918338130)],[1,3,5,7,9,11,13,15,31]⟩ (.node 0 ⟨0,6302341690650,0,21637774020664,[],[0,1,3,4,5,7,9,11,13,15,31]⟩ .empty .empty) .empty) (.node 5 ⟨4,8949662272454,0,41176718620334,[(4,23836676260),(1,-5318477839868)],[5,7,13,15,31]⟩ (.node 4 ⟨3,8961580610584,0,41212473634724,[(0,-2659238919934)],[4,5,7,13,15,31]⟩ .empty .empty) .empty)) (.node 13 ⟨8,8937743934324,0,47371795267814,[(9,-7977716759802),(5,35755014390)],[13,15,31]⟩ (.node 11 ⟨7,23836676260,0,2802258977494,[(9,18764005014390),(3,35755014390)],[11,15,31]⟩ (.node 9 ⟨6,6278505014390,0,27820932330014,[(1,23836676260)],[9,11,13,15,31]⟩ .empty .empty) .empty) (.node 31 ⟨10,0,0,0,[(15,13415377980970)],[31]⟩ (.node 15 ⟨9,2683075596194,0,16098453577164,[(13,25018673352520),(11,-10636955679736),(7,47673352520)],[15,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,9,11,13,15,31],11,31,-21946849861938,#[],[1,3,4,5,7,9,11,13,15],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,8),(3,4),(11,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,1,15],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10810
