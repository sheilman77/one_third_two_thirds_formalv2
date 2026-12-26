import NOTT.DuoCounts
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

variable {d : α}
open Cuts (race)

namespace Duo
variable (h : Duo R a b c d) (w : World R A K L)
include h

include w

theorem both (q : rare L a b) (r : rare L b c) (t : rare L c d) :
    1000*((mean L a+↑L.length)+(mean L b+↑L.length))≤4245*↑L.length := by
  have u : 0<remaining R A K L (skip2 a b) := w.dual_world.pos h.dab
  have z := h.counts w q r t
  have v : 0<remaining R A K L (skip b) := w.dual_world.pos h.db
  have x := (duration_bound w h.da h.ab1 (m:=remaining R A K L (skip a))
    (Int.le_of_lt u) (by
      change remaining R A K L (skip2 a b)*remaining R A K L (skip a)≤
        remaining R A K L (skip a)*remaining R A K L (skip2 a b)
      rw [Int.mul_comm];exact Int.le_refl _)).1
  have y := (duration_bound w h.db h.ba1 (m:=remaining R A K L (skip b))
    (Int.le_of_lt u) (by rw [flip_skip,Int.mul_comm];exact Int.le_refl _)).1
  have h1 := time_two w everything (avail h.left trivial) (avail h.right trivial) h.ab h.minima a
  have h2 := time_two w everything (avail h.left trivial) (avail h.right trivial) h.ab h.minima b
  rw [duration w,if_pos rfl,if_neg (Ne.symm h.ab)] at h1
  rw [duration w,if_pos rfl,if_neg h.ab] at h2
  have e : remaining R A K L full=↑L.length := w.initial
  rw [e] at h1 h2
  have i := Twins.mean_bound z (h.total w) x y
  change 1000*(2*↑L.length+time R A K L b (drop full a)+time R A K L a (drop full b))≤
    4245*↑L.length at i
  omega
end Duo
#print axioms Insertion.Opening.Duo.both
end
end Insertion.Opening
