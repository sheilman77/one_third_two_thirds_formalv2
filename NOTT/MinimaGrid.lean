import NOTT.Minima
set_option backward.isDefEq.respectTransparency false
/- Each entry gives an upper endpoint for b, an upper bound for a
   and a truncation depth. Use the preceding endpoint as a lower
   bound for b. All fractions have denominator 100000000. -/
namespace Insertion.Cuts.Passage
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 18000000
set_option maxRecDepth 38000
variable {a b d N P J U V T B L M W : Int}

abbrev Cell := Int × Int × Nat

def grid (d target hi l : Int) : List Cell → Bool
  | [] => decide (hi≤l)
  | (r,a,n)::rest =>
      decide (0≤l ∧ l<r ∧ r<d ∧ 0≤a ∧ 3337*d*d ≤ 3326*(d+a)*(d-r) ∧
        target≤value d a l 0 n) && grid d target hi r rest

def cells : List Cell :=
  [(2713054,3128664,32),
   (2724837,3141156,32),
   (2738165,3155290,32),
   (2753135,3171170,32),
   (2769817,3188871,32),
   (2788246,3208433,32),
   (2808594,3230041,31),
   (2831695,3254583,31),
   (2857612,3282131,31),
   (2886307,3312648,31),
   (2918219,3346608,30),
   (2954214,3384940,30),
   (2994097,3427446,30),
   (3038676,3474998,29),
   (3088551,3528251,29),
   (3143807,3587313,28),
   (3205806,3653663,28),
   (3274589,3727373,27),
   (3351365,3809772,27),
   (3437057,3901895,26),
   (3531519,4003636,25),
   (3637404,4117917,25),
   (3755375,4245539,24),
   (3886019,4387236,23),
   (4030065,4543916,23),
   (4190794,4719298,22),
   (4369537,4915029,21),
   (4567776,5132966,20),
   (4787102,5375144,19),
   (5029152,5643711,18),
   (5295495,5940819,17),
   (5587434,6268405,16),
   (5908885,6631458,16),
   (6263888,7035299,15),
   (6654982,7483752,14),
   (7084097,7980146,13),
   (7551453,8526019,12),
   (8053047,9118056,11),
   (8605292,9777393,11),
   (9209825,10508354,10),
   (9854324,11298437,9),
   (10552749,12167481,9),
   (11313195,13129262,8),
   (12101118,14143349,8),
   (12977131,15292370,7),
   (13865263,16481145,7),
   (14858266,17839658,6),
   (15877475,19267376,6),
   (16955662,20815856,5),
   (18136316,22558286,5),
   (19274836,24286806,5),
   (20502333,26205877,4),
   (21882940,28436385,4),
   (23245142,30715802,4),
   (24431641,32768171,4),
   (25808600,35232288,3),
   (27463887,38318313,3),
   (29198243,41706551,3),
   (30778713,44942015,3),
   (32050920,47655756,3),
   (32979338,49701189,3),
   (33555000,50998161,2)]

theorem valid_grid : grid 100000000 33600000 33555000 2702702 cells=true := by decide +kernel

theorem locate {target hi l : Int} (c : List Cell)
    (cert : grid d target hi l c=true) (lower : l*N<d*B) (upper : d*B≤hi*N) (n : 0<N) :
    ∃ a b r : Int, ∃ m : Nat, b*N≤d*B ∧ d*B≤r*N ∧ 0≤b ∧ r<d ∧ 0≤a ∧
      3337*d*d ≤ 3326*(d+a)*(d-r) ∧ target≤value d a b 0 m := by
  induction c generalizing l with
  | nil =>
    rw [grid,decide_eq_true_eq] at cert
    have := Int.mul_le_mul_of_nonneg_right cert (Int.le_of_lt n)
    omega
  | cons e c ih =>
    obtain ⟨r,a,m⟩ := e
    rw [grid,Bool.and_eq_true,decide_eq_true_eq] at cert
    obtain ⟨⟨u,_,v,t,g,h⟩,j⟩ := cert
    by_cases b : d*B≤r*N
    · exact ⟨a,l,r,m,Int.le_of_lt lower,b,u,v,t,g,h⟩
    exact ih j (by omega)

#print axioms Insertion.Cuts.Passage.valid_grid
end
end Insertion.Cuts.Passage
