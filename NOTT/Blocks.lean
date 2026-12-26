import NOTT.Strong
import NOTT.SpanStep

/- Induction for Appendix C.3. The short-span rule is discharged by
   induction, not included in the local hypotheses. Units are those of
   Strong.lean. In this file p is the integer 0, 1 or 2. -/
namespace BlockProof
open Span
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 12000

def price (n p : Nat) : Int := base n + gain n*(p:Int)

def Gaps (T x : Nat → Int) (r n : Nat) : Prop :=
  ∀ j, j < n → x (2*n+2+j) = T (r+j+1) - T (r+j)

/-- Restricted to the gap coordinates, the dot product telescopes. -/
theorem partial_sum {T x : Nat → Int} {r n i k : Nat} (h : Gaps T x r n)
    (b : i+k ≤ n) (t : Nat) :
    dot x (block (2*n+2+i) k 10) t =
    10*(T (r+i+min (t-(2*n+2+i)) k) - T (r+i)) := by
  induction t with
  | zero => simp [dot]
  | succ t ih =>
    rw [dot,ih]
    by_cases p : 2*n+2+i ≤ t ∧ t < 2*n+2+i+k
    · have a := h (t-(2*n+2)) (by omega)
      rw [show 2*n+2+(t-(2*n+2)) = t by omega] at a
      rw [show min (t-(2*n+2+i)) k = t-(2*n+2+i) by omega,
          show min (t+1-(2*n+2+i)) k = t+1-(2*n+2+i) by omega,
          show r+i+(t-(2*n+2+i)) = r+(t-(2*n+2)) by omega,
          show r+i+(t+1-(2*n+2+i)) = r+(t-(2*n+2))+1 by omega]
      unfold block
      rw [if_pos p,a]
      omega
    · rw [show min (t+1-(2*n+2+i)) k = min (t-(2*n+2+i)) k by omega]
      unfold block
      rw [if_neg p,Int.zero_mul,Int.add_zero]

theorem segment {T x : Nat → Int} {r n i k : Nat} (h : Gaps T x r n)
    (b : i+k ≤ n) :
    dot x (block (2*n+2+i) k 10) (3*n+2) =
    10*(T (r+i+k)-T (r+i)) := by
  rw [partial_sum h b,show min (3*n+2-(2*n+2+i)) k = k by omega]

/-- These are the local comparisons, wait and mass inequalities only. -/
def Basic (n : Nat) (x : Nat → Int) (N P : Int) (cmp : Nat → Bool) : Prop :=
  ∀ t : Path, Agrees t cmp → ∀ u, u.tag ≠ Rule.span →
    legal n t u = true → Holds n x N P (form n u)

theorem local_tree {n : Nat} {x : Nat → Int} {N P : Int} {cmp : Nat → Bool}
    (hn : 2 ≤ n) (hi : n ≤ 9) (hp : 0 ≤ P) (hq : P ≤ 2*N)
    (loc : Local n x N P cmp) : Holds n x N P (target n) := by
  have q : n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 ∨ n = 7 ∨ n = 8 ∨ n = 9 := by omega
  rcases q with q|q|q|q|q|q|q|q <;> subst n
  · exact span2 hp hq loc
  · exact span3 hp hq loc
  · exact span4 hp hq loc
  · exact span5 hp hq loc
  · exact span6 hp hq loc
  · exact span7 hp hq loc
  · exact span8 hp hq loc
  · exact span9 hp hq loc

theorem from_tree {n r p : Nat} {x T : Nat → Int} {N : Int} {cmp : Nat → Bool}
    (hn : 2 ≤ n) (hi : n ≤ 9) (hz : 0 ≤ N) (hp : p ≤ 2)
    (coord : Gaps T x r n) (basic : Basic n x N ((p:Int)*N) cmp)
    (shorter : ∀ i k, k < n → i+k ≤ n → price k p*N ≤ T (r+i+k)-T (r+i)) :
    price n p*N ≤ T (r+n)-T r := by
  have pos : 0 ≤ (p:Int)*N := Int.mul_nonneg (by omega) hz
  have cap : (p:Int)*N ≤ 2*N := Int.mul_le_mul_of_nonneg_right (by omega) hz
  have l : Local n x N ((p:Int)*N) cmp := by
    intro t ag u ok
    by_cases e : u.tag = Rule.span
    · obtain ⟨tag,i,k⟩ := u
      change tag = Rule.span at e
      subst tag
      simp only [legal,decide_eq_true_eq] at ok
      have q := shorter i k ok.2.1 ok.2.2
      change 10*(base k*N + gain k*(↑p*N)) ≤ dot x (block (2*n+2+i) k 10) (3*n+2)
      rw [segment coord ok.2.2]
      unfold price at q
      rw [Int.add_mul,Int.mul_assoc] at q
      omega
    · exact basic t ag u e ok
  have t := local_tree hn hi pos cap l
  change 10*(base n*N + gain n*(↑p*N)) ≤ dot x (block (2*n+2+0) n 10) (3*n+2) at t
  rw [segment coord (by omega : 0+n ≤ n),Nat.add_zero r] at t
  unfold price
  rw [Int.add_mul,Int.mul_assoc]
  omega
#print axioms from_tree

/-- A comparable adjacent pair guarantees a gap of one and a distance
    of two when paired with either adjacent gap that exists. -/
structure Split (T : Nat → Int) (N : Int) (r i j : Nat) : Prop where
  single : 1000000*N ≤ T (r+i+1)-T (r+i)
  left : 0 < i → 2000000*N ≤ T (r+i+1)-T (r+i-1)
  right : 0 < j → 2000000*N ≤ T (r+i+2)-T (r+i)

