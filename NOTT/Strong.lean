import Lean
/- Appendix C.3. The variables are n+1 masses, n+1 waits and n gaps, in that
   order. They are in millionths with a common positive denominator N.
   p = P/N ranges from 0 to 2. An atom describes one instance of a short
   inequality. Its left coefficients are in tenths. Its right side is
   c + d*p in millionths. Each named rule below can be read independently
   of the certificates. -/
namespace Span
set_option autoImplicit false
set_option maxRecDepth 14000
set_option maxHeartbeats 6000000

def base (r : Nat) : Int :=
  ([0,664650,1364600,2255300,2976500,3901300,4654700,5497500,6279500,7114000] : List Int)[r]?.getD 0
def gain (r : Nat) : Int :=
  ([0,0,35000,42000,64000,92000,109000,137000,147000,163000] : List Int)[r]?.getD 0

inductive Rule where
  | wait | span | mass | middle | left | right | ends | basic | symmetric
  | unequal | small | medium | large

structure Atom where
  tag : Rule
  i : Nat
  k : Nat

structure Form where
  a : Nat → Int
  c : Int
  d : Int

def unitAt (i : Nat) (v : Int) (j : Nat) : Int := if i = j then v else 0
def block (i r : Nat) (v : Int) (j : Nat) : Int :=
  if i ≤ j ∧ j < i+r then v else 0

def target (n : Nat) : Form := ⟨block (2*n+2) n 10, base n, gain n⟩

def endCoeff (k : Nat) : Int :=
  ([10,15,25,35] : List Int)[k]?.getD 0
def endConst (k : Nat) : Int :=
  ([2666666,3166666,4000000,4666666] : List Int)[k]?.getD 0

def form (n : Nat) (r : Atom) : Form :=
  let i := r.i
  let k := r.k
  let a := unitAt i
  let w := unitAt (n+1+i)
  let g := fun t => block (2*n+2+i) t 10
  let edge := fun v z => Form.mk (fun j => g 1 j + unitAt (i+k) v j) z 0
  match r.tag with
  | .wait => ⟨fun j => w 10 j + a (↑(5*k*(k+1))) j, ↑((k+1)*1000000), 0⟩
  | .span => ⟨g k, base k, gain k⟩
  | .mass => ⟨block i (k+1) (-10), -964286, 35714⟩
  | .middle => ⟨fun j => g 2 j + unitAt (i+1) 69 j, 3148700, 0⟩
  | .left => ⟨fun j => g k j - w 10 j, 0, 0⟩
  | .right => ⟨fun j => g k j - unitAt (n+1+i+k) 10 j, 0, 0⟩
  | .ends =>
    let c := endCoeff (k%10)
    ⟨fun j => g (k/10) j + a c j + unitAt (i+k/10) c j, endConst (k%10), 0⟩
  | .basic => ⟨g 1, 664650, 0⟩
  | .symmetric => ⟨fun j => g 1 j + a 6 j + unitAt (i+1) 6 j, 1137500, 0⟩
  | .unequal => ⟨fun j => g 1 j + unitAt (i+k) 12 j + unitAt (i+1-k) 6 j, 1299800, 0⟩
  | .small => edge 10 995600
  | .medium => edge 30 1400600
  | .large => edge 60 1792100

/-- Even labels 2i query (i,i+2). Odd labels 2i+1 query (i,i+3).
    A true answer denotes comparability. An absent answer cannot be used. -/
abbrev Path := Nat → Option Bool
def blank : Path := fun _ => none
def extend (h : Path) (k : Nat) (b : Bool) : Path :=
  fun j => if j=k then some b else h j

def legal (n : Nat) (h : Path) (r : Atom) : Bool :=
  let i := r.i
  let k := r.k
  let comp := fun t => decide (2 ≤ t ∧ t ≤ 3 ∧ i+t ≤ n ∧ h (2*i+t-2) = some true)
  match r.tag with
  | .wait => decide (i ≤ n ∧ 1 ≤ k ∧ k ≤ 4)
  | .span => decide (2 ≤ k ∧ k < n ∧ i+k ≤ n)
  | .mass => decide (1 ≤ k ∧ k ≤ 3 ∧ i+k ≤ n ∧
      (2 ≤ k → h (2*i) = some false) ∧
      (3 ≤ k → h (2*i+1) = some false ∧ h (2*i+2) = some false))
  | .middle => k == 2 && comp 2
  | .left | .right => comp k
  | .ends => decide (k % 10 < 4) && comp (k/10)
  | .basic | .symmetric => decide (i < n ∧ k = 0)
  | _ => decide (i < n ∧ k ≤ 1)

abbrev Terms := List (Nat × Atom)
def zero : Form := ⟨fun _ => 0, 0, 0⟩
def add (w : Int) (r t : Form) : Form :=
  ⟨fun i => w*r.a i + t.a i, w*r.c+t.c, w*r.d+t.d⟩
def combine (n : Nat) : Terms → Form
  | [] => zero
  | (w,r) :: ts => add (↑w) (form n r) (combine n ts)

def dot (x a : Nat → Int) : Nat → Int
  | 0 => 0
  | k+1 => dot x a k + a k * x k

def Holds (n : Nat) (x : Nat → Int) (N P : Int) (r : Form) : Prop :=
  10*(r.c*N + r.d*P) ≤ dot x r.a (3*n+2)

theorem dot_add (x : Nat → Int) (w : Int) (r t : Form) (k : Nat) :
    dot x (add w r t).a k = w * dot x r.a k + dot x t.a k := by
  induction k with
  | zero => simp [dot]
  | succ k ih =>
    simp only [dot, ih, add, Int.mul_add, Int.add_mul, Int.mul_assoc] at *
    omega

theorem dot_zero (x : Nat → Int) (k : Nat) : dot x zero.a k = 0 := by
  induction k with
  | zero => rfl
  | succ k ih => simp [dot, ih, zero] at *

/-- Local is the hypothesis on the actual block. It permits shorter spans,
    only antichain mass cuts with all needed comparisons, and only applicable
    gap and wait inequalities. It mentions neither the tree nor its weights. -/
def Agrees (h : Path) (cmp : Nat → Bool) : Prop :=
  ∀ k b, h k = some b → cmp k = b
def Local (n : Nat) (x : Nat → Int) (N P : Int) (cmp : Nat → Bool) : Prop :=
  ∀ h : Path, Agrees h cmp → ∀ r, legal n h r = true → Holds n x N P (form n r)

theorem sum_holds {n : Nat} {x : Nat → Int} {N P : Int} {cmp : Nat → Bool}
    {h : Path} (loc : Local n x N P cmp) (ag : Agrees h cmp) (ts : Terms)
    (ok : ts.all (fun u => legal n h u.2) = true) :
    Holds n x N P (combine n ts) := by
  induction ts with
  | nil =>
    simp only [Holds, combine, dot_zero]
    simp [zero]
  | cons u ts ih =>
    obtain ⟨w,r⟩ := u
    simp only [List.all_cons, Bool.and_eq_true] at ok
    have a := loc h ag r ok.1
    have b := ih ok.2
    unfold Holds at a b ⊢
    have e := Int.mul_le_mul_of_nonneg_left a (Int.ofNat_nonneg w)
    rw [combine, dot_add]
    simp only [add, Int.add_mul, Int.mul_add, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm] at e b ⊢
    omega

/-- One equality per coefficient and two affine endpoint comparisons. -/
def good (n : Nat) (h : Path) (m : Nat) (ts : Terms) : Bool :=
  let z := combine n ts
  let t := target n
  decide (0 < m) && ts.all (fun a => legal n h a.2) &&
  (List.range (3*n+2)).all (fun j => decide (z.a j = (m:Int)*t.a j)) &&
  decide (z.c ≥ (m:Int)*t.c) &&
  decide (z.c+2*z.d ≥ (m:Int)*(t.c+2*t.d))

theorem equal_dot {x a b : Nat → Int} {m : Int} {k : Nat}
    (h : ∀ j, j < k → a j = m*b j) :
    dot x a k = m * dot x b k := by
  induction k with
  | zero => simp [dot]
  | succ k ih =>
    have g := ih (fun j l => h j (by omega))
    rw [dot, g, h k (by omega), dot, Int.mul_add, Int.mul_assoc]

theorem affine {a b c d m N P : Int}
    (hp : 0 ≤ P) (hq : P ≤ 2*N) (h : a ≥ m*c)
    (k : a+2*b ≥ m*(c+2*d)) :
    m*(10*(c*N+d*P)) ≤ 10*(a*N+b*P) := by
  have u := Int.mul_le_mul_of_nonneg_right h (show 0 ≤ 2*N-P by omega)
  have v := Int.mul_le_mul_of_nonneg_right k hp
  rw [Int.mul_left_comm m]
  apply Int.mul_le_mul_of_nonneg_left _ (by decide)
  simp only [show (2 : Int) = 1+1 from rfl, Int.add_mul, Int.mul_one, Int.one_mul,
    Int.sub_mul, Int.mul_add, Int.mul_sub, Int.mul_assoc,
    Int.mul_comm, Int.mul_left_comm] at u v ⊢
  omega

theorem leaf_sound {n m : Nat} {x : Nat → Int} {N P : Int} {cmp : Nat → Bool}
    {h : Path} {ts : Terms} (hp : 0 ≤ P) (hq : P ≤ 2*N)
    (loc : Local n x N P cmp) (ag : Agrees h cmp) (ok : good n h m ts = true) :
    Holds n x N P (target n) := by
  simp only [good, Bool.and_eq_true, decide_eq_true_eq] at ok
  obtain ⟨⟨⟨⟨pos,all⟩,eq⟩,c⟩,d⟩ := ok
  simp only [List.all_eq_true, List.mem_range, decide_eq_true_eq] at eq
  have z := sum_holds loc ag ts all
  unfold Holds at z ⊢
  rw [equal_dot eq] at z
  exact Int.le_of_mul_le_mul_left (Int.le_trans (affine hp hq c d) z) (by omega)

inductive Tree where
  | leaf (m : Nat) (ts : Terms)
  | fork (k : Nat) (a b : Tree)

def check (n : Nat) (h : Path) : Tree → Bool
  | .leaf m ts => good n h m ts
  | .fork k a b => decide (k+3 < 2*n) &&
      check n (extend h k false) a && check n (extend h k true) b

theorem sound {n : Nat} {x : Nat → Int} {N P : Int} {cmp : Nat → Bool}
    {h : Path} {t : Tree} (hp : 0 ≤ P) (hq : P ≤ 2*N)
    (loc : Local n x N P cmp) (ag : Agrees h cmp) (ok : check n h t = true) :
    Holds n x N P (target n) := by
  induction t generalizing h with
  | leaf m ts => exact leaf_sound hp hq loc ag ok
  | fork k a b ha hb =>
    simp only [check, Bool.and_eq_true] at ok
    have ext : Agrees (extend h k (cmp k)) cmp := by
      intro j v e
      by_cases hj : j=k
      · subst j
        simpa [extend] using e
      · exact ag j v (by simpa [extend,hj] using e)
    cases e : cmp k with
    | false => rw [e] at ext; exact ha ext ok.1.2
    | true => rw [e] at ext; exact hb ext ok.2

#print axioms sound


def tree2 : Tree :=
  (.fork 0
   (.leaf 22959 [(5612,⟨.symmetric,0,0⟩), (8929,⟨.unequal,0,0⟩), (8418,⟨.small,0,0⟩), (8418,⟨.symmetric,1,0⟩), (14541,⟨.unequal,1,1⟩), (22500,⟨.mass,0,2⟩)])
   (.leaf 2 [(1,⟨.mass,0,1⟩), (1,⟨.small,0,1⟩), (1,⟨.mass,1,1⟩), (1,⟨.small,1,0⟩), (1,⟨.ends,0,20⟩)]))

theorem checked2 : check 2 blank tree2 = true := by
  decide +kernel
#print axioms checked2

theorem span2 {x : Nat → Int} {N P : Int} {cmp : Nat → Bool}
    (hp : 0 ≤ P) (hq : P ≤ 2*N) (loc : Local 2 x N P cmp) :
    Holds 2 x N P (target 2) :=
  sound hp hq loc (by intro i b e; cases e) checked2
#print axioms span2


