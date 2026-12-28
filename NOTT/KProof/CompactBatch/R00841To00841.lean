module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R00841
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,1,5,31,63],4)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009568873756,[],[[298983526112900000,0,1,2],[350508236943600000,4,1,2],[175254118471800000000,25,6,20,157],[13669819650000000,1,0],[13669819650000000,1,1],[13669819650000000,1,2],[13669819650000000,1,3],[13669819650000000,1,4],[13669819650000000,1,5],[13669819650000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 13 ⟨8,7270802663226,0,46877462316228,[(9,-6755800911802),(5,4100945895)],[13,15,29,31,63,127]⟩ (.node 5 ⟨4,7272169645191,0,43122677878158,[(1,-3507255520825)],[5,7,13,15,21,23,29,31,63,127]⟩ (.node 2 ⟨2,8201891789,0,11070697506138,[(0,3761619347895)],[2,3,7,11,15,23,31,63,127]⟩ (.node 1 ⟨1,4023624254214,0,23116964593413,[(0,-253803014530)],[1,3,5,7,9,11,13,15,21,23,29,31,63,127]⟩ (.node 0 ⟨0,3769821239684,0,18593936201928,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,63,127]⟩ .empty .empty) .empty) (.node 3 ⟨3,262004906319,0,11832106549728,[(2,-507606029060),(1,7523238695790)],[3,7,11,15,23,31,63,127]⟩ .empty .empty)) (.node 9 ⟨6,4022257272249,0,26873116013448,[(1,2733963930)],[9,11,13,15,29,31,63,127]⟩ (.node 7 ⟨5,3510550297296,0,28076200486578,[(5,11284858043685),(3,-9745636172931)],[7,15,23,31,63,127]⟩ .empty .empty) (.node 11 ⟨7,260637924354,0,11826638621868,[(9,11284858043685),(3,4100945895)],[11,15,31,63,127]⟩ .empty .empty))) (.node 29 ⟨12,7269435681261,0,50630879772333,[(21,5467927860),(13,5467927860)],[29,31,63,127]⟩ (.node 21 ⟨10,7270802663226,0,46877462316228,[(5,4100945895)],[21,23,29,31,63,127]⟩ (.node 15 ⟨9,3509183315331,0,28069365576753,[(13,15046477391580),(11,-12994181563908),(7,5467927860)],[15,31,63,127]⟩ .empty .empty) (.node 23 ⟨11,3509183315331,0,28069365576753,[(21,15046477391580),(7,5467927860)],[23,31,63,127]⟩ .empty .empty)) (.node 63 ⟨14,3506449351401,0,28051594811208,[(31,8201891790)],[63,127]⟩ (.node 31 ⟨13,3507816333366,0,28061163684963,[(29,18808096739475),(23,6834909825),(15,6834909825)],[31,63,127]⟩ .empty .empty) (.node 127 ⟨15,0,0,0,[(63,24545145459807)],[127]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,63,127],16,127,-27200767266575,#[],[1,2,3,5,7,9,11,13,15,21,23,29,31,63],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,16),(2,64),(3,4),(9,2),(11,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,1,5,31,63],4) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00841
