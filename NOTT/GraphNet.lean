import NOTT.GraphSlots
import NOTT.GraphView
set_option backward.isDefEq.respectTransparency false
/- The paths of the finite graph give a concrete net. Neither its
   grading nor the correspondence with the slot tables is an input. -/
namespace Insertion.Rows.Graph
open Finite Ideals Tree Transfer Score.Check Replay
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k x y z : Nat} {h : Charges}

abbrev Vertex (d : List Nat) := {a : Nat // a∈ideals d}

namespace OrderData
variable (g : OrderData d)

def encode (x : Nat) : Vertex d :=
  if a : x∈ideals d then ⟨x,a⟩ else ⟨top d,g.final⟩
@[simp] theorem unpack (m : x∈ideals d) : (g.encode x).val=x := by simp [encode,m]
@[simp] theorem repack (x : Vertex d) : g.encode x.val=x := by simp [encode,x.property]

def net (h : Charges) : Net (Vertex d) where
  keys := (ideals d).map g.encode
  last := ⟨top d,g.final⟩
  le a b := sub a.val b.val
  refl a := refl a.val
  trans := fun {_ _ _} => trans
  final a := g.last _ a.property
  size a := ht d a.val
  bound := by
    intro a
    rcases g.progress a.property g.final (g.last _ a.property) with e|⟨l,_⟩
    · rw [e]; exact Nat.le_refl _
    exact Nat.le_of_lt l
  ways a b := if a.val=b.val then 0 else count d h a.val b.val
  pay a b := if a.val=b.val then 0 else
    count d h a.val b.val*h.price a.val+cost d h a.val b.val
  price a := h.price a.val
  triangular := by
    intro a _ b
    by_cases e : a.val=b.val
    · left;simp [e]
    by_cases q : sub a.val b.val
    · right
      rcases g.progress a.property b.property q with eq|l
      · exact False.elim (e eq)
      exact ⟨q,l.1⟩
    obtain ⟨a1,b1⟩ := g.absent h b.property q
    left;simp [a1,b1]
  counts := by
    intro a _ b
    split
    · exact Int.le_refl _
    exact g.nonneg h _ b.property

theorem graded (p : h.price (top d)=0) : (g.net h).Graded := by
  constructor
  · constructor
    · exact p
    intro a b
    exact Subtype.ext (antisymm (g.last _ a.property) b)
  intro a b v e
  rcases g.progress a.property b.property v with eq|⟨_,z,m,l,u,w⟩
  · exact False.elim (e (Subtype.ext eq))
  exact ⟨⟨z,m⟩,l,u,w⟩

def initial (d : List Nat) (h : Charges) : State (Vertex d) :=
  ⟨fun b => count d h 0 b.val,fun b =>
    count d h 0 b.val*h.root+cost d h 0 b.val+h.bonus b.val*count d h 0 b.val⟩

theorem inj (m : x∈ideals d) (n : y∈ideals d) (e : g.encode x=g.encode y) : x=y := by
  have a := congrArg Subtype.val e
  rwa [g.unpack m,g.unpack n] at a

theorem matches_net (h : Charges) : Matches d h (count d h) (cost d h)
    (g.net h) g.encode (initial d h) := by
  constructor
  · exact fun _ => List.mem_map
  · apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ g.distinct
    intro a b ma mb n e
    exact n (g.inj ma mb e)
  · exact fun _ a _ b => g.inj a b
  · exact Subtype.ext (g.unpack g.final)
  · intro x m y n
    change sub (g.encode x).val (g.encode y).val ↔ _
    rw [g.unpack m,g.unpack n]
    exact Iff.rfl
  · intro x m
    change h.price x=h.price (g.encode x).val
    rw [g.unpack m]
  · intro x m y n
    simp only [net,g.unpack m,g.unpack n,and_self]
  · intro y n
    simp only [initial,g.unpack n,and_self]

def Tests (r : Nat) (h : Charges) (g : OrderData d) : Prop :=
  0≤(initial d h).cost (g.net h).last ∧
  ∀ z∈ideals d, allowed r z=true → z≠top d →
    Witness (g.net h) (g.encode z) ((g.net h).step (g.encode z) (initial d h))

theorem clear (p : h.price (top d)=0) (t : Tests r h g) : Cleared d r h := by
  refine ⟨Vertex d,g.net h,g.encode,initial d h,count d h,cost d h,
    g.slots h,g.matches_net h,g.graded p,t.1,?_⟩
  intro z m a
  by_cases e : z=top d
  · rw [e,top,(g.matches_net h).last]
    exact full_witness _ (g.graded p) _ t.1
  exact t.2 z m a e
end OrderData

def Board.test (b : Board) := OrderData.Tests b.ticket.key.2 b.ticket.result.charges b.shape

theorem finish {α : Type} {R : α → α → Prop} {A : List α} {L : List (α → Int)}
    (ks : KahnSaks) (ts : Batch) (sgn : ∀ b ∈ ts.val, b.test)
    (o : Rank.Strict R) (w : Rank.Roster A) (l : Rank.Enumerates R (↑A.length) L)
    (ne : L≠[]) (nott : ¬Ordinal.Tight R) : Ordinal.Balanced L := by
  refine verified ks ⟨ts.val.map Board.ticket,?_⟩ ?_ o w l ne nott
  · rw [List.map_map]
    exact ts.property
  intro t m
  obtain ⟨b,u,rfl⟩ := List.mem_map.mp m
  exact b.shape.clear b.terminal (sgn b u)

#print axioms Insertion.Rows.Graph.OrderData.matches_net
#print axioms Insertion.Rows.Graph.finish
end Insertion.Rows.Graph
