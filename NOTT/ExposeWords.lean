import NOTT.ExposeSquare
import NOTT.IdealScale

namespace Insertion.Ideals
open Rank Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {U V H : α → Prop} {a b t : α}

variable {K : Nat} {L : List (α → Int)}

variable {f : α → Int}

noncomputable def time (R : α → α → Prop) (A : List α) (H : α → Prop)
    (a : α) (f : α → Int) := (↑(card A H):Int)+1-bottom R f a

noncomputable def times (R : α → α → Prop) (A : List α) (L : List (α → Int))
    (a : α) (H : α → Prop) := tally (pages R A L H) (time R A H a)

theorem lower_word (t : Word R A H f) (a : α) :
    Lower R id f a (bottom R f a) ∧ bottom R f a ≤ ↑(card A H) := by
  let P := fun l => ∀ i, R i a → f i < l
  have b : P (↑(card A H):Int) := by
    intro i _
    by_cases s : H i
    · exact (t.inRange _ s).2
    rw [t.off _ s];omega
  obtain ⟨l,p,u,v,h⟩ := least P (Int.ofNat_nonneg _) b
  have r : Lower R id f a l := by
    refine ⟨u,p,?_⟩
    rcases h with h|h
    · exact Or.inl h
    unfold P at h
    obtain ⟨i,g⟩ := Classical.not_forall.mp h
    have a1 : R i a := Classical.byContradiction (fun z => g (fun q => False.elim (z q)))
    have a2 : ¬f i < l-1 := fun c => g (fun _ => c)
    have := p i a1
    exact Or.inr ⟨i,a1,by omega⟩
  rw [r.eq];exact ⟨r,v⟩

theorem time_at_last (w : Roster A) (p : Peak R H t)
    (d : Word R A (drop H t) f) (a : α) :
    time R A H a (put A H t f)-1 =
      if R t a then 0 else time R A (drop H t) a f := by
  have c := card_drop w p.1
  have y := lower_word (extend_one w p d) a
  have v := (lower_word d a).1
  unfold time
  split
  · rename_i h
    have e := y.1.bounds t h
    rw [put,if_pos rfl] at e
    omega
  · rename_i h
    have b : ∀ i, R i a → put A H t f i=f i := by
      intro i g;exact if_neg (by intro z;subst i;contradiction)
    have k : Lower R id (put A H t f) a (bottom R f a) := by
      refine ⟨v.floor,?_,?_⟩
      · intro i r;rw [b i r];exact v.bounds i r
      rcases v.hit with e|⟨i,r,g⟩
      · exact Or.inl e
      · exact Or.inr ⟨i,r,by rw [b i r,g]⟩
    rw [k.eq];omega

noncomputable def extra (R : α → α → Prop) (A : List α) (H : α → Prop)
    (a : α) (f : α → Int) (t : α) :=
  if finish A H f t=1 then time R A H a f-1 else 0

theorem sum_extra (w : Roster A) (d : Word R A H f) (a : α) :
    time R A H a f = 1+tally A (extra R A H a f) := by
  by_cases s : ∃ x, H x
  · have e : tally A (extra R A H a f) =
        tally A (fun t => (time R A H a f-1)*finish A H f t) := by
      apply equal;intro t _
      unfold extra finish;split <;> simp
    rw [e,scale,one w d s,Int.mul_one];omega
  have h : ∀ t, ¬H t := fun t y => s ⟨t,y⟩
  have t : tally A (extra R A H a f)=0 := by
    apply Eq.trans _ (zero A)
    exact equal (by intro i _;simp [extra,finish,h i])
  have q := card_eq A H
  simp only [h,if_false,Finite.zero] at q
  have u := lower_word d a
  have v := u.1.floor
  unfold time;omega

namespace World
variable (w : World R A K L)
include w

theorem extra_step (e : Below R H) (a t : α) :
    tally (pages R A L H) (fun f => extra R A H a f t) =
      step R (times R A L a) a H t := by
  by_cases p : Peak R H t
  · obtain ⟨v,b⟩ := w.fiber e p
    have k := Finite.slice (fun f => finish A H f t) 1 (fun f => time R A H a f-1)
      (w.book e).unique v b
    have z : tally (pages R A L H) (fun f => extra R A H a f t) =
        tally ((pages R A L (drop H t)).map (put A H t)) (fun f => time R A H a f-1) := by
      apply Eq.trans _ k
      apply equal;intro f _
      by_cases q : finish A H f t=1 <;> simp [extra,q]
    rw [z,mapped,step]
    have m := w.book (below_drop e p)
    by_cases u : R t a
    · rw [if_neg (fun s => s.2 u)]
      apply Eq.trans _ (zero (pages R A L (drop H t)))
      apply equal;intro f hf
      rw [time_at_last w.roster p ((m.lists _).mp hf),if_pos u]
    rw [if_pos ⟨p,u⟩,times]
    apply equal;intro f hf
    rw [time_at_last w.roster p ((m.lists _).mp hf),if_neg u]
  · rw [step,if_neg (fun u => p u.1)]
    apply Eq.trans _ (zero (pages R A L H))
    apply equal;intro f hf
    have u : finish A H f t ≠ 1 := by
      intro g
      obtain ⟨r,q⟩ := end_test.mp g
      exact p (last_peak (((w.book e).lists _).mp hf) r q)
    exact if_neg u

theorem exposure (a : α) : Exposure R A a (number R A L) (times R A L a) := by
  refine ⟨w.counter,?_,?_⟩
  · intro H h
    apply Finite.positive
    intro f hf
    have := (lower_word (((w.book h).lists _).mp hf) a).2
    unfold time;omega
  · intro H h
    have t : times R A L a H = tally (pages R A L H)
        (fun f => 1+tally A (extra R A H a f)) :=
      equal (fun f hf => sum_extra w.roster (((w.book h).lists _).mp hf) a)
    rw [t,plus,const,Int.mul_one,swap _ A (extra R A H a),number]
    congr 1
    apply equal
    exact fun i _ => w.extra_step h a i

#print axioms Insertion.Ideals.World.exposure
end World
end Insertion.Ideals
