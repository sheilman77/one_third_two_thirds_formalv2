import Lean

/- Appendix A. A two-insertion test, in the integer units of the row.
   The sum is over half-open intervals, including the empty case.
   H is six times a discrete second primitive. This normalization
   keeps every coefficient in the ordinary polynomial basis integral. -/
namespace Insertion
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 12000

def sum (f : Int → Int) : Nat → Int
  | 0 => 0
  | i+1 => sum f i + f (↑i)

/-- Both possible orders are included at a common slot. Subtract U in
    the price function, whose arguments are nonzero signed distances. -/
def both (price : Int → Int) (z : Int) : Int :=
  (if 0 ≤ z then price (z+1) else 0) + (if z ≤ 0 then price (z-1) else 0)

def ordered (price : Int → Int) (z : Int) : Int :=
  if 0 ≤ z then price (z+1) else 0

def double (f : Int → Int) (m n : Nat) (s : Int) : Int :=
  sum (fun u => sum (fun j => f (s+j-u)) n) m

def common (m n s : Int) := max 0 (min m (s+n) - max 0 s)
def pos (x : Int) := max x 0
def tri2 (x : Int) := pos x * (pos x + 1)

structure Fees where
  my : Int
  mx : Int
  loss : Int
  wx : Int
  wy : Int
  ax : Int
  ay : Int
  by2 : Int
  cy : Int
  deriving Repr, DecidableEq

def px (r : Fees) (j : Int) := 2*r.wx*j + r.ax*min j 22
def py (r : Fees) (j : Int) :=
  2*r.wy*j + r.ay*min j 22 + r.by2*min j 2 + r.cy*min j 5

def waits (p : Int → Int) (a : Nat) (b o : Int) :=
  b * sum (fun i => p (i+1)) a + o * p (↑a+1)

/-- The unsimplified left side of (26) less its right side, before
    averaging. A row is completely specified by its fees and F. -/
def total (r : Fees) (f : Int → Int) (m n : Nat) (s : Int) :=
  double f m n s + r.mx * ↑n + r.my * ↑m +
    r.loss * ↑m * sum (fun j => pos (s+j-↑m+1)) n -
    waits (px r) m ↑n (common ↑m ↑n s) - waits (py r) n ↑m (common ↑m ↑n s)

def cap2 (a b o c : Int) :=
  b * (tri2 a - tri2 (a-c)) + 2*o * min (a+1) c

def charge (r : Fees) (m n o : Int) :=
  6*(r.mx*n+r.my*m) - 6*(r.wx*(m+1)+r.wy*(n+1))*(m*n+2*o) -
  3*r.ax*cap2 m n o 22 - 3*r.ay*cap2 n m o 22 -
  3*r.by2*cap2 n m o 2 - 3*r.cy*cap2 n m o 5

def corners (h : Int → Int) (m n s : Int) :=
  h (s+n) + h (s-m) - h (s+n-m) - h s

def rectangle (r : Fees) (h : Int → Int) (m n s : Int) :=
  corners h m n s + charge r m n (common m n s) +
  3*r.loss*m*(tri2 (s+n-m) - tri2 (s-m))

def Second (f h : Int → Int) : Prop :=
  ∀ z, h (z+1) - 2*h z + h (z-1) = 6*f z

theorem sum_diff (g : Int → Int) (n : Nat) :
    sum (fun j => g (j+1) - g j) n = g ↑n - g 0 := by
  induction n with
  | zero => simp [sum]
  | succ n ih => rw [sum,ih,Int.natCast_succ]; omega

theorem sum_ext {f g : Int → Int} (h : ∀ j : Nat, f ↑j = g ↑j) (n : Nat) :
    sum f n = sum g n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sum,sum,ih,h]

theorem sum_linear (c : Int) (f : Int → Int) (n : Nat) :
    sum (fun j => c*f j) n = c*sum f n := by
  induction n with
  | zero => simp [sum]
  | succ n ih => rw [sum,sum,ih,Int.mul_add]

