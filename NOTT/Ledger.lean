import NOTT.SpanStep
import NOTT.Raw1

/- A table-free interface for Appendix E. A common denominator N clears
   all rational quantities. T, U, W and C are in 10^6*N units, G, F and
   D in 10^5*N units, L in N/10 units. Here last=m-1. The entry at
   last+1 needs only the upper rank bound and the lower wait bound. -/
namespace Ledger
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 12000
open SpanStep

structure Data where
  N : Int
  D : Int
  W : Int
  last : Nat
  T : Nat → Int
  U : Nat → Int
  G : Nat → Int
  L : Nat → Int
  F : Nat → Int
  C : Nat → Int

/-- Sum with inclusive upper index. -/
def total (f : Nat → Int) : Nat → Int
  | 0 => f 0
  | j+1 => total f j + f (j+1)

def budget (a : Data) : Nat → Int
  | 0 => a.F 0 - 45000*a.N
  | j+1 => budget a j + max (a.F (j+1)) 0

def kept (a : Data) (j : Nat) := j = 0 ∨ 0 < a.F j

/-- The three analytic upper bounds at every index with positive F.
    The universal inequalities for the prices are in Raw1. -/
structure Costs (a : Data) (k : Nat) : Prop where
  rates : Rect1.Bridge.Prices a.N (a.T (k+1)-a.T k) (a.U k) (a.U (k+1)) (a.C (k+1))
  forward : a.G (k+1)*a.N ≤ 62100*a.N*a.N +
    (a.T (k+1)-a.T k-225000*a.N)*a.L (k+1)
  capped : a.G (k+1)*a.N ≤ 33370*a.N*a.N +
    (a.C (k+1)+a.T (k+1)-a.T k)*a.L (k+1)

/-- Inputs before the loss of nonpositive terms, the choice of any
    kept indices, and the entire three-pass certificate calculation. -/
structure Estimates (a : Data) : Prop where
  positive : 0 < a.N
  initialD : a.D ≤ 2000000*a.N
  initialW : a.W ≤ 250000000*a.N
  incident : 19000000*a.N ≤ a.W →
    min (4593800000*a.N) (477300000*a.N + 93*a.W) ≤ 1000000000*a.N + 10000*a.D
  zero : a.T 0 = 0
  ceiling : ∀ j, j ≤ a.last+1 → a.T j ≤ mul (j*1000000) a.N
  floor : ∀ j, j ≤ a.last → mul (j*1000000) a.N - 20*a.D ≤ a.T j
  short : ∀ r i, r+i ≤ a.last → mul (Skips3.weak i) a.N ≤ a.T (r+i) - a.T r
  strong : a.D ≤ 149000*a.N → ∀ k, k < a.last → 0 < a.F (k+1) →
    Outside a.N k a.T a.U
  low : ∀ j, j ≤ a.last+1 → 1000000*a.N ≤ a.U j
  high : ∀ j, j ≤ a.last → a.U j ≤ a.W
  space : ∀ j, j ≤ a.last → ∀ u w : Nat, 1000000 ≤ u → 1000000 ≤ w →
    mul u a.N ≤ a.U j → mul w a.N ≤ a.U (j+1) →
    mul (Rect1.gap u w) a.N ≤ a.T (j+1) - a.T j
  probability : ∀ j, j ≤ a.last → 0 ≤ a.L j
  normalize : 10 * total a.L a.last = a.N
  value : ∀ j, j ≤ a.last → a.F j*a.N = a.G j*a.N - (a.T j+550000*a.N)*a.L j
  prices : ∀ k, k < a.last → 0 < a.F (k+1) → Costs a k

/-- The remaining three inputs follow from the intersection argument in Overlap. -/
structure Facts (a : Data) : Prop extends Estimates a where
  weighted : (a.D+100000*a.N)*a.N + total (fun j => a.T j*a.L j) a.last ≤
    total a.G a.last*a.N
  unit : ∀ j, j ≤ a.last → a.G j ≤ 100000*a.N
  wait : ∀ j, j ≤ a.last → a.G j*a.N ≤ a.U j*a.L j

