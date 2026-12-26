import NOTT.Skips3
import NOTT.Charges3
/- This module checks the correspondence between the two representations.
   Every source of a charge occurs in the appropriate level of the skip
   certificate, in the same order with the same wait, height and score.
   The first 'kept' entries are exactly those from which skips are tested. -/
namespace Linked3
open Skips3
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 40000000
set_option Elab.async false

def matchesRows (t : Rect3.Table) (stop : Nat) : Nat → List Row → Bool
  | i, [] => i == stop
  | i, x :: xs =>
    let y := Rect3.read t i
    decide (x.u = y.u ∧ x.y = y.y ∧ x.s = y.s) && matchesRows t stop (i+1) xs

def Ready (j : Nat) (kept : List Row) : Prop :=
  part step3 j (intermediate.drop (j+1)) kept = true

inductive Matched (j : Nat) (t : Rect3.Table) : Nat → Nat → Prop where
  | partOK {a b : Nat} {rs : List Row} :
     Ready j rs → matchesRows t b a rs = true → Matched j t a b
  | append {a b c : Nat} : Matched j t a b → Matched j t b c → Matched j t a c
  | empty {a : Nat} : Matched j t a a

def Level (j : Nat) (a : Arrivals) (t : Rect3.Table) : Prop :=
  Matched j t 0 t.kept ∧ matchesRows t t.total t.kept (entries a) = true ∧
  (j = 0 → ∃ xs, matchesRows t t.kept 0 xs = true ∧ opening step3 xs H = true)

inductive Aligned : Nat → List Arrivals → List Rect3.Table → Prop where
  | done {j : Nat} : Aligned j [] []
  | more {j : Nat} {a : Arrivals} {t : Rect3.Table}
        {as : List Arrivals} {ts : List Rect3.Table} :
      Level j a t → Aligned (j+1) as ts → Aligned j (a::as) (t::ts)

def stage := step3
def n := allArrivals.length

def Valid : Prop :=
  low stage n ≥ cutoff stage ∧
  (List.range n).all (fun j => (entries (allArrivals[j]?.getD .empty)).all (chargeReady stage j)) = true ∧
  Rect3.phase.top = stage.top ∧ Rect3.phase.twiceD = stage.twiceD ∧
  Rect3.phase.late = stage.late ∧ Rect3.hard = hard ∧
  hard.length = 25 ∧ hard[0]?.getD 1 = 0 ∧
  (List.range 24).all (fun i => hard[i+1]?.getD 0 == buildSpan hard (i+1)) = true ∧
  Aligned 0 allArrivals Rect3.tables ∧ Rect3.AllCharges Rect3.phase 1 Rect3.tables

theorem eq_r0x0 : matchesRows Rect3.table0 40 0 r0x0 = true := by decide +kernel
theorem eq0 : matchesRows Rect3.table0 Rect3.table0.total Rect3.table0.kept (entries a0) = true := by decide +kernel
theorem layer0 : Level 0 a0 Rect3.table0 :=
  ⟨(Matched.partOK (show Ready 0 r0x0 from ok_r0x0) eq_r0x0), eq0, (fun _ => ⟨r0x0,eq_r0x0,first⟩)⟩
theorem eq_r1x0 : matchesRows Rect3.table1 14 0 r1x0 = true := by decide +kernel
theorem eq_r1x1 : matchesRows Rect3.table1 28 14 r1x1 = true := by decide +kernel
theorem eq_r1x2 : matchesRows Rect3.table1 42 28 r1x2 = true := by decide +kernel
theorem eq_r1x3 : matchesRows Rect3.table1 56 42 r1x3 = true := by decide +kernel
theorem eq_r1x4 : matchesRows Rect3.table1 70 56 r1x4 = true := by decide +kernel
theorem eq_r1x5 : matchesRows Rect3.table1 84 70 r1x5 = true := by decide +kernel
theorem eq_r1x6 : matchesRows Rect3.table1 98 84 r1x6 = true := by decide +kernel
theorem eq_r1x7 : matchesRows Rect3.table1 112 98 r1x7 = true := by decide +kernel
theorem eq_r1x8 : matchesRows Rect3.table1 126 112 r1x8 = true := by decide +kernel
theorem eq_r1x9 : matchesRows Rect3.table1 140 126 r1x9 = true := by decide +kernel
theorem eq_r1x10 : matchesRows Rect3.table1 154 140 r1x10 = true := by decide +kernel
theorem eq_r1x11 : matchesRows Rect3.table1 168 154 r1x11 = true := by decide +kernel
theorem eq_r1x12 : matchesRows Rect3.table1 182 168 r1x12 = true := by decide +kernel
theorem eq_r1x13 : matchesRows Rect3.table1 196 182 r1x13 = true := by decide +kernel
theorem eq_r1x14 : matchesRows Rect3.table1 210 196 r1x14 = true := by decide +kernel
theorem eq_r1x15 : matchesRows Rect3.table1 224 210 r1x15 = true := by decide +kernel
theorem eq_r1x16 : matchesRows Rect3.table1 238 224 r1x16 = true := by decide +kernel
theorem eq_r1x17 : matchesRows Rect3.table1 252 238 r1x17 = true := by decide +kernel
theorem eq_r1x18 : matchesRows Rect3.table1 266 252 r1x18 = true := by decide +kernel
theorem eq_r1x19 : matchesRows Rect3.table1 280 266 r1x19 = true := by decide +kernel
theorem eq_r1x20 : matchesRows Rect3.table1 294 280 r1x20 = true := by decide +kernel
theorem eq_r1x21 : matchesRows Rect3.table1 308 294 r1x21 = true := by decide +kernel
theorem eq_r1x22 : matchesRows Rect3.table1 322 308 r1x22 = true := by decide +kernel
theorem eq_r1x23 : matchesRows Rect3.table1 336 322 r1x23 = true := by decide +kernel
theorem eq_r1x24 : matchesRows Rect3.table1 350 336 r1x24 = true := by decide +kernel
theorem eq_r1x25 : matchesRows Rect3.table1 364 350 r1x25 = true := by decide +kernel
theorem eq_r1x26 : matchesRows Rect3.table1 378 364 r1x26 = true := by decide +kernel
theorem eq_r1x27 : matchesRows Rect3.table1 392 378 r1x27 = true := by decide +kernel
theorem eq_r1x28 : matchesRows Rect3.table1 406 392 r1x28 = true := by decide +kernel
theorem eq_r1x29 : matchesRows Rect3.table1 410 406 r1x29 = true := by decide +kernel
theorem eq1 : matchesRows Rect3.table1 Rect3.table1.total Rect3.table1.kept (entries a1) = true := by decide +kernel
theorem layer1 : Level 1 a1 Rect3.table1 :=
  ⟨(Matched.append (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 1 r1x0 from ok_r1x0) eq_r1x0) (Matched.append (Matched.partOK (show Ready 1 r1x1 from ok_r1x1) eq_r1x1) (Matched.partOK (show Ready 1 r1x2 from ok_r1x2) eq_r1x2))) (Matched.append (Matched.append (Matched.partOK (show Ready 1 r1x3 from ok_r1x3) eq_r1x3) (Matched.partOK (show Ready 1 r1x4 from ok_r1x4) eq_r1x4)) (Matched.append (Matched.partOK (show Ready 1 r1x5 from ok_r1x5) eq_r1x5) (Matched.partOK (show Ready 1 r1x6 from ok_r1x6) eq_r1x6)))) (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 1 r1x7 from ok_r1x7) eq_r1x7) (Matched.partOK (show Ready 1 r1x8 from ok_r1x8) eq_r1x8)) (Matched.append (Matched.partOK (show Ready 1 r1x9 from ok_r1x9) eq_r1x9) (Matched.partOK (show Ready 1 r1x10 from ok_r1x10) eq_r1x10))) (Matched.append (Matched.append (Matched.partOK (show Ready 1 r1x11 from ok_r1x11) eq_r1x11) (Matched.partOK (show Ready 1 r1x12 from ok_r1x12) eq_r1x12)) (Matched.append (Matched.partOK (show Ready 1 r1x13 from ok_r1x13) eq_r1x13) (Matched.partOK (show Ready 1 r1x14 from ok_r1x14) eq_r1x14))))) (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 1 r1x15 from ok_r1x15) eq_r1x15) (Matched.append (Matched.partOK (show Ready 1 r1x16 from ok_r1x16) eq_r1x16) (Matched.partOK (show Ready 1 r1x17 from ok_r1x17) eq_r1x17))) (Matched.append (Matched.append (Matched.partOK (show Ready 1 r1x18 from ok_r1x18) eq_r1x18) (Matched.partOK (show Ready 1 r1x19 from ok_r1x19) eq_r1x19)) (Matched.append (Matched.partOK (show Ready 1 r1x20 from ok_r1x20) eq_r1x20) (Matched.partOK (show Ready 1 r1x21 from ok_r1x21) eq_r1x21)))) (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 1 r1x22 from ok_r1x22) eq_r1x22) (Matched.partOK (show Ready 1 r1x23 from ok_r1x23) eq_r1x23)) (Matched.append (Matched.partOK (show Ready 1 r1x24 from ok_r1x24) eq_r1x24) (Matched.partOK (show Ready 1 r1x25 from ok_r1x25) eq_r1x25))) (Matched.append (Matched.append (Matched.partOK (show Ready 1 r1x26 from ok_r1x26) eq_r1x26) (Matched.partOK (show Ready 1 r1x27 from ok_r1x27) eq_r1x27)) (Matched.append (Matched.partOK (show Ready 1 r1x28 from ok_r1x28) eq_r1x28) (Matched.partOK (show Ready 1 r1x29 from ok_r1x29) eq_r1x29)))))), eq1, (by intro e; contradiction)⟩
