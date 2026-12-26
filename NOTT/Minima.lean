import NOTT.LeadBound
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

variable {a' b' d : Int}

variable (w : World R A K L) (p : Start R S x y) (f : Weighting R A S F)
include w p

include f in
theorem iterations (h : 0<d) (r : 0≤b')
    (u : b'*number R A L S≤d*number R A L (drop S y))
    (v : d*number R A L (drop S x)≤a'*number R A L S) (k n : Nat) :
    value d a' b' k n * (G R A L S x y F 0 * number R A L S) ≤
    d*(D R A L S x y 0 * G R A L S x y F k) := by
  have g := G_pos w p f
  have z := w.pos p.down
  have l := lead_nn R A L S x y 0
  have t := transit z g (Int.le_of_lt h) u (hazard w p f)
  induction n generalizing k with
  | zero =>
    rw [value,Int.zero_mul]
    apply Int.mul_nonneg (Int.le_of_lt h)
    apply Int.mul_nonneg l
    apply Finite.positive
    exact fun U _ => term_nn f (fun _ q => (fixed_tail w x k).nnTime q.down) U
  | succ n ih =>
    rw [value]
    apply scalar h r g z l t (T:=survive R A L x k S) _ _ (ih (k+1))
    · have i := Int.mul_le_mul_of_nonneg_left (rank_floor w p.down p.px k) (Int.le_of_lt h)
      have j := Int.mul_le_mul_of_nonneg_left v (Int.ofNat_nonneg k)
      rw [Int.mul_sub,Int.mul_left_comm d] at i
      rw [Int.sub_mul,Int.mul_assoc (k:Int)]
      omega
    have i := association w p f k
    have j := difference w p f k
    rw [Int.add_comm (survive _ _ _ _ _ _),j,Int.mul_add,Int.add_mul,
      Int.mul_comm _ (D _ _ _ _ _ _ k)]
    omega

theorem minima (h : 0<d) (r : 0≤b')
    (u : b'*number R A L S≤d*number R A L (drop S y))
    (v : d*number R A L (drop S x)≤a'*number R A L S) (n : Nat) :
    value d a' b' 0 n * number R A L S ≤ d*D R A L S x y 0 := by
  obtain ⟨F,f⟩ := weights w S
  apply Int.le_of_mul_le_mul_left _ (G_pos w p f)
  have i := iterations w p f h r u v 0 n
  rw [Int.mul_left_comm,Int.mul_comm (D _ _ _ _ _ _ _),Int.mul_left_comm d] at i
  exact i

#print axioms Insertion.Cuts.Passage.minima
end Passage
end
end Insertion.Cuts
