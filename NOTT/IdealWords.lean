import NOTT.IdealMonotone

/- Prefix extensions are functions on the original label type, with
   the distinguished value -1 off the ideal. -/
namespace Insertion.Ideals
open Rank Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {U V H : α → Prop} {a b t : α}

structure Word (R : α → α → Prop) (A : List α) (U : α → Prop) (f : α → Int) : Prop where
  off : ∀ x, ¬U x → f x = -1
  inRange : ∀ x, U x → 0 ≤ f x ∧ f x < ↑(card A U)
  inject : ∀ x y, U x → U y → f x=f y → x=y
  onto : ∀ k, 0 ≤ k → k < ↑(card A U) → ∃ x, U x ∧ f x=k
  order : ∀ x y, U x → U y → R x y → f x<f y

noncomputable def snip (H : α → Prop) (f : α → Int) (x : α) :=
  if H x then f x else -1

noncomputable def put (A : List α) (U : α → Prop) (a : α) (f : α → Int) (x : α) :=
  if x=a then (↑(card A U):Int)-1 else f x

variable {f g : α → Int}

theorem whole (A : List α) : card A (fun _ => True)=A.length := by
  have v := card_eq A (fun _ => True)
  simp only [if_true,const,Int.mul_one] at v
  omega

theorem blank (R : α → α → Prop) (A : List α) (q : ¬∃ x, U x) :
    Word R A U (fun _ => -1) := by
  have e : card A U=0 := by
    have v := card_eq A U
    have p : ∀ x, ¬U x := fun x h => q ⟨x,h⟩
    simp only [p,if_false,zero] at v
    omega
  exact ⟨fun _ _ => rfl,fun x h => False.elim (q ⟨x,h⟩),
    fun x _ h => False.elim (q ⟨x,h⟩),by intros;omega,fun x _ h => False.elim (q ⟨x,h⟩)⟩

theorem extend_one (w : Roster A) (p : Peak R U a) (d : Word R A (drop U a) f) :
    Word R A U (put A U a f) := by
  have c := card_drop w p.1
  have z : ∀ x, U x → x ≠ a → 0 ≤ f x ∧ f x < (↑(card A U):Int)-1 :=
    fun x s n => by have := d.inRange x ⟨s,n⟩;omega
  constructor
  · intro x h
    have n : x ≠ a := fun v => h (v ▸ p.1)
    rw [put,if_neg n,d.off x (fun y => h y.1)]
  · intro x h
    unfold put;split
    · omega
    · rename_i v;have := z x h v;omega
  · intro x y l r v
    by_cases u : x=a
    · subst x
      by_cases e : y=a
      · exact e.symm
      have := z y r e
      rw [put,put,if_pos rfl,if_neg e] at v
      omega
    by_cases t : y=a
    · subst y
      have := z x l u
      rw [put,put,if_neg u,if_pos rfl] at v
      omega
    rw [put,put,if_neg u,if_neg t] at v
    exact d.inject x y ⟨l,u⟩ ⟨r,t⟩ v
  · intro k u v
    by_cases e : k=(↑(card A U):Int)-1
    · exact ⟨a,p.1,by rw [put,if_pos rfl,e]⟩
    obtain ⟨x,h,b⟩ := d.onto k u (by omega)
    exact ⟨x,h.1,by rw [put,if_neg h.2,b]⟩
  · intro x y l r k
    have u : x ≠ a := by intro h;subst x;exact p.2 _ r k
    rw [put,put,if_neg u]
    split
    · exact (z x l u).2
    · rename_i e;exact d.order x y ⟨l,u⟩ ⟨r,e⟩ k

theorem trim (w : Roster A) (d : Word R A U f) (s : U a)
    (v : f a=(↑(card A U):Int)-1) :
    Word R A (drop U a) (snip (drop U a) f) := by
  have c := card_drop w s
  constructor
  · intro x h;rw [snip,if_neg h]
  · intro x h
    rw [snip,if_pos h]
    have q := d.inRange x h.1
    have r : f x ≠ f a := fun b => h.2 (d.inject x a h.1 s b)
    omega
  · intro x y l r e
    rw [snip,snip,if_pos l,if_pos r] at e
    exact d.inject x y l.1 r.1 e
  · intro k u b
    obtain ⟨x,h,t⟩ := d.onto k u (by omega)
    have g : drop U a x := ⟨h,by intro j;subst x;omega⟩
    exact ⟨x,g,by rw [snip,if_pos g,t]⟩
  · intro x y l r h
    rw [snip,snip,if_pos l,if_pos r]
    exact d.order x y l.1 r.1 h

theorem last_peak (d : Word R A U f) (s : U a) (v : f a=(↑(card A U):Int)-1) :
    Peak R U a := by
  refine ⟨s,?_⟩
  intro y u b
  have := d.order a y s u b
  have := d.inRange y u
  omega

theorem exists_word (o : Strict R) (w : Roster A) (d : Below R U) :
    ∃ f, Word R A U f := by
  suffices ∀ m : Nat, ∀ S, card A S=m → Below R S → ∃ f, Word R A S f from this _ _ rfl d
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
    intro S t h
    by_cases v : ∃ x, S x
    · obtain ⟨x,s⟩ := v
      obtain ⟨a,p,_⟩ := pick_peak (H:=fun _ => False) (U:=S) o w
        (by intro i j k;contradiction) ⟨x,s,fun z => z⟩
      have := card_drop w p.1
      obtain ⟨f,b⟩ := ih (card A (drop S a)) (by omega) _ rfl (below_drop h p)
      exact ⟨_,extend_one w p b⟩
    · exact ⟨_,blank R A v⟩

theorem enlarge (o : Strict R) (w : Roster A) (d : Below R U)
    (e : Below R H) (s : Sub H U) (h : Word R A H f) :
    ∃ g, Word R A U g ∧ (∀ x, H x → g x=f x) := by
  suffices ∀ m : Nat, ∀ S, card A S=m → Below R S → Sub H S →
      ∃ g, Word R A S g ∧ (∀ x, H x → g x=f x) from this _ _ rfl d s
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
    intro S t r b
    by_cases z : ∃ a, S a ∧ ¬H a
    · obtain ⟨a,p,k⟩ := pick_peak o w e z
      have := card_drop w p.1
      obtain ⟨g,u,v⟩ := ih (card A (drop S a)) (by omega) _ rfl (below_drop r p) (sub_drop b k)
      refine ⟨_,extend_one w p u,?_⟩
      intro x hx
      rw [put,if_neg ((sub_drop b k x hx).2),v _ hx]
    have y : S=H := by
      funext a;apply propext
      exact ⟨fun v => by by_cases j : H a;exact j;exact False.elim (z ⟨a,v,j⟩),b a⟩
    rw [y]
    exact ⟨f,h,fun _ _ => rfl⟩

#print axioms Insertion.Ideals.enlarge
end Insertion.Ideals
