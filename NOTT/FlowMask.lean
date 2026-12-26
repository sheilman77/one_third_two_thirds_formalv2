import NOTT.OrdinaryRows
set_option backward.isDefEq.respectTransparency false

/- Relate the forward recursion for suffix counts to the binary masks. -/
namespace Insertion.Rows
open Rank Rank.One Finite Ideals Classical Tree Certificate
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 12000000
variable {d : List Nat} {r n i j k z : Nat}

def ready (d : List Nat) (z i : Nat) :=
  z.testBit i≠true ∧ z &&& d.getD i 0=d.getD i 0

def flowRow (d : List Nat) (z : Nat) : Form :=
  (startVar z,1)::(lam z,-1)::(List.range d.length).map
    (fun i => (startVar (z ||| 2^i),if ready d z i then -1 else 0))

namespace Scene
variable (s : Scene d r)

theorem known (z : Nat) : Ideals.Sub (s.labels z) s.D := by
  rintro _ ⟨i,t,_,rfl⟩
  exact ⟨i,t,rfl⟩

theorem startVar_eq (z : Nat) : s.data (startVar z)=s.start z := rfl
theorem lam_eq (z : Nat) : s.data (lam z)=s.stop z := rfl

theorem decode (e : z ∈ ideals d) : ∃ x : Quota s.R s.g d.length, code x=z := by
  apply all_codes s.prof s.room
  rwa [s.shape]

theorem ideal (e : z ∈ ideals d) : Below s.R (s.labels z) := by
  obtain ⟨x,rfl⟩ := s.decode e
  unfold labels
  rw [members_code]
  exact x.ideal

theorem index (h : i<d.length) : s.labels z (s.g i) ↔ z.testBit i=true :=
  denote s.prof s.room h

theorem before_eq (h : i<d.length) :
    s.labels (d.getD i 0)=preds s.R (s.g i) := by
  rw [s.letter h]
  exact pred_set s.prof h

theorem next (h : i<d.length) :
    Available s.R (rest (s.labels z)) (s.g i) ↔ ready d z i := by
  rw [Available,Ideals.rest,ready,s.index h,contained]
  constructor
  · rintro ⟨a,b⟩
    refine ⟨a,?_⟩
    intro j t
    have p : j<i := (digit_bit.mp (by rwa [s.letter h] at t : (digit s.R s.g i).testBit j=true)).1
    rw [←s.index (Nat.lt_trans p h)]
    exact Classical.byContradiction (fun v => b (s.g j) v (by
      rw [s.letter h] at t
      exact (digit_bit.mp t).2))
  rintro ⟨a,b⟩
  refine ⟨a,?_⟩
  intro x v q
  change preds s.R (s.g i) x at q
  rw [←s.before_eq h] at q
  obtain ⟨j,l,t,rfl⟩ := q
  exact v ((s.index l).mpr (b j t))

theorem enlarge (h : i<d.length) :
    drop (rest (s.labels z)) (s.g i) = rest (s.labels (z ||| 2^i)) := by
  funext a
  apply propext
  simp only [drop,Ideals.rest,labels,members,Nat.testBit_or,Bool.or_eq_true,Nat.testBit_two_pow,decide_eq_true_eq]
  constructor
  · rintro ⟨w,v⟩ ⟨j,l,t,rfl⟩
    rcases t with t|rfl
    · exact w ⟨j,l,t,rfl⟩
    exact v rfl
  intro w
  constructor
  · rintro ⟨j,l,t,rfl⟩
    exact w ⟨j,l,Or.inl t,rfl⟩
  rintro rfl
  exact w ⟨i,h,Or.inr rfl,rfl⟩

theorem prefix_unique : ((List.range d.length).map s.g).Nodup := by
  apply List.pairwise_map.mpr
  apply List.Pairwise.imp_of_mem _ List.nodup_range
  intro i j a t q e
  exact q (inject s.prof (s.valid (List.mem_range.mp a)) (s.valid (List.mem_range.mp t)) e)

theorem suffix_step (z : Nat) :
    s.start z=s.stop z+tally (List.range d.length)
      (fun i => if ready d z i then s.start (z ||| 2^i) else 0) := by
  unfold start stop
  rw [recursion _ _ _ _ s.D]
  congr 1
  have e : ∀ x, x ∈ (List.range d.length).map s.g ↔ s.D x := by
    intro x
    simp [D,Tree.named]
  rw [restricted_sum s.roster s.prefix_unique e (Ideals.named s.R s.A s.K s.L s.D (Ideals.rest (s.labels z))) (fun a v => if_neg v),mapped]
  apply equal
  intro i u
  have h := List.mem_range.mp u
  rw [Ideals.named,if_pos (show s.D (s.g i) from ⟨i,h,rfl⟩)]
  by_cases q : ready d z i
  · rw [if_pos q,take_next _ _ _ ((s.next h).mpr q),s.enlarge h]
  rw [if_neg q]
  exact if_neg (fun t => q ((s.next h).mp t))

theorem conserve (z : Nat) : value s.data (flowRow d z)=0 := by
  rw [value,flowRow,Finite.cons,Finite.cons,mapped]
  have h := s.suffix_step z
  simp only [startVar_eq,lam_eq]
  have q : tally (List.range d.length)
      (fun i => (if ready d z i then (-1:Int) else 0)*s.start (z ||| 2^i)) =
      -1*tally (List.range d.length) (fun i => if ready d z i then s.start (z ||| 2^i) else 0) := by
    rw [←scale]
    apply equal;intro i _
    split <;> simp
  rw [q]
  omega

#print axioms Insertion.Rows.Scene.conserve
end Scene
end
end Insertion.Rows
