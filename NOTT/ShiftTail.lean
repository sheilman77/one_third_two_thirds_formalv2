import NOTT.Concavity
set_option backward.isDefEq.respectTransparency false

/- The reversed-distance moment, with a prescribed initial block of
   atoms no smaller than the adjacent atom. All bounds are in counts. -/
namespace Insertion.Law
open Finite Rank
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 28000
variable {a : Law} {k i : Int}

def Backward (a : Law) := Concave (fun j => a.freq (-j))

theorem translated (h : a.Backward) (s : 0≤k) :
    Concave (fun j => a.freq (-(k+j))) := by
  constructor
  · exact fun _ _ => a.frequency _
  · intro j l
    rw [←Int.add_assoc]
    exact h.prev (k+j) (by omega)
  intro j l
  rw [←Int.add_assoc,←Int.add_assoc]
  exact h.cross (k+j) (by omega)

theorem excess_ratio (h : a.Backward) (s : 0≤k) (v : k≤i) :
    a.freq (-(k+1))*a.tail (i+1) ≤ a.tail (k+1)*a.freq (-(i+1)) := by
  obtain ⟨n,f⟩ := a.vanish
  have z := translated h s
  suffices ∀ l, k+1≤l →
      a.freq (-(k+1))*a.tail (i-k+l) ≤ a.tail l*a.freq (-(i+1)) by
    simpa only [show i-k+(k+1)=i+1 by omega] using this (k+1) (by omega)
  intro l u
  apply backwards (fun j => a.freq (-(k+1))*a.tail (i-k+j) ≤ a.tail j*a.freq (-(i+1))) l n
  · intro j b
    rw [(f j b).1,(f _ (by omega)).1,Int.zero_mul,Int.mul_zero]
    exact Int.le_refl _
  intro j y ih
  have p := z.products (j:=j-k) (k:=i-k+1) (by omega) (by omega)
  rw [show k+(j-k+(i-k+1)-1)=i-k+j by omega,show k+(j-k)=j by omega,
      show k+(i-k+1)=i+1 by omega] at p
  rw [peel a (i-k+j),peel a j,Int.mul_add,Int.add_mul,Int.add_assoc (i-k)]
  exact Int.add_le_add p ih

theorem excess_moment (h : a.Backward) (s : 0≤k) :
    a.freq (-(k+1))*a.neg k ≤ a.tail (k+1)*a.tail (k+1) := by
  obtain ⟨n,f⟩ := a.vanish
  apply backwards (fun i => a.freq (-(k+1))*a.neg i ≤ a.tail (k+1)*a.tail (i+1)) k n
  · intro i v
    rw [(f i v).2,(f (i+1) (by omega)).1,Int.mul_zero,Int.mul_zero]
    exact Int.le_refl _
  intro i v ih
  rw [peel a (i+1),drop a i,Int.mul_add,Int.mul_add]
  exact Int.add_le_add (excess_ratio h s v) ih

def Plateau (a : Law) (k : Int) := ∀ i, 1≤i → i≤k+1 → a.b≤a.freq (-i)

theorem through (h : a.Plateau k) (s : 0≤k) :
    a.tail (k+1) ≤ a.P-k*a.b ∧
    2*(a.neg 0-a.neg k) ≤ 2*k*a.P-k*(k-1)*a.b := by
  suffices ∀ n : Nat, ∀ t : Int, t=↑n → t≤k →
      a.tail (t+1) ≤ a.P-t*a.b ∧
      2*(a.neg 0-a.neg t) ≤ 2*t*a.P-t*(t-1)*a.b from this k.toNat _ (by omega) (by omega)
  intro n
  induction n with
  | zero =>
    intro t e _
    rw [show t=0 by omega]
    simp [P]
  | succ n ih =>
    intro t e l
    have z : t=↑n+1 := by omega
    rw [z]
    obtain ⟨u,v⟩ := ih n rfl (by omega)
    have y := h (↑n+1) (by omega) (by omega)
    have d := a.peel (↑n+1)
    have f := a.drop n
    rw [Int.add_mul,Int.one_mul,show 2*(↑n+1)*a.P=2*↑n*a.P+2*a.P by ipoly,
      show (↑n+1)*(↑n+1-1)*a.b=↑n*(↑n-1)*a.b+2*(↑n*a.b) by ipoly]
    omega

theorem reversed (h : a.Plateau k) (s : 0≤k) (v : a.Backward) :
    (k+1)*a.b≤a.P ∧
    2*a.b*a.neg 0 ≤ 2*a.P*a.P-2*k*a.b*a.P+k*(k+1)*a.b*a.b := by
  obtain ⟨t,u⟩ := through h s
  have q := h (k+1) (by omega) (by omega)
  have be : 0≤a.b := a.frequency 1
  have ne : 0≤a.neg k := Finite.positive (by intro i _;unfold pos;omega)
  have r := a.tail_nonneg (k+1)
  constructor
  · have := a.peel (k+1)
    have := a.tail_nonneg (k+1+1)
    rw [Int.add_mul,Int.one_mul];omega
  have sq := Int.mul_le_mul_of_nonneg_right t r
  have sq' := Int.mul_le_mul_of_nonneg_left t (by omega : 0≤a.P-k*a.b)
  have l := Int.le_trans (Int.mul_le_mul_of_nonneg_right q ne)
    (Int.le_trans (excess_moment v s) (Int.le_trans sq sq'))
  have m := Int.mul_le_mul_of_nonneg_left u be
  rw [show 2*a.b*a.neg 0=a.b*(2*(a.neg 0-a.neg k))+2*(a.b*a.neg k) by ipoly,
      show 2*a.P*a.P-2*k*a.b*a.P+k*(k+1)*a.b*a.b =
        a.b*(2*k*a.P-k*(k-1)*a.b)+2*((a.P-k*a.b)*(a.P-k*a.b)) by ipoly]
  omega

#print axioms Insertion.Law.reversed
end Insertion.Law
