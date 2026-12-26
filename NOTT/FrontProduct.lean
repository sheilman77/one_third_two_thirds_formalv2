import NOTT.ProductCount
set_option backward.isDefEq.respectTransparency false
/- An ordinal sum is a product at the level of extension counts. -/
namespace Insertion.Ordinal
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 10000000
variable {α : Type} {R : α → α → Prop} {A : List α} {D H U : α → Prop} {a b : α}
variable {K : Nat} {L : List (α → Int)}


def onPart (R : α → α → Prop) (D : α → Prop) (x y : Subtype D) := R x.val y.val
abbrev Tail (D : α → Prop) := Subtype (complement D)
theorem part_strict (o : Strict R) (D : α → Prop) : Strict (onPart R D) :=
  ⟨fun x => o.irrefl x.val,fun a b => o.trans a b⟩

def merge (A : List α) (D : α → Prop) (f : Subtype D → Int) (g : Tail D → Int) (x : α) :=
  if h : D x then f ⟨x,h⟩ else g ⟨x,h⟩+↑(card A D)

theorem split_inj (A : List α) {f f' : Subtype D → Int} {g g' : Tail D → Int}
    (e : merge A D f g=merge A D f' g') : f=f' ∧ g=g' := by
  constructor
  · funext i
    have q := congrFun e i.val
    simpa only [merge,dif_pos i.property] using q
  funext i
  have q := congrFun e i.val
  simp only [merge,dif_neg (show ¬D i.val from i.property)] at q
  change g i + ↑(card A D) = g' i + ↑(card A D) at q
  omega

theorem sum_listing (o : Strict R) (s : Front R D)
    {f : Subtype D → Int} {g : Tail D → Int}
    (p : Listing (onPart R D) (↑(card A D)) f)
    (q : Listing (onPart R (complement D)) (↑(card A (complement D))) g) :
    Listing R (↑A.length) (merge A D f g) := by
  have c := card_compl A D
  have lo : ∀ i, D i → 0 ≤ merge A D f g i ∧ merge A D f g i < ↑(card A D) := by
    intro i v
    rw [merge,dif_pos v];exact p.bound _
  have hi : ∀ i, ¬D i → ↑(card A D) ≤ merge A D f g i ∧ merge A D f g i < ↑A.length := by
    intro i v
    rw [merge,dif_neg v]
    have := q.bound ⟨i,v⟩
    omega
  constructor
  · omega
  · intro x
    by_cases h : D x
    · have := lo x h;omega
    have := hi x h;omega
  · intro i j e
    by_cases a : D i
    · by_cases b : D j
      · rw [merge,merge,dif_pos a,dif_pos b] at e
        exact congrArg Subtype.val (p.unique e)
      have := lo _ a
      have := hi _ b
      omega
    by_cases b : D j
    · have := hi _ a
      have := lo _ b
      omega
    rw [merge,merge,dif_neg a,dif_neg b] at e
    exact congrArg Subtype.val (q.unique (i:=⟨i,a⟩) (j:=⟨j,b⟩) (by omega))
  · intro k u v
    by_cases h : k < ↑(card A D)
    · obtain ⟨i,rfl⟩ := p.full _ u h
      exact ⟨i.val,by rw [merge,dif_pos i.property]⟩
    obtain ⟨i,r⟩ := q.full (k-↑(card A D)) (by omega) (by omega)
    exact ⟨i.val,by rw [merge,dif_neg (show ¬D i.val from i.property),r];omega⟩
  intro i j r
  by_cases a : D i
  · by_cases b : D j
    · rw [merge,merge,dif_pos a,dif_pos b]
      exact p.respects (i:=⟨i,a⟩) (j:=⟨j,b⟩) r
    have := lo _ a
    have := hi _ b
    omega
  have b : ¬D j := fun t => a (front_below o s _ _ t r)
  rw [merge,merge,dif_neg a,dif_neg b]
  have := q.respects (i:=⟨i,a⟩) (j:=⟨j,b⟩) r
  omega

theorem split_listing (s : Front R D) (w : Roster A) {e : α → Int} (d : Listing R (↑A.length) e) :
    ∃ f g, Listing (onPart R D) (↑(card A D)) f ∧
      Listing (onPart R (complement D)) (↑(card A (complement D))) g ∧ merge A D f g=e := by
  have c := card_compl A D
  have u := front_rank w d s
  refine ⟨fun x => e x.val,fun x => e x.val-↑(card A D),?_,?_,?_⟩
  · refine ⟨by omega,fun i => ⟨(d.bound _).1,(u _).mp i.property⟩,
      fun {_ _} e => Subtype.ext (d.unique e),?_,fun {_ _} h => d.respects h⟩
    intro k q r
    obtain ⟨i,a⟩ := d.full k q (by omega)
    exact ⟨⟨i,(u i).mpr (by omega)⟩,a⟩
  · refine ⟨by omega,?_,?_,?_,?_⟩
    · intro i
      have n : ¬ e i.val < ↑(card A D) := fun v => i.property ((u _).mpr v)
      have := d.bound i.val
      omega
    · intro i j h
      exact Subtype.ext (d.unique (by omega))
    · intro k q r
      obtain ⟨i,a⟩ := d.full (k+↑(card A D)) (by omega) (by omega)
      have b : ¬ D i := fun t => by have := (u i).mp t; omega
      exact ⟨⟨i,b⟩,by dsimp -failIfUnchanged;omega⟩
    intro i j h
    have := d.respects (i:=i.val) (j:=j.val) h
    omega
  funext i
  rw [merge];split <;> simp

theorem sum_product (s : Front R D) (w : Roster A) (o : Strict R)
    (l : Enumerates R (↑A.length) L)
    {P : List (Subtype D → Int)} {Q : List (Tail D → Int)}
    (u : Enumerates (onPart R D) (↑(card A D)) P)
    (v : Enumerates (onPart R (complement D)) (↑(card A (complement D))) Q)
    (F : (α → Int) → Int) :
    tally L F=tally P (fun f => tally Q (fun g => F (merge A D f g))) := by
  apply pairs u.unique v.unique l.unique (merge A D)
  · exact fun _ _ _ _ _ _ _ _ t => split_inj A t
  intro z
  rw [l.exactList]
  constructor
  · intro t
    obtain ⟨f,g,p,q,b⟩ := split_listing s w t
    exact ⟨f,(u.exactList f).mpr p,g,(v.exactList g).mpr q,b⟩
  rintro ⟨f,p,g,q,rfl⟩
  exact sum_listing o s ((u.exactList _).mp p) ((v.exactList _).mp q)

#print axioms Insertion.Ordinal.sum_product
end
end Insertion.Ordinal
