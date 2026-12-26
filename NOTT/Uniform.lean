import NOTT.WideWait

/- Discrete replacement for the large-wait argument. The price is a
   check loss translated by an integer j. Its value on each interval
   of collapsed distances is estimated by completing a square. -/
namespace Insertion.Uniform
open Finite Rank Rank.One
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 18000

def checkLoss (t : Int) := 9100*t+10000*pos (-t)+819

theorem equation (s : Int) (n : Nat) :
    2*sum (fun i => checkLoss (s+i)) n =
      9100*↑n*(2*s+↑n-1)+10000*(tri2 (-s)-tri2 (-s-↑n))+1638*↑n := by
  induction n with
  | zero => simp [sum]
  | succ n ih =>
    rw [sum,Int.mul_add,ih,Int.natCast_succ,checkLoss,
        show -(s+↑n)= -s-↑n by omega]
    have h : tri2 (-s-↑n) - tri2 (-s-(↑n+1)) = 2*pos (-s-↑n) := by
      have t := tri_step (-s-(↑n+1))
      rwa [show -s-(↑n+1)+1 = -s-↑n by omega] at t
    rw [show tri2 (-s-(↑n+1))=tri2 (-s-↑n)-2*pos (-s-↑n) by omega]
    ipoly

theorem interior {s n : Int} (u : s < 0) (v : 0 < s+n) :
    0 ≤ (100*s+91*n-50)*(100*s+91*n-50)+819*n-2500 := by
  by_cases h : 4 ≤ n
  · have := Finite.single (100*s+91*n-50);omega
  have p : n=2 ∨ n=3 := by omega
  rcases p with rfl|rfl
  · rw [show s= -1 by omega];decide
  · rcases (show s= -2 ∨ s= -1 by omega) with rfl|rfl <;> decide

theorem triangle (s : Int) (n : Nat) :
    819*(↑n:Int)*(↑n+1) ≤ 2*sum (fun i => checkLoss (s+i)) n := by
  rw [equation]
  by_cases a : 0 ≤ s
  · rw [show tri2 (-s)=0 by simp [tri2,pos,Int.max_eq_right (show -s ≤ 0 by omega)],
        show tri2 (-s-↑n)=0 by simp [tri2,pos,Int.max_eq_right (show -s-↑n ≤ 0 by omega)]]
    by_cases f : n=0
    · subst n;simp
    have t := Int.mul_nonneg (Int.ofNat_nonneg n)
      (show 0 ≤ 18200*s+8281*(↑n-1) by omega)
    rw [show 9100*↑n*(2*s+↑n-1)+10000*(0-0)+1638*↑n =
        819*↑n*(↑n+1)+↑n*(18200*s+8281*(↑n-1)) by ipoly]
    omega
  rw [show tri2 (-s)=(-s)*(-s+1) by unfold tri2 pos;rw [Int.max_eq_left (by omega)]]
  by_cases b : s+↑n ≤ 0
  · rw [show tri2 (-s-↑n)=(-s-↑n)*(-s-↑n+1) by
          unfold tri2 pos;rw [Int.max_eq_left (by omega)]]
    have t := Int.mul_nonneg (Int.ofNat_nonneg n)
      (show 0 ≤ -1800*s-1719*↑n+1719 by omega)
    rw [show 9100*↑n*(2*s+↑n-1)+10000*((-s)*(-s+1)-(-s-↑n)*(-s-↑n+1))+1638*↑n =
        819*↑n*(↑n+1)+↑n*(-1800*s-1719*↑n+1719) by ipoly]
    omega
  rw [show tri2 (-s-↑n)=0 by simp [tri2,pos,Int.max_eq_right (show -s-↑n ≤ 0 by omega)]]
  have t := interior (s:=s) (n:=↑n) (by omega) (by omega)
  rw [show 9100*↑n*(2*s+↑n-1)+10000*((-s)*(-s+1)-0)+1638*↑n =
      819*↑n*(↑n+1)+((100*s+91*↑n-50)*(100*s+91*↑n-50)+819*↑n-2500) by ipoly]
  omega

theorem lifted {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)}
    {x y : α} (ord : Strict R) (ls : Enumerates R (N+1) L) (ne : x ≠ y)
    (j : Int) (p : 1 ≤ j) :
    819*max (W R L x) (W R L y) ≤
      9100*((Law.ofPair L x y).D-j*(Law.ofPair L x y).S)+
      10000*(Law.ofPair L x y).short j+819*(Law.ofPair L x y).S := by
  let g := fun v => checkLoss (v-(j-1))
  have k := one_interval ord ls ne g 819 (by
    intro s n
    simp only [g,show ∀ i : Int, s+i-(j-1)=s-(j-1)+i by intro;omega]
    exact triangle _ _)
  have h : tally L (fun t => g (collapse (V x y t))) ≤
      tally (Law.ofPair L x y).vals (fun v => 9100*(v-j)+10000*pos (j-v)+819) := by
    simp only [Law.ofPair,mapped]
    apply mono
    intro f _
    unfold g checkLoss collapse pos
    split <;> omega
  let a := Law.ofPair L x y
  rw [plus _ (fun v => 9100*(v-j)+10000*pos (j-v)) (fun _ => 819),
      plus _ (fun v => 9100*(v-j)) (fun v => 10000*pos (j-v)),
      Finite.scale _ 9100,Finite.scale _ 10000,
      minus _ (fun v => v) (fun _ => j),const,const,
      Int.mul_comm _ j,Int.mul_comm _ 819] at h
  change _ ≤ 9100*(a.D-j*a.S)+10000*a.short j+819*a.S at h
  apply Int.le_trans _ h
  omega

theorem large_wait {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)}
    {x y : α} (ord : Strict R) (ls : Enumerates R (N+1) L) (ne : x ≠ y)
    (s : (Law.ofPair L x y).Setup)
    (c : 42*(Law.ofPair L x y).b ≤ (Law.ofPair L x y).P) :
    9*max (W R L x) (W R L y) ≤ 100*(Law.ofPair L x y).D := by
  obtain ⟨j,u,v⟩ := Wide.wait_cost s c
  have h := lifted ord ls ne j (by omega)
  have l := Int.mul_le_mul_of_nonneg_right u
    (show 0 ≤ (Law.ofPair L x y).S by unfold Law.S;omega)
  rw [Int.mul_assoc] at v
  have nn : 0 ≤ (Law.ofPair L x y).S := by unfold Law.S;omega
  omega

#print axioms Insertion.Uniform.large_wait
end Insertion.Uniform