def tree3 : Tree :=
  (.fork 2
   (.fork 0
    (.leaf 5 [(5,⟨.symmetric,0,0⟩), (5,⟨.symmetric,1,0⟩), (5,⟨.symmetric,2,0⟩), (3,⟨.mass,0,2⟩), (3,⟨.mass,1,2⟩)])
    (.leaf 5102 [(3000,⟨.small,0,1⟩), (3000,⟨.small,1,0⟩), (153,⟨.wait,2,1⟩), (1949,⟨.wait,2,2⟩), (4653,⟨.small,2,1⟩), (449,⟨.medium,2,1⟩), (2102,⟨.right,0,2⟩), (6000,⟨.mass,1,2⟩)]))
   (.fork 0
    (.leaf 5102 [(4653,⟨.small,0,0⟩), (449,⟨.medium,0,0⟩), (153,⟨.wait,1,1⟩), (1949,⟨.wait,1,2⟩), (3000,⟨.small,1,1⟩), (3000,⟨.small,2,0⟩), (6000,⟨.mass,0,2⟩), (2102,⟨.left,1,2⟩)])
    (.leaf 4 [(3,⟨.mass,0,1⟩), (2,⟨.basic,0,0⟩), (3,⟨.mass,2,1⟩), (2,⟨.basic,2,0⟩), (2,⟨.ends,0,21⟩), (2,⟨.ends,1,21⟩)])))

theorem checked3 : check 3 blank tree3 = true := by
  decide +kernel
#print axioms checked3

theorem span3 {x : Nat → Int} {N P : Int} {cmp : Nat → Bool}
    (hp : 0 ≤ P) (hq : P ≤ 2*N) (loc : Local 3 x N P cmp) :
    Holds 3 x N P (target 3) :=
  sound hp hq loc (by intro i b e; cases e) checked3
#print axioms span3


def tree4 : Tree :=
  (.fork 4
   (.fork 2
    (.fork 0
     (.leaf 5 [(5,⟨.symmetric,0,0⟩), (5,⟨.symmetric,1,0⟩), (5,⟨.unequal,2,0⟩), (5,⟨.symmetric,3,0⟩), (3,⟨.mass,0,2⟩), (3,⟨.mass,1,2⟩), (3,⟨.mass,2,2⟩)])
     (.leaf 735 [(36,⟨.small,0,1⟩), (36,⟨.small,1,0⟩), (539,⟨.wait,2,2⟩), (735,⟨.small,2,1⟩), (735,⟨.unequal,3,0⟩), (160,⟨.middle,0,2⟩), (539,⟨.right,0,2⟩), (1176,⟨.mass,1,2⟩), (441,⟨.mass,2,2⟩)]))
    (.fork 0
     (.leaf 69 [(69,⟨.small,0,0⟩), (69,⟨.small,3,1⟩), (69,⟨.mass,0,2⟩), (20,⟨.middle,1,2⟩), (9,⟨.ends,1,20⟩), (40,⟨.ends,1,21⟩), (69,⟨.mass,2,2⟩)])
     (.leaf 77 [(48,⟨.mass,0,1⟩), (32,⟨.basic,0,0⟩), (13,⟨.wait,2,2⟩), (45,⟨.symmetric,2,0⟩), (65,⟨.unequal,3,1⟩), (12,⟨.medium,3,1⟩), (13,⟨.right,0,2⟩), (32,⟨.ends,0,21⟩), (32,⟨.ends,1,21⟩), (114,⟨.mass,2,2⟩)])))
   (.fork 2
    (.leaf 147 [(147,⟨.small,0,1⟩), (147,⟨.small,1,0⟩), (98,⟨.wait,2,2⟩), (9,⟨.small,2,1⟩), (9,⟨.small,3,0⟩), (294,⟨.mass,1,2⟩), (40,⟨.middle,2,2⟩), (98,⟨.left,2,2⟩)])
    (.leaf 4 [(2,⟨.basic,0,0⟩), (3,⟨.mass,1,1⟩), (3,⟨.mass,3,1⟩), (2,⟨.basic,3,0⟩), (2,⟨.ends,1,21⟩), (2,⟨.ends,2,21⟩), (2,⟨.span,0,2⟩)])))

theorem checked4 : check 4 blank tree4 = true := by
  decide +kernel
#print axioms checked4

theorem span4 {x : Nat → Int} {N P : Int} {cmp : Nat → Bool}
    (hp : 0 ≤ P) (hq : P ≤ 2*N) (loc : Local 4 x N P cmp) :
    Holds 4 x N P (target 4) :=
  sound hp hq loc (by intro i b e; cases e) checked4
#print axioms span4


def tree5 : Tree :=
  (.fork 6
   (.fork 2
    (.fork 4
     (.fork 5
      (.leaf 15 [(10,⟨.basic,0,0⟩), (10,⟨.unequal,1,1⟩), (10,⟨.unequal,2,0⟩), (15,⟨.unequal,3,0⟩), (15,⟨.unequal,4,1⟩), (6,⟨.mass,1,2⟩), (18,⟨.mass,2,3⟩), (5,⟨.span,0,3⟩)])
      (.fork 0
       (.fork 1
        (.leaf 3075 [(2495,⟨.unequal,0,0⟩), (580,⟨.medium,0,0⟩), (755,⟨.symmetric,1,0⟩), (2320,⟨.unequal,1,0⟩), (2715,⟨.unequal,2,1⟩), (2100,⟨.unequal,3,0⟩), (615,⟨.medium,3,0⟩), (2715,⟨.symmetric,4,0⟩), (4734,⟨.mass,0,3⟩), (360,⟨.ends,2,33⟩), (2889,⟨.mass,3,2⟩)])
        (.fork 3
         (.leaf 70 [(65,⟨.small,0,1⟩), (65,⟨.unequal,1,0⟩), (5,⟨.wait,2,4⟩), (30,⟨.unequal,2,1⟩), (30,⟨.unequal,2,0⟩), (5,⟨.wait,3,4⟩), (65,⟨.unequal,3,1⟩), (65,⟨.small,4,0⟩), (5,⟨.right,0,3⟩), (143,⟨.mass,1,3⟩), (5,⟨.left,2,3⟩)])
         (.leaf 990 [(640,⟨.symmetric,0,0⟩), (60,⟨.symmetric,1,0⟩), (290,⟨.unequal,1,1⟩), (60,⟨.symmetric,3,0⟩), (290,⟨.unequal,3,0⟩), (640,⟨.symmetric,4,0⟩), (1609,⟨.mass,0,2⟩), (350,⟨.ends,0,33⟩), (290,⟨.ends,1,33⟩), (350,⟨.ends,2,33⟩), (1609,⟨.mass,3,2⟩)])))
       (.leaf 495 [(425,⟨.wait,2,2⟩), (402,⟨.small,2,1⟩), (93,⟨.medium,2,1⟩), (495,⟨.unequal,3,0⟩), (495,⟨.small,4,0⟩), (70,⟨.middle,0,2⟩), (425,⟨.right,0,2⟩), (483,⟨.mass,1,2⟩), (792,⟨.mass,2,2⟩)])))
     (.fork 0
      (.leaf 3000 [(3000,⟨.unequal,0,0⟩), (1230,⟨.symmetric,1,0⟩), (1770,⟨.small,1,0⟩), (2715,⟨.small,4,1⟩), (285,⟨.medium,4,1⟩), (3600,⟨.mass,0,2⟩), (708,⟨.mass,1,2⟩), (620,⟨.middle,2,2⟩), (2380,⟨.ends,2,21⟩), (3570,⟨.mass,3,2⟩)])
      (.leaf 26249790 [(20260101,⟨.small,0,1⟩), (20260101,⟨.small,1,0⟩), (5775189,⟨.wait,2,2⟩), (1575105,⟨.symmetric,4,0⟩), (24674685,⟨.small,4,1⟩), (214500,⟨.middle,0,2⟩), (5775189,⟨.right,0,2⟩), (42000252,⟨.mass,1,2⟩), (9800000,⟨.middle,2,2⟩), (16449790,⟨.ends,2,21⟩), (25619748,⟨.mass,3,2⟩)])))
    (.fork 0
     (.leaf 2571408 [(2272941,⟨.small,0,0⟩), (298467,⟨.medium,0,0⟩), (343728,⟨.basic,3,0⟩), (478860,⟨.symmetric,3,0⟩), (1748820,⟨.small,3,1⟩), (2365870,⟨.unequal,4,1⟩), (205538,⟨.medium,4,1⟩), (3168342,⟨.mass,0,2⟩), (459180,⟨.middle,1,2⟩), (2112228,⟨.ends,1,21⟩), (3455658,⟨.mass,3,2⟩)])
     (.leaf 42 [(21,⟨.mass,0,1⟩), (28,⟨.basic,0,0⟩), (21,⟨.mass,1,1⟩), (10,⟨.symmetric,3,0⟩), (18,⟨.small,3,1⟩), (40,⟨.unequal,4,1⟩), (14,⟨.ends,0,21⟩), (28,⟨.ends,1,21⟩), (48,⟨.mass,3,2⟩), (12,⟨.span,2,2⟩), (2,⟨.span,2,3⟩)])))
   (.fork 4
    (.fork 2
     (.leaf 495 [(495,⟨.small,0,1⟩), (495,⟨.unequal,1,1⟩), (402,⟨.small,2,0⟩), (93,⟨.medium,2,0⟩), (425,⟨.wait,3,2⟩), (792,⟨.mass,1,2⟩), (483,⟨.mass,2,2⟩), (70,⟨.middle,3,2⟩), (425,⟨.left,3,2⟩)])
     (.fork 0
      (.leaf 26249790 [(1575105,⟨.symmetric,0,0⟩), (24674685,⟨.small,0,0⟩), (5775189,⟨.wait,3,2⟩), (20260101,⟨.small,3,1⟩), (20260101,⟨.small,4,0⟩), (25619748,⟨.mass,0,2⟩), (9800000,⟨.middle,1,2⟩), (16449790,⟨.ends,1,21⟩), (42000252,⟨.mass,2,2⟩), (214500,⟨.middle,3,2⟩), (5775189,⟨.left,3,2⟩)])
      (.leaf 105 [(30,⟨.mass,0,1⟩), (20,⟨.basic,0,0⟩), (65,⟨.wait,2,2⟩), (85,⟨.symmetric,2,0⟩), (65,⟨.wait,3,2⟩), (65,⟨.right,0,2⟩), (20,⟨.ends,0,21⟩), (20,⟨.ends,1,21⟩), (276,⟨.mass,2,2⟩), (40,⟨.middle,3,2⟩), (65,⟨.left,3,2⟩)])))
    (.fork 0
     (.leaf 42 [(40,⟨.unequal,0,0⟩), (10,⟨.symmetric,1,0⟩), (18,⟨.small,1,0⟩), (21,⟨.mass,3,1⟩), (21,⟨.mass,4,1⟩), (28,⟨.basic,4,0⟩), (48,⟨.mass,0,2⟩), (28,⟨.ends,2,21⟩), (14,⟨.ends,3,21⟩), (12,⟨.span,1,2⟩), (2,⟨.span,0,3⟩)])
     (.leaf 149142 [(33426,⟨.wait,2,1⟩), (23716,⟨.wait,2,2⟩), (190287,⟨.mass,2,1⟩), (34858,⟨.wait,3,2⟩), (85713,⟨.mass,4,1⟩), (57142,⟨.basic,4,0⟩), (57142,⟨.right,0,2⟩), (57142,⟨.ends,2,21⟩), (34858,⟨.left,3,2⟩), (57142,⟨.ends,3,21⟩), (92000,⟨.span,0,3⟩)]))))

theorem checked5 : check 5 blank tree5 = true := by
  decide +kernel
#print axioms checked5

theorem span5 {x : Nat → Int} {N P : Int} {cmp : Nat → Bool}
    (hp : 0 ≤ P) (hq : P ≤ 2*N) (loc : Local 5 x N P cmp) :
    Holds 5 x N P (target 5) :=
  sound hp hq loc (by intro i b e; cases e) checked5
#print axioms span5


