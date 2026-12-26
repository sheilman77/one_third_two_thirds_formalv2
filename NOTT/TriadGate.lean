import NOTT.SingletonRace
import NOTT.CoveredBounds
import NOTT.TriadRows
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

open Cuts (race)
variable {S V : α → Prop} {t : α}

structure Gate (R : α → α → Prop) (S U : α → Prop) (t : α) : Prop where
  down : Below (rev R) U
  live : Available R U t
  next : drop U t=S

def Single (R : α → α → Prop) (U : α → Prop) (t y : α) :=
  ∀ i, Available R U i → i=t ∨ i=y

namespace Gate
variable (h : Gate R S U t) (w : World R A K L)
include h

theorem downmost : Below (rev R) S := h.next ▸ above h.down h.live

theorem point (p : S x) : U x ∧ x≠t := by rw [←h.next] at p;exact p

theorem stays (p : S x) (q : Available R U x) : Available R S x :=
  ⟨p,fun _ v => q.2 _ (h.point v).1⟩

include w
theorem option (p : S x) (q : Available R U x) :
    remaining R A K L S + remaining R A K L (drop S x) ≤ remaining R A K L U := by
  have e := (h.point p).2
  have l := (options w h.down h.live q (Ne.symm e)).1
  have b := Cuts.one_le w (above h.down q) (retain (R:=rev R) h.live (Ne.symm e))
  rw [commute U x t,h.next] at b
  rw [h.next] at l
  omega

theorem other (z : remaining R A K L S<remaining R A K L U) :
    ∃ i, S i ∧ Available R U i := by
  apply Classical.byContradiction
  intro o
  have l := one_choice w h.down h.live (fun i a =>
    Classical.byContradiction (fun e => o ⟨i,by rw [←h.next];exact ⟨a.1,e⟩,a⟩))
  rw [h.next] at l;omega

theorem benefit (p : S y) (q : Available R U y) (s : Single R U t y) :
    let E := remaining R A K L
    E S*(E U-E S)≤E (drop S y)*E U := by
  have l := (options w h.down h.live q (Ne.symm (h.point p).2)).2 s
  have g := w.increasing h.down h.downmost (fun _ v => (h.point v).1) p q
  rw [h.next] at l
  dsimp -failIfUnchanged only
  rw [show remaining R A K L U-remaining R A K L S=remaining R A K L (drop U y) by omega,
      Int.mul_comm (remaining _ _ _ _ (drop S y))]
  exact g

theorem pass (p : S x) (q : S y) (n : y≠x) :
    race R A K L y x S≤race R A K L y x U := by
  rw [←h.next]
  exact Cuts.race_skip w h.down h.live (h.point q).1 (h.point p).1 n
    (Ne.symm (h.point q).2) (Ne.symm (h.point p).2)

theorem bonus (p : S x) (q : S y) (n : y≠x) (v : Available R U y) (s : Single R U t y) :
    remaining R A K L U-remaining R A K L S+race R A K L y x S≤race R A K L y x U := by
  have l := (options w h.down h.live v (Ne.symm (h.point q).2)).2 s
  have a := Cuts.race_pair w h.down v h.live (h.point q).2 n (Ne.symm (h.point p).2) (h.point p).1
  rw [h.next] at l a
  omega

end Gate

namespace Triad
variable (h : Triad R a b c) (o : Strict R)
include h o
theorem gate_b : Gate R (skip3 a b c) (skip2 a b) c :=
  ⟨h.dab,retain (R:=rev R) (alone_available h.child o) (Ne.symm h.bc),rfl⟩

theorem gate_c : Gate R (skip3 a b c) (skip2 a c) b :=
  ⟨h.dac o,retain (R:=rev R) h.right_skip h.bc,commute (skip a) c b⟩

#print axioms Insertion.Opening.Gate.benefit
end Triad
end
end Insertion.Opening
