import NOTT.Curve

/- Combined price rule in units of the original table. The scalar C
   is the actual excess Ucal - d times the extension count, not a free
   error term. The capped waits are sums over full extensions. -/
namespace Insertion

structure Pair where
  law : Law
  mx : Int
  my : Int
  wx : Int
  wy : Int
  X : Nat → Int
  Y : Nat → Int
  C : Int

namespace Pair
open Rank Rank.Point Rank.One Placement Finite
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 22000

def balance (p : Pair) (A : Int) (r : Fees) :=
  A*p.law.D - r.loss*p.C + r.mx*p.mx + r.my*p.my -
  2*r.wx*p.wx - 2*r.wy*p.wy - r.ax*p.X 22 -
  r.ay*p.Y 22 - r.by2*p.Y 2 - r.cy*p.Y 5

def Priced (p : Pair) (d : Offer) (r : Fees) : Prop :=
  d.U*p.law.S ≤ p.balance d.A r+p.law.expense d r.loss

variable {α : Type} {R : Point α → Point α → Prop} {N : Int}
variable {L : List (Point α → Int)} {r : Fees} {d : Offer}

noncomputable def capped {β : Type} (R : β → β → Prop)
    (L : List (β → Int)) (i : β) (k : Nat) :=
  tally L (fun f => min (wait R f i) (↑k))

noncomputable def lost (R : Point α → Point α → Prop) (N : Int)
    (L : List (Point α → Int)) := tally L (fun f => pos (f y-first R (N+2) f x))

noncomputable def actual (R : Point α → Point α → Prop) (N : Int)
    (L : List (Point α → Int)) : Pair :=
  let a := Law.ofPair L x y
  ⟨a,M R L x,M R L y,W R L x,W R L y,capped R L x,capped R L y,a.neg 0-lost R N L⟩

theorem eq_sum (R : Point α → Point α → Prop) (N : Int) (L : List (Point α → Int))
    (r : Fees) (d : Offer) :
    tally L (earn R N r d.price) =
    tally (Law.ofPair L x y).vals d.price+r.loss*lost R N L -
      (2*r.wx*W R L x + r.ax*capped R L x 22 - r.mx*M R L x) -
      (2*r.wy*W R L y + r.ay*capped R L y 22 + r.by2*capped R L y 2 +
        r.cy*capped R L y 5 - r.my*M R L y) := by
  unfold earn
  simp only [bill,px,py,Law.ofPair,V,W,M,capped,lost,mapped,minus,plus,Finite.scale]
  rfl

theorem price_rule (t : (Law.ofPair L x y).Setup) (std : d.Standard=true)
    (v : d.H=[] ∨ 1000*(Law.ofPair L x y).P ≤ d.right*(Law.ofPair L x y).b)
    (e : 0 ≤ tally L (earn R N r d.price)) :
    (actual R N L).Priced d r := by
  have q := Law.expected t std v r.loss
  rw [eq_sum R N L r d] at e
  simp only [Priced,balance,actual,Int.mul_sub]
  omega

theorem negative (R : Point α → Point α → Prop) (N : Int)
    (L : List (Point α → Int)) (t : (Law.ofPair L x y).Setup) :
    10000*(Law.ofPair L x y).b*(actual R N L).C ≤
    3337*(Law.ofPair L x y).P*(Law.ofPair L x y).S := by
  let a := Law.ofPair L x y
  have f : 0 ≤ lost R N L := by
    apply Finite.positive
    intro i _
    unfold pos
    omega
  have h := Int.mul_le_mul_of_nonneg_left f (Int.le_of_lt t.pos)
  have g := Law.initial t
  have k := Int.mul_le_mul_of_nonneg_right t.rare (Int.le_of_lt (Law.pp t))
  change 10000*a.b*(a.neg 0-lost R N L) ≤ 3337*a.P*a.S
  rw [Int.mul_zero] at h
  change 0 ≤ a.b*lost R N L at h
  change a.b*a.neg 0 ≤ a.P*a.P at g
  change 10000*a.P*a.P ≤ 3337*a.S*a.P at k
  rw [Int.mul_assoc 10000,Int.mul_assoc 3337,Int.mul_comm a.S] at k
  rw [Int.mul_assoc,Int.mul_sub,Int.mul_assoc 3337]
  omega

theorem excess (ord : Strict R) (ls : Enumerates R (N+2) L) :
    (actual R N L).C + (Law.ofPair L x y).D =
      tally L (fun f => min (pos (f y-f x)) (first R (N+2) f x-f x)) := by
  have u : ∀ f ∈ L, f x < first R (N+2) f x := by
    intro f hf
    have g := (ls.exactList _).mp hf
    let m := window ord (ι:=id) g x
    unfold first
    rw [m.upper.eq]
    rcases m.upper.hit with b|⟨z,r,b⟩
    · have := g.bound x;omega
    · have t := g.respects r;simp only [id_eq] at t;omega
  simp only [actual,Law.ofPair,Law.neg,Law.D,lost,mapped,V,id_eq]
  rw [← minus,← plus]
  apply equal
  intro f hf
  have := u f hf
  unfold pos
  omega

#print axioms Insertion.Pair.price_rule
#print axioms Insertion.Pair.negative
#print axioms Insertion.Pair.excess
end Pair
end Insertion
