module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10835
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,3,4],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048156217160,[],[[50000000000000000,7,1,2],[26797359771600000000,1,4],[2329895266272000000000,5,2,4],[96312434320000000,1,0],[96312434320000000,1,1],[96312434320000000,1,2],[96312434320000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨6,19262486864,0,446153145208,[(3,28893730296)],[11,15,31]⟩ (.node 4 ⟨3,6621484441184,0,26845409719056,[(0,-330578224024)],[4,5,7,15,20,21,23,31]⟩ (.node 1 ⟨1,6281274973728,0,19241821849232,[(0,9631243432)],[1,3,5,7,11,15,21,23,31]⟩ (.node 0 ⟨0,6290906217160,0,19261084336096,[],[0,1,3,4,5,7,11,15,20,21,23,31]⟩ .empty .empty) (.node 3 ⟨2,28893730296,0,484678118936,[(1,12504762486864)],[3,7,11,15,23,31]⟩ .empty .empty)) (.node 7 ⟨5,359471954320,0,1806991015032,[(5,18757143730296),(3,-991734672072)],[7,15,23,31]⟩ (.node 5 ⟨4,6611853197752,0,26816515988760,[(4,19262486864),(1,-661156448048)],[5,7,15,21,23,31]⟩ .empty .empty) .empty)) (.node 21 ⟨9,6262012486864,0,31319693677752,[(20,28893730296),(5,1049522132664)],[21,23,31]⟩ (.node 20 ⟨8,6271643730296,0,31358218651480,[(4,699681421776)],[20,21,23,31]⟩ (.node 15 ⟨7,349840710888,0,2099044265328,[(11,-1322312896096),(7,38524973728)],[15,31]⟩ .empty .empty) .empty) (.node 31 ⟨11,0,0,0,[(23,48156217160),(15,1749203554440)],[31]⟩ (.node 23 ⟨10,9631243432,0,57787460592,[(21,25009524973728),(7,1399362843552)],[23,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,11,15,20,21,23,31],12,31,-14484577223376,#[],[1,3,4,5,7,11,15,20,21,23],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,17),(11,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,3,4],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10835
