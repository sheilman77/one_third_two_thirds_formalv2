import NOTT.CutLaw
set_option backward.isDefEq.respectTransparency false

/- Positive association of a left-hand waiting time with taking y
   immediately after x. Also a comparison of right-hand times when
   one imposes extra prerequisites on the left. -/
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


theorem exchange {p q a b c d i j : Int} (u : 0≤p) (v : 0≤a) (w : 0≤d) (s : 0≤j)
    (l : p*a≤c*i) (r : q*b≤d*j) :
    (p*q)*(a*b) ≤ (c*d)*(i*j) := by
  rw [show p*q*(a*b)=p*a*(q*b) by ipoly,show c*d*(i*j)=c*i*(d*j) by ipoly]
  exact times (Int.mul_nonneg u v) (Int.mul_nonneg w s) l r

theorem choice_cross (c : Counter R A E) (u : Below R U) (v : Below R V)
    (r : U a) (s : V a) :
    E U * Ideals.part E R V a ≤ E (join U V)*Ideals.part E R (meet U V) a := by
  have t := down_meet u v
  have n := c.nn t a
  have l := c.monotone v t (fun _ e => e.2) (show meet U V a from ⟨r,s⟩)
  apply Int.le_of_mul_le_mul_left _ (c.pos t)
  have h := Int.mul_le_mul_of_nonneg_left l (Int.le_of_lt (c.pos u))
  rw [Int.mul_left_comm (E U) (E (meet U V)),←Int.mul_assoc (E U) (E V)] at h
  apply Int.le_trans h
  rw [←Int.mul_assoc (E (meet U V))]
  exact Int.mul_le_mul_of_nonneg_right (lattice c u v) n

def Timed (R : α → α → Prop) (D : α → Prop) (E T : Weight α) : Prop :=
  (∀ U, Below R U → Ideals.Sub D U → 0≤T U) ∧
  (∀ U V, Below R U → Below R V → Ideals.Sub D U → Ideals.Sub U V →
     T U * E V ≤ T V * E U)

def first (R : α → α → Prop) (F : Weight α) (y : α) :=
  fun B => Ideals.part F (rev R) B y

variable (e : Counter R A E) (f : Counter (rev R) A F) (ne : x≠y)
include e f ne

theorem near (h : Timed R D E T) :
    sum A R x y D T F * sum A R x y D E (first R F y) ≤
    sum A R x y D E F * sum A R x y D T (first R F y) := by
  have nn1 : ∀ U, Cut R x y D U → 0≤E U := fun _ a => Int.le_of_lt (e.pos a.ideal)
  have nn2 : ∀ U, Cut R x y D U → 0≤F (after x U) := fun _ a => Int.le_of_lt (f.pos a.residual)
  have nn3 : ∀ U, Cut R x y D U → 0≤T U := fun _ a => h.1 _ a.ideal a.extra
  have nn4 : ∀ U, Cut R x y D U → 0≤first R F y (after x U) := fun _ a => f.nn a.residual y
  apply four e.roster.unique (fun a _ =>
    ⟨nn nn3 nn2 a,nn nn1 nn4 a,nn nn1 nn2 a,nn nn3 nn4 a⟩)
  intro U _ V _
  have p := Int.mul_nonneg (nn nn1 nn2 (meet U V)) (nn nn3 nn4 (join U V))
  by_cases b : Cut R x y D U
  · by_cases c : Cut R x y D V
    · simp only [mass,if_pos b,if_pos c,if_pos (b.lower c),if_pos (b.upper c)]
      apply exchange (nn3 _ b) (nn1 _ c) (nn2 _ (b.lower c)) (nn4 _ (b.upper c))
      · exact shifted e b.ideal c.ideal (nn3 _ (b.upper c))
          (h.2 _ _ b.ideal (b.upper c).ideal b.extra (fun _ a => Or.inl a))
      rw [flip_upper,flip_lower]
      exact choice_cross f b.residual c.residual (b.has ne) (c.has ne)
    simpa only [mass,if_neg c,Int.mul_zero] using p
  simpa only [mass,if_neg b,Int.zero_mul] using p

theorem late (h : Timed (rev R) (fun a => a=y) F T) (D : α → Prop) :
    sum A R x y D E T * sum A R x y empty E F ≤
    sum A R x y empty E T * sum A R x y D E F := by
  have nn1 : ∀ {B : α → Prop} U, Cut R x y B U → 0≤E U := fun _ a => Int.le_of_lt (e.pos a.ideal)
  have nn2 : ∀ {B : α → Prop} U, Cut R x y B U → 0≤F (after x U) :=
    fun _ a => Int.le_of_lt (f.pos a.residual)
  have nn3 : ∀ {B : α → Prop} U, Cut R x y B U → 0≤T (after x U) :=
    fun _ a => h.1 _ a.residual (by rintro _ rfl;exact a.has ne)
  apply four e.roster.unique (fun a _ =>
    ⟨nn nn1 nn3 a,nn nn1 nn2 a,nn nn1 nn3 a,nn nn1 nn2 a⟩)
  intro U _ V _
  have p := Int.mul_nonneg (nn (D:=empty) nn1 nn3 (meet U V)) (nn (D:=D) nn1 nn2 (join U V))
  by_cases b : Cut R x y D U
  · by_cases c : Cut R x y empty V
    · have l := b.plain.lower c
      have r := (b.plain.upper c).require (D:=D) (fun i d => Or.inl (b.extra i d))
      simp only [mass,if_pos b,if_pos c,if_pos l,if_pos r]
      apply exchange (nn1 _ b) (nn1 _ c) (nn3 _ l) (nn2 _ r) (lattice e b.ideal c.ideal)
      have n := nn3 _ l
      rw [flip_lower] at n
      rw [flip_lower,flip_upper]
      have z := shifted f b.residual c.residual n (h.2 _ _ b.residual
        (down_join b.residual c.residual) (by rintro _ rfl;exact b.has ne)
        (fun _ a => Or.inl a))
      rw [Int.mul_comm (T (join _ _))]
      exact z
    simpa only [mass,if_neg c,Int.mul_zero] using p
  simpa only [mass,if_neg b,Int.zero_mul] using p

#print axioms Insertion.Cuts.near
#print axioms Insertion.Cuts.late
end
end Insertion.Cuts
