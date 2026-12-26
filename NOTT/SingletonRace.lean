import NOTT.MinimaGrid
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

namespace Passage
variable {S : α → Prop} {F Z : Weight α}

theorem upper_alpha {d a r E X B V : Int} (n : 0<E) (h : 0<d) (v : 0≤V)
    (u : d*B≤r*E) (k : r<d)
    (c : 3337*d*d≤3326*(d+a)*(d-r))
    (l : 3326*(E+X)≤3337*V) (q : E*(V-E)≤B*V) :
    d*X≤a*E := by
  have i : (d-r)*V≤d*E := by
    apply Int.le_of_mul_le_mul_left _ n
    have p := Int.mul_le_mul_of_nonneg_right u v
    have t := Int.mul_le_mul_of_nonneg_left q (Int.le_of_lt h)
    rw [Int.mul_assoc d] at p
    rw [show d*(E*(V-E))=E*((d-r)*V)+r*E*V-E*(d*E) by ipoly] at t
    omega
  have j : 0<d-r := by omega
  have s := Int.mul_le_mul_of_nonneg_left l (Int.le_of_lt j)
  have m := Int.mul_le_mul_of_nonneg_left i (show (0:Int)≤3337 by decide)
  rw [Int.mul_left_comm (d-r) 3337] at s
  have z := Int.mul_le_mul_of_nonneg_left (Int.le_trans s m) (Int.le_of_lt h)
  have b := Int.mul_le_mul_of_nonneg_right c (Int.le_of_lt n)
  rw [show d*(3337*(d*E))=3337*d*d*E by ipoly] at z
  have f := Int.le_trans z b
  rw [show d*((d-r)*(3326*(E+X)))=(d-r)*(3326*(d*E+d*X)) by ipoly,
      show 3326*(d+a)*(d-r)*E=(d-r)*(3326*(d*E+a*E)) by ipoly] at f
  have := Int.le_of_mul_le_mul_left f j
  omega

theorem singleton (w : World R A K L) (p : Start R S x y) {V : Int}
    (v : 0≤V)
    (l : 3326*(number R A L S+number R A L (drop S x))≤3337*V)
    (q : number R A L S*(V-number R A L S)≤number R A L (drop S y)*V)
    (z : number R A L S≤37*number R A L (drop S y))
    (u : number R A L (drop S y)≤D R A L S x y 0) :
    33555*number R A L S<100000*D R A L S x y 0 := by
  have n := w.pos p.down
  apply Classical.byContradiction
  intro c
  obtain ⟨a,b,r,m,h₁,h₂,t,s,_,j,g⟩ := locate (N:=number R A L S)
    (B:=number R A L (drop S y)) cells valid_grid (by omega) (by omega) n
  have k := upper_alpha n (by decide) v h₂ s j l q
  have o := minima w p (by decide) t h₁ k m
  have f := Int.mul_le_mul_of_nonneg_right g (Int.le_of_lt n)
  omega

#print axioms Insertion.Cuts.Passage.singleton
end Passage
end
end Insertion.Cuts
