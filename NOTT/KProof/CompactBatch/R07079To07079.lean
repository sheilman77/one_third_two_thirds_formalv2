module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R07079
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,5,11,63],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000754374264,[],[[924562462281200000,0,0,1],[18105009052500000,0,3,4],[24140012070000000,0,4,5],[16596258298150000000,25,6,20,157],[1077677520000000,1,0],[1077677520000000,1,1],[1077677520000000,1,2],[1077677520000000,1,3],[1077677520000000,1,4],[1077677520000000,1,5],[1077677520000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,332248469219,0,2657664450496,[(11,431071008),(7,431071008)],[15,31,47,63,127]⟩ (.node 3 ⟨3,332464004723,0,2658634360264,[(2,215535504),(1,215535504)],[3,7,11,15,23,31,43,47,63,127]⟩ (.node 1 ⟨1,332571772475,0,2658957663520,[(0,107767752)],[1,3,5,7,11,15,21,23,31,43,47,63,127]⟩ (.node 0 ⟨0,332679540227,0,2659173199024,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,127]⟩ .empty .empty) (.node 2 ⟨2,332571772475,0,2658957663520,[(0,9245732390564)],[2,3,7,11,15,23,31,43,47,63,127]⟩ .empty .empty)) (.node 7 ⟨5,332356236971,0,2658203289256,[(5,323303256),(3,323303256)],[7,15,23,31,47,63,127]⟩ (.node 5 ⟨4,332464004723,0,2658634360264,[(1,215535504)],[5,7,15,21,23,31,47,63,127]⟩ .empty .empty) (.node 11 ⟨6,332356236971,0,2658203289256,[(3,323303256)],[11,15,31,43,47,63,127]⟩ .empty .empty))) (.node 43 ⟨11,332248469219,0,2657664450496,[(11,241831191708)],[43,47,63,127]⟩ (.node 23 ⟨9,332248469219,0,2657664450496,[(21,431071008),(7,181481161533)],[23,31,63,127]⟩ (.node 21 ⟨8,332356236971,0,2658203289256,[(5,181373393781)],[21,23,31,63,127]⟩ .empty .empty) (.node 31 ⟨10,332140701467,0,2657017843984,[(23,538838760),(15,538838760)],[31,63,127]⟩ .empty .empty)) (.node 63 ⟨13,332032933715,0,2656263469720,[(47,646606512),(31,646606512)],[63,127]⟩ (.node 47 ⟨12,332140701467,0,2657017843984,[(43,538838760),(15,241938959460)],[47,63,127]⟩ .empty .empty) (.node 127 ⟨14,0,0,0,[(63,2324230536005)],[127]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,127],15,127,-5835892580984,#[],[1,2,3,5,7,11,15,21,23,31,43,47,63],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,67108865),(5,2048),(7,2),(21,8),(23,2),(31,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,5,11,63],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07079
