import NOTT.PrefixFiber
set_option backward.isDefEq.respectTransparency false

namespace Insertion.Prefix
open Rank Rank.One Finite
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 30000

variable {α : Type} {R : α → α → Prop} {K : Nat} {L : List (α → Int)}
variable {a b : α} {i : Nat} {m : Int} {Q : (α → Prop) → α → Int}

def band (l r : Int) (i : Nat) : Int := if l ≤ ↑i ∧ ↑i < r then 1 else 0

theorem band_sum (l r : Int) (n : Nat) (u : 0 ≤ l) :
    tally (List.range n) (band l r) = pos (min r ↑n-l) := by
  induction n with
  | zero => simp only [List.range_zero,nil,Int.natCast_zero,pos];omega
  | succ n ih =>
    rw [List.range_succ,append,cons,nil,ih,Int.natCast_succ]
    unfold band pos
    split <;> omega

theorem band_count {l r : Int} (u : 0 ≤ l) (v : r ≤ ↑K) :
    tally (List.range K) (band l r) = pos (r-l) := by
  rw [band_sum l r K u,Int.min_eq_left v]

theorem each {f : α → Int} (d : Listing R (↑K) f) (a : α) (w : Nat → Int) :
    tally (List.range K) (fun i => w i*last a f i) = w (f a).toNat := by
  have h := d.bound a
  have r : (f a).toNat ∈ List.range K := List.mem_range.mpr (by omega)
  have z : tally (List.range K) (fun i => w i*last a f i) =
      tally (List.range K) (fun i => if i=(f a).toNat then w (f a).toNat else 0) := by
    apply equal
    intro i _
    unfold last
    by_cases e : i=(f a).toNat
    · rw [e,if_pos (by omega),if_pos rfl,Int.mul_one]
    rw [if_neg (by omega),if_neg e,Int.mul_zero]
  rw [z]
  have t := Finite.pick (List.nodup_range (n:=K)) (f a).toNat (w (f a).toNat)
  rw [if_pos r] at t
  apply Eq.trans _ t
  apply equal;intro i _
  by_cases e : i=(f a).toNat <;> simp [e]

theorem sum_prob (d : Enumerates R (↑K) L) (h : Uniform L K m Q) (a : α) :
    count L K (fun f i => Q (cut f i) a) = ↑L.length*m := by
  have t := conditional d.unique h a (fun _ _ => 1) (by intros;rfl)
  simp only [Int.one_mul] at t
  rw [t,Int.mul_comm (↑L.length)]
  have g : count L K (last a) = (L.length:Int) := by
    apply Eq.trans _ (show tally L (fun _ => 1)=↑L.length by rw [const,Int.mul_one])
    apply equal
    intro f hf
    simpa only [Int.one_mul] using each ((d.exactList _).mp hf) a (fun _ => 1)
  rw [g]

def earlyB (b : α) (j : Nat) (f : α → Int) (i : Nat) : Int :=
  if f b ≤ ↑i+↑j then 1 else 0

theorem by_time (d : Enumerates R (↑K) L) (h : Uniform L K m Q) (a b : α) (j : Nat) :
    count L K (fun f i => earlyB b j f i*Q (cut f i) a) =
      m*(Law.ofPair L a b).cdf ↑j := by
  have q : ∀ f g : α → Int, ∀ i, suffix i f=suffix i g →
      earlyB b j f i=earlyB b j g i := by
    intro f g i t
    have u := congrFun t b
    unfold suffix at u
    unfold earlyB
    split <;> split <;> omega
  rw [conditional d.unique h a (earlyB b j) q]
  simp only [Law.cdf,Law.ofPair,mapped,V,count]
  congr 1
  apply equal
  intro f hf
  have v := (d.exactList _).mp hf
  rw [each v a (earlyB b j f),earlyB,Int.toNat_of_nonneg (v.bound a).1]
  split <;> split <;> omega

theorem count_plus (L : List (α → Int)) (K : Nat) (u v : (α → Int) → Nat → Int) :
    count L K (fun f i => u f i+v f i) = count L K u + count L K v := by
  unfold count
  rw [←plus]
  apply equal;intro f _;exact plus _ (u f) (v f)

theorem count_scale (L : List (α → Int)) (K : Nat) (x : Int) (u : (α → Int) → Nat → Int) :
    count L K (fun f i => x*u f i) = x*count L K u := by
  unfold count
  rw [←scale]
  apply equal;intro f _;exact scale _ x (u f)

theorem count_mono {u v : (α → Int) → Nat → Int}
    (h : ∀ f ∈ L, ∀ i, i<K → u f i ≤ v f i) : count L K u ≤ count L K v := by
  apply Finite.mono
  intro f hf
  apply Finite.mono
  exact fun i hi => h f hf i (List.mem_range.mp hi)

#print axioms Insertion.Prefix.sum_prob
#print axioms Insertion.Prefix.by_time
end Insertion.Prefix
