module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R06771
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,2],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002016956395,[],[[694357146207600000,0,0,1],[259205403630600000,0,3,4],[4647778928970000000,1,4],[4033912790000000,1,0],[4033912790000000,1,1],[4033912790000000,1,2],[4033912790000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨6,465181284176,0,2326309812159,[(3,1210173837)],[11,15,27,31]⟩ (.node 3 ⟨3,465584675455,0,2327923377275,[(2,806782558),(1,806782558)],[3,7,11,15,19,23,27,31]⟩ (.node 1 ⟨1,465988066734,0,2329133551112,[(0,403391279)],[1,3,5,7,11,15,19,23,27,31]⟩ (.node 0 ⟨0,466391458013,0,2329940333670,[],[0,1,2,3,5,7,11,15,18,19,23,27,31]⟩ .empty .empty) (.node 2 ⟨2,465988066734,0,2329133551112,[(0,6943974853355)],[2,3,7,11,15,18,19,23,27,31]⟩ .empty .empty)) (.node 7 ⟨5,465181284176,0,2790684313777,[(5,1210173837),(3,1210173837)],[7,15,23,31]⟩ (.node 5 ⟨4,465584675455,0,2792297878893,[(1,806782558)],[5,7,15,23,31]⟩ .empty .empty) .empty)) (.node 23 ⟨10,403391279,0,2420347674,[(19,1613565116),(7,4451165607894)],[23,31]⟩ (.node 18 ⟨8,1210173837,0,6050869185,[(2,3521609822100)],[18,19,23,27,31]⟩ (.node 15 ⟨7,464777892897,0,2788667357382,[(11,1613565116),(7,1613565116)],[15,31]⟩ .empty .empty) (.node 19 ⟨9,806782558,0,4437304069,[(18,1210173837),(3,3986387714997)],[19,23,27,31]⟩ .empty .empty)) (.node 31 ⟨12,0,0,0,[(27,2016956395),(23,2016956395),(15,2323889464485)],[31]⟩ (.node 27 ⟨11,403391279,0,2420347674,[(19,1613565116),(11,1859111571588)],[27,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,18,19,23,27,31],13,31,-6144253998985,#[],[1,2,3,5,7,11,15,18,19,23,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,33175683),(3,2),(5,233),(7,2),(11,3),(15,7)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,2],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R06771
