import NOTT.SidePrice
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

namespace Triad
variable (h : Triad R a b c) (w : World R A K L)
include h w

theorem single_b (p : skip3 a b c x) (q : skip3 a b c y) (n : x≠y) (v : rare L x y)
    (ax : Available R (skip2 a c) x) (ay : Available R (skip2 a b) y)
    (s : Single R (skip2 a b) c y)
    (pr : Price (↑L.length) (remaining R A K L (skip3 a b c))
      (remaining R A K L (skip2 a c)) (remaining R A K L (skip2 a b))) : False := by
  apply exclusive w (h.gate_c w.strict) (h.gate_b w.strict) p q n ax ay s pr
  have b := h.sandwich w p q (Ne.symm n) v
  have m := (h.gate_b w.strict).bonus w p q (Ne.symm n) ay s
  have l := (h.gate_b w.strict).pass w p q (Ne.symm n)
  have r := (h.gate_c w.strict).pass w p q (Ne.symm n)
  omega

theorem single_c (p : skip3 a b c x) (q : skip3 a b c y) (n : x≠y) (v : rare L x y)
    (ax : Available R (skip2 a b) x) (ay : Available R (skip2 a c) y)
    (s : Single R (skip2 a c) b y)
    (pr : Price (↑L.length) (remaining R A K L (skip3 a b c))
      (remaining R A K L (skip2 a b)) (remaining R A K L (skip2 a c))) : False := by
  apply exclusive w (h.gate_b w.strict) (h.gate_c w.strict) p q n ax ay s pr
  have b := h.sandwich w p q (Ne.symm n) v
  have m := (h.gate_c w.strict).bonus w p q (Ne.symm n) ay s
  have l := (h.gate_b w.strict).pass w p q (Ne.symm n)
  omega

#print axioms Insertion.Opening.Triad.single_b
#print axioms Insertion.Opening.Triad.single_c
end Triad
end
end Insertion.Opening