theorem eq_r2x0 : matchesRows Rect3.table2 14 0 r2x0 = true := by decide +kernel
theorem eq_r2x1 : matchesRows Rect3.table2 28 14 r2x1 = true := by decide +kernel
theorem eq_r2x2 : matchesRows Rect3.table2 42 28 r2x2 = true := by decide +kernel
theorem eq_r2x3 : matchesRows Rect3.table2 56 42 r2x3 = true := by decide +kernel
theorem eq_r2x4 : matchesRows Rect3.table2 70 56 r2x4 = true := by decide +kernel
theorem eq_r2x5 : matchesRows Rect3.table2 84 70 r2x5 = true := by decide +kernel
theorem eq_r2x6 : matchesRows Rect3.table2 98 84 r2x6 = true := by decide +kernel
theorem eq_r2x7 : matchesRows Rect3.table2 112 98 r2x7 = true := by decide +kernel
theorem eq_r2x8 : matchesRows Rect3.table2 126 112 r2x8 = true := by decide +kernel
theorem eq_r2x9 : matchesRows Rect3.table2 140 126 r2x9 = true := by decide +kernel
theorem eq_r2x10 : matchesRows Rect3.table2 154 140 r2x10 = true := by decide +kernel
theorem eq_r2x11 : matchesRows Rect3.table2 168 154 r2x11 = true := by decide +kernel
theorem eq_r2x12 : matchesRows Rect3.table2 182 168 r2x12 = true := by decide +kernel
theorem eq_r2x13 : matchesRows Rect3.table2 196 182 r2x13 = true := by decide +kernel
theorem eq_r2x14 : matchesRows Rect3.table2 210 196 r2x14 = true := by decide +kernel
theorem eq_r2x15 : matchesRows Rect3.table2 224 210 r2x15 = true := by decide +kernel
theorem eq_r2x16 : matchesRows Rect3.table2 238 224 r2x16 = true := by decide +kernel
theorem eq_r2x17 : matchesRows Rect3.table2 252 238 r2x17 = true := by decide +kernel
theorem eq_r2x18 : matchesRows Rect3.table2 266 252 r2x18 = true := by decide +kernel
theorem eq_r2x19 : matchesRows Rect3.table2 280 266 r2x19 = true := by decide +kernel
theorem eq_r2x20 : matchesRows Rect3.table2 294 280 r2x20 = true := by decide +kernel
theorem eq_r2x21 : matchesRows Rect3.table2 308 294 r2x21 = true := by decide +kernel
theorem eq_r2x22 : matchesRows Rect3.table2 322 308 r2x22 = true := by decide +kernel
theorem eq_r2x23 : matchesRows Rect3.table2 336 322 r2x23 = true := by decide +kernel
theorem eq_r2x24 : matchesRows Rect3.table2 350 336 r2x24 = true := by decide +kernel
theorem eq_r2x25 : matchesRows Rect3.table2 364 350 r2x25 = true := by decide +kernel
theorem eq_r2x26 : matchesRows Rect3.table2 378 364 r2x26 = true := by decide +kernel
theorem eq_r2x27 : matchesRows Rect3.table2 392 378 r2x27 = true := by decide +kernel
theorem eq_r2x28 : matchesRows Rect3.table2 406 392 r2x28 = true := by decide +kernel
theorem eq_r2x29 : matchesRows Rect3.table2 420 406 r2x29 = true := by decide +kernel
theorem eq_r2x30 : matchesRows Rect3.table2 434 420 r2x30 = true := by decide +kernel
theorem eq_r2x31 : matchesRows Rect3.table2 448 434 r2x31 = true := by decide +kernel
theorem eq_r2x32 : matchesRows Rect3.table2 462 448 r2x32 = true := by decide +kernel
theorem eq_r2x33 : matchesRows Rect3.table2 476 462 r2x33 = true := by decide +kernel
theorem eq_r2x34 : matchesRows Rect3.table2 490 476 r2x34 = true := by decide +kernel
theorem eq_r2x35 : matchesRows Rect3.table2 504 490 r2x35 = true := by decide +kernel
theorem eq_r2x36 : matchesRows Rect3.table2 518 504 r2x36 = true := by decide +kernel
theorem eq_r2x37 : matchesRows Rect3.table2 532 518 r2x37 = true := by decide +kernel
theorem eq_r2x38 : matchesRows Rect3.table2 546 532 r2x38 = true := by decide +kernel
theorem eq_r2x39 : matchesRows Rect3.table2 560 546 r2x39 = true := by decide +kernel
theorem eq_r2x40 : matchesRows Rect3.table2 574 560 r2x40 = true := by decide +kernel
theorem eq_r2x41 : matchesRows Rect3.table2 588 574 r2x41 = true := by decide +kernel
theorem eq_r2x42 : matchesRows Rect3.table2 602 588 r2x42 = true := by decide +kernel
theorem eq_r2x43 : matchesRows Rect3.table2 616 602 r2x43 = true := by decide +kernel
theorem eq_r2x44 : matchesRows Rect3.table2 630 616 r2x44 = true := by decide +kernel
theorem eq_r2x45 : matchesRows Rect3.table2 644 630 r2x45 = true := by decide +kernel
theorem eq_r2x46 : matchesRows Rect3.table2 658 644 r2x46 = true := by decide +kernel
theorem eq_r2x47 : matchesRows Rect3.table2 672 658 r2x47 = true := by decide +kernel
theorem eq_r2x48 : matchesRows Rect3.table2 686 672 r2x48 = true := by decide +kernel
theorem eq_r2x49 : matchesRows Rect3.table2 700 686 r2x49 = true := by decide +kernel
theorem eq_r2x50 : matchesRows Rect3.table2 714 700 r2x50 = true := by decide +kernel
theorem eq_r2x51 : matchesRows Rect3.table2 728 714 r2x51 = true := by decide +kernel
theorem eq_r2x52 : matchesRows Rect3.table2 742 728 r2x52 = true := by decide +kernel
theorem eq_r2x53 : matchesRows Rect3.table2 756 742 r2x53 = true := by decide +kernel
theorem eq_r2x54 : matchesRows Rect3.table2 770 756 r2x54 = true := by decide +kernel
theorem eq_r2x55 : matchesRows Rect3.table2 784 770 r2x55 = true := by decide +kernel
theorem eq_r2x56 : matchesRows Rect3.table2 798 784 r2x56 = true := by decide +kernel
theorem eq_r2x57 : matchesRows Rect3.table2 812 798 r2x57 = true := by decide +kernel
theorem eq_r2x58 : matchesRows Rect3.table2 826 812 r2x58 = true := by decide +kernel
theorem eq_r2x59 : matchesRows Rect3.table2 840 826 r2x59 = true := by decide +kernel
theorem eq_r2x60 : matchesRows Rect3.table2 854 840 r2x60 = true := by decide +kernel
theorem eq_r2x61 : matchesRows Rect3.table2 868 854 r2x61 = true := by decide +kernel
theorem eq_r2x62 : matchesRows Rect3.table2 882 868 r2x62 = true := by decide +kernel
theorem eq_r2x63 : matchesRows Rect3.table2 896 882 r2x63 = true := by decide +kernel
theorem eq_r2x64 : matchesRows Rect3.table2 910 896 r2x64 = true := by decide +kernel
theorem eq_r2x65 : matchesRows Rect3.table2 924 910 r2x65 = true := by decide +kernel
theorem eq_r2x66 : matchesRows Rect3.table2 938 924 r2x66 = true := by decide +kernel
theorem eq_r2x67 : matchesRows Rect3.table2 952 938 r2x67 = true := by decide +kernel
theorem eq_r2x68 : matchesRows Rect3.table2 966 952 r2x68 = true := by decide +kernel
theorem eq_r2x69 : matchesRows Rect3.table2 980 966 r2x69 = true := by decide +kernel
theorem eq_r2x70 : matchesRows Rect3.table2 994 980 r2x70 = true := by decide +kernel
theorem eq_r2x71 : matchesRows Rect3.table2 1008 994 r2x71 = true := by decide +kernel
theorem eq_r2x72 : matchesRows Rect3.table2 1022 1008 r2x72 = true := by decide +kernel
theorem eq_r2x73 : matchesRows Rect3.table2 1036 1022 r2x73 = true := by decide +kernel
theorem eq_r2x74 : matchesRows Rect3.table2 1050 1036 r2x74 = true := by decide +kernel
theorem eq_r2x75 : matchesRows Rect3.table2 1064 1050 r2x75 = true := by decide +kernel
theorem eq_r2x76 : matchesRows Rect3.table2 1078 1064 r2x76 = true := by decide +kernel
theorem eq_r2x77 : matchesRows Rect3.table2 1092 1078 r2x77 = true := by decide +kernel
theorem eq_r2x78 : matchesRows Rect3.table2 1106 1092 r2x78 = true := by decide +kernel
theorem eq_r2x79 : matchesRows Rect3.table2 1120 1106 r2x79 = true := by decide +kernel
theorem eq_r2x80 : matchesRows Rect3.table2 1134 1120 r2x80 = true := by decide +kernel
theorem eq_r2x81 : matchesRows Rect3.table2 1148 1134 r2x81 = true := by decide +kernel
theorem eq_r2x82 : matchesRows Rect3.table2 1153 1148 r2x82 = true := by decide +kernel
theorem eq2 : matchesRows Rect3.table2 Rect3.table2.total Rect3.table2.kept (entries a2) = true := by decide +kernel
theorem layer2 : Level 2 a2 Rect3.table2 :=
  ⟨(Matched.append (Matched.append (Matched.append (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 2 r2x0 from ok_r2x0) eq_r2x0) (Matched.partOK (show Ready 2 r2x1 from ok_r2x1) eq_r2x1)) (Matched.append (Matched.partOK (show Ready 2 r2x2 from ok_r2x2) eq_r2x2) (Matched.append (Matched.partOK (show Ready 2 r2x3 from ok_r2x3) eq_r2x3) (Matched.partOK (show Ready 2 r2x4 from ok_r2x4) eq_r2x4)))) (Matched.append (Matched.append (Matched.partOK (show Ready 2 r2x5 from ok_r2x5) eq_r2x5) (Matched.partOK (show Ready 2 r2x6 from ok_r2x6) eq_r2x6)) (Matched.append (Matched.partOK (show Ready 2 r2x7 from ok_r2x7) eq_r2x7) (Matched.append (Matched.partOK (show Ready 2 r2x8 from ok_r2x8) eq_r2x8) (Matched.partOK (show Ready 2 r2x9 from ok_r2x9) eq_r2x9))))) (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 2 r2x10 from ok_r2x10) eq_r2x10) (Matched.partOK (show Ready 2 r2x11 from ok_r2x11) eq_r2x11)) (Matched.append (Matched.partOK (show Ready 2 r2x12 from ok_r2x12) eq_r2x12) (Matched.append (Matched.partOK (show Ready 2 r2x13 from ok_r2x13) eq_r2x13) (Matched.partOK (show Ready 2 r2x14 from ok_r2x14) eq_r2x14)))) (Matched.append (Matched.append (Matched.partOK (show Ready 2 r2x15 from ok_r2x15) eq_r2x15) (Matched.partOK (show Ready 2 r2x16 from ok_r2x16) eq_r2x16)) (Matched.append (Matched.partOK (show Ready 2 r2x17 from ok_r2x17) eq_r2x17) (Matched.append (Matched.partOK (show Ready 2 r2x18 from ok_r2x18) eq_r2x18) (Matched.partOK (show Ready 2 r2x19 from ok_r2x19) eq_r2x19)))))) (Matched.append (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 2 r2x20 from ok_r2x20) eq_r2x20) (Matched.partOK (show Ready 2 r2x21 from ok_r2x21) eq_r2x21)) (Matched.append (Matched.partOK (show Ready 2 r2x22 from ok_r2x22) eq_r2x22) (Matched.append (Matched.partOK (show Ready 2 r2x23 from ok_r2x23) eq_r2x23) (Matched.partOK (show Ready 2 r2x24 from ok_r2x24) eq_r2x24)))) (Matched.append (Matched.append (Matched.partOK (show Ready 2 r2x25 from ok_r2x25) eq_r2x25) (Matched.partOK (show Ready 2 r2x26 from ok_r2x26) eq_r2x26)) (Matched.append (Matched.partOK (show Ready 2 r2x27 from ok_r2x27) eq_r2x27) (Matched.append (Matched.partOK (show Ready 2 r2x28 from ok_r2x28) eq_r2x28) (Matched.partOK (show Ready 2 r2x29 from ok_r2x29) eq_r2x29))))) (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 2 r2x30 from ok_r2x30) eq_r2x30) (Matched.partOK (show Ready 2 r2x31 from ok_r2x31) eq_r2x31)) (Matched.append (Matched.partOK (show Ready 2 r2x32 from ok_r2x32) eq_r2x32) (Matched.append (Matched.partOK (show Ready 2 r2x33 from ok_r2x33) eq_r2x33) (Matched.partOK (show Ready 2 r2x34 from ok_r2x34) eq_r2x34)))) (Matched.append (Matched.append (Matched.partOK (show Ready 2 r2x35 from ok_r2x35) eq_r2x35) (Matched.append (Matched.partOK (show Ready 2 r2x36 from ok_r2x36) eq_r2x36) (Matched.partOK (show Ready 2 r2x37 from ok_r2x37) eq_r2x37))) (Matched.append (Matched.partOK (show Ready 2 r2x38 from ok_r2x38) eq_r2x38) (Matched.append (Matched.partOK (show Ready 2 r2x39 from ok_r2x39) eq_r2x39) (Matched.partOK (show Ready 2 r2x40 from ok_r2x40) eq_r2x40))))))) (Matched.append (Matched.append (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 2 r2x41 from ok_r2x41) eq_r2x41) (Matched.partOK (show Ready 2 r2x42 from ok_r2x42) eq_r2x42)) (Matched.append (Matched.partOK (show Ready 2 r2x43 from ok_r2x43) eq_r2x43) (Matched.append (Matched.partOK (show Ready 2 r2x44 from ok_r2x44) eq_r2x44) (Matched.partOK (show Ready 2 r2x45 from ok_r2x45) eq_r2x45)))) (Matched.append (Matched.append (Matched.partOK (show Ready 2 r2x46 from ok_r2x46) eq_r2x46) (Matched.partOK (show Ready 2 r2x47 from ok_r2x47) eq_r2x47)) (Matched.append (Matched.partOK (show Ready 2 r2x48 from ok_r2x48) eq_r2x48) (Matched.append (Matched.partOK (show Ready 2 r2x49 from ok_r2x49) eq_r2x49) (Matched.partOK (show Ready 2 r2x50 from ok_r2x50) eq_r2x50))))) (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 2 r2x51 from ok_r2x51) eq_r2x51) (Matched.partOK (show Ready 2 r2x52 from ok_r2x52) eq_r2x52)) (Matched.append (Matched.partOK (show Ready 2 r2x53 from ok_r2x53) eq_r2x53) (Matched.append (Matched.partOK (show Ready 2 r2x54 from ok_r2x54) eq_r2x54) (Matched.partOK (show Ready 2 r2x55 from ok_r2x55) eq_r2x55)))) (Matched.append (Matched.append (Matched.partOK (show Ready 2 r2x56 from ok_r2x56) eq_r2x56) (Matched.append (Matched.partOK (show Ready 2 r2x57 from ok_r2x57) eq_r2x57) (Matched.partOK (show Ready 2 r2x58 from ok_r2x58) eq_r2x58))) (Matched.append (Matched.partOK (show Ready 2 r2x59 from ok_r2x59) eq_r2x59) (Matched.append (Matched.partOK (show Ready 2 r2x60 from ok_r2x60) eq_r2x60) (Matched.partOK (show Ready 2 r2x61 from ok_r2x61) eq_r2x61)))))) (Matched.append (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 2 r2x62 from ok_r2x62) eq_r2x62) (Matched.partOK (show Ready 2 r2x63 from ok_r2x63) eq_r2x63)) (Matched.append (Matched.partOK (show Ready 2 r2x64 from ok_r2x64) eq_r2x64) (Matched.append (Matched.partOK (show Ready 2 r2x65 from ok_r2x65) eq_r2x65) (Matched.partOK (show Ready 2 r2x66 from ok_r2x66) eq_r2x66)))) (Matched.append (Matched.append (Matched.partOK (show Ready 2 r2x67 from ok_r2x67) eq_r2x67) (Matched.partOK (show Ready 2 r2x68 from ok_r2x68) eq_r2x68)) (Matched.append (Matched.partOK (show Ready 2 r2x69 from ok_r2x69) eq_r2x69) (Matched.append (Matched.partOK (show Ready 2 r2x70 from ok_r2x70) eq_r2x70) (Matched.partOK (show Ready 2 r2x71 from ok_r2x71) eq_r2x71))))) (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 2 r2x72 from ok_r2x72) eq_r2x72) (Matched.partOK (show Ready 2 r2x73 from ok_r2x73) eq_r2x73)) (Matched.append (Matched.partOK (show Ready 2 r2x74 from ok_r2x74) eq_r2x74) (Matched.append (Matched.partOK (show Ready 2 r2x75 from ok_r2x75) eq_r2x75) (Matched.partOK (show Ready 2 r2x76 from ok_r2x76) eq_r2x76)))) (Matched.append (Matched.append (Matched.partOK (show Ready 2 r2x77 from ok_r2x77) eq_r2x77) (Matched.append (Matched.partOK (show Ready 2 r2x78 from ok_r2x78) eq_r2x78) (Matched.partOK (show Ready 2 r2x79 from ok_r2x79) eq_r2x79))) (Matched.append (Matched.partOK (show Ready 2 r2x80 from ok_r2x80) eq_r2x80) (Matched.append (Matched.partOK (show Ready 2 r2x81 from ok_r2x81) eq_r2x81) (Matched.partOK (show Ready 2 r2x82 from ok_r2x82) eq_r2x82)))))))), eq2, (by intro e; contradiction)⟩
