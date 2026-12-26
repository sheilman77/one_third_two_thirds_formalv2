import NOTT.Enumerate
import NOTT.Atom

/- A direct finite proof of the antichain mass inequality.
   Count the early positions in a down-set, and charge each except
   position zero to the preceding element. No flow theorem is needed. -/
namespace Insertion.Rank.Flow
open One Finite Classical Placement
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 18000

variable {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)}
variable {f : α → Int} {A I B : List α} {x y : α}

theorem reverse_wait (ord : Strict R) (ls : Enumerates R (N+1) L)
    (x : α) (p : Int → Int) :
    tally L (fun f => p (wait R f x)) =
    tally L (fun f => p (first R (N+1) f x-f x)) := by
  obtain ⟨E,d⟩ := erased ord ls x
  let v := fun e => sum (fun i => p (i+1)) (J x L e).toNat
  apply Eq.trans (assemble ord ls d _ v ?_)
  · symm
    apply assemble ord ls d
    intro e ge X
    unfold v
    rw [J_eq ord ls ge X,Int.toNat_natCast,evaluate X _ (fun i => p (↑(count X)-i)),
        reverse_sum p (↑(count X)),Int.sub_self,Int.zero_add]
    · simp only [Int.add_comm 1]
    · intro a ha
      rw [(times ord X ha).2,One.at_x,count_val]
      congr 1;omega
  · intro e ge X
    unfold v
    rw [J_eq ord ls ge X,Int.toNat_natCast,evaluate X _ (fun i => p (i+1))]
    intro a ha
    rw [(times ord X ha).1]

theorem roster (ls : Listing R N f) (x : α) : ∃ xs : List α, Roster xs := by
  let atN := fun k : Nat => if h : ∃ i, f i=k then choose h else x
  obtain ⟨ys,d,h⟩ := dedup ((List.range N.toNat).map atN)
  refine ⟨ys,d,?_⟩
  intro i
  have v := ls.bound i
  have q : (↑(f i).toNat:Int) = f i := by omega
  rw [h,List.mem_map]
  refine ⟨(f i).toNat,List.mem_range.mpr (by omega),?_⟩
  unfold atN
  rw [dif_pos (show ∃ j, f j = ↑(f i).toNat from ⟨i,q.symm⟩)]
  apply ls.unique
  exact Eq.trans (choose_spec (show ∃ j, f j = ↑(f i).toNat from ⟨i,q.symm⟩)) q

def Antichain (R : α → α → Prop) (A : List α) : Prop :=
  A.Nodup ∧ ∀ i ∈ A, ∀ j ∈ A, ¬R i j

theorem ideal (ord : Strict R) (ls : Listing R N f) (a : Antichain R A)
    (x : α) : ∃ I : List α, (A++I).Nodup ∧
      ∀ i ∈ A++I, ∀ j, R j i → j ∈ I := by
  obtain ⟨xs,d⟩ := roster ls x
  let P := fun i => ∃ j ∈ A, R i j
  let I := xs.filter (fun i => decide (P i))
  have spec : ∀ i, i ∈ I ↔ P i := by
    intro i
    simp [I,d.covers]
  refine ⟨I,List.pairwise_append.mpr ⟨a.1,List.Pairwise.filter _ d.unique,?_⟩,?_⟩
  · intro i hi j hj e
    obtain ⟨k,hk,p⟩ := (spec j).mp hj
    exact a.2 i hi k hk (e.symm ▸ p)
  · intro i hi j h
    apply (spec j).mpr
    rcases List.mem_append.mp hi with v|v
    · exact ⟨i,v,h⟩
    · obtain ⟨k,hk,p⟩ := (spec i).mp v
      exact ⟨k,hk,ord.trans h p⟩

theorem collision (ls : Listing R N f) (d : B.Nodup) (k : Int) :
    tally B (fun x => atom k (f x)) ≤ 1 := by
  by_cases v : ∃ i, f i=k
  · obtain ⟨i,rfl⟩ := v
    have q : (fun x => atom (f i) (f x)) = (fun x => if x=i then (1:Int) else 0) := by
      funext t
      simp only [atom,show f t=f i ↔ t=i from ⟨fun h => ls.unique h,fun h => by rw [h]⟩]
    rw [q,pick d]
    split <;> omega
  · have q : (fun x => atom k (f x)) = (fun _ : α => (0:Int)) := by
      funext t
      rw [atom,if_neg (fun h => v ⟨t,h⟩)]
    rw [q,Finite.zero];decide

