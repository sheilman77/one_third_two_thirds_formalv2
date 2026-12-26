import NOTT.GraphScatter
set_option backward.isDefEq.respectTransparency false
/- Difference coordinates used by both recursive checks: the kept
   count and cost themselves are removed from the result. The source
   price term remains. Only supersets of the gate need be visited. -/
namespace Insertion.Rows.Graph
open Finite Ideals Tree Transfer Score.Check Replay
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k x y z : Nat} {h : Charges}

variable {c a f b F B : Vec}

structure Difference (d : List Nat) (h : Charges) (c a f b : Vec) : Prop where
  ways : ∀ y∈ideals d, f y=tally (incoming d y) (fun i => c (prev y i)+f (prev y i))
  pay : ∀ y∈ideals d, b y=h.price y*c y+tally (incoming d y)
    (fun i => a (prev y i)+b (prev y i)+(c (prev y i)+f (prev y i))*h.step (prev y i) i)

theorem difference_iff : Difference d h c a f b ↔
    Fill d h c (fun y => a y+h.price y*c y) (fun y => c y+f y) (fun y => a y+b y) := by
  constructor
  · intro q
    constructor
    · intro y n
      exact congrArg (c y+·) (q.ways y n)
    intro y n
    rw [q.pay y n,Int.add_assoc]
  intro q
  constructor
  · intro y n
    exact Int.add_left_cancel (q.ways y n)
  intro y n
  have e := q.pay y n
  rw [Int.add_assoc] at e
  exact Int.add_left_cancel e

theorem Difference.unique (p : Difference d h c a f b) (q : Difference d h c a F B)
    (m : y∈ideals d) (g : OrderData d) : f y=F y ∧ b y=B y := by
  obtain ⟨u,v⟩ := (difference_iff.mp p).unique (difference_iff.mp q) m g
  exact ⟨Int.add_left_cancel u,Int.add_left_cancel v⟩

theorem Fill.inactive (p : Fill d h c a f b)
    (w : ∀ x∈ideals d, ¬sub z x → c x=0 ∧ a x=0) (m : y∈ideals d)
    (v : ¬sub z y) (g : OrderData d) : f y=0 ∧ b y=0 := by
  induction y using Nat.strongRecOn with
  | ind y ih =>
    have e : ∀ i ∈ incoming d y, f (prev y i)=0 ∧ b (prev y i)=0 := by
      intro i l
      obtain ⟨j,k,t,_⟩ := g.edge y m i l
      exact ih _ k j (fun s => v (trans s t))
    rw [p.ways y m,p.pay y m,(w y m v).1,(w y m v).2,Int.zero_add,Int.zero_add]
    constructor
    · exact (equal (fun i k => (e i k).1)).trans (zero _)
    refine Eq.trans ?_ (zero (incoming d y))
    apply equal
    intro i l
    rw [(e i l).1,(e i l).2,Int.zero_mul,Int.add_zero]

namespace OrderData
variable (g : OrderData d)

theorem diff_rule (h : Charges) (z : Vertex d) (s : State (Vertex d)) :
    Difference d h (g.weights ((g.net h).keep z s)) (g.values ((g.net h).keep z s))
      (g.weights ((g.net h).diff z s)) (g.values ((g.net h).diff z s)) :=
  difference_iff.mpr (g.fill_step h z s)

theorem inactive (h : Charges) (z : Vertex d) (s : State (Vertex d)) (m : y∈ideals d)
    (v : ¬sub z.val y) :
    g.weights ((g.net h).diff z s) y=0 ∧ g.values ((g.net h).diff z s) y=0 := by
  let a := (g.net h).keep z s
  have w : ∀ x∈ideals d, ¬sub z.val x → g.weights a x=0 ∧ g.values a x=0 := by
    intro x n k
    have e : ¬(g.net h).le z (g.encode x) := by
      change ¬sub z.val (g.encode x).val
      rwa [g.unpack n]
    exact ⟨if_neg e,if_neg e⟩
  have p := (g.fill_step h z s).inactive (z:=z.val) (by
    intro x n k
    obtain ⟨e,r⟩ := w x n k
    change g.weights a x=0 ∧ g.values a x+h.price x*g.weights a x=0
    rw [e,r,Int.mul_zero,Int.add_zero]; exact ⟨rfl,rfl⟩) m v g
  change g.weights a y+g.weights ((g.net h).diff z s) y=0 ∧
    g.values a y+g.values ((g.net h).diff z s) y=0 at p
  rwa [(w y m v).1,(w y m v).2,Int.zero_add,Int.zero_add] at p
end OrderData

#print axioms Insertion.Rows.Graph.OrderData.diff_rule
#print axioms Insertion.Rows.Graph.OrderData.inactive
end Insertion.Rows.Graph
