module

public import NOTT.KProof.Freeze

@[expose] public section

namespace NOTTKernel.Prices
open Insertion.Gate
set_option autoImplicit false
set_option maxHeartbeats 4000000

abbrev Costs := Nat → Option Int
def lookup (a : Array (Option Int)) : Costs := fun i => a[i]?.join

def update (cap : Nat) (f : Costs) (i : Nat) (x : Int) : Costs :=
  fun j => if i == j then (if i < cap then some x else none) else f j

theorem updated (a : Array (Option Int)) (i : Nat) (x : Int) :
    lookup (a.setIfInBounds i (some x)) = update a.size (lookup a) i x := by
  funext j
  simp only [lookup, Array.getElem?_setIfInBounds, update, beq_iff_eq]
  split
  · split <;> rfl
  · rfl

def reduce (cap : Nat) (a : Costs) (r : Record) : Costs :=
  let q := (a r.mask).getD 0
  r.pred.foldl (fun t e =>
    let x := q+e.2
    update cap t e.1 (min x ((t e.1).getD x))) a

theorem reduced (a : Array (Option Int)) (r : Record) :
    (lower a r).size = a.size ∧ lookup (lower a r) = reduce a.size (lookup a) r := by
  let q := (a[r.mask]?.join).getD 0
  let f := fun (t : Array (Option Int)) (e : Nat × Int) =>
    let x := q + e.2
    t.setIfInBounds e.1 (some (min x ((t[e.1]?.join).getD x)))
  let g := fun (t : Costs) (e : Nat × Int) =>
    let x := q + e.2
    update a.size t e.1 (min x ((t e.1).getD x))
  have loop (l : List (Nat × Int)) (t : Array (Option Int)) (sz : t.size = a.size) :
      (l.foldl f t).size = a.size ∧ lookup (l.foldl f t) = l.foldl g (lookup t) := by
    induction l generalizing t with
    | nil => exact ⟨sz,rfl⟩
    | cons e l ih =>
      rw [List.foldl_cons, List.foldl_cons]
      have e1 : lookup (f t e) = g (lookup t) e := by
        unfold f g
        simp only [updated,sz]
        rfl
      rw [← e1]
      exact ih _ (by simp [f,sz])
  exact loop r.pred a rfl

def table (rs : List Record) (cap : Nat) : Costs :=
  rs.foldr (fun r a => reduce cap a r) (fun _ => none)

theorem table_ok (rs : List Record) (cap : Nat) :
    lookup (rs.foldr (fun r a => lower a r) (Array.replicate cap none)) = table rs cap := by
  suffices (rs.foldr (fun r a => lower a r) (Array.replicate cap none)).size = cap ∧
      lookup (rs.foldr (fun r a => lower a r) (Array.replicate cap none)) = table rs cap from this.2
  induction rs with
  | nil =>
    refine ⟨by simp, ?_⟩
    funext i
    simp only [lookup,table,List.foldr_nil,Array.getElem?_replicate]
    split <;> rfl
  | cons r rs ih =>
    simp only [List.foldr_cons, (reduced _ _).1, (reduced _ _).2, ih.1, ih.2, true_and]
    rfl

def quick (xs : List Int) : Option Image := do
  let n::_::root::a::ys := xs | none
  let width ← nat? n
  let k ← nat? a
  guard (width≤11 && k≤2048)
  let last := 2^width-1
  let rs ← records k ys
  let keys := rs.map Record.mask
  let gates := (rs.filter fun r => r.mask != last && r.gate).map Record.mask
  let costs := table rs (2^width)
  let mut sites := Array.replicate (2^width) (default : Site)
  let mut j := 0
  for r in rs do
    let C := (costs r.mask).getD 0
    let ys := keys.filter (below r.mask)
    sites := sites.setIfInBounds r.mask ⟨j,r.price,r.bonus,C,r.pred,ys⟩
    j := j+1
  return ⟨keys,k,last,root,sites,gates,false,.empty⟩

theorem quick_ok (xs : List Int) : quick xs = build xs := by
  simp only [quick,build,← table_ok,lookup]
  <;> rfl

def matchGraph (wire : List Int) (v : Image) :=
  match quick wire with
  | none => false
  | some a => Sparse.same a v

theorem graph_ok {wire : List Int} {v : Image} (h : matchGraph wire v = true) :
    build wire = some v := by
  apply Sparse.graph_ok
  unfold matchGraph at h
  rw [quick_ok] at h
  unfold Sparse.matchGraph
  cases e : build wire <;> simp [e] at h ⊢
  exact h

#print axioms graph_ok
end NOTTKernel.Prices
