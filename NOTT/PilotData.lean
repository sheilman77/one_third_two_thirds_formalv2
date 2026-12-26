import NOTT.PilotBridge
namespace Insertion.Pilot
open Transfer Score.Check
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 30000000

open Ranked Trace Ideals Classical
noncomputable section
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {K : Nat} {L : List (α → Int)} {g : Nat → α} {D : α → Prop}

open Finite
variable {x y : Key R D}

abbrev J := Fin 3
def pred (i j : J) := i=1 ∧ j=2
def bit (s : S) (i : J) := mask s &&& (2^i.val)=2^i.val
def pass (s t : S) (q : List J) : Bool :=
  decide (mask s &&& mask t=mask s) &&
  decide (q.Pairwise (fun i j => i≠j ∧ ¬(i=1 ∧ j=2))) &&
  [0,1,2].all (fun i : J => decide ((i ∈ q) ↔
    mask t &&& (2^i.val)=2^i.val ∧ ¬mask s &&& (2^i.val)=2^i.val))

def records (s t : S) : List (List J) :=
  (pool [0,1,2] 3).filter (pass s t)

def scoreOf (s : S) : List J → Int
  | [] => 0
  | i::q => scoreOf s q+(if i=2 then V else U)*(↑(depth s)+↑q.length+1)+
    (if i=1 ∧ mask s &&& 1 ≠ 1 ∧ (0:J) ∉ q then P else 0)

theorem tiny (i : J) : i=0 ∨ i=1 ∨ i=2 := by
  have h := i.isLt
  rcases (show i.val=0 ∨ i.val=1 ∨ i.val=2 by omega) with q|q|q
  · exact Or.inl (Fin.ext q)
  · exact Or.inr (Or.inl (Fin.ext q))
  exact Or.inr (Or.inr (Fin.ext q))

theorem checkedData (s t : S) (n : s≠t) :
    (records s t).Nodup ∧ (↑(records s t).length:Int)=ways s t ∧
    tally (records s t) (scoreOf s)=(increments s t).sum := by
  revert n
  cases s <;> cases t <;> decide +kernel

theorem fits {s t : S} {q : List J} :
    q ∈ records s t ↔ below s t ∧ Well pred q ∧
      ∀ i : J, i ∈ q ↔ bit t i ∧ ¬bit s i := by
  have z : Rank.Roster ([0,1,2] : List J) :=
    ⟨by decide,fun i => by simpa using tiny i⟩
  rw [records,List.mem_filter]
  simp only [pass,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true]
  constructor
  · rintro ⟨_,⟨u,l⟩,v⟩;exact ⟨u,l,fun i => v _ (z.covers i)⟩
  rintro ⟨h,k,b⟩
  have bound := size_mono (V:=fun _ => True) (U:=fun i => i ∈ q) (fun _ _ => trivial)
    ([0,1,2] : List J)
  rw [count_mem z (distinct k),whole] at bound
  exact ⟨includes z bound,⟨h,k⟩,fun i _ => b i⟩

#print axioms Insertion.Pilot.checkedData
end
end Insertion.Pilot
