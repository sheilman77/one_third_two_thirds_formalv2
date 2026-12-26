import NOTT.ComparisonEvents
set_option backward.isDefEq.respectTransparency false

/- Both raw moment bounds without a tail correction. All terms have
   count units. The same association estimate is used at each pivot. -/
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

open Rank.One (Rest shift unshift remove)
variable {f g : α → Int} {t s j : Int}


theorem split_offset (w : World R A K L) (ne : x≠y) (xy : ¬ R x y) :
    offset R L x y + unfinished R L x y ≤
      collect L x y (preds R y) (gap R x y) +
      collect L y x (preds R y) (gap R y y) + (Law.ofPair L x y).neg 0 := by
  simp only [unfinished,countIf,offset,collect,Law.neg,Law.ofPair,mapped]
  rw [←plus,←plus,←plus]
  apply Finite.mono
  intro f h
  have l := (w.lists.exactList _).mp h
  have n : f x≠f y := fun e => ne (l.unique e)
  have u := at_pivot l y
  by_cases b : f y<f x
  · have t := complete l b
    simp only [selected,t,u,b,Int.not_lt.mpr (Int.le_of_lt b),gap,One.V,pos,
      and_true,if_false,if_true,not_true_eq_false]
    omega
  by_cases v : Ideals.Sub (preds R y) (past x f)
  · simp only [selected,v,u,b,show f x<f y by omega,One.V,pos,and_true,
      if_false,if_true,not_true_eq_false]
    omega
  have := missing_gap l xy v
  simp only [selected,v,u,b,One.V,pos,and_true,and_false,if_false,if_true,
    not_false_eq_true]
  omega

theorem upper_raw (w : World R A K L) (ne : x≠y) (xy : ¬R x y) (yx : ¬R y x) :
    let u := Law.ofPair L x y
    u.b*(offset R L x y+unfinished R L x y-u.neg 0) ≤
      (↑L.length-unfinished R L x y)*u.P := by
  let u := Law.ofPair L x y
  have a := before_after w ne y
  have b := before_after w (Ne.symm ne) y
  rw [adj w xy] at a
  rw [adj_back w ne xy yx,initial_count w] at b
  have e : 0≤success R L x y := Finite.positive (fun _ _ => by split <;> simp)
  have t := Int.le_trans a (Int.mul_le_mul_of_nonneg_left (mixed_later w ne) e)
  have p : 0≤u.P := u.tail_nonneg 1
  have v := Int.le_trans b (Int.mul_le_mul_of_nonneg_left (mixed_first w ne) p)
  have z := Int.mul_le_mul_of_nonneg_right (split_offset w ne xy) (u.frequency 1)
  change (_+_)*u.b ≤ (_+_+_)*u.b at z
  rw [Int.add_mul _ _ u.b,Int.add_mul _ _ u.b,Int.add_mul _ _ u.b] at z
  have k := Int.add_le_add t v
  change _ ≤ success R L x y * u.P + u.P*u.P at k
  rw [←Int.add_mul (success R L x y) u.P u.P,account w ne,show ↑L.length-(Law.ofPair L x y).P-
      unfinished R L x y+u.P=↑L.length-unfinished R L x y by unfold u;omega] at k
  change u.b*(offset R L x y+unfinished R L x y-u.neg 0) ≤ _
  rw [Int.mul_comm,Int.sub_mul,Int.add_mul]
  unfold u at *
  omega

theorem lower_raw (w : World R A K L) (ne : x≠y) (xy : ¬R x y)
    (hb : 0<(Law.ofPair L x y).b) :
    let u := Law.ofPair L x y
    (↑L.length-u.P)*(↑L.length-u.P-unfinished R L x y+u.b) ≤
      2*u.b*(mean L y-mean L x+u.neg 0) := by
  let s := success R L x y
  let u := Law.ofPair L x y
  have r : u.b ≤ s := by
    unfold s success u
    rw [←adj w xy,collect,collect]
    apply Finite.mono
    intro f _
    unfold next
    (repeat' first | split) <;> omega
  have a := condition w ne (preds R y)
  have b := spread w ne
  rw [←b_count] at b
  have n : 0≤ahead L x y := Finite.positive (fun _ _ => by split <;> simp)
  have t := Int.mul_le_mul_of_nonneg_right b n
  have v := Int.mul_le_mul_of_nonneg_left a (show 0≤2*u.b by unfold u;omega)
  rw [←Int.mul_assoc (2*u.b),←Int.mul_assoc (2*u.b)] at v
  have z := Int.le_trans t v
  change s*(s+u.b)*ahead L x y ≤ 2*u.b*collect L x y empty (dist x y)*s at z
  rw [show s*(s+u.b)*ahead L x y=ahead L x y*(s+u.b)*s by ipoly,positive_part] at z
  have pos : 0<s := Int.lt_of_lt_of_le hb r
  change (↑L.length-u.P)*(↑L.length-u.P-unfinished R L x y+u.b) ≤ _
  have eq : s=↑L.length-u.P-unfinished R L x y := account w ne
  have eq' : ahead L x y=↑L.length-u.P := forward_count w ne
  rw [←eq,←eq']
  apply Int.le_of_mul_le_mul_right _ pos
  exact z

#print axioms Insertion.Cuts.upper_raw
#print axioms Insertion.Cuts.lower_raw
end
end Insertion.Cuts
