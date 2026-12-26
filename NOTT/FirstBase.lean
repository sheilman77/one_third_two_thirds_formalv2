import NOTT.LateMin
import NOTT.Survival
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

namespace Scene
variable (s : Scene d r)

def opening (i : Nat) := remaining s.R s.A s.K s.L (skip (s.g i))
theorem first_pair (p : ExactlyTwo d r) :
    s.N=s.opening 0+s.opening 1 ∧ 10000*s.opening 1≤3337*s.N ∧ 6663*s.N≤10000*s.opening 0 := by
  obtain ⟨a,b,v⟩ := s.two_min p
  have l : 1<s.K := by have := s.plenty;omega
  have m := s.distinct (by decide : 0<1) l
  have e := (options s.world everything (avail a trivial) (avail b trivial) m).2
    (fun x u => v x (fun i => u.2 i trivial))
  have t := before_cap s.world (above everything (avail b trivial))
    ⟨trivial,m⟩ (fun h => h.2 rfl) (s.rare (by decide : 0<1) l)
  have g : remaining s.R s.A s.K s.L full=s.N := s.world.initial
  rw [g] at e
  change s.N=s.opening 0+s.opening 1 at e
  change 10000*s.opening 1≤3337*s.N at t
  exact ⟨e,t,by omega⟩

theorem miss_first (p : ExactlyTwo d r) (k : Nat) :
    (10000:Int)^k*tally s.L (fun f => if (↑k:Int)≤f (s.g 0) then 1 else 0)≤
    (3337:Int)^k*s.N := by
  have b := (s.first_pair p).2.2
  have g : remaining s.R s.A s.K s.L full=s.N := s.world.initial
  have q := Cuts.geometric s.world k (c:=3337) (d:=10000) (by decide) (by decide)
    everything (avail (s.two_min p).1 trivial) (by rw [g];exact b)
  rw [Cuts.tail_full s.world,g] at q
  exact q

theorem any_pred (p : ExactlyTwo d r) (u : 2≤i) (t : i<s.K) :
    ∃ x, s.R x (s.g i) := by
  apply Classical.byContradiction
  intro no
  have q := (s.two_min p).2.2 (s.g i) (fun a h => no ⟨a,h⟩)
  rcases q with h|h
  · exact s.distinct (by omega : 0<i) t h.symm
  exact s.distinct (by omega : 1<i) t h.symm

theorem nonmin_floor (p : ExactlyTwo d r) (u : 2≤i) (t : i<s.K)
    {f : s.α → Int} (v : f ∈ s.L) : 1≤f (s.g i) := by
  obtain ⟨x,h⟩ := s.any_pred p u t
  have e := (s.world.lists.exactList _).mp v
  have := e.bound x
  have := e.respects h
  omega

theorem split_pred (p : ExactlyTwo d r) (u : 2≤i) (t : i<s.K)
    (h : ¬s.R (s.g 0) (s.g i)) :
    Sole s.R (s.g 1) (s.g i) ∨ ∃ k, 2≤k ∧ k<i ∧ s.R (s.g k) (s.g i) := by
  apply or_iff_not_imp_right.mpr
  intro no
  have a : ∀ x, s.R x (s.g i) → x=s.g 1 := by
    intro x hx
    obtain ⟨j,w,rfl⟩ := s.prof.cover x
    have q := Tree.increasing s.prof w hx
    by_cases l : 2≤j
    · exact False.elim (no ⟨j,l,q,hx⟩)
    rcases (show j=0 ∨ j=1 by omega) with rfl|rfl
    · exact False.elim (h hx)
    rfl
  obtain ⟨x,b⟩ := s.any_pred p u t
  exact fun y => ⟨a _,fun e => (e.trans (a _ b).symm).symm ▸ b⟩

theorem earliest_last (u : Sole s.R (s.g i) (s.g j)) : s.last j=s.H i := by
  have w := wait_sole s.world u
  unfold last Scene.H Scene.wait
  omega

theorem first_unfinished (u : Sole s.R (s.g 0) (s.g j))
    (v : s.g 0≠s.g i) :
    s.missed i j=tally s.L (fun f => if f (s.g i)<f (s.g 0) then 1 else 0) := by
  apply equal
  intro f h
  have a := (s.world.lists.exactList _).mp h
  have n : f (s.g 0)≠f (s.g i) := fun e => v (a.unique e)
  have e : Ideals.Sub (preds s.R (s.g j)) (Cuts.past (s.g i) f) ↔ f (s.g 0)<f (s.g i) :=
    ⟨fun h => h _ ((u _).mpr rfl),fun h t g => by rw [(u _).mp g];exact h⟩
  simp only [e]
  split <;> split <;> omega

theorem child_miss (p : ExactlyTwo d r) (u : Sole s.R (s.g 0) (s.g j))
    (l : 2≤i) (t : i<s.K) :
    100000*s.missed i j≤11136*s.N ∧
    (¬Sole s.R (s.g 1) (s.g i) → 100000*s.missed i j≤3716*s.N) := by
  by_cases h : s.R (s.g 0) (s.g i)
  · have e := s.no_missed (i:=i) (j:=j) (fun x a => (show x=s.g 0 from (u x).mp a).symm ▸ h)
    have := s.positive
    omega
  have n := s.distinct (by omega : 0<i) t
  have f : ∀ k : Nat, (∀ g ∈ s.L, ↑k≤g (s.g i)) →
      (10000:Int)^(k+1)*s.missed i j≤(3337:Int)^(k+1)*s.N := by
    intro k a
    apply Int.le_trans _ (s.miss_first p (k+1))
    apply Int.mul_le_mul_of_nonneg_left _ (Int.pow_nonneg (by decide))
    rw [s.first_unfinished u n]
    apply Finite.mono
    intro g v
    have := a g v
    split <;> split <;> omega
  have q := f 1 (fun _ a => s.nonmin_floor p l t a)
  have := s.positive
  constructor
  · change 100000000*s.missed i j≤11135569*s.N at q
    omega
  intro e
  obtain ⟨k,w,b,r⟩ := (s.split_pred p l t h).resolve_left e
  have z := f 2 (by
    intro g v
    have a := s.nonmin_floor p w (by omega) v
    have c := ((s.world.lists.exactList _).mp v).respects r
    omega)
  change 1000000000000*s.missed i j≤37159393753*s.N at z
  omega

#print axioms Insertion.Rows.Scene.child_miss
end Scene
end
end Insertion.Rows
