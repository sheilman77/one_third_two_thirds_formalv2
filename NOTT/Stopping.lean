import NOTT.StopTable

/- Appendix D before relaxation of the capped waits. These are
   statements about their exact extension sums. All denominators
   are cleared, including b in the third inequality. -/
namespace Insertion.Tables.Stop
open Coverage
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 20000
variable {q : Pair} {t : Target} {ps : List Panel}

theorem panel (s : q.law.Setup) (paid : Paid q) (ok : check t ps=true)
    (sub : ∀ {p}, p ∈ ps → p ∈ panels)
    (l : t.lo*q.law.b ≤ 1000*q.law.P) (r : 1000*q.law.P ≤ t.hi*q.law.b) :
    (t.m*q.law.b+1000*t.k*q.law.P)*q.law.S ≤ q.law.b*q.balance t.A t.fees := by
  obtain ⟨c,k⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨p,m,h⟩ := select s c l r
  have v := List.all_eq_true.mp k _ m
  simp only [row,Bool.and_eq_true,decide_eq_true_eq] at v
  obtain ⟨⟨e,f,j⟩,n⟩ := v
  have y := paid p (sub m) (Grid.upper h j)
  rw [←e,←f]
  exact Grid.affine h _ _ (Grid.combine h n y)

theorem flat (s : q.law.Setup) (paid : Paid q) (ok : check t ps=true)
    (sub : ∀ {p}, p ∈ ps → p ∈ panels) (k : t.k=0)
    (l : t.lo*q.law.b ≤ 1000*q.law.P) (r : 1000*q.law.P ≤ t.hi*q.law.b) :
    t.m*q.law.S ≤ q.balance t.A t.fees := by
  have h := panel s paid ok sub l r
  rw [k,Int.mul_zero,Int.zero_mul,Int.add_zero,Int.mul_comm t.m,
      Int.mul_assoc] at h
  exact Int.le_of_mul_le_mul_left h s.pos

structure Bounds (q : Pair) : Prop where
  first : 1000*q.law.P ≤ 8100*q.law.b →
    100*q.C + 26*q.Y 22 + 47*q.Y 2 + 20*q.Y 5 + 70*q.law.S ≤ 400*q.law.D
  second : 1000*q.law.P ≤ 8100*q.law.b →
    100*q.C + 23*q.X 22 + 20*q.Y 22 + 25*q.Y 2 + 20*q.Y 5 + 143*q.law.S ≤ 500*q.law.D
  third : 1000*q.law.P ≤ 10500*q.law.b →
    min (1170*q.law.b*q.law.S) ((1310*q.law.b-35*q.law.P)*q.law.S) ≤
      q.law.b*(2600*q.law.D-1000*q.C-140*q.Y 22)

theorem bounds (s : q.law.Setup) (paid : Paid q) : Bounds q := by
  have lo := begin_at s
  constructor
  · intro u
    have t := flat s paid first capI_mem rfl lo u
    simp only [one,Pair.balance,Int.zero_mul] at t
    omega
  · intro u
    have t := flat s paid second capII_mem rfl lo u
    simp only [two,Pair.balance,Int.zero_mul] at t
    omega
  · intro u
    by_cases g : 1000*q.law.P ≤ 4000*q.law.b
    · have t := flat s paid third capIIIa_mem rfl lo g
      simp only [three,Pair.balance,Int.zero_mul] at t
      apply Int.le_trans (Int.min_le_left _ _)
      rw [Int.mul_comm 1170,Int.mul_assoc]
      exact Int.mul_le_mul_of_nonneg_left (by omega) (Int.le_of_lt s.pos)
    · have t := panel s paid fourth capIIIb_mem (by change 4000*q.law.b ≤ _;omega) u
      apply Int.le_trans (Int.min_le_right _ _)
      apply Int.le_of_mul_le_mul_left _ (by decide : (0:Int)<60000000)
      rw [show 60000000*((1310*q.law.b-35*q.law.P)*q.law.S)=
          (78600000000*q.law.b+1000*(-2100000)*q.law.P)*q.law.S by ipoly,
        show 60000000*(q.law.b*(2600*q.law.D-1000*q.C-140*q.Y 22))=
          q.law.b*q.balance four.A four.fees by
          simp only [Pair.balance,four];ipoly]
      exact t

#print axioms Insertion.Tables.Stop.bounds
end Insertion.Tables.Stop