theorem eq_r3x0 : matchesRows Rect3.table3 14 0 r3x0 = true := by decide +kernel
theorem eq_r3x1 : matchesRows Rect3.table3 28 14 r3x1 = true := by decide +kernel
theorem eq_r3x2 : matchesRows Rect3.table3 42 28 r3x2 = true := by decide +kernel
theorem eq_r3x3 : matchesRows Rect3.table3 56 42 r3x3 = true := by decide +kernel
theorem eq_r3x4 : matchesRows Rect3.table3 70 56 r3x4 = true := by decide +kernel
theorem eq_r3x5 : matchesRows Rect3.table3 84 70 r3x5 = true := by decide +kernel
theorem eq_r3x6 : matchesRows Rect3.table3 98 84 r3x6 = true := by decide +kernel
theorem eq_r3x7 : matchesRows Rect3.table3 112 98 r3x7 = true := by decide +kernel
theorem eq_r3x8 : matchesRows Rect3.table3 126 112 r3x8 = true := by decide +kernel
theorem eq_r3x9 : matchesRows Rect3.table3 140 126 r3x9 = true := by decide +kernel
theorem eq_r3x10 : matchesRows Rect3.table3 154 140 r3x10 = true := by decide +kernel
theorem eq_r3x11 : matchesRows Rect3.table3 168 154 r3x11 = true := by decide +kernel
theorem eq_r3x12 : matchesRows Rect3.table3 182 168 r3x12 = true := by decide +kernel
theorem eq_r3x13 : matchesRows Rect3.table3 196 182 r3x13 = true := by decide +kernel
theorem eq_r3x14 : matchesRows Rect3.table3 210 196 r3x14 = true := by decide +kernel
theorem eq_r3x15 : matchesRows Rect3.table3 224 210 r3x15 = true := by decide +kernel
theorem eq_r3x16 : matchesRows Rect3.table3 238 224 r3x16 = true := by decide +kernel
theorem eq_r3x17 : matchesRows Rect3.table3 252 238 r3x17 = true := by decide +kernel
theorem eq_r3x18 : matchesRows Rect3.table3 266 252 r3x18 = true := by decide +kernel
theorem eq_r3x19 : matchesRows Rect3.table3 280 266 r3x19 = true := by decide +kernel
theorem eq_r3x20 : matchesRows Rect3.table3 294 280 r3x20 = true := by decide +kernel
theorem eq_r3x21 : matchesRows Rect3.table3 308 294 r3x21 = true := by decide +kernel
theorem eq_r3x22 : matchesRows Rect3.table3 322 308 r3x22 = true := by decide +kernel
theorem eq_r3x23 : matchesRows Rect3.table3 336 322 r3x23 = true := by decide +kernel
theorem eq_r3x24 : matchesRows Rect3.table3 350 336 r3x24 = true := by decide +kernel
theorem eq_r3x25 : matchesRows Rect3.table3 364 350 r3x25 = true := by decide +kernel
theorem eq_r3x26 : matchesRows Rect3.table3 378 364 r3x26 = true := by decide +kernel
theorem eq_r3x27 : matchesRows Rect3.table3 392 378 r3x27 = true := by decide +kernel
theorem eq_r3x28 : matchesRows Rect3.table3 406 392 r3x28 = true := by decide +kernel
theorem eq_r3x29 : matchesRows Rect3.table3 420 406 r3x29 = true := by decide +kernel
theorem eq_r3x30 : matchesRows Rect3.table3 434 420 r3x30 = true := by decide +kernel
theorem eq_r3x31 : matchesRows Rect3.table3 448 434 r3x31 = true := by decide +kernel
theorem eq_r3x32 : matchesRows Rect3.table3 462 448 r3x32 = true := by decide +kernel
theorem eq_r3x33 : matchesRows Rect3.table3 476 462 r3x33 = true := by decide +kernel
theorem eq_r3x34 : matchesRows Rect3.table3 490 476 r3x34 = true := by decide +kernel
theorem eq_r3x35 : matchesRows Rect3.table3 504 490 r3x35 = true := by decide +kernel
theorem eq_r3x36 : matchesRows Rect3.table3 518 504 r3x36 = true := by decide +kernel
theorem eq_r3x37 : matchesRows Rect3.table3 532 518 r3x37 = true := by decide +kernel
theorem eq_r3x38 : matchesRows Rect3.table3 546 532 r3x38 = true := by decide +kernel
theorem eq_r3x39 : matchesRows Rect3.table3 560 546 r3x39 = true := by decide +kernel
theorem eq_r3x40 : matchesRows Rect3.table3 574 560 r3x40 = true := by decide +kernel
theorem eq_r3x41 : matchesRows Rect3.table3 588 574 r3x41 = true := by decide +kernel
theorem eq_r3x42 : matchesRows Rect3.table3 602 588 r3x42 = true := by decide +kernel
theorem eq_r3x43 : matchesRows Rect3.table3 616 602 r3x43 = true := by decide +kernel
theorem eq_r3x44 : matchesRows Rect3.table3 630 616 r3x44 = true := by decide +kernel
theorem eq_r3x45 : matchesRows Rect3.table3 644 630 r3x45 = true := by decide +kernel
theorem eq_r3x46 : matchesRows Rect3.table3 658 644 r3x46 = true := by decide +kernel
theorem eq_r3x47 : matchesRows Rect3.table3 672 658 r3x47 = true := by decide +kernel
theorem eq_r3x48 : matchesRows Rect3.table3 686 672 r3x48 = true := by decide +kernel
theorem eq_r3x49 : matchesRows Rect3.table3 700 686 r3x49 = true := by decide +kernel
theorem eq_r3x50 : matchesRows Rect3.table3 714 700 r3x50 = true := by decide +kernel
theorem eq_r3x51 : matchesRows Rect3.table3 728 714 r3x51 = true := by decide +kernel
theorem eq_r3x52 : matchesRows Rect3.table3 742 728 r3x52 = true := by decide +kernel
theorem eq_r3x53 : matchesRows Rect3.table3 756 742 r3x53 = true := by decide +kernel
theorem eq_r3x54 : matchesRows Rect3.table3 770 756 r3x54 = true := by decide +kernel
theorem eq_r3x55 : matchesRows Rect3.table3 784 770 r3x55 = true := by decide +kernel
theorem eq_r3x56 : matchesRows Rect3.table3 798 784 r3x56 = true := by decide +kernel
theorem eq_r3x57 : matchesRows Rect3.table3 812 798 r3x57 = true := by decide +kernel
theorem eq_r3x58 : matchesRows Rect3.table3 826 812 r3x58 = true := by decide +kernel
theorem eq_r3x59 : matchesRows Rect3.table3 840 826 r3x59 = true := by decide +kernel
theorem eq_r3x60 : matchesRows Rect3.table3 854 840 r3x60 = true := by decide +kernel
theorem eq_r3x61 : matchesRows Rect3.table3 868 854 r3x61 = true := by decide +kernel
theorem eq_r3x62 : matchesRows Rect3.table3 882 868 r3x62 = true := by decide +kernel
theorem eq_r3x63 : matchesRows Rect3.table3 896 882 r3x63 = true := by decide +kernel
theorem eq_r3x64 : matchesRows Rect3.table3 910 896 r3x64 = true := by decide +kernel
theorem eq_r3x65 : matchesRows Rect3.table3 924 910 r3x65 = true := by decide +kernel
theorem eq_r3x66 : matchesRows Rect3.table3 938 924 r3x66 = true := by decide +kernel
theorem eq_r3x67 : matchesRows Rect3.table3 952 938 r3x67 = true := by decide +kernel
theorem eq_r3x68 : matchesRows Rect3.table3 963 952 r3x68 = true := by decide +kernel
theorem eq3 : matchesRows Rect3.table3 Rect3.table3.total Rect3.table3.kept (entries a3) = true := by decide +kernel
theorem layer3 : Level 3 a3 Rect3.table3 :=
  ⟨(Matched.append (Matched.append (Matched.append (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 3 r3x0 from ok_r3x0) eq_r3x0) (Matched.partOK (show Ready 3 r3x1 from ok_r3x1) eq_r3x1)) (Matched.append (Matched.partOK (show Ready 3 r3x2 from ok_r3x2) eq_r3x2) (Matched.partOK (show Ready 3 r3x3 from ok_r3x3) eq_r3x3))) (Matched.append (Matched.append (Matched.partOK (show Ready 3 r3x4 from ok_r3x4) eq_r3x4) (Matched.partOK (show Ready 3 r3x5 from ok_r3x5) eq_r3x5)) (Matched.append (Matched.partOK (show Ready 3 r3x6 from ok_r3x6) eq_r3x6) (Matched.partOK (show Ready 3 r3x7 from ok_r3x7) eq_r3x7)))) (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 3 r3x8 from ok_r3x8) eq_r3x8) (Matched.partOK (show Ready 3 r3x9 from ok_r3x9) eq_r3x9)) (Matched.append (Matched.partOK (show Ready 3 r3x10 from ok_r3x10) eq_r3x10) (Matched.partOK (show Ready 3 r3x11 from ok_r3x11) eq_r3x11))) (Matched.append (Matched.append (Matched.partOK (show Ready 3 r3x12 from ok_r3x12) eq_r3x12) (Matched.partOK (show Ready 3 r3x13 from ok_r3x13) eq_r3x13)) (Matched.append (Matched.partOK (show Ready 3 r3x14 from ok_r3x14) eq_r3x14) (Matched.append (Matched.partOK (show Ready 3 r3x15 from ok_r3x15) eq_r3x15) (Matched.partOK (show Ready 3 r3x16 from ok_r3x16) eq_r3x16)))))) (Matched.append (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 3 r3x17 from ok_r3x17) eq_r3x17) (Matched.partOK (show Ready 3 r3x18 from ok_r3x18) eq_r3x18)) (Matched.append (Matched.partOK (show Ready 3 r3x19 from ok_r3x19) eq_r3x19) (Matched.partOK (show Ready 3 r3x20 from ok_r3x20) eq_r3x20))) (Matched.append (Matched.append (Matched.partOK (show Ready 3 r3x21 from ok_r3x21) eq_r3x21) (Matched.partOK (show Ready 3 r3x22 from ok_r3x22) eq_r3x22)) (Matched.append (Matched.partOK (show Ready 3 r3x23 from ok_r3x23) eq_r3x23) (Matched.partOK (show Ready 3 r3x24 from ok_r3x24) eq_r3x24)))) (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 3 r3x25 from ok_r3x25) eq_r3x25) (Matched.partOK (show Ready 3 r3x26 from ok_r3x26) eq_r3x26)) (Matched.append (Matched.partOK (show Ready 3 r3x27 from ok_r3x27) eq_r3x27) (Matched.partOK (show Ready 3 r3x28 from ok_r3x28) eq_r3x28))) (Matched.append (Matched.append (Matched.partOK (show Ready 3 r3x29 from ok_r3x29) eq_r3x29) (Matched.partOK (show Ready 3 r3x30 from ok_r3x30) eq_r3x30)) (Matched.append (Matched.partOK (show Ready 3 r3x31 from ok_r3x31) eq_r3x31) (Matched.append (Matched.partOK (show Ready 3 r3x32 from ok_r3x32) eq_r3x32) (Matched.partOK (show Ready 3 r3x33 from ok_r3x33) eq_r3x33))))))) (Matched.append (Matched.append (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 3 r3x34 from ok_r3x34) eq_r3x34) (Matched.partOK (show Ready 3 r3x35 from ok_r3x35) eq_r3x35)) (Matched.append (Matched.partOK (show Ready 3 r3x36 from ok_r3x36) eq_r3x36) (Matched.partOK (show Ready 3 r3x37 from ok_r3x37) eq_r3x37))) (Matched.append (Matched.append (Matched.partOK (show Ready 3 r3x38 from ok_r3x38) eq_r3x38) (Matched.partOK (show Ready 3 r3x39 from ok_r3x39) eq_r3x39)) (Matched.append (Matched.partOK (show Ready 3 r3x40 from ok_r3x40) eq_r3x40) (Matched.partOK (show Ready 3 r3x41 from ok_r3x41) eq_r3x41)))) (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 3 r3x42 from ok_r3x42) eq_r3x42) (Matched.partOK (show Ready 3 r3x43 from ok_r3x43) eq_r3x43)) (Matched.append (Matched.partOK (show Ready 3 r3x44 from ok_r3x44) eq_r3x44) (Matched.partOK (show Ready 3 r3x45 from ok_r3x45) eq_r3x45))) (Matched.append (Matched.append (Matched.partOK (show Ready 3 r3x46 from ok_r3x46) eq_r3x46) (Matched.partOK (show Ready 3 r3x47 from ok_r3x47) eq_r3x47)) (Matched.append (Matched.partOK (show Ready 3 r3x48 from ok_r3x48) eq_r3x48) (Matched.append (Matched.partOK (show Ready 3 r3x49 from ok_r3x49) eq_r3x49) (Matched.partOK (show Ready 3 r3x50 from ok_r3x50) eq_r3x50)))))) (Matched.append (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 3 r3x51 from ok_r3x51) eq_r3x51) (Matched.partOK (show Ready 3 r3x52 from ok_r3x52) eq_r3x52)) (Matched.append (Matched.partOK (show Ready 3 r3x53 from ok_r3x53) eq_r3x53) (Matched.partOK (show Ready 3 r3x54 from ok_r3x54) eq_r3x54))) (Matched.append (Matched.append (Matched.partOK (show Ready 3 r3x55 from ok_r3x55) eq_r3x55) (Matched.partOK (show Ready 3 r3x56 from ok_r3x56) eq_r3x56)) (Matched.append (Matched.partOK (show Ready 3 r3x57 from ok_r3x57) eq_r3x57) (Matched.append (Matched.partOK (show Ready 3 r3x58 from ok_r3x58) eq_r3x58) (Matched.partOK (show Ready 3 r3x59 from ok_r3x59) eq_r3x59))))) (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 3 r3x60 from ok_r3x60) eq_r3x60) (Matched.partOK (show Ready 3 r3x61 from ok_r3x61) eq_r3x61)) (Matched.append (Matched.partOK (show Ready 3 r3x62 from ok_r3x62) eq_r3x62) (Matched.partOK (show Ready 3 r3x63 from ok_r3x63) eq_r3x63))) (Matched.append (Matched.append (Matched.partOK (show Ready 3 r3x64 from ok_r3x64) eq_r3x64) (Matched.partOK (show Ready 3 r3x65 from ok_r3x65) eq_r3x65)) (Matched.append (Matched.partOK (show Ready 3 r3x66 from ok_r3x66) eq_r3x66) (Matched.append (Matched.partOK (show Ready 3 r3x67 from ok_r3x67) eq_r3x67) (Matched.partOK (show Ready 3 r3x68 from ok_r3x68) eq_r3x68)))))))), eq3, (by intro e; contradiction)⟩
