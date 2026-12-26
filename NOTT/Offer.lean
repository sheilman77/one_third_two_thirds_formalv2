import NOTT.Extensions
import NOTT.IntegerPoly

/- Explicit distance prices in the units of the companion. In an atom
   adjustment (h,t), h is the premium on V ≤ -j and t the subtraction
   on V = -j. The check verifies 1000*t = right*h for each pair. -/
namespace Insertion

structure Offer where
  A : Int
  U : Int
  eta : Int
  C : Int
  tail : Int
  B : List Int
  H : List (Int × Int)
  right : Int
  deriving Repr, DecidableEq

namespace Offer
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 20000

def adjust : List (Int × Int) → Int → Int → Int
 | [],_,_ => 0
 | (h,t)::xs,j,v =>
    (if v ≤ -j then h else 0) - (if v = -j then t else 0) + adjust xs (j+1) v

def bonus (B : List Int) (v : Int) : Int := B[(v-1).toNat]?.getD 0

/-- Signed-distance term Phi minus U, only queried at nonzero distances. -/
def price (d : Offer) (v : Int) :=
  d.A*v - d.U +
    (if 0 < v then bonus d.B v else
      d.C-d.eta*v + d.tail*pos (-v-48) + adjust d.H 2 v)

def premiums : List (Int × Int) → Int
 | [] => 0
 | (h,_)::xs => h+premiums xs

theorem adjust_full (H : List (Int × Int)) (j v : Int) (h : v ≤ -j-↑H.length) :
    adjust H j v = premiums H := by
  induction H generalizing j with
  | nil => rfl
  | cons p xs ih =>
    obtain ⟨a,b⟩ := p
    simp only [List.length_cons,Int.natCast_succ] at h
    rw [adjust,if_pos (show v ≤ -j by omega),if_neg (show ¬v = -j by omega),
        Int.sub_zero,ih (j+1) (by omega),premiums]

theorem bonus_zero (B : List Int) {v : Int} (h : ↑B.length < v) : bonus B v = 0 := by
  unfold bonus
  rw [List.getElem?_eq_none (by omega)]
  rfl

abbrev Good (k : Nat) (r : Offer) :=
  1 ≤ k ∧ r.B.length ≤ k ∧ r.H.length+1 ≤ k ∧ (r.tail=0 ∨ 48 ≤ k)

def Standard (r : Offer) : Bool :=
  decide (0 ≤ r.A ∧ 0 ≤ r.eta ∧ 0 ≤ r.C ∧ 0 ≤ r.tail ∧
      (r.H=[] ∨ 1000 ≤ r.right)) &&
  r.B.all (fun b => decide (0 ≤ b)) &&
  r.H.all (fun w => decide (0 ≤ w.1 ∧ 1000*w.2 = r.right*w.1))

def collapse (cmp : Bool) (r : Offer) : Int → Int :=
  if cmp then ordered r.price else both r.price

def fits (cmp : Bool) (q : Input) (r : Offer) : Bool :=
  decide (1 ≤ q.k ∧ r.B.length ≤ q.k ∧ r.H.length+1 ≤ q.k ∧
    (r.tail=0 ∨ 48 ≤ q.k)) && r.Standard &&
  (if cmp then decide (q.fees = Placement.onlyMass q.fees.my q.fees.mx) else true) &&
  q.test (collapse cmp r)

theorem tail_high {k : Nat} {d : Offer} (h : Good k d) (cmp : Bool)
    (z : Int) (e : ↑k ≤ z) :
    collapse cmp d z = d.A*z + (d.A-d.U) := by
  obtain ⟨a,b,_,_⟩ := h
  have q : d.price (z+1) = d.A*z+(d.A-d.U) := by
    rw [price,if_pos (show 0 < z+1 by omega),bonus_zero _ (by omega)]
    ipoly
  cases cmp <;> simp [collapse,both,ordered,show 0 ≤ z by omega,show ¬z ≤ 0 by omega,q]

theorem tail_low {k : Nat} {d : Offer} (h : Good k d)
    (z : Int) (e : z ≤ -↑k) :
    both d.price z = (d.A-d.eta-d.tail)*z +
      (-d.A-d.U+d.C+d.eta-47*d.tail+premiums d.H) := by
  obtain ⟨a,_,c,g⟩ := h
  have u : d.tail*pos (-(z-1)-48) = d.tail*(-(z-1)-48) := by
    rcases g with t|t
    · rw [t,Int.zero_mul,Int.zero_mul]
    · unfold pos;rw [Int.max_eq_left (by omega)]
  unfold both
  rw [if_neg (show ¬0 ≤ z by omega),if_pos (show z ≤ 0 by omega),price,
    if_neg (show ¬0 < z-1 by omega),u,adjust_full _ _ _ (by omega)]
  ipoly

theorem affine {k : Nat} {r : Offer} (h : Good k r) (cmp : Bool) :
    Affine k (collapse cmp r) := by
  constructor
  · cases cmp
    · exact ⟨_,_,tail_low h⟩
    · refine ⟨0,0,?_⟩
      intro z hz
      have u := h.1
      simp [collapse,ordered,show ¬0 ≤ z by omega]
  · exact ⟨_,_,tail_high h cmp⟩

theorem cert {q : Input} {d : Offer} {cmp : Bool} (h : fits cmp q d = true) :
    q.value = collapse cmp d ∧ d.Standard = true ∧
      (cmp=true → q.fees = Placement.onlyMass q.fees.my q.fees.mx) := by
  obtain ⟨j,m⟩ := Bool.and_eq_true_iff.mp h
  obtain ⟨v,w⟩ := Bool.and_eq_true_iff.mp j
  obtain ⟨e,a⟩ := Bool.and_eq_true_iff.mp v
  have g : Good q.k d := of_decide_eq_true e
  refine ⟨faithful (affine g cmp) m,a,?_⟩
  intro k
  subst cmp
  exact of_decide_eq_true w

open Rank Rank.Point
variable {α : Type} {R : Point α → Point α → Prop} {N : Int}
variable {L : List (Point α → Int)} {q : Input} {d : Offer}

theorem incomparable (ord : Strict R) (ls : Enumerates R (N+2) L)
    (xy : ¬R x y) (yx : ¬R y x) (h : Valid q) (v : fits false q d = true) :
    0 ≤ Finite.tally L (earn R N q.fees d.price) :=
  erasure ord ls xy yx h (cert v).1

theorem comparable (ord : Strict R) (ls : Enumerates R (N+2) L)
    (xy : R x y) (h : OrderedValid q) (v : fits true q d = true) :
    0 ≤ Finite.tally L (earn R N q.fees d.price) :=
  ordered_erasure ord ls xy h (cert v).1 ((cert v).2.2 rfl)

#print axioms Insertion.Offer.incomparable
#print axioms Insertion.Offer.comparable
end Offer
end Insertion
