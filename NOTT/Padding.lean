import NOTT.Clone
import NOTT.Shortfall

/- Adjoin a greatest element. It gives a single extra position at
   the top and leaves every pre-existing rank unchanged. -/
namespace Insertion.Rank.Pad
open One Finite
set_option autoImplicit false
set_option maxHeartbeats 6000000
variable {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)}

def cap (R : α → α → Prop) : Option α → Option α → Prop
  | none,_ => False
  | some _,none => True
  | some i,some j => R i j

def fill (N : Int) (f : α → Int) : Option α → Int
  | none => N
  | some i => f i

theorem strict (o : Strict R) : Strict (cap R) := by
  constructor
  · intro i;cases i
    · exact id
    · exact o.irrefl _
  · intro i j k a b
    cases i <;> cases j <;> cases k <;> simp only [cap] at *
    all_goals first | contradiction | trivial | exact o.trans a b

theorem lifted {f : α → Int} (d : Listing R N f) :
    Listing (cap R) (N+1) (fill N f) := by
  have t := d.size
  refine ⟨by omega,?_,?_,?_,?_⟩
  · intro i
    cases i with
    | none => rw [fill];omega
    | some i => rw [fill];have := d.bound i;omega
  · intro i j q
    cases i <;> cases j <;> simp only [fill,Option.some.injEq] at *
    · rename_i j;have := d.bound j;omega
    · rename_i i;have := d.bound i;omega
    · exact d.unique q
  · intro k u v
    by_cases b : k=N
    · exact ⟨none,b.symm⟩
    obtain ⟨i,s⟩ := d.full k u (by omega)
    exact ⟨some i,s⟩
  · intro i j q
    cases i <;> cases j <;> simp only [cap,fill] at *
    all_goals first | contradiction | exact (d.bound _).2 | exact d.respects q

theorem lower {f : Option α → Int} (d : Listing (cap R) (N+1) f) (n : 0 ≤ N) :
    ∃ e, Listing R N e ∧ fill N e=f := by
  obtain ⟨v,b⟩ := d.full N n (by omega)
  have t : f none=N := by
    cases v with
    | none => exact b
    | some i =>
      have j := d.respects (show cap R (some i) none from trivial)
      have q := d.bound none
      omega
  refine ⟨fun i => f (some i),⟨n,?_,?_,?_,?_⟩,?_⟩
  · intro i
    exact ⟨(d.bound _).1,by rw [←t];exact d.respects (show cap R (some i) none from trivial)⟩
  · intro i j p
    exact Option.some.inj (d.unique p)
  · intro k u v
    obtain ⟨i,a⟩ := d.full k u (by omega)
    cases i with
    | none => omega
    | some i => exact ⟨i,a⟩
  · exact fun {i j} h => d.respects (i:=some i) (j:=some j) h
  · funext i;cases i
    · exact t.symm
    · rfl

theorem all (s : Enumerates R N L) (n : 0 ≤ N) :
    Enumerates (cap R) (N+1) (L.map (fill N)) := by
  constructor
  · apply List.pairwise_map.mpr
    apply List.Pairwise.imp _ s.unique
    intro f g h e
    exact h (funext fun i => congrFun e (some i))
  · intro f
    rw [List.mem_map]
    constructor
    · rintro ⟨e,h,rfl⟩
      exact lifted ((s.exactList _).mp h)
    · intro d
      obtain ⟨e,v,b⟩ := lower d n
      exact ⟨e,(s.exactList _).mpr v,b⟩

#print axioms Insertion.Rank.Pad.all
end Insertion.Rank.Pad
