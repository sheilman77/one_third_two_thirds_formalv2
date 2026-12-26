import NOTT.SpacingTable
import NOTT.Relabel

namespace Insertion.Spacing
open Tables Rank Rank.One
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 24000

/-- Exact statement of the nine single-wait and the joint-wait
    estimates before truncation. -/
structure All (q : Pair) : Prop where
  line0 : Result q.law (max q.wx q.wy) goal0
  line4 : Result q.law (max q.wx q.wy) goal4
  line5 : Result q.law (max q.wx q.wy) goal5
  line6 : Result q.law (max q.wx q.wy) goal6
  line7 : Result q.law (max q.wx q.wy) goal7
  line1 : Result q.law (max q.wx q.wy) goal1
  line8 : Result q.law (max q.wx q.wy) goal8
  line9 : Result q.law (max q.wx q.wy) goal9
  line10 : Result q.law (max q.wx q.wy) goal10
  both : Result q.law (q.wx+q.wy) goal2

variable {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)}
variable {x y : α} {a : Law}

theorem selected (ord : Strict R) (ls : Enumerates R N L)
    (ne : x ≠ y) (s : (Law.ofPair L x y).Setup) (l : (Law.ofPair L x y).Local)
    (r : 1000*(Law.ofPair L x y).P ≤ 42000*(Law.ofPair L x y).b)
    (paid : Paid (Pair.data R N L x y)) : All (Pair.data R N L x y) := by
  have w : Enumerates R (N-1+1) L := by rwa [Int.sub_add_cancel]
  have v : ∀ p ∈ allSingles, Valid (Law.ofPair L x y) (max (W R L x) (W R L y)) (solo p) := by
    intro p f
    apply single ord w ne
    rw [←labels]
    exact List.mem_map.mpr ⟨p,f,rfl⟩
  have mem : ∀ p, p ∈ allSingles ↔ (((((((p ∈ group0 ∨ p ∈ group1) ∨ p ∈ group4) ∨
      p ∈ group5) ∨ p ∈ group6) ∨ p ∈ group7) ∨ p ∈ group8) ∨ p ∈ group9) ∨ p ∈ group10 := by
    intro p
    simp only [allSingles,List.mem_append]
  constructor
  · apply cover s l r space0
    intro p h
    exact v p ((mem p).mpr (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (h))))))))))
  · apply cover s l r space4
    intro p h
    exact v p ((mem p).mpr (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inr h))))))))
  · apply cover s l r space5
    intro p h
    exact v p ((mem p).mpr (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inr h)))))))
  · apply cover s l r space6
    intro p h
    exact v p ((mem p).mpr (Or.inl (Or.inl (Or.inl (Or.inl (Or.inr h))))))
  · apply cover s l r space7
    intro p h
    exact v p ((mem p).mpr (Or.inl (Or.inl (Or.inl (Or.inr h)))))
  · apply cover s l r space1
    intro p h
    exact v p ((mem p).mpr (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inr h)))))))))
  · apply cover s l r space8
    intro p h
    exact v p ((mem p).mpr (Or.inl (Or.inl (Or.inr h))))
  · apply cover s l r space9
    intro p h
    exact v p ((mem p).mpr (Or.inl (Or.inr h)))
  · apply cover s l r space10
    intro p h
    exact v p ((mem p).mpr (Or.inr h))
  · apply cover s l r space2
    intro p h
    exact joint_ok paid (jointGroup_mem h) (List.all_eq_true.mp joint_form p h)

def Vmax (q : Pair) := max q.wx q.wy

structure Gaps (q : Pair) : Prop where
  basic : Period.Floor q.law
  ratio : 9*Vmax q ≤ 100*q.law.D
  close : 45938*q.law.S ≤ 10000*q.law.D ∨ All q

theorem scale_gap (s : a.Setup) (d : Period.Slope a) {k : Int}
    (h : k*a.b ≤ 1000*a.P) :
    (4988000+975*k)*a.S ≤ 10000000*a.D := by
  have r := Int.mul_le_mul_of_nonneg_right
    (show (4988000+975*k)*a.b ≤ 1000*(4988*a.b+975*a.P) by rw [Int.add_mul,Int.mul_assoc 975];omega)
    (show 0 ≤ a.S by unfold Law.S;omega)
  have u := Int.mul_le_mul_of_nonneg_left d (by decide : (0:Int)≤1000)
  rw [Int.mul_assoc 1000] at r
  have v := Int.le_trans r u
  rw [Int.mul_comm _ a.b,Int.mul_assoc a.b,
    show 1000*(10000*a.b*a.D)=a.b*(10000000*a.D) by ipoly] at v
  exact Int.le_of_mul_le_mul_left v s.pos

theorem gaps (ord : Strict R) (ls : Enumerates R N L) (ne : x ≠ y)
    (ij : ¬R x y) (ji : ¬R y x) (s : (Law.ofPair L x y).Setup)
    (paid : Paid (Pair.data R N L x y)) : Gaps (Pair.data R N L x y) := by
  have l := Pair.distance_two ord ls ne ij ji
  obtain ⟨d,f⟩ := Period.global s l
  have w : Enumerates R (N-1+1) L := by rwa [Int.sub_add_cancel]
  refine (show (_ ∧ _) → Gaps (Pair.data R N L x y) from
    fun h => ⟨f,h.1,h.2⟩) ?_
  by_cases b : 1000*(Law.ofPair L x y).P ≤ 42000*(Law.ofPair L x y).b
  · have u := selected ord ls ne s l b paid
    have p := at_least_one ord w x
    have z : 0 ≤ (L.length:Int) := by omega
    have one := u.line0
    simp only [Result,goal0,Pair.data,Pair.S_eq] at one
    have t := one (by omega)
    exact ⟨by simp only [Vmax,Pair.data];omega, Or.inr u⟩
  · have u := Uniform.large_wait ord w ne s (by omega)
    have g := scale_gap s d (k:=42000) (by omega)
    exact ⟨u,Or.inl (by change 45938*(Law.ofPair L x y).S ≤ 10000*(Law.ofPair L x y).D;omega)⟩

#print axioms Insertion.Spacing.selected
#print axioms Insertion.Spacing.gaps
end Insertion.Spacing
