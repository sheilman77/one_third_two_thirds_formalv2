module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,1,5],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217665156707325691257724,[],[[6073558845850000000000000000,7,1,2],[113894412256802125000000000000000,5,2,3],[406237500000000000,24,3,1214711769170000,5941344852818647],[7383468843314228144310000000,1,0],[7383468843314228144310000000,1,1],[7383468843314228144310000000,1,2],[7383468843314228144310000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 5 ⟨3,9379656742086,0,40649455339387,[(1,-6237343257914)],[5,7,13,15]⟩ (.node 1 ⟨1,6260985113129,0,21925940452516,[(0,-2174296628957)],[1,3,5,7,13,15]⟩ (.node 0 ⟨0,4086688484172,0,17577347194602,[],[0,1,3,5,7,13,15]⟩ .empty .empty) (.node 3 ⟨2,12156742086,0,3179455339387,[(1,12497656742086)],[3,7,15]⟩ .empty .empty)) (.node 13 ⟨5,6248828371043,0,31244141855215,[(5,9392485113129)],[13,15]⟩ (.node 7 ⟨4,3130828371043,0,15654141855215,[(5,18746485113129),(3,-9356014886871)],[7,15]⟩ .empty .empty) (.node 15 ⟨6,0,0,0,[(13,24995313484172),(7,12523313484172)],[15]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,5,7,13,15],7,15,-18297810231376,#[],[0,1,3,5,7,13],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(0,2),(3,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,1,5],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10982
