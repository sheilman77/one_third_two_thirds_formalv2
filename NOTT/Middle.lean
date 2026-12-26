import NOTT.InsertionConclusion

/- Three-point row. The clipped variable min(4,max(-3,V)) contains
   just the first three negative tails. Its cost uses the second
   negative atom and a linear estimate, avoiding real optimization. -/
namespace Insertion.Middle
open Finite Law Rank Rank.One
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 22000

def clip (v : Int) := 4-pos (4-v)+pos (-v-3)
def total (a : Law) := tally a.vals clip

theorem clipped {u v : Int} (h : 1 ≤ u+v) : clip u+clip v ≤ u+v := by
  unfold clip pos;omega

variable {a : Law}

theorem formula (s : a.Setup) :
    total a = 4*a.S-7*a.P-a.b-2*a.freq 2-a.freq 3+a.freq (-2) := by
  have e : total a = 4*a.S-a.short 4+a.neg 3 := by
    unfold total clip
    rw [plus _ (fun v => 4-pos (4-v)) (fun v => pos (-v-3)),
        minus _ (fun _ => 4) (fun v => pos (4-v)),const,Int.mul_comm]
    rfl
  have d0 : a.neg 0=a.P+a.neg 1 := a.drop 0
  have d1 : a.neg 1=a.tail 2+a.neg 2 := a.drop 1
  have d2 : a.neg 2=a.tail 3+a.neg 3 := a.drop 2
  have t1 : a.P=a.b+a.tail 2 := by rw [←s.symm];exact a.peel 1
  have t2 : a.tail 2=a.freq (-2)+a.tail 3 := a.peel 2
  have s0 : a.short 1=a.neg 0+a.P := by
    simpa only [Int.zero_add,short_zero,cdf_zero s] using a.short_step 0
  have s1 : a.short 2=a.short 1+a.cdf 1 := a.short_step 1
  have s2 : a.short 3=a.short 2+a.cdf 2 := a.short_step 2
  have s3 : a.short 4=a.short 3+a.cdf 3 := a.short_step 3
  have q0 : a.cdf 1=a.P+a.b := by rw [←cdf_zero s];exact a.cdf_step 0
  have q1 : a.cdf 2=a.cdf 1+a.freq 2 := a.cdf_step 1
  have q2 : a.cdf 3=a.cdf 2+a.freq 3 := a.cdf_step 2
  omega

theorem linear (s : a.Setup) (hb : 10000*a.b ≤ 2637*a.S) :
    10000*3337*(7*a.P+a.b-a.freq (-2)) ≤
      7*3337*3337*a.S+10000*2637*a.b := by
  have q : a.P=a.b+a.tail 2 := by rw [←s.symm]; exact a.peel 1
  have u := first_tail (j:=2) s (by decide)
  rw [show a.tail 2=a.P-a.b by omega,Int.mul_sub,Int.mul_comm a.b a.P] at u
  have p := pp s
  have v := Int.mul_le_mul_of_nonneg_left hb (Int.le_of_lt s.pos)
  have b := Int.mul_le_mul_of_nonneg_right (b_le s)
    (show 0 ≤ 3337*a.S-10000*a.P by have := s.rare;omega)
  have t := Int.mul_le_mul_of_nonneg_left s.rare (Int.le_of_lt p)
  have h : 10000*3337*(a.b*a.b) ≤ 3337*2637*(a.b*a.S) := by
    rw [Int.mul_left_comm a.b 10000,Int.mul_left_comm a.b 2637] at v
    omega
  rw [Int.mul_sub,Int.mul_sub,Int.mul_left_comm a.b 3337,Int.mul_left_comm a.b 10000,
    Int.mul_left_comm a.P 3337,Int.mul_left_comm a.P 10000,Int.mul_comm a.b a.P] at b
  rw [Int.mul_left_comm a.P 10000,Int.mul_left_comm a.P 3337] at t
  apply Int.le_of_mul_le_mul_left _ p
  rw [Int.mul_left_comm a.P (10000*3337),Int.mul_sub,Int.mul_add,
      Int.mul_left_comm a.P 7,Int.mul_add a.P,
      Int.mul_left_comm a.P (7*3337*3337),Int.mul_left_comm a.P (10000*2637)]
  omega

theorem single_bound {m : Int} (s : a.Setup) (cap : a.Caps m)
    (sm : 10000*m ≤ 2637*a.S) :
    157435*a.S ≤ 100000*total a+345000*m := by
  have p := s.pos
  have u : a.b ≤ m := cap 1
  have q := linear s (by omega)
  have v := cap 2
  have w := cap 3
  rw [formula s]
  omega

variable {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)}
variable {x y z : α}

theorem telescope (h : Hyp R N L) (c : R x z) (y : α) :
    total (ofPair L x y)+total (ofPair L y z) ≤ mean L z-mean L x := by
  simp only [total,ofPair,mapped,mean]
  rw [←plus,←minus]
  apply mono
  intro f hf
  have t := ((h.lists.exactList _).mp hf).respects c
  have k := clipped (show 1 ≤ V x y f+V y z f by unfold V; omega)
  unfold V at *
  omega

theorem bound (h : Hyp R N L)
    (a : mean L x < mean L y) (b : mean L y < mean L z)
    (xy : ¬R x y) (yz : ¬R y z) (xz : R x z) :
    31487*↑L.length ≤ 10000*(mean L z-mean L x)+69000*M R L y := by
  by_cases m : 10000*M R L y ≤ 2637*↑L.length
  · have w : Enumerates R (N-1+1) L := by rw [Int.sub_add_cancel];exact h.lists
    have i := (h.orientation a).1
    have j := (h.orientation b).1
    have c := Law.cap_at h.strict w i
    have d := Law.cap_at h.strict w j
    have k := single_bound (m:=M R L y) (h.prices a xy).setup
      (fun t => Int.le_trans (c t) (Int.min_le_right _ _)) (by
        simpa only [Pair.data,Pair.S_eq] using m)
    have v := single_bound (m:=M R L y) (h.prices b yz).setup
      (fun t => Int.le_trans (d t) (Int.min_le_left _ _)) (by
        simpa only [Pair.data,Pair.S_eq] using m)
    simp only [Pair.data,Pair.S_eq] at k v
    have t := telescope h xz y
    omega
  · have i := h.floor a
    have j := h.floor b
    omega

#print axioms Insertion.Middle.bound
end Insertion.Middle
