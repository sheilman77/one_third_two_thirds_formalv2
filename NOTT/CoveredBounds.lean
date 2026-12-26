import NOTT.CoveredPair
set_option backward.isDefEq.respectTransparency false
/- Two additional mode-5 inequalities, proved entirely by recursion
   on residual listings. No insertion moments are required. -/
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

theorem pair_bounds {N X Y V U Z B C T : Int}
    (total : N=2*(U+V)+X+Y)
    (first : 10000*(2*V+Y)≤3337*N)
    (second : 10000*(X+C)≤3337*N)
    (xy : Y=B+C)
    (lb : U+Z≤X) (lc : V+Z≤Y) (ld : Z≤C)
    (m : T≤V) (n : T≤Z) (p : 0<T) (q : 11*N<10000*T)
    (g : U*V≤T*(U+V)) (h : V≤2*T → B-V≤2*(C-Z)) :
    30000*Z≤10000*U+11*N ∧ 40000*Z≤30000*V+11*N := by
  have l : 30000*V+20000*Z≤20000*U+11*N := by omega
  have k : 2*T<U := by omega
  have a := h (Cuts.opposite_side g k p)
  omega

namespace Duo
variable (h : Duo R a b c d) (w : World R A K L)
include h

include w
theorem ad_excess :
    let E := remaining R A K L
    E (skip3 a b d)≤2*E (skip4 a b c d) →
      race R A K L b c (skip2 a d)-E (skip3 a b d)≤
      2*(race R A K L c b (skip2 a d)-E (skip3 a c d)) := by
  dsimp -failIfUnchanged only
  intro e
  have k : remaining R A K L (drop (skip2 a d) b)≤
      2*remaining R A K L (drop (drop (skip2 a d) b) c) := by
    rw [exchange3,←show skip4 a b d c=drop (skip3 a b d) c from rfl,←skip4_eq]
    exact e
  have s := Cuts.excess_rate w (h.dad w.strict) h.adb (h.adc w.strict) h.bc k
  dsimp -failIfUnchanged only at s
  rw [exchange3,exchange3] at s
  exact s

theorem nominal (z : Covered R a b c d) (r : rare L b c) (v : rare L c d)
    (t : 11*↑L.length<10000*remaining R A K L (skip4 a b c d)) :
    let E := remaining R A K L
    30000*E (skip3 a c d)≤10000*E (skip3 a b c)+11*↑L.length ∧
    40000*E (skip3 a c d)≤30000*E (skip3 a b d)+11*↑L.length := by
  have ca := h.ac1 w.strict
  have dc := h.acd w.strict
  have cd := h.adc w.strict
  have e : Below (rev R) (skip2 a c) := above h.da ca
  have f := h.dad w.strict
  have ub := (options w e h.acb dc h.bd).1
  have vb := (options w f h.adb cd h.bc).1
  have cb := Cuts.race_first w f cd h.adb.1 (Ne.symm h.bc)
  rw [exchange3] at ub cb
  rw [exchange3,exchange3] at vb
  have ta : Below (rev R) (skip3 a b d) := above h.dab (h.abd w.strict)
  have u := Cuts.one_le w ta (retain (R:=rev R) (h.abc w.strict) h.cd)
  rw [←show skip4 a b d c=drop (skip3 a b d) c from rfl,←skip4_eq] at u
  have l := Cuts.one_le w (above e dc) (retain (R:=rev R) h.acb h.bd)
  rw [commute (skip2 a c) d b,exchange3] at l
  have p : 0<remaining R A K L (skip4 a b c d) :=
    w.dual_world.pos (above (above h.dab (h.abc w.strict)) (h.abcd w.strict))
  have rs := Cuts.race_sum w f h.adb.1 cd.1 h.bc
  exact pair_bounds (h.totals w z) (h.y_side w v) (h.x_side w r) rs.symm
    ub vb cb u l p t (h.comp w z) (h.ad_excess w)

#print axioms Insertion.Opening.Duo.nominal
end Duo
end
end Insertion.Opening