def tree6 : Tree :=
  (.fork 8
   (.fork 4
    (.fork 6
     (.fork 7
      (.leaf 5 [(5,⟨.unequal,3,0⟩), (5,⟨.symmetric,4,0⟩), (5,⟨.unequal,5,1⟩), (6,⟨.mass,3,3⟩), (5,⟨.span,0,3⟩)])
      (.fork 5
       (.leaf 1791 [(1500,⟨.basic,0,0⟩), (1500,⟨.small,1,1⟩), (1500,⟨.unequal,2,0⟩), (141,⟨.wait,3,4⟩), (1650,⟨.unequal,3,1⟩), (1100,⟨.unequal,4,1⟩), (550,⟨.unequal,4,0⟩), (1650,⟨.small,5,0⟩), (3300,⟨.mass,2,3⟩), (141,⟨.left,3,3⟩), (291,⟨.span,0,3⟩)])
       (.fork 0
        (.fork 2
         (.fork 3
          (.leaf 7111550250 [(6887223750,⟨.unequal,0,1⟩), (224326500,⟨.small,0,1⟩), (3312875365,⟨.unequal,1,1⟩), (3798674885,⟨.unequal,1,0⟩), (28024365,⟨.wait,2,4⟩), (7083525885,⟨.unequal,2,0⟩), (6255055275,⟨.unequal,3,1⟩), (4832745225,⟨.unequal,4,0⟩), (1422310050,⟨.medium,4,0⟩), (6283079640,⟨.symmetric,5,0⟩), (4132334250,⟨.mass,0,2⟩), (10902795831,⟨.mass,1,3⟩), (28024365,⟨.left,2,3⟩), (828470610,⟨.ends,3,33⟩), (6669494919,⟨.mass,4,2⟩)])
          (.fork 1
           (.leaf 4719810 [(2709095,⟨.unequal,0,0⟩), (2010715,⟨.medium,0,0⟩), (3055770,⟨.unequal,1,1⟩), (1751400,⟨.unequal,2,1⟩), (161766,⟨.wait,3,4⟩), (793705,⟨.symmetric,4,0⟩), (870335,⟨.unequal,4,0⟩), (2968410,⟨.symmetric,5,0⟩), (9283059,⟨.mass,0,3⟩), (1664040,⟨.ends,1,33⟩), (1304370,⟨.ends,2,33⟩), (161766,⟨.left,3,3⟩), (1589634,⟨.ends,3,33⟩), (7344765,⟨.mass,4,2⟩)])
           (.leaf 2090 [(1520,⟨.symmetric,0,0⟩), (770,⟨.unequal,1,1⟩), (152,⟨.wait,2,3⟩), (750,⟨.unequal,4,0⟩), (1520,⟨.symmetric,5,0⟩), (2337,⟨.mass,0,2⟩), (570,⟨.ends,0,32⟩), (1662,⟨.mass,1,2⟩), (750,⟨.ends,1,33⟩), (152,⟨.left,2,3⟩), (618,⟨.ends,2,33⟩), (1188,⟨.mass,3,2⟩), (570,⟨.ends,3,32⟩), (2337,⟨.mass,4,2⟩)])))
         (.leaf 4285680 [(4017825,⟨.small,0,0⟩), (267855,⟨.medium,0,0⟩), (1071420,⟨.small,1,1⟩), (1464710,⟨.unequal,3,1⟩), (1302402,⟨.small,3,1⟩), (447148,⟨.medium,3,1⟩), (3214260,⟨.unequal,4,0⟩), (4263990,⟨.symmetric,5,0⟩), (21690,⟨.small,5,0⟩), (4821390,⟨.mass,0,2⟩), (3214260,⟨.ends,1,21⟩), (1071420,⟨.ends,2,33⟩), (5700216,⟨.mass,3,2⟩), (2558394,⟨.mass,4,2⟩)]))
        (.fork 2
         (.leaf 3576 [(2836,⟨.wait,2,2⟩), (3576,⟨.small,2,1⟩), (255,⟨.wait,3,3⟩), (2835,⟨.unequal,3,1⟩), (2835,⟨.unequal,4,0⟩), (2835,⟨.symmetric,5,0⟩), (740,⟨.middle,0,2⟩), (2836,⟨.right,0,2⟩), (5106,⟨.mass,1,2⟩), (3402,⟨.mass,2,2⟩), (255,⟨.left,3,3⟩), (486,⟨.ends,3,33⟩), (3402,⟨.mass,4,2⟩)])
         (.leaf 1607130 [(1047888,⟨.mass,0,1⟩), (780340,⟨.basic,0,0⟩), (128198,⟨.wait,2,2⟩), (826790,⟨.symmetric,2,0⟩), (128198,⟨.wait,3,2⟩), (1607130,⟨.unequal,3,1⟩), (1607130,⟨.unequal,4,0⟩), (1607130,⟨.symmetric,5,0⟩), (128198,⟨.right,0,2⟩), (698592,⟨.ends,0,21⟩), (128198,⟨.right,1,2⟩), (582467,⟨.ends,1,21⟩), (69675,⟨.ends,1,22⟩), (1928556,⟨.mass,2,2⟩), (964278,⟨.mass,3,2⟩), (964278,⟨.mass,4,2⟩)])))))
     (.fork 2
      (.leaf 39642540 [(39642540,⟨.small,0,1⟩), (14144170,⟨.unequal,1,1⟩), (25498370,⟨.unequal,1,0⟩), (34062600,⟨.unequal,2,0⟩), (5579940,⟨.small,2,0⟩), (5342204,⟨.wait,3,2⟩), (38332353,⟨.small,5,1⟩), (1310187,⟨.medium,5,1⟩), (78727086,⟨.mass,1,2⟩), (6125060,⟨.middle,3,2⟩), (5342204,⟨.left,3,2⟩), (28175276,⟨.ends,3,21⟩), (42262914,⟨.mass,4,2⟩)])
      (.fork 0
       (.leaf 50 [(5,⟨.symmetric,0,0⟩), (45,⟨.small,0,0⟩), (5,⟨.symmetric,5,0⟩), (45,⟨.small,5,1⟩), (48,⟨.mass,0,2⟩), (20,⟨.middle,1,2⟩), (30,⟨.ends,1,21⟩), (90,⟨.mass,2,2⟩), (20,⟨.middle,3,2⟩), (30,⟨.ends,3,21⟩), (48,⟨.mass,4,2⟩)])
       (.leaf 1170 [(615,⟨.mass,0,1⟩), (410,⟨.basic,0,0⟩), (350,⟨.wait,2,2⟩), (760,⟨.symmetric,2,0⟩), (120,⟨.symmetric,5,0⟩), (1050,⟨.small,5,1⟩), (350,⟨.right,0,2⟩), (410,⟨.ends,0,21⟩), (410,⟨.ends,1,21⟩), (2121,⟨.mass,2,2⟩), (470,⟨.middle,3,2⟩), (700,⟨.ends,3,21⟩), (1122,⟨.mass,4,2⟩)]))))
    (.leaf 89463 [(21250,⟨.wait,4,2⟩), (21250,⟨.symmetric,4,0⟩), (34639,⟨.symmetric,5,0⟩), (38037,⟨.unequal,5,1⟩), (16787,⟨.unequal,5,0⟩), (21250,⟨.right,2,2⟩), (76500,⟨.mass,4,2⟩), (21250,⟨.span,0,2⟩), (68213,⟨.span,0,5⟩)]))
   (.fork 6
    (.fork 2
     (.fork 0
      (.fork 1
       (.leaf 26249790 [(26249790,⟨.unequal,0,0⟩), (26249790,⟨.symmetric,1,0⟩), (26249790,⟨.unequal,2,1⟩), (15067059,⟨.small,3,0⟩), (11182731,⟨.medium,3,0⟩), (16205084,⟨.wait,4,2⟩), (4223106,⟨.small,4,1⟩), (4223106,⟨.small,5,0⟩), (31499748,⟨.mass,0,3⟩), (48615252,⟨.mass,3,2⟩), (5821600,⟨.middle,4,2⟩), (16205084,⟨.left,4,2⟩)])
       (.leaf 14182731 [(2767100,⟨.unequal,0,1⟩), (1383550,⟨.unequal,1,1⟩), (1383550,⟨.unequal,1,0⟩), (2767100,⟨.unequal,2,0⟩), (307240,⟨.wait,3,3⟩), (4260240,⟨.small,3,0⟩), (3971530,⟨.wait,4,2⟩), (9922491,⟨.small,5,0⟩), (5810910,⟨.mass,0,2⟩), (307240,⟨.right,0,3⟩), (1185900,⟨.ends,0,33⟩), (11914590,⟨.mass,3,2⟩), (288710,⟨.middle,4,2⟩), (3971530,⟨.left,4,2⟩), (9922491,⟨.span,0,5⟩)]))
      (.fork 4
       (.leaf 7 [(7,⟨.wait,2,2⟩), (5,⟨.unequal,2,1⟩), (2,⟨.medium,2,1⟩), (5,⟨.unequal,3,0⟩), (2,⟨.medium,3,0⟩), (7,⟨.wait,4,2⟩), (7,⟨.right,0,2⟩), (24,⟨.mass,2,2⟩), (7,⟨.left,4,2⟩)])
       (.leaf 12321330 [(9348303,⟨.small,0,1⟩), (9348303,⟨.small,1,0⟩), (264735,⟨.wait,2,1⟩), (2708292,⟨.wait,2,2⟩), (2867133,⟨.wait,4,2⟩), (9454197,⟨.small,4,1⟩), (9454197,⟨.small,5,0⟩), (2973027,⟨.right,0,2⟩), (18696606,⟨.mass,1,2⟩), (5450000,⟨.middle,2,2⟩), (6871330,⟨.ends,2,21⟩), (18908394,⟨.mass,3,2⟩), (2867133,⟨.left,4,2⟩)])))
     (.leaf 1856399 [(1293750,⟨.basic,0,0⟩), (1293750,⟨.wait,3,2⟩), (1293750,⟨.symmetric,3,0⟩), (1069048,⟨.wait,4,2⟩), (112351,⟨.wait,4,3⟩), (1293750,⟨.right,1,2⟩), (4657500,⟨.mass,3,2⟩), (675000,⟨.middle,4,2⟩), (1181399,⟨.left,4,2⟩), (562649,⟨.span,0,4⟩)]))
    (.leaf 4 [(3,⟨.mass,3,1⟩), (3,⟨.mass,5,1⟩), (2,⟨.basic,5,0⟩), (2,⟨.ends,3,21⟩), (2,⟨.ends,4,21⟩), (2,⟨.span,0,3⟩), (2,⟨.span,0,4⟩)])))

theorem checked6 : check 6 blank tree6 = true := by
  decide +kernel
#print axioms checked6

theorem span6 {x : Nat → Int} {N P : Int} {cmp : Nat → Bool}
    (hp : 0 ≤ P) (hq : P ≤ 2*N) (loc : Local 6 x N P cmp) :
    Holds 6 x N P (target 6) :=
  sound hp hq loc (by intro i b e; cases e) checked6
#print axioms span6


