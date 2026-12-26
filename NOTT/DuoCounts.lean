import NOTT.TwoChildren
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

theorem children_first (r : rare L c d) :
    let E := remaining R A K L
    let U := E (skip2 a b)
    let B := E (skip b)
    let W := E (skip2 a d)
    let P := E (skip3 a b d)
    10000*(U*B*W+Twins.R B U*P)≤3337*(E (skip a)+B)*(U*B) := by
  let E := remaining R A K L
  let P := E (skip3 a b d)
  let U := E (skip2 a b)
  have q := h.abd w.strict
  have v := h.abc w.strict
  have u : 0<U := w.dual_world.pos h.dab
  have p : 0<P := w.dual_world.pos (above h.dab q)
  have z := Cuts.race_open w everything (avail h.left trivial) (avail h.right trivial) h.ab
    trivial trivial (Ne.symm h.cd) h.ad h.ac h.bd h.bc
  have y := Cuts.race_pair w h.da (h.ad1 w.strict) h.ab1 (Ne.symm h.bd)
    (Ne.symm h.cd) h.bc (h.ac1 w.strict).1
  have x : Available R (drop (skip b) a) d := by rw [flip_skip];exact q
  have i : Available R (drop (skip b) a) c := by rw [flip_skip];exact v
  have t := Cuts.delayed w h.db h.ba1 ((h.other _).mpr rfl) ((h.child _).mpr rfl)
    (Ne.symm h.cd) x (Int.le_of_lt u) (C:=P) (by
      rw [flip_skip];change P*U≤U*P;rw [Int.mul_comm];exact Int.le_refl _)
  have j := Cuts.alternatives w h.db h.ba1 ((h.other _).mpr rfl) ((h.child _).mpr rfl)
    (Ne.symm h.cd) x i
  dsimp -failIfUnchanged only at t j
  rw [flip_skip] at t j
  have g := Cuts.race_second w h.dab q v (Ne.symm h.cd) (Int.le_of_lt u)
    (C:=P) (by change P*U≤U*P;rw [Int.mul_comm];exact Int.le_refl _)
  exact Twins.first_count u (w.dual_world.pos h.db) p (h.total w) (race_rare w r)
    z y t g j

theorem children_second (r : rare L b c) :
    let E := remaining R A K L
    let X := E (skip a)
    let V := E (skip2 a c)
    let W := E (skip2 a d)
    let P := E (skip3 a b d)
    10000*(X*V+V*W)≤3337*(X+E (skip b))*X ∧
    10000*V*(X*X+2*X*W-V*W-X*P)≤3337*(X+E (skip b))*(X*X) := by
  let E := remaining R A K L
  have g := h.ac1 w.strict
  have k := h.ad1 w.strict
  have e := h.dad w.strict
  have v := h.adc w.strict
  have p : 0<E (skip a) := w.dual_world.pos h.da
  have u : 0<E (skip2 a b) := w.dual_world.pos h.dab
  have t : 0<E (skip2 a d) := w.dual_world.pos e
  have j : E (skip a)=E (skip2 a b)+E (skip2 a c)+E (skip2 a d) := h.triple w
  have skipFirst := Cuts.race_skip w everything (avail h.left trivial) trivial trivial
    (Ne.symm h.bc) h.ac h.ab
  have f := Cuts.race_pair w h.da g k h.cd (Ne.symm h.bc) (Ne.symm h.bd) h.ab1.1
  have r1 := Cuts.race_first w e v h.adb.1 (Ne.symm h.bc)
  have q := w.increasing h.da e (fun _ u => u.1) v.1 g
  rw [Int.mul_comm] at q
  have l := Cuts.race_second w e v h.adb (Ne.symm h.bc) (Int.le_of_lt p) q
  dsimp -failIfUnchanged only at l
  rw [show drop (skip2 a d) b=skip3 a b d from commute (skip a) d b] at l
  exact Twins.second_count p (by omega : E (skip2 a c)≤E (skip a)) (h.total w)
    (race_rare w r) (Int.le_trans f skipFirst) r1 q l

theorem counts (q : rare L a b) (r : rare L b c) (t : rare L c d) :
    let E := remaining R A K L
    Twins.Facts (E (skip a)) (E (skip b)) (E (skip2 a b)) (E (skip2 a c))
      (E (skip2 a d)) (E (skip3 a b d)) := by
  have y := before_cap w h.db ⟨trivial,h.ab⟩ (fun s => s.2 rfl) q
  rw [h.total w] at y
  have z := w.increasing h.da h.dab (fun _ s => s.1) (h.abd w.strict).1 (h.ad1 w.strict)
  obtain ⟨v,b⟩ := h.children_second w r
  exact ⟨w.dual_world.pos h.da,w.dual_world.pos h.db,w.dual_world.pos h.dab,
    w.dual_world.pos (above h.da (h.ac1 w.strict)),w.dual_world.pos (h.dad w.strict),
    h.triple w,h.switch w,y,Int.sub_nonneg_of_le z,h.children_first w t,v,b⟩

#print axioms Insertion.Opening.Duo.counts
end Duo
end
end Insertion.Opening
