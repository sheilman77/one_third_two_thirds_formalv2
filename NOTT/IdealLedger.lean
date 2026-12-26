import NOTT.IdealMatrix

/- Clearing all denominators. A common factor S! suffices because
   both every ideal-extension count and every atom are at most S. -/
namespace Insertion.Ideals
open Rank Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {U V H : α → Prop} {a b t : α}

variable {K : Nat} {L : List (α → Int)}

open Prefix
variable {f g : α → Int} {i : Nat}

open ToLedger
variable {g' : Nat → α} {p : Int} {z : Ledger.Data}

open Rank.One

def copies (L : List (α → Int)) := 10*base L.length

theorem copies_pos (L : List (α → Int)) : 0 < copies L :=
  Int.mul_pos (by decide) (base_pos _)

theorem tally_div {β : Type} {x : Int} (B : List β) (c : β → Int)
    (h : ∀ b, x ∣ c b) : x ∣ tally B c := by
  induction B with
  | nil => rw [nil];exact ⟨0,by simp⟩
  | cons b B ih => rw [cons];exact Int.dvd_add (h b) ih

theorem paid_div (R : α → α → Prop) (A : List α) (K : Nat) (L : List (α → Int))
    (z : Ledger.Data) (g : Nat → α) (j : Nat) :
    (↑L.length:Int) ∣ 1000000*Prefix.count L K
      (Prefix.charge (prob R A L) (back z g j) (prob R A L (ideal z g) (back z g j))) := by
  rw [Int.mul_comm]
  apply Int.dvd_trans _ (Int.dvd_mul_right _ _)
  apply tally_div;intro f;apply tally_div;intro i
  unfold Prefix.charge
  by_cases v : prob R A L (ideal z g) (back z g j) ≤ prob R A L (Prefix.cut f i) (back z g j)
  · rw [Int.min_eq_left v];exact divides _ _ _ _ _
  rw [Int.min_eq_right (by omega)]
  exact divides _ _ _ _ _

theorem atom_upper (L : List (α → Int)) (x y : α) : (Law.ofPair L x y).b ≤ ↑L.length := by
  simp only [Law.b,Law.freq,Law.ofPair,mapped]
  apply Int.le_trans (b:=tally L (fun _ => 1))
  · apply Finite.mono
    intro f _;unfold atom;split <;> decide
  rw [const,Int.mul_one];omega

theorem rate_clear (h : Hyp R (↑K) L) (a b : α) (v : mean L a < mean L b) :
    ∃ E, (Law.ofPair L a b).b*E=ToLedger.unit (copies L)*(Law.ofPair L a b).P*↑L.length := by
  by_cases q : R a b
  · have t : (Law.ofPair L a b).P=0 := by
      simp only [Law.P,Law.tail,Law.ofPair,mapped]
      apply Eq.trans _ (Finite.zero L)
      apply equal
      intro f hf
      have d := ((h.lists.exactList _).mp hf).respects q
      rw [V,if_neg (by omega)]
    exact ⟨0,by rw [t];simp⟩
  have t := (h.prices v q).setup.pos
  obtain ⟨x,e⟩ := base_div (n:=L.length) (c:=(Law.ofPair L a b).b) t (atom_upper _ _ _)
  refine ⟨10000000*x*(Law.ofPair L a b).P*↑L.length,?_⟩
  rw [ToLedger.unit,copies,e]
  ipoly

noncomputable def weight (R : α → α → Prop) (A : List α) (L : List (α → Int))
    (g : Nat → α) (z : Ledger.Data) (j : Nat) :=
  prob R A L (ideal z g) (back z g j)

noncomputable def value (R : α → α → Prop) (A : List α) (K : Nat) (L : List (α → Int))
    (g : Nat → α) (z : Ledger.Data) (j : Nat) :=
  1000000*Prefix.count L K (Prefix.charge (prob R A L) (back z g j) (weight R A L g z j)) / ↑L.length

noncomputable def complete (R : α → α → Prop) (A : List α) (K : Nat) (L : List (α → Int))
    (g : Nat → α) (z : Ledger.Data) : Ledger.Data :=
  { z with
    L := weight R A L g z
    G := value R A K L g z
    F := fun j => value R A K L g z j -
      (1000000*(mean L (g z.last)-mean L (back z g j))+550000*↑L.length)*
        (weight R A L g z j/↑L.length)
    C := fun j => ToLedger.unit (copies L)*(link R K L z g (j-1)).C }

theorem allocate (c : Layout R K L g' (copies L) z) (A : List α) :
    Record R K L g' (copies L) (complete R A K L g' z) (m L) (prob R A L) := by
  refine ⟨⟨c.hyp,c.many,c.top,c.pos,c.common,c.sorted,c.bounded,c.attained,c.maximal,
    c.maximum,c.time,c.wait,c.sentinel,c.bottom⟩,?_,fun _ _ => rfl,?_,?_,?_,?_⟩
  · change 10*m L=z.N
    rw [c.common,m,copies];ipoly
  · intro j _
    exact Int.mul_ediv_cancel' (paid_div R A K L z g' j)
  · intro j hj
    change (value R A K L g' z j -
      (1000000*(mean L (g' z.last)-mean L (back z g' j))+550000*↑L.length)*
        (weight R A L g' z j/↑L.length))*z.N =
      value R A K L g' z j*z.N-(z.T j+550000*z.N)*weight R A L g' z j
    have e : (↑L.length:Int) ∣ weight R A L g' z j := divides _ _ _ _ _
    generalize h : weight R A L g' z j / (↑L.length:Int) = r
    have r1 := Int.mul_ediv_cancel' e
    rw [h] at r1
    rw [←r1,c.time _ hj,c.common,ToLedger.unit]
    ipoly
  · intro k _;rfl
  · intro k hk _
    exact rate_clear c.hyp _ _ (c.ordered (i:=k) (by omega) hk)

#print axioms Insertion.Ideals.allocate
end Insertion.Ideals
