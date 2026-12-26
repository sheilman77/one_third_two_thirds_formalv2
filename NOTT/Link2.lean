import NOTT.Skips2
import NOTT.Charges2
/- This module checks the correspondence between the two representations.
   Every source of a charge occurs in the appropriate level of the skip
   certificate, in the same order with the same wait, height and score.
   The first 'kept' entries are exactly those from which skips are tested. -/
namespace Linked2
open Skips2
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 40000000
set_option Elab.async false

def matchesRows (t : Rect2.Table) (stop : Nat) : Nat → List Row → Bool
  | i, [] => i == stop
  | i, x :: xs =>
    let y := Rect2.read t i
    decide (x.u = y.u ∧ x.y = y.y ∧ x.s = y.s) && matchesRows t stop (i+1) xs

def Ready (j : Nat) (kept : List Row) : Prop :=
  part step2 j (intermediate.drop (j+1)) kept = true

inductive Matched (j : Nat) (t : Rect2.Table) : Nat → Nat → Prop where
  | partOK {a b : Nat} {rs : List Row} :
     Ready j rs → matchesRows t b a rs = true → Matched j t a b
  | append {a b c : Nat} : Matched j t a b → Matched j t b c → Matched j t a c
  | empty {a : Nat} : Matched j t a a

def Level (j : Nat) (a : Arrivals) (t : Rect2.Table) : Prop :=
  Matched j t 0 t.kept ∧ matchesRows t t.total t.kept (entries a) = true ∧
  (j = 0 → ∃ xs, matchesRows t t.kept 0 xs = true ∧ opening step2 xs H = true)

inductive Aligned : Nat → List Arrivals → List Rect2.Table → Prop where
  | done {j : Nat} : Aligned j [] []
  | more {j : Nat} {a : Arrivals} {t : Rect2.Table}
        {as : List Arrivals} {ts : List Rect2.Table} :
      Level j a t → Aligned (j+1) as ts → Aligned j (a::as) (t::ts)

def stage := step2
def n := allArrivals.length

def Valid : Prop :=
  low stage n ≥ cutoff stage ∧
  (List.range n).all (fun j => (entries (allArrivals[j]?.getD .empty)).all (chargeReady stage j)) = true ∧
  Rect2.phase.top = stage.top ∧ Rect2.phase.twiceD = stage.twiceD ∧
  Rect2.phase.late = stage.late ∧ Rect2.hard = hard ∧
  hard.length = 25 ∧ hard[0]?.getD 1 = 0 ∧
  (List.range 24).all (fun i => hard[i+1]?.getD 0 == buildSpan hard (i+1)) = true ∧
  Aligned 0 allArrivals Rect2.tables ∧ Rect2.AllCharges Rect2.phase 1 Rect2.tables

theorem eq_r0x0 : matchesRows Rect2.table0 38 0 r0x0 = true := by decide +kernel
theorem eq0 : matchesRows Rect2.table0 Rect2.table0.total Rect2.table0.kept (entries a0) = true := by decide +kernel
theorem layer0 : Level 0 a0 Rect2.table0 :=
  ⟨(Matched.partOK (show Ready 0 r0x0 from ok_r0x0) eq_r0x0), eq0, (fun _ => ⟨r0x0,eq_r0x0,first⟩)⟩
theorem eq_r1x0 : matchesRows Rect2.table1 54 0 r1x0 = true := by decide +kernel
theorem eq_r1x1 : matchesRows Rect2.table1 108 54 r1x1 = true := by decide +kernel
theorem eq_r1x2 : matchesRows Rect2.table1 162 108 r1x2 = true := by decide +kernel
theorem eq_r1x3 : matchesRows Rect2.table1 216 162 r1x3 = true := by decide +kernel
theorem eq_r1x4 : matchesRows Rect2.table1 270 216 r1x4 = true := by decide +kernel
theorem eq_r1x5 : matchesRows Rect2.table1 324 270 r1x5 = true := by decide +kernel
theorem eq_r1x6 : matchesRows Rect2.table1 378 324 r1x6 = true := by decide +kernel
theorem eq_r1x7 : matchesRows Rect2.table1 385 378 r1x7 = true := by decide +kernel
theorem eq1 : matchesRows Rect2.table1 Rect2.table1.total Rect2.table1.kept (entries a1) = true := by decide +kernel
theorem layer1 : Level 1 a1 Rect2.table1 :=
  ⟨(Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 1 r1x0 from ok_r1x0) eq_r1x0) (Matched.partOK (show Ready 1 r1x1 from ok_r1x1) eq_r1x1)) (Matched.append (Matched.partOK (show Ready 1 r1x2 from ok_r1x2) eq_r1x2) (Matched.partOK (show Ready 1 r1x3 from ok_r1x3) eq_r1x3))) (Matched.append (Matched.append (Matched.partOK (show Ready 1 r1x4 from ok_r1x4) eq_r1x4) (Matched.partOK (show Ready 1 r1x5 from ok_r1x5) eq_r1x5)) (Matched.append (Matched.partOK (show Ready 1 r1x6 from ok_r1x6) eq_r1x6) (Matched.partOK (show Ready 1 r1x7 from ok_r1x7) eq_r1x7)))), eq1, (by intro e; contradiction)⟩