def tree7 : Tree :=
  (.fork 10
   (.fork 6
    (.fork 8
     (.fork 9
      (.leaf 35 [(10,⟨.medium,3,1⟩), (10,⟨.unequal,4,0⟩), (10,⟨.symmetric,5,0⟩), (25,⟨.unequal,5,0⟩), (35,⟨.unequal,6,1⟩), (42,⟨.mass,4,3⟩), (10,⟨.span,0,3⟩), (25,⟨.span,0,5⟩)])
      (.fork 7
       (.leaf 115 [(9,⟨.medium,2,1⟩), (115,⟨.unequal,3,0⟩), (5,⟨.wait,4,3⟩), (110,⟨.unequal,4,1⟩), (55,⟨.unequal,5,1⟩), (55,⟨.unequal,5,0⟩), (110,⟨.unequal,6,0⟩), (165,⟨.mass,3,3⟩), (5,⟨.left,4,3⟩), (66,⟨.mass,5,2⟩), (9,⟨.span,0,2⟩), (106,⟨.span,0,3⟩)])
       (.fork 4
        (.fork 0
         (.fork 5
          (.leaf 32385 [(13905,⟨.symmetric,0,0⟩), (18480,⟨.small,0,0⟩), (30800,⟨.unequal,1,1⟩), (1585,⟨.medium,1,1⟩), (32385,⟨.unequal,2,0⟩), (7565,⟨.unequal,3,1⟩), (24820,⟨.unequal,3,0⟩), (28815,⟨.unequal,4,1⟩), (20825,⟨.unequal,5,0⟩), (7990,⟨.medium,5,0⟩), (28815,⟨.symmetric,6,0⟩), (26823,⟨.mass,0,2⟩), (53754,⟨.mass,2,3⟩), (3570,⟨.ends,4,33⟩), (29784,⟨.mass,5,2⟩)])
          (.fork 2
           (.fork 1
            (.leaf 114570 [(101840,⟨.unequal,0,0⟩), (12730,⟨.large,0,0⟩), (114570,⟨.unequal,1,0⟩), (69680,⟨.unequal,2,1⟩), (29830,⟨.unequal,3,0⟩), (2508,⟨.wait,5,3⟩), (44890,⟨.unequal,5,0⟩), (84740,⟨.symmetric,6,0⟩), (198588,⟨.mass,0,3⟩), (60299,⟨.mass,2,2⟩), (2508,⟨.right,2,3⟩), (42382,⟨.ends,2,33⟩), (39850,⟨.ends,3,33⟩), (62004,⟨.mass,4,2⟩), (29830,⟨.ends,4,33⟩), (155249,⟨.mass,5,2⟩)])
            (.fork 3
             (.leaf 605681225940 [(444027102411,⟨.small,0,1⟩), (110611283619,⟨.medium,0,1⟩), (554638386030,⟨.unequal,1,0⟩), (86156688730,⟨.unequal,2,1⟩), (253363464740,⟨.unequal,2,0⟩), (51042839910,⟨.wait,3,4⟩), (238406194740,⟨.unequal,3,1⟩), (49371984804,⟨.wait,4,4⟩), (215118232560,⟨.symmetric,5,0⟩), (367275031200,⟨.symmetric,6,0⟩), (51042839910,⟨.right,0,3⟩), (1441427016504,⟨.mass,1,3⟩), (215118232560,⟨.ends,2,33⟩), (152156798640,⟨.ends,3,33⟩), (49371984804,⟨.left,4,3⟩), (189034209936,⟨.ends,4,33⟩), (881984753496,⟨.mass,5,2⟩)])
             (.leaf 12250 [(8880,⟨.symmetric,0,0⟩), (6650,⟨.symmetric,1,0⟩), (1140,⟨.symmetric,3,0⟩), (6650,⟨.symmetric,5,0⟩), (8880,⟨.symmetric,6,0⟩), (17123,⟨.mass,0,2⟩), (3370,⟨.ends,0,33⟩), (2230,⟨.ends,1,33⟩), (10142,⟨.mass,2,2⟩), (6650,⟨.ends,2,33⟩), (10142,⟨.mass,3,2⟩), (2230,⟨.ends,3,33⟩), (3370,⟨.ends,4,33⟩), (17123,⟨.mass,5,2⟩)])))
           (.leaf 14193636450 [(14193636450,⟨.small,0,0⟩), (6021049650,⟨.small,1,1⟩), (6563309310,⟨.symmetric,3,0⟩), (1319134775,⟨.wait,4,3⟩), (2221831675,⟨.symmetric,4,0⟩), (8242881325,⟨.symmetric,5,0⟩), (9852158815,⟨.symmetric,6,0⟩), (14193636450,⟨.mass,0,2⟩), (6237830550,⟨.ends,1,21⟩), (1934756250,⟨.ends,1,22⟩), (12901086975,⟨.mass,2,2⟩), (6021049650,⟨.ends,2,33⟩), (10863006276,⟨.mass,3,2⟩), (1609277490,⟨.ends,3,33⟩), (1319134775,⟨.left,4,3⟩), (3022342860,⟨.ends,4,33⟩), (16489495299,⟨.mass,5,2⟩)])))
         (.leaf 2095 [(2095,⟨.wait,2,2⟩), (2095,⟨.small,2,1⟩), (134,⟨.wait,3,4⟩), (1745,⟨.unequal,3,0⟩), (586,⟨.wait,4,3⟩), (805,⟨.unequal,4,1⟩), (805,⟨.unequal,5,0⟩), (1155,⟨.symmetric,6,0⟩), (2095,⟨.right,0,2⟩), (6285,⟨.mass,2,2⟩), (134,⟨.left,3,3⟩), (216,⟨.ends,3,33⟩), (586,⟨.left,4,3⟩), (354,⟨.ends,4,33⟩), (1932,⟨.mass,5,2⟩)]))
        (.fork 2
         (.leaf 4468299150 [(2946765690,⟨.small,0,1⟩), (58542180,⟨.symmetric,1,0⟩), (2888223510,⟨.small,1,0⟩), (83807292,⟨.wait,3,4⟩), (1608519670,⟨.unequal,4,1⟩), (1338246020,⟨.medium,4,1⟩), (2946765690,⟨.unequal,5,0⟩), (4468299150,⟨.symmetric,6,0⟩), (5870114508,⟨.mass,1,2⟩), (1531925025,⟨.ends,2,21⟩), (1414840665,⟨.ends,2,22⟩), (83807292,⟨.left,3,3⟩), (1437726168,⟨.ends,3,33⟩), (6800101002,⟨.mass,4,2⟩), (2680979490,⟨.mass,5,2⟩), (1521533460,⟨.span,0,3⟩)])
         (.leaf 1508920 [(599985,⟨.basic,0,0⟩), (1276092,⟨.mass,1,1⟩), (58207,⟨.wait,3,2⟩), (599985,⟨.symmetric,3,0⟩), (58207,⟨.wait,4,2⟩), (1508920,⟨.unequal,4,1⟩), (1508920,⟨.unequal,5,0⟩), (1508920,⟨.symmetric,6,0⟩), (58207,⟨.right,1,2⟩), (78353,⟨.ends,1,21⟩), (463425,⟨.ends,1,22⟩), (58207,⟨.right,2,2⟩), (850728,⟨.ends,2,21⟩), (1810704,⟨.mass,3,2⟩), (905352,⟨.mass,4,2⟩), (905352,⟨.mass,5,2⟩), (908935,⟨.span,0,2⟩)])))))
     (.fork 2
      (.fork 4
       (.fork 5
        (.leaf 645 [(645,⟨.basic,0,0⟩), (441,⟨.small,1,1⟩), (204,⟨.medium,1,1⟩), (555,⟨.unequal,2,1⟩), (90,⟨.unequal,2,0⟩), (645,⟨.unequal,3,0⟩), (77,⟨.wait,4,3⟩), (645,⟨.small,6,1⟩), (1494,⟨.mass,2,3⟩), (310,⟨.middle,4,2⟩), (77,⟨.left,4,2⟩), (258,⟨.ends,4,22⟩), (645,⟨.mass,5,2⟩)])
        (.leaf 418068 [(171805,⟨.unequal,3,0⟩), (510,⟨.small,3,0⟩), (103253,⟨.medium,3,0⟩), (142500,⟨.small,5,0⟩), (350355,⟨.unequal,6,1⟩), (67713,⟨.medium,6,1⟩), (498750,⟨.mass,2,2⟩), (142500,⟨.ends,2,33⟩), (17685,⟨.mass,3,2⟩), (275568,⟨.ends,4,21⟩), (623565,⟨.mass,5,2⟩), (142500,⟨.span,0,2⟩), (275568,⟨.span,0,3⟩)]))
       (.fork 0
        (.leaf 1250 [(1250,⟨.unequal,0,0⟩), (695,⟨.symmetric,1,0⟩), (555,⟨.small,1,0⟩), (155,⟨.symmetric,6,0⟩), (1095,⟨.small,6,1⟩), (1500,⟨.mass,0,2⟩), (222,⟨.mass,1,2⟩), (380,⟨.middle,2,2⟩), (870,⟨.ends,2,21⟩), (2400,⟨.mass,3,2⟩), (520,⟨.middle,4,2⟩), (730,⟨.ends,4,21⟩), (1188,⟨.mass,5,2⟩)])
        (.leaf 24400 [(17430,⟨.small,0,1⟩), (17430,⟨.small,1,0⟩), (6970,⟨.wait,2,2⟩), (1105,⟨.symmetric,6,0⟩), (23295,⟨.small,6,1⟩), (6970,⟨.right,0,2⟩), (34860,⟨.mass,1,2⟩), (10450,⟨.middle,2,2⟩), (13950,⟨.ends,2,20⟩), (37245,⟨.mass,3,2⟩), (8870,⟨.middle,4,2⟩), (15530,⟨.ends,4,21⟩), (23958,⟨.mass,5,2⟩)])))
      (.leaf 55691970 [(32159175,⟨.basic,0,0⟩), (32159175,⟨.wait,3,2⟩), (32159175,⟨.symmetric,3,0⟩), (3535179,⟨.wait,4,2⟩), (5030003,⟨.wait,4,3⟩), (55691970,⟨.small,6,1⟩), (32159175,⟨.right,1,2⟩), (115773030,⟨.mass,3,2⟩), (24850000,⟨.middle,4,2⟩), (8565182,⟨.left,4,2⟩), (22276788,⟨.ends,4,22⟩), (55691970,⟨.mass,5,2⟩), (23532795,⟨.span,0,4⟩)])))
    (.fork 8
     (.fork 9
      (.leaf 999 [(659,⟨.wait,5,2⟩), (615,⟨.unequal,5,1⟩), (384,⟨.medium,5,1⟩), (760,⟨.unequal,6,1⟩), (239,⟨.large,6,1⟩), (340,⟨.middle,3,2⟩), (659,⟨.right,3,2⟩), (2346,⟨.mass,4,3⟩), (999,⟨.span,0,3⟩)])
      (.leaf 194 [(140,⟨.wait,5,2⟩), (70,⟨.unequal,5,1⟩), (70,⟨.medium,5,1⟩), (140,⟨.unequal,6,0⟩), (140,⟨.right,3,2⟩), (189,⟨.mass,4,2⟩), (54,⟨.ends,4,33⟩), (273,⟨.mass,5,2⟩), (140,⟨.span,0,3⟩), (54,⟨.span,0,4⟩)]))
     (.leaf 1993559 [(1564296,⟨.mass,3,1⟩), (320497,⟨.wait,5,2⟩), (950695,⟨.symmetric,5,0⟩), (1602485,⟨.unequal,6,1⟩), (391074,⟨.medium,6,1⟩), (320497,⟨.right,3,2⟩), (11199,⟨.ends,3,21⟩), (618999,⟨.ends,3,22⟩), (1042864,⟨.ends,4,21⟩), (3096204,⟨.mass,5,2⟩), (950695,⟨.span,0,3⟩), (1042864,⟨.span,0,4⟩)])))
   (.fork 8
    (.fork 4
     (.fork 6
      (.fork 7
       (.leaf 610 [(239,⟨.medium,2,1⟩), (610,⟨.unequal,3,0⟩), (415,⟨.unequal,4,0⟩), (195,⟨.medium,4,0⟩), (400,⟨.wait,5,2⟩), (1449,⟨.mass,3,3⟩), (210,⟨.middle,5,2⟩), (400,⟨.left,5,2⟩), (239,⟨.span,0,2⟩), (371,⟨.span,0,3⟩)])
       (.leaf 74 [(40,⟨.unequal,3,1⟩), (40,⟨.medium,4,0⟩), (56,⟨.wait,5,2⟩), (18,⟨.small,6,0⟩), (87,⟨.mass,3,2⟩), (18,⟨.ends,3,33⟩), (81,⟨.mass,4,2⟩), (56,⟨.left,5,2⟩), (58,⟨.span,0,3⟩), (16,⟨.span,0,5⟩)]))
      (.fork 0
       (.fork 2
        (.leaf 3149974800 [(3149974800,⟨.unequal,0,1⟩), (1798978895,⟨.unequal,1,1⟩), (1350995905,⟨.unequal,1,0⟩), (1806025830,⟨.unequal,2,0⟩), (1343948970,⟨.small,2,0⟩), (698632004,⟨.wait,5,2⟩), (2308452546,⟨.small,5,1⟩), (2308452546,⟨.small,6,0⟩), (1889984880,⟨.mass,0,2⟩), (4590567303,⟨.mass,1,2⟩), (812006930,⟨.middle,3,2⟩), (2337967870,⟨.ends,3,21⟩), (5602847817,⟨.mass,4,2⟩), (142890250,⟨.middle,5,2⟩), (698632004,⟨.left,5,2⟩)])
        (.leaf 24400 [(1105,⟨.symmetric,0,0⟩), (23295,⟨.small,0,0⟩), (6970,⟨.wait,5,2⟩), (17430,⟨.small,5,1⟩), (17430,⟨.small,6,0⟩), (23958,⟨.mass,0,2⟩), (8870,⟨.middle,1,2⟩), (15530,⟨.ends,1,21⟩), (37245,⟨.mass,2,2⟩), (10450,⟨.middle,3,2⟩), (13950,⟨.ends,3,20⟩), (34860,⟨.mass,4,2⟩), (6970,⟨.left,5,2⟩)]))
       (.leaf 3696399 [(3696399,⟨.wait,2,2⟩), (1412201,⟨.basic,2,0⟩), (1043395,⟨.symmetric,2,0⟩), (1240803,⟨.small,2,1⟩), (1641399,⟨.wait,3,3⟩), (2464266,⟨.wait,5,1⟩), (1232133,⟨.small,5,1⟩), (1232133,⟨.small,6,0⟩), (3696399,⟨.right,0,2⟩), (11715234,⟨.mass,2,2⟩), (2055000,⟨.middle,3,2⟩), (1641399,⟨.left,3,2⟩), (2464266,⟨.mass,4,2⟩), (2464266,⟨.left,5,2⟩)])))
     (.leaf 175 [(115,⟨.wait,4,2⟩), (115,⟨.symmetric,4,0⟩), (115,⟨.wait,5,2⟩), (115,⟨.right,2,2⟩), (414,⟨.mass,4,2⟩), (60,⟨.middle,5,2⟩), (115,⟨.left,5,2⟩), (115,⟨.span,0,2⟩), (60,⟨.span,0,5⟩)]))
    (.fork 6
     (.leaf 65 [(5,⟨.unequal,3,0⟩), (19,⟨.medium,3,0⟩), (1,⟨.wait,5,2⟩), (60,⟨.mass,6,1⟩), (24,⟨.basic,6,0⟩), (63,⟨.mass,3,2⟩), (24,⟨.ends,4,22⟩), (1,⟨.left,5,2⟩), (40,⟨.ends,5,21⟩), (24,⟨.span,0,3⟩), (41,⟨.span,0,5⟩)])
     (.fork 4
      (.leaf 737394 [(237500,⟨.basic,0,0⟩), (237500,⟨.medium,1,1⟩), (237500,⟨.unequal,2,0⟩), (231606,⟨.wait,3,2⟩), (578841,⟨.mass,5,1⟩), (418659,⟨.mass,6,1⟩), (399000,⟨.basic,6,0⟩), (997500,⟨.mass,2,2⟩), (231606,⟨.left,3,2⟩), (106788,⟨.ends,3,21⟩), (399000,⟨.ends,4,22⟩), (177864,⟨.ends,5,20⟩), (160530,⟨.ends,5,21⟩), (100894,⟨.span,0,3⟩), (399000,⟨.span,0,4⟩)])
      (.leaf 103642 [(71250,⟨.mass,2,1⟩), (12963,⟨.mass,3,1⟩), (129537,⟨.mass,4,1⟩), (12963,⟨.mass,5,1⟩), (58287,⟨.mass,6,1⟩), (47500,⟨.basic,6,0⟩), (47500,⟨.ends,2,21⟩), (56142,⟨.ends,3,21⟩), (47500,⟨.ends,4,21⟩), (51852,⟨.ends,5,20⟩), (4290,⟨.ends,5,21⟩), (47500,⟨.span,0,2⟩), (56142,⟨.span,0,3⟩)])))))

