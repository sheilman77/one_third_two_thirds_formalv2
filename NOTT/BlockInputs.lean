import NOTT.BlockRules

namespace Insertion.Rank.Hyp
open One Finite
set_option autoImplicit false
set_option maxHeartbeats 7000000

theorem lower_wait {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)}
    (h : Hyp R N L) (x : α) (k : Nat) :
    2*(↑k+1)*↑L.length ≤ 2*W R L x+↑k*(↑k+1)*M R L x := by
  have ls : Enumerates R (N-1+1) L := by rw [Int.sub_add_cancel];exact h.lists
  obtain ⟨E,g⟩ := erased h.strict ls x
  have w := mean_wait h.strict ls g
  have u := mass h.strict ls g
  have v : 0 ≤ tally E (fun i => J x L i * J x L i-(2*↑k+1)*J x L i+↑k*(↑k+1)) := by
    apply Finite.positive
    intro i _
    let d := J x L i-↑k
    rw [show J x L i*J x L i-(2*↑k+1)*J x L i+↑k*(↑k+1)=d*(d-1) by unfold d;ipoly]
    by_cases a : 1 ≤ d
    · exact Int.mul_nonneg (by omega) (by omega)
    · have m := Int.mul_nonneg (show 0 ≤ -d by omega) (show 0 ≤ -(d-1) by omega)
      simpa only [Int.neg_mul,Int.mul_neg,Int.neg_neg] using m
  rw [Finite.plus _ (fun i => J x L i * J x L i-(2*↑k+1)*J x L i) (fun _ => ↑k*(↑k+1)),
      Finite.minus _ (fun i => J x L i * J x L i) (fun i => (2*↑k+1)*J x L i),
      Finite.scale _ _ (J x L),←card ls g,const,Int.mul_comm (↑E.length),←u] at v
  rw [show 2*((↑k:Int)+1)*↑L.length=(2*↑k+1)*↑L.length+↑L.length by ipoly]
  omega

end Insertion.Rank.Hyp

namespace Insertion.Tree
open Rank Rank.One Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 24000

variable {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)}
variable {n b i k : Nat} {f : Nat → α}

structure Range (R : α → α → Prop) (L : List (α → Int)) (f : Nat → α) (n b : Nat) : Prop where
  order : ∀ i j, i < j → j ≤ n → mean L (f j) < mean L (f i)
  low : ∀ i, i ≤ n → (L.length:Int) ≤ 28*M R L (f i)
  capacity : ∀ A, Flow.Antichain R A → (∀ x ∈ A, ∃ i, i ≤ n ∧ f i=x) →
    1000000*tally A (M R L) ≤ 964286*↑L.length-35714*(↑b*↑L.length)

def segment (f : Nat → α) (i : Nat) : Nat → List α
 | 0 => []
 | k+1 => f (i+k)::segment f i k

theorem segment_mem {x : α} : x ∈ segment f i k ↔
    ∃ j, i ≤ j ∧ j < i+k ∧ f j=x := by
  induction k with
  | zero =>
    rw [segment]
    constructor
    · simp
    · rintro ⟨j,g,u,_⟩;omega
  | succ k ih =>
    rw [segment,List.mem_cons,ih]
    constructor
    · rintro (rfl|⟨j,v,w,t⟩)
      · exact ⟨i+k,by omega,by omega,rfl⟩
      · exact ⟨j,v,by omega,t⟩
    · rintro ⟨j,v,w,t⟩
      by_cases a : j=i+k
      · left;rw [←a];exact t.symm
      · exact Or.inr ⟨j,v,by omega,t⟩

theorem sum_count (g : α → Int) :
    tally (segment f i k) g = Vector.sum (fun t => g (f t)) i k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [segment,cons,ih,Vector.sum,Int.add_comm]

theorem segment_anti (h : Hyp R N L) (u : Range R L f n b)
    (p : i+k ≤ n+1)
    (no : ∀ j t, i ≤ j → j < t → t < i+k → ¬R (f t) (f j)) :
    Flow.Antichain R (segment f i k) := by
  constructor
  · induction k with
    | zero => simp [segment]
    | succ k ih =>
      rw [segment,List.nodup_cons]
      refine ⟨?_,ih (by omega) (fun j t a v w => no j t a v (by omega))⟩
      intro a
      obtain ⟨j,_,d,e⟩ := segment_mem.mp a
      have m := u.order j (i+k) d (by omega)
      rw [e] at m;omega
  · intro x hx y hy
    obtain ⟨t,lo,hi,rfl⟩ := segment_mem.mp hx
    obtain ⟨j,a,c,rfl⟩ := segment_mem.mp hy
    by_cases v : j<t
    · exact no j t a v hi
    by_cases e : t=j
    · subst t;exact h.strict.irrefl _
    · have g := u.order t j (by omega) (by omega)
      exact (h.orientation g).2.1

noncomputable def vec (R : α → α → Prop) (L : List (α → Int)) (f : Nat → α) : Tree.Vector :=
  ⟨fun i => M R L (f i), fun i => W R L (f i), fun i => -mean L (f i),
    fun i k => R (f (i+k)) (f i)⟩

theorem delta (R : α → α → Prop) (L : List (α → Int)) (f : Nat → α) (i k : Nat) :
    (vec R L f).gap i k = mean L (f i)-mean L (f (i+k)) := by
  simp only [Vector.gap,vec];omega

theorem capacity (h : Hyp R N L) (u : Range R L f n b)
    (p : i+k ≤ n+1)
    (no : ∀ j t, i ≤ j → j < t → t < i+k → ¬R (f t) (f j)) :
    1000000*Vector.sum (vec R L f).mass i k ≤ 964286*↑L.length-35714*(↑b*↑L.length) := by
  have q := u.capacity _ (segment_anti h u p no) (by
    intro x hx
    obtain ⟨j,_,a,c⟩ := segment_mem.mp hx
    exact ⟨j,by omega,c⟩)
  rw [sum_count] at q
  exact q

theorem small_capacity (h : Hyp R N L) (u : Range R L f n b)
    (p : i+1 ≤ n) (a : ¬R (f (i+1)) (f i)) :
    1000000*(M R L (f i)+M R L (f (i+1))) ≤ 964286*↑L.length := by
  have v := capacity (i:=i) (k:=2) h u (by omega) (by
    intro j t l g c
    rw [show j=i by omega,show t=i+1 by omega]
    exact a)
  have z := Int.mul_nonneg (Int.ofNat_nonneg b) (Int.ofNat_nonneg L.length)
  simp only [Vector.sum,vec,Nat.add_zero,Int.zero_add] at v
  omega

#print axioms Insertion.Tree.capacity
end Insertion.Tree