theorem eq_r4x0 : matchesRows Rect3.table4 14 0 r4x0 = true := by decide +kernel
theorem eq_r4x1 : matchesRows Rect3.table4 28 14 r4x1 = true := by decide +kernel
theorem eq_r4x2 : matchesRows Rect3.table4 42 28 r4x2 = true := by decide +kernel
theorem eq_r4x3 : matchesRows Rect3.table4 56 42 r4x3 = true := by decide +kernel
theorem eq_r4x4 : matchesRows Rect3.table4 70 56 r4x4 = true := by decide +kernel
theorem eq_r4x5 : matchesRows Rect3.table4 84 70 r4x5 = true := by decide +kernel
theorem eq_r4x6 : matchesRows Rect3.table4 98 84 r4x6 = true := by decide +kernel
theorem eq_r4x7 : matchesRows Rect3.table4 112 98 r4x7 = true := by decide +kernel
theorem eq_r4x8 : matchesRows Rect3.table4 126 112 r4x8 = true := by decide +kernel
theorem eq_r4x9 : matchesRows Rect3.table4 140 126 r4x9 = true := by decide +kernel
theorem eq_r4x10 : matchesRows Rect3.table4 154 140 r4x10 = true := by decide +kernel
theorem eq_r4x11 : matchesRows Rect3.table4 168 154 r4x11 = true := by decide +kernel
theorem eq_r4x12 : matchesRows Rect3.table4 182 168 r4x12 = true := by decide +kernel
theorem eq_r4x13 : matchesRows Rect3.table4 196 182 r4x13 = true := by decide +kernel
theorem eq_r4x14 : matchesRows Rect3.table4 210 196 r4x14 = true := by decide +kernel
theorem eq_r4x15 : matchesRows Rect3.table4 224 210 r4x15 = true := by decide +kernel
theorem eq_r4x16 : matchesRows Rect3.table4 238 224 r4x16 = true := by decide +kernel
theorem eq_r4x17 : matchesRows Rect3.table4 252 238 r4x17 = true := by decide +kernel
theorem eq_r4x18 : matchesRows Rect3.table4 266 252 r4x18 = true := by decide +kernel
theorem eq_r4x19 : matchesRows Rect3.table4 280 266 r4x19 = true := by decide +kernel
theorem eq_r4x20 : matchesRows Rect3.table4 294 280 r4x20 = true := by decide +kernel
theorem eq_r4x21 : matchesRows Rect3.table4 308 294 r4x21 = true := by decide +kernel
theorem eq_r4x22 : matchesRows Rect3.table4 314 308 r4x22 = true := by decide +kernel
theorem eq4 : matchesRows Rect3.table4 Rect3.table4.total Rect3.table4.kept (entries a4) = true := by decide +kernel
theorem layer4 : Level 4 a4 Rect3.table4 :=
  ⟨(Matched.append (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 4 r4x0 from ok_r4x0) eq_r4x0) (Matched.partOK (show Ready 4 r4x1 from ok_r4x1) eq_r4x1)) (Matched.append (Matched.partOK (show Ready 4 r4x2 from ok_r4x2) eq_r4x2) (Matched.append (Matched.partOK (show Ready 4 r4x3 from ok_r4x3) eq_r4x3) (Matched.partOK (show Ready 4 r4x4 from ok_r4x4) eq_r4x4)))) (Matched.append (Matched.append (Matched.partOK (show Ready 4 r4x5 from ok_r4x5) eq_r4x5) (Matched.append (Matched.partOK (show Ready 4 r4x6 from ok_r4x6) eq_r4x6) (Matched.partOK (show Ready 4 r4x7 from ok_r4x7) eq_r4x7))) (Matched.append (Matched.partOK (show Ready 4 r4x8 from ok_r4x8) eq_r4x8) (Matched.append (Matched.partOK (show Ready 4 r4x9 from ok_r4x9) eq_r4x9) (Matched.partOK (show Ready 4 r4x10 from ok_r4x10) eq_r4x10))))) (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 4 r4x11 from ok_r4x11) eq_r4x11) (Matched.append (Matched.partOK (show Ready 4 r4x12 from ok_r4x12) eq_r4x12) (Matched.partOK (show Ready 4 r4x13 from ok_r4x13) eq_r4x13))) (Matched.append (Matched.partOK (show Ready 4 r4x14 from ok_r4x14) eq_r4x14) (Matched.append (Matched.partOK (show Ready 4 r4x15 from ok_r4x15) eq_r4x15) (Matched.partOK (show Ready 4 r4x16 from ok_r4x16) eq_r4x16)))) (Matched.append (Matched.append (Matched.partOK (show Ready 4 r4x17 from ok_r4x17) eq_r4x17) (Matched.append (Matched.partOK (show Ready 4 r4x18 from ok_r4x18) eq_r4x18) (Matched.partOK (show Ready 4 r4x19 from ok_r4x19) eq_r4x19))) (Matched.append (Matched.partOK (show Ready 4 r4x20 from ok_r4x20) eq_r4x20) (Matched.append (Matched.partOK (show Ready 4 r4x21 from ok_r4x21) eq_r4x21) (Matched.partOK (show Ready 4 r4x22 from ok_r4x22) eq_r4x22)))))), eq4, (by intro e; contradiction)⟩
