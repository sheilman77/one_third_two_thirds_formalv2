import NOTT.Padding

/- An extra point above y turns the event f(y)-f(x) < j into a
   rank difference exactly j, provided there is room at the top. -/
namespace Insertion.Rank.Cumulative
open One Finite Placement
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 22000

variable {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)} {x y : α}

def rel (R : α → α → Prop) (y : α) : Option α → Option α → Prop
  | none,_ => False
  | some i,none => i=y ∨ R i y
  | some i,some j => R i j

theorem strict (ord : Strict R) (y : α) : Strict (rel R y) := by
  constructor
  · intro i;cases i
    · exact id
    · exact ord.irrefl _
  · intro i j k h t
    cases i <;> cases j <;> cases k <;> simp only [rel] at *
    all_goals try contradiction
    · right
      rcases t with rfl|t
      · exact h
      · exact ord.trans h t
    · exact ord.trans h t

open Clone (RestOf mark names)
theorem old (R : α → α → Prop) (y : α) :
    induced (rel R y) none=(names α).ren R := by
  funext i j
  obtain ⟨_|a,h⟩ := i
  · contradiction
  obtain ⟨_|b,t⟩ := j
  · contradiction
  rfl

variable {e : RestOf α → Int}
theorem endpoints (d : Listing (induced (rel R y) none) N e)
    (X : Slots (rel R y) N e) :
    X.lo=e (mark y)+1 ∧ X.hi=N+1 := by
  constructor
  · have u := X.lower.bounds (mark y) (show rel R y (mark y).val none from Or.inl rfl)
    rcases X.lower.hit with a|⟨i,p,a⟩
    · have := d.bound (mark y);omega
    obtain ⟨_|b,t⟩ := i
    · contradiction
    change b=y ∨ R b y at p
    change e (mark b)+1=X.lo at a
    rcases p with rfl|q
    · exact a.symm
    · have := d.respects (i:=mark b) (j:=mark y) q
      omega
  · rcases X.upper.hit with a|⟨i,p,_⟩
    · exact a
    · exact False.elim p

theorem slots (d : Listing (induced (rel R y) none) N e)
    (X : Slots (rel R y) N e) (x : α) (j : Int) (u : 1 ≤ j) :
    tally (fiber X) (fun f => atom j (V (some x) none f)) =
    if e (mark y) < e (mark x)+j ∧ e (mark x)+j ≤ N then 1 else 0 := by
  obtain ⟨a,b⟩ := endpoints d X
  rw [evaluate X _ (fun i => atom j (X.lo-e (mark x)+i))]
  · unfold atom
    rw [delta_sum,count_val]
    split <;> split <;> omega
  · intro v _
    change atom j (insert none e v none-insert none e v (mark x).val)=_
    rw [at_x,at_old]
    unfold shift flag atom
    split <;> split <;> split <;> omega

theorem distribution (ord : Strict R) (ls : Enumerates R N L)
    {B : List (Option α → Int)} (bs : Enumerates (rel R y) (N+1) B)
    (x : α) (j : Int) (u : 1 ≤ j) (t : ∀ f ∈ L, f x+j ≤ N) :
    (Law.ofPair B (some x) none).freq j = (Law.ofPair L x y).cdf (j-1) := by
  have d : Enumerates (induced (rel R y) none) N ((names α).lifts L) := by
    rw [old];exact (names α).all ls
  simp only [Law.ofPair,Law.freq,Law.cdf,mapped]
  rw [assemble (strict ord y) bs d _
    (fun e => if e (mark y) < e (mark x)+j ∧ e (mark x)+j ≤ N then 1 else 0)
    (fun e g X => slots g X x j u)]
  rw [Rename.lifts,mapped]
  apply equal
  intro f h
  change (if f y < f x+j ∧ f x+j ≤ N then 1 else 0) = _
  have := t f h
  unfold V
  split <;> split <;> omega

theorem cross (ks : KahnSaks) (ord : Strict R) (ls : Enumerates R N L)
    (ne : L ≠ []) (x y : α) (j : Int) (u : 1 ≤ j)
    (t : ∀ f ∈ L, f x+(j+2) ≤ N) :
    (Law.ofPair L x y).cdf (j-1)*(Law.ofPair L x y).cdf (j+1) ≤
    (Law.ofPair L x y).cdf j*(Law.ofPair L x y).cdf j := by
  have d : Enumerates (induced (rel R y) none) N ((names α).lifts L) := by
    rw [old];exact (names α).all ls
  obtain ⟨B,v,_⟩ := add_label (strict ord y) d (by simp [Rename.lifts,ne])
  have q := ks (strict ord y) v (some x) none (by simp) j u
  rw [distribution ord ls v x j u (fun f h => by have := t f h;omega),
    distribution ord ls v x (j+2) (by omega) t,
    distribution ord ls v x (j+1) (by omega) (fun f h => by have := t f h;omega),
    show j+1-1=j by omega,show j+2-1=j+1 by omega] at q
  exact q

#print axioms Insertion.Rank.Cumulative.distribution
#print axioms Insertion.Rank.Cumulative.cross
end Insertion.Rank.Cumulative