theorem eq_r2x0 : matchesRows Rect2.table2 54 0 r2x0 = true := by decide +kernel
theorem eq_r2x1 : matchesRows Rect2.table2 108 54 r2x1 = true := by decide +kernel
theorem eq_r2x2 : matchesRows Rect2.table2 162 108 r2x2 = true := by decide +kernel
theorem eq_r2x3 : matchesRows Rect2.table2 216 162 r2x3 = true := by decide +kernel
theorem eq_r2x4 : matchesRows Rect2.table2 270 216 r2x4 = true := by decide +kernel
theorem eq_r2x5 : matchesRows Rect2.table2 324 270 r2x5 = true := by decide +kernel
theorem eq_r2x6 : matchesRows Rect2.table2 378 324 r2x6 = true := by decide +kernel
theorem eq_r2x7 : matchesRows Rect2.table2 432 378 r2x7 = true := by decide +kernel
theorem eq_r2x8 : matchesRows Rect2.table2 486 432 r2x8 = true := by decide +kernel
theorem eq_r2x9 : matchesRows Rect2.table2 540 486 r2x9 = true := by decide +kernel
theorem eq_r2x10 : matchesRows Rect2.table2 594 540 r2x10 = true := by decide +kernel
theorem eq_r2x11 : matchesRows Rect2.table2 648 594 r2x11 = true := by decide +kernel
theorem eq_r2x12 : matchesRows Rect2.table2 702 648 r2x12 = true := by decide +kernel
theorem eq_r2x13 : matchesRows Rect2.table2 756 702 r2x13 = true := by decide +kernel
theorem eq_r2x14 : matchesRows Rect2.table2 810 756 r2x14 = true := by decide +kernel
theorem eq_r2x15 : matchesRows Rect2.table2 864 810 r2x15 = true := by decide +kernel
theorem eq_r2x16 : matchesRows Rect2.table2 918 864 r2x16 = true := by decide +kernel
theorem eq_r2x17 : matchesRows Rect2.table2 972 918 r2x17 = true := by decide +kernel
theorem eq_r2x18 : matchesRows Rect2.table2 1026 972 r2x18 = true := by decide +kernel
theorem eq_r2x19 : matchesRows Rect2.table2 1080 1026 r2x19 = true := by decide +kernel
theorem eq_r2x20 : matchesRows Rect2.table2 1084 1080 r2x20 = true := by decide +kernel
theorem eq2 : matchesRows Rect2.table2 Rect2.table2.total Rect2.table2.kept (entries a2) = true := by decide +kernel
theorem layer2 : Level 2 a2 Rect2.table2 :=
  ⟨(Matched.append (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 2 r2x0 from ok_r2x0) eq_r2x0) (Matched.partOK (show Ready 2 r2x1 from ok_r2x1) eq_r2x1)) (Matched.append (Matched.partOK (show Ready 2 r2x2 from ok_r2x2) eq_r2x2) (Matched.append (Matched.partOK (show Ready 2 r2x3 from ok_r2x3) eq_r2x3) (Matched.partOK (show Ready 2 r2x4 from ok_r2x4) eq_r2x4)))) (Matched.append (Matched.append (Matched.partOK (show Ready 2 r2x5 from ok_r2x5) eq_r2x5) (Matched.partOK (show Ready 2 r2x6 from ok_r2x6) eq_r2x6)) (Matched.append (Matched.partOK (show Ready 2 r2x7 from ok_r2x7) eq_r2x7) (Matched.append (Matched.partOK (show Ready 2 r2x8 from ok_r2x8) eq_r2x8) (Matched.partOK (show Ready 2 r2x9 from ok_r2x9) eq_r2x9))))) (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 2 r2x10 from ok_r2x10) eq_r2x10) (Matched.partOK (show Ready 2 r2x11 from ok_r2x11) eq_r2x11)) (Matched.append (Matched.partOK (show Ready 2 r2x12 from ok_r2x12) eq_r2x12) (Matched.append (Matched.partOK (show Ready 2 r2x13 from ok_r2x13) eq_r2x13) (Matched.partOK (show Ready 2 r2x14 from ok_r2x14) eq_r2x14)))) (Matched.append (Matched.append (Matched.partOK (show Ready 2 r2x15 from ok_r2x15) eq_r2x15) (Matched.append (Matched.partOK (show Ready 2 r2x16 from ok_r2x16) eq_r2x16) (Matched.partOK (show Ready 2 r2x17 from ok_r2x17) eq_r2x17))) (Matched.append (Matched.partOK (show Ready 2 r2x18 from ok_r2x18) eq_r2x18) (Matched.append (Matched.partOK (show Ready 2 r2x19 from ok_r2x19) eq_r2x19) (Matched.partOK (show Ready 2 r2x20 from ok_r2x20) eq_r2x20)))))), eq2, (by intro e; contradiction)⟩
