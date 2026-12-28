module

public import NOTT.GateClose

@[expose] public section
set_option backward.isDefEq.respectTransparency false

namespace Insertion.Gate
set_option autoImplicit false

structure FirstChoice extends Choice where
  whole : Bool

def Image.firstOne (v : Image) (s : State) (q : FirstChoice) : Bool :=
  let x := v.advance q.whole q.gate s
  match v.test 128 q.gate x ⟨0,q.steps⟩ with
  | none => false
  | some a => a.steps.isEmpty && a.used==q.expected

def Image.firstBad (v : Image) (read : Nat → Pair) (y : Nat) : Bool :=
  let a := v.atKey y
  let p := read y
  a.price < 0 || p.1 < 0 || p.2 + a.rest*p.1 < 0

def Image.firstGates (v : Image) (read : Nat → Pair) : List Nat :=
  bif v.merge then
    let b := (v.cone 0).filter (v.firstBad read)
    v.gates.filter fun y => needed true v.last y b
  else v.gates

def Image.firstVerify (v : Image) (qs : List FirstChoice) : Bool :=
  let s := v.start
  v.validRest && 0 ≤ (v.get s v.last).2 && qs.map (fun q => q.gate)==v.firstGates (v.get s) &&
    qs.all (v.firstOne s)
end Insertion.Gate

namespace Insertion.Rows.Graph
open Finite Ideals Tree Transfer Score.Check Replay
open Insertion.Gate (Image Table Cursor FirstChoice)
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k x y z : Nat} {h : Charges} {v : Image}

/-- Admissibility of the first exterior requirement is upward closed. -/
theorem first_allowed (p : allowed r x = true) (q : sub x y) : allowed r y = true := by
  have monotone (n : Nat) (m : x &&& n ≠ 0) : y &&& n ≠ 0 := by
    intro a
    apply m
    calc
      x &&& n = y &&& x &&& n := congrArg (· &&& n) q.symm
      _ = x &&& (y &&& n) := by rw [Nat.and_comm y x,Nat.and_assoc]
      _ = 0 := by rw [a,Nat.and_zero]
  by_cases e : r=7
  · simp only [allowed,e,ite_true,Bool.and_eq_true,bne_iff_ne] at p ⊢
    exact ⟨monotone _ p.1,monotone _ p.2⟩
  simp only [allowed,ite_eq_right e,decide_eq_true_eq] at p ⊢
  exact Nat.le_trans p (calc x = y &&& x := q.symm
                          _ ≤ y := Nat.and_le_left)

namespace Link
variable (p : Link d r h v) (g : OrderData d)
include p

/-- A choice can start the recurrence with a difference. The full step is
recovered later by induction on the length of all remaining requirements. -/
theorem first_at (last : h.price (top d)=0) (suf : v.validRest=true)
    (q : FirstChoice) (j : Vertex d) (a : q.gate=j.val) (ok : v.firstOne v.start q=true) :
    Witness (g.net h) j ((g.net h).diff j (OrderData.initial d h)) ∨
    Witness (g.net h) j ((g.net h).step j (OrderData.initial d h)) := by
  unfold Image.firstOne at ok
  simp only [a] at ok
  split at ok
  · contradiction
  rename_i c valid
  have cert := p.sound g last suf j (p.advance g (p.start g) j q.whole)
    (concentrated g h j (OrderData.initial d h) q.whole) valid
  unfold move at cert
  split at cert
  · exact Or.inr cert
  exact Or.inl cert

