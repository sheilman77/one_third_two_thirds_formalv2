import NOTT.Insertion

/- The four comparable rows. The unbounded part follows from a
   triangle and two rectangles. Only small side lengths need a check. -/
namespace Insertion.Comparable
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 16000

/-- A is the unit, B is the target less one unit, C is the mass. -/
structure Row where
  A : Int
  B : Int
  C : Int
  deriving Repr, DecidableEq

def Row.f (r : Row) := ordered (fun d => r.A*(d-1)-r.B)
def Row.fees (r : Row) : Fees := ⟨r.C,r.C,0,0,0,0,0,0,0⟩
def cub (r : Row) (v : Int) := v*(v+1)*(r.A*(v-1)-3*r.B)
def prim (r : Row) (v : Int) := cub r (pos v)

theorem second (r : Row) : Second r.f (prim r) := by
  intro z
  unfold Row.f ordered prim pos
  by_cases h : z < 0
  · rw [Int.max_eq_right (show z+1 ≤ 0 by omega), Int.max_eq_right (show z ≤ 0 by omega),
        Int.max_eq_right (show z-1 ≤ 0 by omega), if_neg (by omega : ¬ 0 ≤ z)]
    omega
  rw [Int.max_eq_left (show 0 ≤ z+1 by omega), Int.max_eq_left (show 0 ≤ z by omega),
      if_pos (by omega : 0 ≤ z)]
  by_cases k : z = 0
  · subst z
    simp only [show max ((0:Int)-1) 0 = 0 by decide, cub,Int.zero_mul,Int.zero_add,
      Int.sub_self, Int.mul_zero,Int.add_mul,Int.one_mul,Int.mul_one, Int.mul_sub]
    omega
  rw [Int.max_eq_left (by omega : 0 ≤ z-1)]
  unfold cub
  simp only [Int.add_mul,Int.mul_add,Int.sub_mul,Int.mul_sub,Int.one_mul,Int.mul_one,
    Int.mul_assoc,Int.mul_left_comm,Int.mul_comm]
  simp only [show (12:Int)=6+6 by decide, show (6:Int)=3+3 by decide,
    show (3:Int)=2+1 by decide, show (2:Int)=1+1 by decide,
    Int.mul_add,Int.mul_one,Int.add_mul,Int.one_mul]
  omega

def triangle (r : Row) (b : Int) := cub r b + 12*r.C*b
def bridge (r : Row) (b u : Int) := 3*b*u*(r.A*(b+u)-2*r.B)
def sides (r : Row) (a c : Int) := 3*a*c*(r.A*(a+c)-2*r.B)+6*r.C*(a+c)
def bound (r : Row) (a b c : Int) := triangle r b + bridge r b (a+c) + sides r a c

theorem crossing (r : Row) {a b c : Int} (x : 0 ≤ a) (y : 0 ≤ b) (z : 0 ≤ c) :
    rectangle r.fees (prim r) (a+b) (b+c) a = bound r a b c := by
  unfold rectangle charge Row.fees corners prim pos
  simp only [Int.zero_mul,Int.mul_zero,Int.add_zero,Int.sub_zero]
  rw [Int.max_eq_left (by omega : 0 ≤ a+(b+c)),
      Int.max_eq_right (by omega : a-(a+b) ≤ 0),
      Int.max_eq_left (by omega : 0 ≤ a+(b+c)-(a+b)),
      Int.max_eq_left x, show a+(b+c)-(a+b) = c by omega]
  unfold bound triangle bridge sides cub
  simp only [Int.add_mul,Int.mul_add,Int.sub_mul,Int.mul_sub,Int.one_mul,Int.mul_one,
    Int.zero_mul,Int.mul_zero,Int.mul_assoc,Int.mul_left_comm,Int.mul_comm]
  simp only [show (12:Int)=6+6 by decide, show (6:Int)=3+3 by decide,
    show (3:Int)=2+1 by decide, show (2:Int)=1+1 by decide,
    Int.mul_add,Int.mul_one,Int.add_mul,Int.one_mul]
  omega

theorem separated (r : Row) {a d c : Int} (x : 0 ≤ a) (y : 0 ≤ d) (z : 0 ≤ c) :
    rectangle r.fees (prim r) a c (a+d) = bound r a 0 c + 6*r.A*a*c*d := by
  unfold rectangle charge Row.fees corners prim pos
  simp only [Int.zero_mul,Int.mul_zero,Int.add_zero,Int.sub_zero]
  rw [Int.max_eq_left (by omega : 0 ≤ a+d+c),
      Int.max_eq_left (by omega : 0 ≤ a+d-a),
      Int.max_eq_left (by omega : 0 ≤ a+d+c-a),
      Int.max_eq_left (by omega : 0 ≤ a+d),
      show a+d-a = d by omega, show a+d+c-a = d+c by omega]
  unfold bound triangle bridge sides cub
  simp only [Int.add_mul,Int.mul_add,Int.sub_mul,Int.mul_sub,Int.one_mul,Int.mul_one,
    Int.zero_mul,Int.mul_zero,Int.mul_assoc,Int.mul_left_comm,Int.mul_comm]
  simp only [show (12:Int)=6+6 by decide, show (6:Int)=3+3 by decide,
    show (3:Int)=2+1 by decide, show (2:Int)=1+1 by decide,
    Int.mul_add,Int.mul_one,Int.add_mul,Int.one_mul]
  omega