theorem eq_r3x0 : matchesRows Rect2.table3 54 0 r3x0 = true := by decide +kernel
theorem eq_r3x1 : matchesRows Rect2.table3 108 54 r3x1 = true := by decide +kernel
theorem eq_r3x2 : matchesRows Rect2.table3 162 108 r3x2 = true := by decide +kernel
theorem eq_r3x3 : matchesRows Rect2.table3 216 162 r3x3 = true := by decide +kernel
theorem eq_r3x4 : matchesRows Rect2.table3 270 216 r3x4 = true := by decide +kernel
theorem eq_r3x5 : matchesRows Rect2.table3 324 270 r3x5 = true := by decide +kernel
theorem eq_r3x6 : matchesRows Rect2.table3 378 324 r3x6 = true := by decide +kernel
theorem eq_r3x7 : matchesRows Rect2.table3 432 378 r3x7 = true := by decide +kernel
theorem eq_r3x8 : matchesRows Rect2.table3 486 432 r3x8 = true := by decide +kernel
theorem eq_r3x9 : matchesRows Rect2.table3 540 486 r3x9 = true := by decide +kernel
theorem eq_r3x10 : matchesRows Rect2.table3 594 540 r3x10 = true := by decide +kernel
theorem eq_r3x11 : matchesRows Rect2.table3 648 594 r3x11 = true := by decide +kernel
theorem eq_r3x12 : matchesRows Rect2.table3 702 648 r3x12 = true := by decide +kernel
theorem eq_r3x13 : matchesRows Rect2.table3 756 702 r3x13 = true := by decide +kernel
theorem eq_r3x14 : matchesRows Rect2.table3 810 756 r3x14 = true := by decide +kernel
theorem eq_r3x15 : matchesRows Rect2.table3 864 810 r3x15 = true := by decide +kernel
theorem eq_r3x16 : matchesRows Rect2.table3 918 864 r3x16 = true := by decide +kernel
theorem eq_r3x17 : matchesRows Rect2.table3 960 918 r3x17 = true := by decide +kernel
theorem eq3 : matchesRows Rect2.table3 Rect2.table3.total Rect2.table3.kept (entries a3) = true := by decide +kernel
theorem layer3 : Level 3 a3 Rect2.table3 :=
  ⟨(Matched.append (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 3 r3x0 from ok_r3x0) eq_r3x0) (Matched.partOK (show Ready 3 r3x1 from ok_r3x1) eq_r3x1)) (Matched.append (Matched.partOK (show Ready 3 r3x2 from ok_r3x2) eq_r3x2) (Matched.partOK (show Ready 3 r3x3 from ok_r3x3) eq_r3x3))) (Matched.append (Matched.append (Matched.partOK (show Ready 3 r3x4 from ok_r3x4) eq_r3x4) (Matched.partOK (show Ready 3 r3x5 from ok_r3x5) eq_r3x5)) (Matched.append (Matched.partOK (show Ready 3 r3x6 from ok_r3x6) eq_r3x6) (Matched.append (Matched.partOK (show Ready 3 r3x7 from ok_r3x7) eq_r3x7) (Matched.partOK (show Ready 3 r3x8 from ok_r3x8) eq_r3x8))))) (Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 3 r3x9 from ok_r3x9) eq_r3x9) (Matched.partOK (show Ready 3 r3x10 from ok_r3x10) eq_r3x10)) (Matched.append (Matched.partOK (show Ready 3 r3x11 from ok_r3x11) eq_r3x11) (Matched.partOK (show Ready 3 r3x12 from ok_r3x12) eq_r3x12))) (Matched.append (Matched.append (Matched.partOK (show Ready 3 r3x13 from ok_r3x13) eq_r3x13) (Matched.partOK (show Ready 3 r3x14 from ok_r3x14) eq_r3x14)) (Matched.append (Matched.partOK (show Ready 3 r3x15 from ok_r3x15) eq_r3x15) (Matched.append (Matched.partOK (show Ready 3 r3x16 from ok_r3x16) eq_r3x16) (Matched.partOK (show Ready 3 r3x17 from ok_r3x17) eq_r3x17)))))), eq3, (by intro e; contradiction)⟩
