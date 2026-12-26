import NOTT.SingleSum

/- Equation (insert), in integer counts. J counts allowed slots, W counts
   the sum of waits, and M counts the earliest-position event. -/
namespace Insertion.Rank.One
open Finite Placement
set_option autoImplicit false
set_option maxHeartbeats 6000000

variable {α : Type} {R : α → α → Prop} {N : Int} {x : α}
variable {e : Rest x → Int} {L : List (α → Int)} {E : List (Rest x → Int)}

noncomputable def J (x : α) (L : List (α → Int)) (e : Rest x → Int) :=
  part L (remove x) (fun _ => 1) e

noncomputable def W (R : α → α → Prop) (L : List (α → Int)) (x : α) :=
  tally L (fun f => wait R f x)

noncomputable def M (R : α → α → Prop) (L : List (α → Int)) (x : α) :=
  tally L (fun f => early (wait R f x))

theorem J_eq (ord : Strict R) (ls : Enumerates R (N+1) L)
    (g : Listing (induced R x) N e) (X : Slots R N e) :
    J x L e = ↑(count X) := by
  unfold J
  rw [identity ord ls g X,const,Int.mul_one]
  simp [fiber]

theorem card (ls : Enumerates R (N+1) L) (ds : Enumerates (induced R x) N E) :
    (↑L.length:Int) = tally E (J x L) := by
  have p := partition L ds.unique (remove x)
    (fun f hf => (ds.exactList _).mpr (remove_listing x ((ls.exactList _).mp hf))) (fun _ => 1)
  rw [const,Int.mul_one] at p
  exact p

theorem mass (ord : Strict R) (ls : Enumerates R (N+1) L)
    (ds : Enumerates (induced R x) N E) : M R L x = ↑E.length := by
  unfold M
  rw [assemble ord ls ds _ (fun _ => 1),const,Int.mul_one]
  intro e _ X
  rw [evaluate X _ (fun i => early (i+1)),one_mass (count_pos X)]
  intro a ha
  rw [(times ord X ha).1]

theorem wait_row (ord : Strict R) (X : Slots R N e) :
    2*tally (fiber X) (fun f => wait R f x) = ↑(count X)*(↑(count X)+1) := by
  rw [evaluate X _ (fun i => i+1),sum_raw]
  exact fun a h => (times ord X h).1

theorem first_row (ord : Strict R) (X : Slots R N e) :
    2*tally (fiber X) (fun f => first R (N+1) f x-f x) = ↑(count X)*(↑(count X)+1) := by
  rw [evaluate X _ (fun i => ↑(count X)+1-(i+1))]
  · rw [sum_sub (fun _ => ↑(count X)+1) (fun i => i+1),sum_const]
    have z := sum_raw (count X)
    omega
  · intro a h
    rw [(times ord X h).2,at_x,count_val]
    omega

theorem mean_wait (ord : Strict R) (ls : Enumerates R (N+1) L)
    (ds : Enumerates (induced R x) N E) :
    2*W R L x = ↑L.length+tally E (fun e => J x L e * J x L e) := by
  unfold W
  rw [← scale, card ls ds, ← plus]
  apply assemble ord ls ds
  intro e g X
  rw [scale,wait_row ord X,J_eq ord ls g X]
  ipoly

theorem mean_first (ord : Strict R) (ls : Enumerates R (N+1) L) (x : α) :
    W R L x = tally L (fun f => first R (N+1) f x-f x) := by
  obtain ⟨E,d⟩ := erased ord ls x
  have t : 2*tally L (fun f => first R (N+1) f x-f x) =
      ↑L.length+tally E (fun e => J x L e * J x L e) := by
    rw [← scale,card ls d,← plus]
    apply assemble ord ls d
    intro e g X
    rw [scale,first_row ord X,J_eq ord ls g X]
    ipoly
  have u := mean_wait ord ls d
  omega

/-- Equivalently 2*w ≥ 1+1/a after dividing by the extension count
    and the count of earliest placements, when both are positive. -/
theorem reciprocal (ord : Strict R) (ls : Enumerates R (N+1) L) (x : α) :
    (↑L.length:Int)*↑L.length ≤ M R L x*(2*W R L x-↑L.length) := by
  obtain ⟨E,d⟩ := erased ord ls x
  have q := cauchy E (J x L)
  rw [← card ls d] at q
  rw [mass ord ls d,mean_wait ord ls d,show (↑L.length:Int)+tally E
    (fun e => J x L e * J x L e) - ↑L.length = tally E (fun e => J x L e * J x L e) by omega]
  exact q

theorem mass_pos (ord : Strict R) (ls : Enumerates R (N+1) L) (x : α)
    (ne : L ≠ []) : 0 < M R L x := by
  obtain ⟨E,d⟩ := erased ord ls x
  rw [mass ord ls d]
  have t := card ls d
  by_cases e : E = []
  · subst E
    rw [nil] at t
    have p : L.length ≠ 0 := fun v => ne (List.length_eq_zero_iff.mp v)
    omega
  have g : E.length ≠ 0 := fun v => e (List.length_eq_zero_iff.mp v)
  omega

theorem at_least_one (ord : Strict R) (ls : Enumerates R (N+1) L) (x : α) :
    (↑L.length:Int) ≤ W R L x := by
  have u : tally L (fun _ => 1) ≤ W R L x := by
    unfold W
    apply mono
    intro f hf
    have g := (ls.exactList _).mp hf
    let X : Slots R N (remove x f) :=
      window ord (ι:=Subtype.val) (remove_listing x g) x
    have t := allowed_remove x g X
    have w := (times ord X t).1
    rw [show insert x (remove x f) (f x) = f from funext (insert_remove x g)] at w
    have v := t.1
    change 1 ≤ wait R f x
    omega
  rwa [const,Int.mul_one] at u

#print axioms Insertion.Rank.One.mass
#print axioms Insertion.Rank.One.mean_first
#print axioms Insertion.Rank.One.reciprocal
end Insertion.Rank.One