def check (r : Row) : Bool :=
  decide (0 ≤ r.A ∧ 0 ≤ r.C ∧ 2*r.B ≤ 8*r.A ∧ 3*r.B ≤ 11*r.A) &&
  (List.range 12).all fun b => (List.range 8).all fun a =>
    (List.range (8-a)).all fun c => decide (0 ≤ bound r ↑a ↑b ↑c)

theorem small {r : Row} (h : check r = true) {a b c : Int}
    (x : 0 ≤ a) (y : 0 ≤ b) (z : 0 ≤ c) (u : a+c < 8) (v : b < 12) :
    0 ≤ bound r a b c := by
  have t := (Bool.and_eq_true_iff.mp h).2
  have t1 := List.all_eq_true.mp t b.toNat (List.mem_range.mpr (by omega))
  have t2 := List.all_eq_true.mp t1 a.toNat (List.mem_range.mpr (by omega))
  have t3 := List.all_eq_true.mp t2 c.toNat (List.mem_range.mpr (by omega))
  rw [show (↑a.toNat : Int) = a by omega, show (↑b.toNat : Int) = b by omega,
      show (↑c.toNat : Int) = c by omega] at t3
  exact of_decide_eq_true t3

theorem large {r : Row} (h : check r = true) {a b c : Int}
    (x : 0 ≤ a) (y : 0 ≤ b) (z : 0 ≤ c) : 0 ≤ bound r a b c := by
  obtain ⟨ha,hc,h2,h3⟩ := of_decide_eq_true (Bool.and_eq_true_iff.mp h).1
  have t : 0 ≤ triangle r b := by
    by_cases j : b < 12
    · have e := small h (a:=0) (c:=0) (by omega) y (by omega) (by omega) j
      simpa [bound,bridge,sides] using e
    have k := Int.mul_le_mul_of_nonneg_left (show 11 ≤ b-1 by omega) ha
    rw [Int.mul_comm r.A 11] at k
    unfold triangle cub
    exact Int.add_nonneg (Int.mul_nonneg (Int.mul_nonneg y (by omega)) (by omega))
      (Int.mul_nonneg (Int.mul_nonneg (by decide) hc) y)
  by_cases j : a+c < 8 ∧ b < 12
  · exact small h x y z j.1 j.2
  have g : 0 ≤ bridge r b (a+c) := by
    have k := Int.mul_le_mul_of_nonneg_left (show 8 ≤ b+(a+c) by omega) ha
    rw [Int.mul_comm r.A 8] at k
    unfold bridge
    exact Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) y) (by omega)) (by omega)
  have v : 0 ≤ sides r a c := by
    by_cases u : a+c < 8
    · have e := small h x (b:=0) (by omega) z u (by omega)
      simpa [bound,bridge,triangle,cub] using e
    have k := Int.mul_le_mul_of_nonneg_left (show 8 ≤ a+c by omega) ha
    rw [Int.mul_comm r.A 8] at k
    unfold sides
    exact Int.add_nonneg
      (Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) x) z) (by omega))
      (Int.mul_nonneg (Int.mul_nonneg (by decide) hc) (by omega))
  exact Int.add_nonneg (Int.add_nonneg t g) v

theorem valid {r : Row} (h : check r = true) (m n : Nat) (s : Int)
    (hs : 0 ≤ s) (he : ↑m ≤ s+↑n) : 0 ≤ total r.fees r.f m n s := by
  apply of_rectangle _ (second r)
  by_cases j : s ≤ ↑m
  · have x := crossing r hs (b:=↑m-s) (c:=s+↑n-↑m) (by omega) (by omega)
    rw [show s+(↑m-s) = ↑m by omega,show ↑m-s+(s+↑n-↑m) = ↑n by omega] at x
    rw [x]
    exact large h hs (by omega) (by omega)
  · have x := separated r (Int.ofNat_nonneg m) (d:=s-↑m) (by omega) (Int.ofNat_nonneg n)
    rw [show ↑m+(s-↑m) = s by omega] at x
    rw [x]
    have a := (of_decide_eq_true (Bool.and_eq_true_iff.mp h).1).1
    exact Int.add_nonneg (large h (by omega) (by omega) (by omega))
      (Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg
        (Int.mul_nonneg (by decide) a) (by omega)) (by omega)) (by omega))

/-- Unit 60,000,000,000. The prices are distance times A less (A+B).
    Indexing in the appendix companion starts at zero. -/
def rows : List Row :=
  [⟨60000000000, 99999960000, 60000000000⟩,
   ⟨60000000000, 129999960000, 90000000000⟩,
   ⟨60000000000, 180000000000, 150000000000⟩,
   ⟨60000000000, 219999960000, 210000000000⟩]

set_option maxHeartbeats 0 in
theorem checked : rows.all check = true := by decide +kernel

theorem four {r : Row} (hr : r ∈ rows) (m n : Nat) (s : Int)
    (hs : 0 ≤ s) (he : ↑m ≤ s+↑n) : 0 ≤ total r.fees r.f m n s :=
  valid (List.all_eq_true.mp checked r hr) m n s hs he

#print axioms Insertion.Comparable.four
end Insertion.Comparable
