import NOTT.ComparisonScale
import NOTT.LabelWord
set_option backward.isDefEq.respectTransparency false

/- The two rounded inequalities used for a later label with fewer
   predecessors. The constants here are the actual decimals of convert. -/
namespace Insertion.Cuts
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α} {U V H J : α → Prop}
variable {x y a b : α} {K : Nat} {L : List (α → Int)}

namespace Compare
variable {N p a k X d : Int}

theorem earlier (h : Compare N p a 0 k X d) (e : 10000*p≤3337*N) :
    33315*N+24855*X+20830*(k*N)≤100000*d ∧
    66465*N+49835*(k*N)≤100000*d := by
  obtain ⟨l,r⟩ := h.substitute e
  simp only [Int.mul_zero,Int.add_zero,Int.sub_zero] at l r
  have nn := single N
  have y := Int.mul_nonneg (Int.mul_nonneg h.nonneg (Int.le_of_lt h.adj)) (Int.le_of_lt h.total)
  have t := Int.mul_nonneg (Int.le_of_lt h.adj) (Int.le_of_lt h.total)
  have q := Int.mul_le_mul_of_nonneg_right (Int.le_trans
    (Int.mul_le_mul_of_nonneg_left h.block (show (0:Int)≤10000 by decide)) e)
      (Int.le_of_lt h.total)
  rw [show 10000*((k+1)*a)*N=10000*(k*a*N)+10000*(a*N) by ipoly,
      show 3337*N*N=3337*(N*N) by ipoly] at q
  constructor
  · apply Int.le_of_mul_le_mul_left _ h.adj
    rw [show a*(33315*N+24855*X+20830*(k*N))=
       33315*(a*N)+24855*(a*X)+20830*(k*a*N) by ipoly,
       show a*(100000*d)=100000*(a*d) by ipoly]
    omega
  apply Int.le_of_mul_le_mul_left _ h.adj
  rw [show a*(66465*N+49835*(k*N))=66465*(a*N)+49835*(k*a*N) by ipoly,
       show a*(100000*d)=100000*(a*d) by ipoly]
  omega
end Compare

open Ranked (Profile)
open Rank.One (W)
variable {g : Nat → α} {i j : Nat}

theorem earlier (p : Profile R K L g) (w : World R A K L)
    (v : i<j) (u : j<K) (s : Ideals.Sub (preds R (g j)) (preds R (g i))) :
    let d := mean L (g j)-mean L (g i)
    let X := mean L (g i)-mean L (g j)+W R L (g j)
    let m := (↑(card A (eligible R (g i) (g j))):Int)
    33315*↑L.length+24855*X+20830*(m*↑L.length)≤100000*d ∧
    66465*↑L.length+49835*(m*↑L.length)≤100000*d := by
  obtain ⟨n,yx,b⟩ := p.hyp.orientation (p.sorted _ _ v u)
  have xy : ¬R (g i) (g j) := fun r => w.strict.irrefl _ (s (g i) r)
  have z := comparison p.hyp.ks w p.hyp.nonempty n xy yx (Int.ofNat_nonneg _) (Int.le_refl _)
  dsimp -failIfUnchanged only at z
  rw [no_missing L s (fun _ f => (w.lists.exactList _).mp f),offset_eq] at z
  exact z.earlier b

#check Insertion.Cuts.earlier
#print axioms Insertion.Cuts.earlier
end
end Insertion.Cuts
