import NOTT.FlowMask
import NOTT.InitialRun
set_option backward.isDefEq.respectTransparency false

/- The multiplicity in an initial-run event is the number of listings
   of the initial ideal. Check this number by a last-letter recurrence. -/
namespace Insertion.Rows
open Rank Rank.One Finite Ideals Classical Tree Certificate
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 12000000
variable {d : List Nat} {r n i j k z : Nat}

structure Counts (d : List Nat) (e : Nat → Int) : Prop where
  empty : e 0=1
  step : ∀ z ∈ ideals d, z≠0 → e z=backSum d 0 z (fun a _ => e a)

theorem empty_number {α : Type} {R : α → α → Prop} {A : List α} {L : List (α → Int)}
    {U : α → Prop} (w : World R A k L) (q : ¬∃ x, U x) : number R A L U=1 := by
  have b := w.book (H:=U) (fun _ y h _ => False.elim (q ⟨y,h⟩))
  have t : ∀ f, f ∈ pages R A L U ↔ f ∈ [fun _ => (-1:Int)] := by
    intro f
    rw [List.mem_singleton,b.lists]
    exact ⟨fun h => funext (fun i => h.off i (fun u => q ⟨i,u⟩)),fun h => h ▸ blank R A q⟩
  have a := same_tally b.unique (by simp) t (fun _ => 1)
  rw [const,Finite.cons,Finite.nil] at a
  unfold number;omega

namespace Scene
variable (s : Scene d r) {e : Nat → Int}

theorem prefix_mult (c : Counts d e) (v : Quota s.R s.g d.length) :
    number s.R s.A s.L v.has=e (code v) := by
  suffices ∀ k (x : Quota s.R s.g d.length), card s.A x.has=k →
      number s.R s.A s.L x.has=e (code x) from this _ v rfl
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro x eq
    by_cases h : ∃ a, x.has a
    · have u : code x≠0 := by
        obtain ⟨a,t⟩ := h
        obtain ⟨j,q,rfl⟩ := x.named _ t
        have b := (membership x).mpr ⟨q,t⟩
        intro z
        simp [z] at b
      have v : code x ∈ ideals d := by
        have z := represented x
        rwa [s.shape] at z
      rw [c.step _ v u,←s.world.counter.last x.ideal h,backSum]
      rw [sum_digits s.prof s.room s.roster x _ (fun _ a => absent a)]
      apply equal
      intro i m
      obtain ⟨l,a⟩ := in_digits.mp m
      have b := can_pop s.prof s.room (Trace.empty s.R s.D) x l ((membership x).mp a).2
      rw [s.shape,empty_code] at b
      by_cases p : Peak s.R x.has (s.g i)
      · rw [active p,if_pos (b.mp ⟨p,fun h => h⟩),←flip s.prof s.room x p l]
        exact ih (card s.A (drop x.has (s.g i))) (by have := card_drop s.roster p.1;omega) (Trace.Model.pop x (s.g i) p) rfl
      rw [Ideals.part,if_neg p,if_neg (fun t => p (b.mpr t).1)]
    have a : code x=0 := zero_code.mpr (fun j _ t => h ⟨s.g j,t⟩)
    rw [a,c.empty,empty_number s.world h]

theorem run_eq (c : Counts d e) (m : z ∈ ideals d) :
    s.data (run z)=e z*s.stop z := by
  obtain ⟨x,rfl⟩ := s.decode m
  have t := s.world.event (s.ideal m) (s.known _)
  have b : number s.R s.A s.L (s.labels (code x))=e (code x) := by
    rw [labels,members_code]
    exact s.prefix_mult c x
  rw [b] at t
  exact t

#print axioms Insertion.Rows.Scene.run_eq
end Scene
end
end Insertion.Rows
