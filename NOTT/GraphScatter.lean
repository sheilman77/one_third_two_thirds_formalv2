import NOTT.GraphFill
set_option backward.isDefEq.respectTransparency false

/- The net's one-letter operator is exactly a fill of the retained
   coordinates with the gap fee paid once at their source. -/
namespace Insertion.Rows.Graph
open Finite Ideals Tree Transfer Score.Check Replay
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k x y z : Nat} {h : Charges}

namespace OrderData
variable (g : OrderData d)

def weights (s : State (Vertex d)) : Vec := fun x => s.count (g.encode x)
def values (s : State (Vertex d)) : Vec := fun x => s.cost (g.encode x)
def charge (h : Charges) (s : State (Vertex d)) : Vec :=
  fun x => g.values s x+h.price x*g.weights s x

theorem mass_total (h : Charges) (s : State (Vertex d)) (n : y∈ideals d) :
    mass d h (g.weights s) y =
    s.count (g.encode y)+((g.net h).strictPart s).count (g.encode y) := by
  let f := g.weights s
  change tally (ideals d) (fun x => f x*count d h x y)=
    f y+tally ((ideals d).map g.encode) (fun a => (g.net h).ways a (g.encode y)*s.count a)
  rw [mapped,←g.source f n,←plus]
  apply equal
  intro x m
  rw [←((g.matches_net h).entry x m y n).1]
  change f x*count d h x y=f x*delta x y+(if x=y then 0 else count d h x y)*f x
  by_cases e : x=y
  · subst x;simp [delta,(g.diag h n).1]
  simp [delta,e,Int.mul_comm]

theorem bill_total (h : Charges) (s : State (Vertex d)) (n : y∈ideals d) :
    bill d h (g.weights s) (g.charge h s) y =
    s.cost (g.encode y)+((g.net h).strictPart s).cost (g.encode y) := by
  let f := g.weights s
  let a := g.values s
  let z := g.charge h s
  change tally (ideals d) (fun x => z x*count d h x y+f x*cost d h x y) =
    a y+((g.net h).price (g.encode y)*f y+
      tally ((ideals d).map g.encode) (fun i =>
        (g.net h).ways i (g.encode y)*s.cost i+(g.net h).pay i (g.encode y)*s.count i))
  rw [←(g.matches_net h).price y n,←Int.add_assoc,mapped]
  change _=z y+_
  rw [←g.source z n,←plus]
  apply equal
  intro x m
  rw [←((g.matches_net h).entry x m y n).1,←((g.matches_net h).entry x m y n).2]
  by_cases e : x=y
  · subst x
    simp [delta,(g.diag h n).1,(g.diag h n).2]
  simp only [delta,if_neg e,z,charge,values,f,weights]
  ipoly

theorem fill_step (h : Charges) (z : Vertex d) (s : State (Vertex d)) :
    Fill d h (g.weights ((g.net h).keep z s)) (g.charge h ((g.net h).keep z s))
      (g.weights ((g.net h).step z s)) (g.values ((g.net h).step z s)) := by
  let a := (g.net h).keep z s
  have p := g.add_paths h (g.weights a) (g.charge h a)
  have c : ∀ y∈ideals d, g.weights ((g.net h).step z s) y=mass d h (g.weights a) y :=
    fun _ n => (g.mass_total h a n).symm
  have f : ∀ y∈ideals d, g.values ((g.net h).step z s) y=bill d h (g.weights a) (g.charge h a) y :=
    fun _ n => (g.bill_total h a n).symm
  constructor
  · intro y n
    rw [c y n,p.ways _ n]
    congr 1
    exact equal fun i t => (c _ (g.edge y n i t).1).symm
  intro y n
  rw [f y n,p.pay _ n]
  congr 1
  apply equal
  intro i t
  rw [c _ (g.edge y n i t).1,f _ (g.edge y n i t).1]

end OrderData
#print axioms Insertion.Rows.Graph.OrderData.fill_step
end Insertion.Rows.Graph
