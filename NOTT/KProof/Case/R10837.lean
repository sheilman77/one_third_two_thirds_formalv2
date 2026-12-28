module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10837
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,0,3,7],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031746030315,[],[[50000000000000000,8,1,2],[25063492060630000000,1,4],[2500000000000000000000,5,2,4],[63492060630000000,1,0],[63492060630000000,1,1],[63492060630000000,1,2],[63492060630000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,12698412126,0,69841266693,[(5,15019047618189),(3,19047618189)],[7,15,23,31]⟩ (.node 3 ⟨2,19047618189,0,95238090945,[(1,10012698412126)],[3,7,11,15,23,31]⟩ (.node 1 ⟨1,5025396824252,0,15114285709134,[(0,6349206063)],[1,3,5,7,11,15,23,31]⟩ (.node 0 ⟨0,5031746030315,0,15126984121260,[],[0,1,3,4,5,7,11,15,23,31]⟩ .empty .empty) .empty) (.node 5 ⟨4,5019047618189,0,20095238090945,[(4,12698412126),(1,12698412126)],[5,7,15,23,31]⟩ (.node 4 ⟨3,5025396824252,0,20114285709134,[(0,6349206063)],[4,5,7,15,23,31]⟩ .empty .empty) .empty)) (.node 23 ⟨8,6349206063,0,38095236378,[(7,25396824252)],[23,31]⟩ (.node 15 ⟨7,6349206063,0,38095236378,[(11,25396824252),(7,25396824252)],[15,31]⟩ (.node 11 ⟨6,12698412126,0,69841266693,[(3,19047618189)],[11,15,31]⟩ .empty .empty) .empty) (.node 31 ⟨9,0,0,0,[(23,31746030315),(15,31746030315)],[31]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,4,5,7,11,15,23,31],10,31,-10223412702206,#[],[1,3,4,5,7,11,15,23],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,1761),(11,95)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,0,3,7],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10837
