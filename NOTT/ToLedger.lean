import NOTT.InsertionConclusion
import NOTT.ScaledRows
import NOTT.Geometry

/- Produce the Space and Rows inputs of Ledger on true extensions.
   T is read in decreasing label order in the displacement ledger. -/
namespace Insertion.ToLedger
open Rank Rank.One Spacing Ledger.Geometry SpanStep
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 26000

variable {q : Insertion.Pair} {U V d n p : Int}

def space (q : Pair) := Space q.law.S (1000000*q.wy) (1000000*q.wx) (1000000*q.law.D)

theorem true_space (g : Gaps q) (x : q.law.S ≤ q.wx) (y : q.law.S ≤ q.wy) :
    space q := by
  have b := g.basic
  have r := g.ratio
  unfold Period.Floor at b
  unfold Vmax at r
  refine ⟨by omega,by omega,?_,?_⟩
  · intro t m hm low
    rcases g.close with a|a
    · omega
    simp only [thresholds,List.mem_cons,List.not_mem_nil,or_false,Prod.mk.injEq] at hm
    rcases hm with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · have h := a.line0
      simp only [Result,goal0,mul] at h low ⊢
      omega
    · have h := a.line4
      simp only [Result,goal4,mul] at h low ⊢
      omega
    · have h := a.line5
      simp only [Result,goal5,mul] at h low ⊢
      omega
    · have h := a.line6
      simp only [Result,goal6,mul] at h low ⊢
      omega
    · have h := a.line7
      simp only [Result,goal7,mul] at h low ⊢
      omega
    · have h := a.line1
      simp only [Result,goal1,mul] at h low ⊢
      omega
    · have h := a.line8
      simp only [Result,goal8,mul] at h low ⊢
      omega
    · have h := a.line9
      simp only [Result,goal9,mul] at h low ⊢
      omega
    · have h := a.line10
      simp only [Result,goal10,mul] at h low ⊢
      omega
  · rcases g.close with a|a
    · omega
    · have h := a.both
      simp only [Result,goal2] at h
      have t := h (by omega)
      omega

theorem cmp_space (m : 0 ≤ q.law.S) (x : q.law.S ≤ q.wx)
    (h : max q.wx q.wy ≤ q.law.D) : space q := by
  refine ⟨by omega,by omega,?_,by omega⟩
  intro i j t _
  have g : j ≤ 477300 := by
    simp only [thresholds,List.mem_cons,List.not_mem_nil,or_false,Prod.mk.injEq] at t
    omega
  have v := SpanStep.mono m g
  change mul j q.law.S ≤ 477300*q.law.S at v
  omega

theorem max_scale (k : 0 ≤ p) (a b : Int) : max (p*a) (p*b) = p*max a b := by
  by_cases v : a ≤ b
  · rw [Int.max_eq_right (Int.mul_le_mul_of_nonneg_left v k),Int.max_eq_right v]
  · have t : b ≤ a := by omega
    rw [Int.max_eq_left (Int.mul_le_mul_of_nonneg_left t k),Int.max_eq_left t]

theorem min_scale (k : 0 ≤ p) (a b : Int) : min (p*a) (p*b) = p*min a b := by
  by_cases v : a ≤ b
  · rw [Int.min_eq_left (Int.mul_le_mul_of_nonneg_left v k),Int.min_eq_left v]
  · have t : b ≤ a := by omega
    rw [Int.min_eq_right (Int.mul_le_mul_of_nonneg_left t k),Int.min_eq_right t]

theorem scale_space (k : 0 < p) (s : Space n U V d) : Space (p*n) (p*U) (p*V) (p*d) := by
  have z := Int.le_of_lt k
  constructor
  · rw [Int.mul_left_comm]
    exact Int.mul_le_mul_of_nonneg_left s.basic z
  · rw [max_scale z,Int.mul_left_comm 9,Int.mul_left_comm 100]
    exact Int.mul_le_mul_of_nonneg_left s.ratio z
  · intro t m h l
    rw [mul,max_scale z,Int.mul_left_comm] at l
    have v := Int.le_of_mul_le_mul_left l k
    have j := s.single t m h v
    rw [max_scale z,Int.mul_left_comm 4593800000,mul,Int.mul_left_comm (↑m),
        Int.mul_left_comm 1000,Int.mul_left_comm 93,←Int.mul_add,min_scale z,
        Int.mul_left_comm 1000 p d]
    exact Int.mul_le_mul_of_nonneg_left j z
  · rw [Int.mul_left_comm 45938000000,Int.mul_left_comm 3889000000,←Int.mul_add p U V,
      Int.mul_left_comm 728,←Int.mul_add,min_scale z,Int.mul_left_comm 10000]
    exact Int.mul_le_mul_of_nonneg_left s.joint z

variable {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)}
variable {x y : α}

theorem spacing (h : Hyp R N L) (k : 0 < p) (a : mean L x < mean L y) :
    Space (p*↑L.length) (unit p*W R L y) (unit p*W R L x)
      (unit p*(mean L y-mean L x)) := by
  have u := (h.waits x).1
  have v := (h.waits y).1
  have s : space (Pair.data R N L x y) := by
    rcases h.both_cases a with ⟨_,_,t⟩|⟨_,_,z⟩
    · apply cmp_space
      · rw [show (Pair.data R N L x y).law.S=↑L.length by simp only [Pair.data,Pair.S_eq]]
        omega
      · simpa only [Pair.data,Pair.S_eq] using u
      · simpa only [Pair.data,Pair.D_eq,mean] using t
    · exact true_space z.gaps (by simpa only [Pair.data,Pair.S_eq] using u)
        (by simpa only [Pair.data,Pair.S_eq] using v)
  simp only [space,Pair.data,Pair.S_eq,Pair.D_eq] at s
  have r := scale_space k s
  simpa only [unit,Int.mul_assoc,Int.mul_left_comm p 1000000,mean] using r

theorem local_rows (h : Hyp R N L) (a : mean L x < mean L y) (xy : ¬R x y)
    {E : Int} (u : Units (Pair.data R N L x y) p n E) :
    1000000*n ≤ E ∧ Ledger.LocalPrices.Rows n (unit p*(mean L y-mean L x))
      (unit p*W R L y) (unit p*W R L x) (unit p*(Pair.data R N L x y).C)
      E (scale p (Pair.capped R L y)) (scale p (Pair.capped R L x)) := by
  have j := h.prices a xy
  have b := u.common
  simp only [Pair.data,Pair.S_eq] at b
  have m := rows j u (by rw [b];exact wait h u.pos y) (by rw [b];exact wait h u.pos x)
  refine ⟨lower j.setup u,?_⟩
  simpa only [Pair.data,Pair.D_eq,mean] using m

#print axioms Insertion.ToLedger.spacing
#print axioms Insertion.ToLedger.local_rows
end Insertion.ToLedger
