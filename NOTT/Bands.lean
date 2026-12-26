import NOTT.IntegerPoly
import NOTT.Insertion

/- Exact counts of slot differences. The strip estimate subtracts the
   original overlap from both intervals, with any surplus charged to
   a strictly smaller rectangle when the original overlap is positive. -/
namespace Insertion
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 16000

theorem sum_add (f g : Int → Int) (n : Nat) :
    sum (fun j => f j + g j) n = sum f n + sum g n := by
  induction n with
  | zero => simp [sum]
  | succ n ih => simp only [sum,ih]; omega

theorem sum_sub (f g : Int → Int) (n : Nat) :
    sum (fun j => f j - g j) n = sum f n - sum g n := by
  induction n with
  | zero => simp [sum]
  | succ n ih => simp only [sum,ih]; omega

theorem sum_const (z : Int) (n : Nat) : sum (fun _ => z) n = ↑n*z := by
  induction n with
  | zero => simp [sum]
  | succ n ih => rw [sum,ih,Int.natCast_succ,Int.add_mul,Int.one_mul]

theorem sum_le {f g : Int → Int} {n : Nat} (h : ∀ j : Nat, j < n → f ↑j ≤ g ↑j) :
    sum f n ≤ sum g n := by
  induction n with
  | zero => exact Int.le_refl _
  | succ n ih =>
    rw [sum,sum]
    exact Int.add_le_add (ih (fun j a => h j (by omega))) (h n (by omega))

theorem double_add (f g : Int → Int) (m n : Nat) (s : Int) :
    double (fun z => f z + g z) m n s = double f m n s + double g m n s := by
  unfold double
  simp only [sum_add]

theorem double_sub (f g : Int → Int) (m n : Nat) (s : Int) :
    double (fun z => f z - g z) m n s = double f m n s - double g m n s := by
  unfold double
  simp only [sum_sub]

theorem double_linear (k : Int) (f : Int → Int) (m n : Nat) (s : Int) :
    double (fun z => k*f z) m n s = k*double f m n s := by
  unfold double
  simp only [sum_linear]

theorem double_const (k : Int) (m n : Nat) (s : Int) :
    double (fun _ => k) m n s = ↑m*(↑n*k) := by
  unfold double
  rw [sum_const,sum_const]

theorem double_le {f g : Int → Int} (h : ∀ z, f z ≤ g z) (m n : Nat) (s : Int) :
    double f m n s ≤ double g m n s :=
  sum_le (fun _ _ => sum_le (fun _ _ => h _))

theorem sum_double (f : Int → Int → Int) (l m n : Nat) (s : Int) :
    double (fun z => sum (fun j => f j z) l) m n s = sum (fun j => double (f j) m n s) l := by
  induction l with
  | zero => simp only [sum,double_const,Int.mul_zero]
  | succ l ih =>
    simp only [sum]
    rw [double_add (fun z => sum (fun j => f j z) l) (f ↑l),ih]

namespace Bands

def atSlot (k z : Int) : Int := if z = k then 1 else 0
def negative (z : Int) : Int := if z < 0 then 1 else 0
def near (k z : Int) : Int := if 0 < z ∧ z ≤ k then 1 else 0
def below (k z : Int) : Int := if -k ≤ z ∧ z < 0 then 1 else 0

theorem delta (k : Int) : Second (atSlot k) (fun z => 6*pos (z-k)) := by
  intro z
  simp only [atSlot,pos]
  split <;> omega

theorem count (k : Int) (m n : Nat) (s : Int) :
    double (atSlot k) m n s = common ↑m ↑n (s-k) := by
  have u := telescope (delta k) m n s
  simp only [corners,pos] at u
  unfold common
  omega

theorem near_sum (k : Nat) (z : Int) :
    near ↑k z = sum (fun j => atSlot (j+1) z) k := by
  induction k with
  | zero =>
    simp only [near,Int.ofNat_zero,sum]
    split <;> omega
  | succ k ih =>
    rw [sum, ← ih,Int.natCast_succ]
    unfold near atSlot
    split <;> split <;> split <;> omega

theorem below_sum (k : Nat) (z : Int) :
    below ↑k z = sum (fun j => atSlot (-(j+1)) z) k := by
  induction k with
  | zero =>
    simp only [below,Int.ofNat_zero,sum]
    split <;> omega
  | succ k ih =>
    rw [sum, ← ih,Int.natCast_succ]
    unfold below atSlot
    split <;> split <;> split <;> omega

theorem near_total (k m n : Nat) (s : Int) :
    double (near ↑k) m n s = sum (fun j => common ↑m ↑n (s-(j+1))) k := by
  rw [funext (near_sum k), sum_double (fun j => atSlot (j+1))]
  simp only [count]

theorem below_total (k m n : Nat) (s : Int) :
    double (below ↑k) m n s = sum (fun j => common ↑m ↑n (s+(j+1))) k := by
  rw [funext (below_sum k), sum_double (fun j => atSlot (-(j+1)))]
  simp only [count,Int.sub_eq_add_neg,Int.neg_neg]

theorem near_rectangle (k m n : Nat) (s : Int) :
    double (near ↑k) m n s ≤ (↑m:Int)*↑n := by
  have h : ∀ z, near ↑k z ≤ 1 := by
    intro z
    unfold near
    split <;> omega
  have t := double_le (g:=fun _ => 1) h m n s
  rwa [double_const,Int.mul_one] at t