theorem checked7 : check 7 blank tree7 = true := by
  decide +kernel
#print axioms checked7

theorem span7 {x : Nat → Int} {N P : Int} {cmp : Nat → Bool}
    (hp : 0 ≤ P) (hq : P ≤ 2*N) (loc : Local 7 x N P cmp) :
    Holds 7 x N P (target 7) :=
  sound hp hq loc (by intro i b e; cases e) checked7
#print axioms span7


def tree8 : Tree :=
  (.fork 12
   (.fork 8
    (.fork 10
     (.fork 11
      (.leaf 5 [(5,⟨.unequal,5,0⟩), (5,⟨.symmetric,6,0⟩), (5,⟨.unequal,7,1⟩), (6,⟨.mass,5,3⟩), (5,⟨.span,0,5⟩)])
      (.fork 9
       (.leaf 1167 [(500,⟨.medium,3,1⟩), (500,⟨.unequal,4,0⟩), (117,⟨.wait,5,4⟩), (1050,⟨.unequal,5,1⟩), (700,⟨.unequal,6,1⟩), (350,⟨.unequal,6,0⟩), (1050,⟨.small,7,0⟩), (2100,⟨.mass,4,3⟩), (117,⟨.left,5,3⟩), (500,⟨.span,0,3⟩), (667,⟨.span,0,5⟩)])
       (.fork 6
        (.fork 7
         (.leaf 1025 [(116,⟨.medium,2,1⟩), (1025,⟨.unequal,3,0⟩), (445,⟨.symmetric,4,0⟩), (580,⟨.unequal,4,0⟩), (905,⟨.unequal,5,1⟩), (700,⟨.unequal,6,0⟩), (205,⟨.medium,6,0⟩), (905,⟨.symmetric,7,0⟩), (1578,⟨.mass,3,3⟩), (120,⟨.ends,5,33⟩), (963,⟨.mass,6,2⟩), (116,⟨.span,0,2⟩), (909,⟨.span,0,3⟩)])
         (.fork 2
          (.fork 0
           (.fork 1
            (.leaf 155400 [(116550,⟨.unequal,0,0⟩), (38850,⟨.medium,0,0⟩), (155400,⟨.unequal,1,0⟩), (38850,⟨.symmetric,2,0⟩), (116550,⟨.unequal,2,0⟩), (83300,⟨.symmetric,3,0⟩), (36630,⟨.symmetric,4,0⟩), (11200,⟨.unequal,4,1⟩), (72100,⟨.symmetric,6,0⟩), (107570,⟨.symmetric,7,0⟩), (256410,⟨.mass,0,3⟩), (139160,⟨.mass,3,2⟩), (72100,⟨.ends,3,33⟩), (63663,⟨.mass,4,2⟩), (35470,⟨.ends,4,33⟩), (47830,⟨.ends,5,33⟩), (231947,⟨.mass,6,2⟩)])
            (.fork 4
             (.fork 5
              (.leaf 2360367255 [(2188465065,⟨.symmetric,0,0⟩), (1002762775,⟨.unequal,1,1⟩), (1185702290,⟨.medium,1,1⟩), (2188465065,⟨.unequal,2,0⟩), (1622130525,⟨.unequal,3,1⟩), (15273447,⟨.wait,4,4⟩), (978890130,⟨.unequal,4,0⟩), (224368314,⟨.wait,5,4⟩), (738236730,⟨.unequal,6,0⟩), (1381477125,⟨.symmetric,7,0⟩), (1914736704,⟨.mass,0,2⟩), (171902190,⟨.ends,0,33⟩), (5471843574,⟨.mass,2,3⟩), (738236730,⟨.ends,3,33⟩), (15273447,⟨.left,4,3⟩), (627966948,⟨.ends,4,33⟩), (224368314,⟨.left,5,3⟩), (754521816,⟨.ends,5,33⟩), (3469712631,⟨.mass,6,2⟩)])
              (.fork 3
               (.leaf 1504270 [(1424796,⟨.small,0,1⟩), (79474,⟨.medium,0,1⟩), (1504270,⟨.unequal,1,0⟩), (28658,⟨.wait,2,4⟩), (1254540,⟨.unequal,2,0⟩), (577680,⟨.unequal,3,1⟩), (115884,⟨.wait,4,4⟩), (676860,⟨.symmetric,6,0⟩), (1254540,⟨.symmetric,7,0⟩), (3468342,⟨.mass,1,3⟩), (28658,⟨.left,2,3⟩), (221072,⟨.ends,2,33⟩), (676860,⟨.ends,3,33⟩), (115884,⟨.left,4,3⟩), (461796,⟨.ends,4,33⟩), (1398077,⟨.mass,5,2⟩), (249730,⟨.ends,5,32⟩), (1377049,⟨.mass,6,2⟩)])
               (.leaf 8670 [(5520,⟨.symmetric,0,0⟩), (2180,⟨.symmetric,1,0⟩), (970,⟨.unequal,1,1⟩), (2180,⟨.symmetric,6,0⟩), (970,⟨.unequal,6,0⟩), (5520,⟨.symmetric,7,0⟩), (11187,⟨.mass,0,2⟩), (3150,⟨.ends,0,32⟩), (2310,⟨.mass,1,2⟩), (2370,⟨.ends,1,33⟩), (3150,⟨.ends,2,33⟩), (16590,⟨.mass,3,2⟩), (3150,⟨.ends,3,33⟩), (2370,⟨.ends,4,33⟩), (2310,⟨.mass,5,2⟩), (3150,⟨.ends,5,32⟩), (11187,⟨.mass,6,2⟩)])))
             (.leaf 6120 [(4200,⟨.unequal,0,1⟩), (4200,⟨.small,1,0⟩), (2825,⟨.symmetric,4,0⟩), (975,⟨.wait,5,3⟩), (1920,⟨.symmetric,6,0⟩), (373,⟨.wait,7,3⟩), (3295,⟨.symmetric,7,0⟩), (9240,⟨.mass,0,2⟩), (1920,⟨.ends,0,33⟩), (1260,⟨.ends,2,21⟩), (2940,⟨.ends,2,22⟩), (13440,⟨.mass,3,2⟩), (1920,⟨.ends,3,33⟩), (373,⟨.right,4,3⟩), (1002,⟨.ends,4,32⟩), (975,⟨.left,5,3⟩), (580,⟨.ends,5,32⟩), (1270,⟨.ends,5,33⟩), (7872,⟨.mass,6,2⟩)])))
           (.leaf 959574 [(668794,⟨.wait,2,2⟩), (536130,⟨.small,2,1⟩), (140070,⟨.symmetric,3,0⟩), (396060,⟨.symmetric,6,0⟩), (536130,⟨.symmetric,7,0⟩), (290780,⟨.middle,0,2⟩), (668794,⟨.right,0,2⟩), (2006382,⟨.mass,1,2⟩), (396060,⟨.ends,3,33⟩), (574287,⟨.mass,4,2⟩), (140070,⟨.ends,4,33⟩), (76797,⟨.mass,5,2⟩), (186024,⟨.ends,5,33⟩), (972762,⟨.mass,6,2⟩), (186024,⟨.span,2,3⟩), (237420,⟨.span,2,6⟩)]))
          (.leaf 54995 [(33660,⟨.basic,0,0⟩), (33660,⟨.wait,3,2⟩), (25050,⟨.small,3,1⟩), (4050,⟨.unequal,4,1⟩), (2909,⟨.wait,5,3⟩), (8610,⟨.wait,6,4⟩), (8610,⟨.unequal,6,0⟩), (29610,⟨.symmetric,7,0⟩), (33660,⟨.right,1,2⟩), (100980,⟨.mass,3,2⟩), (8610,⟨.right,3,3⟩), (21000,⟨.ends,4,33⟩), (2909,⟨.left,5,3⟩), (22476,⟨.ends,5,33⟩), (96432,⟨.mass,6,2⟩), (21335,⟨.span,0,5⟩)])))
        (.fork 4
         (.leaf 12150032 [(2240695,⟨.basic,0,0⟩), (2240695,⟨.medium,1,1⟩), (2240695,⟨.medium,2,0⟩), (2288788,⟨.small,3,1⟩), (7380470,⟨.unequal,5,1⟩), (1582310,⟨.medium,5,1⟩), (8962780,⟨.unequal,6,0⟩), (10810630,⟨.symmetric,7,0⟩), (1339402,⟨.small,7,0⟩), (13444170,⟨.mass,2,2⟩), (8962780,⟨.ends,3,21⟩), (3187252,⟨.ends,4,33⟩), (17872452,⟨.mass,5,2⟩), (6486378,⟨.mass,6,2⟩), (9010873,⟨.span,0,3⟩), (898464,⟨.span,0,4⟩)])
         (.leaf 3410 [(3150,⟨.mass,2,1⟩), (1230,⟨.symmetric,4,0⟩), (50,⟨.wait,5,2⟩), (3380,⟨.unequal,5,1⟩), (3380,⟨.unequal,6,0⟩), (3410,⟨.symmetric,7,0⟩), (1260,⟨.ends,2,22⟩), (50,⟨.right,3,2⟩), (2100,⟨.ends,3,21⟩), (3963,⟨.mass,4,2⟩), (30,⟨.ends,4,32⟩), (2103,⟨.mass,5,2⟩), (2046,⟨.mass,6,2⟩), (1260,⟨.span,0,2⟩), (2150,⟨.span,0,3⟩)])))))
     (.fork 6
      (.leaf 7178580 [(3246330,⟨.unequal,3,1⟩), (2917293,⟨.small,4,0⟩), (329037,⟨.medium,4,0⟩), (6867870,⟨.small,7,1⟩), (310710,⟨.medium,7,1⟩), (1947798,⟨.mass,3,2⟩), (5852202,⟨.mass,4,2⟩), (1978580,⟨.middle,5,2⟩), (5200000,⟨.ends,5,21⟩), (7800000,⟨.mass,6,2⟩), (3246330,⟨.span,0,3⟩), (3932250,⟨.span,0,5⟩)])
      (.leaf 69 [(69,⟨.small,7,1⟩), (10,⟨.middle,3,2⟩), (69,⟨.mass,4,2⟩), (20,⟨.middle,5,2⟩), (9,⟨.ends,5,20⟩), (40,⟨.ends,5,21⟩), (69,⟨.mass,6,2⟩), (10,⟨.span,0,3⟩), (59,⟨.span,0,5⟩)])))
    (.leaf 25 [(5,⟨.wait,6,2⟩), (5,⟨.symmetric,6,0⟩), (20,⟨.symmetric,7,0⟩), (5,⟨.unequal,7,1⟩), (5,⟨.right,4,2⟩), (18,⟨.mass,6,2⟩), (5,⟨.span,0,4⟩), (20,⟨.span,0,7⟩)]))
   (.fork 10
    (.fork 6
     (.fork 8
      (.fork 9
       (.leaf 610 [(339,⟨.small,3,1⟩), (271,⟨.medium,3,1⟩), (610,⟨.unequal,4,1⟩), (580,⟨.unequal,5,0⟩), (30,⟨.medium,5,0⟩), (390,⟨.wait,6,2⟩), (1518,⟨.mass,4,3⟩), (220,⟨.middle,6,2⟩), (390,⟨.left,6,2⟩), (610,⟨.span,0,3⟩)])
       (.leaf 22 [(16,⟨.medium,5,0⟩), (16,⟨.wait,6,2⟩), (6,⟨.small,7,0⟩), (21,⟨.mass,4,2⟩), (6,⟨.ends,4,33⟩), (27,⟨.mass,5,2⟩), (16,⟨.left,6,2⟩), (6,⟨.span,0,4⟩), (16,⟨.span,0,5⟩)]))
      (.fork 2
       (.fork 4
        (.fork 5
         (.leaf 14374885 [(14374885,⟨.basic,0,0⟩), (8624931,⟨.small,1,1⟩), (5749954,⟨.medium,1,1⟩), (14374885,⟨.unequal,2,1⟩), (14374885,⟨.unequal,3,0⟩), (2974839,⟨.wait,4,2⟩), (2825046,⟨.wait,4,3⟩), (8222592,⟨.wait,6,2⟩), (3629193,⟨.small,6,1⟩), (3629193,⟨.small,7,0⟩), (34499724,⟨.mass,2,3⟩), (8575000,⟨.middle,4,2⟩), (5799885,⟨.left,4,2⟩), (24667776,⟨.mass,5,2⟩), (2523100,⟨.middle,6,2⟩), (8222592,⟨.left,6,2⟩)])
         (.leaf 86877294 [(34404615,⟨.unequal,3,0⟩), (20642769,⟨.medium,3,0⟩), (2340240,⟨.wait,5,4⟩), (31829910,⟨.small,5,0⟩), (25291693,⟨.wait,6,2⟩), (54386631,⟨.small,6,1⟩), (54386631,⟨.small,7,0⟩), (103213845,⟨.mass,2,2⟩), (2340240,⟨.right,2,3⟩), (29489670,⟨.ends,2,33⟩), (55047384,⟨.ends,4,21⟩), (158446155,⟨.mass,5,2⟩), (7198970,⟨.middle,6,2⟩), (25291693,⟨.left,6,2⟩), (31829910,⟨.span,0,2⟩), (55047384,⟨.span,0,3⟩)]))
        (.fork 0
         (.leaf 122000 [(122000,⟨.unequal,0,0⟩), (61295,⟨.symmetric,1,0⟩), (60705,⟨.small,1,0⟩), (35270,⟨.wait,6,2⟩), (86730,⟨.small,6,1⟩), (86730,⟨.small,7,0⟩), (146400,⟨.mass,0,2⟩), (24282,⟨.mass,1,2⟩), (32730,⟨.middle,2,2⟩), (89270,⟨.ends,2,21⟩), (201555,⟨.mass,3,2⟩), (54350,⟨.middle,4,2⟩), (67650,⟨.ends,4,20⟩), (173460,⟨.mass,5,2⟩), (35270,⟨.left,6,2⟩)])
         (.leaf 155 [(112,⟨.small,0,1⟩), (112,⟨.small,1,0⟩), (43,⟨.wait,2,2⟩), (43,⟨.wait,6,2⟩), (112,⟨.small,6,1⟩), (112,⟨.small,7,0⟩), (43,⟨.right,0,2⟩), (224,⟨.mass,1,2⟩), (60,⟨.middle,2,2⟩), (95,⟨.ends,2,20⟩), (190,⟨.mass,3,2⟩), (60,⟨.middle,4,2⟩), (95,⟨.ends,4,20⟩), (224,⟨.mass,5,2⟩), (43,⟨.left,6,2⟩)])))
       (.leaf 14203445 [(12610630,⟨.basic,0,0⟩), (12610630,⟨.wait,3,2⟩), (12610630,⟨.symmetric,3,0⟩), (6305315,⟨.wait,4,3⟩), (7988426,⟨.wait,6,1⟩), (5104616,⟨.small,6,1⟩), (1110403,⟨.mass,7,1⟩), (5104616,⟨.small,7,0⟩), (12610630,⟨.right,1,2⟩), (45398268,⟨.mass,3,2⟩), (7898130,⟨.middle,4,2⟩), (6305315,⟨.left,4,2⟩), (9098829,⟨.mass,5,2⟩), (7988426,⟨.left,6,2⟩), (1110403,⟨.ends,6,20⟩), (1592815,⟨.span,0,4⟩)])))
     (.leaf 175 [(115,⟨.wait,5,2⟩), (115,⟨.symmetric,5,0⟩), (115,⟨.wait,6,2⟩), (115,⟨.right,3,2⟩), (414,⟨.mass,5,2⟩), (60,⟨.middle,6,2⟩), (115,⟨.left,6,2⟩), (115,⟨.span,0,3⟩), (60,⟨.span,0,6⟩)]))
    (.leaf 4 [(3,⟨.mass,5,1⟩), (3,⟨.mass,7,1⟩), (2,⟨.basic,7,0⟩), (2,⟨.ends,5,21⟩), (2,⟨.ends,6,21⟩), (2,⟨.span,0,5⟩), (2,⟨.span,0,6⟩)])))

