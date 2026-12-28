module

public import NOTT.Persistence

@[expose] public section

/- A single soundness interface for proposed prefix certificates.
   Each premise is explicit, including the error budgets, coverage
   of first requirements, and every terminal sign test. -/
namespace Insertion.Score
open Rank Rank.One Ranked Trace Certificate Finite Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 10000000
set_option maxRecDepth 32000
variable {α : Type} {R : α → α → Prop} {D : α → Prop} {A : List α}
variable {K : Nat} {L : List (α → Int)} {g : Nat → α} {i j k n : Nat}

open Ideals
variable {x y : Key R D} {a : α}

namespace Check
open Transfer

/-- Inductive certificate rules, with an explicit semantic conclusion for
    combining a checked subproblem with a safe remainder. -/
inductive Witness {β : Type} (M : Net β) : β → State β → Prop
  | safe {g : β} {x : State β} : M.Safe g x → Witness M g x
  | price {g : β} {x : State β} {C : β → Int} : M.Potential C g → M.Good C g x → Witness M g x
  | polynomial {g : β} {x : State β} :
      (∀ cs, M.Saturated g cs →
        Newton.Proof (M.size M.last+1) cs.length (M.coefficients cs x)) → Witness M g x
  | direct {g : β} {x : State β} :
      (∀ t, M.chain g t → t.length ≤ M.size M.last+1 →
        0 ≤ (M.product t x).cost M.last) → Witness M g x
  | split {g : β} {x : State β} : 0 ≤ x.cost M.last →
      (∀ a, M.le g a → a ≠ M.last → Witness M a (M.diff a x)) → Witness M g x
  | branch {g : β} {x : State β} (chooseDiff : β → Bool) : 0 ≤ x.cost M.last →
      (∀ a, M.le g a → a ≠ M.last →
        Witness M a (if chooseDiff a then M.diff a x else M.step a x)) → Witness M g x

theorem sound {β : Type} {M : Net β} (h : M.Graded) {g : β} {x : State β}
    (v : Witness M g x) : M.Safe g x := by
  induction v with
  | safe s => exact s
  | price b c => exact M.shortcut b c
  | polynomial p => exact M.all_chains h p
  | direct d => exact fun _ e => M.finite _ d e
  | split b _ ih =>
    exact M.branch_proper h.toTerminal b (fun a e n => Or.inl (ih a e n))
  | branch chooseDiff b _ ih =>
    apply M.branch_proper h.toTerminal b
    intro a e n
    have v := ih a e n
    cases u : chooseDiff a with
    | false => rw [u,if_neg (by decide)] at v;exact Or.inr v
    | true => rw [u,if_pos rfl] at v;exact Or.inl v

variable {ρ : Type}
def rounded (rs : List ρ) (cost : ρ → Form α) (mult w : ρ → Int) (d slack : Int) :=
  floorRow d (Certificate.combine rs w (fun r => (cost r).row (mult r))
    (fun r => mult r*(cost r).error) slack)

theorem reject (m : Model R A D)
    (ls : Enumerates R (↑A.length) L) (ne : L ≠ [])
    {I : List (Feature α)} (distinct : I.Nodup) (legal : ∀ i ∈ I, Feature.legal D i)
    (Q : Key R D → Prop) (permitted : m.Permits Q)
    (rs : List ρ) (cost : ρ → Form α) (mult w : ρ → Int)
    {d slack : Int} (hd : 0 < d) (hs : 0 < slack)
    (nw : ∀ r ∈ rs, 0 ≤ w r) (nz : ∃ r ∈ rs, 0 < w r)
    (valid : ∀ r ∈ rs, 0 < w r → 0 ≤ mult r ∧
      (cost r).bound R D L ∧ (∀ p ∈ (cost r).items, p.1 ∈ I))
    (rate : Rate α)
    (matchRow : rate=Model.bill (R:=R) (A:=A) I (rounded rs cost mult w d slack))
    (base : 0 ≤ (Model.withFirst rate [] (m.state rate [])).cost (Trace.full m.ideal))
    (tree : ∀ g, Q g → Witness (m.net rate) g (m.first rate g)) : False := by
  have h : (m.net rate).Graded := by rw [matchRow];exact m.bill_graded legal _
  apply m.refute ls ne legal Q permitted rs w (fun r => (cost r).row (mult r))
    (fun r => mult r*(cost r).error) hd hs nw nz
  · intro r v p
    obtain ⟨a,b,c⟩ := valid r v p
    exact Form.valid b distinct c a
  change m.Pass Q (Model.bill (R:=R) (A:=A) I (rounded rs cost mult w d slack))
  rw [←matchRow]
  exact ⟨base,fun g q => sound h (tree g q)⟩

#print axioms Insertion.Score.Check.sound
#print axioms Insertion.Score.Check.reject
end Check
end
end Insertion.Score
