import NOTT.NegativeSide

/- Reverse both the partial order and the rankings. The backward
   wait in the dual is the forward wait in the original order. -/
namespace Insertion.Ranked
open Rank Rank.One Ideals ToLedger
set_option autoImplicit false
set_option maxHeartbeats 10000000
set_option maxRecDepth 32000

variable {α : Type} {R : α → α → Prop} {K : Nat} {L : List (α → Int)}
variable {g : Nat → α} {r t i : Nat}

open Finite

def rev (R : α → α → Prop) (x y : α) := R y x
def turn (K : Nat) (f : α → Int) (x : α) := (↑K:Int)-1-f x
def dual (K : Nat) (L : List (α → Int)) := L.map (turn K)
def mirror (K : Nat) (g : Nat → α) (i : Nat) := g (K-1-i)

theorem rev_rev (R : α → α → Prop) : rev (rev R)=R := rfl
theorem strict (o : Strict R) : Strict (rev R) :=
  ⟨o.irrefl,fun a b => o.trans b a⟩

theorem turn_back (K : Nat) (f : α → Int) : turn K (turn K f)=f := by
  funext x;unfold turn;omega

theorem listing {f : α → Int} (l : Listing R (↑K) f) :
    Listing (rev R) (↑K) (turn K f) := by
  refine ⟨l.size,?_,?_,?_,?_⟩
  · intro x;unfold turn;have := l.bound x;omega
  · intro x y h;unfold turn at h;apply l.unique;omega
  · intro k u v
    obtain ⟨x,h⟩ := l.full (↑K-1-k) (by omega) (by omega)
    exact ⟨x,by unfold turn;omega⟩
  · intro x y p;unfold turn;have q : f y<f x := l.respects p;omega

theorem all (s : Enumerates R (↑K) L) : Enumerates (rev R) (↑K) (dual K L) := by
  constructor
  · apply List.pairwise_map.mpr
    apply List.Pairwise.imp _ s.unique
    intro f g n b
    exact n (by rw [←turn_back K f,←turn_back K g,b])
  · intro f
    rw [dual,List.mem_map]
    constructor
    · rintro ⟨g,h,rfl⟩;exact listing ((s.exactList _).mp h)
    · intro h;exact ⟨_,(s.exactList _).mpr (listing h),turn_back K f⟩

theorem len (K : Nat) (L : List (α → Int)) : (dual K L).length=L.length := by simp [dual]

theorem reverse_rare {x y : α} (K : Nat) (v : rare L x y) : rare (dual K L) y x := by
  have t : Law.ofPair (dual K L) y x=Law.ofPair L x y := by
    rw [Law.ofPair,Law.ofPair,dual,List.map_map]
    have e : V y x ∘ turn K = V x y := by
      funext f
      simp only [Function.comp,V,turn];omega
    rw [e]
  rw [rare,t,len];exact v

theorem opposite (u : Hyp R (↑K) L) : Hyp (rev R) (↑K) (dual K L) := by
  apply Cumulative.inputs u.ks (strict u.strict) (all u.lists) (by simp [dual,u.nonempty])
  intro x y e a b
  rcases u.biased x y e b a with v|v
  · exact Or.inr (reverse_rare _ v)
  · exact Or.inl (reverse_rare _ v)

theorem backward {f : α → Int} (o : Strict R) (d : Listing R (↑K) f) (x : α) :
    wait (rev R) (turn K f) x=first R ↑K f x-f x := by
  let X := window o (ι:=id) d x
  have s : Lower (rev R) id (turn K f) x (↑K+1-X.hi) := by
    constructor
    · have := X.upper.ceiling;omega
    · intro y h
      have t := X.upper.bounds y h
      unfold turn;omega
    · rcases X.upper.hit with v|⟨y,q,h⟩
      · left;omega
      · exact Or.inr ⟨y,q,by unfold turn;omega⟩
  rw [Rank.wait,s.eq,first,X.upper.eq,turn]
  omega

theorem count_same (u : Hyp R (↑K) L) (x : α) (b : Int → Int) :
    tally (dual K L) (fun f => b (wait (rev R) f x)) =
      tally L (fun f => b (wait R f x)) := by
  have s : Enumerates R (↑K-1+1) L := by rw [Int.sub_add_cancel];exact u.lists
  rw [dual,mapped,Flow.reverse_wait u.strict s,Int.sub_add_cancel]
  apply equal;intro f hf
  rw [backward u.strict ((u.lists.exactList f).mp hf)]

theorem same (u : Hyp R (↑K) L) (x : α) :
    W (rev R) (dual K L) x=W R L x ∧ M (rev R) (dual K L) x=M R L x :=
  ⟨count_same u x id,count_same u x Placement.early⟩

theorem reverse_mean (K : Nat) (L : List (α → Int)) (x : α) :
    mean (dual K L) x=↑L.length*(↑K-1)-mean L x := by
  rw [mean,mean,dual,mapped,←const,←minus];rfl

theorem reflect (q : i<K) : K-1-(K-1-i)=i := by omega

theorem reversed_error (q : i<K) :
    error (dual K L) (mirror K g) (K-1-i)= -error L g i := by
  rw [error,error,mirror,reflect q,reverse_mean,len,
    Int.ofNat_sub (by omega : i ≤ K-1),Int.ofNat_sub (by omega : 1 ≤ K),Int.natCast_one]
  ipoly

theorem reversed_bound (u : Hyp R (↑K) L) (q : i<K)
    (b : Bounds (rev R) (dual K L) (mirror K g) (K-1-i)) : Bounds R L g i := by
  rw [Bounds,Limit,reversed_error q,mirror,reflect q,len,(same u _).1,(same u _).2] at b
  unfold Bounds Limit;omega

theorem Profile.opposite (u : Profile R K L g) :
    Profile (rev R) K (dual K L) (mirror K g) := by
  have t := u.many
  refine ⟨Ranked.opposite u.hyp,u.many,?_,?_⟩
  · intro x
    obtain ⟨i,h,l⟩ := u.cover x
    exact ⟨K-1-i,by omega,by rw [mirror,reflect h,l]⟩
  · intro i j v w
    rw [reverse_mean,reverse_mean,mirror,mirror]
    have h := u.sorted (K-1-j) (K-1-i) (by omega) (by omega)
    omega

#print axioms Insertion.Ranked.Profile.opposite
#print axioms Insertion.Ranked.reversed_bound
end Insertion.Ranked
