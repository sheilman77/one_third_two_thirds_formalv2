import NOTT.Hybrid
set_option backward.isDefEq.respectTransparency false

/- A reduction-friendly version for individual kernel proofs.
   Direct finite sums avoid a hashing primitive during reduction.
   Both checkers feed the same Approved and Link interfaces. -/
namespace Insertion.Rows.Graph.Direct
open Rank Finite Ideals Tree Transfer Score.Check Replay Certificate
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r : Nat}

def simpleTable (d : List Nat) (xs : List Nat) (i : Nat) : Int :=
  ↑(((ideals d).zip xs).lookup i |>.getD 0)

def simpleLine (f : Form) : Line :=
  ⟨1,⟨atVar f T,fun i => atVar f (.field i)⟩,0⟩

instance (f g : Form) : Decidable (Same f g) := by unfold Same;infer_instance

def readParts (d : List Nat) (r : Nat) (p : Packet) : Option (Parts d r) :=
  let e := if p.multiplicities.isEmpty then none else counts d (simpleTable d p.multiplicities)
  p.lines.mapM fun line => do
    let w::u := line | none
    let y ← decode d r e u
    some (w,y)

def inspectDirect (d : List Nat) (r : Nat) (p : Packet) : Option (Approved d r) := do
  let b ← readParts d r p
  let g := mix (terms b)
  let y := simpleLine g
  let cols := columns d
  if q : (0:Int)<↑p.denom ∧ (0:Int)<↑p.slack ∧
       (∀ f ∈ cols, f.fits d) ∧ Same (checkedRow cols y) g then
    some ⟨⟨cols,[y],↑p.denom,↑p.slack⟩, by
      intro v m _
      have h := List.mem_singleton.mp m
      subst v
      exact ⟨terms b,licensed b,q.2.2.2⟩,
      q.1,q.2.1,by
        intro v m
        have h := List.mem_singleton.mp m
        subst v
        exact Int.le_of_lt Int.zero_lt_one,
      ⟨y,List.mem_singleton_self _,Int.zero_lt_one⟩,q.2.2.1⟩
  else none

def prepare (k : Node) (p : Packet) :
    Option {u : BoundBoard // u.b.ticket.key=k} := do
  let a ← inspectDirect k.1 k.2 p
  let shape ← checkOrder k.1
  if t : a.charges.price (top k.1)=0 then
    let b : Board := ⟨⟨k,a⟩,shape.property,t⟩
    match e : Gate.build b.data with
    | none => none
    | some v =>
      let w ← testLink k.1 k.2 a.charges v
      return ⟨⟨b,v,e,w.property⟩,rfl⟩
  else none

def single (e : Evidence) : Bool :=
  match prepare e.key e.packet with
  | none => false
  | some u => u.val.v.verify e.choices

theorem impossible (e : Evidence) (h : single e=true) : Impossible e.key := by
  unfold single at h
  split at h
  · contradiction
  rename_i u _
  suffices Impossible u.val.b.ticket.key by rwa [u.property] at this
  let b := u.val.b
  have q := u.val.link.tests b.shape b.terminal e.choices h
  have a := b.ticket.result.numeric (b.shape.clear b.terminal q)
  intro α R A L g
  exact closed a (admits (rules _ _) b.ticket.result.accept)


#print axioms Insertion.Rows.Graph.Direct.impossible
end Insertion.Rows.Graph.Direct
