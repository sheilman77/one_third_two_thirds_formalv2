import NOTT.WingRace
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Cuts
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α} {U V H J : α → Prop}
variable {x y a b : α} {K : Nat} {L : List (α → Int)}

open Ranked (rev dual)
variable {t : α} {m : Nat}

variable (w : World R A K L)
include w

theorem tail_two (e : Below (rev R) H) (p : Available R H y)
    (h : 3326*remaining R A K L H≤6674*remaining R A K L (drop H y))
    (x1 : H x) (u : H a) (i : R a x) :
    6674^2*race R A K L x y H≤3348^2*remaining R A K L H := by
  apply Int.le_trans _ (geometric w 2 (c:=3348) (d:=6674) (by decide) (by decide) e p h)
  apply Int.mul_le_mul_of_nonneg_left _ (by decide)
  apply Finite.mono
  intro f l
  have v := ((w.dual_world.book e).lists _).mp l
  have t := v.order _ _ x1 u i
  have b := v.inRange _ u
  rw [rankTime]
  split <;> split <;> omega

theorem tail_three (e : Below (rev R) H) (p : Available R H y)
    (h : 3326*remaining R A K L H≤6674*remaining R A K L (drop H y))
    (x1 : H x) (u : H a) (v : H b) (i : R a x) (j : R b x) (n : a≠b) :
    6674^3*race R A K L x y H≤3348^3*remaining R A K L H := by
  apply Int.le_trans _ (geometric w 3 (c:=3348) (d:=6674) (by decide) (by decide) e p h)
  apply Int.mul_le_mul_of_nonneg_left _ (by decide)
  apply Finite.mono
  intro f l
  have z := ((w.dual_world.book e).lists _).mp l
  have := z.order _ _ x1 u i
  have := z.order _ _ x1 v j
  have := z.inRange _ u
  have := z.inRange _ v
  have h : f a≠f b := fun r => n (z.inject _ _ u v r)
  rw [rankTime]
  split <;> split <;> omega

#print axioms Insertion.Cuts.tail_three
end
end Insertion.Cuts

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

theorem missed_wing (e : s.digitAt j=wing k) (a : s.R (s.g 0) (s.g i)) (n : s.g k≠s.g i) :
    s.missed i j=Cuts.precede s.L (s.g i) (s.g k) := by
  apply equal;intro f t
  have p := (s.world.lists.exactList _).mp t
  have b := p.respects a
  have d : f (s.g k)≠f (s.g i) := fun h => n (p.unique h)
  have g : Ideals.Sub (preds s.R (s.g j)) (Cuts.past (s.g i) f) ↔ f (s.g k)<f (s.g i) := by
    refine ⟨fun h => h _ ((s.wing_pred e _).mpr (Or.inr rfl)),?_⟩
    intro h x v
    rcases (s.wing_pred e x).mp v with rfl|rfl
    · exact b
    exact h
  simp only [g];split <;> split <;> omega

theorem missed_races (v : r=7) (l : 3≤i) (w : i<s.K) :
    let F := fun b c => Cuts.race s.R s.A s.K s.L (s.g i) (s.g b) (s.onPair c)
    (s.digitAt j=5 → s.missed i j=2*F 2 1) ∧
    (s.digitAt j=3 → s.missed i j=F 1 2) := by
  have z := s.outside_three l w
  have q := (s.triad v).competitors s.world z
    (Tree.forbid s.prof s.world (by have := s.many;omega) (s.valid_seven v).2)
  dsimp -failIfUnchanged only at q ⊢
  have a := s.root_one v l w
  constructor
  · intro e
    rw [s.missed_wing (k:=2) e a (Ne.symm z.2)]
    exact (Cuts.race_full s.world _ _).symm.trans q.1
  intro e
  rw [s.missed_wing (k:=1) e a (Ne.symm z.1.2)]
  exact (Cuts.race_full s.world _ _).symm.trans q.2

#print axioms Insertion.Rows.Scene.missed_races
end Scene
end
end Insertion.Rows
