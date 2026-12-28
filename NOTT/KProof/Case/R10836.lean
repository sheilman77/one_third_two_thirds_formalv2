module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,3,5],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042824233540,[],[[50000000000000000,7,1,2],[26606099272090000000,1,4],[2347954919499000000000,5,2,4],[85648467080000000,1,0],[85648467080000000,1,1],[85648467080000000,1,2],[85648467080000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,321219854418,0,1614664118798,[(5,18753944540124),(3,-886575942882)],[7,15,23,31]⟩ (.node 3 ⟨2,25694540124,0,432562861622,[(1,12502629693416)],[3,7,11,15,23,31]⟩ (.node 1 ⟨1,6277009386832,0,19186507401746,[(0,8564846708)],[1,3,5,7,11,15,21,23,31]⟩ (.node 0 ⟨0,6285574233540,0,19203637095162,[],[0,1,3,4,5,7,11,15,21,23,31]⟩ .empty .empty) .empty) (.node 5 ⟨4,6572534701126,0,26619923505630,[(4,17129693416),(1,-591050628588)],[5,7,15,21,23,31]⟩ (.node 4 ⟨3,6581099547834,0,26645618045754,[(0,-295525314294)],[4,5,7,15,21,23,31]⟩ .empty .empty) .empty)) (.node 21 ⟨8,6259879693416,0,31307963313788,[(5,937965023130)],[21,23,31]⟩ (.node 15 ⟨7,312655007710,0,1875930046260,[(11,-1182101257176),(7,34259386832)],[15,31]⟩ (.node 11 ⟨6,17129693416,0,398303474790,[(3,25694540124)],[11,15,31]⟩ .empty .empty) .empty) (.node 31 ⟨10,0,0,0,[(23,42824233540),(15,1563275038550)],[31]⟩ (.node 23 ⟨9,8564846708,0,51389080248,[(21,25005259386832),(7,1250620030840)],[23,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,11,15,21,23,31],11,31,-14346470380264,#[],[1,3,4,5,7,11,15,21,23],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,17),(11,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,3,5],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10836
