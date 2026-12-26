import NOTT.Spline

/- Six orders of the endpoints. On each order we evaluate an integer
   difference of two natural numbers. The last theorem relates the result
   to the original signed expression, including ties at all endpoints. -/
namespace Insertion.Mesh
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 8000000

/-- In the remaining rows the two uncapped wait weights are nonpositive.
    Store their opposites. All other fields are nonnegative. -/
structure Rates where
  my : Nat
  mx : Nat
  loss : Nat
  wx : Nat
  wy : Nat
  ax : Nat
  ay : Nat
  by2 : Nat
  cy : Nat
  deriving Repr

def Rates.fees (r : Rates) : Fees :=
  ⟨r.my,r.mx,r.loss,-↑r.wx,-↑r.wy,r.ax,r.ay,r.by2,r.cy⟩

/-- The four magnitudes x y u v are those of s+n, s-m, s+n-m, s. -/
structure Frame where
  m : Nat
  n : Nat
  o : Nat
  x : Nat
  y : Nat
  u : Nat
  v : Nat
  deriving Repr

structure Signs where
  x : Bool
  y : Bool
  u : Bool
  v : Bool
  deriving Repr

inductive Order
 | left | cross | inner | outer | reverse | right
 deriving Repr, DecidableEq

def signs : Order → Signs
 | .left    => ⟨true,true,true,true⟩
 | .cross   => ⟨true,false,true,true⟩
 | .inner   => ⟨true,false,false,true⟩
 | .outer   => ⟨true,false,true,false⟩
 | .reverse => ⟨true,false,false,false⟩
 | .right   => ⟨false,false,false,false⟩

def frame (q : Order) (a b c : Nat) : Frame :=
  match q with
  | .left    => ⟨a,c,0,a+b+c,b,b+c,a+b⟩
  | .cross   => ⟨a+b,b+c,b,a+b+c,b,c,a⟩
  | .inner   => ⟨a+b+c,b,b,a+b,b+c,c,a⟩
  | .outer   => ⟨b,a+b+c,b,b+c,a+b,c,a⟩
  | .reverse => ⟨b+c,a+b,b,b,a+b+c,c,a⟩
  | .right   => ⟨c,a,0,b,a+b+c,b+c,a+b⟩

def signed (s : Bool) (t : Nat) : Int := if s then ↑t else -↑t
def fit (q : Order) (a b c : Nat) (m n s : Int) : Prop :=
  let p := frame q a b c
  let d := signs q
  ↑p.m = m ∧ ↑p.n = n ∧ ↑p.o = common m n s ∧
  signed d.x p.x = s+n ∧ signed d.y p.y = s-m ∧
  signed d.u p.u = s+n-m ∧ signed d.v p.v = s

theorem chambers {m n s : Int} (hm : 0 ≤ m) (hn : 0 ≤ n) :
    ∃ (q : Order) (a b c : Nat), fit q a b c m n s := by
  by_cases hs : 0 ≤ s
  · by_cases v : m ≤ s
    · refine ⟨.left,m.toNat,(s-m).toNat,n.toNat,?_⟩
      simp [fit,frame,signs,signed,common]
      omega
    by_cases f : m ≤ s+n
    · refine ⟨.cross,s.toNat,(m-s).toNat,(s+n-m).toNat,?_⟩
      simp [fit,frame,signs,signed,common]
      omega
    · refine ⟨.inner,s.toNat,n.toNat,(m-(s+n)).toNat,?_⟩
      simp [fit,frame,signs,signed,common]
      omega
  by_cases v : s+n ≤ 0
  · refine ⟨.right,n.toNat,(-(s+n)).toNat,m.toNat,?_⟩
    simp [fit,frame,signs,signed,common]
    omega
  by_cases h : m ≤ s+n
  · refine ⟨.outer,(-s).toNat,m.toNat,(s+n-m).toNat,?_⟩
    simp [fit,frame,signs,signed,common]
    omega
  · refine ⟨.reverse,(-s).toNat,(s+n).toNat,(m-(s+n)).toNat,?_⟩
    simp [fit,frame,signs,signed,common]
    omega

def select (p : Primitive) (s : Bool) := if s then p.hi else p.lo
def tri (t : Nat) := t*(t+1)
def dst (s : Bool) (t : Nat) := if s then tri t else 0
def cap (m n o k : Nat) := n*(tri m-tri (m-k))+2*o*min (m+1) k
def fee (w m n o k : Nat) := if w = 0 then 0 else 3*w*cap m n o k

theorem apply_side {p : Primitive} (h : p.link) (s : Bool) (t : Nat) :
    ((select p s).get t).val = p.h (signed s t) := by
  cases s
  · rw [low h (by simp [signed])]
    simp [select,signed]
  · rw [high p (by simp [signed])]
    simp [select,signed]

theorem apply_dst (s : Bool) (t : Nat) : (↑(dst s t):Int) = tri2 (signed s t) := by
  cases s
  · have e : max (-↑t:Int) 0 = 0 := by omega
    simp [dst,tri2,signed,pos,e]
  · have e : max (↑t:Int) 0 = ↑t := by omega
    simp [dst,tri2,signed,pos,e,tri]

