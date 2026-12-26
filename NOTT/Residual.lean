import NOTT.Clone

/- Wait tails, residual means and the common-ratio bound used to
   price all three capped penalties. -/
namespace Insertion.Rank.Wait
open One Finite Pair Placement
set_option autoImplicit false
set_option maxHeartbeats 6500000
set_option maxRecDepth 18000
variable {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)} {f : α → Int}
variable {x : α}

noncomputable def rem (R : α → α → Prop) (L : List (α → Int)) (x : α) (k : Int) :=
  tally L (fun f => pos (wait R f x-k))

theorem bounds (ord : Strict R) (g : Listing R N f) (x : α) :
    1 ≤ wait R f x ∧ wait R f x ≤ N := by
  let X := window ord (ι:=id) g x
  rw [wait,X.lower.eq]
  have h := X.lower.floor
  have t := g.bound x
  rcases X.lower.hit with v|⟨i,p,v⟩
  · omega
  · have q := g.respects p
    simp only [id_eq] at q
    omega

theorem base (ord : Strict R) (ls : Enumerates R N L) (x : α) :
    survival R L x 1 = ↑L.length ∧ rem R L x 0=W R L x ∧
    capped R L x 1=↑L.length ∧ survival R L x 2=↑L.length-M R L x := by
  have b : ∀ f ∈ L, 1 ≤ wait R f x :=
    fun f h => (bounds ord ((ls.exactList f).mp h) x).1
  have c : (L.length:Int) = tally L (fun _ => 1) := by rw [const,Int.mul_one]
  rw [c]
  refine ⟨?_,?_,?_,?_⟩
  · apply equal
    intro f h;rw [if_pos (b f h)]
  · apply equal
    intro f h;have := b f h;unfold pos;omega
  · apply equal
    intro f h;have := b f h;omega
  · unfold M
    rw [← minus]
    apply equal
    intro f h
    have := b f h
    unfold early
    split <;> split <;> omega

theorem split_wait (R : α → α → Prop) (L : List (α → Int)) (x : α) (k : Nat) :
    rem R L x ↑k = W R L x-capped R L x k := by
  unfold W capped
  rw [←minus]
  apply equal
  intro f _
  unfold pos;omega

theorem peel (R : α → α → Prop) (L : List (α → Int)) (x : α) (k : Int) :
    rem R L x k = survival R L x (k+1)+rem R L x (k+1) := by
  unfold survival rem
  rw [←plus]
  apply equal
  intro f _
  unfold pos; split <;> omega

theorem maxed (ord : Strict R) (ls : Enumerates R N L) (x : α) {j : Int}
    (p : N ≤ j) : rem R L x j = 0 := by
  refine Eq.trans ?_ (Finite.zero L)
  apply equal
  intro f h
  have := bounds ord ((ls.exactList _).mp h) x
  unfold pos;omega

theorem estimate (ord : Strict R) (ls : Enumerates R N L)
    (v : Concave (survival R L x)) {k : Int} (p : 0 ≤ k) :
    ↑L.length*rem R L x k ≤ survival R L x (k+1)*W R L x := by
  have h : ∀ j, 0 ≤ j → survival R L x 1*survival R L x (k+j+1) ≤
      survival R L x (k+1)*survival R L x (j+1) := by
    intro j hj
    rw [show k+j+1=k+1+(j+1)-1 by omega]
    exact v.products (by omega) (by omega)
  have y := Law.backwards (fun j => survival R L x 1*rem R L x (k+j) ≤
    survival R L x (k+1)*rem R L x j) 0 N
    (fun j hj => by
      dsimp -failIfUnchanged only
      rw [maxed (j:=k+j) ord ls x (by omega),maxed ord ls x hj,Int.mul_zero,Int.mul_zero]
      exact Int.le_refl _)
    (fun j hj ih => by
      dsimp -failIfUnchanged only at ih ⊢
      rw [peel _ _ _ (k+j),peel _ _ _ j,Int.mul_add,Int.mul_add, Int.add_assoc k j 1]
      exact Int.add_le_add (by rw [←Int.add_assoc];exact h j hj) ih)
  dsimp -failIfUnchanged only at y
  rw [Int.add_zero,(base ord ls x).1,(base ord ls x).2.1] at y
  exact y

theorem ratios (ord : Strict R) (ls : Enumerates R N L)
    (v : Concave (survival R L x)) (k : Nat) :
    W R L x*(W R L x-capped R L x (k+1)) ≤
      (W R L x-↑L.length)*(W R L x-capped R L x k) := by
  have q := estimate ord ls v (Int.ofNat_nonneg k)
  rw [←split_wait,←split_wait,Int.natCast_succ,Int.sub_mul]
  have f := congrArg (W R L x*·) (peel R L x (↑k))
  simp only [Int.mul_add] at f
  rw [Int.mul_comm (survival _ _ _ _)] at q
  omega

theorem mass_upper (ord : Strict R) (ls : Enumerates R N L)
    (v : Concave (survival R L x)) :
    M R L x * W R L x ≤ (L.length:Int)*↑L.length := by
  have q : ↑L.length*rem R L x 1 ≤ survival R L x 2*W R L x :=
    estimate ord ls v (by decide : (0:Int) ≤ 1)
  rw [(base ord ls x).2.2.2,show rem R L x 1=W R L x-capped R L x 1 from
    split_wait _ _ _ 1,(base ord ls x).2.2.1,Int.mul_sub,Int.sub_mul] at q
  omega

theorem cap_nonneg (ord : Strict R) (ls : Enumerates R N L)
    (x : α) (k : Nat) : 0 ≤ capped R L x k := by
  apply Finite.positive
  intro f hf
  have := bounds ord ((ls.exactList _).mp hf) x
  omega

#print axioms Insertion.Rank.Wait.ratios
#print axioms Insertion.Rank.Wait.mass_upper
end Insertion.Rank.Wait
