import NOTT.SharpTable
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Rows
open Rank Rank.One Finite Ideals Classical Tree Certificate
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 12000000
variable {d : List Nat} {r n i j k z : Nat}

open Delay
open Ledger.Geometry
variable {D m b c t h F : Int} {u v : Nat}

open Opening

def StrongChild (d : List Nat) :=
  d.length=9 ∧ ∀ i, 2≤i → i<9 → (d.getD i 0).testBit 0=true

namespace Scene
variable (s : Scene d r)

theorem as_bottom (i : Nat) :
    s.last i=tally s.L (fun f => bottom s.R f (s.g i)) := by
  unfold Scene.last Scene.wait Scene.H Scene.N mean W
  have t : (s.L.length:Int)=tally s.L (fun _ => 1) := by rw [const,Int.mul_one]
  rw [t,←plus,←minus]
  apply equal
  intro f _
  unfold Rank.wait;omega

theorem lower (i : Nat) {f : s.α → Int} (h : f ∈ s.L) :
    Lower s.R id f (s.g i) (bottom s.R f (s.g i)) := by
  have l := (window s.world.strict (ι:=id) ((s.world.lists.exactList _).mp h) (s.g i)).lower
  rw [l.eq];exact l

theorem at_most_pair {x y : Nat} (q : ∀ a, s.R a (s.g i) → a=s.g x ∨ a=s.g y) :
    s.last i≤s.H x+s.H y-s.N := by
  rw [s.as_bottom]
  have h : s.H x+s.H y-s.N=tally s.L (fun f => f (s.g x)+f (s.g y)+1) := by
    rw [plus,plus,const]
    unfold Scene.H mean Scene.N;omega
  rw [h]
  apply Finite.mono
  intro f v
  have d := (s.world.lists.exactList _).mp v
  have a := d.bound (s.g x)
  have b := d.bound (s.g y)
  rcases (s.lower i v).hit with e|⟨t,r,e⟩
  · omega
  rcases q t r with rfl|rfl <;> omega

theorem clean (p : ExactlyTwo d r) (g : StrongChild d)
    (z : ∀ k, 9≤k → k<j → ¬Sole s.R (s.g 1) (s.g k)) (w : j<s.K)
    (u : 2≤i) (t : i<j) : s.R (s.g 0) (s.g i) := by
  induction i using Nat.strongRecOn with
  | ind i ih =>
    by_cases a : i<9
    · have e := g.2 i u a
      rw [s.letter (by have := g.1;omega)] at e
      exact (digit_bit.mp e).2
    apply Classical.byContradiction
    intro h
    obtain ⟨k,l,b,q⟩ := (s.split_pred p u (by omega) h).resolve_left (z i (by omega) t)
    exact h (s.world.strict.trans (ih k b l (by omega)) q)

theorem child_clean (p : ExactlyTwo d r) (g : StrongChild d)
    (z : ∀ k, 9≤k → k<j → ¬Sole s.R (s.g 1) (s.g k)) (w : j<s.K)
    (e : Sole s.R (s.g 0) (s.g j)) (l : 2≤i) (t : i<j) :
    s.missed i j=0 ∧ (1≤s.block i j ∨ 1000000*s.last i≤3861000*s.N) := by
  have a := s.clean p g z w l t
  refine ⟨s.no_missed (fun x r => (show x=s.g 0 from (e x).mp r).symm ▸ a),?_⟩
  apply or_iff_not_imp_left.mpr
  intro no
  have b : ∀ x, s.R x (s.g i) → x=s.g 0 ∨ x=s.g 1 := by
    intro x v
    obtain ⟨k,y,rfl⟩ := s.prof.cover x
    have q := Tree.increasing s.prof y v
    by_cases f : 2≤k
    · have h := s.clean p g z w f (by omega)
      exact False.elim (no (s.extra v (fun x r => (show x=s.g 0 from (e x).mp r).symm ▸ h)))
    rcases (show k=0 ∨ k=1 by omega) with rfl|rfl <;> simp
  have := s.at_most_pair b
  have := s.first_max p
  have := s.second_ub
  have := s.positive
  omega

#print axioms Insertion.Rows.Scene.child_clean
end Scene
end
end Insertion.Rows