theorem one_sum {f h : Int → Int} (e : Second f h) (n : Nat) (s u : Int) :
    6 * sum (fun j => f (s+j-u)) n =
    (h (s+↑n-u) - h (s+↑n-u-1)) - (h (s-u) - h (s-u-1)) := by
  rw [← sum_linear]
  have t := sum_diff (fun i => h (s+i-u) - h (s+i-u-1)) n
  simp only [Int.add_zero] at t
  rw [← t]
  apply sum_ext
  intro j
  rw [show s+(↑j+1)-u = s+↑j-u+1 by omega, show s+↑j-u+1-1 = s+↑j-u by omega]
  have a := e (s+↑j-u)
  omega

theorem telescope {f h : Int → Int} (e : Second f h) (m n : Nat) (s : Int) :
    6 * double f m n s = corners h ↑m ↑n s := by
  unfold double
  rw [← sum_linear]
  have t := sum_diff (fun u => h (s-u) - h (s+↑n-u)) m
  simp only [Int.sub_zero] at t
  have v : sum (fun u => 6*sum (fun j => f (s+j-u)) n) m =
      sum (fun u => (h (s-(u+1)) - h (s+↑n-(u+1))) - (h (s-u) - h (s+↑n-u))) m := by
    apply sum_ext
    intro i
    rw [one_sum e, show s-(↑i+1) = s-↑i-1 by omega, show s+↑n-(↑i+1) = s+↑n-↑i-1 by omega]
    omega
  rw [v,t]
  unfold corners
  omega

theorem tri_step (t : Int) : tri2 (t+1) - tri2 t = 2*pos (t+1) := by
  unfold tri2 pos
  by_cases ht : 0 ≤ t
  · rw [Int.max_eq_left (show 0 ≤ t+1 by omega), Int.max_eq_left ht]
    simp only [Int.add_mul,Int.mul_add,Int.one_mul,Int.mul_one]
    omega
  · rw [Int.max_eq_right (show t+1 ≤ 0 by omega), Int.max_eq_right (by omega : t ≤ 0)]
    decide

theorem sum_loss (m n : Nat) (s : Int) :
    2*sum (fun j => pos (s+j-↑m+1)) n = tri2 (s+↑n-↑m) - tri2 (s-↑m) := by
  rw [← sum_linear]
  have t := sum_diff (fun j => tri2 (s+j-↑m)) n
  simp only [Int.add_zero] at t
  rw [← t]
  apply sum_ext
  intro j
  rw [show s+(↑j+1)-↑m = s+↑j-↑m+1 by omega,tri_step]

theorem cap_step {a c : Int} (ha : 0 ≤ a) :
    (tri2 (a+1) - tri2 (a+1-c)) - (tri2 a - tri2 (a-c)) = 2*min (a+1) c := by
  rw [show a+1-c = a-c+1 by omega]
  have x := tri_step a
  have y := tri_step (a-c)
  unfold pos at x y
  omega

theorem sum_cap (a : Nat) (c : Int) (hc : 0 ≤ c) :
    2 * sum (fun i => min (i+1) c) a = tri2 ↑a - tri2 (↑a-c) := by
  induction a with
  | zero =>
    simp only [sum,Int.ofNat_zero,tri2,pos]
    rw [Int.max_eq_right (show 0-c ≤ 0 by omega)]
    decide
  | succ a ih =>
    rw [sum,Int.natCast_succ]
    have v := cap_step (c:=c) (Int.ofNat_nonneg a)
    omega

theorem sum_raw (a : Nat) :
    2*sum (fun i => i+1) a = ↑a*(↑a+1) := by
  induction a with
  | zero => decide
  | succ a ih =>
    rw [sum, Int.natCast_succ]
    simp only [Int.mul_add,Int.add_mul,Int.one_mul,Int.mul_one] at ih ⊢
    omega

theorem waits_add (p q : Int → Int) (a : Nat) (b o : Int) :
    waits (fun i => p i + q i) a b o = waits p a b o + waits q a b o := by
  have t : sum (fun i => p (i+1) + q (i+1)) a =
      sum (fun i => p (i+1)) a + sum (fun i => q (i+1)) a := by
    induction a with
    | zero => simp [sum]
    | succ a ih => simp only [sum,ih]; omega
  unfold waits
  rw [t,Int.mul_add,Int.mul_add]
  omega

