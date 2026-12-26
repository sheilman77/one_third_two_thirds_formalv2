import NOTT.Extensions

/- Deletion of any single label, with no hypothesis about the other
   labels. The extension counts are cardinalities of complete lists. -/
namespace Insertion.Rank.One
open Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 16000

abbrev Rest {α : Type} (x : α) := { t : α // t ≠ x }
variable {α : Type} {R : α → α → Prop} {N a b : Int} {x : α}
variable {e : Rest x → Int} {f : α → Int}

abbrev induced (R : α → α → Prop) (x : α) :=
  restrict R (fun i : Rest x => i.val)

def shift (a t : Int) := t + flag (a ≤ t)
def unshift (a t : Int) := t - flag (a < t)

noncomputable def insert (x : α) (e : Rest x → Int) (a : Int) (t : α) :=
  if h : t=x then a else shift a (e ⟨t,h⟩)

def remove (x : α) (f : α → Int) (i : Rest x) := unshift (f x) (f i.val)

theorem at_x (x : α) (e : Rest x → Int) (a : Int) : insert x e a x = a := by simp [insert]

theorem at_old (i : Rest x) : insert x e a i.val = shift a (e i) := by
  simp [insert,i.property]

theorem remove_insert (x : α) (e : Rest x → Int) (a : Int) :
    remove x (insert x e a) = e := by
  funext i
  rw [remove,at_old,at_x]
  unfold unshift shift flag
  split <;> split <;> omega

theorem insert_remove (x : α) (g : Listing R (N+1) f) (t : α) :
    insert x (remove x f) (f x) t = f t := by
  unfold insert
  split
  · rename_i p;rw [p]
  · rename_i h
    have z : f t ≠ f x := fun k => h (g.unique k)
    simp only [shift,remove,unshift,flag]
    split <;> split <;> omega

theorem remove_listing (x : α) (g : Listing R (N+1) f) :
    Listing (induced R x) N (remove x f) := by
  have b := g.bound x
  have ne : ∀ i : Rest x, f i.val ≠ f x := fun i k => i.property (g.unique k)
  constructor
  · omega
  · intro i
    have t := g.bound i.val
    have z := ne i
    unfold remove unshift flag
    split <;> omega
  · intro i j eq
    have p := insert_remove x g i.val
    have q := insert_remove x g j.val
    rw [at_old,eq] at p
    rw [at_old] at q
    exact Subtype.ext (g.unique (p.symm.trans q))
  · intro t u v
    have bt : 0 ≤ shift (f x) t ∧ shift (f x) t < N+1 ∧ shift (f x) t ≠ f x := by
      unfold shift flag
      split <;> omega
    obtain ⟨i,p⟩ := g.full _ bt.1 bt.2.1
    have a : i ≠ x := by intro e; subst i; exact bt.2.2 p.symm
    refine ⟨⟨i,a⟩,?_⟩
    change unshift (f x) (f i) = t
    rw [p]
    unfold unshift shift flag
    split <;> split <;> omega
  · intro i j h
    have v := g.respects (i:=i.val) (j:=j.val) h
    have p := ne i
    have q := ne j
    unfold remove unshift flag
    split <;> split <;> omega

theorem allowed_remove (x : α) (g : Listing R (N+1) f)
    (X : Window R Subtype.val N (remove x f) x) : X.allows (f x) := by
  apply X.legal.mpr
  have t := g.bound x
  refine ⟨by omega,?_,?_⟩
  · intro i h
    have u := g.respects h
    unfold remove unshift flag
    split <;> omega
  · intro i h
    have u := g.respects h
    unfold remove unshift flag
    split <;> omega

theorem insert_listing (ord : Strict R) (g : Listing (induced R x) N e)
    (X : Window R Subtype.val N e x) (h : X.allows a) :
    Listing R (N+1) (insert x e a) := by
  obtain ⟨ha,l,u⟩ := X.legal.mp h
  have ne : ∀ i : Rest x, insert x e a i.val ≠ a := by
    intro i
    rw [at_old]
    unfold shift flag
    split <;> omega
  constructor
  · omega
  · intro i
    by_cases t : i=x
    · subst i;rw [at_x];omega
    let k : Rest x := ⟨i,t⟩
    have b := g.bound k
    change 0 ≤ insert x e a k.val ∧ insert x e a k.val < N+1
    rw [at_old]
    unfold shift flag
    split <;> omega
  · intro i j eq
    by_cases p : i=x
    · subst i
      rw [at_x] at eq
      exact (Classical.byContradiction (fun k => ne ⟨j,k⟩ eq.symm) : j=x).symm
    by_cases q : j=x
    · subst j
      rw [at_x] at eq
      exact False.elim (ne ⟨i,p⟩ eq)
    let s : Rest x := ⟨i,p⟩
    let t : Rest x := ⟨j,q⟩
    have z : remove x (insert x e a) s = remove x (insert x e a) t :=
      congrArg (unshift (insert x e a x)) eq
    rw [remove_insert] at z
    exact congrArg Subtype.val (g.unique z)
  · intro t v w
    by_cases p : t=a
    · exact ⟨x,(at_x _ _ _).trans p.symm⟩
    have u' : 0 ≤ unshift a t ∧ unshift a t < N := by
      unfold unshift flag;split <;> omega
    obtain ⟨i,q⟩ := g.full _ u'.1 u'.2
    refine ⟨i.val,?_⟩
    rw [at_old,q]
    unfold shift unshift flag
    split <;> split <;> omega
  · intro i j r
    by_cases p : i=x
    · subst i
      have t : j ≠ x := by intro z;subst j;exact ord.irrefl _ r
      let k : Rest x := ⟨j,t⟩
      have v := u k r
      change insert x e a x < insert x e a k.val
      rw [at_x,at_old]
      unfold shift flag;split <;> omega
    let s : Rest x := ⟨i,p⟩
    by_cases q : j=x
    · subst j
      have v := l s r
      change insert x e a s.val < insert x e a x
      rw [at_old,at_x]
      unfold shift flag;split <;> omega
    let t : Rest x := ⟨j,q⟩
    have v := g.respects (i:=s) (j:=t) r
    change insert x e a s.val < insert x e a t.val
    rw [at_old,at_old]
    unfold shift flag;split <;> split <;> omega

theorem times (ord : Strict R) (X : Window R Subtype.val N e x) (h : X.allows a) :
    wait R (insert x e a) x = a-X.lo+1 ∧
    first R (N+1) (insert x e a) x = X.hi := by
  have l : Lower R id (insert x e a) x X.lo := by
    refine ⟨X.lower.floor,?_,?_⟩
    · intro i hi
      have v : i ≠ x := by intro t; subst i; exact ord.irrefl x hi
      let k : Rest x := ⟨i,v⟩
      have q := X.lower.bounds k hi
      change insert x e a k.val < X.lo
      rw [at_old]
      have u := h.1
      unfold shift flag;split <;> omega
    · rcases X.lower.hit with t|⟨i,v,b⟩
      · exact Or.inl t
      · refine Or.inr ⟨i.val,v,?_⟩
        rw [at_old]
        have u := h.1
        unfold shift flag;split <;> omega
  have u : Upper R id (N+1) (insert x e a) x (X.hi+1) := by
    refine ⟨by have q := X.upper.ceiling; omega,?_,?_⟩
    · intro i hi
      have v : i ≠ x := by intro t; subst i; exact ord.irrefl x hi
      let k : Rest x := ⟨i,v⟩
      have q := X.upper.bounds k hi
      change X.hi+1 ≤ insert x e a k.val +1
      rw [at_old]
      have t := h.2
      unfold shift flag;split <;> omega
    · rcases X.upper.hit with t|⟨i,v,b⟩
      · exact Or.inl (by omega)
      · refine Or.inr ⟨i.val,v,?_⟩
        rw [at_old]
        have t := h.2
        unfold shift flag;split <;> omega
  unfold wait first
  rw [l.eq,u.eq,at_x]
  omega

#print axioms Insertion.Rank.One.times
end Insertion.Rank.One
