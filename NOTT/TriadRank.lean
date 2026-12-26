import NOTT.TriadCounts
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Opening
open Rank Rank.One Ideals Classical Finite
open Ranked (rev)
open Ranked (Profile)
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 15000000
variable {α : Type} {R : α → α → Prop} {A : List α} {L : List (α → Int)}
variable {K n i j r : Nat} {g : Nat → α} {x y : α}
variable {U H : α → Prop} {a b c : α}

namespace Triad
variable (h : Triad R a b c) (w : World R A K L)
include h w

theorem ranks (n : ∀ x, ¬Sole R b x) (v : rare L a b) (r : rare L b c) :
    Near (↑L.length) (remaining R A K L (skip2 a b)) (remaining R A K L (skip2 a c))
      (remaining R A K L (skip3 a b c)) (mean L a+↑L.length) (mean L b+↑L.length)
      (mean L c+↑L.length) := by
  obtain ⟨eq,t,s,lt,ls⟩ := h.prices w n v r
  have q := alone_available h.child w.strict
  have e : Available R (skip2 a b) c := retain (R:=rev R) q (Ne.symm h.bc)
  have f : Available R (skip2 a c) b := retain (R:=rev R) h.right_skip h.bc
  have g := (duration_bound w h.dab e (h:=3326) (m:=6674) (by decide) lt).2
  have j := (duration_bound w (h.dac w.strict) f (h:=3326) (m:=6674) (by decide)
    (by rw [show drop (skip2 a c) b=skip3 a b c from commute (skip a) c b];exact ls)).2
  rw [show drop (skip2 a c) b=skip3 a b c from commute (skip a) c b] at j
  rw [show drop (skip2 a b) c=skip3 a b c from rfl] at g
  have k : remaining R A K L (skip2 a b) ≤ time R A K L c (skip2 a b) :=
    ((Cuts.rank_stop w.dual_world c).first_estimate h.dab e rfl).1
  have z : 0 < (L.length:Int) := w.initial ▸
    (show 0<remaining R A K L (fun _ => True) from w.dual_world.pos everything)
  have ax := h.time_start w a
  have bx := h.time_start w b
  have cx := h.time_start w c
  simp only [if_true,eq_self,if_neg h.ab,if_neg h.ac,if_neg h.bc,if_neg (Ne.symm h.ab),
    if_neg (Ne.symm h.bc),h.time_a w,h.time_b w n] at ax bx cx
  exact ⟨z,eq,t,s,lt,ls,by omega,by omega,by omega,by omega⟩
end Triad

namespace Near
variable {N t s u h1 h2 h3 : Int} (q : Near N t s u h1 h2 h3)
include q

theorem bounds :
    9978*N≤30000*s ∧ 30000*h2≤70132*N ∧ 30000*h3≤100220*N ∧
    60000*h2-30000*h3≤60330*N ∧
    30000*h2≤60132*N+60000*(s-u) ∧ 30000*h3≤80220*N+120000*(t-u) := by
  obtain ⟨a,b,c,d,e,f,g,h,i,j⟩ := q
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> omega

theorem means :
    100000*(h2+t)≤267016*N ∧ 100000*h3≤333922*N ∧
      100000*(h2+h3-2*N+t)≤400938*N := by
  obtain ⟨a,b,c,d,e,f,g,h,i,j⟩ := q
  refine ⟨?_,?_,?_⟩ <;> omega

#print axioms Insertion.Opening.Triad.ranks
#print axioms Insertion.Opening.Near.bounds
end Near
end
end Insertion.Opening