theorem eq_r4x0 : matchesRows Rect2.table4 54 0 r4x0 = true := by decide +kernel
theorem eq_r4x1 : matchesRows Rect2.table4 108 54 r4x1 = true := by decide +kernel
theorem eq_r4x2 : matchesRows Rect2.table4 162 108 r4x2 = true := by decide +kernel
theorem eq_r4x3 : matchesRows Rect2.table4 216 162 r4x3 = true := by decide +kernel
theorem eq_r4x4 : matchesRows Rect2.table4 270 216 r4x4 = true := by decide +kernel
theorem eq_r4x5 : matchesRows Rect2.table4 324 270 r4x5 = true := by decide +kernel
theorem eq_r4x6 : matchesRows Rect2.table4 328 324 r4x6 = true := by decide +kernel
theorem eq4 : matchesRows Rect2.table4 Rect2.table4.total Rect2.table4.kept (entries a4) = true := by decide +kernel
theorem layer4 : Level 4 a4 Rect2.table4 :=
  ⟨(Matched.append (Matched.append (Matched.partOK (show Ready 4 r4x0 from ok_r4x0) eq_r4x0) (Matched.append (Matched.partOK (show Ready 4 r4x1 from ok_r4x1) eq_r4x1) (Matched.partOK (show Ready 4 r4x2 from ok_r4x2) eq_r4x2))) (Matched.append (Matched.append (Matched.partOK (show Ready 4 r4x3 from ok_r4x3) eq_r4x3) (Matched.partOK (show Ready 4 r4x4 from ok_r4x4) eq_r4x4)) (Matched.append (Matched.partOK (show Ready 4 r4x5 from ok_r4x5) eq_r4x5) (Matched.partOK (show Ready 4 r4x6 from ok_r4x6) eq_r4x6)))), eq4, (by intro e; contradiction)⟩
theorem eq_r5x0 : matchesRows Rect2.table5 54 0 r5x0 = true := by decide +kernel
theorem eq_r5x1 : matchesRows Rect2.table5 108 54 r5x1 = true := by decide +kernel
theorem eq_r5x2 : matchesRows Rect2.table5 145 108 r5x2 = true := by decide +kernel
theorem eq5 : matchesRows Rect2.table5 Rect2.table5.total Rect2.table5.kept (entries a5) = true := by decide +kernel
theorem layer5 : Level 5 a5 Rect2.table5 :=
  ⟨(Matched.append (Matched.partOK (show Ready 5 r5x0 from ok_r5x0) eq_r5x0) (Matched.append (Matched.partOK (show Ready 5 r5x1 from ok_r5x1) eq_r5x1) (Matched.partOK (show Ready 5 r5x2 from ok_r5x2) eq_r5x2))), eq5, (by intro e; contradiction)⟩
