import NOTT.Ledger

/- Lemma 8 by intersection. A sample is a pair consisting of an
   extension and a prefix length. The two sample indices below run
   from 0 through lastSample and 0 through a.last, inclusively.
   Last probabilities on J and I ∩ J are in units of N/10.
   Uniformity, the rank and wait identities, and monotonicity on ideals
   are hypotheses. All summation, shifting and comparison is proved. -/
namespace Ledger.Overlap
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 12000

theorem sum_mono {m : Nat} {f g : Nat → Int}
    (p : ∀ i, i ≤ m → f i ≤ g i) : total f m ≤ total g m := by
  induction m with
  | zero => exact p 0 (Nat.le_refl _)
  | succ m ih =>
    rw [total,total]
    exact Int.add_le_add (ih fun i e => p i (by omega)) (p (m+1) (Nat.le_refl _))

theorem sum_eq {m : Nat} {f g : Nat → Int}
    (p : ∀ i, i ≤ m → f i = g i) : total f m = total g m :=
  Int.le_antisymm (sum_mono fun i e => by have t := p i e; omega)
                  (sum_mono fun i e => by have t := p i e; omega)

theorem plus (f g : Nat → Int) (m : Nat) :
    total (fun i => f i + g i) m = total f m + total g m := by
  induction m with
  | zero => rfl
  | succ m ih => rw [total,total,total,ih]; omega

theorem factor (c : Int) (f : Nat → Int) (m : Nat) :
    total (fun i => c*f i) m = c*total f m := by
  induction m with
  | zero => rfl
  | succ m ih => rw [total,total,ih,Int.mul_add]

theorem scalar (c : Int) (m : Nat) :
    total (fun _ => c) m = ((m:Int)+1)*c := by
  induction m with
  | zero => simp [total]
  | succ m ih => simp only [total,ih,Int.natCast_succ,Int.add_mul,Int.one_mul]

theorem exchange (f : Nat → Nat → Int) (m n : Nat) :
    total (fun j => total (fun i => f i j) m) n =
    total (fun i => total (f i) n) m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    conv => lhs; arg 1; ext j; rw [total]
    rw [plus,ih,total]

def bit (b : Bool) : Int := if b then 1 else 0

structure Matrix where
  endRow : Nat
  copies : Int
  present : Nat → Nat → Bool
  prob : Nat → Nat → Int
  joint : Nat → Nat → Int

def hit (x : Matrix) (r j : Nat) := bit (x.present r j)
def active (x : Matrix) (r j : Nat) := bit (decide (0 < x.prob r j))
def ov (a : Data) (x : Matrix) (r j : Nat) := min (a.L j) (x.prob r j)
def mass (a : Data) := total a.L a.last
def size (a : Data) := (a.last:Int)+1

/-- copies is the number of extensions. offset equals copies*(|P|-m).
    The rank identity is the count of prefixes containing a point.
    The support bound counts the positions before its first successor. -/
def offset (a : Data) (x : Matrix) := ((x.endRow:Int)+1) - x.copies*size a

structure Assumptions (a : Data) (x : Matrix) : Prop where
  copies : 0 < x.copies
  subsetI : ∀ r j, r ≤ x.endRow → j ≤ a.last →
    x.present r j = true → a.L j ≤ x.joint r j
  subsetJ : ∀ r j, r ≤ x.endRow → j ≤ a.last →
    x.prob r j ≤ x.joint r j
  nonneg : ∀ r j, r ≤ x.endRow → j ≤ a.last → 0 ≤ x.prob r j
  intersection : ∀ r, r ≤ x.endRow → total (x.joint r) a.last ≤ mass a
  uniform : ∀ j, j ≤ a.last →
    total (fun r => x.prob r j) x.endRow = x.copies * mass a
  expectation : ∀ j, j ≤ a.last →
    x.copies*a.G j = 1000000 * total (fun r => ov a x r j) x.endRow
  rank : ∀ j, j ≤ a.last →
    1000000*a.N * total (fun r => hit x r j) x.endRow =
    1000000*a.N * offset a x + x.copies*(1000000*a.N+10*a.D+a.T j)
  wait : ∀ j, j ≤ a.last →
    1000000*a.N * total (fun r => active x r j) x.endRow ≤ x.copies*a.U j

structure Weights (a : Data) : Prop where
  positive : 0 < a.N
  probability : ∀ j, j ≤ a.last → 0 ≤ a.L j
  normalize : 10 * total a.L a.last = a.N

variable {a : Data} {x : Matrix} (e : Weights a) (h : Assumptions a x)
include e h

theorem pointwise {r j : Nat} (hr : r ≤ x.endRow) (hj : j ≤ a.last) :
    a.L j*hit x r j + x.prob r j ≤ x.joint r j + ov a x r j := by
  have u := h.subsetJ r j hr hj
  have v := h.nonneg r j hr hj
  have w := e.probability j hj
  unfold hit bit ov
  by_cases yes : x.present r j = true
  · have p := h.subsetI r j hr hj yes
    rw [if_pos yes,Int.mul_one]
    omega
  · rw [if_neg yes,Int.mul_zero]
    omega

theorem row (r : Nat) (hr : r ≤ x.endRow) :
    total (fun j => a.L j*hit x r j) a.last + total (x.prob r) a.last ≤
    mass a + total (ov a x r) a.last := by
  have t := h.intersection r hr
  apply Int.le_trans _ (Int.add_le_add_right t (total (ov a x r) a.last))
  rw [←plus,←plus]
  exact sum_mono fun j hj => pointwise e h hr hj