theorem checked8 : check 8 blank tree8 = true := by
  decide +kernel
#print axioms checked8

theorem span8 {x : Nat → Int} {N P : Int} {cmp : Nat → Bool}
    (hp : 0 ≤ P) (hq : P ≤ 2*N) (loc : Local 8 x N P cmp) :
    Holds 8 x N P (target 8) :=
  sound hp hq loc (by intro i b e; cases e) checked8
#print axioms span8


def tree9 : Tree :=
  (.fork 14
   (.fork 10
    (.fork 12
     (.fork 13
      (.leaf 1821405 [(1057190,⟨.unequal,5,1⟩), (128520,⟨.small,5,1⟩), (1185710,⟨.unequal,6,0⟩), (128520,⟨.symmetric,7,0⟩), (1692885,⟨.unequal,7,0⟩), (1821405,⟨.unequal,8,1⟩), (634314,⟨.mass,5,2⟩), (2185686,⟨.mass,6,3⟩), (1185710,⟨.span,0,5⟩), (635695,⟨.span,0,7⟩)])
      (.fork 11
       (.leaf 74 [(65,⟨.unequal,5,0⟩), (9,⟨.medium,5,0⟩), (4,⟨.wait,6,3⟩), (70,⟨.unequal,6,1⟩), (35,⟨.unequal,7,1⟩), (35,⟨.unequal,7,0⟩), (70,⟨.unequal,8,0⟩), (105,⟨.mass,5,3⟩), (4,⟨.left,6,3⟩), (42,⟨.mass,7,2⟩), (74,⟨.span,0,5⟩)])
       (.fork 8
        (.fork 9
         (.fork 4
          (.fork 6
           (.fork 5
            (.leaf 315700 [(151365,⟨.basic,0,0⟩), (151365,⟨.small,1,1⟩), (43970,⟨.unequal,2,1⟩), (107395,⟨.unequal,2,0⟩), (315700,⟨.unequal,3,1⟩), (315700,⟨.unequal,4,0⟩), (21525,⟨.wait,5,4⟩), (294175,⟨.unequal,5,0⟩), (260365,⟨.unequal,6,1⟩), (197225,⟨.unequal,7,0⟩), (63140,⟨.medium,7,0⟩), (281890,⟨.symmetric,8,0⟩), (306621,⟨.mass,2,3⟩), (451059,⟨.mass,4,3⟩), (21525,⟨.left,5,3⟩), (33810,⟨.ends,6,33⟩), (287469,⟨.mass,7,2⟩), (164335,⟨.span,0,3⟩)])
            (.fork 2
             (.leaf 18450 [(2505,⟨.small,0,1⟩), (2505,⟨.unequal,1,0⟩), (15945,⟨.unequal,3,1⟩), (15945,⟨.unequal,4,0⟩), (201,⟨.wait,5,3⟩), (11275,⟨.unequal,5,1⟩), (7175,⟨.unequal,5,0⟩), (16620,⟨.unequal,6,1⟩), (10675,⟨.unequal,7,0⟩), (5945,⟨.medium,7,0⟩), (16620,⟨.symmetric,8,0⟩), (5511,⟨.mass,1,2⟩), (4056,⟨.mass,2,2⟩), (201,⟨.right,2,3⟩), (2304,⟨.ends,2,33⟩), (34212,⟨.mass,4,3⟩), (1830,⟨.ends,6,33⟩), (16377,⟨.mass,7,2⟩), (15945,⟨.span,0,3⟩)])
             (.leaf 1135493730 [(441110584,⟨.basic,0,0⟩), (441110584,⟨.wait,3,2⟩), (814127580,⟨.medium,3,1⟩), (814127580,⟨.unequal,4,0⟩), (460124260,⟨.symmetric,5,0⟩), (675369470,⟨.unequal,5,1⟩), (1022324790,⟨.unequal,6,1⟩), (660152150,⟨.unequal,7,0⟩), (362172640,⟨.medium,7,0⟩), (1022324790,⟨.symmetric,8,0⟩), (441110584,⟨.right,1,2⟩), (1124781525,⟨.mass,2,2⟩), (321366150,⟨.ends,2,33⟩), (198550227,⟨.mass,3,2⟩), (2096004084,⟨.mass,4,3⟩), (113168940,⟨.ends,6,33⟩), (1009486164,⟨.mass,7,2⟩), (321366150,⟨.span,0,2⟩), (373016996,⟨.span,0,3⟩)])))
           (.leaf 43124655 [(16829241,⟨.wait,5,2⟩), (8145414,⟨.wait,5,3⟩), (43124655,⟨.unequal,5,1⟩), (7689659,⟨.wait,6,3⟩), (647496,⟨.wait,6,4⟩), (34787500,⟨.unequal,6,1⟩), (34787500,⟨.medium,7,0⟩), (34787500,⟨.symmetric,8,0⟩), (18150000,⟨.middle,3,2⟩), (24974655,⟨.right,3,2⟩), (125235000,⟨.mass,4,3⟩), (8337155,⟨.left,6,3⟩), (20872500,⟨.mass,7,2⟩), (43124655,⟨.span,0,3⟩)]))
          (.leaf 1100 [(1100,⟨.wait,4,2⟩), (1100,⟨.unequal,4,1⟩), (150,⟨.wait,5,4⟩), (950,⟨.unequal,5,0⟩), (339,⟨.wait,6,4⟩), (98,⟨.large,6,1⟩), (513,⟨.medium,6,1⟩), (611,⟨.medium,7,0⟩), (761,⟨.basic,8,0⟩), (1100,⟨.right,2,2⟩), (3960,⟨.mass,4,3⟩), (150,⟨.left,5,3⟩), (339,⟨.left,6,3⟩), (1100,⟨.span,0,2⟩)]))
         (.fork 6
          (.fork 7
           (.leaf 1401210 [(441119,⟨.medium,2,1⟩), (1401210,⟨.unequal,3,0⟩), (944880,⟨.unequal,4,1⟩), (264780,⟨.unequal,5,1⟩), (290550,⟨.unequal,5,0⟩), (87552,⟨.wait,6,4⟩), (456330,⟨.unequal,7,0⟩), (845880,⟨.symmetric,8,0⟩), (3004809,⟨.mass,3,3⟩), (456330,⟨.ends,4,33⟩), (389550,⟨.ends,5,33⟩), (87552,⟨.left,6,3⟩), (467778,⟨.ends,6,33⟩), (2144751,⟨.mass,7,2⟩), (441119,⟨.span,0,2⟩), (960091,⟨.span,0,3⟩)])
           (.fork 2
            (.fork 4
             (.fork 5
              (.leaf 7404830 [(7404830,⟨.basic,0,0⟩), (7124530,⟨.small,1,1⟩), (280300,⟨.medium,1,1⟩), (7404830,⟨.unequal,2,0⟩), (143062,⟨.wait,3,4⟩), (6277600,⟨.unequal,3,0⟩), (3064460,⟨.unequal,4,1⟩), (376656,⟨.wait,5,4⟩), (3213140,⟨.unequal,7,0⟩), (6277600,⟨.symmetric,8,0⟩), (16851226,⟨.mass,2,3⟩), (143062,⟨.left,3,3⟩), (984168,⟨.ends,3,33⟩), (3213140,⟨.ends,4,33⟩), (376656,⟨.left,5,3⟩), (2687804,⟨.ends,5,33⟩), (7389893,⟨.mass,6,2⟩), (1127230,⟨.ends,6,33⟩), (7711865,⟨.mass,7,2⟩)])
              (.fork 0
               (.fork 3
                (.leaf 1718270 [(1718270,⟨.small,0,1⟩), (1718270,⟨.unequal,1,0⟩), (3970,⟨.wait,2,4⟩), (1430660,⟨.unequal,2,0⟩), (30914,⟨.wait,3,4⟩), (994110,⟨.unequal,3,0⟩), (994110,⟨.symmetric,7,0⟩), (1281720,⟨.symmetric,8,0⟩), (3780194,⟨.mass,1,3⟩), (3970,⟨.left,2,3⟩), (283640,⟨.ends,2,33⟩), (30914,⟨.left,3,3⟩), (405636,⟨.ends,3,33⟩), (295657,⟨.mass,4,2⟩), (994110,⟨.ends,4,33⟩), (1703718,⟨.mass,5,2⟩), (287610,⟨.ends,5,33⟩), (511726,⟨.mass,6,2⟩), (436550,⟨.ends,6,32⟩), (1860407,⟨.mass,7,2⟩)])
                (.fork 1
                 (.leaf 7717847930 [(5152839980,⟨.unequal,0,0⟩), (2565007950,⟨.medium,0,0⟩), (5595082730,⟨.symmetric,1,0⟩), (3124623230,⟨.unequal,2,1⟩), (350998850,⟨.unequal,3,0⟩), (343022350,⟨.symmetric,5,0⟩), (53598450,⟨.unequal,6,1⟩), (2527362500,⟨.unequal,7,0⟩), (4654799650,⟨.symmetric,8,0⟩), (13878431826,⟨.mass,0,3⟩), (2122765200,⟨.ends,1,33⟩), (2470459500,⟨.ends,2,33⟩), (2773624380,⟨.ends,3,33⟩), (16298451685,⟨.mass,4,2⟩), (2473764050,⟨.ends,4,33⟩), (2127437150,⟨.ends,5,33⟩), (1304826825,⟨.mass,6,2⟩), (3063048280,⟨.ends,6,32⟩), (10450500490,⟨.mass,7,2⟩)])
                 (.leaf 2920 [(2100,⟨.symmetric,0,0⟩), (1230,⟨.symmetric,1,0⟩), (360,⟨.symmetric,3,0⟩), (360,⟨.symmetric,5,0⟩), (1230,⟨.symmetric,7,0⟩), (2100,⟨.symmetric,8,0⟩), (4130,⟨.mass,0,2⟩), (820,⟨.ends,0,33⟩), (913,⟨.mass,1,2⟩), (870,⟨.ends,1,33⟩), (1230,⟨.ends,2,33⟩), (3783,⟨.mass,3,2⟩), (460,⟨.ends,3,33⟩), (3783,⟨.mass,4,2⟩), (1230,⟨.ends,4,33⟩), (870,⟨.ends,5,33⟩), (913,⟨.mass,6,2⟩), (820,⟨.ends,6,33⟩), (4130,⟨.mass,7,2⟩)])))
               (.leaf 1103734 [(42354,⟨.small,0,1⟩), (42354,⟨.small,1,0⟩), (1061380,⟨.wait,2,2⟩), (1103734,⟨.small,2,1⟩), (39174,⟨.wait,3,4⟩), (885780,⟨.unequal,3,0⟩), (231420,⟨.unequal,4,0⟩), (654360,⟨.symmetric,7,0⟩), (885780,⟨.symmetric,8,0⟩), (1061380,⟨.right,0,2⟩), (84708,⟨.mass,1,2⟩), (3099432,⟨.mass,2,2⟩), (39174,⟨.left,3,3⟩), (178780,⟨.ends,3,33⟩), (654360,⟨.ends,4,33⟩), (948822,⟨.mass,5,2⟩), (231420,⟨.ends,5,33⟩), (439747,⟨.mass,6,2⟩), (217954,⟨.ends,6,33⟩), (1294307,⟨.mass,7,2⟩)])))
             (.leaf 1700238 [(1144710,⟨.small,0,1⟩), (1144710,⟨.small,1,0⟩), (53088,⟨.wait,3,4⟩), (679490,⟨.unequal,4,1⟩), (203714,⟨.wait,5,3⟩), (177856,⟨.wait,7,3⟩), (465220,⟨.unequal,7,0⟩), (1144710,⟨.symmetric,8,0⟩), (2289420,⟨.mass,1,2⟩), (572355,⟨.ends,2,21⟩), (572355,⟨.ends,2,22⟩), (53088,⟨.left,3,3⟩), (502440,⟨.ends,3,33⟩), (3702888,⟨.mass,4,2⟩), (177856,⟨.right,4,3⟩), (287364,⟨.ends,4,33⟩), (203714,⟨.left,5,3⟩), (475776,⟨.ends,5,33⟩), (555528,⟨.ends,6,33⟩), (2631174,⟨.mass,7,2⟩), (555528,⟨.span,0,3⟩)]))
            (.leaf 4670890 [(4250240,⟨.basic,0,0⟩), (4250240,⟨.wait,3,2⟩), (4250240,⟨.small,3,1⟩), (2198400,⟨.unequal,4,1⟩), (429116,⟨.wait,5,4⟩), (801430,⟨.unequal,5,0⟩), (2051840,⟨.symmetric,7,0⟩), (3869460,⟨.symmetric,8,0⟩), (4250240,⟨.right,1,2⟩), (12750720,⟨.mass,3,2⟩), (2051840,⟨.ends,4,33⟩), (429116,⟨.left,5,3⟩), (1388504,⟨.ends,5,33⟩), (3285863,⟨.mass,6,2⟩), (801430,⟨.ends,6,33⟩), (5126681,⟨.mass,7,2⟩), (420650,⟨.span,0,5⟩)])))
          (.leaf 996636600 [(596344650,⟨.wait,5,2⟩), (527173360,⟨.symmetric,5,0⟩), (174333310,⟨.wait,6,3⟩), (73192650,⟨.symmetric,6,0⟩), (473484600,⟨.symmetric,7,0⟩), (69171290,⟨.wait,8,3⟩), (542655890,⟨.symmetric,8,0⟩), (596344650,⟨.right,3,2⟩), (1401021825,⟨.mass,4,2⟩), (400291950,⟨.ends,4,33⟩), (704316141,⟨.mass,5,2⟩), (69171290,⟨.right,5,3⟩), (174333310,⟨.left,6,3⟩), (279647400,⟨.ends,6,32⟩), (1024712034,⟨.mass,7,2⟩), (596344650,⟨.span,0,3⟩), (400291950,⟨.span,0,4⟩)])))
        (.fork 6
         (.leaf 40390 [(21585,⟨.small,3,0⟩), (7195,⟨.medium,3,0⟩), (390,⟨.wait,5,4⟩), (22280,⟨.unequal,6,1⟩), (6500,⟨.medium,6,1⟩), (28780,⟨.unequal,7,0⟩), (40390,⟨.symmetric,8,0⟩), (43170,⟨.mass,3,2⟩), (28780,⟨.ends,4,21⟩), (390,⟨.left,5,3⟩), (11220,⟨.ends,5,33⟩), (56538,⟨.mass,6,2⟩), (24234,⟨.mass,7,2⟩), (28780,⟨.span,0,3⟩), (11610,⟨.span,0,5⟩)])
         (.leaf 1346420 [(893592,⟨.mass,3,1⟩), (113207,⟨.wait,5,2⟩), (637485,⟨.symmetric,5,0⟩), (113207,⟨.wait,6,2⟩), (1346420,⟨.unequal,6,1⟩), (1346420,⟨.unequal,7,0⟩), (1346420,⟨.symmetric,8,0⟩), (113207,⟨.right,3,2⟩), (417103,⟨.ends,3,21⟩), (107175,⟨.ends,3,22⟩), (113207,⟨.right,4,2⟩), (595728,⟨.ends,4,21⟩), (1615704,⟨.mass,5,2⟩), (807852,⟨.mass,6,2⟩), (807852,⟨.mass,7,2⟩), (637485,⟨.span,0,3⟩), (708935,⟨.span,0,4⟩)])))))
     (.fork 6
      (.fork 8
       (.fork 9
        (.leaf 2812500 [(1075596,⟨.small,3,1⟩), (1091319,⟨.medium,3,1⟩), (1895585,⟨.unequal,4,1⟩), (271330,⟨.unequal,4,0⟩), (2812500,⟨.unequal,5,0⟩), (437500,⟨.wait,6,2⟩), (2812500,⟨.small,8,1⟩), (5812500,⟨.mass,4,3⟩), (1250000,⟨.middle,6,2⟩), (437500,⟨.left,6,2⟩), (1125000,⟨.ends,6,22⟩), (2812500,⟨.mass,7,2⟩), (2166915,⟨.span,0,3⟩), (645585,⟨.span,0,5⟩)])
        (.leaf 386568 [(210051,⟨.small,5,0⟩), (70017,⟨.medium,5,0⟩), (106500,⟨.small,7,0⟩), (19660,⟨.unequal,8,1⟩), (346209,⟨.small,8,1⟩), (20699,⟨.medium,8,1⟩), (372750,⟨.mass,4,2⟩), (106500,⟨.ends,4,33⟩), (47352,⟨.mass,5,2⟩), (280068,⟨.ends,6,21⟩), (431898,⟨.mass,7,2⟩), (106500,⟨.span,0,4⟩), (280068,⟨.span,0,5⟩)]))
       (.fork 2
        (.fork 4
         (.fork 5
          (.leaf 15180 [(15180,⟨.basic,0,0⟩), (9108,⟨.small,1,1⟩), (6072,⟨.medium,1,1⟩), (15180,⟨.unequal,2,1⟩), (15180,⟨.unequal,3,0⟩), (6092,⟨.wait,4,2⟩), (1508,⟨.wait,4,3⟩), (14835,⟨.small,8,1⟩), (345,⟨.medium,8,1⟩), (36432,⟨.mass,2,3⟩), (7580,⟨.middle,4,2⟩), (7600,⟨.left,4,2⟩), (15870,⟨.mass,5,2⟩), (4600,⟨.middle,6,2⟩), (10580,⟨.ends,6,21⟩), (15870,⟨.mass,7,2⟩)])
          (.leaf 52860 [(20895,⟨.unequal,3,0⟩), (12537,⟨.medium,3,0⟩), (1518,⟨.wait,5,4⟩), (19428,⟨.small,5,0⟩), (5715,⟨.symmetric,8,0⟩), (47145,⟨.small,8,1⟩), (62685,⟨.mass,2,2⟩), (1518,⟨.right,2,3⟩), (17910,⟨.ends,2,33⟩), (33432,⟨.ends,4,21⟩), (97293,⟨.mass,5,2⟩), (21430,⟨.middle,6,2⟩), (31430,⟨.ends,6,21⟩), (50574,⟨.mass,7,2⟩), (19428,⟨.span,0,2⟩), (33432,⟨.span,0,3⟩)]))
         (.fork 0
          (.leaf 385500 [(385500,⟨.unequal,0,0⟩), (193005,⟨.symmetric,1,0⟩), (192495,⟨.small,1,0⟩), (15675,⟨.symmetric,8,0⟩), (369825,⟨.small,8,1⟩), (462600,⟨.mass,0,2⟩), (76998,⟨.mass,1,2⟩), (102970,⟨.middle,2,2⟩), (282530,⟨.ends,2,21⟩), (633495,⟨.mass,3,2⟩), (175800,⟨.middle,4,2⟩), (209700,⟨.ends,4,20⟩), (579525,⟨.mass,5,2⟩), (138950,⟨.middle,6,2⟩), (246550,⟨.ends,6,21⟩), (379230,⟨.mass,7,2⟩)])
          (.leaf 19930200 [(11016300,⟨.small,0,1⟩), (11016300,⟨.small,1,0⟩), (8913900,⟨.wait,2,1⟩), (978165,⟨.symmetric,8,0⟩), (18952035,⟨.small,8,1⟩), (8913900,⟨.right,0,2⟩), (22032600,⟨.mass,1,2⟩), (6811500,⟨.middle,2,2⟩), (13118700,⟨.ends,2,20⟩), (24966750,⟨.mass,3,2⟩), (8082150,⟨.middle,4,2⟩), (11848050,⟨.ends,4,20⟩), (30800085,⟨.mass,5,2⟩), (7295510,⟨.middle,6,2⟩), (12634690,⟨.ends,6,21⟩), (19538934,⟨.mass,7,2⟩)])))
        (.leaf 155937516 [(97389705,⟨.basic,0,0⟩), (97389705,⟨.wait,3,2⟩), (97389705,⟨.symmetric,3,0⟩), (83804607,⟨.wait,4,2⟩), (6792549,⟨.wait,4,3⟩), (18563990,⟨.wait,8,2⟩), (155937516,⟨.small,8,1⟩), (97389705,⟨.right,1,2⟩), (350602938,⟨.mass,3,2⟩), (65340360,⟨.middle,4,2⟩), (90597156,⟨.left,4,2⟩), (100245546,⟨.mass,5,2⟩), (37127980,⟨.middle,6,2⟩), (18563990,⟨.right,6,2⟩), (100245546,⟨.ends,6,20⟩), (155937516,⟨.mass,7,2⟩), (58547811,⟨.span,0,4⟩)])))
      (.leaf 525 [(180,⟨.wait,5,2⟩), (180,⟨.symmetric,5,0⟩), (5,⟨.wait,6,2⟩), (525,⟨.small,8,1⟩), (180,⟨.right,3,2⟩), (648,⟨.mass,5,2⟩), (170,⟨.middle,6,2⟩), (5,⟨.left,6,2⟩), (350,⟨.ends,6,21⟩), (525,⟨.mass,7,2⟩), (180,⟨.span,0,3⟩), (345,⟨.span,0,6⟩)])))
    (.leaf 25 [(9,⟨.wait,7,2⟩), (9,⟨.small,7,1⟩), (20,⟨.unequal,8,1⟩), (5,⟨.unequal,8,0⟩), (9,⟨.right,5,2⟩), (27,⟨.mass,7,2⟩), (9,⟨.span,0,5⟩), (16,⟨.span,0,8⟩)]))
   (.fork 12
    (.fork 8
     (.fork 10
      (.fork 11
       (.leaf 610 [(239,⟨.medium,4,1⟩), (610,⟨.unequal,5,0⟩), (415,⟨.unequal,6,0⟩), (195,⟨.medium,6,0⟩), (400,⟨.wait,7,2⟩), (1449,⟨.mass,5,3⟩), (210,⟨.middle,7,2⟩), (400,⟨.left,7,2⟩), (239,⟨.span,0,4⟩), (371,⟨.span,0,5⟩)])
       (.leaf 26 [(20,⟨.unequal,5,1⟩), (12,⟨.small,6,0⟩), (8,⟨.medium,6,0⟩), (20,⟨.wait,7,2⟩), (6,⟨.small,8,0⟩), (33,⟨.mass,5,2⟩), (6,⟨.ends,5,33⟩), (27,⟨.mass,6,2⟩), (20,⟨.left,7,2⟩), (26,⟨.span,0,5⟩)]))
      (.fork 4
       (.fork 6
        (.fork 7
         (.leaf 13260380 [(3657997,⟨.medium,2,1⟩), (13260380,⟨.unequal,3,0⟩), (11583845,⟨.unequal,4,0⟩), (1676535,⟨.medium,4,0⟩), (6645380,⟨.wait,5,2⟩), (6252351,⟨.wait,7,2⟩), (6040479,⟨.small,7,1⟩), (6040479,⟨.small,8,0⟩), (26886447,⟨.mass,3,3⟩), (6615000,⟨.middle,5,2⟩), (6645380,⟨.left,5,2⟩), (18757053,⟨.mass,6,2⟩), (967550,⟨.middle,7,2⟩), (6252351,⟨.left,7,2⟩), (3657997,⟨.span,0,2⟩), (9602383,⟨.span,0,3⟩)])
         (.leaf 1273639605 [(699344415,⟨.unequal,3,1⟩), (699344415,⟨.unequal,4,0⟩), (74763465,⟨.wait,6,4⟩), (434426307,⟨.small,6,0⟩), (394020319,⟨.wait,7,2⟩), (740508606,⟨.small,7,1⟩), (740508606,⟨.small,8,0⟩), (1678426596,⟨.mass,3,2⟩), (74763465,⟨.right,3,3⟩), (359662842,⟨.ends,3,33⟩), (839213298,⟨.ends,5,21⟩), (2440880904,⟨.mass,6,2⟩), (139110680,⟨.middle,7,2⟩), (394020319,⟨.left,7,2⟩), (1133770722,⟨.span,0,3⟩), (139868883,⟨.span,0,5⟩)]))
        (.fork 0
         (.fork 2
          (.leaf 2832298770 [(2832298770,⟨.small,0,1⟩), (1391822635,⟨.unequal,1,1⟩), (1440476135,⟨.unequal,1,0⟩), (145960500,⟨.unequal,2,0⟩), (2686338270,⟨.small,2,0⟩), (1204544802,⟨.wait,3,2⟩), (784742400,⟨.wait,7,2⟩), (2047556370,⟨.small,7,1⟩), (2047556370,⟨.small,8,0⟩), (5395963713,⟨.mass,1,2⟩), (497918630,⟨.middle,3,2⟩), (1204544802,⟨.left,3,2⟩), (1129835338,⟨.ends,3,21⟩), (3435638547,⟨.mass,4,2⟩), (1091413230,⟨.middle,5,2⟩), (1740885540,⟨.ends,5,20⟩), (4095112740,⟨.mass,6,2⟩), (784742400,⟨.left,7,2⟩)])
          (.leaf 19930200 [(978165,⟨.symmetric,0,0⟩), (18952035,⟨.small,0,0⟩), (8913900,⟨.wait,7,1⟩), (11016300,⟨.small,7,1⟩), (11016300,⟨.small,8,0⟩), (19538934,⟨.mass,0,2⟩), (7295510,⟨.middle,1,2⟩), (12634690,⟨.ends,1,21⟩), (30800085,⟨.mass,2,2⟩), (8082150,⟨.middle,3,2⟩), (11848050,⟨.ends,3,20⟩), (24966750,⟨.mass,4,2⟩), (6811500,⟨.middle,5,2⟩), (13118700,⟨.ends,5,20⟩), (22032600,⟨.mass,6,2⟩), (8913900,⟨.left,7,2⟩)]))
         (.leaf 9545 [(9545,⟨.wait,2,2⟩), (7580,⟨.basic,2,0⟩), (1965,⟨.small,2,1⟩), (4445,⟨.wait,3,3⟩), (2507,⟨.wait,7,2⟩), (7038,⟨.small,7,1⟩), (7038,⟨.small,8,0⟩), (9545,⟨.right,0,2⟩), (28635,⟨.mass,2,2⟩), (5100,⟨.middle,3,2⟩), (4445,⟨.left,3,2⟩), (6555,⟨.mass,4,2⟩), (2990,⟨.middle,5,2⟩), (6555,⟨.ends,5,20⟩), (14076,⟨.mass,6,2⟩), (2507,⟨.left,7,2⟩)])))
       (.leaf 7585665 [(4385665,⟨.wait,4,2⟩), (4385665,⟨.symmetric,4,0⟩), (4385665,⟨.wait,5,2⟩), (3513990,⟨.wait,7,1⟩), (925872,⟨.wait,7,2⟩), (3145803,⟨.small,7,1⟩), (3145803,⟨.small,8,0⟩), (4385665,⟨.right,2,2⟩), (15788394,⟨.mass,4,2⟩), (3200000,⟨.middle,5,2⟩), (4385665,⟨.left,5,2⟩), (6291606,⟨.mass,6,2⟩), (4439862,⟨.left,7,2⟩), (4385665,⟨.span,0,2⟩), (3200000,⟨.span,0,5⟩)])))
     (.leaf 175 [(115,⟨.wait,6,2⟩), (115,⟨.symmetric,6,0⟩), (115,⟨.wait,7,2⟩), (115,⟨.right,4,2⟩), (414,⟨.mass,6,2⟩), (60,⟨.middle,7,2⟩), (115,⟨.left,7,2⟩), (115,⟨.span,0,4⟩), (60,⟨.span,0,7⟩)]))
    (.leaf 5 [(3,⟨.mass,6,1⟩), (3,⟨.mass,8,1⟩), (2,⟨.basic,8,0⟩), (2,⟨.ends,6,21⟩), (3,⟨.ends,7,20⟩), (2,⟨.span,0,6⟩), (3,⟨.span,0,7⟩)])))