noncomputable def last (R : α → α → Prop) (N : Int) (f : α → Int) (i : α) :=
  early (first R N f i - f i)

theorem late (ord : Strict R) (ls : Listing R N f) {i j : α} (r : R j i)
    (adj : f j+1=f i) : last R N f j=1 := by
  let X := window ord (ι:=id) ls j
  have q := X.upper.bounds i r
  unfold last early first
  rw [X.upper.eq]
  apply if_pos
  rcases X.upper.hit with v|⟨t,h,v⟩
  · have := ls.bound i;omega
  · have a := ls.respects h
    simp only [id_eq] at a
    omega

theorem pointwise (ord : Strict R) (ls : Listing R N f)
    (d : B.Nodup) (h : ∀ i ∈ B, ∀ j, R j i → j ∈ I) :
    tally B (fun i => early (wait R f i)) ≤ 1+tally I (last R N f) := by
  let charge := fun i j => last R N f j*atom (f j+1) (f i)
  have p : tally B (fun i => early (wait R f i)) ≤
        tally B (fun i => atom 0 (f i)+tally I (charge i)) := by
    apply mono
    intro i hi
    have free : 0 ≤ atom 0 (f i) := by unfold atom;split <;> omega
    have w : ∀ j, 0 ≤ charge i j := by
      intro j
      unfold charge last early atom
      split <;> split <;> decide
    have v : 0 ≤ tally I (charge i) := Finite.positive (fun j _ => w j)
    unfold early wait
    let X := window ord (ι:=id) ls i
    rw [X.lower.eq]
    split
    · rename_i e
      rcases X.lower.hit with g|⟨j,r,g⟩
      · rw [atom,if_pos (by omega)];omega
      · simp only [id_eq] at r
        have adj : f j+1=f i := by omega
        have inc : j ∈ I := h i hi j r
        have u : (1:Int) ≤ tally I (charge i) := by
          have g : charge i j = 1 := by
            unfold charge atom;rw [late ord ls r adj,if_pos adj.symm];rfl
          have b : ∀ J : List α, j ∈ J → (1:Int) ≤ tally J (charge i) := by
            intro J
            induction J with
            | nil => simp
            | cons k J ih =>
              intro e
              rw [cons]
              rcases List.mem_cons.mp e with rfl|e
              · have := Finite.positive (xs:=J) (f:=charge i) (fun t _ => w t)
                omega
              · have := ih e;have := w k;omega
          exact b I inc
        omega
    · omega
  rw [plus _ (fun i => atom 0 (f i)) (fun i => tally I (charge i)),swap B I charge] at p
  apply Int.le_trans p
  refine Int.add_le_add (collision ls d 0) ?_
  apply mono
  intro j _
  unfold charge
  rw [Finite.scale _ (last R N f j)]
  have w : 0 ≤ last R N f j := by unfold last early;split <;> omega
  simpa using Int.mul_le_mul_of_nonneg_left (collision ls d (f j+1)) w

theorem mass_bound (ord : Strict R) (ls : Enumerates R (N+1) L)
    (ne : L ≠ []) (a : Antichain R A) : tally A (M R L) ≤ ↑L.length := by
  by_cases z : A=[]
  · subst A;rw [nil];omega
  obtain ⟨i,_⟩ := List.exists_mem_of_ne_nil A z
  obtain ⟨f,hf⟩ := List.exists_mem_of_ne_nil L ne
  obtain ⟨I,d,h⟩ := ideal ord ((ls.exactList _).mp hf) a i
  have m := mono (xs:=L) (f:=fun f => tally (A++I) (fun i => early (wait R f i)))
    (g:=fun f => 1+tally I (last R (N+1) f))
    (fun f b => pointwise ord ((ls.exactList _).mp b) d h)
  rw [swap L (A++I) (fun f i => early (wait R f i)),plus _ (fun _ => 1),
    const,Int.mul_one,swap L I (last R (N+1))] at m
  change tally (A++I) (M R L) ≤ ↑L.length+tally I _ at m
  have k : (fun i => tally L (fun f => last R (N+1) f i)) = M R L := by
    funext j
    exact (reverse_wait ord ls j early).symm
  rw [k,append] at m
  omega

#print axioms Insertion.Rank.Flow.reverse_wait
#print axioms Insertion.Rank.Flow.mass_bound
end Insertion.Rank.Flow