include g in
/-- A child selected in a restricted cone is selected by the global
intersection test as well. Enlarging the family of bad sites can only
decrease its intersection, which still contains the child. -/
theorem first_mem {a b : Vertex d} (adm : allowed r a.val = true)
    (kid : b.val ∈ v.kids a.val v.start) :
    b.val ∈ v.firstGates (v.get v.start) := by
  simp only [Image.kids] at kid
  split at kid
  · contradiction
  obtain ⟨l,t⟩ := List.mem_filter.mp kid
  have up := ((p.in_cone a.property).mp l).2
  have good := first_allowed adm up
  have h0 : b.val ≠ v.last := by
    intro e
    simp [Gate.needed,e] at t
  have gate : b.val ∈ v.gates := by
    rw [p.proper]
    rw [p.endKey] at h0
    exact List.mem_filter.mpr ⟨b.property,by simp [good,h0]⟩
  unfold Image.firstGates
  cases hm : v.merge with
  | false => exact gate
  | true =>
    refine List.mem_filter.mpr ⟨gate,?_⟩
    let small := (v.cone a.val).filter (v.bad v.start)
    let large := (v.cone 0).filter (v.firstBad (v.get v.start))
    have sublist : ∀ y ∈ small, y ∈ large := by
      intro y m
      obtain ⟨h1,h2⟩ := List.mem_filter.mp m
      exact List.mem_filter.mpr ⟨(p.in_cone g.start).mpr
        ⟨((p.in_cone a.property).mp h1).1,Nat.and_zero y⟩,h2⟩
    have lim : sub b.val v.last := p.endKey.symm ▸ g.last _ b.property
    change Gate.needed true v.last b.val large = true
    change Gate.needed v.merge v.last b.val small = true at t
    simp only [Gate.needed,hm,Bool.cond_true,Bool.and_eq_true,Nat.beq_eq] at t ⊢
    refine ⟨t.1, antisymm ?_ (intersection_up lim large)⟩
    have f := (intersection_spec v.last b.val large _).mp (refl _)
    have j := (intersection_spec v.last b.val small _).mpr
      ⟨f.1, fun y m q => f.2 y (sublist y m) q⟩
    rwa [t.2] at j

/-- Use the terminal sign and every selected branch to prove safety at
the initial vector, for all words whose first requirement is admissible.
Prepending any permitted gate gives the original full first-step test. -/
theorem first_of (last : h.price (top d)=0) (suf : v.validRest=true)
    (nonneg : 0 ≤ (v.get v.start v.last).2)
    (pass : ∀ z : Vertex d, z.val ∈ v.firstGates (v.get v.start) →
      Witness (g.net h) z ((g.net h).diff z (OrderData.initial d h)) ∨
      Witness (g.net h) z ((g.net h).step z (OrderData.initial d h))) :
    OrderData.Tests r h g := by
  have topOK := p.sign g (p.start g) nonneg
  refine ⟨topOK,?_⟩
  intro z m a _
  let t := g.encode z
  have allowed_t : allowed r t.val = true := by rw [show t.val = z from g.unpack m,a]
  have root : Witness (g.net h) t (OrderData.initial d h) := by
    apply decide_child (C := fun u => rest v u.val) topOK
    · intro j q
      exact p.potential g suf j q
    intro u l f dirty
    apply p.covered g last suf (p.start g) t u topOK l f dirty
    intro j mem
    exact pass j (p.first_mem g allowed_t mem)
  apply Witness.safe
  intro w h0
  exact Score.Check.sound (g.graded last) root (t::w) ⟨(g.net h).refl _,h0⟩

theorem first_tests (last : h.price (top d)=0) (qs : List FirstChoice)
    (ok : v.firstVerify qs=true) : OrderData.Tests r h g := by
  simp only [Image.firstVerify,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq,
    List.all_eq_true] at ok
  apply p.first_of g last ok.1.1.1 ok.1.1.2
  intro j use
  rw [←ok.1.2] at use
  obtain ⟨q,w,b⟩ := List.mem_map.mp use
  exact p.first_at g last ok.1.1.1 q j b (ok.2 q w)

end Link
#print axioms Insertion.Rows.Graph.Link.first_of
#print axioms Insertion.Rows.Graph.Link.first_tests
end Insertion.Rows.Graph
