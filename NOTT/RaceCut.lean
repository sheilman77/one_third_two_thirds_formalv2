import NOTT.CutIndicator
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

structure Greatest (R : α → α → Prop) (a x : α) : Prop where
  edge : R a x
  all : ∀ v, R v x → v=a ∨ R v a

def RateAt (R : α → α → Prop) (A : List α) (K : Nat) (L : List (α → Int))
    (a b : α) (h d : Int) :=
  ∀ U, Cut R a b empty U →
    Available R (after a U) b ∧ h*remaining R A K L (after a U)≤
      d*remaining R A K L (drop (after a U) b)

def precede (L : List (α → Int)) (a b : α) :=
  tally L (fun f => if f a<f b then 1 else 0)

theorem ready_greatest (o : Strict R) (s : Cut R a b empty U) (p : Greatest R a x) :
    Available R (after a U) x := by
  refine ⟨⟨fun z => s.pivot (s.ideal _ _ z p.edge),
    fun e => o.irrefl _ (e ▸ p.edge)⟩,?_⟩
  intro i v h
  rcases p.all _ h with t|t
  · exact v.2 t
  exact v.1 (s.ready _ t)

theorem preceding (L : List (α → Int)) (a b : α) :
    collect L a b empty (fun _ => 1)=precede L a b := by
  apply equal
  intro f _
  simp only [selected,show Ideals.Sub empty (past a f) from fun _ h => False.elim h,and_true]

variable (w : World R A K L)
include w

theorem by_cut (e : a≠b) (p : Greatest R a x) :
    precede L x b=sum A R a b empty (number R A L) (race R A K L x b) := by
  have t : precede L x b=collect L a b empty (fun f => if f x<f b then 1 else 0) := by
    apply equal
    intro f v
    have := ((w.lists.exactList _).mp v).respects p.edge
    simp only [selected,show Ideals.Sub empty (past a f) from fun _ h => False.elim h,and_true]
    split <;> split <;> omega
  rw [t,separate w e _ _ (fun _ _ => 1) (fun _ f => if f b<f x then 1 else 0)]
  · simp only [const,Int.mul_one];rfl
  intro U h f _ g _
  have k := (ready_greatest w.strict h p).1
  rw [Int.one_mul,glue,if_neg k.1,if_neg k.2,glue,if_neg h.later,if_neg (Ne.symm e)]
  split <;> split <;> omega

theorem just_after (e : a≠b) (p : Greatest R a x) :
    collect L a b empty (next a x)=sum A R a b empty (number R A L)
      (fun U => remaining R A K L (drop U x)) := by
  rw [separate w e _ _ (fun _ _ => 1) (fun U q => finish A U q x)]
  · apply equal
    intro U _
    by_cases z : Cut R a b empty U
    · have v := ready_greatest w.strict z p
      rw [mass,mass,if_pos z,if_pos z,const,Int.mul_one,
        w.dual_world.count_last z.residual,active (show Peak (rev R) (after a U) x from v)]
      rfl
    rw [mass,mass,if_neg z,if_neg z]
  intro U z f _ g _
  have v := (ready_greatest w.strict z p).1
  have q : Cut R a x empty U := ⟨z.ideal,z.pivot,z.ready,v.1,z.extra⟩
  rw [Int.one_mul,next_eq w (Ne.symm v.2) q]

variable {c d : Int}
theorem cut_rate (e : a≠b) (n : x≠b) (p : Greatest R a x)
    (l : 0≤d) (s : RateAt R A K L a b c d) :
    c*precede L x b≤d*collect L a b empty (next a x) := by
  rw [by_cut w e p,just_after w e p,sum,sum,←scale,←scale]
  apply Finite.mono
  intro U _
  rw [mass,mass]
  split
  · rename_i z
    obtain ⟨q,r⟩ := s U z
    rw [Int.mul_left_comm,Int.mul_left_comm d]
    exact Int.mul_le_mul_of_nonneg_left
      (race_upper w z.residual (ready_greatest w.strict z p) q n l r)
      (Int.le_of_lt (w.pos z.ideal))
  simp

#print axioms Insertion.Cuts.cut_rate
end
end Insertion.Cuts
