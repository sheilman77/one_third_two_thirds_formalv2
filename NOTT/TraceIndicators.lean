import NOTT.TraceTime

/- The remaining two types of features are Boolean. The first is
   charged when i arrives with j still absent. The second is charged
   once at the first exterior point or at the end if there is none. -/
namespace Insertion.Trace
open Ideals Rank Finite Transfer Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 28000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {D : α → Prop} {a b : α} {p t q E : List α}

variable {U H : α → Prop}

def precedes (i j : α) : Rate α :=
  ⟨0,fun K a => if a=i ∧ ¬K j then 1 else 0,fun _ => 0,fun _ => 0⟩

theorem order_score {i j : α} (v : D i) (t : D j) (n : i≠j) (d : p.Nodup) :
    (precedes i j).score D p =
    if i ∈ p ∧ (j ∉ p ∨ pos p i < pos p j) then 1 else 0 := by
  induction p with
  | nil => simp [Rate.score,precedes]
  | cons a p ih =>
    obtain ⟨b,c⟩ := List.nodup_cons.mp d
    rw [Rate.score,ih c]
    by_cases e : a=i
    · subst a
      have h : ¬ (↑p.length:Int) < pos p j := by have := below p j;omega
      simp [pos,precedes,v,b,seen,t,Ne.symm n,h]
    by_cases f : a=j
    · subst a
      have h := below p i
      simp [pos,precedes,t,n,e,h,b]
    simp [pos,precedes,e,Ne.symm e,Ne.symm f,Rate.bonus]
    
theorem order_pay {i j : α} (v : D i) (t : D j) (n : i≠j) (h : All R p) :
    (precedes i j).finish D p=if pos p i < pos p j then 1 else 0 := by
  rw [Rate.finish,order_score v t n (distinct h.1)]
  simp [precedes,Rate.bonus,h.2]

def event (H : α → Prop) : Rate α :=
  ⟨0,fun _ _ => 0,fun _ => 0,fun K => if H=K then 1 else 0⟩

def run (D : α → Prop) (p : List α) (x : α) :=
  seen D p x ∧ ∀ y ∈ p, ¬D y → pos p x < pos p y

theorem happens (h : ext D p≠[]) : ∃ j ∈ p, ¬D j := by
  obtain ⟨j,b⟩ := List.exists_mem_of_ne_nil _ h
  exact ⟨j,ext_iff.mp b⟩

theorem no_out (h : ext D p=[]) (i : α) (b : i ∈ p) : D i := by
  apply Classical.byContradiction
  intro n
  have y : i ∈ ext D p := ext_iff.mpr ⟨b,n⟩
  rw [h] at y;contradiction

theorem run_no (h : ext D p=[]) : run D p=seen D p := by
  funext i;apply propext
  exact ⟨And.left,fun t => ⟨t,fun j k n => False.elim (n (no_out h j k))⟩⟩

theorem run_old (v : a ∉ p) (h : ¬D a ∨ ext D p≠[]) : run D (a::p)=run D p := by
  funext i;apply propext
  by_cases e : i=a
  · subst i
    have b : ¬run D p a := fun r => v r.1.2
    have c : ¬run D (a::p) a := by
      intro r
      rcases h with n|k
      · exact n r.1.1
      obtain ⟨j,w,g⟩ := happens k
      have n : j ≠ a := fun q => v (q ▸ w)
      have t := r.2 j (List.mem_cons_of_mem _ w) g
      rw [pos,pos,if_pos rfl,if_neg n] at t
      have := below p j;omega
    simp [b,c]
  constructor
  · rintro ⟨⟨s,q⟩,t⟩
    refine ⟨⟨s,(List.mem_cons.mp q).resolve_left e⟩,?_⟩
    intro j b n
    have u := t j (List.mem_cons_of_mem _ b) n
    have w : j≠a := fun f => v (f ▸ b)
    simpa [pos,e,w] using u
  rintro ⟨s,t⟩
  refine ⟨⟨s.1,List.mem_cons_of_mem _ s.2⟩,?_⟩
  intro j b n
  rcases List.mem_cons.mp b with rfl|m
  · simpa [pos,e] using below p i
  have w : j≠a := fun f => v (f ▸ m)
  simpa [pos,e,w] using t j m n

theorem event_score (D H : α → Prop) (h : p.Nodup) :
    (event H).score D p=if ext D p=[] then 0 else if H=run D p then 1 else 0 := by
  induction p with
  | nil => simp [event,Rate.score,ext]
  | cons a p ih =>
    obtain ⟨n,s⟩ := List.nodup_cons.mp h
    rw [Rate.score,ih s]
    by_cases e : D a
    · rw [if_pos e,show ext D (a::p)=ext D p by simp [ext,e]]
      by_cases k : ext D p=[]
      · simp [event,k]
      rw [run_old n (Or.inr k)];simp [event]
    rw [if_neg e,show ext D (a::p)=a::ext D p by simp [ext,e],run_old n (Or.inl e)]
    by_cases k : ext D p=[]
    · rw [run_no k];simp [event,Rate.bonus,k]
    simp [event,Rate.bonus,k]

theorem event_pay (H D : α → Prop) (h : All R p) :
    (event H).finish D p=if H=run D p then 1 else 0 := by
  rw [Rate.finish,event_score _ _ (distinct h.1)]
  by_cases b : ext D p=[]
  · have e : run D p=D := by rw [run_no b];funext i;simp [seen,h.2 i]
    simp [event,Rate.bonus,e,b]
  simp [event,Rate.bonus,b]

#print axioms Insertion.Trace.order_pay
#print axioms Insertion.Trace.event_pay
end
end Insertion.Trace