theorem eq_r5x0 : matchesRows Rect3.table5 14 0 r5x0 = true := by decide +kernel
theorem eq_r5x1 : matchesRows Rect3.table5 28 14 r5x1 = true := by decide +kernel
theorem eq_r5x2 : matchesRows Rect3.table5 42 28 r5x2 = true := by decide +kernel
theorem eq_r5x3 : matchesRows Rect3.table5 56 42 r5x3 = true := by decide +kernel
theorem eq_r5x4 : matchesRows Rect3.table5 70 56 r5x4 = true := by decide +kernel
theorem eq_r5x5 : matchesRows Rect3.table5 84 70 r5x5 = true := by decide +kernel
theorem eq_r5x6 : matchesRows Rect3.table5 98 84 r5x6 = true := by decide +kernel
theorem eq_r5x7 : matchesRows Rect3.table5 112 98 r5x7 = true := by decide +kernel
theorem eq_r5x8 : matchesRows Rect3.table5 126 112 r5x8 = true := by decide +kernel
theorem eq_r5x9 : matchesRows Rect3.table5 140 126 r5x9 = true := by decide +kernel
theorem eq_r5x10 : matchesRows Rect3.table5 150 140 r5x10 = true := by decide +kernel
theorem eq5 : matchesRows Rect3.table5 Rect3.table5.total Rect3.table5.kept (entries a5) = true := by decide +kernel
theorem layer5 : Level 5 a5 Rect3.table5 :=
  ⟨(Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 5 r5x0 from ok_r5x0) eq_r5x0) (Matched.partOK (show Ready 5 r5x1 from ok_r5x1) eq_r5x1)) (Matched.append (Matched.partOK (show Ready 5 r5x2 from ok_r5x2) eq_r5x2) (Matched.append (Matched.partOK (show Ready 5 r5x3 from ok_r5x3) eq_r5x3) (Matched.partOK (show Ready 5 r5x4 from ok_r5x4) eq_r5x4)))) (Matched.append (Matched.append (Matched.partOK (show Ready 5 r5x5 from ok_r5x5) eq_r5x5) (Matched.append (Matched.partOK (show Ready 5 r5x6 from ok_r5x6) eq_r5x6) (Matched.partOK (show Ready 5 r5x7 from ok_r5x7) eq_r5x7))) (Matched.append (Matched.partOK (show Ready 5 r5x8 from ok_r5x8) eq_r5x8) (Matched.append (Matched.partOK (show Ready 5 r5x9 from ok_r5x9) eq_r5x9) (Matched.partOK (show Ready 5 r5x10 from ok_r5x10) eq_r5x10))))), eq5, (by intro e; contradiction)⟩
