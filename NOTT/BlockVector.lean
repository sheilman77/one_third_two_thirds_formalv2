import NOTT.Blocks
import NOTT.IntegerPoly

/- A real vector behind each tree query. Local coordinates are
   unscaled counts. The last step multiplies the entire vector,
   including every mass and wait, by the same conversion factor. -/
namespace Insertion.Tree
open Span BlockProof
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 18000

structure Vector where
  mass : Nat → Int
  wait : Nat → Int
  rank : Nat → Int
  rel : Nat → Nat → Prop

namespace Vector

def gap (z : Vector) (i k : Nat) := z.rank (i+k)-z.rank i

def raw (z : Vector) (n j : Nat) :=
  if j ≤ n then z.mass j else if j ≤ 2*n+1 then z.wait (j-(n+1))
  else z.gap (j-(2*n+2)) 1

noncomputable def code (z : Vector) (j : Nat) : Bool := by
  classical
  exact decide (z.rel (j/2) (2+j%2))

def sum (a : Nat → Int) (i : Nat) : Nat → Int
  | 0 => 0
  | k+1 => sum a i k+a (i+k)

variable {z : Vector} {i k n : Nat} {x : Nat → Int}

theorem ma (z : Vector) (hi : i ≤ n) : z.raw n i=z.mass i := by rw [raw,if_pos hi]
theorem wa (z : Vector) (hi : i ≤ n) : z.raw n (n+1+i)=z.wait i := by
  rw [raw,if_neg (by omega),if_pos (by omega),show n+1+i-(n+1)=i by omega]

theorem ga (z : Vector) (n : Nat) : Gaps z.rank (z.raw n) 0 n := by
  intro j _
  rw [raw,if_neg (by omega),if_neg (by omega),show 2*n+2+j-(2*n+2)=j by omega,
      Nat.zero_add,gap]

theorem dg (z : Vector) (p : i+k ≤ n) :
    dot (z.raw n) (block (2*n+2+i) k 10) (3*n+2) = 10*z.gap i k := by
  rw [segment (z.ga n) p,Nat.zero_add,gap]

theorem single_dot (x : Nat → Int) (i : Nat) (v : Int) (t : Nat) :
    dot x (unitAt i v) t=if i<t then v*x i else 0 := by
  induction t with
  | zero => simp [dot]
  | succ t ih =>
    rw [dot,ih,unitAt]
    by_cases p : i=t
    · subst t;simp
    · rw [if_neg p,Int.zero_mul];split <;> split <;> omega

theorem dm (z : Vector) (v : Int) (p : i ≤ n) :
    dot (z.raw n) (unitAt i v) (3*n+2)=v*z.mass i := by
  rw [single_dot,if_pos (by omega),ma _ p]

theorem dw (z : Vector) (v : Int) (p : i ≤ n) :
    dot (z.raw n) (unitAt (n+1+i) v) (3*n+2)=v*z.wait i := by
  rw [single_dot,if_pos (by omega),wa _ p]

theorem plus (x a b : Nat → Int) (t : Nat) :
    dot x (fun j => a j+b j) t=dot x a t+dot x b t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    simp only [dot,ih,Int.add_mul]
    omega

theorem minus (x a b : Nat → Int) (t : Nat) :
    dot x (fun j => a j-b j) t=dot x a t-dot x b t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    simp only [dot,ih,Int.sub_mul]
    omega

theorem mass_dot (z : Vector) (i k n : Nat) (p : i+k ≤ n+1) :
    dot (z.raw n) (block i k (-10)) (3*n+2)= -10*sum z.mass i k := by
  induction k with
  | zero =>
    have e : block i 0 (-10) = zero.a := by
      funext j
      simp only [block,zero];split <;> omega
    rw [e,dot_zero,sum,Int.mul_zero]
  | succ k ih =>
    have e : block i (k+1) (-10) =
        fun j => block i k (-10) j + unitAt (i+k) (-10) j := by
      funext j
      simp only [block,unitAt]
      split <;> split <;> split <;> omega
    rw [e,plus,ih (by omega),dm _ _ (by omega),sum,Int.mul_add]

theorem ask {h : Path} {b : Bool} (v : Agrees h z.code) (s : 2 ≤ k) (e : k ≤ 3)
    (p : h (2*i+k-2)=some b) : z.rel i k ↔ b=true := by
  classical
  have u := v _ _ p
  have q : (2*i+k-2)/2=i := by omega
  have j : 2+(2*i+k-2)%2=k := by omega
  rw [code,q,j] at u
  rw [←u,decide_eq_true_eq]

theorem mul_dot (f x : Nat → Int) (p : Int) (n : Nat) :
    dot (fun j => p*x j) f n = p*dot x f n := by
  induction n with
  | zero => simp [dot]
  | succ n ih =>
    rw [dot,dot,ih,Int.mul_add,Int.mul_left_comm p (f n)]

def valid (n : Nat) (z : Vector) (s b : Int) (f : Form) :=
  10*(f.c*s+f.d*b) ≤ 1000000*dot (z.raw n) f.a (3*n+2)

def proofs (z : Vector) (n : Nat) (s b : Int) :=
  ∀ h : Path, Agrees h z.code → ∀ u, u.tag ≠ Rule.span →
    legal n h u=true → valid n z s b (form n u)

theorem transfer {s p : Int} {b : Nat} (k : 0 < p) (f : z.proofs n s (↑b*s)) :
    Basic n (fun j => 1000000*p*z.raw n j) (p*s) (↑b*(p*s)) z.code := by
  intro h v u e l
  have q := Int.mul_le_mul_of_nonneg_left (f h v u e l) (Int.le_of_lt k)
  let t := form n u
  change 10*(t.c*(p*s)+t.d*(↑b*(p*s))) ≤ dot _ t.a (3*n+2)
  rw [mul_dot,show 10*(t.c*(p*s)+t.d*(↑b*(p*s))) =
      p*(10*(t.c*s+t.d*(↑b*s))) by ipoly,
      show 1000000*p*dot (z.raw n) t.a (3*n+2) =
        p*(1000000*dot (z.raw n) t.a (3*n+2)) by ipoly]
  exact q

end Vector
end Insertion.Tree
