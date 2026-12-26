import NOTT.ExposeWords
import NOTT.Discrete

/- The order is exposed from its maximal end in this module.
   In forward order, the corresponding assertions concern the first
   available label after deleting an ideal. -/
namespace Insertion.Ideals
open Rank Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {U V H : α → Prop} {a b t : α}

variable {K : Nat} {L : List (α → Int)}

open Rank.One
namespace World
variable (w : World R A K L)
include w

theorem all_words (c : (α → Int) → Int) :
    tally (pages R A L (fun _ => True)) c=tally L c := by
  have v := w.book (H:=fun _ => True) (fun _ _ _ _ => True.intro)
  apply same_tally v.unique w.lists.unique
  intro f
  rw [v.lists,w.lists.exactList]
  have z : card A (fun _ => True)=K := (whole A).trans w.size
  constructor
  · intro h
    rw [←z]
    refine ⟨Int.ofNat_nonneg _,fun x => h.inRange x trivial,fun {x y} =>
      h.inject x y trivial trivial,?_,fun {x y} => h.order x y trivial trivial⟩
    intro k b d
    obtain ⟨a,_,u⟩ := h.onto k b d
    exact ⟨a,u⟩
  · intro h
    refine ⟨by intro x p;exact False.elim (p trivial),?_,fun x y _ _ => h.unique,?_,
      fun x y _ _ => h.respects⟩
    · intro i _;rw [z];exact h.bound i
    · intro k n v
      rw [z] at v
      obtain ⟨x,r⟩ := h.full k n v
      exact ⟨x,trivial,r⟩

theorem all_number : number R A L (fun _ => True) = ↑L.length := by
  have t := w.all_words (fun _ => 1)
  rw [const,const,Int.mul_one,Int.mul_one] at t
  exact t

theorem all_time (a : α) : times R A L a (fun _ => True)-number R A L (fun _ => True) =
    ↑L.length*(↑K-1)-mean L a+W R L a := by
  rw [times,w.all_words,w.all_number,mean,W]
  have h : tally L (time R A (fun _ => True) a) =
      tally L (fun f => (↑K-1-f a)+wait R f a+1) := by
    apply equal;intro f _
    rw [time,whole,w.size,wait];omega
  rw [h,plus _ (fun f => (↑K-1-f a)+wait R f a) (fun _ => 1),
      plus _ (fun f => ↑K-1-f a) (fun f => wait R f a),minus _ (fun _ => ↑K-1),
      const,const,Int.mul_one]
  omega

theorem last_bound (d : Below R U) (p : Peak R U a) :
    ↑L.length*number R A L U ≤
      (↑L.length*(↑K-1)-mean L a+W R L a)*number R A L (drop U a) := by
  have t := (w.exposure a).available (U:=fun _ => True)
    (fun _ _ _ _ => True.intro) d (fun _ _ => trivial) p
  rw [w.all_time a,w.all_number] at t
  exact t

#print axioms Insertion.Ideals.World.last_bound
end World
end Insertion.Ideals