theorem eq_r6x0 : matchesRows Rect3.table6 14 0 r6x0 = true := by decide +kernel
theorem eq_r6x1 : matchesRows Rect3.table6 28 14 r6x1 = true := by decide +kernel
theorem eq_r6x2 : matchesRows Rect3.table6 42 28 r6x2 = true := by decide +kernel
theorem eq_r6x3 : matchesRows Rect3.table6 56 42 r6x3 = true := by decide +kernel
theorem eq_r6x4 : matchesRows Rect3.table6 70 56 r6x4 = true := by decide +kernel
theorem eq_r6x5 : matchesRows Rect3.table6 84 70 r6x5 = true := by decide +kernel
theorem eq_r6x6 : matchesRows Rect3.table6 98 84 r6x6 = true := by decide +kernel
theorem eq_r6x7 : matchesRows Rect3.table6 112 98 r6x7 = true := by decide +kernel
theorem eq_r6x8 : matchesRows Rect3.table6 126 112 r6x8 = true := by decide +kernel
theorem eq_r6x9 : matchesRows Rect3.table6 140 126 r6x9 = true := by decide +kernel
theorem eq_r6x10 : matchesRows Rect3.table6 145 140 r6x10 = true := by decide +kernel
theorem eq6 : matchesRows Rect3.table6 Rect3.table6.total Rect3.table6.kept (entries a6) = true := by decide +kernel
theorem layer6 : Level 6 a6 Rect3.table6 :=
  ⟨(Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 6 r6x0 from ok_r6x0) eq_r6x0) (Matched.partOK (show Ready 6 r6x1 from ok_r6x1) eq_r6x1)) (Matched.append (Matched.partOK (show Ready 6 r6x2 from ok_r6x2) eq_r6x2) (Matched.append (Matched.partOK (show Ready 6 r6x3 from ok_r6x3) eq_r6x3) (Matched.partOK (show Ready 6 r6x4 from ok_r6x4) eq_r6x4)))) (Matched.append (Matched.append (Matched.partOK (show Ready 6 r6x5 from ok_r6x5) eq_r6x5) (Matched.append (Matched.partOK (show Ready 6 r6x6 from ok_r6x6) eq_r6x6) (Matched.partOK (show Ready 6 r6x7 from ok_r6x7) eq_r6x7))) (Matched.append (Matched.partOK (show Ready 6 r6x8 from ok_r6x8) eq_r6x8) (Matched.append (Matched.partOK (show Ready 6 r6x9 from ok_r6x9) eq_r6x9) (Matched.partOK (show Ready 6 r6x10 from ok_r6x10) eq_r6x10))))), eq6, (by intro e; contradiction)⟩