variable {a : Data}

theorem sum_value (h : Facts a) (j : Nat) (hj : j ≤ a.last) :
    total a.F j*a.N = total a.G j*a.N - total (fun i => a.T i*a.L i) j -
                        550000*a.N*total a.L j := by
  induction j with
  | zero =>
    simp only [total]
    have x := h.value 0 hj
    rw [Int.add_mul] at x
    omega
  | succ j ih =>
    have x := h.value (j+1) hj
    have y := ih (by omega)
    rw [Int.add_mul] at x
    simp only [total,Int.add_mul,Int.mul_add]
    omega

theorem discard (a : Data) (j : Nat) : total a.F j - 45000*a.N ≤ budget a j := by
  induction j with
  | zero => simp [total,budget]
  | succ j ih =>
    rw [total,budget]
    omega

/-- Equation (39). The weighted inequality is in its unshifted form. -/
theorem kept_sum (h : Facts a) : a.D ≤ budget a a.last := by
  apply Int.le_trans _ (discard a a.last)
  apply Int.le_of_mul_le_mul_right _ h.positive
  have s := sum_value h a.last (Nat.le_refl _)
  have w := h.weighted
  have n := congrArg (fun t : Int => 55000*a.N*t) h.normalize
  change 55000*a.N*(10*total a.L a.last) = 55000*a.N*a.N at n
  rw [Int.mul_comm 10,←Int.mul_assoc] at n
  simp only [Int.sub_mul,Int.add_mul,Int.mul_assoc] at s w n ⊢
  have h10 : a.N*(total a.L a.last*10) = 10*(a.N*total a.L a.last) := by
    rw [←Int.mul_assoc,Int.mul_comm _ 10]
  rw [h10] at n
  omega

theorem last_kept (a : Data) (j : Nat) :
    ∃ r, r ≤ j ∧ kept a r ∧ budget a r = budget a j := by
  induction j with
  | zero => exact ⟨0,Nat.le_refl _,.inl rfl,rfl⟩
  | succ j ih =>
    by_cases p : 0 < a.F (j+1)
    · exact ⟨j+1,Nat.le_refl _,.inr p,rfl⟩
    obtain ⟨r,e,t,s⟩ := ih
    refine ⟨r,by omega,t,?_⟩
    rw [budget]
    omega

#print axioms kept_sum
#print axioms last_kept

theorem lower (h : Facts a) {j d : Nat} (hj : j ≤ a.last)
    (hd : 20*a.D ≤ mul d a.N) :
    mul (max (Skips3.weak j) (j*1000000-d)) a.N ≤ a.T j := by
  have short := h.short 0 j (by omega)
  rw [Nat.zero_add,h.zero,Int.sub_zero] at short
  apply both short
  have p := h.floor j hj
  by_cases le : d ≤ j*1000000
  · unfold mul at *
    rw [Int.ofNat_sub le,Int.sub_mul]
    omega
  · rw [Nat.sub_eq_zero_of_le (by omega : j*1000000 ≤ d)]
    exact Int.le_trans (mono (Int.le_of_lt h.positive) (Nat.zero_le _)) short

theorem live (h : Facts a) (j : Nat) (hj : j ≤ a.last) (p : 0 < a.F j) :
    a.T j+550000*a.N < a.U j := by
  have e := h.value j hj
  have w := h.wait j hj
  have z := Int.mul_pos p h.positive
  by_cases y : a.U j ≤ a.T j+550000*a.N
  · have c := Int.mul_le_mul_of_nonneg_right y (h.probability j hj)
    omega
  · omega

theorem precedes (h : Facts a) (k : Nat) (hk : k < a.last)
    (p : 0 < a.F (k+1)) : a.T k+550000*a.N < a.W := by
  have e := h.short k 1 hk
  have w := live h (k+1) hk p
  have t := h.high (k+1) hk
  have b := Int.le_of_lt h.positive
  change 664650*a.N ≤ a.T (k+1)-a.T k at e
  omega

