import NOTT.CutTally
set_option backward.isDefEq.respectTransparency false
/- Identification of the four moments. Positions of labels start at zero,
   and bottom already denotes a one-based last predecessor rank. -/
namespace Insertion.Cuts
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α} {U V H J : α → Prop}
variable {x y a b : α} {K : Nat} {L : List (α → Int)}

open Ranked (rev)
variable {D : α → Prop} {E F G T : Weight α}

open Ranked (dual)

def dist (x y : α) (f : α → Int) := f y-f x
def next (x y : α) (f : α → Int) : Int := if f y=f x+1 then 1 else 0
def gap (R : α → α → Prop) (x a : α) (f : α → Int) := f x+1-bottom R f a

theorem gap_eq {p q : α → Int} (c : Cut R x y (preds R a) U) (e : Word R A U p) :
    gap R x a (glue A K x U p q) = time R A U a p := by
  have t := (lower_word e a).1
  have h : Lower R id (glue A K x U p q) a (bottom R p a) := by
    refine ⟨t.floor,?_,?_⟩
    · intro i v
      rw [glue,if_pos (c.extra i v)]
      exact t.bounds i v
    rcases t.hit with l|⟨i,d,r⟩
    · exact Or.inl l
    exact Or.inr ⟨i,d,by rw [glue,if_pos (c.extra i d),r]⟩
  rw [gap,h.eq,glue,if_neg c.pivot,if_pos rfl,time]

variable (w : World R A K L) (ne : x≠y)
include w ne

theorem distance_eq {p q : α → Int} (c : Cut R x y D U) :
    dist x y (glue A K x U p q) = rankTime A (after x U) y q := by
  have z := size_after w.roster w.size c.pivot
  rw [dist,glue,if_neg c.later,if_neg (Ne.symm ne),glue,if_neg c.pivot,if_pos rfl,rankTime]
  omega

theorem next_eq {p q : α → Int} (c : Cut R x y D U) :
    next x y (glue A K x U p q) = finish A (after x U) q y := by
  have z := size_after w.roster w.size c.pivot
  rw [next,glue,if_neg c.later,if_neg (Ne.symm ne),glue,if_neg c.pivot,
      if_pos rfl,finish]
  simp only [and_iff_right (c.has ne)]
  split <;> split <;> omega

theorem counts (D : α → Prop) :
    collect L x y D (fun _ => 1)=sum A R x y D (number R A L) (remaining R A K L) := by
  rw [separate w ne D _ (fun _ _ => 1) (fun _ _ => 1) (by intros;rfl)]
  simp only [const,Int.mul_one]
  rfl

theorem distal (D : α → Prop) :
    collect L x y D (dist x y)=sum A R x y D (number R A L) (ranks (rev R) A (dual K L) y) := by
  rw [separate w ne D _ (fun _ _ => 1) (fun U => rankTime A U y)
    (fun _ c _ _ _ _ => by rw [Int.one_mul,distance_eq w ne c])]
  simp only [const,Int.mul_one]
  rfl

theorem prior (a : α) :
    collect L x y (preds R a) (gap R x a)=
    sum A R x y (preds R a) (Ideals.times R A L a) (remaining R A K L) := by
  rw [separate w ne _ _ (fun U => time R A U a) (fun _ _ => 1)
    (fun _ c _ d _ _ => by rw [Int.mul_one,gap_eq c d])]
  simp only [const,Int.mul_one]
  rfl

theorem adjacency (D : α → Prop) :
    collect L x y D (next x y)=sum A R x y D (number R A L) (first R (remaining R A K L) y) := by
  rw [separate w ne D _ (fun _ _ => 1) (fun V q => finish A V q y)
    (fun _ c _ _ _ _ => by rw [Int.one_mul,next_eq w ne c])]
  apply equal
  intro U _
  by_cases h : Cut R x y D U
  · rw [mass,mass,if_pos h,if_pos h,const,Int.mul_one,
        w.dual_world.count_last h.residual]
    rfl
  rw [mass,mass,if_neg h,if_neg h]

theorem mixed (a : α) :
    collect L x y (preds R a) (fun f => gap R x a f*next x y f)=
    sum A R x y (preds R a) (Ideals.times R A L a) (first R (remaining R A K L) y) := by
  rw [separate w ne _ _ (fun U => time R A U a) (fun V q => finish A V q y)
    (fun _ c _ d _ _ => by rw [gap_eq c d,next_eq w ne c])]
  apply equal
  intro U _
  by_cases h : Cut R x y (preds R a) U
  · rw [mass,mass,if_pos h,if_pos h,w.dual_world.count_last h.residual]
    rfl
  rw [mass,mass,if_neg h,if_neg h]

theorem before_after (a : α) :
    collect L x y (preds R a) (gap R x a) * collect L x y (preds R a) (next x y) ≤
    collect L x y (preds R a) (fun _ => 1) *
      collect L x y (preds R a) (fun f => gap R x a f*next x y f) := by
  rw [prior w ne,adjacency w ne,counts w ne,mixed w ne]
  exact near w.counter w.dual_world.counter ne (left_time w a)

theorem condition (D : α → Prop) :
    collect L x y D (dist x y) * collect L x y empty (fun _ => 1) ≤
    collect L x y empty (dist x y) * collect L x y D (fun _ => 1) := by
  rw [distal w ne,counts w ne,distal w ne,counts w ne]
  exact late w.counter w.dual_world.counter ne (right_time w y) D

#print axioms Insertion.Cuts.before_after
#print axioms Insertion.Cuts.condition
end
end Insertion.Cuts
