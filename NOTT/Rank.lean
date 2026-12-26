import Lean

/- We number positions from zero. A list with N entries occupies [0,N).
   Inserting a point into slot j places it after exactly j old entries.
   All statements are invariant under a renaming of the elements. -/
namespace Insertion.Rank
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 20000

universe u v
variable {α : Type u} {β : Type v}

structure Strict (R : β → β → Prop) : Prop where
  irrefl : ∀ t, ¬ R t t
  trans : ∀ {x y z}, R x y → R y z → R x z

structure Listing (R : α → α → Prop) (N : Int) (e : α → Int) : Prop where
  size : 0 ≤ N
  bound : ∀ t, 0 ≤ e t ∧ e t < N
  unique : ∀ {i j}, e i = e j → i = j
  full : ∀ k, 0 ≤ k → k < N → ∃ t, e t = k
  respects : ∀ {i j}, R i j → e i < e j

def restrict (R : β → β → Prop) (ι : α → β) (i j : α) := R (ι i) (ι j)

structure Lower (R : β → β → Prop) (ι : α → β) (e : α → Int) (x : β) (l : Int) : Prop where
  floor : 0 ≤ l
  bounds : ∀ t, R (ι t) x → e t < l
  hit : l = 0 ∨ ∃ t, R (ι t) x ∧ e t+1 = l

structure Upper (R : β → β → Prop) (ι : α → β) (N : Int) (e : α → Int) (x : β) (h : Int) : Prop where
  ceiling : h ≤ N+1
  bounds : ∀ t, R x (ι t) → h ≤ e t+1
  hit : h = N+1 ∨ ∃ t, R x (ι t) ∧ e t+1 = h

structure Window (R : β → β → Prop) (ι : α → β) (N : Int) (e : α → Int) (x : β) where
  lo : Int
  hi : Int
  lower : Lower R ι e x lo
  upper : Upper R ι N e x hi
  width : lo < hi

variable {R : β → β → Prop} {ι : α → β} {N : Int} {e : α → Int}
variable {x y : β} {a b : Int}

theorem Lower.mono (l : Lower R ι e x a) (h : Lower R ι e y b)
    (z : ∀ t, R (ι t) x → R (ι t) y) : a ≤ b := by
  rcases l.hit with q|⟨t,p,r⟩
  · rw [q]; exact h.floor
  · have f := h.bounds t (z t p)
    omega

theorem Upper.mono (l : Upper R ι N e x a) (h : Upper R ι N e y b)
    (z : ∀ t, R y (ι t) → R x (ι t)) : a ≤ b := by
  rcases h.hit with q|⟨t,p,r⟩
  · rw [q]; exact l.ceiling
  · have f := l.bounds t (z t p)
    omega

theorem Lower.unique (l : Lower R ι e x a) (h : Lower R ι e x b) : a = b :=
  Int.le_antisymm (l.mono h (fun _ t => t)) (h.mono l (fun _ t => t))

theorem Upper.unique (l : Upper R ι N e x a) (h : Upper R ι N e x b) : a = b :=
  Int.le_antisymm (l.mono h (fun _ t => t)) (h.mono l (fun _ t => t))

theorem least (P : Int → Prop) {l h : Int} (q : l ≤ h) (g : P h) :
    ∃ t : Int, P t ∧ l ≤ t ∧ t ≤ h ∧ (t=l ∨ ¬ P (t-1)) := by
  by_cases z : h=l
  · exact ⟨h,g,q,Int.le_refl _,Or.inl z⟩
  by_cases w : P (h-1)
  · obtain ⟨t,p,u,v,r⟩ := least P (by omega : l ≤ h-1) w
    exact ⟨t,p,u,by omega,r⟩
  exact ⟨h,g,q,Int.le_refl _,Or.inr w⟩
termination_by (h-l).toNat
decreasing_by omega

theorem lower_exists (t : Listing (restrict R ι) N e) (x : β) :
    ∃ l, Lower R ι e x l := by
  let P := fun l => ∀ i, R (ι i) x → e i < l
  obtain ⟨l,p,u,_,h⟩ := least P t.size (fun i _ => (t.bound i).2)
  refine ⟨l,u,p,?_⟩
  rcases h with h|h
  · exact Or.inl h
  right
  unfold P at h
  obtain ⟨i,g⟩ := Classical.not_forall.mp h
  have v : R (ι i) x := Classical.byContradiction (fun a => g (fun q => False.elim (a q)))
  have a : ¬ e i < l-1 := fun f => g (fun _ => f)
  have b := p i v
  exact ⟨i,v,by omega⟩

