import NOTT.Alternatives
set_option backward.isDefEq.respectTransparency false

/- After both alternatives have been taken, the two groups of points
   previously available on just one side have a combined probability
   at most one. All arithmetic is in unnormalized counts. -/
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

variable {E : Weight α}
open Opening (above)

theorem competing (v : Counter R A E) (h : Below R H) (p : Peak R H a) (q : Peak R H b)
    (e : a≠b) (z : ∀ i, drop (drop H a) b i → R i a ∨ R i b) :
    E (drop H a)*E (drop H b)≤E (drop (drop H a) b)*(E (drop H a)+E (drop H b)) := by
  let X := drop H a
  let Y := drop H b
  let F := drop X b
  let u := E X
  let t := E Y
  let k := E F
  let G := Ideals.part E R
  have x := below_drop h p
  have y := below_drop h q
  have b1 : Peak R X b := retain q (Ne.symm e)
  have a1 : Peak R Y a := retain p e
  have f : Below R F := below_drop x b1
  have un : 0<u := v.pos x
  have tn : 0<t := v.pos y
  have kn : 0<k := v.pos f
  have sy : drop Y a=F := commute H b a
  have r : k*(t*tally A (G X)+u*tally A (G Y))≤
      u*t*tally A (G F)+k*(t*k+u*k) := by
    have pick1 : ∀ c, k=tally A (fun i => if i=c then k else 0) := by
      intro c;rw [pick v.roster.unique,if_pos (v.roster.covers c)]
    have s : t*k+u*k=t*tally A (fun i => if i=b then k else 0)+
        u*tally A (fun i => if i=a then k else 0) := by rw [←pick1,←pick1]
    rw [s,←scale,←scale,←scale,←scale,←scale,←plus,←plus,←scale,←scale,←plus]
    apply Finite.mono
    intro i _
    have nn : 0≤u*t*G F i := Int.mul_nonneg (Int.le_of_lt (Int.mul_pos un tn)) (v.nn f i)
    by_cases ib : i=b
    · subst i
      rw [if_pos rfl,if_neg (Ne.symm e),show G X b=k from active b1,
        show G Y b=0 from removed _ _ _ _]
      omega
    by_cases ia : i=a
    · subst i
      have q1 : G Y a=k := by rw [show G Y a=E (drop Y a) from active a1,sy]
      rw [if_pos rfl,if_neg ib,q1,show G X a=0 from removed _ _ _ _]
      omega
    rw [if_neg ia,if_neg ib,Int.mul_zero,Int.mul_zero,Int.add_zero,Int.mul_zero,Int.add_zero]
    by_cases r : H i
    · have j : F i := ⟨⟨r,ia⟩,ib⟩
      rcases z i j with d|d
      · have s0 : G Y i=0 := if_neg (fun w => w.2 _ a1.1 d)
        have l : k*G X i≤u*G F i := v.monotone x f (fun _ h => h.1) j
        rw [s0,Int.mul_zero,Int.add_zero,Int.mul_left_comm k,
          show u*t*G F i=t*(u*G F i) by ipoly]
        exact Int.mul_le_mul_of_nonneg_left l (Int.le_of_lt tn)
      have s0 : G X i=0 := if_neg (fun w => w.2 _ b1.1 d)
      have l : k*G Y i≤t*G F i := v.monotone y f (fun _ h => ⟨h.1.1,h.2⟩) j
      rw [s0,Int.mul_zero,Int.zero_add,Int.mul_left_comm k,Int.mul_assoc u]
      exact Int.mul_le_mul_of_nonneg_left l (Int.le_of_lt un)
    rw [show G X i=0 from absent (fun h => r h.1),
        show G Y i=0 from absent (fun h => r h.1)]
    simpa using nn
  have l : tally A (G X)=u := v.last x ⟨_,b1.1⟩
  have m : tally A (G Y)=t := v.last y ⟨_,a1.1⟩
  have g : tally A (G F)≤k := v.budget f
  rw [l,m] at r
  have s := Int.mul_le_mul_of_nonneg_left g (Int.le_of_lt (Int.mul_pos un tn))
  change u*t≤k*(u+t)
  apply Int.le_of_mul_le_mul_left _ kn
  rw [show k*(t*u+u*t)=2*(k*(u*t)) by ipoly,
    show k*(t*k+u*k)=k*(k*(u+t)) by ipoly] at r
  rw [Int.mul_comm _ k] at s
  omega

theorem opposite_side {u v k : Int} (e : u*v≤k*(u+v)) (h : 2*k<u) (p : 0<k) :
    v≤2*k := by
  apply Int.le_of_not_gt
  intro q
  have a := Int.mul_pos (show 0<u-2*k by omega) (show 0<v-2*k by omega)
  have b := Int.mul_pos p (show 0<u+v-4*k by omega)
  rw [show (u-2*k)*(v-2*k)=u*v-k*(u+v)-k*(u+v-4*k) by ipoly] at a
  omega

#print axioms Insertion.Cuts.competing
end
end Insertion.Cuts
