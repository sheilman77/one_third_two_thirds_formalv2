import NOTT.Flow

/- Sparse signed coefficient balances cover the two first-choice
   inequalities and arbitrary persistence rows. The latter require
   their own lower bounds according to the mode. -/
namespace Insertion.Score
open Rank Rank.One Ranked Trace Certificate Finite Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 10000000
set_option maxRecDepth 32000
variable {α : Type} {R : α → α → Prop} {D : α → Prop} {A : List α}
variable {K : Nat} {L : List (α → Int)} {g : Nat → α} {i j k n : Nat}

open Ideals
variable {x y : Key R D} {a : α}

def unitAt (x : Key R D) (b : Int) (y : Key R D) := if y=x then b else 0
def diffAt (x y : Key R D) (a b : Int) (z : Key R D) :=
  unitAt x a z - unitAt y b z

def emit (m : Model R A D) (c : Key R D → Int) : Form α :=
  ⟨0,m.keys.map (fun x => (.initial x.has,c x)),0⟩

theorem from_flow (m : Model R A D) (w : World R A K L)
    {u v t c : Key R D → Int} (b : Balance m L u v t c)
    (z : tally m.keys (fun x => u x*start A K L x+v x*stop A K L x) ≤ 0) :
    (emit m c).bound R D L := by
  simp only [Form.bound,emit,Int.zero_mul,Int.zero_add,cost,mapped]
  rw [flow m w b]
  exact z

theorem one (m : Model R A D) (x : Key R D) (b : Int) (f : Key R D → Int) :
    tally m.keys (fun y => unitAt x b y*f y)=b*f x := by
  have e : (fun y => unitAt x b y*f y)=(fun y => if y=x then b*f x else 0) := by
    funext y
    by_cases v : y=x
    · subst y;simp [unitAt]
    simp [unitAt,v]
  rw [e,pick m.distinct,if_pos (m.complete x)]

theorem two (m : Model R A D) (x y : Key R D) (a b : Int) (f : Key R D → Int) :
    tally m.keys (fun z => diffAt x y a b z*f z)=a*f x-b*f y := by
  simp only [diffAt,Int.sub_mul,minus,one m]

variable (m : Model R A D) (w : World R A K L)
variable {t c : Key R D → Int}
include w

theorem fk (s : Profile R K L g) (v : i<K) (p : Can x (g i)) {u : Int} (h : 0 ≤ u)
    (b : Balance m L (diffAt x (grow x (g i) p) (100*u) (denominator R A g i*u))
      (fun _ => 0) t c) : (emit m c).bound R D L := by
  apply from_flow m w b
  simp only [Int.zero_mul,Int.add_zero,two m]
  have q := Int.mul_le_mul_of_nonneg_left (w.coefficient s v (rest_below x.ideal) p.2) h
  rw [start,start,residual,denominator,Int.mul_comm 100,Int.mul_assoc,Int.mul_comm _ u,
    Int.mul_assoc]
  omega

theorem fkm (s : Profile R K L g) (v : i<K) (p : Can x (g i)) {u : Int} (h : 0 ≤ u)
    (b : Balance m L (fun _ => 0)
      (diffAt x (grow x (g i) p) (100*u) (denominator R A g i*u)) t c) :
    (emit m c).bound R D L := by
  apply from_flow m w b
  simp only [Int.zero_mul,Int.zero_add,two m]
  have q := Int.mul_le_mul_of_nonneg_left (w.exterior_step s v (rest_below x.ideal) p.2 p.1) h
  rw [stop,stop,residual,Int.mul_comm 100,Int.mul_assoc,Int.mul_comm _ u,Int.mul_assoc]
  omega

theorem persist (x : Key R D) {a b : Int} (h : a*start A K L x ≤ b*stop A K L x)
    (g : Balance m L (unitAt x a) (unitAt x (-b)) t c) : (emit m c).bound R D L := by
  apply from_flow m w g
  rw [plus m.keys (fun z => unitAt x a z*start A K L z)
      (fun z => unitAt x (-b) z*stop A K L z),one,one,Int.neg_mul]
  omega

#print axioms Insertion.Score.fk
#print axioms Insertion.Score.fkm
#print axioms Insertion.Score.persist
end
end Insertion.Score
