import NOTT.Shortfall
import NOTT.Coverage

namespace Insertion.Grid
open Law
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 20000

variable {a : Law} {g : Grid} {w z : Chord}

theorem scaled_check {k : Int} (ok : g.Check 1 k w z) (b : Int) (p : 0 ≤ b) :
    g.Check 1 k (Chord.mul b w) (Chord.mul b z) := by
  simp only [Check,Chord.mul,Int.one_mul] at *
  obtain ⟨l,r,v⟩ := ok
  rw [←Int.mul_sub,←Int.mul_sub,Int.mul_left_comm g.l,Int.mul_left_comm g.r,
      l,r,Int.mul_left_comm b (1000*k),Int.mul_left_comm b (1000*k)]
  exact ⟨rfl,rfl,Int.mul_le_mul_of_nonneg_left v p⟩

theorem rise (h : g.Inside a) (n : Nat)
    (dv : 1000*(g.den/1000)=g.den)
    (ok : (g.iterate 1 n (yes g.start)).2 = true) :
    g.Bound a (a.up ↑n) (Chord.mul a.b (g.iterate 1 n (yes g.start)).1) := by
  induction n with
  | zero =>
    rw [show (↑(0:Nat):Int)=0 by rfl,up_zero]
    have c := reversal h
    have q := Int.mul_le_mul_of_nonneg_right c (Int.le_of_lt (pp h.law))
    change g.norm a*(a.P*a.P) ≤ g.cost a (Chord.mul a.b g.start)
    have e : g.cost a (Chord.mul a.b g.start) = g.cost a g.flat * a.P := by
      simp only [cost,Chord.val,Chord.mul,start,flat,u,v]
      generalize he : g.den/1000=y
      rw [he] at dv
      rw [←dv]
      ipoly
    rw [e,←Int.mul_assoc]
    exact q
  | succ n ih =>
    rw [iterate] at ok ⊢
    obtain ⟨v,w⟩ := evolve_ok ok
    rw [Int.natCast_succ]
    apply step h (ih v) _ _ (scaled_check w a.b (Int.le_of_lt h.law.pos))
    · have := h.law.pos;have := pp h.law;omega
    · simpa only [Int.one_mul] using up_growth h.law n

theorem short_bound (h : g.Inside a) (n : Nat)
    (dv : 1000*(g.den/1000)=g.den)
    (ok : (g.iterate 1 n (yes g.start)).2 = true) :
    g.Bound a (a.short ↑n) (g.iterate 1 n (yes g.start)).1 := by
  have v := Int.mul_le_mul_of_nonneg_left (up_big h.law (↑n)) (Int.le_of_lt (norm_pos h))
  have w := Int.le_trans v (rise h n dv ok)
  let z := (g.iterate 1 n (yes g.start)).1
  have e : g.cost a (Chord.mul a.b z) = a.b*g.cost a z := by
    simp only [cost,Chord.val,Chord.mul];ipoly
  rw [Int.mul_left_comm,e] at w
  exact Int.le_of_mul_le_mul_left w h.law.pos

theorem cumulative (h : g.Inside a) (n : Nat)
    (ok : (g.iterate 1 n (yes g.flat)).2=true) :
    g.Bound a (a.cdf ↑n) (g.iterate 1 n (yes g.flat)).1 := by
  induction n with
  | zero =>
    rw [show (↑(0:Nat):Int)=0 by rfl,cdf_zero h.law]
    exact reversal h
  | succ n ih =>
    rw [iterate] at ok ⊢
    obtain ⟨v,w⟩ := evolve_ok ok
    rw [Int.natCast_succ]
    apply step h (ih v) _ _ w
    · have := h.law.pos;have := pp h.law;omega
    · simpa only [Int.one_mul] using cdf_growth h.law n

def minusCost (g : Grid) (m : Int) (w : Chord) : Chord :=
  ⟨10000*g.den*m-3337*w.x,10000*g.den*m-3337*w.y⟩

