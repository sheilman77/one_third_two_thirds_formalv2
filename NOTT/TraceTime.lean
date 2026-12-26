import NOTT.TraceFibers

/- The latest rank of a set of named points. This covers both ranks
   (singletons) and the last predecessor rank (possibly empty sets).
   While unfinished, the accumulated cost is precisely the number of
   exterior entries seen. -/
namespace Insertion.Trace
open Ideals Rank Finite Transfer Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 28000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {D : α → Prop} {a b : α} {p t q E : List α}

variable {U H : α → Prop}

def time (A : List α) (U : α → Prop) : Rate α :=
  ⟨0,fun H i => if ¬ Ideals.Sub U H ∧ Ideals.Sub U (fun j => H j ∨ j=i)
                 then ↑(card A H)+1 else 0,
   fun H => if Ideals.Sub U H then 0 else 1,fun _ => 0⟩

def Done (U : α → Prop) (f : α → Int) (z : Int) :=
  0 ≤ z ∧ (∀ j, U j → f j < z) ∧ (z=0 ∨ ∃ j, U j ∧ f j+1=z)

theorem length_parts (w : Roster A) (D : α → Prop) (v : p.Nodup) :
    card A (seen D p)+(ext D p).length=p.length := by
  induction p with
  | nil =>
    have h := card_eq A (seen D [])
    simp [seen,zero] at h
    simp [ext];omega
  | cons a p ih =>
    obtain ⟨n,d⟩ := List.nodup_cons.mp v
    have h := ih d
    by_cases u : D a
    · have b : drop (seen D (a::p)) a=seen D p := by
        funext i;apply propext;by_cases e : i=a
        · subst i;simp [drop,seen,n]
        simp [drop,seen,e]
      have q := card_drop w (show seen D (a::p) a from ⟨u,by simp⟩)
      rw [b] at q
      rw [←q,show ext D (a::p)=ext D p by simp [ext,u],List.length_cons];omega
    have b : seen D (a::p)=seen D p := by
      funext i;by_cases e : i=a
      · subst i;simp [seen,u]
      simp [seen,e]
    rw [b,show ext D (a::p)=a::ext D p by simp [ext,u],List.length_cons,List.length_cons];omega

theorem persists {z : Int} (n : a ∉ p) (s : Ideals.Sub U (seen D p)) (v : Done U (pos p) z) :
    Done U (pos (a::p)) z := by
  have g : ∀ i, U i → pos (a::p) i=pos p i := by
    intro i h
    have e : i ≠ a := fun t => n (t ▸ (s i h).2)
    rw [pos,if_neg e]
  refine ⟨v.1,fun i h => by rw [g _ h];exact v.2.1 i h,?_⟩
  rcases v.2.2 with h|⟨i,b,t⟩
  · exact Or.inl h
  exact Or.inr ⟨i,b,by rw [g _ b,t]⟩

theorem time_proof (w : Roster A) (U D : α → Prop) (v : p.Nodup) :
    (Ideals.Sub U (seen D p) → Done U (pos p) ((time A U).score D p)) ∧
    (¬Ideals.Sub U (seen D p) → (time A U).score D p=↑(ext D p).length) := by
  induction p with
  | nil =>
    refine ⟨?_,fun _ => rfl⟩
    intro s
    exact ⟨Int.le_refl 0,fun j u => False.elim (by simpa [seen] using (s j u).2),Or.inl rfl⟩
  | cons a p ih =>
    obtain ⟨n,d⟩ := List.nodup_cons.mp v
    obtain ⟨b,c⟩ := ih d
    have h : Ideals.Sub U (seen D (a::p)) ↔
        ∀ j, U j → seen D p j ∨ (D a ∧ j=a) := by
      constructor
      · intro s j t
        obtain ⟨i,k⟩ := s _ t
        rcases List.mem_cons.mp k with rfl|f
        · exact Or.inr ⟨i,rfl⟩
        exact Or.inl ⟨i,f⟩
      intro s j t
      rcases s _ t with g|⟨z,rfl⟩
      · exact ⟨g.1,List.mem_cons_of_mem _ g.2⟩
      exact ⟨z,by simp⟩
    have bonus : (time A U).bonus (ext D p) (seen D p)=0 := by simp [Rate.bonus,time]
    rw [Rate.score,bonus]
    by_cases s : Ideals.Sub U (seen D p)
    · have z := h.mpr (fun j q => Or.inl (s j q))
      refine ⟨fun _ => ?_,fun e => False.elim (e z)⟩
      simpa [time,s] using persists n s (b s)
    rw [c s]
    by_cases u : D a
    · have l : Ideals.Sub U (seen D (a::p)) ↔ Ideals.Sub U (fun j => seen D p j ∨ j=a) := by
        rw [h];simp only [u,true_and,Ideals.Sub]
      rw [if_pos u]
      constructor
      · intro f
        have k : U a := by
          apply Classical.byContradiction
          intro e
          exact s (fun j q => ((l.mp f) _ q).resolve_right (fun r => e (r ▸ q)))
        have e : (time A U).edge (seen D p) a = ↑(card A (seen D p))+1 :=
          if_pos ⟨s,l.mp f⟩
        have len := length_parts w D d
        rw [e,show (↑(ext D p).length:Int)+(↑(card A (seen D p))+1)=↑p.length+1 by omega]
        refine ⟨by omega,?_,Or.inr ⟨a,k,by simp [pos]⟩⟩
        intro j _
        have := below (a::p) j;simp only [List.length_cons] at this;omega
      intro f
      have e : (time A U).edge (seen D p) a=0 := if_neg (fun g => f (l.mpr g.2))
      rw [e,Int.add_zero,show ext D (a::p)=ext D p by simp [ext,u]]
    have e : ¬Ideals.Sub U (seen D (a::p)) := fun z => s (fun j f =>
      (h.mp z j f).resolve_right (fun y => u y.1))
    refine ⟨fun b => False.elim (e b),fun _ => ?_⟩
    rw [if_neg u,show (time A U).price (seen D p)=1 from if_neg s,
      show ext D (a::p)=a::ext D p by simp [ext,u],List.length_cons];omega

theorem time_done (w : Roster A) (h : All R p) (s : Ideals.Sub U D) :
    Done U (pos p) ((time A U).finish D p) := by
  have b := (time_proof w U D (distinct h.1)).1 (fun i v => ⟨s _ v,h.2 i⟩)
  rw [Rate.finish,show (time A U).bonus (ext D p) D=0 by simp [Rate.bonus,time],Int.add_zero]
  exact b

theorem rank_pay (w : Roster A) (h : All R p) (t : D a) :
    (time A (fun i => i=a)).finish D p=pos p a+1 := by
  have z := time_done w h (U:=fun i => i=a) (D:=D) (by rintro i rfl;exact t)
  have := z.2.1 a rfl
  have := (found p a).mpr (h.2 a)
  rcases z.2.2 with e|⟨i,rfl,v⟩
  · omega
  exact v.symm

theorem last_pay (w : Roster A) (d : Below R D) (h : All R p) (t : D a) :
    (time A (fun i => R i a)).finish D p=Rank.bottom R (pos p) a := by
  have z := time_done w h (U:=fun i => R i a) (D:=D) (fun i v => d i a t v)
  exact (Lower.eq (R:=R) (x:=a) (f:=pos p) ⟨z.1,z.2.1,z.2.2⟩).symm

#print axioms Insertion.Trace.rank_pay
#print axioms Insertion.Trace.last_pay
end
end Insertion.Trace
