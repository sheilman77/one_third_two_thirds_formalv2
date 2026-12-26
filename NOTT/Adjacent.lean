import NOTT.Atom
set_option backward.isDefEq.respectTransparency false

/- Adjacent placements of an incomparable pair exist. Moving the
   earliest predecessor of the right endpoint to the left, or moving
   that endpoint itself, decreases the separation. -/
namespace Insertion.Rank
open Finite One Classical
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 18000

variable {α : Type} {R : α → α → Prop} {N i j : Int} {f : α → Int}
variable {x y t : α} {L : List (α → Int)}

def rotate (i j t : Int) :=
  if t=j then i else if i ≤ t ∧ t < j then t+1 else t

theorem rotate_eq : rotate i j j = i := by simp [rotate]

theorem rotate_inj {s t : Int} (p : i < j) (h : rotate i j s = rotate i j t) :
    s=t := by
  unfold rotate at h
  split at h <;> split at h <;> try omega
  all_goals split at h <;> try omega
  all_goals split at h <;> omega

theorem move (g : Listing R N f) (t : α) (hi : 0 ≤ i) (hj : i < f t)
    (pred : ∀ s, R s t → f s < i) :
    Listing R N (fun s => rotate i (f t) (f s)) := by
  have z := g.bound t
  constructor
  · exact g.size
  · intro u
    have e := g.bound u
    simp only [rotate]
    split <;> (try split) <;> omega
  · intro a b h
    exact g.unique (rotate_inj hj h)
  · intro k a b
    by_cases p : k=i
    · exact ⟨t,by simp [rotate,p]⟩
    by_cases q : i < k ∧ k ≤ f t
    · obtain ⟨u,e⟩ := g.full (k-1) (by omega) (by omega)
      exact ⟨u,by simp only [rotate,e];split <;> (try split) <;> omega⟩
    · obtain ⟨u,e⟩ := g.full k a b
      exact ⟨u,by simp only [rotate,e];split <;> (try split) <;> omega⟩
  · intro a b h
    have k := g.respects h
    have u : f b = f t → f a < i := by
      intro q
      have e := g.unique q
      subst b;exact pred _ h
    simp only [rotate]
    split <;> split <;> try omega
    all_goals split <;> try omega
    all_goals split <;> omega

theorem shorten (ord : Strict R) (g : Listing R N f) (xy : ¬ R x y)
    (b : f x+1 < f y) :
    ∃ q, Listing R N q ∧ -(f y-f x-1) ≤ q y-q x ∧ q y-q x ≤ f y-f x-1 := by
  let P := fun k => ∃ t, f x < f t ∧ f t ≤ k ∧ (t=y ∨ R t y)
  have h : P (f y) := ⟨y,by omega,by omega,Or.inl rfl⟩
  obtain ⟨k,d,u,v,w⟩ := least P (by omega : f x+1 ≤ f y) h
  obtain ⟨t,a,c,p⟩ := d
  have m : ∀ s, R s t → f s < f x := by
    intro s st
    have sy : R s y := by
      rcases p with e|e
      · rwa [← e]
      · exact ord.trans st e
    have e := g.respects st
    have ne : f s ≠ f x := by
      intro q
      have z := g.unique q
      subst s
      exact xy sy
    by_cases z : f s < f x
    · exact z
    have f1 : P (k-1) := ⟨s,by omega,by omega,Or.inr sy⟩
    exact False.elim ((w.resolve_left (by omega)) f1)
  refine ⟨_,move g t (g.bound x).1 a m,?_⟩
  simp only [rotate]
  split <;> try split <;> try omega
  all_goals split <;> try omega
  all_goals split <;> omega

theorem adjacent_exists (ord : Strict R) (ls : Enumerates R N L)
    (nonempty : L ≠ []) (ne : x ≠ y) (xy : ¬ R x y) (yx : ¬ R y x) :
    ∃ f ∈ L, f y-f x=1 ∨ f y-f x= -1 := by
  obtain ⟨f,h⟩ : ∃ f, f ∈ L := by
    cases L with
    | nil => contradiction
    | cons a xs => exact ⟨a,by simp⟩
  have g := (ls.exactList _).mp h
  have a := g.bound x
  have b := g.bound y
  let P := fun k => ∃ f ∈ L, -k ≤ f y-f x ∧ f y-f x ≤ k
  obtain ⟨k,p,u,_,v⟩ := least P (by omega : 1 ≤ N)
      (show P N from ⟨f,h,by omega,by omega⟩)
  obtain ⟨t,c,q,r⟩ := p
  have w := (ls.exactList _).mp c
  have s : t x ≠ t y := fun z => ne (w.unique z)
  by_cases e : k=1
  · exact ⟨t,c,by omega⟩
  have z := v.resolve_left e
  by_cases l : t x+1 < t y
  · obtain ⟨j,g1,h1,h2⟩ := shorten ord w xy l
    exact False.elim (z ⟨j,(ls.exactList _).mpr g1,by omega,by omega⟩)
  by_cases l' : t y+1 < t x
  · obtain ⟨j,g1,h1,h2⟩ := shorten ord w yx l'
    exact False.elim (z ⟨j,(ls.exactList _).mpr g1,by omega,by omega⟩)
  exact ⟨t,c,by omega⟩

#print axioms Insertion.Rank.adjacent_exists

