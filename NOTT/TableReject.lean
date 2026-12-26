import NOTT.Transport

/- Concrete table version. The table's input is the state after the
   initial free slot with the first-run bonus added. A single map
   from genuine ideals to table keys is used for every requirement. -/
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

variable {ρ β : Type}

theorem table (m : Model R A D) (r : Rate α) (Q : Key R D → Prop)
    {N : Net β} {f : Key R D → β}
    (maps : Transport (m.net r) N f) (graded : N.Graded) (v : State β)
    (first : Model.withFirst r [] (m.state r [])=liftState f v)
    (base : 0 ≤ v.cost N.last)
    (tree : ∀ g, Q g → Witness N (f g) (N.step (f g) v)) : m.Pass Q r := by
  constructor
  · change 0 ≤ (Model.withFirst r [] (m.state r [])).cost (m.net r).last
    rw [first];simp only [liftState,maps.final];exact base
  intro g h
  apply maps.witness _ graded (tree g h)
  rw [Model.first,first,maps.step]

theorem table_reject (m : Model R A D)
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
    {N : Net β} {f : Key R D → β}
    (maps : Transport (m.net rate) N f) (graded : N.Graded) (v : State β)
    (first : Model.withFirst rate [] (m.state rate [])=liftState f v)
    (base : 0 ≤ v.cost N.last)
    (tree : ∀ g, Q g → Witness N (f g) (N.step (f g) v)) : False := by
  apply m.refute ls ne legal Q permitted rs w (fun r => (cost r).row (mult r))
    (fun r => mult r*(cost r).error) hd hs nw nz
  · intro r u p
    obtain ⟨a,b,c⟩ := valid r u p
    exact Form.valid b distinct c a
  change m.Pass Q (Model.bill (R:=R) (A:=A) I (rounded rs cost mult w d slack))
  rw [←matchRow]
  exact table m rate Q maps graded v first base tree

#print axioms Insertion.Score.Check.table_reject
end Check
end
end Insertion.Score
