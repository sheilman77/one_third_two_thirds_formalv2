import NOTT.MeanOrder

/- Prefix i contains the zero-based ranks 0 through i. Knowing the
   remaining ordered suffix is equivalent to knowing the rank map
   with those first i+1 values replaced by i. -/
namespace Insertion.Prefix
open Rank Rank.One Finite
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 30000

variable {α : Type} {R : α → α → Prop} {K : Nat} {L : List (α → Int)}
variable {a b : α} {i : Nat} {m : Int} {Q : (α → Prop) → α → Int}

def cut (f : α → Int) (i : Nat) (x : α) := f x ≤ ↑i
def suffix (i : Nat) (f : α → Int) (x : α) := max (↑i) (f x)
def last (a : α) (f : α → Int) (i : Nat) : Int := if f a=↑i then 1 else 0

def count (L : List (α → Int)) (K : Nat) (z : (α → Int) → Nat → Int) :=
  tally L (fun f => tally (List.range K) (z f))

theorem cut_eq {f g : α → Int} (h : suffix i f = suffix i g) : cut f i = cut g i := by
  funext x;apply propext
  have t := congrFun h x
  unfold cut
  unfold suffix at t
  omega

/-- Exact last probabilities in units m, conditional on the ordered
    complement of the prefix. Each fiber is counted separately. -/
def Uniform (L : List (α → Int)) (K : Nat) (m : Int) (Q : (α → Prop) → α → Int) :=
  ∀ f ∈ L, ∀ i, i<K → ∀ a, ∃ F : List (α → Int),
    F.Nodup ∧ (∀ e, e ∈ F ↔ e ∈ L ∧ suffix i e=suffix i f) ∧
    (↑F.length:Int)*Q (cut f i) a = m*tally F (fun e => last a e i)

theorem grouped_eq {β γ : Type} {E : List β} (d : E.Nodup) (g : β → γ)
    (u v : β → Int) (h : ∀ f ∈ E, ∃ F : List β, F.Nodup ∧
      (∀ e, e ∈ F ↔ e ∈ E ∧ g e=g f) ∧ tally F u=tally F v) : tally E u=tally E v := by
  have p : 0 ≤ tally E (fun e => u e-v e) := by
    apply group d g
    intro f hf
    obtain ⟨F,q,s,t⟩ := h f hf
    exact ⟨F,q,s,by rw [minus,t];omega⟩
  have q : 0 ≤ tally E (fun e => v e-u e) := by
    apply group d g
    intro f hf
    obtain ⟨F,q,s,t⟩ := h f hf
    exact ⟨F,q,s,by rw [minus,t];omega⟩
  rw [minus] at p q
  omega

theorem conditional (d : L.Nodup) (h : Uniform L K m Q) (a : α)
    (w : (α → Int) → Nat → Int)
    (same : ∀ f g i, suffix i f=suffix i g → w f i=w g i) :
    count L K (fun f i => w f i*Q (cut f i) a) =
      m*count L K (fun f i => w f i*last a f i) := by
  unfold count
  rw [swap L (List.range K) (fun f i => w f i*Q (cut f i) a),
      swap L (List.range K) (fun f i => w f i*last a f i),←Finite.scale]
  apply equal
  intro i hi
  rw [←Finite.scale]
  apply grouped_eq d (suffix i)
  intro f hf
  obtain ⟨F,n,c,t⟩ := h f hf i (List.mem_range.mp hi) a
  refine ⟨F,n,c,?_⟩
  have l : tally F (fun e => w e i*Q (cut e i) a) = tally F (fun _ => w f i*Q (cut f i) a) := by
    apply equal
    intro e he
    have z := ((c _).mp he).2
    rw [same e f i z,cut_eq z]
  have r : tally F (fun e => m*(w e i*last a e i)) =
      tally F (fun e => (w f i*m)*last a e i) := by
    apply equal
    intro e he
    rw [same e f i ((c _).mp he).2];ipoly
  rw [l,r,const,Finite.scale,Int.mul_left_comm,t,Int.mul_assoc]

theorem possible (h : Uniform L K m Q) (hm : 0 < m) {f : α → Int}
    (hf : f ∈ L) (hi : i<K) (a : α) :
    0 ≤ Q (cut f i) a ∧ (0 < Q (cut f i) a →
      ∃ e ∈ L, suffix i e=suffix i f ∧ e a=↑i) := by
  obtain ⟨F,_,c,t⟩ := h f hf i hi a
  have z : 0 < (↑F.length:Int) := by
    have v : f ∈ F := (c f).mpr ⟨hf,rfl⟩
    have s : 0 < F.length := List.length_pos_of_mem v
    omega
  constructor
  · have q : 0 ≤ tally F (fun e => last a e i) := by
      apply Finite.positive
      intro e _
      unfold last; split <;> decide
    apply Int.le_of_mul_le_mul_left _ z
    rw [t,Int.mul_zero]
    exact Int.mul_nonneg (Int.le_of_lt hm) q
  · intro u
    by_cases v : ∃ e ∈ L, suffix i e=suffix i f ∧ e a=↑i
    · exact v
    have g : tally F (fun e => last a e i) = 0 := by
      apply Eq.trans _ (zero F)
      apply equal
      intro e he
      obtain ⟨p,r⟩ := (c e).mp he
      exact if_neg (fun j => v ⟨e,p,r,j⟩)
    rw [g,Int.mul_zero] at t
    have := Int.mul_pos z u
    omega

theorem support (h : Uniform L K m Q) (hm : 0 < m)
    (o : Strict R) (s : Enumerates R (↑K) L) {f : α → Int}
    (hf : f ∈ L) (hi : i<K) (v : 0 < Q (cut f i) a) :
    f a ≤ ↑i ∧ ↑i < first R (↑K) f a := by
  obtain ⟨e,he,r,p⟩ := (possible h hm hf hi a).2 v
  have le := (s.exactList e).mp he
  have b := congrFun r a
  unfold suffix at b
  refine ⟨by omega,?_⟩
  let X := window o (ι:=id) ((s.exactList f).mp hf) a
  rw [first,X.upper.eq]
  rcases X.upper.hit with z|⟨y,t,u⟩
  · omega
  · have q := le.respects t
    change e a < e y at q
    have g : ¬cut f i y := by rw [←cut_eq r];unfold cut;omega
    unfold cut at g
    omega

#print axioms Insertion.Prefix.conditional
#print axioms Insertion.Prefix.support
end Insertion.Prefix