theorem checked9 : check 9 blank tree9 = true := by
  decide +kernel
#print axioms checked9

theorem span9 {x : Nat → Int} {N P : Int} {cmp : Nat → Bool}
    (hp : 0 ≤ P) (hq : P ≤ 2*N) (loc : Local 9 x N P cmp) :
    Holds 9 x N P (target 9) :=
  sound hp hq loc (by intro i b e; cases e) checked9
#print axioms span9



/-- At a comparable adjacent gap, either use the gap by itself or
    pair it with a neighboring gap. Left and right subblocks use the
    preceding bounds. Positions i are numbered starting from 0. -/
def splitOK (n i : Nat) (p : Int) : Bool :=
  let b := fun j => base j + gain j * p
  let j := n-1-i
  decide (b n ≤ b i + 1000000 + b j ∨
     (i > 0 ∧ b n ≤ b (i-1) + 2000000 + b j) ∨
     (j > 0 ∧ b n ≤ b i + 2000000 + b (j-1)))

theorem comparable_splits :
    (List.range 8).all (fun m => (List.range (m+2)).all (fun i =>
      ([0,1,2] : List Int).all (fun p => splitOK (m+2) i p))) = true := by
  decide +kernel
#print axioms comparable_splits

theorem residues :
    9*790300 ≤ base 9 ∧ (List.range 10).all (fun k =>
      decide ((k:Int)*790300-216000 ≤ base k)) = true := by
  decide +kernel
#print axioms residues
end Span
