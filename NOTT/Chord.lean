import NOTT.Tails

/- Endpoint certificates for real interpolation, using only integer
   arithmetic. u and v are the barycentric weights before division.
   One inequality transports a chord through both geometric recurrences. -/
namespace Insertion

structure Chord where
  x : Int
  y : Int
  deriving Repr, DecidableEq

namespace Chord

def add (z w : Chord) : Chord := ⟨z.x+w.x,z.y+w.y⟩
def mul (c : Int) (z : Chord) : Chord := ⟨c*z.x,c*z.y⟩
def val (z : Chord) (u v : Int) := u*z.x+v*z.y

end Chord

structure Grid where
  l : Int
  r : Int
  den : Int
  deriving Repr, DecidableEq

namespace Grid
open Law
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 20000

def u (g : Grid) (a : Law) := g.r*a.b-1000*a.P
def v (g : Grid) (a : Law) := 1000*a.P-g.l*a.b
def norm (g : Grid) (a : Law) := 10000*g.den*(g.u a+g.v a)
def cost (g : Grid) (a : Law) (z : Chord) := 3337*a.S*z.val (g.u a) (g.v a)
def Bound (g : Grid) (a : Law) (p : Int) (z : Chord) : Prop :=
  g.norm a*p ≤ g.cost a z

structure Inside (g : Grid) (a : Law) : Prop where
  law : a.Setup
  lower : 1000 ≤ g.l
  ordered : g.l < g.r
  scale : 0 < g.den
  left : 0 ≤ g.u a
  right : 0 ≤ g.v a

variable {a : Law} {g : Grid} {z w : Chord} {p q c : Int}

theorem total (g : Grid) (a : Law) : g.u a+g.v a = (g.r-g.l)*a.b := by
  unfold u v;ipoly

theorem weights (h : g.Inside a) : 0 < g.u a+g.v a := by
  rw [total]
  exact Int.mul_pos (Int.sub_pos_of_lt h.ordered) h.law.pos

theorem norm_pos (h : g.Inside a) : 0 < g.norm a :=
  Int.mul_pos (Int.mul_pos (by decide) h.scale) (weights h)

theorem zero (g : Grid) (a : Law) : g.Bound a 0 ⟨0,0⟩ := by
  simp [Bound,cost,Chord.val]

theorem add (h : g.Bound a p z) (t : g.Bound a q w) :
    g.Bound a (p+q) (z.add w) := by
  unfold Bound cost Chord.val Chord.add at *
  rw [Int.mul_add,show g.u a*(z.x+w.x)+g.v a*(z.y+w.y) =
      g.u a*z.x+g.v a*z.y+(g.u a*w.x+g.v a*w.y) by ipoly,Int.mul_add (3337*a.S)]
  exact Int.add_le_add h t

theorem scale (h : g.Bound a p z) (hc : 0 ≤ c) :
    g.Bound a (c*p) (Chord.mul c z) := by
  unfold Bound cost Chord.val Chord.mul at *
  rw [Int.mul_left_comm _ c p,show g.u a*(c*z.x)+g.v a*(c*z.y) =
      c*(g.u a*z.x+g.v a*z.y) by ipoly,Int.mul_left_comm (3337*a.S)]
  exact Int.mul_le_mul_of_nonneg_left h hc

def flat (g : Grid) : Chord := ⟨g.den,g.den⟩

theorem reversal (h : g.Inside a) : g.Bound a a.P g.flat := by
  have s := Int.mul_le_mul_of_nonneg_right h.law.rare
    (Int.le_of_lt (Int.mul_pos h.scale (weights h)))
  unfold Bound norm cost Chord.val flat
  rw [show 10000*g.den*(g.u a+g.v a)*a.P =
      10000*a.P*(g.den*(g.u a+g.v a)) by ipoly,
      show g.u a*g.den+g.v a*g.den=g.den*(g.u a+g.v a) by ipoly]
  exact s

def start (g : Grid) : Chord := ⟨g.l*(g.den/1000),g.r*(g.den/1000)⟩

