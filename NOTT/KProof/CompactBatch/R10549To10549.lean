module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,15,7,39],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10076380554446,[],[[50000000000000000,7,4,5],[25109115077780000000,1,6],[2500000000000000000000,5,5,6],[109115077780000000,1,0],[109115077780000000,1,1],[109115077780000000,1,2],[109115077780000000,1,3],[109115077780000000,1,4],[109115077780000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 31 ⟨7,21823015556,0,163672616670,[(15,31268307538890)],[31,63,127]⟩ (.node 3 ⟨3,2554557538890,0,22812845233340,[(2,21823015556),(1,21823015556)],[3,7,15,31,39,47,63,103,111,127]⟩ (.node 1 ⟨1,2565469046668,0,22845579756674,[(0,10911507778)],[1,3,5,7,15,31,39,47,63,103,111,127]⟩ (.node 0 ⟨0,2576380554446,0,22867402772230,[],[0,1,2,3,5,7,15,31,39,47,63,103,111,127]⟩ .empty .empty) (.node 2 ⟨2,2565469046668,0,22845579756674,[(0,10911507778)],[2,3,7,15,31,39,47,63,103,111,127]⟩ .empty .empty)) (.node 7 ⟨5,6286396031112,0,37740199202228,[(5,-11195515476666),(3,-11195515476666)],[7,15,31,39,47,63,103,111,127]⟩ (.node 5 ⟨4,2554557538890,0,22812845233340,[(1,21823015556)],[5,7,15,31,39,47,63,103,111,127]⟩ .empty .empty) (.node 15 ⟨6,6275484523334,0,37685641663338,[(7,43646031112)],[15,31,47,63,111,127]⟩ .empty .empty))) (.node 103 ⟨11,6264573015556,0,50105672616670,[(39,54557538890)],[103,111,127]⟩ (.node 47 ⟨9,6264573015556,0,43862922616670,[(39,54557538890),(15,54557538890)],[47,63,111,127]⟩ (.node 39 ⟨8,6275484523334,0,43928391663338,[(7,43646031112)],[39,47,63,103,111,127]⟩ .empty .empty) (.node 63 ⟨10,10911507778,0,87292062224,[(47,37521969046668),(31,65469046668)],[63,127]⟩ .empty .empty)) (.node 127 ⟨13,0,0,0,[(111,43775630554446),(63,76380554446)],[127]⟩ (.node 111 ⟨12,6253661507778,0,50029292062224,[(103,65469046668),(47,65469046668)],[111,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,103,111,127],14,127,-18602149781907,#[],[3,5,7,15,31,39,47,63,103,111],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,15,7,39],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10549