theorem eq_r6x0 : matchesRows Rect2.table6 54 0 r6x0 = true := by decide +kernel
theorem eq_r6x1 : matchesRows Rect2.table6 99 54 r6x1 = true := by decide +kernel
theorem eq6 : matchesRows Rect2.table6 Rect2.table6.total Rect2.table6.kept (entries a6) = true := by decide +kernel
theorem layer6 : Level 6 a6 Rect2.table6 :=
  ⟨(Matched.append (Matched.partOK (show Ready 6 r6x0 from ok_r6x0) eq_r6x0) (Matched.partOK (show Ready 6 r6x1 from ok_r6x1) eq_r6x1)), eq6, (by intro e; contradiction)⟩
theorem eq_r7x0 : matchesRows Rect2.table7 54 0 r7x0 = true := by decide +kernel
theorem eq_r7x1 : matchesRows Rect2.table7 108 54 r7x1 = true := by decide +kernel
theorem eq_r7x2 : matchesRows Rect2.table7 138 108 r7x2 = true := by decide +kernel
theorem eq7 : matchesRows Rect2.table7 Rect2.table7.total Rect2.table7.kept (entries a7) = true := by decide +kernel
theorem layer7 : Level 7 a7 Rect2.table7 :=
  ⟨(Matched.append (Matched.partOK (show Ready 7 r7x0 from ok_r7x0) eq_r7x0) (Matched.append (Matched.partOK (show Ready 7 r7x1 from ok_r7x1) eq_r7x1) (Matched.partOK (show Ready 7 r7x2 from ok_r7x2) eq_r7x2))), eq7, (by intro e; contradiction)⟩
theorem eq_r8x0 : matchesRows Rect2.table8 12 0 r8x0 = true := by decide +kernel
theorem eq8 : matchesRows Rect2.table8 Rect2.table8.total Rect2.table8.kept (entries a8) = true := by decide +kernel
theorem layer8 : Level 8 a8 Rect2.table8 :=
  ⟨(Matched.partOK (show Ready 8 r8x0 from ok_r8x0) eq_r8x0), eq8, (by intro e; contradiction)⟩
theorem eq_r9x0 : matchesRows Rect2.table9 32 0 r9x0 = true := by decide +kernel
theorem eq9 : matchesRows Rect2.table9 Rect2.table9.total Rect2.table9.kept (entries a9) = true := by decide +kernel
theorem layer9 : Level 9 a9 Rect2.table9 :=
  ⟨(Matched.partOK (show Ready 9 r9x0 from ok_r9x0) eq_r9x0), eq9, (by intro e; contradiction)⟩
theorem eq_r10x0 : matchesRows Rect2.table10 47 0 r10x0 = true := by decide +kernel
theorem eq10 : matchesRows Rect2.table10 Rect2.table10.total Rect2.table10.kept (entries a10) = true := by decide +kernel
theorem layer10 : Level 10 a10 Rect2.table10 :=
  ⟨(Matched.partOK (show Ready 10 r10x0 from ok_r10x0) eq_r10x0), eq10, (by intro e; contradiction)⟩
theorem eq_r11x0 : matchesRows Rect2.table11 8 0 r11x0 = true := by decide +kernel
theorem eq11 : matchesRows Rect2.table11 Rect2.table11.total Rect2.table11.kept (entries a11) = true := by decide +kernel
theorem layer11 : Level 11 a11 Rect2.table11 :=
  ⟨(Matched.partOK (show Ready 11 r11x0 from ok_r11x0) eq_r11x0), eq11, (by intro e; contradiction)⟩
theorem eq_r12x0 : matchesRows Rect2.table12 5 0 r12x0 = true := by decide +kernel
theorem eq12 : matchesRows Rect2.table12 Rect2.table12.total Rect2.table12.kept (entries a12) = true := by decide +kernel
theorem layer12 : Level 12 a12 Rect2.table12 :=
  ⟨(Matched.partOK (show Ready 12 r12x0 from ok_r12x0) eq_r12x0), eq12, (by intro e; contradiction)⟩
theorem eq_r13x0 : matchesRows Rect2.table13 5 0 r13x0 = true := by decide +kernel
theorem eq13 : matchesRows Rect2.table13 Rect2.table13.total Rect2.table13.kept (entries a13) = true := by decide +kernel
theorem layer13 : Level 13 a13 Rect2.table13 :=
  ⟨(Matched.partOK (show Ready 13 r13x0 from ok_r13x0) eq_r13x0), eq13, (by intro e; contradiction)⟩