theorem upper_exists (t : Listing (restrict R ι) N e) (x : β) :
    ∃ h, Upper R ι N e x h := by
  let P := fun b => ∀ i, R x (ι i) → -b ≤ e i+1
  have r := t.size
  obtain ⟨v,p,u,_,h⟩ := least P (by omega : -(N+1) ≤ -1)
    (fun i _ => by have q := t.bound i; omega)
  refine ⟨-v,by omega,p,?_⟩
  rcases h with h|h
  · left; omega
  right
  unfold P at h
  obtain ⟨i,g⟩ := Classical.not_forall.mp h
  have w : R x (ι i) := Classical.byContradiction (fun a => g (fun q => False.elim (a q)))
  have a : ¬ -(v-1) ≤ e i+1 := fun f => g (fun _ => f)
  have b := p i w
  exact ⟨i,w,by omega⟩

theorem width (ord : Strict R) (t : Listing (restrict R ι) N e)
    (l : Lower R ι e x a) (h : Upper R ι N e x b) : a < b := by
  have size := t.size
  rcases l.hit with u|⟨i,p,u⟩ <;> rcases h.hit with v|⟨j,q,v⟩
  · omega
  · have z := t.bound j; omega
  · have z := t.bound i; omega
  · have z := t.respects (i:=i) (j:=j) (ord.trans p q)
    omega

noncomputable def window (ord : Strict R) (t : Listing (restrict R ι) N e) (x : β) :
    Window R ι N e x :=
  let lo := Classical.choose_spec (lower_exists t x)
  let hi := Classical.choose_spec (upper_exists t x)
  ⟨_,_,lo,hi,width ord t lo hi⟩

def Window.allows (d : Window R ι N e x) (a : Int) := d.lo ≤ a ∧ a < d.hi

theorem Window.range (d : Window R ι N e x) (h : d.allows a) : 0 ≤ a ∧ a ≤ N := by
  have t := d.lower.floor
  have v := d.upper.ceiling
  unfold allows at h
  omega

theorem Window.legal (d : Window R ι N e x) :
    d.allows a ↔ (0 ≤ a ∧ a ≤ N) ∧
      (∀ i, R (ι i) x → e i < a) ∧ (∀ i, R x (ι i) → a ≤ e i) := by
  constructor
  · intro h
    refine ⟨d.range h,?_,?_⟩
    · intro i hi
      exact Int.lt_of_lt_of_le (d.lower.bounds i hi) h.1
    · intro i hi
      have f := d.upper.bounds i hi
      have g := h.2
      omega
  · rintro ⟨h,f,g⟩
    constructor
    · rcases d.lower.hit with a|⟨i,t,r⟩
      · omega
      · have p := f i t; omega
    · rcases d.upper.hit with a|⟨i,t,r⟩
      · omega
      · have p := g i t; omega

/-- These return zero off the domain of genuine listings. On a listing,
    uniqueness fixes their values. The last predecessor has rank bottom-1
    and the first successor has rank top-1. -/
noncomputable def bottom (R : β → β → Prop) (f : β → Int) (x : β) : Int := by
  classical
  exact if h : ∃ a, Lower R id f x a then Classical.choose h else 0

noncomputable def top (R : β → β → Prop) (N : Int) (f : β → Int) (x : β) : Int := by
  classical
  exact if h : ∃ a, Upper R id N f x a then Classical.choose h else 0

theorem Lower.eq {f : β → Int} (h : Lower R id f x a) : bottom R f x = a := by
  unfold bottom
  rw [dif_pos (show ∃ l, Lower R id f x l from ⟨a,h⟩)]
  exact Lower.unique (Classical.choose_spec _) h

theorem Upper.eq {f : β → Int} (h : Upper R id N f x a) : top R N f x = a := by
  unfold top
  rw [dif_pos (show ∃ l, Upper R id N f x l from ⟨a,h⟩)]
  exact Upper.unique (Classical.choose_spec _) h

noncomputable def wait (R : β → β → Prop) (f : β → Int) (x : β) :=
  f x-bottom R f x+1

noncomputable def first (R : β → β → Prop) (N : Int) (f : β → Int) (x : β) :=
  top R N f x-1

#print axioms Insertion.Rank.Window.legal
end Insertion.Rank
