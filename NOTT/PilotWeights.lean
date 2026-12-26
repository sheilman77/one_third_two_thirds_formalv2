import NOTT.PilotSigns

/- Actual four multipliers for 3_0_0_2. Error 11/30000 is included
   in the reversal coefficient 3337/10000 before subtracting 10^-9.
   The only nonconstant features used are A,B,C and reversal B<A. -/
namespace Insertion.Pilot
open Transfer Score.Check
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 30000000

open Ranked Trace Certificate Finite
inductive F | one | two | three | inv deriving DecidableEq
open F

def fields := [one,two,three,inv]
def weights : F → Int
  | one | two => U
  | three => V
  | inv => P
def d : Int := 1000000000
def threshold : F → Int
  | one => 2360000000
  | two => 3360000000
  | three => 4360000000
  | inv => 333700000

def rows (k : F) : Row F :=
  ⟨-threshold k,fun i => if i=k then d else 0⟩

def roundedScore := floorRow d (Certificate.combine fields weights rows (fun _ => 0) 1)
theorem rounding : roundedScore.term=C ∧ roundedScore.coeff one=U ∧
    roundedScore.coeff two=U ∧ roundedScore.coeff three=V ∧ roundedScore.coeff inv=P := by
  decide +kernel

variable {α : Type} {R : α → α → Prop} {A : List α} {D : α → Prop}
variable {K : Nat} {L : List (α → Int)} {g : Nat → α}

def coord (g : Nat → α) : F → Feature α
  | one => .rank (g 0)
  | two => .rank (g 1)
  | three => .rank (g 2)
  | inv => .earlier (g 1) (g 0)

noncomputable def X (R : α → α → Prop) (D : α → Prop) (g : Nat → α) (f : α → Int) (i : F) :=
  Feature.value R D f (coord g i)

theorem eval_row (r : F) (x : F → Int) :
    (rows r).atPoint fields x= -threshold r+d*x r := by
  cases r <;> simp [Row.atPoint,fields,rows,cons,Finite.nil]

theorem valid (p : Profile R K L g) (len : 3≤K) (D : α → Prop) (r : F) :
    tally L (fun f => (rows r).atPoint fields (X R D g f)) ≤ ↑L.length*0 := by
  simp only [eval_row]
  rw [plus L (fun _ => -threshold r) (fun f => d*X R D g f r),const,scale]
  change ↑L.length*(-threshold r)+d*Score.total R D L (coord g r) ≤ _
  have a := (p.bounds (show 0<K by omega)).1.2
  have b := (p.bounds (show 1<K by omega)).1.2
  have c := (p.bounds (show 2<K by omega)).1.2
  have h := (p.hyp.orientation (p.sorted 0 1 (by decide) (by omega))).2.2
  unfold Rank.rare at h
  simp only [Ranked.error,Int.natCast_zero,Int.natCast_succ] at a b c
  cases r <;> simp only [coord,threshold,Score.rank_eq,Score.earlier_eq,d] <;> omega

noncomputable def rate (R : α → α → Prop) (A : List α) (g : Nat → α) :=
  Rate.rates (fun i => Feature.cost R A (coord g i)) roundedScore fields

/-- Two matching identities and the first-requirement condition are
    explicit inputs. They have yet to be established uniformly for
    the actual prefix. All sign and row checks are proved above. -/
theorem excludes (m : Model R A D) (p : Profile R A.length L g) (len : 3≤A.length)
    (named : ∀ i, i<3 → D (g i)) (code : Key R D → S)
    (nonempty : m.Permits (fun j => code j ≠ S.nil))
    (maps : Transport (m.net (rate R A g)) M code)
    (first : Model.withFirst (rate R A g) [] (m.state (rate R A g) []) =
      liftState code initial) : False := by
  have good := table m (rate R A g) (fun j => code j ≠ S.nil)
    maps graded initial first base (fun j h => signs (code j) h)
  apply criterion p.hyp.lists.unique p.hyp.nonempty fields (X R D g)
    (fun f hf i _ => Feature.nonneg ((p.hyp.lists.exactList f).mp hf) _ _)
    fields weights rows (fun _ => 0) (d:=d) (slack:=1) (by decide) (by decide)
    (by intro r _;cases r <;> decide) ⟨one,by simp [fields],by decide⟩
    (fun r _ _ => valid p len D r) (projection R D)
  refine m.fibers p.hyp.lists (rate R A g) _ ?_ _ nonempty good.2 good.1
  intro t v
  symm
  apply Rate.materialize
  intro i _
  apply Feature.pays m.roster m.ideal v
  cases i with
  | one => exact named 0 (by decide)
  | two => exact named 1 (by decide)
  | three => exact named 2 (by decide)
  | inv =>
    exact ⟨named 1 (by decide),named 0 (by decide),
      Ne.symm (p.hyp.orientation (p.sorted 0 1 (by decide) (by omega))).1⟩

#print axioms Insertion.Pilot.rounding
#print axioms Insertion.Pilot.excludes
end Insertion.Pilot
