import NOTT.SubsetSum
set_option backward.isDefEq.respectTransparency false

/- Four functions on a finite Boolean lattice, proved by summing out
   one coordinate. The positive cross terms need a product estimate. -/
namespace Insertion.Cuts
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α} {U V H J : α → Prop}
variable {x y a b : α} {K : Nat} {L : List (α → Int)}

theorem times {a b c d : Int} (ha : 0≤a) (hd : 0≤d)
    (x : a≤b) (y : c≤d) : a*c≤b*d :=
  Int.le_trans (Int.mul_le_mul_of_nonneg_left y ha)
    (Int.mul_le_mul_of_nonneg_right x hd)

theorem square {p q a b c d e f : Int}
    (l : p≤a*b) (r : q≤a*b) (prod : p*q≤(a*b)*(c*d)) (m : 0≤a*b)
    (u : 0≤c*d) (v : e≤f) : p+q+e ≤ a*b+c*d+f := by
  by_cases h : 0<a*b
  · have s := Int.mul_nonneg (show 0≤a*b-p by omega) (show 0≤a*b-q by omega)
    rw [show (a*b-p)*(a*b-q)=a*b*(a*b)-a*b*(p+q)+p*q by ipoly] at s
    have t : a*b*(p+q)≤a*b*(a*b+c*d) := by rw [Int.mul_add (a*b) (a*b) (c*d)];omega
    have := Int.le_of_mul_le_mul_left t h
    omega
  omega

theorem collapse {a b c d e f u v : Int}
    (ha : 0≤a) (hc : 0≤c) (he : 0≤e) (hf : 0≤f) (hu : 0≤u) (hv : 0≤v)
    (x : a*c≤e*u) (y : b*d≤f*v) (z : a*d≤e*v) (w : b*c≤e*v) :
    (a+b)*(c+d)≤(e+f)*(u+v) := by
  have p := times (Int.mul_nonneg ha hc) (Int.mul_nonneg hf hv) x y
  rw [show a*c*(b*d)=a*d*(b*c) by ipoly,show e*u*(f*v)=e*v*(f*u) by ipoly] at p
  have k := square z w p (Int.mul_nonneg he hv) (Int.mul_nonneg hf hu) (Int.add_le_add x y)
  rw [show (a+b)*(c+d)=a*d+b*c+(a*c+b*d) by ipoly,
    show (e+f)*(u+v)=e*v+f*u+(e*u+f*v) by ipoly]
  exact k

theorem squares (a : α) (s : ¬ U a) (t : ¬ V a) :
    meet U (put a V)=meet U V ∧ meet (put a U) V=meet U V ∧
    meet (put a U) (put a V)=put a (meet U V) ∧
    join U (put a V)=put a (join U V) ∧ join (put a U) V=put a (join U V) ∧
    join (put a U) (put a V)=put a (join U V) := by
  refine ⟨?_,?_,?_,?_,?_,?_⟩
  all_goals
    funext x
    by_cases b : x=a
    · subst x;simp [meet,join,put,s,t]
    simp [meet,join,put,b]

theorem four {f g h k : (α → Prop) → Int} (d : A.Nodup)
    (nn : ∀ U ∈ sets A, 0≤f U ∧ 0≤g U ∧ 0≤h U ∧ 0≤k U)
    (cond : ∀ U ∈ sets A, ∀ V ∈ sets A, f U*g V ≤ h (meet U V)*k (join U V)) :
    tally (sets A) f * tally (sets A) g ≤ tally (sets A) h * tally (sets A) k := by
  induction A generalizing f g h k with
  | nil =>
    have p := cond empty (by simp [sets]) empty (by simp [sets])
    have a : meet (@empty α) empty=empty := by funext x;simp [meet,empty]
    have b : join (@empty α) empty=empty := by funext x;simp [join,empty]
    simpa only [a,b,sets,Finite.cons,Finite.nil,Int.add_zero] using p
  | cons a xs ih =>
    obtain ⟨v,t⟩ := List.nodup_cons.mp d
    have plain : ∀ {U}, U∈sets xs → U∈sets (a::xs) :=
      fun {_} q => by rw [sets];exact List.mem_append.mpr (Or.inl q)
    have withA : ∀ {U}, U∈sets xs → put a U∈sets (a::xs) :=
      fun {U} q => by rw [sets];exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨U,q,rfl⟩))
    rw [unfold_sum,unfold_sum,unfold_sum,unfold_sum]
    apply ih t
    · intro U hu
      have := nn _ (plain hu)
      have := nn _ (withA hu)
      unfold squash; omega
    intro U hu V hv
    obtain ⟨m1,m2,m3,j1,j2,j3⟩ := squares a (U:=U) (V:=V)
      (fun r => v (supp hu r)) (fun r => v (supp hv r))
    have p : meet U V ∈ sets xs := included (fun _ r => supp hu r.1)
    have q : join U V ∈ sets xs := included (fun _ r => r.elim (supp hu) (supp hv))
    have l := cond _ (plain hu) _ (withA hv)
    have r := cond _ (withA hu) _ (plain hv)
    have u := cond _ (withA hu) _ (withA hv)
    rw [m1,j1] at l
    rw [m2,j2] at r
    rw [m3,j3] at u
    exact collapse (nn _ (plain hu)).1 (nn _ (plain hv)).2.1
      (nn _ (plain p)).2.2.1 (nn _ (withA p)).2.2.1
      (nn _ (plain q)).2.2.2 (nn _ (withA q)).2.2.2
      (cond _ (plain hu) _ (plain hv)) u l r

#print axioms Insertion.Cuts.four
end
end Insertion.Cuts