theorem left_lower (m n : Nat) (s : Int) :
    common ↑m ↑n s * (common ↑m ↑n s - 1) ≤ 2 * double negative m n s := by
  let o := common ↑m ↑n s
  let k := o.toNat
  have e : (↑k : Int) = o := by unfold k o common; omega
  have step : ∀ j : Nat, j < k → o-(↑j+1) ≤ common ↑m ↑n (s+(↑j+1)) := by
    intro j hj
    unfold o common
    omega
  have h := sum_le (f:=fun j => o-(j+1)) (g:=fun j => common ↑m ↑n (s+(j+1))) step
  rw [sum_sub (fun _ => o) (fun j => j+1), sum_const, ← below_total, e] at h
  have l := sum_raw k
  rw [e] at l
  have t : ∀ z, below ↑k z ≤ negative z := by
    intro z
    unfold below negative
    split <;> split <;> omega
  have v := double_le t m n s
  rw [e] at v
  change o * (o - 1) ≤ 2 * double negative m n s
  rw [Int.mul_sub,Int.mul_one]
  rw [Int.mul_add,Int.mul_one] at l
  omega

theorem strip_upper (k m n : Nat) (s : Int) :
    double (near ↑k) m n s ≤
      (↑k:Int)*common ↑m ↑n s + (↑m-common ↑m ↑n s)*(↑n-common ↑m ↑n s) := by
  let o := common ↑m ↑n s
  let a := (↑m-o).toNat
  let b := (↑n-o).toNat
  have ea : (↑a:Int) = ↑m-o := by unfold a o common; omega
  have eb : (↑b:Int) = ↑n-o := by unfold b o common; omega
  have f : 0 ≤ o := by unfold o common; omega
  have step : ∀ j : Nat, j < k →
      common ↑m ↑n (s-(↑j+1)) ≤ o+common ↑a ↑b (s-(↑j+1)) := by
    intro j hj
    unfold common
    omega
  have t := sum_le (n:=k) (f:=fun j => common ↑m ↑n (s-(j+1)))
      (g:=fun j => o+common ↑a ↑b (s-(j+1))) step
  rw [sum_add (fun _ => o) (fun j => common ↑a ↑b (s-(j+1))),sum_const,
      ← near_total,← near_total] at t
  have v := near_rectangle k a b s
  rw [ea,eb] at v
  exact Int.le_trans t (Int.add_le_add_left v _)

/-- On a negative difference the extra payment is 3v. At a tie it is
    4v + k*D. On positive differences it is v, discounted by D for the
    first k diagonals. -/
def extra (v D k z : Int) : Int :=
  v + (2*v)*negative z + (3*v+k*D)*atSlot 0 z - D*near k z

theorem extra_val (v D : Int) (k m n : Nat) (s : Int) :
    double (extra v D ↑k) m n s =
      ↑m*(↑n*v) + (2*v)*double negative m n s +
      (3*v+↑k*D)*common ↑m ↑n s - D*double (near ↑k) m n s := by
  unfold extra
  rw [double_sub (fun z => v+(2*v)*negative z+(3*v+↑k*D)*atSlot 0 z)
        (fun z => D*near ↑k z),
      double_add (fun z => v+(2*v)*negative z) (fun z => (3*v+↑k*D)*atSlot 0 z),
      double_add (fun _ => v) (fun z => (2*v)*negative z),
      double_const,double_linear (2*v) negative,
      double_linear (3*v+↑k*D) (atSlot 0),double_linear D (near ↑k),count,Int.sub_zero]

theorem arithmetic {v D k m n o l q : Int} (hD : 0 ≤ D) (hv : D ≤ v)
    (hm : o ≤ m) (hn : o ≤ n) (hl : o*(o-1) ≤ 2*l)
    (hq : q ≤ k*o+(m-o)*(n-o)) :
    v*(m+n+2)*o ≤ m*(n*v)+(2*v)*l+(3*v+k*D)*o-D*q := by
  have p := Int.mul_nonneg (show 0 ≤ v-D by omega)
    (Int.mul_nonneg (show 0 ≤ m-o by omega) (show 0 ≤ n-o by omega))
  have u := Int.mul_nonneg (show 0 ≤ v by omega) (show 0 ≤ 2*l-o*(o-1) by omega)
  have t := Int.mul_nonneg hD (show 0 ≤ k*o+(m-o)*(n-o)-q by omega)
  have a : m*(n*v)+(2*v)*l+(3*v+k*D)*o-D*q =
    v*(m+n+2)*o + (v-D)*((m-o)*(n-o)) + v*(2*l-o*(o-1)) +
    D*(k*o+(m-o)*(n-o)-q) := by ipoly
  omega

theorem recovery {v D : Int} (hD : 0 ≤ D) (hv : D ≤ v) (k m n : Nat) (s : Int) :
    v*(↑m+↑n+2)*common ↑m ↑n s ≤ double (extra v D ↑k) m n s := by
  rw [extra_val]
  apply arithmetic hD hv _ _ (left_lower m n s) (strip_upper k m n s) <;> unfold common <;> omega

#print axioms Insertion.Bands.recovery
end Bands
end Insertion