theorem eq_r14x0 : matchesRows Rect2.table14 5 0 r14x0 = true := by decide +kernel
theorem eq14 : matchesRows Rect2.table14 Rect2.table14.total Rect2.table14.kept (entries a14) = true := by decide +kernel
theorem layer14 : Level 14 a14 Rect2.table14 :=
  ⟨(Matched.partOK (show Ready 14 r14x0 from ok_r14x0) eq_r14x0), eq14, (by intro e; contradiction)⟩
theorem eq_r15x0 : matchesRows Rect2.table15 4 0 r15x0 = true := by decide +kernel
theorem eq15 : matchesRows Rect2.table15 Rect2.table15.total Rect2.table15.kept (entries a15) = true := by decide +kernel
theorem layer15 : Level 15 a15 Rect2.table15 :=
  ⟨(Matched.partOK (show Ready 15 r15x0 from ok_r15x0) eq_r15x0), eq15, (by intro e; contradiction)⟩
theorem eq_r16x0 : matchesRows Rect2.table16 3 0 r16x0 = true := by decide +kernel
theorem eq16 : matchesRows Rect2.table16 Rect2.table16.total Rect2.table16.kept (entries a16) = true := by decide +kernel
theorem layer16 : Level 16 a16 Rect2.table16 :=
  ⟨(Matched.partOK (show Ready 16 r16x0 from ok_r16x0) eq_r16x0), eq16, (by intro e; contradiction)⟩
theorem eq_r17x0 : matchesRows Rect2.table17 4 0 r17x0 = true := by decide +kernel
theorem eq17 : matchesRows Rect2.table17 Rect2.table17.total Rect2.table17.kept (entries a17) = true := by decide +kernel
theorem layer17 : Level 17 a17 Rect2.table17 :=
  ⟨(Matched.partOK (show Ready 17 r17x0 from ok_r17x0) eq_r17x0), eq17, (by intro e; contradiction)⟩
theorem eq_r18x0 : matchesRows Rect2.table18 3 0 r18x0 = true := by decide +kernel
theorem eq18 : matchesRows Rect2.table18 Rect2.table18.total Rect2.table18.kept (entries a18) = true := by decide +kernel
theorem layer18 : Level 18 a18 Rect2.table18 :=
  ⟨(Matched.partOK (show Ready 18 r18x0 from ok_r18x0) eq_r18x0), eq18, (by intro e; contradiction)⟩
theorem eq_r19x0 : matchesRows Rect2.table19 2 0 r19x0 = true := by decide +kernel
theorem eq19 : matchesRows Rect2.table19 Rect2.table19.total Rect2.table19.kept (entries a19) = true := by decide +kernel
theorem layer19 : Level 19 a19 Rect2.table19 :=
  ⟨(Matched.partOK (show Ready 19 r19x0 from ok_r19x0) eq_r19x0), eq19, (by intro e; contradiction)⟩
theorem eq_r20x0 : matchesRows Rect2.table20 2 0 r20x0 = true := by decide +kernel
theorem eq20 : matchesRows Rect2.table20 Rect2.table20.total Rect2.table20.kept (entries a20) = true := by decide +kernel
theorem layer20 : Level 20 a20 Rect2.table20 :=
  ⟨(Matched.partOK (show Ready 20 r20x0 from ok_r20x0) eq_r20x0), eq20, (by intro e; contradiction)⟩
theorem eq_r21x0 : matchesRows Rect2.table21 1 0 r21x0 = true := by decide +kernel
theorem eq21 : matchesRows Rect2.table21 Rect2.table21.total Rect2.table21.kept (entries a21) = true := by decide +kernel
theorem layer21 : Level 21 a21 Rect2.table21 :=
  ⟨(Matched.partOK (show Ready 21 r21x0 from ok_r21x0) eq_r21x0), eq21, (by intro e; contradiction)⟩
theorem eq_r22x0 : matchesRows Rect2.table22 1 0 r22x0 = true := by decide +kernel
theorem eq22 : matchesRows Rect2.table22 Rect2.table22.total Rect2.table22.kept (entries a22) = true := by decide +kernel
theorem layer22 : Level 22 a22 Rect2.table22 :=
  ⟨(Matched.partOK (show Ready 22 r22x0 from ok_r22x0) eq_r22x0), eq22, (by intro e; contradiction)⟩