theorem apply_tri (t : Nat) : (↑(tri t):Int) = tri2 ↑t := by
  simpa only [dst,signed,if_true] using apply_dst true t

theorem apply_cap (m n o k : Nat) : (↑(cap m n o k):Int) = cap2 ↑m ↑n ↑o ↑k := by
  have e : tri (m-k) ≤ tri m := Nat.mul_le_mul (by omega) (by omega)
  have h : tri2 ↑(m-k) = tri2 (↑m-↑k) := by
    unfold tri2 pos
    rw [show max (↑(m-k):Int) 0 = max (↑m-↑k) 0 by omega]
  unfold cap cap2
  simp only [Int.natCast_add,Int.natCast_mul,Int.ofNat_sub e,apply_tri,h]
  rw [show (↑(min (m+1) k):Int) = min (↑m+1) ↑k by omega]
  rfl

theorem apply_fee (w m n o k : Nat) :
    (↑(fee w m n o k):Int) = 3*↑w*cap2 ↑m ↑n ↑o ↑k := by
  unfold fee
  split
  · subst w
    simp
  · simp only [Int.natCast_mul, apply_cap]
    rfl

def incoming (r : Rates) (p : Frame) :=
  6*(r.mx*p.n+r.my*p.m)+6*(r.wx*(p.m+1)+r.wy*(p.n+1))*(p.m*p.n+2*p.o)
def outgoing (r : Rates) (p : Frame) :=
  fee r.ax p.m p.n p.o 22 + fee r.ay p.n p.m p.o 22 +
  fee r.by2 p.n p.m p.o 2 + fee r.cy p.n p.m p.o 5

theorem money (r : Rates) (p : Frame) :
    (↑(incoming r p):Int)-↑(outgoing r p) = charge r.fees ↑p.m ↑p.n ↑p.o := by
  simp only [incoming,outgoing,charge,Rates.fees,
    Int.natCast_add,Int.natCast_mul,apply_fee,show (↑(1:Nat):Int)=1 by rfl,
    show (↑(2:Nat):Int)=2 by rfl,
    show (↑(3:Nat):Int)=3 by rfl,
    show (↑(5:Nat):Int)=5 by rfl,
    show (↑(6:Nat):Int)=6 by rfl,
    show (↑(22:Nat):Int)=22 by rfl]
  ipoly

def score (r : Rates) (h : Primitive) (d : Signs) (p : Frame) : Z :=
  let a := (select h d.x).get p.x
  let b := (select h d.y).get p.y
  let c := (select h d.u).get p.u
  let e := (select h d.v).get p.v
  ⟨a.p+b.p+c.n+e.n+incoming r p+3*r.loss*p.m*dst d.u p.u,
   a.n+b.n+c.p+e.p+outgoing r p+3*r.loss*p.m*dst d.y p.y⟩

def realScore (r : Rates) (h : Primitive) (d : Signs) (p : Frame) : Int :=
  ((select h d.x).get p.x).val + ((select h d.y).get p.y).val -
  ((select h d.u).get p.u).val - ((select h d.v).get p.v).val +
  charge r.fees ↑p.m ↑p.n ↑p.o +
  3*↑r.loss*↑p.m*(tri2 (signed d.u p.u) - tri2 (signed d.y p.y))

theorem score_eq (r : Rates) (h : Primitive) (d : Signs) (p : Frame) :
    (score r h d p).val = realScore r h d p := by
  unfold realScore
  rw [← money,← apply_dst,← apply_dst]
  simp only [score,Z.val,Int.natCast_add,Int.natCast_mul,show (↑(1:Nat):Int)=1 by rfl,
    show (↑(2:Nat):Int)=2 by rfl,
    show (↑(3:Nat):Int)=3 by rfl,
    show (↑(5:Nat):Int)=5 by rfl,
    show (↑(6:Nat):Int)=6 by rfl,
    show (↑(22:Nat):Int)=22 by rfl]
  ipoly

theorem match_frame {h : Primitive} (e : h.link) (r : Rates)
    {q : Order} {a b c : Nat} {m n s : Int} (g : fit q a b c m n s) :
    (score r h (signs q) (frame q a b c)).val = rectangle r.fees h.h m n s := by
  obtain ⟨u,v,w,x,y,t,z⟩ := g
  rw [score_eq]
  unfold realScore rectangle corners
  rw [apply_side e,apply_side e,apply_side e,apply_side e,u,v,w,x,y,t,z]
  rfl

def every : List Order := [.left,.cross,.inner,.outer,.reverse,.right]

theorem complete {q : Input} {p : Primitive} {r : Rates}
    (h : matchPrice q p = true) (e : q.fees = r.fees)
    (u : ∀ x ∈ every, ∀ a b c : Nat, 0 ≤ (score r p (signs x) (frame x a b c)).val) :
    Valid q := by
  intro m n s
  obtain ⟨x,a,b,c,g⟩ := chambers (s:=s) (Int.ofNat_nonneg m) (Int.ofNat_nonneg n)
  apply transfer h
  rw [e,← match_frame (match_link h) r g]
  exact u x (by cases x <;> decide) a b c

#print axioms Insertion.Mesh.complete
end Insertion.Mesh
