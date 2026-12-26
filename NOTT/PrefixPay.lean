import NOTT.PrefixCount
import NOTT.Shortfall

namespace Insertion.Prefix
open Rank Rank.One Finite
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 30000

variable {α : Type} {R : α → α → Prop} {K : Nat} {L : List (α → Int)}
variable {a b : α} {i : Nat} {m : Int} {Q : (α → Prop) → α → Int}

def charge (Q : (α → Prop) → α → Int) (a : α) (v : Int) (f : α → Int) (i : Nat) :=
  min v (Q (cut f i) a)

def moving (Q : (α → Prop) → α → Int) (a : α) (f : α → Int) (i : Nat) : Int :=
  if 0 < Q (cut f i) a then 1 else 0

def halt (Q : (α → Prop) → α → Int) (a b : α) (f : α → Int) (i : Nat) :=
  if f b ≤ ↑i then 0 else moving Q a f i

def contained (a : α) (f : α → Int) (i : Nat) : Int := if f a ≤ ↑i then 1 else 0

theorem length_bounds (o : Strict R) {f : α → Int} (d : Listing R (↑K) f) (a : α) :
    f a < first R (↑K) f a ∧ first R (↑K) f a ≤ ↑K := by
  let X := window o (ι:=id) d a
  rw [first,X.upper.eq]
  have t := X.upper.ceiling
  have s := d.bound a
  rcases X.upper.hit with u|⟨b,g,w⟩
  · omega
  · have v : f a < f b := d.respects g
    omega

theorem hits (s : Enumerates R (↑K) L) (a : α) :
    count L K (contained a) = ↑L.length*↑K-mean L a := by
  rw [←const,mean,←minus]
  apply equal
  intro f hf
  have v := ((s.exactList _).mp hf).bound a
  apply Eq.trans _ (Eq.trans (band_count (K:=K) v.1 (Int.le_refl _))
    (show pos (↑K-f a) = ↑K-f a by unfold pos;omega))
  apply equal;intro i hi
  have := List.mem_range.mp hi
  unfold contained band
  split <;> split <;> omega

theorem first_mean (o : Strict R) (s : Enumerates R (↑K) L) (a : α) :
    W R L a = tally L (fun f => first R (↑K) f a-f a) := by
  have h : Enumerates R (↑K-1+1) L := by rw [Int.sub_add_cancel];exact s
  have q := Flow.reverse_wait o h a id
  rwa [Int.sub_add_cancel] at q

theorem active_span (o : Strict R) (s : Enumerates R (↑K) L)
    (h : Uniform L K m Q) (u : 0 < m) (a : α) :
    count L K (moving Q a) ≤ W R L a := by
  rw [first_mean o s]
  apply Finite.mono
  intro f hf
  have d := (s.exactList _).mp hf
  have l := length_bounds o d a
  have v := band_count (K:=K) (d.bound a).1 l.2
  rw [show first R (↑K) f a-f a=pos (first R (↑K) f a-f a) by unfold pos;omega,←v]
  apply Finite.mono
  intro i hi
  unfold moving band
  split
  · rename_i z
    rw [if_pos (support h u o s hf (List.mem_range.mp hi) z)];omega
  · split <;> decide

theorem stopped_span (o : Strict R) (s : Enumerates R (↑K) L)
    (h : Uniform L K m Q) (u : 0 < m) (a b : α) :
    count L K (halt Q a b) ≤
      (Pair.data R (↑K) L a b).C + (mean L b-mean L a) := by
  simp only [Pair.data,Law.neg,Law.ofPair,mapped,V,mean]
  rw [←minus,←minus,←plus]
  apply Finite.mono
  intro f hf
  have d := (s.exactList _).mp hf
  have l := length_bounds o d a
  have v := band_count (K:=K) (d.bound a).1
    (show min (f b) (first R (↑K) f a) ≤ ↑K by omega)
  refine Int.le_trans (b:=tally (List.range K) (band (f a) (min (f b) (first R (↑K) f a)))) ?_ (by rw [v];unfold pos;omega)
  apply Finite.mono
  intro i hi
  unfold halt moving band
  by_cases z : 0 < Q (cut f i) a
  · have r := support h u o s hf (List.mem_range.mp hi) z
    rw [if_pos z];split <;> split <;> omega
  · rw [if_neg z];split <;> split <;> omega

theorem length_sum (s : Enumerates R (↑K) L) (a b : α) (j : Nat) :
    count L K (fun f => band (f a) (f b-↑j)) =
      (mean L b-mean L a)-↑j*↑L.length+(Law.ofPair L a b).short ↑j := by
  simp only [mean,Law.short,Law.ofPair,mapped,V]
  rw [Int.mul_comm (↑j),←const,←minus,←minus,←plus]
  apply equal
  intro f hf
  have d := (s.exactList _).mp hf
  have r := (d.bound b).2
  rw [band_count (K:=K) (d.bound a).1 (by omega)]
  unfold pos;omega

theorem payment (o : Strict R) (s : Enumerates R (↑K) L)
    (h : Uniform L K m Q) (u : 0 < m) (a b : α) (j : Nat) {v : Int} :
    count L K (charge Q a v) ≤ m*(Law.ofPair L a b).cdf ↑j +
      v*((mean L b-mean L a)-↑j*↑L.length+(Law.ofPair L a b).short ↑j) := by
  rw [←by_time s h,←length_sum s,←count_scale,←count_plus]
  apply count_mono
  intro f hf i hi
  unfold charge earlyB band
  split
  · rw [Int.one_mul]
    split <;> simp only [Int.mul_one,Int.mul_zero] <;> omega
  · rename_i d
    rw [Int.zero_mul,Int.zero_add]
    by_cases z : 0 < Q (cut f i) a
    · have l := support h u o s hf hi z
      rw [if_pos (by omega),Int.mul_one]
      omega
    · split <;> simp only [Int.mul_one,Int.mul_zero] <;> omega

#print axioms Insertion.Prefix.active_span
#print axioms Insertion.Prefix.stopped_span
#print axioms Insertion.Prefix.payment
end Insertion.Prefix
