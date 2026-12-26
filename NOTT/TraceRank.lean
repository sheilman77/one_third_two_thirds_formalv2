import NOTT.TraceKeys

/- The reversed-word convention agrees with zero-based Rank.Listing.
   A full listing determines a unique word, also when no labels occur. -/
namespace Insertion.Trace
open Ideals Rank Finite Transfer Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 28000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {D : α → Prop} {a b : α} {p t q E : List α}

def pos : List α → α → Int
  | [],_ => -1
  | a::p,i => if i=a then ↑p.length else pos p i

theorem below (p : List α) (i : α) : pos p i<↑p.length := by
  induction p with
  | nil => simp [pos]
  | cons a p ih => rw [pos,List.length_cons];split <;> omega

theorem found (p : List α) (i : α) : 0 ≤ pos p i ↔ i ∈ p := by
  induction p with
  | nil => simp [pos]
  | cons a p ih =>
    by_cases e : i=a <;> simp [pos,e,ih]

theorem missing (h : a ∉ p) : pos p a= -1 := by
  induction p with
  | nil => rfl
  | cons i p ih =>
    rw [List.mem_cons,not_or] at h
    rw [pos,if_neg h.1,ih h.2]

theorem pos_inj (u : p.Nodup) (v : t.Nodup) (e : pos p=pos t) : p=t := by
  induction p generalizing t with
  | nil =>
    cases t with
    | nil => rfl
    | cons a t =>
      have q := congrFun e a
      simp [pos] at q
  | cons i p ih =>
    cases t with
    | nil =>
      have q := congrFun e i
      simp [pos] at q
    | cons a t =>
      have q := congrFun e i
      have r := congrFun e a
      obtain ⟨b,c⟩ := List.nodup_cons.mp u
      obtain ⟨h,k⟩ := List.nodup_cons.mp v
      by_cases j : i=a
      · subst a
        congr 1
        apply ih c k
        funext z
        by_cases s : z=i
        · subst z;rw [missing b,missing h]
        simpa [pos,s] using congrFun e z
      have := below t i
      have := below p a
      rw [pos,pos,if_pos rfl,if_neg j] at q
      rw [pos,pos,if_pos rfl,if_neg (Ne.symm j)] at r
      omega

theorem word_of (o : Strict R) (w : Roster A) (d : Well R p) :
    Word R A (fun i => i ∈ p) (pos p) := by
  induction p with
  | nil =>
    exact blank R A (by simp)
  | cons a p ih =>
    let U := fun i => i ∈ a::p
    obtain ⟨b,c⟩ := List.pairwise_cons.mp d
    have e : Peak R U a := by
      refine ⟨by simp [U],?_⟩
      intro i v
      rcases List.mem_cons.mp v with rfl|h
      · exact o.irrefl _
      exact (b _ h).2
    have f : drop U a=(fun i => i ∈ p) := by
      funext i;apply propext
      exact ⟨fun h => (List.mem_cons.mp h.1).resolve_left h.2,
        fun h => ⟨List.mem_cons_of_mem _ h,Ne.symm (b _ h).1⟩⟩
    have j : Ideals.put A U a (pos p)=pos (a::p) := by
      have g : card A U=p.length+1 := count_mem w (distinct d)
      funext i
      rw [Ideals.put,g,pos]
      split <;> omega
    rw [←j]
    exact extend_one w e (by rw [f];exact ih c)

theorem from_word (w : Roster A) {U : α → Prop} {f : α → Int} (d : Word R A U f) :
    ∃ p, Well R p ∧ (∀ i, i ∈ p ↔ U i) ∧ pos p=f := by
  suffices ∀ m V g, card A V=m → Word R A V g →
    ∃ p, Well R p ∧ (∀ i, i ∈ p ↔ V i) ∧ pos p=g from this _ _ _ rfl d
  intro m
  induction m with
  | zero =>
    intro V g v b
    have e : ∀ i, ¬ V i := by intro i h;have := b.inRange _ h;omega
    refine ⟨[],by simp [Well],by simp [e],?_⟩
    funext i;exact (b.off i (e i)).symm
  | succ m ih =>
    intro V g v b
    obtain ⟨a,h,e⟩ := b.onto (↑(card A V)-1) (by omega) (by omega)
    have r := card_drop w h
    obtain ⟨p,k,j,z⟩ := ih _ _ (by omega : card A (drop V a)=m) (trim w b h e)
    have l := last_peak b h e
    have q : p.length=m := by
      have u := count_mem w (distinct k)
      rw [show (fun i => i ∈ p)=drop V a from funext (fun i => propext (j i))] at u
      omega
    refine ⟨a::p,List.pairwise_cons.mpr ⟨?_,k⟩,?_,?_⟩
    · intro i hi
      have s := (j i).mp hi
      exact ⟨Ne.symm s.2,l.2 i s.1⟩
    · intro i
      by_cases t : i=a
      · subst i;simp [h]
      simp [t,j,drop]
    · funext i
      rw [pos]
      by_cases t : i=a
      · subst i;rw [if_pos rfl];omega
      rw [if_neg t,z,snip]
      by_cases g1 : V i
      · rw [if_pos (show drop V a i from ⟨g1,t⟩)]
      rw [if_neg (fun s => g1 s.1),b.off _ g1]

def All (R : α → α → Prop) (p : List α) := Well R p ∧ ∀ i, i ∈ p

theorem listing (o : Strict R) (w : Roster A) (h : All R p) :
    Listing R (↑A.length) (pos p) := by
  have d := word_of o w h.1
  rw [show (fun i => i ∈ p)=(fun _ => True) from funext (fun i => propext (iff_true_intro (h.2 i)))] at d
  refine ⟨Int.ofNat_nonneg _,fun i => by rw [←whole A];exact d.inRange _ trivial,
    fun {i j} => d.inject i j trivial trivial,?_,fun {i j} => d.order _ _ trivial trivial⟩
  intro i b c
  rw [←whole A] at c
  obtain ⟨x,_,e⟩ := d.onto _ b c
  exact ⟨x,e⟩

theorem represent (w : Roster A) {f : α → Int} (d : Listing R (↑A.length) f) :
    ∃ p, All R p ∧ pos p=f := by
  have u : Word R A (fun _ => True) f := by
    refine ⟨by simp,fun i _ => ?_,fun _ _ _ _ => d.unique,?_,fun _ _ _ _ => d.respects⟩
    · rw [whole];exact d.bound i
    intro i b c;rw [whole] at c
    obtain ⟨x,e⟩ := d.full _ b c;exact ⟨x,trivial,e⟩
  obtain ⟨p,h,j,e⟩ := from_word w u
  exact ⟨p,⟨h,fun i => (j i).mpr trivial⟩,e⟩

#print axioms Insertion.Trace.represent
end
end Insertion.Trace