noncomputable def exchange (x y : α) (f : α → Int) (t : α) :=
  if f y-f x=1 ∨ f y-f x= -1 then
    if t=x then f y else if t=y then f x else f t
  else f t

theorem involution (ne : x ≠ y) (f : α → Int) :
    exchange x y (exchange x y f) = f := by
  by_cases h : f y-f x=1 ∨ f y-f x= -1
  · have a : exchange x y f y = f x := by simp [exchange,h,Ne.symm ne]
    have b : exchange x y f x = f y := by simp [exchange,h]
    funext i
    rw [exchange,a,b,if_pos (by omega : f x-f y=1 ∨ f x-f y= -1)]
    by_cases k : i=x
    · subst i;simp
    by_cases l : i=y
    · subst i;simp [Ne.symm ne]
    simp [k,l,exchange,h]
  have q : exchange x y f = f := by funext t; simp [exchange,h]
  rw [q,q]

theorem turn (g : Listing R N f) (xy : ¬ R x y) (h : f y-f x=1) :
    Listing R N (exchange x y f) := by
  have q : ∀ s, R s y → f s < f x := by
    intro s t
    have a := g.respects t
    have b : f s ≠ f x := by
      intro v
      have r := g.unique v
      subst s
      exact xy t
    omega
  have k : exchange x y f = (fun i => rotate (f x) (f y) (f i)) := by
    funext i
    rw [exchange,if_pos (Or.inl h)]
    unfold rotate
    split
    · rename_i p
      subst i
      split <;> (try split) <;> omega
    · split
      · rename_i p
        subst i
        rw [if_pos rfl]
      · rename_i a b
        have e : f i ≠ f x := fun t => a (g.unique t)
        have l : f i ≠ f y := fun t => b (g.unique t)
        split <;> (try split) <;> omega
  rw [k]
  exact move g y (g.bound x).1 (by omega) q

theorem exchange_ok (g : Listing R N f) (_ne : x ≠ y) (xy : ¬R x y) (yx : ¬R y x) :
    Listing R N (exchange x y f) := by
  by_cases h : f y-f x=1
  · exact turn g xy h
  by_cases k : f y-f x= -1
  · have m : f x-f y=1 := by omega
    have t : exchange x y f = exchange y x f := by
      funext i
      rw [exchange,exchange,if_pos (Or.inr k),if_pos (Or.inl m)]
      split <;> split <;> simp_all
    rw [t]
    exact turn g yx m
  rw [show exchange x y f = f by funext i;simp [exchange,h,k]]
  exact g

theorem tally_involution {β : Type} (xs : List β) (d : xs.Nodup) (g : β → β)
    (o : ∀ x, g (g x)=x) (l : ∀ x ∈ xs, g x ∈ xs) (p : β → Int) :
    tally xs p = tally xs (fun i => p (g i)) := by
  have a : (xs.map g).Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp _ d
    intro i j h e
    exact h (by rw [← o i,← o j,e])
  have v : ∀ i, i ∈ xs.map g ↔ i ∈ xs ∧ (():Unit)=() := by
    intro i
    rw [List.mem_map]
    constructor
    · rintro ⟨j,q,rfl⟩
      exact ⟨l j q,rfl⟩
    · exact fun t => ⟨_,l i t.1,o i⟩
  have t := slice (fun _ => ()) () p d a v
  simpa only [if_true,mapped] using t

def atoms (L : List (α → Int)) (x y : α) (j : Int) :=
  tally L (fun f => atom j (V x y f))

theorem symmetry (ls : Enumerates R N L) (ne : x ≠ y) (xy : ¬R x y) (yx : ¬R y x) :
    atoms L x y 1 = atoms L x y (-1) := by
  have h : ∀ f ∈ L, exchange x y f ∈ L :=
    fun f t => (ls.exactList _).mpr (exchange_ok ((ls.exactList _).mp t) ne xy yx)
  unfold atoms
  rw [tally_involution L ls.unique _ (involution ne) h (fun f => atom 1 (V x y f))]
  apply equal
  intro f _
  by_cases a : f y-f x=1 ∨ f y-f x= -1
  · simp only [atom,V,exchange,if_pos a,if_pos rfl,if_neg (Ne.symm ne),if_true]
    split <;> split <;> omega
  · simp only [atom,V,exchange,if_neg a]
    split <;> split <;> omega

theorem atom_positive {j : Int} (ls : Enumerates R N L) (h : f ∈ L) (v : f y-f x=j) :
    0 < atoms L x y j := by
  let g := fun t => if t=f then (1:Int) else 0
  have m : tally L g ≤ atoms L x y j := by
    apply mono
    intro t _
    simp only [g,atom,V]
    split
    · rename_i k; subst t;rw [if_pos v];decide
    · split <;> omega
  unfold g at m
  rw [pick ls.unique,if_pos h] at m
  omega

theorem adjacent (ord : Strict R) (ls : Enumerates R N L) (nonempty : L ≠ [])
    (ne : x ≠ y) (xy : ¬R x y) (yx : ¬R y x) :
    atoms L x y (-1) = atoms L x y 1 ∧ 0 < atoms L x y 1 := by
  have s := symmetry ls ne xy yx
  refine ⟨s.symm,?_⟩
  obtain ⟨f,h,k⟩ := adjacent_exists ord ls nonempty ne xy yx
  rcases k with e|e
  · exact atom_positive ls h e
  · rw [s]
    exact atom_positive ls h e

#print axioms Insertion.Rank.adjacent
end Insertion.Rank