theorem unit (j : Nat) (hj : j ≤ a.last) : a.G j ≤ 100000*a.N := by
  have t : total (fun r => ov a x r j) x.endRow ≤ total (fun r => x.prob r j) x.endRow :=
    sum_mono fun _ _ => Int.min_le_right _ _
  rw [h.uniform j hj] at t
  apply Int.le_of_mul_le_mul_left _ h.copies
  rw [h.expectation j hj,←e.normalize]
  have z := Int.mul_le_mul_of_nonneg_left t (by decide : (0:Int) ≤ 1000000)
  unfold mass at z
  rw [Int.mul_left_comm] at z
  rw [←Int.mul_assoc 100000]
  exact z

theorem support {r j : Nat} (hr : r ≤ x.endRow) (hj : j ≤ a.last) :
    ov a x r j ≤ a.L j * active x r j := by
  have u := h.nonneg r j hr hj
  have v := e.probability j hj
  unfold active bit ov
  by_cases yes : 0 < x.prob r j
  · simp [yes]; omega
  · simp [yes]; omega

theorem wait (j : Nat) (hj : j ≤ a.last) : a.G j*a.N ≤ a.U j*a.L j := by
  have q : total (fun r => ov a x r j) x.endRow ≤
      total (fun r => a.L j*active x r j) x.endRow :=
    sum_mono fun _ hr => support e h hr hj
  rw [factor] at q
  have t := Int.mul_le_mul_of_nonneg_left q (Int.le_of_lt e.positive)
  have b := Int.mul_le_mul_of_nonneg_left t (by decide : (0:Int) ≤ 1000000)
  have v := Int.mul_le_mul_of_nonneg_right (h.wait j hj) (e.probability j hj)
  apply Int.le_of_mul_le_mul_left _ h.copies
  rw [←Int.mul_assoc,h.expectation j hj]
  simp only [Int.mul_comm,Int.mul_left_comm,Int.mul_assoc] at b v ⊢
  exact Int.le_trans b v

#print axioms row
#print axioms unit
#print axioms wait

def count (x : Matrix) (j : Nat) := total (fun r => hit x r j) x.endRow
def common (a : Data) (x : Matrix) (j : Nat) := total (fun r => ov a x r j) x.endRow

theorem pool :
    total (fun j => a.L j * count x j) a.last ≤
      offset a x * mass a + total (common a x) a.last := by
  have p : total (fun r => total (fun j => a.L j*hit x r j) a.last +
         total (x.prob r) a.last) x.endRow ≤
      total (fun r => mass a + total (ov a x r) a.last) x.endRow :=
    sum_mono fun r hr => row e h r hr
  rw [plus,plus,scalar,
      ←exchange (fun r j => a.L j*hit x r j) x.endRow a.last,
      ←exchange x.prob x.endRow a.last,
      ←exchange (ov a x) x.endRow a.last] at p
  have f : total (fun j => total (fun r => a.L j*hit x r j) x.endRow) a.last =
      total (fun j => a.L j * count x j) a.last :=
    sum_eq fun _ _ => factor _ _ _
  have b : total (fun j => total (fun r => x.prob r j) x.endRow) a.last =
      total (fun _ => x.copies * mass a) a.last :=
    sum_eq (fun j hj => h.uniform j hj)
  rw [f,b,scalar,Int.mul_left_comm ((a.last:Int)+1),←Int.mul_assoc x.copies] at p
  unfold offset size common
  rw [Int.sub_mul]
  omega
#print axioms pool

omit e in
theorem occupancy :
    1000000*a.N * total (fun j => a.L j * count x j) a.last =
      1000000*a.N * (offset a x * mass a) +
      x.copies*((1000000*a.N+10*a.D)*mass a +
        total (fun j => a.T j*a.L j) a.last) := by
  unfold mass
  rw [←factor,←factor (offset a x),←factor (1000000*a.N+10*a.D),←plus,
      ←factor,←factor,←plus]
  apply sum_eq
  intro j hj
  have p := congrArg (fun q : Int => q*a.L j) (h.rank j hj)
  unfold count
  dsimp -failIfUnchanged only at p
  simp only [Int.add_mul,Int.mul_add,Int.mul_comm,Int.mul_left_comm,Int.mul_assoc] at p ⊢
  exact p

omit e in
theorem overlap_sum :
    1000000*a.N * total (common a x) a.last = x.copies*(total a.G a.last*a.N) := by
  rw [←Int.mul_assoc x.copies,Int.mul_comm (x.copies*total a.G a.last) a.N,Int.mul_comm 1000000,
    Int.mul_assoc,←factor,←factor x.copies]
  apply congrArg (fun z => a.N*z)
  exact sum_eq (fun j hj => (h.expectation j hj).symm)

theorem weighted :
    (a.D+100000*a.N)*a.N + total (fun j => a.T j*a.L j) a.last ≤
    total a.G a.last*a.N := by
  have norm : (1000000*a.N + 10*a.D)*mass a = (a.D+100000*a.N)*a.N := by
    have v : 10*mass a = a.N := e.normalize
    rw [show 1000000*a.N + 10*a.D = (a.D+100000*a.N)*10 by omega,
        Int.mul_assoc,v]
  have n : 0 ≤ 1000000*a.N := by have z := e.positive; omega
  have p := Int.mul_le_mul_of_nonneg_left (pool e h) n
  rw [occupancy h,Int.mul_add (1000000*a.N),overlap_sum h,norm] at p
  apply Int.le_of_mul_le_mul_left _ h.copies
  omega

omit e in
theorem facts (g : Estimates a) : Facts a := by
  have z : Weights a := ⟨g.positive,g.probability,g.normalize⟩
  exact ⟨g,weighted z h,unit z h,wait z h⟩
#print axioms weighted
#print axioms facts
end Ledger.Overlap