theorem first (h : g.Inside a) (div : 1000*(g.den/1000) = g.den) :
    g.Bound a (a.neg 0) g.start := by
  have p := Int.mul_le_mul_of_nonneg_left (initial h.law) (Int.le_of_lt (norm_pos h))
  have q := Int.mul_le_mul_of_nonneg_right (reversal h) (Int.le_of_lt (pp h.law))
  have val : a.b*g.start.val (g.u a) (g.v a) = g.flat.val (g.u a) (g.v a)*a.P := by
    simp only [Chord.val,start,flat,u,v]
    generalize hq : g.den/1000 = e
    rw [hq] at div
    rw [←div]
    ipoly
  unfold Bound
  apply Int.le_of_mul_le_mul_left _ h.law.pos
  rw [Int.mul_left_comm a.b (g.norm a),cost,Int.mul_left_comm a.b (3337*a.S),
      val,←Int.mul_assoc (3337*a.S)]
  rw [←Int.mul_assoc (g.norm a) a.P] at p
  exact Int.le_trans p q

def next (g : Grid) (m k : Int) (z : Chord) : Chord :=
  ⟨m*z.x+k*(1000*z.x/g.l),m*z.y+k*(1000*z.y/g.r)⟩

def Check (g : Grid) (m k : Int) (z w : Chord) : Prop :=
  g.l*(w.x-m*z.x) = 1000*k*z.x ∧
  g.r*(w.y-m*z.y) = 1000*k*z.y ∧ w.y-m*z.y ≤ w.x-m*z.x

instance (g : Grid) (m k : Int) (z w : Chord) : Decidable (g.Check m k z w) := by
  unfold Check;infer_instance

theorem transport (h : g.Inside a) {m k : Int} (steps : g.Check m k z w) :
    (m*a.P+k*a.b)*z.val (g.u a) (g.v a) ≤ a.P*w.val (g.u a) (g.v a) := by
  obtain ⟨l,r,d⟩ := steps
  have cross := Int.mul_nonneg (Int.mul_nonneg h.left h.right)
    (Int.sub_nonneg_of_le d)
  have id : 1000*(a.P*w.val (g.u a) (g.v a) -
             (m*a.P+k*a.b)*z.val (g.u a) (g.v a)) =
      g.u a*g.v a*((w.x-m*z.x)-(w.y-m*z.y)) +
      g.u a*a.b*(g.l*(w.x-m*z.x)-1000*k*z.x) +
      g.v a*a.b*(g.r*(w.y-m*z.y)-1000*k*z.y) := by
    unfold Chord.val u v
    ipoly
  rw [l,r,Int.sub_self,Int.sub_self,Int.mul_zero,Int.mul_zero] at id
  omega

theorem step (h : g.Inside a) {m k : Int} (hp : g.Bound a p z)
    (sg : 0 ≤ m*a.P+k*a.b) (rec : a.P*q ≤ (m*a.P+k*a.b)*p)
    (steps : g.Check m k z w) : g.Bound a q w := by
  have c := Int.mul_le_mul_of_nonneg_left rec (Int.le_of_lt (norm_pos h))
  rw [Int.mul_left_comm,Int.mul_left_comm (g.norm a)] at c
  have f := Int.mul_le_mul_of_nonneg_left hp sg
  have t := Int.mul_le_mul_of_nonneg_left (transport h steps)
    (show 0 ≤ 3337*a.S by unfold S; omega)
  rw [Int.mul_left_comm, Int.mul_left_comm (3337*a.S) a.P] at t
  exact Int.le_of_mul_le_mul_left (Int.le_trans c (Int.le_trans f t)) (pp h.law)

theorem one (h : g.Inside a) (steps : g.Check 0 1 g.flat w) : g.Bound a a.b w := by
  apply step h (reversal h) _ _ steps
  · simpa using Int.le_of_lt h.law.pos
  · simp [Int.mul_comm]

theorem inc (h : g.Inside a) {j : Int} (hj : 1 ≤ j) (hp : g.Bound a (a.freq j) z)
    (steps : g.Check 1 1 z w) : g.Bound a (a.freq (j+1)) w := by
  apply step h hp _ _ steps
  · have := pp h.law;have := h.law.pos;omega
  · simpa using increase h.law hj

theorem dec (h : g.Inside a) {j : Int} (hj : 0 ≤ j) (hp : g.Bound a (a.neg j) z)
    (steps : g.Check 1 (-1) z w) : g.Bound a (a.neg (j+1)) w := by
  apply step h hp _ _ steps
  · have := b_le h.law;omega
  · simpa only [Int.one_mul,Int.neg_mul,Int.sub_eq_add_neg] using decrease h.law hj

#print axioms Insertion.Grid.first
#print axioms Insertion.Grid.transport
#print axioms Insertion.Grid.dec
end Grid
end Insertion
