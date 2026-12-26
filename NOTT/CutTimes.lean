import NOTT.StopSet
set_option backward.isDefEq.respectTransparency false
/- Times on the two sides of a cut. A page assigns -1 to labels not
   present. On the reversed right the one-based position of y is
   exactly the size of the page minus the reversed position. -/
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

def rankTime (A : List α) (H : α → Prop) (a : α) (f : α → Int) :=
  (↑(card A H):Int)-f a

def ranks (R : α → α → Prop) (A : List α) (L : List (α → Int)) (a : α) (H : α → Prop) :=
  tally (pages R A L H) (rankTime A H a)

def excess (A : List α) (H : α → Prop) (a : α) (f : α → Int) (t : α) :=
  if finish A H f t=1 then rankTime A H a f-1 else 0

theorem rank_excess (w : Roster A) {f : α → Int} (d : Word R A H f) (a : α) :
    rankTime A H a f = 1+tally A (excess A H a f) := by
  by_cases s : ∃ x, H x
  · have e : tally A (excess A H a f) =
        tally A (fun t => (rankTime A H a f-1)*finish A H f t) := by
      apply equal;intro t _
      unfold excess finish;split <;> simp
    rw [e,scale,one w d s,Int.mul_one];omega
  have h : ∀ t, ¬H t := fun t y => s ⟨t,y⟩
  have t : tally A (excess A H a f)=0 := by
    apply Eq.trans _ (zero A)
    exact equal (by intro i _;simp [excess,finish,h i])
  have q := card_eq A H
  simp only [h,if_false,Finite.zero] at q
  rw [t,rankTime,d.off _ (h a)];omega

variable (w : World R A K L)
include w
theorem rank_step (e : Below R H) (a t : α) :
    tally (pages R A L H) (fun f => excess A H a f t) =
      draw R (ranks R A L a) (fun x => x=a) H t := by
  by_cases p : Peak R H t
  · obtain ⟨v,b⟩ := w.fiber e p
    have k := Finite.slice (fun f => finish A H f t) 1 (fun f => rankTime A H a f-1)
      (w.book e).unique v b
    have z : tally (pages R A L H) (fun f => excess A H a f t) =
        tally ((pages R A L (drop H t)).map (Ideals.put A H t)) (fun f => rankTime A H a f-1) := by
      apply Eq.trans _ k
      apply equal;intro f _
      by_cases q : finish A H f t=1 <;> simp [excess,q]
    rw [z,mapped,draw]
    have c := card_drop w.roster p.1
    by_cases u : t=a
    · subst t
      rw [if_neg (fun s => s.2 rfl)]
      apply Eq.trans _ (zero (pages R A L (drop H a)))
      apply equal;intro f _
      rw [rankTime,Ideals.put,if_pos rfl];omega
    rw [if_pos ⟨p,u⟩,ranks]
    apply equal;intro f _
    rw [rankTime,Ideals.put,if_neg (Ne.symm u),rankTime];omega
  rw [draw,if_neg (fun u => p u.1)]
  apply Eq.trans _ (zero (pages R A L H))
  apply equal;intro f hf
  have u : finish A H f t ≠ 1 := by
    intro g
    obtain ⟨r,q⟩ := end_test.mp g
    exact p (last_peak (((w.book e).lists _).mp hf) r q)
  exact if_neg u

theorem rank_stop (a : α) :
    Stop R A (fun t => t=a) (number R A L) (ranks R A L a) := by
  refine ⟨w.counter,?_,?_⟩
  · intro H h
    apply Finite.positive
    intro f hf
    have q := ((w.book h).lists _).mp hf
    rw [rankTime]
    by_cases s : H a
    · have := q.inRange _ s;omega
    rw [q.off _ s];omega
  intro H h
  have t : ranks R A L a H = tally (pages R A L H)
      (fun f => 1+tally A (excess A H a f)) :=
    equal (fun f hf => rank_excess w.roster (((w.book h).lists _).mp hf) a)
  rw [t,plus,const,Int.mul_one,swap _ A (excess A H a),number]
  congr 1
  apply equal
  exact fun i _ => rank_step w h a i

theorem pred_stop (a : α) :
    Stop R A (preds R a) (number R A L) (Ideals.times R A L a) :=
  ⟨w.counter,(w.exposure a).nnTime,(w.exposure a).recurs⟩

theorem left_time (a : α) :
    Timed R (preds R a) (number R A L) (Ideals.times R A L a) := (pred_stop w a).timed

theorem right_time (a : α) :
    Timed (rev R) (fun t => t=a) (remaining R A K L) (ranks (rev R) A (Ranked.dual K L) a) :=
  (rank_stop w.dual_world a).timed

#print axioms Insertion.Cuts.left_time
#print axioms Insertion.Cuts.right_time
end
end Insertion.Cuts