theorem split_options {n i j p : Nat} (lo : 2 ≤ n) (hi : n ≤ 9)
    (cut : n = i+1+j) (hp : p ≤ 2) :
    price n p ≤ price i p+1000000+price j p ∨
    (0 < i ∧ price n p ≤ price (i-1) p+2000000+price j p) ∨
    (0 < j ∧ price n p ≤ price i p+2000000+price (j-1) p) := by
  have a := List.all_eq_true.mp comparable_splits (n-2) (List.mem_range.mpr (by omega))
  rw [Nat.sub_add_cancel lo] at a
  have b := List.all_eq_true.mp a i (List.mem_range.mpr (by omega))
  have m : (p:Int) ∈ [0,1,2] := by simp; omega
  have c := List.all_eq_true.mp b (p:Int) m
  unfold splitOK at c
  simp only [decide_eq_true_eq] at c
  rw [show n-1-i=j by omega] at c
  exact c

theorem from_split {n r p i j : Nat} {T : Nat → Int} {N : Int}
    (lo : 2 ≤ n) (hi : n ≤ 9) (hz : 0 ≤ N) (hp : p ≤ 2)
    (cut : n = i+1+j) (s : Split T N r i j)
    (shorter : ∀ u k, k < n → u+k ≤ n → price k p*N ≤ T (r+u+k)-T (r+u)) :
    price n p*N ≤ T (r+n)-T r := by
  have a := shorter 0 i (by omega) (by omega)
  have b := shorter (i+1) j (by omega) (by omega)
  rw [Nat.add_zero] at a
  rw [show r+(i+1)+j=r+n by omega,show r+(i+1)=r+i+1 by omega] at b
  rcases split_options lo hi cut hp with q | ⟨e,q⟩ | ⟨e,q⟩
  · have w := Int.mul_le_mul_of_nonneg_right q hz
    rw [Int.add_mul,Int.add_mul] at w
    have v := s.single
    omega
  · have w := Int.mul_le_mul_of_nonneg_right q hz
    rw [Int.add_mul,Int.add_mul] at w
    have v := s.left e
    have t := shorter 0 (i-1) (by omega) (by omega)
    rw [Nat.add_zero,show r+(i-1)=r+i-1 by omega] at t
    omega
  · have w := Int.mul_le_mul_of_nonneg_right q hz
    rw [Int.add_mul,Int.add_mul] at w
    have v := s.right e
    have t := shorter (i+2) (j-1) (by omega) (by omega)
    rw [show r+(i+2)+(j-1)=r+n by omega,show r+(i+2)=r+i+2 by omega] at t
    omega

structure Window (N : Int) (T : Nat → Int) (p start len : Nat) : Prop where
  single : ∀ r, start ≤ r → r+1 ≤ start+len → 664650*N ≤ T (r+1)-T r
  cases : ∀ r n, start ≤ r → r+n ≤ start+len → 2 ≤ n → n ≤ 9 →
    (∃ i j, n = i+1+j ∧ Split T N r i j) ∨
    (∃ x cmp, Gaps T x r n ∧ Basic n x N ((p:Int)*N) cmp)

theorem short {N : Int} {T : Nat → Int} {p s l : Nat}
    (hz : 0 ≤ N) (hp : p ≤ 2) (w : Window N T p s l)
    (n r : Nat) (hi : n ≤ 9) (start : s ≤ r) (stop : r+n ≤ s+l) :
    price n p*N ≤ T (r+n)-T r := by
  induction n using Nat.strongRecOn generalizing r with
  | ind n ih =>
    by_cases lo : 2 ≤ n
    · have less : ∀ u k, k < n → u+k ≤ n → price k p*N ≤ T (r+u+k)-T (r+u) := by
        intro u k hk ok
        exact ih k hk (r+u) (by omega) (by omega) (by omega)
      rcases w.cases r n start stop lo hi with ⟨i,j,c,v⟩ | ⟨x,cmp,c,v⟩
      · exact from_split lo hi hz hp c v less
      · exact from_tree lo hi hz hp c v less
    · have small : n = 0 ∨ n = 1 := by omega
      rcases small with b|b <;> subst n
      · change ((0:Int)+0*↑p)*N ≤ T r-T r
        simp
      · change ((664650:Int)+0*↑p)*N ≤ T (r+1)-T r
        rw [Int.zero_mul,Int.add_zero]
        exact w.single r start stop

theorem scaled {N : Int} {T : Nat → Int} {p r n : Nat}
    (hz : 0 ≤ N) (hp : p ≤ 2) (w : Window N T p r n) (hi : n ≤ 9) :
    SpanStep.mul (Skips3.basic n+p*Skips3.bonus n) N ≤ T (r+n)-T r := by
  have v := short hz hp w n r hi (Nat.le_refl _) (Nat.le_refl _)
  have eq : (Skips3.basic n:Int) = base n ∧ (Skips3.bonus n:Int) = gain n := by
    have bound : (List.range 10).all (fun j => decide
        ((Skips3.basic j:Int) = base j ∧ (Skips3.bonus j:Int) = gain j)) = true := by decide +kernel
    exact of_decide_eq_true (List.all_eq_true.mp bound n (List.mem_range.mpr (by omega)))
  unfold SpanStep.mul
  rw [Int.natCast_add,Int.natCast_mul,eq.1,eq.2,Int.mul_comm (p:Int)]
  exact v
#print axioms scaled
end BlockProof
