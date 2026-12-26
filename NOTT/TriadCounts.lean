import NOTT.FirstTime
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

structure Near (N t s u h1 h2 h3 : Int) : Prop where
  size : 0<N
  balance : 2*t+s=N
  lt : 10000*t≤3337*N
  ls : 10000*s≤3337*N
  test : 3326*t≤6674*u
  sest : 3326*s≤6674*u
  one : h1=N+t
  two : 3326*(h2-3*t-3*s)≤6674*(s-u)
  three : 3326*(h3-2*N-2*t)≤13348*(t-u)
  lower : 2*N+2*t≤h3

namespace Triad
variable (h : Triad R a b c) (w : World R A K L)
include h
theorem just_a (n : ∀ x, ¬Sole R b x) (x : α) (p : Available R (skip b) x) : x=a := by
  have m : MinPt R x := by
    intro t z
    have only : ∀ u, R u x → u=b := fun u v =>
      Classical.byContradiction (fun e => p.2 u ⟨trivial,e⟩ v)
    exact n x (fun i => ⟨only i,fun e => (show i=t from e.trans (only _ z).symm).symm ▸ z⟩)
  exact (h.every x m).resolve_right p.1.2

theorem left_skip : Available R (skip b) a := avail h.left ⟨trivial,h.ab⟩
theorem right_skip : Available R (skip a) b := avail h.right ⟨trivial,Ne.symm h.ab⟩

include w
theorem equal_t (n : ∀ x, ¬Sole R b x) :
    remaining R A K L (skip b)=remaining R A K L (skip2 a b) := by
  rw [one_choice w h.db h.left_skip (h.just_a n)]
  exact congrArg _ (commute full b a)

theorem full_ab : remaining R A K L (skip a)=
    remaining R A K L (skip2 a b)+remaining R A K L (skip2 a c) :=
  (options w h.da h.right_skip (alone_available h.child w.strict) h.bc).2 h.after_a

theorem time_start (x : α) :
    mean L x+↑L.length=↑L.length+
      (if a=x then 0 else time R A K L x (skip a))+
      (if b=x then 0 else time R A K L x (skip b)) := by
  have e := time_two w everything (avail h.left trivial) (avail h.right trivial)
    h.ab (fun t p => h.every t (fun i => p.2 i trivial)) x
  rw [duration w,show remaining R A K L full=↑L.length from w.initial] at e
  exact e

theorem time_a (x : α) :
    time R A K L x (skip a)=
      remaining R A K L (skip2 a b)+remaining R A K L (skip2 a c)+
      (if b=x then 0 else time R A K L x (skip2 a b))+
      (if c=x then 0 else time R A K L x (skip2 a c)) := by
  rw [←h.full_ab w]
  exact time_two w h.da h.right_skip (alone_available h.child w.strict) h.bc h.after_a x

theorem time_b (n : ∀ x, ¬Sole R b x) (x : α) :
    time R A K L x (skip b)=
      remaining R A K L (skip2 a b)+(if a=x then 0 else time R A K L x (skip2 a b)) := by
  rw [time_one w h.db h.left_skip (h.just_a n) x,h.equal_t w n]
  rw [show drop (skip b) a=skip2 a b from commute full b a]

theorem prices (n : ∀ x, ¬Sole R b x) (v : rare L a b) (r : rare L b c) :
    let F := remaining R A K L
    let t := F (skip2 a b)
    let s := F (skip2 a c)
    let u := F (skip3 a b c)
    2*t+s=↑L.length ∧ 10000*t≤3337*↑L.length ∧ 10000*s≤3337*↑L.length ∧
      3326*t≤6674*u ∧ 3326*s≤6674*u := by
  have z := h.trio w v r
  rw [h.equal_t w n] at z
  obtain ⟨e,l,_,p⟩ := z
  have q := alone_available h.child w.strict
  have u := increasing_floor w h.da (h.dac w.strict) (fun _ t => t.1)
    ⟨h.right_skip.1,h.bc⟩ h.right_skip (h:=3326) (m:=6674)
    (by decide) (by rw [h.full_ab w];change 3326*(_+_)≤6674*remaining R A K L (skip2 a b);omega)
  have t := increasing_floor w h.da h.dab (fun _ t => t.1)
    ⟨q.1,Ne.symm h.bc⟩ q (h:=3326) (m:=6674)
    (by decide) (by rw [h.full_ab w];change 3326*(_+_)≤6674*remaining R A K L (skip2 a c);omega)
  rw [show drop (skip2 a c) b=skip3 a b c from commute (skip a) c b] at u
  exact ⟨by omega,l,p,t,u⟩

#print axioms Insertion.Opening.Triad.prices
end Triad
end
end Insertion.Opening
