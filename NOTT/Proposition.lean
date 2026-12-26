import NOTT.Displacement

/- The full estimates in the rank proposition, before any numerical
   truncation. The outside-point span is valid for every length. -/
namespace Insertion.Ranked
open Rank Rank.One Ideals ToLedger
set_option autoImplicit false
set_option maxHeartbeats 10000000
set_option maxRecDepth 32000

variable {α : Type} {R : α → α → Prop} {K : Nat} {L : List (α → Int)}
variable {g : Nat → α} {r t i : Nat}

open Ledger.Geometry
variable {j n : Nat} {x : α}

def outside (n : Nat) := (↑(n/9):Int)*7114000+Span.base (n%9)
def Far (R : α → α → Prop) (g : Nat → α) (x : α) (i n : Nat) :=
  ∀ j, i ≤ j → j ≤ i+n → Tree.Apart R x (g j)

structure FullGap (S u v d : Int) : Prop where
  basic : 13293*S ≤ 20000*d
  lines : ∀ t b, (t,b) ∈ thresholds → ↑t*S ≤ 1000000*max u v →
    ↑b*S+93000*max u v ≤ 1000000*d
  both : 388900*S+72800*(u+v) ≤ 1000000*d

namespace Profile
variable (c : Profile R K L g)
include c

theorem mass (x : α) : ↑L.length < 28*M R L x := by
  obtain ⟨a,t,rfl⟩ := c.cover x
  exact (c.bounds t).2.2

theorem gaps (s : i<j) (e : j<K) :
    FullGap ↑L.length (W R L (g i)) (W R L (g j)) (mean L (g j)-mean L (g i)) := by
  have h := c.hyp
  have r := c.sorted i j s e
  have a := h.floor r
  have l := (c.bounds (show i<K by omega)).2.1
  have m := (c.bounds e).2.1
  have p := h.size
  have u := spacing h (p:=1) (by decide) r
  simp only [ToLedger.unit,Int.one_mul,Int.mul_one] at u
  refine ⟨a,?_,?_⟩
  · intro k b w t
    have cap : b ≤ 477300 := by
      simp only [thresholds,List.mem_cons,List.not_mem_nil,or_false,Prod.mk.injEq] at w
      omega
    have z := SpanStep.mono (Int.le_of_lt p) cap
    change (↑b:Int)*↑L.length ≤ 477300*↑L.length at z
    have g1 := u.single k b w
    rw [max_scale (by decide : (0:Int)≤1000000),Int.max_comm (W _ _ _)] at g1
    have f := g1 t
    unfold SpanStep.mul at f
    omega
  · have t := u.joint
    omega

theorem end_bound (s : i+1<K) :
    10000*mean L (g i)+930*W R L (g i) ≤ 10000*↑i*↑L.length+19184*↑L.length := by
  have a := (c.gaps (i:=i) (by omega) s).lines 1000000 441600 (by decide)
    (by have := (c.hyp.waits (g i)).1;change 1000000*(L.length:Int) ≤ _;omega)
  change 441600*(L.length:Int)+93000*max _ _ ≤ _ at a
  have b := (c.bounds s).1.2
  rw [error,Int.natCast_succ,Int.add_mul,Int.one_mul] at b
  rw [Int.mul_assoc 10000 (↑i)]
  omega

theorem small (d : i+n<K) (h : Far R g x i n) (l : n≤9) :
    Span.base n*↑L.length ≤ 1000000*(mean L (g (i+n))-mean L (g i)) := by
  let f := fun j => g (i+n-j)
  let T := fun j => 1000000*(mean L (g (i+n))-mean L (f j))
  have z : Tree.Outside R L f n 0 [x] := by
    constructor
    · refine ⟨by simp,?_⟩
      intro v hv w hw
      rw [List.mem_singleton.mp hv,List.mem_singleton.mp hw]
      exact c.hyp.strict.irrefl _
    · intro v hv k hk;rw [List.mem_singleton.mp hv];exact h _ (by omega) (by omega)
    · simp only [Int.natCast_zero,Int.zero_add,Int.one_mul,Finite.cons,Finite.nil,Int.add_zero]
      exact Int.le_of_lt (c.mass _)
  have r := Tree.supply c.hyp z
    (by intro j k hj hk;unfold f;exact c.sorted _ _ (by omega) (by omega))
    (fun j _ => Int.le_of_lt (c.mass _))
  have t : Tree.Tracks L f T 1 0 n := by
    intro j k _ _
    rw [Nat.zero_add,Nat.zero_add];unfold T;ipoly
  have b := Tree.prices c.hyp r t (by decide) (by decide) l
  simpa only [BlockProof.price,Int.natCast_zero,Int.mul_zero,Int.add_zero,Int.one_mul,
    T,f,Nat.zero_add,Nat.add_sub_cancel,Nat.sub_zero,Int.sub_self,Int.sub_zero] using b

theorem span (d : i+n<K) (h : Far R g x i n) :
    outside n*↑L.length ≤ 1000000*(mean L (g (i+n))-mean L (g i)) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases v : n<9
    · rw [outside,Nat.div_eq_of_lt v,Nat.mod_eq_of_lt v,Int.natCast_zero,Int.zero_mul,Int.zero_add]
      exact c.small d h (by omega)
    have a := ih (n-9) (by omega) (by omega) (fun j q r => h _ q (by omega))
    have b := c.small (i:=i+(n-9)) (n:=9) (x:=x) (by omega)
      (fun j q r => h _ (by omega) (by omega)) (by omega)
    rw [show i+(n-9)+9=i+n by omega] at b
    change 7114000*(L.length:Int) ≤ _ at b
    rw [show outside n=outside (n-9)+7114000 by
      unfold outside
      rw [show n%9=(n-9)%9 by omega,show n/9=(n-9)/9+1 by omega,Int.natCast_succ]
      ipoly,Int.add_mul]
    omega

#print axioms Insertion.Ranked.Profile.gaps
#print axioms Insertion.Ranked.Profile.end_bound
#print axioms Insertion.Ranked.Profile.span
end Profile
end Insertion.Ranked
