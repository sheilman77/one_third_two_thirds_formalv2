import NOTT.IdealEnum

namespace Insertion.Ideals
open Rank Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {U V H : α → Prop} {a b t : α}

variable {K : Nat} {L : List (α → Int)}

noncomputable def finish (A : List α) (H : α → Prop) (f : α → Int) (x : α) : Int :=
  if H x ∧ f x=(↑(card A H):Int)-1 then 1 else 0

theorem end_test {f : α → Int} :
    finish A H f a=1 ↔ H a ∧ f a=(↑(card A H):Int)-1 := by
  unfold finish;split <;> simp_all

theorem one {f : α → Int} (w : Roster A) (d : Word R A H f) (s : ∃ x, H x) :
    tally A (finish A H f) = 1 := by
  obtain ⟨x,v⟩ := s
  have c := card_drop w v
  obtain ⟨a,h,u⟩ := d.onto ((↑(card A H):Int)-1) (by omega) (by omega)
  have e : finish A H f=(fun y => if y=a then 1 else 0) := by
    funext y
    by_cases t : y=a
    · subst y;simp [finish,h,u]
    have n : ¬(H y ∧ f y=(↑(card A H):Int)-1) := by
      rintro ⟨r,b⟩
      exact t (d.inject y a r h (b.trans u.symm))
    rw [finish,if_neg n,if_neg t]
  rw [e,pick w.unique,if_pos (w.covers a)]

namespace World
variable (w : World R A K L)
include w

theorem fiber (d : Below R H) (p : Peak R H a) :
    let B := (pages R A L (drop H a)).map (put A H a)
    B.Nodup ∧ (∀ f, f ∈ B ↔ f ∈ pages R A L H ∧ finish A H f a = 1) := by
  have b := w.book (below_drop d p)
  constructor
  · apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ b.unique
    intro f g hf hg n e
    apply n;funext x
    by_cases q : x=a
    · subst x
      have t : ¬drop H a a := fun r => r.2 rfl
      rw [((b.lists _).mp hf).off _ t,((b.lists _).mp hg).off _ t]
    have t := congrFun e x
    rwa [put,put,if_neg q,if_neg q] at t
  · intro f
    rw [List.mem_map,(w.book d).lists,end_test]
    constructor
    · rintro ⟨g,h,rfl⟩
      exact ⟨extend_one w.roster p ((b.lists _).mp h),p.1,by rw [put,if_pos rfl]⟩
    · rintro ⟨g,u,l⟩
      refine ⟨_,(b.lists _).mpr (trim w.roster g u l),?_⟩
      funext x
      by_cases q : x=a
      · subst x;rw [put,if_pos rfl,l]
      rw [put,if_neg q,snip]
      split
      · rfl
      · rename_i n;exact (g.off x (fun r => n ⟨r,q⟩)).symm

theorem count_last (d : Below R H) (a : α) :
    tally (pages R A L H) (fun f => finish A H f a) = part (number R A L) R H a := by
  by_cases p : Peak R H a
  · obtain ⟨v,b⟩ := w.fiber d p
    have e := Finite.slice (fun f => finish A H f a) 1 (fun _ => 1)
      (w.book d).unique v b
    rw [const,List.length_map,Int.mul_one] at e
    rw [active p,number]
    apply Eq.trans _ e
    apply equal;intro f _
    unfold finish
    by_cases t : H a ∧ f a=(↑(card A H):Int)-1 <;> simp [t]
  rw [part,if_neg p]
  apply Eq.trans _ (Finite.zero (pages R A L H))
  apply equal
  intro f hf
  apply if_neg
  intro g
  exact p (last_peak (((w.book d).lists _).mp hf) g.1 g.2)

theorem counter : Counter R A (number R A L) := by
  refine ⟨w.strict,w.roster,fun {_} t => w.pos t,?_⟩
  intro S d u
  have h : tally (pages R A L S) (fun f => tally A (finish A S f)) =
      tally (pages R A L S) (fun _ => 1) := by
    apply equal
    intro f hf
    exact one w.roster (((w.book d).lists _).mp hf) u
  rw [swap,const,Int.mul_one] at h
  apply Eq.trans _ h
  apply equal
  intro x _
  exact (w.count_last d x).symm

#print axioms Insertion.Ideals.World.count_last
#print axioms Insertion.Ideals.World.counter
end World
end Insertion.Ideals
