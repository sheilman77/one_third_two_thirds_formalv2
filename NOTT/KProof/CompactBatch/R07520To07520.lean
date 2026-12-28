module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R07520
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,7,15,13],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003115196841,[],[[625952303281100000,0,1,2],[236162833263700000,0,4,5],[6669279377860000,7,5,6],[35596034838350000000,25,6,20,157],[4450281200000000,1,0],[4450281200000000,1,1],[4450281200000000,1,2],[4450281200000000,1,3],[4450281200000000,1,4],[4450281200000000,1,5],[4450281200000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 23 ⟨8,713255781126,0,5203548165800,[(7,1780112480)],[23,31,63,95,127]⟩ (.node 5 ⟨4,714145837366,0,5207553418880,[(1,6260413089051)],[5,7,13,15,23,31,47,63,77,79,95,111,127]⟩ (.node 2 ⟨2,714590865486,0,5208888503240,[(0,445028120)],[2,3,7,15,23,31,47,63,79,95,111,127]⟩ (.node 1 ⟨1,714590865486,0,5208888503240,[(0,445028120)],[1,3,5,7,13,15,23,31,47,63,77,79,95,111,127]⟩ (.node 0 ⟨0,715035893606,0,5209778559480,[],[0,1,2,3,5,7,13,15,23,31,47,63,77,79,95,111,127]⟩ .empty .empty) .empty) (.node 3 ⟨3,714145837366,0,5207553418880,[(2,890056240),(1,890056240)],[3,7,15,23,31,47,63,79,95,111,127]⟩ .empty .empty)) (.node 13 ⟨6,879465748183,0,6200362940022,[(5,-495959732451)],[13,15,31,47,63,77,79,95,111,127]⟩ (.node 7 ⟨5,713700809246,0,5205773306400,[(5,1335084360),(3,1335084360)],[7,15,23,31,47,63,79,95,111,127]⟩ .empty .empty) (.node 15 ⟨7,879020720063,0,6198137799422,[(13,1780112480),(7,-661279643268)],[15,31,47,63,79,95,111,127]⟩ .empty .empty))) (.node 79 ⟨13,833582932962,0,6668218435576,[(77,2225140600),(15,227188935505)],[79,95,111,127]⟩ (.node 63 ⟨11,45437787101,0,363502296808,[(47,2670168720),(31,4998827429052)],[63,127]⟩ (.node 47 ⟨10,45882815221,0,321624734667,[(15,6527317856847)],[47,63,111,127]⟩ (.node 31 ⟨9,878575691943,0,6195467630702,[(23,-826599554085),(15,2225140600)],[31,63,95,127]⟩ .empty .empty) .empty) (.node 77 ⟨12,834027961082,0,6670888604296,[(13,181751148404)],[77,79,95,111,127]⟩ .empty .empty)) (.node 111 ⟨15,445028120,0,3560224960,[(79,7360455761689),(47,272626722606)],[111,127]⟩ (.node 95 ⟨14,833137904842,0,6665103238736,[(79,2670168720),(31,272626722606)],[95,127]⟩ .empty .empty) (.node 127 ⟨16,0,0,0,[(111,3115196840),(95,5831965333894),(63,318064509707)],[127]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,47,63,77,79,95,111,127],17,127,-8259966102864,#[],[1,2,3,5,7,13,15,23,31,47,63,77,79,95,111],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,4),(2,1046420),(3,240),(7,2),(23,254),(31,2),(63,31)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,7,15,13],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07520
