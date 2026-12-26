import NOTT.Cumulative
import NOTT.MeanOrder
set_option backward.isDefEq.respectTransparency false

/- Kahn--Saks alone implies discrete log-concavity of the positive
   cumulative counts. No analytic distributional derivative is needed. -/
namespace Insertion.Rank.Cumulative
open One Finite
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 28000

variable {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)}
variable {x y : α}

theorem pad (L : List (α → Int)) (x y : α) (N : Int) :
    Law.ofPair (L.map (Pad.fill N)) (some x) (some y)=Law.ofPair L x y := by
  simp only [Law.ofPair,List.map_map,Function.comp_def,V,Pad.fill];rfl

theorem cdf_concave (ks : KahnSaks) (ord : Strict R) (ls : Enumerates R N L)
    (ne : L ≠ []) (x y : α) (j : Int) (u : 1 ≤ j) :
    (Law.ofPair L x y).cdf (j-1)*(Law.ofPair L x y).cdf (j+1) ≤
    (Law.ofPair L x y).cdf j*(Law.ofPair L x y).cdf j := by
  suffices ∀ n : Nat, ∀ {β : Type} {S : β → β → Prop} {M : Int} {E : List (β → Int)},
      Strict S → Enumerates S M E → E ≠ [] → ∀ a b,
      (∀ e ∈ E, e a+(j+2) ≤ M+↑n) →
      (Law.ofPair E a b).cdf (j-1)*(Law.ofPair E a b).cdf (j+1) ≤
      (Law.ofPair E a b).cdf j*(Law.ofPair E a b).cdf j from
    this (j+1).toNat ord ls ne x y (fun f h => by
      have z := ((ls.exactList f).mp h).bound x;omega)
  intro n
  induction n with
  | zero =>
    intro β S M E o d p a b h
    exact cross ks o d p a b j u (by simpa using h)
  | succ n ih =>
    intro β S M E o d p a b h
    have m : 0 ≤ M := by
      obtain ⟨e,r⟩ : ∃ e, e ∈ E := by
        cases E with
        | nil => contradiction
        | cons f rest => exact ⟨f,by simp⟩
      exact ((d.exactList _).mp r).size
    have r := ih (Pad.strict o) (Pad.all d m) (by simp [p]) (some a) (some b) (by
      intro e he
      obtain ⟨f,hf,rfl⟩ := List.mem_map.mp he
      rw [Pad.fill];have := h f hf;omega)
    rw [pad] at r
    exact r

theorem tangent (ks : KahnSaks) (ord : Strict R) (ls : Enumerates R N L)
    (ne : L ≠ []) (xy : x ≠ y) : Derivative (Law.ofPair L x y) := by
  let a := Law.ofPair L x y
  have z : a.cdf 0=a.P := by
    simp only [a,Law.cdf,Law.P,Law.tail,Law.ofPair,mapped,V]
    apply equal
    intro f h
    have g := (ls.exactList _).mp h
    have v : f x ≠ f y := fun t => xy (g.unique t)
    split <;> split <;> omega
  have e : a.cdf 0*a.cdf 2 ≤ a.cdf 1*a.cdf 1 := cdf_concave ks ord ls ne x y 1 (by decide)
  have v : a.cdf 1=a.cdf 0+a.b := a.cdf_step 0
  have w : a.cdf 2=a.cdf 1+a.freq 2 := a.cdf_step 1
  rw [w,v,z,Int.mul_add a.P,Int.add_mul _ a.b,Int.mul_comm a.b] at e
  change a.P*a.freq 2 ≤ (a.P+a.b)*a.b
  omega

def Bias (R : α → α → Prop) (L : List (α → Int)) :=
  ∀ x y, x ≠ y → ¬R x y → ¬R y x → rare L x y ∨ rare L y x

theorem inputs (ks : KahnSaks) (ord : Strict R) (ls : Enumerates R N L)
    (ne : L ≠ []) (bias : Bias R L) : Hyp R N L :=
  ⟨ord,ls,ne,ks,bias,fun _ _ d _ _ _ => tangent ks ord ls ne d⟩

#print axioms Insertion.Rank.Cumulative.cdf_concave
#print axioms Insertion.Rank.Cumulative.tangent
#print axioms Insertion.Rank.Cumulative.inputs
end Insertion.Rank.Cumulative
