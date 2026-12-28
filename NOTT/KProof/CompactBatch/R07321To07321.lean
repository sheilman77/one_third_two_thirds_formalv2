module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R07321
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,5,31,63],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001883009989,[],[[611786483947600000,0,0,1],[368403602807100000,0,3,4],[9904956622650000000,25,6,20,157],[2690014270000000,1,0],[2690014270000000,1,1],[2690014270000000,1,2],[2690014270000000,1,3],[2690014270000000,1,4],[2690014270000000,1,5],[2690014270000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨6,199175138161,0,1591787096726,[(3,807004281)],[11,15,31,63,127]⟩ (.node 3 ⟨3,199444139588,0,1592863102434,[(2,538002854),(1,538002854)],[3,7,11,15,23,31,63,127]⟩ (.node 1 ⟨1,199713141015,0,1593670106715,[(0,269001427)],[1,3,5,7,11,15,21,23,31,63,127]⟩ (.node 0 ⟨0,199982142442,0,1594208109569,[],[0,1,2,3,5,7,11,15,21,23,31,63,127]⟩ .empty .empty) (.node 2 ⟨2,199713141015,0,1593670106715,[(0,6118133840903)],[2,3,7,11,15,23,31,63,127]⟩ .empty .empty)) (.node 7 ⟨5,199175138161,0,1591787096726,[(5,807004281),(3,807004281)],[7,15,23,31,63,127]⟩ (.node 5 ⟨4,199444139588,0,1592863102434,[(1,538002854)],[5,7,15,21,23,31,63,127]⟩ .empty .empty) .empty)) (.node 31 ⟨10,198637135307,0,1588828081029,[(23,1345007135),(15,1345007135)],[31,63,127]⟩ (.node 21 ⟨8,199175138161,0,1591787096726,[(5,3684843032352)],[21,23,31,63,127]⟩ (.node 15 ⟨7,198906136734,0,1590442089591,[(11,1076005708),(7,1076005708)],[15,31,63,127]⟩ .empty .empty) (.node 23 ⟨9,198906136734,0,1590442089591,[(21,1076005708),(7,3685112033779)],[23,31,63,127]⟩ .empty .empty)) (.node 127 ⟨12,0,0,0,[(63,1388576937160)],[127]⟩ (.node 63 ⟨11,198368133880,0,1586945071040,[(31,1614008562)],[63,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,63,127],13,127,-4836065452800,#[],[1,2,3,5,7,11,15,21,23,31,63],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,268435456),(3,4),(5,32),(7,4),(11,4),(15,4)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,5,31,63],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07321
