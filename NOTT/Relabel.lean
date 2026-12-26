import NOTT.Residual
import NOTT.SpanTable
import NOTT.Stopping
import NOTT.DistanceTable
import NOTT.Uniform

/- Full rankings over arbitrary label types. N is the full size.
   The special name Point is used only inside the two-erasure proof. -/
namespace Insertion.Pair
open Rank Rank.One Rank.Point Placement Finite
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 22000

variable {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)} {i j : α}

noncomputable def data (R : α → α → Prop) (N : Int) (L : List (α → Int))
    (i j : α) : Pair :=
  let a := Law.ofPair L i j
  ⟨a,M R L i,M R L j,W R L i,W R L j,capped R L i,capped R L j,
    a.neg 0 - tally L (fun f => pos (f j-first R N f i))⟩

theorem same {β : Type} (e : Rename α (Point β)) (ord : Strict R)
    (ls : Enumerates R (N+2) L) : actual (e.ren R) N (e.lifts L) =
    data R (N+2) L (e.toOld x) (e.toOld y) := by
  have cost : lost (e.ren R) N (e.lifts L) =
      tally L (fun f => pos (f (e.toOld y)-first R (N+2) f (e.toOld x))) := by
    rw [lost,Rename.lifts,mapped]
    apply equal
    intro f h
    rw [(e.times ord ((ls.exactList _).mp h) x).2]
    rfl
  have m : ∀ a, M (e.ren R) (e.lifts L) a=M R L (e.toOld a) :=
    fun a => e.observables ord ls a early
  have w : ∀ a, W (e.ren R) (e.lifts L) a=W R L (e.toOld a) :=
    fun a => e.observables ord ls a id
  have c : ∀ a, capped (e.ren R) (e.lifts L) a=capped R L (e.toOld a) := by
    intro a
    funext k
    exact e.observables ord ls a (fun z => min z ↑k)
  simp only [actual,data,e.distances,cost,m,w,c]

theorem named (ord : Strict R) (ls : Enumerates R N L) (ne : i ≠ j) :
    actual ((Rename.pair ne).ren R) (N-2) ((Rename.pair ne).lifts L) =
    data R N L i j := by
  have w : Enumerates R (N-2+2) L := by rwa [Int.sub_add_cancel]
  have z := same (Rename.pair ne) ord w
  rw [Int.sub_add_cancel] at z
  exact z

theorem distance_two (ord : Strict R) (ls : Enumerates R N L) (ne : i ≠ j)
    (ij : ¬R i j) (ji : ¬R j i) : (Law.ofPair L i j).Local := by
  let e := Rename.pair ne
  have w : Enumerates R (N-2+2) L := by rwa [Int.sub_add_cancel]
  have h := Two.bound (e.strict ord) (e.all w) (show ¬e.ren R x y from ij)
    (show ¬e.ren R y x from ji)
  rw [e.distances] at h
  exact h

theorem antichain_pair (ord : Strict R) (ls : Enumerates R N L) (n : L ≠ [])
    (ne : i ≠ j) (ij : ¬R i j) (ji : ¬R j i) :
    M R L i+M R L j ≤ ↑L.length := by
  have p : Flow.Antichain R [i,j] := by
    refine ⟨by simp [ne],?_⟩
    intro a ha b hb
    simp only [List.mem_cons,List.not_mem_nil,or_false] at ha hb
    rcases ha with rfl|rfl <;> rcases hb with rfl|rfl <;>
      first | exact ord.irrefl _ | exact ij | exact ji
  have w : Enumerates R (N-1+1) L := by rwa [Int.sub_add_cancel]
  simpa only [cons,nil,Int.add_zero] using Flow.mass_bound ord w n p

theorem small (ord : Strict R) (ls : Enumerates R N L) (ne : i ≠ j)
    (ij : ¬R i j) (ji : ¬R j i) (s : (Law.ofPair L i j).Setup) :
    Dist.Bounds (Law.ofPair L i j) (M R L i) ∧
    Dist.Bounds (Law.ofPair L i j) (M R L j) := by
  have w : Enumerates R (N-1+1) L := by rwa [Int.sub_add_cancel]
  have m := Law.cap_at ord w ne
  have h := distance_two ord ls ne ij ji
  exact ⟨Dist.all_dist s h (fun k => Int.le_trans (m k) (Int.min_le_left _ _)),
         Dist.all_dist s h (fun k => Int.le_trans (m k) (Int.min_le_right _ _))⟩

theorem D_eq (L : List (α → Int)) (i j : α) :
    (Law.ofPair L i j).D = tally L (fun f => f j)-tally L (fun f => f i) := by
  simp only [Law.D,Law.ofPair,mapped,id_eq,V,minus]

theorem S_eq (L : List (α → Int)) (i j : α) : (Law.ofPair L i j).S = ↑L.length := by
  simp only [Law.S,Law.ofPair,List.length_map]

theorem excess_eq (ord : Strict R) (ls : Enumerates R N L)
    (i j : α) :
    (data R N L i j).C+(Law.ofPair L i j).D =
      tally L (fun f => min (pos (f j-f i)) (first R N f i-f i)) := by
  simp only [data,Law.ofPair,Law.neg,Law.D,mapped,V,id_eq]
  rw [←minus,←plus]
  apply equal
  intro f h
  have t := (ls.exactList _).mp h
  let X := window ord (ι:=id) t i
  have v : f i < first R N f i := by
    rw [first,X.upper.eq]
    rcases X.upper.hit with b|⟨k,r,b⟩
    · have := t.bound i;omega
    · have g := t.respects r;simp only [id_eq] at g;omega
  unfold pos;omega

theorem neg_bound (ord : Strict R) (ls : Enumerates R N L) (ne : i ≠ j)
    (s : (Law.ofPair L i j).Setup) :
    10000*(Law.ofPair L i j).b*(data R N L i j).C ≤
      3337*(Law.ofPair L i j).P*(Law.ofPair L i j).S := by
  let e := Rename.pair ne
  have t : (Law.ofPair (e.lifts L) x y).Setup := by rw [e.distances];exact s
  have z := negative (e.ren R) (N-2) (e.lifts L) t
  rw [e.distances,named ord ls ne] at z
  exact z

#print axioms Insertion.Pair.distance_two
#print axioms Insertion.Pair.small
#print axioms Insertion.Pair.excess_eq
end Insertion.Pair
