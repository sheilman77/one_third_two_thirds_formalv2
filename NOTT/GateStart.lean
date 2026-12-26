import NOTT.GateTable
import NOTT.GraphBranch
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Rows.Graph
open Finite Ideals Tree Transfer Score.Check Replay
open Insertion.Gate (Image Table)
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k x y z : Nat} {h : Charges} {v : Image}

theorem folded (u : Gate.Pair) (f : Nat → Gate.Pair) (l : List Nat) (h : Charges) (y : Nat) :
    (l.map (fun i => (prev y i,h.step (prev y i) i))).foldl
      (fun a e => Gate.add a (f e.1) e.2) u =
    (u.1+tally l (fun i => (f (prev y i)).1),
     u.2+tally l (fun i => (f (prev y i)).2+(f (prev y i)).1*h.step (prev y i) i)) := by
  induction l generalizing u with
  | nil => simp [nil]
  | cons i l ih =>
    rw [List.map_cons,List.foldl_cons,ih]
    simp only [Gate.add,cons,Int.add_assoc]

def Represents (v : Image) (t : Table) (s : State (Vertex d)) :=
  ∀ y : Vertex d, v.get t y.val=(s.count y,s.cost y)

namespace Link
variable (p : Link d r h v) (g : OrderData d)
include p
theorem gather {u : Gate.Pair} {f : Nat → Gate.Pair} (m : y ∈ ideals d)
    (c a : Vec) (e : ∀ i ∈ incoming d y, f (prev y i)=(c (prev y i),a (prev y i))) :
    (v.atKey y).pred.foldl (fun b t => Gate.add b (f t.1) t.2) u =
      (u.1+tally (incoming d y) (fun i => c (prev y i)),
       u.2+tally (incoming d y) (fun i => a (prev y i)+c (prev y i)*h.step (prev y i) i)) := by
  rw [p.pred _ (p.key m),incomingCost,folded]
  congr 2
  · exact equal fun i b => congrArg Prod.fst (e i b)
  · apply equal;intro i b;rw [e i b]

include g
theorem fill (m : x∈ideals d) :
    v.get (v.solve 0 v.fill) x=(count d h 0 x,count d h 0 x*h.root+cost d h 0 x) := by
  let t := fun y => (count d h 0 y,count d h 0 y*h.root+cost d h 0 y)
  apply p.solve (fn:=v.fill) (T:=t) g.start _ _ m
  · intro y _ b
    exact False.elim (b (by simp [sub]))
  intro y n _ a u
  have e := g.first_fill h
  unfold Image.fill
  rw [p.gather (f:=v.get a) n (count d h 0)
    (fun j => count d h 0 j*h.root+cost d h 0 j)
    (fun i k => u _ (g.edge y n i k).1 (g.edge y n i k).2.1)]
  unfold t
  have base : (if y==0 then ((1,v.root) : Gate.Pair) else (0,0))=
      (delta 0 y,h.root*delta 0 y) := by
    by_cases b : y=0
    · subst y;simp [p.root,delta]
    simp [delta,b,Ne.symm b]
  rw [base]
  exact Prod.ext (e.ways y n).symm (e.pay y n).symm

theorem start : Represents v v.start (OrderData.initial d h) := by
  let s := OrderData.initial d h
  let t := fun y => (s.count (g.encode y),s.cost (g.encode y))
  intro y
  change v.get v.start y.val=(s.count y,s.cost y)
  suffices v.get v.start y.val=t y.val by simpa only [t,g.repack] using this
  unfold Image.start
  apply p.solve (T:=t) g.start _ _ y.property
  · intro x _ b
    exact False.elim (b (by simp [sub]))
  intro x m _ _ _
  rw [p.fill g m,p.bonus _ (p.key m)]
  simp only [t,s,OrderData.initial,g.unpack m]

end Link
#print axioms Insertion.Rows.Graph.Link.start
end Insertion.Rows.Graph