def Lower (g : Grid) (a : Law) (y : Int) (z : Chord) : Prop :=
  a.S*z.val (g.u a) (g.v a) ≤ g.norm a*y

variable {x y t : Int}

theorem subtract (h : g.Inside a) (b : g.Bound a x w) (k : t*a.S ≤ y+x) :
    g.Lower a y (g.minusCost t w) := by
  have r := Int.mul_le_mul_of_nonneg_left k (Int.le_of_lt (norm_pos h))
  rw [Int.mul_add] at r
  unfold Bound at b
  unfold Lower
  rw [show a.S*(g.minusCost t w).val (g.u a) (g.v a)=
      g.norm a*(t*a.S)-g.cost a w by simp only [minusCost,Chord.val,norm,cost];ipoly]
  omega

theorem lower_add (c : g.Lower a x z) (d : g.Lower a y w) :
    g.Lower a (x+y) (z.add w) := by
  unfold Lower at *
  rw [Int.mul_add (g.norm a),show a.S*(z.add w).val (g.u a) (g.v a) =
      a.S*z.val (g.u a) (g.v a)+a.S*w.val (g.u a) (g.v a) by
        simp only [Chord.add,Chord.val];ipoly]
  exact Int.add_le_add c d

theorem lower_mul (c : g.Lower a x z) (ht : 0 ≤ t) :
    g.Lower a (t*x) (Chord.mul t z) := by
  unfold Lower at *
  rw [Int.mul_left_comm (g.norm a),show a.S*(Chord.mul t z).val (g.u a) (g.v a) =
      t*(a.S*z.val (g.u a) (g.v a)) by simp only [Chord.mul,Chord.val];ipoly]
  exact Int.mul_le_mul_of_nonneg_left c ht

theorem extract (h : g.Inside a) (e : g.Lower a x z)
    (l : 10000*g.den*t ≤ z.x) (r : 10000*g.den*t ≤ z.y) : t*a.S ≤ x := by
  have f := Int.mul_le_mul_of_nonneg_left (weighted h.left h.right l r)
    (show 0 ≤ a.S by unfold S;omega)
  have s := Int.le_trans f e
  rw [show a.S*(g.u a*(10000*g.den*t)+g.v a*(10000*g.den*t)) =
      g.norm a*(t*a.S) by unfold norm;ipoly] at s
  exact Int.le_of_mul_le_mul_left s (norm_pos h)

def basis (g : Grid) (n : Nat) : Test :=
  if n=0 then
    let b := g.evolve 0 1 (yes g.flat)
    (g.minusCost 5 (((Chord.mul 2 g.start).add (Chord.mul 5 g.flat)).add (Chord.mul 4 b.1)),
      decide (1000*(g.den/1000)=g.den) && b.2)
  else
    let s := g.iterate 1 n (yes g.start)
    (g.minusCost (2*↑n) (Chord.mul 2 s.1),decide (1000*(g.den/1000)=g.den) && s.2)

theorem basis_ok (h : g.Inside a) (l : a.Local) {n : Nat}
    (ok : (g.basis n).2=true) : g.Lower a (2*a.D) (g.basis n).1 := by
  unfold basis at *
  split at ok
  · rename_i p
    rw [if_pos p]
    obtain ⟨dv,b⟩ := Bool.and_eq_true_iff.mp ok
    exact subtract h (add (add (scale (first h (of_decide_eq_true dv)) (by decide : (0:Int)≤2))
      (scale (reversal h) (by decide : (0:Int)≤5)))
       (scale (one h (evolve_ok b).2) (by decide : (0:Int)≤4))) (two_lower h.law l)
  · rename_i p
    rw [if_neg p]
    obtain ⟨dv,b⟩ := Bool.and_eq_true_iff.mp ok
    apply subtract h (scale (short_bound h n (of_decide_eq_true dv) b) (by decide : (0:Int)≤2))
    rw [Int.mul_assoc]
    have q := a.price_lower ↑n
    omega

#print axioms Insertion.Grid.basis_ok
end Insertion.Grid
