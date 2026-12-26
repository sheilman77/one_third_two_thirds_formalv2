import NOTT.IdealUniform
import NOTT.PrefixConclusion

namespace Insertion.Ideals
open Rank Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {U V H : α → Prop} {a b t : α}

variable {K : Nat} {L : List (α → Int)}

open Prefix
variable {f g : α → Int} {i : Nat}

open ToLedger
variable {g' : Nat → α} {p : Int} {z : Ledger.Data}

def Covers (g : Nat → α) (K : Nat) := ∀ x, ∃ i, i<K ∧ g i=x

theorem back_mem (z : Ledger.Data) (g : Nat → α) {j : Nat} (h : j ≤ z.last) :
    ideal z g (back z g j) := ⟨j,h,rfl⟩

theorem below_ideal (c : Layout R K L g' p z) (s : Covers g' K) :
    Below R (ideal z g') := by
  intro x y v r
  obtain ⟨j,b,e⟩ := v
  obtain ⟨i,d,l⟩ := s x
  subst x;subst y
  have a := c.hyp.respects r
  have q : i ≤ z.last := by
    by_cases t : i ≤ z.last
    · exact t
    have u := c.sorted (z.last-j) i (by omega) d;omega
  exact ⟨z.last-i,by omega,by rw [Nat.sub_sub_self q]⟩

theorem below_inter (c : Layout R K L g' p z) (s : Covers g' K)
    (f : α → Int) (hf : f ∈ L) (i : Nat) : Below R (intersection z g' f i) := by
  intro x y e r
  exact ⟨below_ideal c s x y e.1 r,below_cut ((c.hyp.lists.exactList _).mp hf) i x y e.2 r⟩

namespace World
variable (w : World R A K L)
include w

theorem charge_total (c : Layout R K L g' p z) (d : Below R H) (u : Sub H (ideal z g')) :
    Ledger.total (fun j => prob R A L H (back z g' j)) z.last=tally A (prob R A L H) := by
  let B := (List.range (z.last+1)).map (back z g')
  have nd : B.Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ List.nodup_range
    intro j k hj hk n e
    have r := List.mem_range.mp hj
    have t := List.mem_range.mp hk
    by_cases b : j < k
    · have := c.ordered b (by omega)
      rw [e] at this;omega
    have := c.ordered (i:=k) (j:=j) (by omega) (by omega)
    rw [e] at this;omega
  have b : ∀ x, x ∈ B ↔ x ∈ A ∧ ideal z g' x=True := by
    intro x
    rw [List.mem_map]
    constructor
    · rintro ⟨i,h,rfl⟩
      exact ⟨w.roster.covers _,eq_true (back_mem _ _ (by have := List.mem_range.mp h;omega))⟩
    · rintro ⟨_,t⟩
      obtain ⟨i,h,v⟩ := of_eq_true t
      exact ⟨i,List.mem_range.mpr (by omega),v⟩
  have k := Finite.slice (ideal z g') True (prob R A L H) w.roster.unique nd b
  unfold B at k
  rw [mapped] at k
  rw [total_range,←k]
  apply equal
  intro x _
  split
  · rfl
  · rename_i q;exact (w.flag d (fun t => q (eq_true (u x t)))).symm

theorem probabilities (c : Layout R K L g' p z) (s : Covers g' K) :
    Probabilities K L g' z (m L) (prob R A L) := by
  have d := below_ideal c s
  constructor
  · exact w.uniform
  · exact fun j _ => w.positive d _
  · rw [w.charge_total c d (fun _ h => h)]
    exact w.norm d ⟨_,back_mem _ _ (Nat.zero_le _)⟩
  · intro f hf i _ j hj r
    exact w.monotone d (below_inter c s f hf i) (fun _ h => h.1) ⟨back_mem _ _ hj,r⟩
  · intro f hf i _ j hj
    have v := below_inter c s f hf i
    have e := below_cut ((w.lists.exactList _).mp hf) i
    by_cases q : Prefix.cut f i (back z g' j)
    · exact w.monotone e v (fun _ h => h.2) ⟨back_mem _ _ hj,q⟩
    rw [w.flag e q]
    exact w.positive v _
  · intro f hf i _
    have v := below_inter c s f hf i
    rw [w.charge_total c v (fun _ h => h.1)]
    exact w.pool v

theorem displacement (s : Covers g' K) (v : Record R K L g' p z (m L) (prob R A L)) :
    z.D ≤ 135600*z.N ∧ z.D < 136000*z.N ∧ z.W < 20250000*z.N :=
  v.displacement (w.probabilities v.layout s)

#print axioms Insertion.Ideals.World.probabilities
#print axioms Insertion.Ideals.World.displacement
end World
end Insertion.Ideals
