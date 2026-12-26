import NOTT.RaceDifference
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

theorem term_nn (f : Weighting R A S F) {Z : Weight α}
    (v : ∀ U, Valid R S x y U → 0≤Z U) (U : α → Prop) : 0≤term R S x y F Z U := by
  rw [term];split
  · rename_i a;exact Int.mul_nonneg (Int.le_of_lt (f.pos a.front)) (v U a)
  omega


variable (w : World R A K L) (p : Start R S x y) (f : Weighting R A S F)
include w p

theorem cross (m : Nat) (u : Valid R S x y U) (v : Valid R S x y V) :
    firstY R A L x y m U * survive R A L x 0 V ≤
    firstY R A L x y 0 (meet U V)*survive R A L x m (join U V) := by
  have r : join (drop U y) V=join U V := by
    funext i;apply propext
    constructor
    · exact fun a => a.imp_left (fun t => t.1)
    by_cases h : i=y
    · subst i;exact fun _ => Or.inr v.right
    exact fun a => a.imp_left (fun t => ⟨t,h⟩)
  have l : meet (drop U y) V=drop (meet U V) y := by
    funext i;apply propext
    exact ⟨fun a => ⟨⟨a.1.1,a.2⟩,a.1.2⟩,fun a => ⟨⟨a.1.1,a.2⟩,a.1.2⟩⟩
  have k := below_drop u.down (u.peak p.py)
  have b := down_join k v.down
  have t := fixed_tail w x m
  have j := shifted w.counter k v.down (t.nnTime b) (t.timed.2 _ _ k b
    (by rintro _ rfl;exact ⟨u.left,p.ne⟩) (fun _ e => Or.inl e))
  rw [r,l] at j
  unfold firstY
  rw [zero_all w v.down,zero_all w (below_drop (u.lower v).down ((u.lower v).peak p.py))]
  exact j

include f
theorem association (m : Nat) :
    D R A L S x y m * G R A L S x y F 0≤D R A L S x y 0 * G R A L S x y F m := by
  have l : ∀ k U, Valid R S x y U → 0≤firstY R A L x y k U :=
    fun k _ h => (fixed_tail w x k).nnTime (below_drop h.down (h.peak p.py))
  have r : ∀ k U, Valid R S x y U → 0≤survive R A L x k U :=
    fun k _ h => (fixed_tail w x k).nnTime h.down
  rw [lead_sum w p f,lead_sum w p f]
  apply four w.roster.unique (fun U _ =>
    ⟨term_nn f (l m) U,term_nn f (r 0) U,term_nn f (l 0) U,term_nn f (r m) U⟩)
  intro U _ V _
  have n := Int.mul_nonneg (term_nn f (l 0) (meet U V)) (term_nn f (r m) (join U V))
  by_cases u : Valid R S x y U
  · by_cases v : Valid R S x y V
    · simp only [term,if_pos u,if_pos v,if_pos (u.lower v),if_pos (u.upper v)]
      exact exchange (Int.le_of_lt (f.pos u.front)) (Int.le_of_lt (f.pos v.front))
        (l 0 _ (u.lower v)) (r m _ (u.upper v)) (u.front_cross v f) (cross w p m u v)
    simpa only [term,if_neg v,Int.mul_zero] using n
  simpa only [term,if_neg u,Int.zero_mul] using n

theorem hazard :
    number R A L (drop S y)*G R A L S x y F 0 ≤ number R A L S*D R A L S x y 0 := by
  rw [lead_sum w p f,G,integral,integral,←scale,←scale]
  apply Finite.mono;intro U _
  by_cases u : Valid R S x y U
  · have z := w.counter.monotone p.down u.down u.sub u.right
    rw [active p.py,active (u.peak p.py)] at z
    unfold term firstY
    rw [if_pos u,if_pos u,zero_all w u.down,zero_all w (below_drop u.down (u.peak p.py)),
      Int.mul_left_comm,Int.mul_comm (number R A L (drop S y)),Int.mul_left_comm (number R A L S)]
    exact Int.mul_le_mul_of_nonneg_left z (Int.le_of_lt (f.pos u.front))
  simp [term,u]

#print axioms Insertion.Cuts.Passage.association
#print axioms Insertion.Cuts.Passage.hazard
end Passage
end
end Insertion.Cuts
