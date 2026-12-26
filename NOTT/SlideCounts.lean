import NOTT.LeftMove
set_option backward.isDefEq.respectTransparency false
/- Use integer slots with an exclusive upper endpoint. Every admissible
   displacement of an adjacent label gives a distinct extension. -/
namespace Insertion.Cuts
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α} {U V H J : α → Prop}
variable {x y a b : α} {K : Nat} {L : List (α → Int)}

open Ranked (rev)
variable {D : α → Prop} {E F G T : Weight α}

open Ranked (dual)

open Rank.One (Rest shift unshift remove)
variable {f g : α → Int} {t s j : Int}


theorem ready_floor (l : Listing R (↑K) f) (e : Ideals.Sub (preds R a) (past x f)) :
    bottom R f a ≤ f x := by
  rcases (lower_full l a).hit with z|⟨b,u,t⟩
  · rw [z];exact (l.bound x).1
  have s : f b<f x := e _ u
  omega

theorem at_pivot (l : Listing R (↑K) f) (x : α) :
    Ideals.Sub (preds R x) (past x f) := fun _ v => l.respects v

theorem order_count (L : List (α → Int)) (x y : α) :
    countIf L (fun f => f y<f x)=(Law.ofPair L x y).P := by
  simp only [countIf,Law.P,Law.tail,Law.ofPair,mapped]
  apply equal;intro f _;rw [One.V];split <;> split <;> omega

theorem next_count (L : List (α → Int)) (x y : α) :
    countIf L (fun f => f y=f x+1)=atoms L x y 1 := by
  simp only [countIf,atoms,One.atom,One.V]
  apply equal;intro f _;split <;> split <;> omega

theorem once_slide (w : World R A K L) (n : b≠a) (P Q : (α → Int) → Prop)
    (k : Int) (whereTo : (α → Int) → Int)
    (ok : ∀ f, Listing R (↑K) f → P f → f a-erased a b f=k ∧
      bottom R f a ≤ whereTo f ∧ whereTo f≤f a ∧ Q (slide a f (whereTo f))) :
    countIf L P ≤ countIf L Q := by
  have u := inject_count w.lists.unique P Q whereTo (fun f => whereTo f+1) (slide a)
    (by intro i _ _;dsimp -failIfUnchanged;omega)
    (by
      intro f h p t l v
      dsimp -failIfUnchanged only at v
      have d := (w.lists.exactList _).mp h
      obtain ⟨_,q,b,e⟩ := ok f d p
      have z : t=whereTo f := by omega
      subst t
      exact ⟨(w.lists.exactList _).mpr (can_slide w.strict d q b),e⟩)
    (by
      intro f h p g q r t s e
      have u := (w.lists.exactList _).mp h
      have v := (w.lists.exactList _).mp q
      exact slide_inj u v n ((ok f u p).1.trans (ok g v r).1.symm) e)
  simpa [countIf,show ∀ z:Int, z+1-z=1 by intro z;omega] using u

theorem many_slides (w : World R A K L) (n : b≠a)
    (x y : α) (k : Int) (z : ∀ f : α → Int, f y=f x+1 →
      f a-erased a b f=k ∧ f x≤f a ∧ f x≤erased a b f) :
    collect L x y (preds R a) (fun f => gap R x a f*next x y f) ≤ (Law.ofPair L b a).P := by
  let P := fun f => selected x y (preds R a) f ∧ f y=f x+1
  have u := inject_count w.lists.unique P (fun f => f a<f b)
    (fun f => bottom R f a) (fun f => f x+1) (slide a)
    (by
      intro f h p
      dsimp -failIfUnchanged only
      have t := ready_floor ((w.lists.exactList _).mp h) (x:=x) (a:=a) p.1.2
      omega)
    (by
      intro f h p t l v
      dsimp -failIfUnchanged only at v
      obtain ⟨_,j,q⟩ := z f p.2
      refine ⟨(w.lists.exactList _).mpr (can_slide w.strict ((w.lists.exactList _).mp h)
        l (by omega)),?_⟩
      dsimp -failIfUnchanged only
      rw [moved,unmoved n,shift,flag,if_pos (by omega : t≤erased a b f)]
      omega)
    (by
      intro f h p g q r t s e
      exact slide_inj ((w.lists.exactList _).mp h) ((w.lists.exactList _).mp q)
        n ((z f p.2).1.trans (z g r.2).1.symm) e)
  rw [order_count] at u
  refine Int.le_trans ?_ u
  apply Finite.mono
  intro f _
  by_cases a1 : selected x y (preds R a) f <;> by_cases b1 : f y=f x+1 <;>
    simp [P,a1,b1,gap,next]

theorem mixed_later (w : World R A K L) (ne : x≠y) :
    collect L x y (preds R y) (fun f => gap R x y f*next x y f) ≤ (Law.ofPair L x y).P := by
  apply many_slides w ne x y 1
  intro f e
  simp only [erased,unshift,flag,if_neg (by omega : ¬f y<f x)]
  omega

theorem mixed_first (w : World R A K L) (ne : x≠y) :
    collect L y x (preds R y) (fun f => gap R y y f*next y x f) ≤ (Law.ofPair L x y).P := by
  apply many_slides w ne y x 0
  intro f e
  simp only [erased,unshift,flag,if_pos (by omega : f y<f x)]
  omega

theorem bucket (w : World R A K L) (ne : x≠y) (j : Int) :
    countIf L (fun f => selected x y (preds R y) f ∧ f y-f x=j) ≤ atoms L x y 1 := by
  rw [←next_count]
  apply once_slide w ne _ _ j (fun f => f x+1)
  intro f l r
  have u := ready_floor l (x:=x) (a:=y) r.1.2
  have m := r.1.1
  have v := r.2
  rw [moved,unmoved ne]
  simp only [erased,unshift,shift,flag,if_neg (by omega : ¬f y<f x)]
  split <;> omega

#print axioms Insertion.Cuts.mixed_first
#print axioms Insertion.Cuts.mixed_later
#print axioms Insertion.Cuts.bucket
end
end Insertion.Cuts
