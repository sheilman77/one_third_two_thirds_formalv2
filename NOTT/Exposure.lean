import NOTT.IdealMonotone

/- Exposure from the top. T(U) is the sum, over the extensions of U,
   of one plus the number of labels after the last strict predecessor
   of a. The extra unit counts the initial state. -/
namespace Insertion.Ideals
open Rank Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {U V H : α → Prop} {a b t : α}

variable {E T : (α → Prop) → Int}

noncomputable def step (R : α → α → Prop) (T : (α → Prop) → Int)
    (a : α) (H : α → Prop) (t : α) :=
  if Peak R H t ∧ ¬R t a then T (drop H t) else 0

structure Exposure (R : α → α → Prop) (A : List α) (a : α)
    (E T : (α → Prop) → Int) : Prop extends Counter R A E where
  nnTime : ∀ {U}, Below R U → 0 ≤ T U
  recurs : ∀ {U}, Below R U → T U=E U+tally A (step R T a U)

def Decrease (R : α → α → Prop) (E T : (α → Prop) → Int) (a : α) (U : α → Prop) :=
  ∀ b, Peak R U b → ¬R b a → E U*T (drop U b) ≤ E (drop U b)*T U

theorem mix {x y u v i j w : Int} (px : 0 < x) (pu : 0 ≤ u) (pv : 0 ≤ v)
    (pi : 0 ≤ i) (pj : 0 ≤ j) (r : x*u ≤ y*v)
    (s : x*j ≤ v*w) (q : u*j ≤ v*i) :
    y*(x*j)+x*(u*w) ≤ x*(x*i)+y*(v*w) := by
  by_cases z : v=0
  · subst v
    rw [Int.mul_zero] at r
    rw [Int.zero_mul] at s
    have b := Int.le_of_mul_le_mul_left (show x*u ≤ x*0 by rw [Int.mul_zero];exact r) px
    have c := Int.le_of_mul_le_mul_left (show x*j ≤ x*0 by rw [Int.mul_zero];exact s) px
    have := Int.mul_nonneg (Int.le_of_lt px) (Int.mul_nonneg (Int.le_of_lt px) pi)
    rw [show u=0 by omega,show j=0 by omega];simp only [Int.zero_mul,Int.mul_zero];omega
  have g := Int.add_nonneg
    (Int.mul_nonneg (show 0 ≤ y*v-x*u by omega) (show 0 ≤ v*w-x*j by omega))
    (Int.mul_nonneg (single x) (show 0 ≤ v*i-u*j by omega))
  rw [show (y*v-x*u)*(v*w-x*j)+x*x*(v*i-u*j)=
      v*(x*(x*i)+y*(v*w))-v*(y*(x*j)+x*(u*w)) by ipoly] at g
  apply Int.le_of_mul_le_mul_left _ (show 0<v by omega)
  omega

namespace Exposure
variable (c : Exposure R A a E T)
include c

theorem time_step (d : Below R U) (t : α) : 0 ≤ step R T a U t := by
  unfold step
  split
  · rename_i s;exact c.nnTime (below_drop d s.1)
  · omega

theorem row (d : Below R U) (p : Peak R U b) (b0 : ¬R b a)
    (ih : ∀ i, Peak R U i → Decrease R E T a (drop U i)) (t : α) :
    E U*(E (drop U b)*step R T a (drop U b) t) +
      E (drop U b)*(part E R U t*T (drop U b)) ≤
    E (drop U b)*(E (drop U b)*step R T a U t) +
      E U*(part E R (drop U b) t*T (drop U b)) := by
  have h := below_drop d p
  have q : 0 ≤ T (drop U b) := c.nnTime h
  by_cases e : t=b
  · subst t
    have k : ¬Peak R (drop U b) b := fun z => z.1.2 rfl
    simp only [step,k,p,b0,not_false_eq_true,and_self,if_true,false_and,if_false,removed,active p,
      Int.zero_mul,Int.mul_zero,Int.add_zero,Int.zero_add]
    omega
  apply mix (c.pos h) (c.toCounter.nn d t) (c.toCounter.nn h t)
    (c.time_step d t) (c.time_step h t) (c.toCounter.ratio d (c.toCounter.deletion d) p e)
  · unfold step
    split
    · rename_i f
      rw [active f.1]
      exact ih b p _ f.1 f.2
    rw [Int.mul_zero]
    exact Int.mul_nonneg (c.toCounter.nn h t) q
  · by_cases z : Peak R U t
    · have f := retain z e
      rw [active z,active f,step,step]
      by_cases y : R t a
      · simp [y]
      rw [if_pos ⟨f,y⟩,if_pos ⟨z,y⟩,commute U b t]
      exact ih t z _ (retain p (Ne.symm e)) b0
    rw [part,if_neg z,Int.zero_mul]
    exact Int.mul_nonneg (c.toCounter.nn h t) (c.time_step d t)

theorem induction_step (d : Below R U) (ih : ∀ i, Peak R U i → Decrease R E T a (drop U i)) :
    Decrease R E T a U := by
  intro b p n
  let X := drop U b
  have dx := below_drop d p
  have v : tally A (fun t => E U*(E X*step R T a X t)+E X*(part E R U t*T X)) ≤
      tally A (fun t => E X*(E X*step R T a U t)+E U*(part E R X t*T X)) :=
    Finite.mono (fun t _ => c.row d p n ih t)
  have rt : ∀ Y, tally A (fun t => part E R Y t*T X)=tally A (part E R Y)*T X := by
    intro Y
    rw [Int.mul_comm _ (T X),←scale]
    apply equal;intro t _;exact Int.mul_comm _ _
  rw [plus,scale,scale,scale,rt,plus,scale,scale,scale,rt,c.last d ⟨b,p.1⟩] at v
  have bnd := Int.mul_le_mul_of_nonneg_left
    (Int.mul_le_mul_of_nonneg_right (c.toCounter.budget dx) (c.nnTime dx)) (Int.le_of_lt (c.pos d))
  have q := Int.le_trans v (Int.add_le_add_left bnd _)
  have i : tally A (step R T a X)=T X-E X := by have := c.recurs dx;unfold X;omega
  have j : tally A (step R T a U)=T U-E U := by have := c.recurs d;omega
  rw [i,j] at q
  have b : 0 ≤ E X*(E X*(T U-E U))+E U*(E X*T X)-
      (E U*(E X*(T X-E X))+E X*(E U*T X)) := by unfold X at q ⊢;omega
  rw [show E X*(E X*(T U-E U))+E U*(E X*T X)-
      (E U*(E X*(T X-E X))+E X*(E U*T X))=E X*(E X*T U)-E X*(E U*T X) by ipoly] at b
  exact Int.le_of_mul_le_mul_left (show E X*(E U*T X) ≤ E X*(E X*T U) by omega) (c.pos dx)

theorem deletion (d : Below R U) : Decrease R E T a U := by
  suffices ∀ m : Nat, ∀ S, card A S=m → Below R S → Decrease R E T a S from this _ _ rfl d
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
    intro S r h
    apply c.induction_step h
    intro t p
    have := card_drop c.roster p.1
    exact ih (card A (drop S t)) (by omega) _ rfl (below_drop h p)

#print axioms Insertion.Ideals.Exposure.deletion
end Exposure
end Insertion.Ideals
