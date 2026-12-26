import NOTT.IdealLedger
import NOTT.Discrete

/- The ledger for the side with negative extreme displacement. -/
namespace Insertion.Ranked
open Rank Rank.One Ideals ToLedger
set_option autoImplicit false
set_option maxHeartbeats 10000000
set_option maxRecDepth 32000

variable {α : Type} {R : α → α → Prop} {K : Nat} {L : List (α → Int)}
variable {g : Nat → α} {r t i : Nat}

structure Profile (R : α → α → Prop) (K : Nat) (L : List (α → Int)) (g : Nat → α) : Prop where
  hyp : Hyp R (↑K) L
  many : 2 ≤ K
  cover : Covers g K
  sorted : ∀ i j, i < j → j < K → mean L (g i) < mean L (g j)

def error (L : List (α → Int)) (g : Nat → α) (i : Nat) :=
  mean L (g i)-↑i*↑L.length

def Side (K : Nat) (L : List (α → Int)) (g : Nat → α) (r : Nat) :=
  r < K ∧ ∀ i, i < K → error L g r ≤ error L g i ∧ error L g i ≤ -error L g r

theorem maximum (w : Nat → Int) (v : 0 < K) :
    ∃ t, t<K ∧ ∀ i, i<K → w i ≤ w t := by
  induction K with
  | zero => omega
  | succ k ih =>
    by_cases e : k=0
    · subst k;exact ⟨0,by omega,fun i u => by rw [show i=0 by omega];omega⟩
    obtain ⟨t,d,m⟩ := ih (by omega)
    by_cases q : w k ≤ w t
    · refine ⟨t,by omega,?_⟩
      intro i hi
      by_cases b : i=k
      · rw [b];exact q
      exact m i (by omega)
    refine ⟨k,by omega,?_⟩
    intro i hi
    by_cases b : i=k
    · rw [b];omega
    have := m i (by omega)
    omega

noncomputable def ledger (R : α → α → Prop) (L : List (α → Int))
    (g : Nat → α) (r t : Nat) : Ledger.Data where
  N := copies L*↑L.length
  D := -(100000*copies L*error L g r)
  W := ToLedger.unit (copies L)*W R L (g t)
  last := r
  T := fun j => if j ≤ r then ToLedger.unit (copies L)*(mean L (g r)-mean L (g (r-j)))
    else ToLedger.unit (copies L)*(mean L (g r)+↑L.length)
  U := fun j => if j ≤ r then ToLedger.unit (copies L)*W R L (g (r-j))
    else 1000000*(copies L*↑L.length)
  G := fun _ => 0
  L := fun _ => 0
  F := fun _ => 0
  C := fun _ => 0

def Limit (L : List (α → Int)) (g : Nat → α) (i : Nat) :=
  -1356*↑L.length ≤ 1000*error L g i ∧ 1000*error L g i ≤ 1356*↑L.length

def Bounds (R : α → α → Prop) (L : List (α → Int)) (g : Nat → α) (i : Nat) :=
  Limit L g i ∧ 4*W R L (g i)<81*↑L.length ∧ ↑L.length < 28*M R L (g i)

namespace Profile
variable (u : Profile R K L g)
include u

theorem roster : Roster ((List.range K).map g) := by
  constructor
  · apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ List.nodup_range
    intro i j hi hj n e
    have a := List.mem_range.mp hi
    have b := List.mem_range.mp hj
    by_cases v : i<j
    · have := u.sorted i j v b;rw [e] at this;omega
    have := u.sorted j i (by omega) a;rw [e] at this;omega
  · intro x
    obtain ⟨i,v,q⟩ := u.cover x
    exact List.mem_map.mpr ⟨i,List.mem_range.mpr v,q⟩

theorem world : World R ((List.range K).map g) K L :=
  ⟨u.hyp.strict,u.roster,by simp,u.hyp.lists⟩

theorem chosen (e : Side K L g r) :
    ∃ t, Layout R K L g (copies L) (ledger R L g r t) := by
  obtain ⟨k,d,z⟩ := maximum (fun i => W R L (g i)) (by have := u.many;omega : 0 < K)
  have c : 0 ≤ ToLedger.unit (copies L) := by have := copies_pos L;unfold ToLedger.unit;omega
  refine ⟨k,⟨u.hyp,u.many,e.1,copies_pos L,rfl,u.sorted,?_,?_,?_,⟨k,d,rfl⟩,?_,?_,?_,?_⟩⟩
  · intro i h
    have l := Int.mul_le_mul_of_nonneg_left (e.2 i h).1 c
    have a := Int.mul_le_mul_of_nonneg_left (e.2 i h).2 c
    change -10*(-(100000*copies L*error L g r)) ≤ ToLedger.unit (copies L)*error L g i ∧
      ToLedger.unit (copies L)*error L g i ≤ 10*(-(100000*copies L*error L g r))
    rw [show -10*(-(100000*copies L*error L g r))=ToLedger.unit (copies L)*error L g r by
      unfold ToLedger.unit;ipoly,
      show 10*(-(100000*copies L*error L g r))=ToLedger.unit (copies L)*(-error L g r) by
      unfold ToLedger.unit;ipoly]
    exact ⟨l,a⟩
  · change ToLedger.unit (copies L)*error L g r = -10*(-(100000*copies L*error L g r))
    unfold ToLedger.unit;ipoly
  · exact fun i h => Int.mul_le_mul_of_nonneg_left (z i h) c
  · intro j hj;exact if_pos hj
  · intro j hj;exact if_pos hj
  · exact if_neg (by omega : ¬r+1 ≤ r)
  · exact if_neg (by omega : ¬r+1 ≤ r)

theorem negative (e : Side K L g r) (v : i<K) : Bounds R L g i := by
  obtain ⟨t,h⟩ := u.chosen e
  have a := allocate h ((List.range K).map g)
  have d := a.bounds (u.world.probabilities a.layout u.cover) i v
  exact ⟨⟨d.1,d.2.1⟩,d.2.2⟩

#print axioms Insertion.Ranked.Profile.negative
end Profile
end Insertion.Ranked
