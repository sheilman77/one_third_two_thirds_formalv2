import NOTT.Newton

/- A finite proof tree for nonnegativity in arbitrarily many variables.
   Branches choose their own splitting coordinate. -/
namespace Insertion.Transfer.Newton
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 26000

abbrev Coeff := List Nat → Int
def eval (k : Nat) : List Nat → Coeff → Int
  | [],c => c []
  | z::zs,c => basis k z (fun i => eval k zs (fun is => c (i::is)))

theorem eval_add (k : Nat) (z : List Nat) (c d : Coeff) :
    eval k z (fun i => c i+d i)=eval k z c+eval k z d := by
  induction z generalizing c d with
  | nil => rfl
  | cons a z ih =>
    rw [eval,eval,eval,←basis_add]
    apply basis_eq
    intro i _
    exact ih (fun j => c (i::j)) (fun j => d (i::j))

theorem eval_zero (k : Nat) (z : List Nat) : eval k z (fun _ => 0)=0 := by
  have q := eval_add k z (fun _ => 0) (fun _ => 0)
  simp only [Int.zero_add] at q;omega

def side (k : Nat) (b : Bool) : Nat → Coeff → Coeff
  | _,_,[] => 0
  | 0,c,i::is =>
    if b then c (i::is) + if i<k then c ((i+1)::is) else 0
    else if i=0 then c (i::is) else 0
  | j+1,c,i::is => side k b j (fun t => c (i::t)) is

theorem split (k i : Nat) (z : List Nat) (h : i<z.length) :
    ∃ (b : Bool) (w : List Nat), w.length=z.length ∧
      ∀ c, eval k z c = eval k w (side k b i c) := by
  induction i generalizing z with
  | zero =>
    cases z with
    | nil => simp at h
    | cons a z =>
      cases a with
      | zero =>
        refine ⟨false,0::z,rfl,?_⟩
        intro c
        simp only [eval,atZero,side,Bool.false_eq_true,if_false,if_true]
      | succ a =>
        refine ⟨true,a::z,rfl,?_⟩
        intro c
        rw [eval,eval,translate]
        apply basis_eq
        intro i hi
        by_cases e : i<k
        · simp only [side,if_true,if_pos e]
          exact (eval_add k z (fun t => c (i::t)) (fun t => c ((i+1)::t))).symm
        simp only [side,if_true,if_neg e,Int.add_zero]
  | succ i ih =>
    cases z with
    | nil => simp at h
    | cons a z =>
      obtain ⟨b,w,l,v⟩ := ih z (by simp at h;omega)
      refine ⟨b,a::w,by simp [l],?_⟩
      intro c
      rw [eval,eval]
      apply basis_eq
      intro j hj
      simp only [side];exact v (fun t => c (j::t))

def Box (k n : Nat) (c : Coeff) :=
  ∀ is, is.length=n → (∀ i ∈ is, i≤k) → 0 ≤ c is

theorem leaf {k : Nat} {z : List Nat} {c : Coeff} (h : Box k z.length c) :
    0 ≤ eval k z c := by
  induction z generalizing c with
  | nil => exact h [] rfl (by simp)
  | cons a z ih =>
    rw [eval]
    apply basis_nn
    intro i hi
    apply ih
    intro t l b
    apply h (i::t) (by simp [l])
    intro j hj
    rcases List.mem_cons.mp hj with e|v
    · exact e ▸ hi
    exact b j v

inductive Proof (k n : Nat) : Coeff → Prop
  | done {c} : Box k n c → Proof k n c
  | branch {c i} : i<n → Proof k n (side k false i c) → Proof k n (side k true i c) →
      Proof k n c

theorem sound {k n : Nat} {c : Coeff} (p : Proof k n c) (z : List Nat) (h : z.length=n) :
    0 ≤ eval k z c := by
  induction p generalizing z with
  | done v => apply leaf;rw [h];exact v
  | @branch c i a _ _ low high =>
    obtain ⟨b,w,l,t⟩ := split k i z (by omega)
    rw [t]
    cases b with
    | false => exact low _ (l.trans h)
    | true => exact high _ (l.trans h)

#print axioms Insertion.Transfer.Newton.sound
end Insertion.Transfer.Newton
