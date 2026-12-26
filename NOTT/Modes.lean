import NOTT.WordIdeals
set_option backward.isDefEq.respectTransparency false
/- Executable tree, with semantic promises for each of the eight modes. -/
namespace Insertion.Tree
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 8000


def allowed (r z : Nat) : Bool :=
  if r=7 then (z &&& 1 != 0) && (z &&& 6 != 0)
  else decide ((if r=0 then 0 else if r=5 then 4 else if r=2 ∨ r=6 then 2 else 1) ≤ z)

def moves (d : List Nat) (r z : Nat) : List Nat :=
  if r=0 then (if z=0 then [0,3] else [0])
  else if r=3 ∧ d++[z]=[0,0,1] then [1,7]
  else if r=1 ∧ z=1 ∧ d.length=3 then [4,5,6]
  else if (r=1 ∨ r=4) ∧ z=1 then [3]
  else if r=6 ∧ (z=2 ∨ z=3) then [2]
  else [r]

abbrev Node := List Nat × Nat

def children (d : List Nat) (r : Nat) : List Node :=
  ((ideals d).filter (allowed r)).flatMap
    fun z => (moves d r z).map (fun s => (d++[z],s))

def Future (c : Nat → Nat) (K n : Nat) (p : Nat → Prop) :=
  ∃ i, n≤i ∧ i<K ∧ p (c i)

def Remaining (c : Nat → Nat) (K n b : Nat) :=
  ∀ i, n≤i → i<K → b ≤ c i

def Side (z : Nat) := z=2 ∨ z=3

def Start (c : Nat → Nat) := c 0=0 ∧ c 1=0 ∧ c 2=1

def Alone (c : Nat → Nat) (K : Nat) :=
  Start c ∧ Remaining c K 3 2

def PairStart (c : Nat → Nat) (K : Nat) :=
  Start c ∧ c 3=1 ∧ Remaining c K 4 2

def NoTwo (c : Nat → Nat) (K : Nat) :=
  Alone c K → ∀ i, 3≤i → i<K → allowed 7 (c i) = true

inductive Valid (c : Nat → Nat) (K n : Nat) : Nat → Prop
  | zero (req : Future c K n (·=0)) : Valid c K n 0
  | done (rem : Remaining c K n 1) : Valid c K n 3
  | one (lo : 3≤n) (st : Start c) (rem : Remaining c K 3 1)
      (req : Future c K n (·=1)) : Valid c K n 1
  | two (lo : 4≤n) (st : PairStart c K)
      (seen : Future c n 4 Side) : Valid c K n 2
  | four (lo : 4≤n) (st : Start c) (rem : Remaining c K 3 1)
      (f : c 3=1) (req : Future c K n (·=1)) : Valid c K n 4
  | five (lo : 4≤n) (st : PairStart c K) (rem : Remaining c K 4 4) : Valid c K n 5
  | six (lo : 4≤n) (st : PairStart c K) (req : Future c K n Side) : Valid c K n 6
  | seven (lo : 3≤n) (st : Alone c K) (rem : ∀ i, 3≤i → i<K → allowed 7 (c i)=true) :
      Valid c K n 7
variable {c : Nat → Nat} {K n r z : Nat}

theorem Valid.allow (h : Valid c K n r) {i : Nat} (l : n≤i) (u : i<K) :
    allowed r (c i)=true := by
  cases h with
  | zero => simp [allowed]
  | done rem => exact decide_eq_true (rem i l u)
  | one lo _ rem _ | four lo _ rem _ _ =>
    exact decide_eq_true (rem i (by omega) u)
  | two lo st _ | six lo st _ => exact decide_eq_true (st.2.2 i (by omega) u)
  | five lo _ rem => exact decide_eq_true (rem i (by omega) u)
  | seven lo _ rem => exact rem i (by omega) u

theorem rest {p : Nat → Prop} (h : Future c K n p) (v : ¬ p (c n)) : Future c K (n+1) p := by
  obtain ⟨i,l,b,s⟩ := h
  have a : i≠n := fun e => v (e ▸ s)
  exact ⟨i,by omega,b,s⟩

theorem only_min (h : Remaining c K n 1) (no : ¬ Future c K n (·=1)) : Remaining c K n 2 := by
  intro i l u
  have a := h i l u
  have b : c i ≠ 1 := fun p => no ⟨i,l,u,p⟩
  omega

theorem recognizes (e : word c n ++ [c n]=[0,0,1]) : n=2 ∧ Start c := by
  have h := congrArg List.length e
  simp at h
  have a : n=2 := by omega
  subst n
  simp [word] at e
  exact ⟨rfl,e⟩

#print axioms Insertion.Tree.Valid.allow
end Insertion.Tree