theorem eq_r23x0 : matchesRows Rect2.table23 1 0 r23x0 = true := by decide +kernel
theorem eq23 : matchesRows Rect2.table23 Rect2.table23.total Rect2.table23.kept (entries a23) = true := by decide +kernel
theorem layer23 : Level 23 a23 Rect2.table23 :=
  ⟨(Matched.partOK (show Ready 23 r23x0 from ok_r23x0) eq_r23x0), eq23, (by intro e; contradiction)⟩
theorem eq_r24x0 : matchesRows Rect2.table24 1 0 r24x0 = true := by decide +kernel
theorem eq24 : matchesRows Rect2.table24 Rect2.table24.total Rect2.table24.kept (entries a24) = true := by decide +kernel
theorem layer24 : Level 24 a24 Rect2.table24 :=
  ⟨(Matched.partOK (show Ready 24 r24x0 from ok_r24x0) eq_r24x0), eq24, (by intro e; contradiction)⟩
theorem eq_r25x0 : matchesRows Rect2.table25 1 0 r25x0 = true := by decide +kernel
theorem eq25 : matchesRows Rect2.table25 Rect2.table25.total Rect2.table25.kept (entries a25) = true := by decide +kernel
theorem layer25 : Level 25 a25 Rect2.table25 :=
  ⟨(Matched.partOK (show Ready 25 r25x0 from ok_r25x0) eq_r25x0), eq25, (by intro e; contradiction)⟩
theorem eq_r26x0 : matchesRows Rect2.table26 1 0 r26x0 = true := by decide +kernel
theorem eq26 : matchesRows Rect2.table26 Rect2.table26.total Rect2.table26.kept (entries a26) = true := by decide +kernel
theorem layer26 : Level 26 a26 Rect2.table26 :=
  ⟨(Matched.partOK (show Ready 26 r26x0 from ok_r26x0) eq_r26x0), eq26, (by intro e; contradiction)⟩
theorem eq_r27x0 : matchesRows Rect2.table27 1 0 r27x0 = true := by decide +kernel
theorem eq27 : matchesRows Rect2.table27 Rect2.table27.total Rect2.table27.kept (entries a27) = true := by decide +kernel
theorem layer27 : Level 27 a27 Rect2.table27 :=
  ⟨(Matched.partOK (show Ready 27 r27x0 from ok_r27x0) eq_r27x0), eq27, (by intro e; contradiction)⟩
theorem eq_r28x0 : matchesRows Rect2.table28 1 0 r28x0 = true := by decide +kernel
theorem eq28 : matchesRows Rect2.table28 Rect2.table28.total Rect2.table28.kept (entries a28) = true := by decide +kernel
theorem layer28 : Level 28 a28 Rect2.table28 :=
  ⟨(Matched.partOK (show Ready 28 r28x0 from ok_r28x0) eq_r28x0), eq28, (by intro e; contradiction)⟩
theorem eq29 : matchesRows Rect2.table29 Rect2.table29.total Rect2.table29.kept (entries a29) = true := by decide +kernel
theorem layer29 : Level 29 a29 Rect2.table29 :=
  ⟨Matched.empty, eq29, (by intro e; contradiction)⟩
theorem eq30 : matchesRows Rect2.table30 Rect2.table30.total Rect2.table30.kept (entries a30) = true := by decide +kernel
theorem layer30 : Level 30 a30 Rect2.table30 :=
  ⟨Matched.empty, eq30, (by intro e; contradiction)⟩
theorem coherent : Aligned 0 allArrivals Rect2.tables :=
  (.more layer0 (.more layer1 (.more layer2 (.more layer3 (.more layer4 (.more layer5 (.more layer6 (.more layer7 (.more layer8 (.more layer9 (.more layer10 (.more layer11 (.more layer12 (.more layer13 (.more layer14 (.more layer15 (.more layer16 (.more layer17 (.more layer18 (.more layer19 (.more layer20 (.more layer21 (.more layer22 (.more layer23 (.more layer24 (.more layer25 (.more layer26 (.more layer27 (.more layer28 (.more layer29 (.more layer30 .done)))))))))))))))))))))))))))))))
theorem verified : Valid :=
  ⟨levels.2.1,levels.2.2,rfl,rfl,rfl,rfl,hard_ok.1,hard_ok.2.1,
   hard_ok.2.2,coherent,Rect2.complete⟩
#print axioms verified
end Linked2
