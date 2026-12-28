module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R11000
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,3,0],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219800028735844080698722,[],[[3718359705177180061880430000,7,2,3],[4214378993262017324944370000,7,3,4],[346944773256100000,24,4,1214711769170000,6827272709332647],[10176519131445219043610000000,1,0],[10176519131445219043610000000,1,1],[10176519131445219043610000000,1,2],[10176519131445219043610000000,1,3],[10176519131445219043610000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 16 ⟨6,4365289859820,0,23841205816189,[(0,8377723333)],[16,17,19,23,27,31]⟩ (.node 7 ⟨3,1287429878276,0,6445527114713,[(3,11490959371068)],[7,15,23,31]⟩ (.node 1 ⟨1,4365289859820,0,19509426849701,[(0,8377723333)],[1,3,7,11,15,17,19,23,27,31]⟩ (.node 0 ⟨0,4373667583153,0,19526182296367,[],[0,1,3,7,11,15,16,17,19,23,27,31]⟩ .empty .empty) (.node 3 ⟨2,5117749668632,0,21766806276137,[(1,-1504919617624)],[3,7,11,15,19,23,27,31]⟩ .empty .empty)) (.node 15 ⟨5,8377723333,0,50266339998,[(11,15321279161424),(7,5116208619772)],[15,31]⟩ (.node 11 ⟨4,3838697513689,0,19201865291778,[(3,3837156464829)],[11,15,27,31]⟩ .empty .empty) .empty)) (.node 23 ⟨9,1279052154943,0,7674312929658,[(19,15321279161424),(7,33510893332)],[23,31]⟩ (.node 19 ⟨8,5109371945299,0,26825911881438,[(17,-2257379426436),(3,25133169999)],[19,23,27,31]⟩ (.node 17 ⟨7,4356912136487,0,23816072646190,[(16,16755446666),(1,16755446666)],[17,19,23,27,31]⟩ .empty .empty) .empty) (.node 31 ⟨11,0,0,0,[(27,19151598951780),(23,6395260774715),(15,41888616665)],[31]⟩ (.node 27 ⟨10,3830319790356,0,22981918742136,[(19,5116208619772),(11,33510893332)],[27,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,11,15,16,17,19,23,27,31],12,31,-16061597705262,#[],[0,1,3,7,11,15,16,17,19,23,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,3,0],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R11000
