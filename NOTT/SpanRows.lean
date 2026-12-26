import NOTT.OrdinaryRows
set_option backward.isDefEq.respectTransparency false

/- Span rows use an incomparable label either later in the prefix or
   still required outside it. Indices in the proof start at zero. -/
namespace Insertion.Rows
open Rank Rank.One Finite Ideals Classical Tree Certificate
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 12000000
variable {d : List Nat} {r n i j k z : Nat}


def NamedWitness (d : List Nat) (i j : Nat) :=
  ∃ z, j<z ∧ z<d.length ∧ ∀ k, i≤k → k≤j → (d.getD z 0).testBit k≠true

def Promised (r i : Nat) :=
  r=0 ∨ ((r=1 ∨ r=4) ∧ 1≤i) ∨ (r=6 ∧ 2≤i)

def spanForm (i j : Nat) : Form :=
  [(T,Ranked.outside (j-i)),(H i,1000000),(H j,-1000000)]

namespace Scene
variable (s : Scene d r)
include s

theorem apart (l : i<z) (v : z<s.K) (q : (digit s.R s.g z).testBit i≠true) :
    Tree.Apart s.R (s.g z) (s.g i) := by
  obtain ⟨n,b,_⟩ := s.prof.hyp.orientation (s.prof.sorted _ _ l v)
  exact ⟨Ne.symm n,b,fun a => q (digit_bit.mpr ⟨l,a⟩)⟩

theorem near_span (a : i≤j) (u : j<s.K) (x : s.α) (h : ∀ k, i≤k → k≤j →
    Tree.Apart s.R x (s.g k)) :
    Ranked.outside (j-i)*s.N ≤ 1000000*(s.H j-s.H i) := by
  have e : i+(j-i)=j := by omega
  change j<s.A.length at u
  have t := s.prof.span (i:=i) (n:=j-i) (x:=x) (by omega)
    (fun k c v => h k c (by omega))
  rw [e] at t
  unfold Scene.H Scene.N
  omega

theorem witness_span (a : i≤j) (u : j<d.length) (x : s.α) (h : ∀ k, i≤k → k≤j →
    Tree.Apart s.R x (s.g k)) : value s.data (spanForm i j) ≤ 0 := by
  have t := s.near_span a (s.valid u) x h
  simp only [value,spanForm,Finite.cons,Finite.nil,s.total,H,s.count_rank]
  unfold Scene.H at t
  omega

theorem outside_span (a : i≤j) (u : j<d.length)
    (e : Future (digit s.R s.g) s.K d.length (fun z => z<2^i)) :
    value s.data (spanForm i j)≤0 := by
  obtain ⟨z,l,h,t⟩ := e
  apply s.witness_span a u (s.g z)
  intro k m q
  exact s.apart (by omega) h (fun v => Nat.not_lt.mpr m (small_index t v))

theorem promised (e : Promised r i) :
    Future (digit s.R s.g) s.K d.length (fun z => z<2^i) := by
  have q := s.mode
  rcases e with a|⟨a,v⟩|⟨a,v⟩
  · subst r
    cases q with
    | zero req =>
      obtain ⟨j,l,h,t⟩ := req
      exact ⟨j,l,h,by rw [t];exact Nat.pow_pos (by decide)⟩
  · have b : Future (digit s.R s.g) s.K d.length (·=1) := by
      rcases a with rfl|rfl
      · cases q with | one _ _ _ f => exact f
      cases q with | four _ _ _ _ f => exact f
    obtain ⟨j,l,h,t⟩ := b
    exact ⟨j,l,h,by rw [t];exact pow_step (i:=0) (by omega)⟩
  subst r
  cases q with
  | six _ _ f =>
    obtain ⟨j,l,h,t⟩ := f
    have e : 4≤2^i := Nat.pow_le_pow_right (by decide : 0<2) v
    exact ⟨j,l,h,by unfold Tree.Side at t;omega⟩

theorem named_span (a : i≤j) (b : j<d.length) (e : NamedWitness d i j) :
    value s.data (spanForm i j)≤0 := by
  obtain ⟨z,t,l,q⟩ := e
  rw [s.letter l] at q
  exact s.witness_span a b _ (fun k u v => s.apart (by omega) (s.valid l) (q k u v))

end Scene

inductive SpanRule (d : List Nat) (r : Nat) : Form → Prop
  | span {i j : Nat} (a : i≤j) (b : j<d.length) (e : NamedWitness d i j ∨ Promised r i) :
      SpanRule d r (spanForm i j)

theorem span_standard (d : List Nat) (r : Nat) : Standard (SpanRule d r) d r := by
  intro s _ h
  cases h with
  | span a b e =>
    rcases e with t|t
    · exact s.named_span a b t
    exact s.outside_span a b (s.promised t)

#print axioms Insertion.Rows.span_standard
end
end Insertion.Rows
