import NOTT.LeafRule
set_option backward.isDefEq.respectTransparency false

/- The coefficient space used in the external combination. The two
   auxiliary variables are eliminated by exact identities before flooring.
   Repeated variables in a row are allowed. -/
namespace Insertion.Rows
open Rank Finite Ideals Classical Tree Certificate
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 10000000

inductive Var
  | total
  | field (f : Field)
  | start (z : Nat)
  | stop (z : Nat)
  deriving DecidableEq

abbrev Form := List (Var × Int)
abbrev Values := Var → Int

def value (v : Values) (f : Form) := tally f (fun a => a.2*v a.1)
def atVar (f : Form) (i : Var) := tally f (fun a => if i=a.1 then a.2 else 0)
def times (c : Int) (f : Form) := f.map (fun p => (p.1,c*p.2))

theorem times_value (v : Values) (c : Int) (f : Form) :
    value v (times c f)=c*value v f := by
  unfold value times
  rw [mapped,←scale]
  apply equal
  intro a _
  exact Int.mul_assoc _ _ _

theorem append_value (v : Values) (f g : Form) : value v (f++g)=value v f+value v g :=
  Finite.append _ _ _

theorem dense (v : Values) {xs : List Var} (d : xs.Nodup) (f : Form)
    (s : ∀ a∈f, a.1∈xs) :
    value v f=tally xs (fun i => atVar f i*v i) := by
  unfold value atVar
  have id : ∀ i, tally f (fun a => if i=a.1 then a.2 else 0)*v i =
      tally f (fun a => if i=a.1 then a.2*v a.1 else 0) := by
    intro i
    rw [Int.mul_comm,←scale]
    apply equal
    intro a _
    by_cases h : i=a.1
    · subst i;simp [Int.mul_comm]
    simp [h]
  simp only [id]
  rw [swap xs f (fun i a => if i=a.1 then a.2*v a.1 else 0)]
  apply equal
  intro a t
  have h := pick d a.1 (a.2*v a.1)
  rw [if_pos (s a t)] at h
  refine h.symm.trans ?_
  apply equal;intro i _
  by_cases r : i=a.1 <;> simp [r]

def Same (f g : Form) := ∀ i ∈ (f++g).map Prod.fst, atVar f i=atVar g i

theorem Same.values {f g : Form} (e : Same f g) (v : Values) : value v f=value v g := by
  obtain ⟨xs,d,m⟩ := dedup ((f++g).map Prod.fst)
  have a : ∀ p∈f, p.1∈xs := fun p h => (m _).mpr (List.mem_map.mpr
    ⟨p,List.mem_append.mpr (Or.inl h),rfl⟩)
  have b : ∀ p∈g, p.1∈xs := fun p h => (m _).mpr (List.mem_map.mpr
    ⟨p,List.mem_append.mpr (Or.inr h),rfl⟩)
  rw [dense v d f a,dense v d g b]
  exact equal fun i h => by rw [e i ((m _).mp h)]

def checkedRow (I : List Field) (y : Line) : Form :=
  (.total,y.coeffs.term-y.allowance)::I.map (fun f => (.field f,y.coeffs.coeff f))

def mix (B : List (Int × Form)) := B.flatMap (fun p => times p.1 p.2)

def ValidMix (permits : Form → Prop) (target : Form) :=
  ∃ B : List (Int × Form), (∀ p ∈ B, 0≤p.1 ∧ permits p.2) ∧ Same target (mix B)

theorem ValidMix.sound {P : Form → Prop} {f : Form} (h : ValidMix P f) {v : Values}
    (valid : ∀ t, P t → value v t≤0) : value v f≤0 := by
  obtain ⟨B,d,e⟩ := h
  rw [e.values,value,mix,flat,←Finite.zero B]
  apply Finite.mono
  intro p m
  obtain ⟨a,b⟩ := d p m
  change value v (times p.1 p.2)≤0
  rw [times_value]
  have q := Int.mul_le_mul_of_nonneg_left (valid _ b) a
  rwa [Int.mul_zero] at q

#print axioms Insertion.Rows.ValidMix.sound
end
end Insertion.Rows