theorem gap1 (h : Facts a) {r u : Nat} (hr : r ≤ a.last)
    (hu : 1000000 ≤ u) (lo : mul u a.N ≤ a.U r) :
    mul (Skips3.gap u) a.N ≤ a.T (r+1)-a.T r := by
  have t := h.space r hr u 1000000 hu (Nat.le_refl _) lo (h.low _ (by omega))
  have g : Rect1.gap u 1000000 = Skips3.gap u := by
    unfold Rect1.gap Skips3.gap
    rw [Nat.max_eq_left hu]
  rw [g] at t
  exact t

theorem early (h : Facts a) {r k u : Nat} (hr : r < k) (hk : k ≤ a.last)
    (hu : 1000000 ≤ u) (lo : mul u a.N ≤ a.U r) :
    a.T r + mul (max (Skips3.weak (k-r)) (Skips3.gap u + Skips3.weak (k-r-1))) a.N ≤ a.T k := by
  have e := h.short r (k-r) (by omega)
  have t := h.short (r+1) (k-r-1) (by omega)
  rw [show r+(k-r)=k by omega] at e
  rw [show r+1+(k-r-1)=k by omega] at t
  have v := gap1 h (by omega : r ≤ a.last) hu lo
  have b := both e (show mul (Skips3.gap u + Skips3.weak (k-r-1)) a.N ≤ a.T k - a.T r by
    rw [add]; omega)
  omega

theorem late (h : Facts a) (hd : a.D ≤ 149000*a.N)
    {r k u : Nat} (hr : r < k) (hk : k < a.last) (p : 0 < a.F (k+1))
    (hu : 1000000 ≤ u) (lo : mul u a.N ≤ a.U r) :
    a.T r + mul (Skips3.improved u (Skips3.gap u) (k-r)) a.N ≤ a.T k := by
  have v := gap1 h (by omega : r ≤ a.last) hu lo
  have e := SpanStep.skip (h.strong hd k hk p) (Int.le_of_lt h.positive) hr lo v
  omega

theorem start (h : Facts a) :
    budget a 0 ≤ 55000*a.N-550000*a.L 0 ∧
    budget a 0*a.N ≤ (-45000)*a.N*a.N+(a.U 0-550000*a.N)*a.L 0 := by
  have v := h.value 0 (Nat.zero_le _)
  have w := h.wait 0 (Nat.zero_le _)
  have u := h.unit 0 (Nat.zero_le _)
  rw [h.zero,Int.zero_add,Int.mul_right_comm 550000] at v
  have z : a.F 0 = a.G 0 - 550000*a.L 0 :=
    Int.eq_of_mul_eq_mul_right (Int.ne_of_gt h.positive) (by rw [Int.sub_mul];exact v)
  simp only [budget,Int.sub_mul,Int.neg_mul,Int.mul_right_comm 550000 a.N]
  constructor <;> omega

theorem four (h : Facts a) {k : Nat} (hk : k < a.last) (p : 0 < a.F (k+1)) :
    let x := budget a (k+1) - budget a k
    let l := a.L (k+1)
    x*a.N ≤ (a.U (k+1)-a.T (k+1)-550000*a.N)*l ∧
    x*a.N ≤ 100000*a.N*a.N - (a.T (k+1)+550000*a.N)*l ∧
    x*a.N ≤ 62100*a.N*a.N - (a.T k+775000*a.N)*l ∧
    x*a.N ≤ 33370*a.N*a.N + (a.C (k+1)-a.T k-550000*a.N)*l := by
  have diff : budget a (k+1)-budget a k = a.F (k+1) := by rw [budget]; omega
  have v := h.value (k+1) hk
  have w := h.wait (k+1) hk
  have u := Int.mul_le_mul_of_nonneg_right (h.unit (k+1) hk) (Int.le_of_lt h.positive)
  have z := (h.prices k hk p).forward
  have b := (h.prices k hk p).capped
  dsimp -failIfUnchanged only
  rw [diff]
  simp only [Int.add_mul,Int.sub_mul,Int.mul_assoc] at v z w u b ⊢
  omega

#print axioms early
#print axioms late
#print axioms four
end Ledger
