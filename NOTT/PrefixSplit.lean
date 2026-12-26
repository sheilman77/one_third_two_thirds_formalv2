import NOTT.Exterior

/- The suffix is stored in reverse ranks on the residual set. The
   following bijection is valid even at an empty or full prefix. -/
namespace Insertion.Ideals
open Rank Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {U V H : α → Prop} {a b t : α}

variable {K : Nat} {L : List (α → Int)}

open Ranked
variable {g : Nat → α} {i : Nat} {D : α → Prop}

variable {e f u : α → Int}

def rest (H : α → Prop) := fun x => ¬H x

theorem rest_below (d : Below R H) : Below (rev R) (rest H) :=
  fun _ _ q r p => q (d _ _ p r)

theorem rest_card (s : A.length=K) :
    (↑(card A H):Int)+↑(card A (rest H))=↑K := by
  rw [card_eq,card_eq,←plus,←s,←Int.mul_one (↑A.length:Int),←const]
  apply equal;intro x _
  by_cases v : H x <;> simp [rest,v]

noncomputable def join (K : Nat) (H : α → Prop) (e u : α → Int) (x : α) :=
  if H x then e x else ↑K-1-u x

theorem joined (s : A.length=K) (d : Below R H) (v : Word R A H e)
    (l : Word (rev R) A (rest H) u) :
    Listing R (↑K) (join K H e u) ∧ snip H (join K H e u) = e := by
  have r := rest_card (H:=H) s
  have t : ∀ x, ¬H x → ↑(card A H) ≤ (↑K:Int)-1-u x ∧ (↑K:Int)-1-u x < ↑K :=
    fun x h => by have := l.inRange x h;omega
  refine ⟨⟨Int.ofNat_nonneg _,?_,?_,?_,?_⟩,?_⟩
  · intro x
    unfold join;split
    · rename_i h;have := v.inRange _ h;omega
    · rename_i h;have := t _ h;omega
  · intro x y g
    unfold join at g
    split at g <;> split at g
    · exact v.inject _ _ (by assumption) (by assumption) g
    · rename_i h k;have := v.inRange _ h;have := t _ k;omega
    · rename_i h k;have := t _ h;have := v.inRange _ k;omega
    · rename_i h k;exact l.inject x y h k (by omega)
  · intro k a b
    by_cases y : k<↑(card A H)
    · obtain ⟨x,h,c⟩ := v.onto k a y
      exact ⟨x,by rw [join,if_pos h,c]⟩
    obtain ⟨x,h,c⟩ := l.onto (↑K-1-k) (by omega) (by omega)
    exact ⟨x,by rw [join,if_neg h,c];omega⟩
  · intro x y h
    unfold join
    split <;> split
    · exact v.order _ _ (by assumption) (by assumption) h
    · rename_i hx hy;have := v.inRange _ hx;have := t _ hy;omega
    · rename_i hx hy;exact False.elim (hx (d _ _ hy h))
    · rename_i hx hy;have := l.order y x hy hx h;omega
  · funext x
    by_cases q : H x
    · rw [snip,if_pos q,join,if_pos q]
    rw [snip,if_neg q,v.off _ q]

theorem restriction (s : A.length=K) (v : Listing R (↑K) f)
    (t : ∀ x, H x ↔ f x < ↑(card A H)) : Word R A H (snip H f) := by
  have c := rest_card (H:=H) s
  constructor
  · intro x h;rw [snip,if_neg h]
  · intro x h;rw [snip,if_pos h];exact ⟨(v.bound x).1,(t x).mp h⟩
  · intro x y a b q
    rw [snip,snip,if_pos a,if_pos b] at q
    exact v.unique q
  · intro k a b
    obtain ⟨x,p⟩ := v.full k a (by omega)
    have h := (t x).mpr (by omega)
    exact ⟨x,h,by rw [snip,if_pos h,p]⟩
  · intro x y a b q;rw [snip,snip,if_pos a,if_pos b];exact v.respects q

theorem at_front (v : Word R A H e) (d : Listing R (↑K) f) (b : snip H f=e) (x : α) :
    H x ↔ f x < ↑(card A H) := by
  constructor
  · intro h
    have q := congrFun b x
    rw [snip,if_pos h] at q
    rw [q];exact (v.inRange _ h).2
  · intro r
    obtain ⟨y,q,l⟩ := v.onto (f x) (d.bound x).1 r
    have t := congrFun b y
    rw [snip,if_pos q] at t
    rw [←d.unique (t.trans l)];exact q

theorem split_off (s : A.length=K) (v : Word R A H e) (d : Listing R (↑K) f)
    (b : snip H f=e) : ∃ u, Word (rev R) A (rest H) u ∧ join K H e u=f := by
  have c := rest_card (H:=H) s
  have t : ∀ x, rest H x ↔ Ranked.turn K f x < ↑(card A (rest H)) := by
    intro x;unfold rest at c ⊢;unfold Ranked.turn
    rw [at_front v d b x];omega
  refine ⟨_,restriction s (Ranked.listing d) t,?_⟩
  funext x
  by_cases q : H x
  · rw [join,if_pos q,←b,snip,if_pos q]
  rw [join,if_neg q,snip,if_pos (show rest H x from q),Ranked.turn];omega

namespace World
variable (w : World R A K L)
include w

theorem starts (d : Below R H) (v : Word R A H e) :
    let B := (pages (rev R) A (dual K L) (rest H)).map (join K H e)
    B.Nodup ∧ (∀ f, f ∈ B ↔ f ∈ L ∧ snip H f=e) := by
  have m := w.dual_world.book (rest_below d)
  constructor
  · apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ m.unique
    intro u z hu hz n q
    apply n;funext x
    by_cases t : H x
    · have p : ¬rest H x := fun r => r t
      rw [((m.lists _).mp hu).off _ p,((m.lists _).mp hz).off _ p]
    have b := congrFun q x
    rw [join,join,if_neg t,if_neg t] at b;omega
  · intro f
    rw [List.mem_map,w.lists.exactList]
    constructor
    · rintro ⟨u,k,rfl⟩;exact joined w.size d v ((m.lists _).mp k)
    · rintro ⟨p,q⟩
      obtain ⟨u,b,l⟩ := split_off w.size v p q
      exact ⟨u,(m.lists _).mpr b,l⟩

theorem specified (d : Below R H) (v : Word R A H e) :
    tally L (fun f => if snip H f=e then 1 else 0) = remaining R A K L (rest H) := by
  obtain ⟨q,t⟩ := w.starts d v
  have b := Finite.slice (snip H) e (fun _ => 1) w.lists.unique q t
  rw [const,List.length_map,Int.mul_one] at b
  exact b

#print axioms Insertion.Ideals.World.specified
end World
end Insertion.Ideals