theorem waits_linear (p : Int → Int) (k : Int) (a : Nat) (b o : Int) :
    waits (fun i => k*p i) a b o = k*waits p a b o := by
  unfold waits
  rw [sum_linear k (fun i => p (i+1))]
  simp only [Int.mul_add, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]

theorem waits_cap (a : Nat) (b o c : Int) (hc : 0 ≤ c) :
    2*waits (fun i => min i c) a b o = cap2 ↑a b o c := by
  unfold waits cap2
  rw [← sum_cap a c hc]
  simp only [Int.mul_add, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]

theorem waits_raw (a : Nat) (b o : Int) :
    2*waits (fun i => i) a b o = (↑a+1)*(↑a*b+2*o) := by
  unfold waits
  rw [Int.mul_add,Int.mul_left_comm 2 b,sum_raw]
  simp only [Int.add_mul, Int.mul_add, Int.mul_one, Int.one_mul,
    Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
  
theorem waits_x (r : Fees) (m : Nat) (n o : Int) :
    2*waits (px r) m n o = 2*r.wx*((↑m+1)*(↑m*n+2*o)) + r.ax*cap2 ↑m n o 22 := by
  unfold px
  rw [waits_add (fun i => 2*r.wx*i) (fun i => r.ax*min i 22), waits_linear (fun i => i),
      waits_linear (fun i => min i 22), Int.mul_add, Int.mul_left_comm 2 (2*r.wx),
      Int.mul_left_comm 2 r.ax, waits_raw, waits_cap m n o 22 (by decide)]

theorem waits_y (r : Fees) (n : Nat) (m o : Int) :
    2*waits (py r) n m o = 2*r.wy*((↑n+1)*(↑n*m+2*o)) +
      r.ay*cap2 ↑n m o 22 + r.by2*cap2 ↑n m o 2 + r.cy*cap2 ↑n m o 5 := by
  unfold py
  rw [waits_add (fun i => 2*r.wy*i+r.ay*min i 22+r.by2*min i 2) (fun i => r.cy*min i 5),
      waits_add (fun i => 2*r.wy*i+r.ay*min i 22) (fun i => r.by2*min i 2),
      waits_add (fun i => 2*r.wy*i) (fun i => r.ay*min i 22), waits_linear (fun i => i),
      waits_linear (fun i => min i 22), waits_linear (fun i => min i 2),
      waits_linear (fun i => min i 5), Int.mul_add, Int.mul_add, Int.mul_add,
      Int.mul_left_comm 2 (2*r.wy), Int.mul_left_comm 2 r.ay, Int.mul_left_comm 2 r.by2,
      Int.mul_left_comm 2 r.cy, waits_raw, waits_cap n m o 22 (by decide),
      waits_cap n m o 2 (by decide), waits_cap n m o 5 (by decide)]

theorem fees_eq (r : Fees) (m n : Nat) (o : Int) :
    6*(r.mx*↑n + r.my*↑m - waits (px r) m ↑n o - waits (py r) n ↑m o) =
    charge r ↑m ↑n o := by
  have x := waits_x r m ↑n o
  have y := waits_y r n ↑m o
  rw [Int.mul_comm (↑n : Int) (↑m : Int)] at y
  unfold charge
  simp only [Int.mul_add,Int.add_mul,Int.mul_assoc] at x y ⊢
  omega

/-- This is an equality for arbitrary integral fees, not an estimate. -/
theorem total_eq (r : Fees) {f h : Int → Int} (e : Second f h)
    (m n : Nat) (s : Int) : 6*total r f m n s = rectangle r h ↑m ↑n s := by
  unfold rectangle total
  rw [← telescope e, ← fees_eq, ← sum_loss]
  have hl : 3*r.loss*↑m*(2*sum (fun j => pos (s+j-↑m+1)) n) =
      6*(r.loss*↑m*sum (fun j => pos (s+j-↑m+1)) n) := by
    rw [Int.mul_left_comm _ 2]
    simp only [Int.mul_assoc]
    omega
  rw [hl]
  omega

theorem of_rectangle (r : Fees) {f h : Int → Int} (e : Second f h)
    (m n : Nat) (s : Int) (b : 0 ≤ rectangle r h ↑m ↑n s) :
    0 ≤ total r f m n s := by
  rw [← total_eq r e] at b
  omega

#print axioms Insertion.total_eq
end Insertion