theorem eq_r7x0 : matchesRows Rect3.table7 14 0 r7x0 = true := by decide +kernel
theorem eq_r7x1 : matchesRows Rect3.table7 25 14 r7x1 = true := by decide +kernel
theorem eq7 : matchesRows Rect3.table7 Rect3.table7.total Rect3.table7.kept (entries a7) = true := by decide +kernel
theorem layer7 : Level 7 a7 Rect3.table7 :=
  ⟨(Matched.append (Matched.partOK (show Ready 7 r7x0 from ok_r7x0) eq_r7x0) (Matched.partOK (show Ready 7 r7x1 from ok_r7x1) eq_r7x1)), eq7, (by intro e; contradiction)⟩
theorem eq_r8x0 : matchesRows Rect3.table8 8 0 r8x0 = true := by decide +kernel
theorem eq8 : matchesRows Rect3.table8 Rect3.table8.total Rect3.table8.kept (entries a8) = true := by decide +kernel
theorem layer8 : Level 8 a8 Rect3.table8 :=
  ⟨(Matched.partOK (show Ready 8 r8x0 from ok_r8x0) eq_r8x0), eq8, (by intro e; contradiction)⟩
theorem eq_r9x0 : matchesRows Rect3.table9 6 0 r9x0 = true := by decide +kernel
theorem eq9 : matchesRows Rect3.table9 Rect3.table9.total Rect3.table9.kept (entries a9) = true := by decide +kernel
theorem layer9 : Level 9 a9 Rect3.table9 :=
  ⟨(Matched.partOK (show Ready 9 r9x0 from ok_r9x0) eq_r9x0), eq9, (by intro e; contradiction)⟩
