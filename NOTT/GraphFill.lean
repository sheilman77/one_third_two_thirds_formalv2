import NOTT.GraphNet
set_option backward.isDefEq.respectTransparency false

/- A forward evaluation of a slot. The equations are triangular in
   the integer masks. They determine a unique answer for arbitrary
   integer counts and charges at the sources. -/
namespace Insertion.Rows.Graph
open Finite Ideals Tree Transfer Score.Check Replay
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k x y z : Nat} {h : Charges}

abbrev Vec := Nat → Int
structure Fill (d : List Nat) (h : Charges) (c a f b : Vec) : Prop where
  ways : ∀ y∈ideals d, f y=c y+tally (incoming d y) (fun i => f (prev y i))
  pay : ∀ y∈ideals d, b y=a y+tally (incoming d y)
    (fun i => b (prev y i)+f (prev y i)*h.step (prev y i) i)

theorem Fill.unique {c a f b F B : Vec} (p : Fill d h c a f b) (q : Fill d h c a F B)
    (m : y∈ideals d) (g : OrderData d) : f y=F y ∧ b y=B y := by
  induction y using Nat.strongRecOn with
  | ind y ih =>
    have r : ∀ i∈incoming d y, f (prev y i)=F (prev y i) ∧ b (prev y i)=B (prev y i) :=
      fun i l => ih _ (g.edge y m i l).2.1 (g.edge y m i l).1
    rw [p.ways y m,p.pay y m,q.ways y m,q.pay y m]
    constructor
    · rw [equal (fun i l => (r i l).1)]
    congr 1
    apply equal
    intro i l
    rw [(r i l).1,(r i l).2]

def mass (d : List Nat) (h : Charges) (c : Vec) (y : Nat) :=
  tally (ideals d) (fun x => c x*count d h x y)

def bill (d : List Nat) (h : Charges) (c a : Vec) (y : Nat) :=
  tally (ideals d) (fun x => a x*count d h x y+c x*cost d h x y)

namespace OrderData
variable (g : OrderData d)
include g

theorem source (f : Vec) (n : y∈ideals d) :
    tally (ideals d) (fun x => f x*delta x y)=f y := by
  have a := pick g.distinct y (f y)
  rw [if_pos n] at a
  refine Eq.trans ?_ a
  apply equal
  intro x _
  by_cases e : x=y <;> simp [delta,e]

theorem add_paths (h : Charges) (c a : Vec) :
    Fill d h c a (mass d h c) (bill d h c a) := by
  constructor
  · intro y m
    unfold mass
    rw [←g.source c m,←swap (ideals d) (incoming d y)
      (fun x i => c x*count d h x (prev y i)),←plus]
    apply equal
    intro x _
    rw [(g.recurse h x m).1,Int.mul_add,scale]
  intro y m
  unfold bill mass
  have e : ∀ i, tally (ideals d) (fun x =>
          a x*count d h x (prev y i)+c x*cost d h x (prev y i)) +
        tally (ideals d) (fun x => c x*count d h x (prev y i))*h.step (prev y i) i =
        tally (ideals d) (fun x =>
          a x*count d h x (prev y i)+
          c x*(cost d h x (prev y i)+count d h x (prev y i)*h.step (prev y i) i)) := by
    intro i
    rw [Int.mul_comm _ (h.step _ _),←scale,←plus]
    apply equal
    intro x _
    ipoly
  simp only [e]
  rw [←g.source a m,←swap (ideals d) (incoming d y)
    (fun x i => a x*count d h x (prev y i)+
      c x*(cost d h x (prev y i)+count d h x (prev y i)*h.step (prev y i) i)),←plus]
  apply equal
  intro x _
  rw [(g.recurse h x m).1,(g.recurse h x m).2,Int.mul_add,
    plus (incoming d y) (fun i => a x*count d h x (prev y i)),scale,scale]
  omega

theorem first_fill (h : Charges) : Fill d h (delta 0) (fun y => h.root*delta 0 y)
    (count d h 0) (fun y => count d h 0 y*h.root+cost d h 0 y) := by
  refine ⟨fun _ n => (g.recurse h 0 n).1,?_⟩
  intro y n
  rw [(g.recurse h 0 n).1,(g.recurse h 0 n).2,Int.add_mul,
    Int.mul_comm _ h.root,Int.mul_comm _ h.root,←scale,Int.add_assoc,←plus]
  congr 1
  apply equal
  intro i _
  ipoly
end OrderData
#print axioms Insertion.Rows.Graph.OrderData.add_paths
#print axioms Insertion.Rows.Graph.OrderData.first_fill
end Insertion.Rows.Graph