theorem eq_r10x0 : matchesRows Rect3.table10 3 0 r10x0 = true := by decide +kernel
theorem eq10 : matchesRows Rect3.table10 Rect3.table10.total Rect3.table10.kept (entries a10) = true := by decide +kernel
theorem layer10 : Level 10 a10 Rect3.table10 :=
  ⟨(Matched.partOK (show Ready 10 r10x0 from ok_r10x0) eq_r10x0), eq10, (by intro e; contradiction)⟩
theorem eq_r11x0 : matchesRows Rect3.table11 3 0 r11x0 = true := by decide +kernel
theorem eq11 : matchesRows Rect3.table11 Rect3.table11.total Rect3.table11.kept (entries a11) = true := by decide +kernel
theorem layer11 : Level 11 a11 Rect3.table11 :=
  ⟨(Matched.partOK (show Ready 11 r11x0 from ok_r11x0) eq_r11x0), eq11, (by intro e; contradiction)⟩
theorem eq_r12x0 : matchesRows Rect3.table12 3 0 r12x0 = true := by decide +kernel
theorem eq12 : matchesRows Rect3.table12 Rect3.table12.total Rect3.table12.kept (entries a12) = true := by decide +kernel
theorem layer12 : Level 12 a12 Rect3.table12 :=
  ⟨(Matched.partOK (show Ready 12 r12x0 from ok_r12x0) eq_r12x0), eq12, (by intro e; contradiction)⟩
theorem eq_r13x0 : matchesRows Rect3.table13 2 0 r13x0 = true := by decide +kernel
theorem eq13 : matchesRows Rect3.table13 Rect3.table13.total Rect3.table13.kept (entries a13) = true := by decide +kernel
theorem layer13 : Level 13 a13 Rect3.table13 :=
  ⟨(Matched.partOK (show Ready 13 r13x0 from ok_r13x0) eq_r13x0), eq13, (by intro e; contradiction)⟩
theorem eq_r14x0 : matchesRows Rect3.table14 1 0 r14x0 = true := by decide +kernel
theorem eq14 : matchesRows Rect3.table14 Rect3.table14.total Rect3.table14.kept (entries a14) = true := by decide +kernel
theorem layer14 : Level 14 a14 Rect3.table14 :=
  ⟨(Matched.partOK (show Ready 14 r14x0 from ok_r14x0) eq_r14x0), eq14, (by intro e; contradiction)⟩
theorem eq_r15x0 : matchesRows Rect3.table15 1 0 r15x0 = true := by decide +kernel
theorem eq15 : matchesRows Rect3.table15 Rect3.table15.total Rect3.table15.kept (entries a15) = true := by decide +kernel
theorem layer15 : Level 15 a15 Rect3.table15 :=
  ⟨(Matched.partOK (show Ready 15 r15x0 from ok_r15x0) eq_r15x0), eq15, (by intro e; contradiction)⟩
theorem eq_r16x0 : matchesRows Rect3.table16 1 0 r16x0 = true := by decide +kernel
theorem eq16 : matchesRows Rect3.table16 Rect3.table16.total Rect3.table16.kept (entries a16) = true := by decide +kernel
theorem layer16 : Level 16 a16 Rect3.table16 :=
  ⟨(Matched.partOK (show Ready 16 r16x0 from ok_r16x0) eq_r16x0), eq16, (by intro e; contradiction)⟩
theorem eq_r17x0 : matchesRows Rect3.table17 1 0 r17x0 = true := by decide +kernel
theorem eq17 : matchesRows Rect3.table17 Rect3.table17.total Rect3.table17.kept (entries a17) = true := by decide +kernel
theorem layer17 : Level 17 a17 Rect3.table17 :=
  ⟨(Matched.partOK (show Ready 17 r17x0 from ok_r17x0) eq_r17x0), eq17, (by intro e; contradiction)⟩
theorem eq_r18x0 : matchesRows Rect3.table18 1 0 r18x0 = true := by decide +kernel
theorem eq18 : matchesRows Rect3.table18 Rect3.table18.total Rect3.table18.kept (entries a18) = true := by decide +kernel
theorem layer18 : Level 18 a18 Rect3.table18 :=
  ⟨(Matched.partOK (show Ready 18 r18x0 from ok_r18x0) eq_r18x0), eq18, (by intro e; contradiction)⟩
theorem eq_r19x0 : matchesRows Rect3.table19 1 0 r19x0 = true := by decide +kernel
theorem eq19 : matchesRows Rect3.table19 Rect3.table19.total Rect3.table19.kept (entries a19) = true := by decide +kernel
theorem layer19 : Level 19 a19 Rect3.table19 :=
  ⟨(Matched.partOK (show Ready 19 r19x0 from ok_r19x0) eq_r19x0), eq19, (by intro e; contradiction)⟩
theorem eq_r20x0 : matchesRows Rect3.table20 1 0 r20x0 = true := by decide +kernel
theorem eq20 : matchesRows Rect3.table20 Rect3.table20.total Rect3.table20.kept (entries a20) = true := by decide +kernel
theorem layer20 : Level 20 a20 Rect3.table20 :=
  ⟨(Matched.partOK (show Ready 20 r20x0 from ok_r20x0) eq_r20x0), eq20, (by intro e; contradiction)⟩
theorem eq_r21x0 : matchesRows Rect3.table21 1 0 r21x0 = true := by decide +kernel
theorem eq21 : matchesRows Rect3.table21 Rect3.table21.total Rect3.table21.kept (entries a21) = true := by decide +kernel
theorem layer21 : Level 21 a21 Rect3.table21 :=
  ⟨(Matched.partOK (show Ready 21 r21x0 from ok_r21x0) eq_r21x0), eq21, (by intro e; contradiction)⟩
theorem eq_r22x0 : matchesRows Rect3.table22 1 0 r22x0 = true := by decide +kernel
theorem eq22 : matchesRows Rect3.table22 Rect3.table22.total Rect3.table22.kept (entries a22) = true := by decide +kernel
theorem layer22 : Level 22 a22 Rect3.table22 :=
  ⟨(Matched.partOK (show Ready 22 r22x0 from ok_r22x0) eq_r22x0), eq22, (by intro e; contradiction)⟩
theorem eq23 : matchesRows Rect3.table23 Rect3.table23.total Rect3.table23.kept (entries a23) = true := by decide +kernel
theorem layer23 : Level 23 a23 Rect3.table23 :=
  ⟨Matched.empty, eq23, (by intro e; contradiction)⟩
theorem eq24 : matchesRows Rect3.table24 Rect3.table24.total Rect3.table24.kept (entries a24) = true := by decide +kernel
theorem layer24 : Level 24 a24 Rect3.table24 :=
  ⟨Matched.empty, eq24, (by intro e; contradiction)⟩
theorem coherent : Aligned 0 allArrivals Rect3.tables :=
  (.more layer0 (.more layer1 (.more layer2 (.more layer3 (.more layer4 (.more layer5 (.more layer6 (.more layer7 (.more layer8 (.more layer9 (.more layer10 (.more layer11 (.more layer12 (.more layer13 (.more layer14 (.more layer15 (.more layer16 (.more layer17 (.more layer18 (.more layer19 (.more layer20 (.more layer21 (.more layer22 (.more layer23 (.more layer24 .done)))))))))))))))))))))))))
theorem verified : Valid :=
  ⟨levels.2.1,levels.2.2,rfl,rfl,rfl,rfl,hard_ok.1,hard_ok.2.1,
   hard_ok.2.2,coherent,Rect3.complete⟩
#print axioms verified
end Linked3
