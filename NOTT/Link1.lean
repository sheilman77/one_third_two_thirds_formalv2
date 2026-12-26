import NOTT.Skips1
import NOTT.Charges1
/- This module checks the correspondence between the two representations.
   Every source of a charge occurs in the appropriate level of the skip
   certificate, in the same order with the same wait, height and score.
   The first 'kept' entries are exactly those from which skips are tested. -/
namespace Linked1
open Skips1
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 40000000
set_option Elab.async false

def matchesRows (t : Rect1.Table) (stop : Nat) : Nat → List Row → Bool
  | i, [] => i == stop
  | i, x :: xs =>
    let y := Rect1.read t i
    decide (x.u = y.u ∧ x.y = y.y ∧ x.s = y.s) && matchesRows t stop (i+1) xs

def Ready (j : Nat) (kept : List Row) : Prop :=
  part step1 j (intermediate.drop (j+1)) kept = true

inductive Matched (j : Nat) (t : Rect1.Table) : Nat → Nat → Prop where
  | partOK {a b : Nat} {rs : List Row} :
     Ready j rs → matchesRows t b a rs = true → Matched j t a b
  | append {a b c : Nat} : Matched j t a b → Matched j t b c → Matched j t a c
  | empty {a : Nat} : Matched j t a a

def Level (j : Nat) (a : Arrivals) (t : Rect1.Table) : Prop :=
  Matched j t 0 t.kept ∧ matchesRows t t.total t.kept (entries a) = true ∧
  (j = 0 → ∃ xs, matchesRows t t.kept 0 xs = true ∧ opening step1 xs H = true)

inductive Aligned : Nat → List Arrivals → List Rect1.Table → Prop where
  | done {j : Nat} : Aligned j [] []
  | more {j : Nat} {a : Arrivals} {t : Rect1.Table}
        {as : List Arrivals} {ts : List Rect1.Table} :
      Level j a t → Aligned (j+1) as ts → Aligned j (a::as) (t::ts)

def stage := step1
def n := allArrivals.length

def Valid : Prop :=
  low stage n ≥ cutoff stage ∧
  (List.range n).all (fun j => (entries (allArrivals[j]?.getD .empty)).all (chargeReady stage j)) = true ∧
  Rect1.phase.top = stage.top ∧ Rect1.phase.twiceD = stage.twiceD ∧
  Rect1.phase.late = stage.late ∧ Rect1.hard = hard ∧
  hard.length = 25 ∧ hard[0]?.getD 1 = 0 ∧
  (List.range 24).all (fun i => hard[i+1]?.getD 0 == buildSpan hard (i+1)) = true ∧
  Aligned 0 allArrivals Rect1.tables ∧ Rect1.AllCharges Rect1.phase 1 Rect1.tables

theorem eq_r0x0 : matchesRows Rect1.table0 9 0 r0x0 = true := by decide +kernel
theorem eq0 : matchesRows Rect1.table0 Rect1.table0.total Rect1.table0.kept (entries a0) = true := by decide +kernel
theorem layer0 : Level 0 a0 Rect1.table0 :=
  ⟨(Matched.partOK (show Ready 0 r0x0 from ok_r0x0) eq_r0x0), eq0, (fun _ => ⟨r0x0,eq_r0x0,first⟩)⟩
theorem eq_r1x0 : matchesRows Rect1.table1 8 0 r1x0 = true := by decide +kernel
theorem eq_r1x1 : matchesRows Rect1.table1 16 8 r1x1 = true := by decide +kernel
theorem eq_r1x2 : matchesRows Rect1.table1 17 16 r1x2 = true := by decide +kernel
theorem eq1 : matchesRows Rect1.table1 Rect1.table1.total Rect1.table1.kept (entries a1) = true := by decide +kernel
theorem layer1 : Level 1 a1 Rect1.table1 :=
  ⟨(Matched.append (Matched.partOK (show Ready 1 r1x0 from ok_r1x0) eq_r1x0) (Matched.append (Matched.partOK (show Ready 1 r1x1 from ok_r1x1) eq_r1x1) (Matched.partOK (show Ready 1 r1x2 from ok_r1x2) eq_r1x2))), eq1, (by intro e; contradiction)⟩
theorem eq_r2x0 : matchesRows Rect1.table2 8 0 r2x0 = true := by decide +kernel
theorem eq_r2x1 : matchesRows Rect1.table2 16 8 r2x1 = true := by decide +kernel
theorem eq_r2x2 : matchesRows Rect1.table2 24 16 r2x2 = true := by decide +kernel
theorem eq_r2x3 : matchesRows Rect1.table2 32 24 r2x3 = true := by decide +kernel
theorem eq_r2x4 : matchesRows Rect1.table2 40 32 r2x4 = true := by decide +kernel
theorem eq_r2x5 : matchesRows Rect1.table2 41 40 r2x5 = true := by decide +kernel
theorem eq2 : matchesRows Rect1.table2 Rect1.table2.total Rect1.table2.kept (entries a2) = true := by decide +kernel
theorem layer2 : Level 2 a2 Rect1.table2 :=
  ⟨(Matched.append (Matched.append (Matched.partOK (show Ready 2 r2x0 from ok_r2x0) eq_r2x0) (Matched.append (Matched.partOK (show Ready 2 r2x1 from ok_r2x1) eq_r2x1) (Matched.partOK (show Ready 2 r2x2 from ok_r2x2) eq_r2x2))) (Matched.append (Matched.partOK (show Ready 2 r2x3 from ok_r2x3) eq_r2x3) (Matched.append (Matched.partOK (show Ready 2 r2x4 from ok_r2x4) eq_r2x4) (Matched.partOK (show Ready 2 r2x5 from ok_r2x5) eq_r2x5)))), eq2, (by intro e; contradiction)⟩
theorem eq_r3x0 : matchesRows Rect1.table3 8 0 r3x0 = true := by decide +kernel
theorem eq_r3x1 : matchesRows Rect1.table3 16 8 r3x1 = true := by decide +kernel
theorem eq_r3x2 : matchesRows Rect1.table3 24 16 r3x2 = true := by decide +kernel
theorem eq_r3x3 : matchesRows Rect1.table3 32 24 r3x3 = true := by decide +kernel
theorem eq_r3x4 : matchesRows Rect1.table3 40 32 r3x4 = true := by decide +kernel
theorem eq_r3x5 : matchesRows Rect1.table3 48 40 r3x5 = true := by decide +kernel
theorem eq_r3x6 : matchesRows Rect1.table3 56 48 r3x6 = true := by decide +kernel
theorem eq_r3x7 : matchesRows Rect1.table3 57 56 r3x7 = true := by decide +kernel
theorem eq3 : matchesRows Rect1.table3 Rect1.table3.total Rect1.table3.kept (entries a3) = true := by decide +kernel
theorem layer3 : Level 3 a3 Rect1.table3 :=
  ⟨(Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 3 r3x0 from ok_r3x0) eq_r3x0) (Matched.partOK (show Ready 3 r3x1 from ok_r3x1) eq_r3x1)) (Matched.append (Matched.partOK (show Ready 3 r3x2 from ok_r3x2) eq_r3x2) (Matched.partOK (show Ready 3 r3x3 from ok_r3x3) eq_r3x3))) (Matched.append (Matched.append (Matched.partOK (show Ready 3 r3x4 from ok_r3x4) eq_r3x4) (Matched.partOK (show Ready 3 r3x5 from ok_r3x5) eq_r3x5)) (Matched.append (Matched.partOK (show Ready 3 r3x6 from ok_r3x6) eq_r3x6) (Matched.partOK (show Ready 3 r3x7 from ok_r3x7) eq_r3x7)))), eq3, (by intro e; contradiction)⟩
theorem eq_r4x0 : matchesRows Rect1.table4 8 0 r4x0 = true := by decide +kernel
theorem eq_r4x1 : matchesRows Rect1.table4 16 8 r4x1 = true := by decide +kernel
theorem eq_r4x2 : matchesRows Rect1.table4 24 16 r4x2 = true := by decide +kernel
theorem eq_r4x3 : matchesRows Rect1.table4 32 24 r4x3 = true := by decide +kernel
theorem eq_r4x4 : matchesRows Rect1.table4 40 32 r4x4 = true := by decide +kernel
theorem eq_r4x5 : matchesRows Rect1.table4 48 40 r4x5 = true := by decide +kernel
theorem eq_r4x6 : matchesRows Rect1.table4 56 48 r4x6 = true := by decide +kernel
theorem eq_r4x7 : matchesRows Rect1.table4 64 56 r4x7 = true := by decide +kernel
theorem eq_r4x8 : matchesRows Rect1.table4 69 64 r4x8 = true := by decide +kernel
theorem eq4 : matchesRows Rect1.table4 Rect1.table4.total Rect1.table4.kept (entries a4) = true := by decide +kernel
theorem layer4 : Level 4 a4 Rect1.table4 :=
  ⟨(Matched.append (Matched.append (Matched.append (Matched.partOK (show Ready 4 r4x0 from ok_r4x0) eq_r4x0) (Matched.partOK (show Ready 4 r4x1 from ok_r4x1) eq_r4x1)) (Matched.append (Matched.partOK (show Ready 4 r4x2 from ok_r4x2) eq_r4x2) (Matched.partOK (show Ready 4 r4x3 from ok_r4x3) eq_r4x3))) (Matched.append (Matched.append (Matched.partOK (show Ready 4 r4x4 from ok_r4x4) eq_r4x4) (Matched.partOK (show Ready 4 r4x5 from ok_r4x5) eq_r4x5)) (Matched.append (Matched.partOK (show Ready 4 r4x6 from ok_r4x6) eq_r4x6) (Matched.append (Matched.partOK (show Ready 4 r4x7 from ok_r4x7) eq_r4x7) (Matched.partOK (show Ready 4 r4x8 from ok_r4x8) eq_r4x8))))), eq4, (by intro e; contradiction)⟩
theorem eq_r5x0 : matchesRows Rect1.table5 8 0 r5x0 = true := by decide +kernel
theorem eq_r5x1 : matchesRows Rect1.table5 16 8 r5x1 = true := by decide +kernel
theorem eq_r5x2 : matchesRows Rect1.table5 24 16 r5x2 = true := by decide +kernel
theorem eq_r5x3 : matchesRows Rect1.table5 32 24 r5x3 = true := by decide +kernel
theorem eq_r5x4 : matchesRows Rect1.table5 40 32 r5x4 = true := by decide +kernel
theorem eq_r5x5 : matchesRows Rect1.table5 48 40 r5x5 = true := by decide +kernel
theorem eq_r5x6 : matchesRows Rect1.table5 52 48 r5x6 = true := by decide +kernel
theorem eq5 : matchesRows Rect1.table5 Rect1.table5.total Rect1.table5.kept (entries a5) = true := by decide +kernel
theorem layer5 : Level 5 a5 Rect1.table5 :=
  ⟨(Matched.append (Matched.append (Matched.partOK (show Ready 5 r5x0 from ok_r5x0) eq_r5x0) (Matched.append (Matched.partOK (show Ready 5 r5x1 from ok_r5x1) eq_r5x1) (Matched.partOK (show Ready 5 r5x2 from ok_r5x2) eq_r5x2))) (Matched.append (Matched.append (Matched.partOK (show Ready 5 r5x3 from ok_r5x3) eq_r5x3) (Matched.partOK (show Ready 5 r5x4 from ok_r5x4) eq_r5x4)) (Matched.append (Matched.partOK (show Ready 5 r5x5 from ok_r5x5) eq_r5x5) (Matched.partOK (show Ready 5 r5x6 from ok_r5x6) eq_r5x6)))), eq5, (by intro e; contradiction)⟩
theorem eq_r6x0 : matchesRows Rect1.table6 8 0 r6x0 = true := by decide +kernel
theorem eq_r6x1 : matchesRows Rect1.table6 16 8 r6x1 = true := by decide +kernel
theorem eq_r6x2 : matchesRows Rect1.table6 24 16 r6x2 = true := by decide +kernel
theorem eq_r6x3 : matchesRows Rect1.table6 25 24 r6x3 = true := by decide +kernel
theorem eq6 : matchesRows Rect1.table6 Rect1.table6.total Rect1.table6.kept (entries a6) = true := by decide +kernel
theorem layer6 : Level 6 a6 Rect1.table6 :=
  ⟨(Matched.append (Matched.append (Matched.partOK (show Ready 6 r6x0 from ok_r6x0) eq_r6x0) (Matched.partOK (show Ready 6 r6x1 from ok_r6x1) eq_r6x1)) (Matched.append (Matched.partOK (show Ready 6 r6x2 from ok_r6x2) eq_r6x2) (Matched.partOK (show Ready 6 r6x3 from ok_r6x3) eq_r6x3))), eq6, (by intro e; contradiction)⟩
theorem eq_r7x0 : matchesRows Rect1.table7 8 0 r7x0 = true := by decide +kernel
theorem eq_r7x1 : matchesRows Rect1.table7 16 8 r7x1 = true := by decide +kernel
theorem eq_r7x2 : matchesRows Rect1.table7 17 16 r7x2 = true := by decide +kernel
theorem eq7 : matchesRows Rect1.table7 Rect1.table7.total Rect1.table7.kept (entries a7) = true := by decide +kernel
theorem layer7 : Level 7 a7 Rect1.table7 :=
  ⟨(Matched.append (Matched.partOK (show Ready 7 r7x0 from ok_r7x0) eq_r7x0) (Matched.append (Matched.partOK (show Ready 7 r7x1 from ok_r7x1) eq_r7x1) (Matched.partOK (show Ready 7 r7x2 from ok_r7x2) eq_r7x2))), eq7, (by intro e; contradiction)⟩
theorem eq_r8x0 : matchesRows Rect1.table8 8 0 r8x0 = true := by decide +kernel
theorem eq_r8x1 : matchesRows Rect1.table8 16 8 r8x1 = true := by decide +kernel
theorem eq_r8x2 : matchesRows Rect1.table8 18 16 r8x2 = true := by decide +kernel
theorem eq8 : matchesRows Rect1.table8 Rect1.table8.total Rect1.table8.kept (entries a8) = true := by decide +kernel
theorem layer8 : Level 8 a8 Rect1.table8 :=
  ⟨(Matched.append (Matched.partOK (show Ready 8 r8x0 from ok_r8x0) eq_r8x0) (Matched.append (Matched.partOK (show Ready 8 r8x1 from ok_r8x1) eq_r8x1) (Matched.partOK (show Ready 8 r8x2 from ok_r8x2) eq_r8x2))), eq8, (by intro e; contradiction)⟩
theorem eq_r9x0 : matchesRows Rect1.table9 7 0 r9x0 = true := by decide +kernel
theorem eq9 : matchesRows Rect1.table9 Rect1.table9.total Rect1.table9.kept (entries a9) = true := by decide +kernel
theorem layer9 : Level 9 a9 Rect1.table9 :=
  ⟨(Matched.partOK (show Ready 9 r9x0 from ok_r9x0) eq_r9x0), eq9, (by intro e; contradiction)⟩
theorem eq_r10x0 : matchesRows Rect1.table10 7 0 r10x0 = true := by decide +kernel
theorem eq10 : matchesRows Rect1.table10 Rect1.table10.total Rect1.table10.kept (entries a10) = true := by decide +kernel
theorem layer10 : Level 10 a10 Rect1.table10 :=
  ⟨(Matched.partOK (show Ready 10 r10x0 from ok_r10x0) eq_r10x0), eq10, (by intro e; contradiction)⟩
theorem eq_r11x0 : matchesRows Rect1.table11 8 0 r11x0 = true := by decide +kernel
theorem eq_r11x1 : matchesRows Rect1.table11 10 8 r11x1 = true := by decide +kernel
theorem eq11 : matchesRows Rect1.table11 Rect1.table11.total Rect1.table11.kept (entries a11) = true := by decide +kernel
theorem layer11 : Level 11 a11 Rect1.table11 :=
  ⟨(Matched.append (Matched.partOK (show Ready 11 r11x0 from ok_r11x0) eq_r11x0) (Matched.partOK (show Ready 11 r11x1 from ok_r11x1) eq_r11x1)), eq11, (by intro e; contradiction)⟩
theorem eq_r12x0 : matchesRows Rect1.table12 8 0 r12x0 = true := by decide +kernel
theorem eq12 : matchesRows Rect1.table12 Rect1.table12.total Rect1.table12.kept (entries a12) = true := by decide +kernel
theorem layer12 : Level 12 a12 Rect1.table12 :=
  ⟨(Matched.partOK (show Ready 12 r12x0 from ok_r12x0) eq_r12x0), eq12, (by intro e; contradiction)⟩
theorem eq_r13x0 : matchesRows Rect1.table13 5 0 r13x0 = true := by decide +kernel
theorem eq13 : matchesRows Rect1.table13 Rect1.table13.total Rect1.table13.kept (entries a13) = true := by decide +kernel
theorem layer13 : Level 13 a13 Rect1.table13 :=
  ⟨(Matched.partOK (show Ready 13 r13x0 from ok_r13x0) eq_r13x0), eq13, (by intro e; contradiction)⟩
theorem eq_r14x0 : matchesRows Rect1.table14 8 0 r14x0 = true := by decide +kernel
theorem eq14 : matchesRows Rect1.table14 Rect1.table14.total Rect1.table14.kept (entries a14) = true := by decide +kernel
theorem layer14 : Level 14 a14 Rect1.table14 :=
  ⟨(Matched.partOK (show Ready 14 r14x0 from ok_r14x0) eq_r14x0), eq14, (by intro e; contradiction)⟩
theorem eq_r15x0 : matchesRows Rect1.table15 8 0 r15x0 = true := by decide +kernel
theorem eq_r15x1 : matchesRows Rect1.table15 9 8 r15x1 = true := by decide +kernel
theorem eq15 : matchesRows Rect1.table15 Rect1.table15.total Rect1.table15.kept (entries a15) = true := by decide +kernel
theorem layer15 : Level 15 a15 Rect1.table15 :=
  ⟨(Matched.append (Matched.partOK (show Ready 15 r15x0 from ok_r15x0) eq_r15x0) (Matched.partOK (show Ready 15 r15x1 from ok_r15x1) eq_r15x1)), eq15, (by intro e; contradiction)⟩
theorem eq_r16x0 : matchesRows Rect1.table16 5 0 r16x0 = true := by decide +kernel
theorem eq16 : matchesRows Rect1.table16 Rect1.table16.total Rect1.table16.kept (entries a16) = true := by decide +kernel
theorem layer16 : Level 16 a16 Rect1.table16 :=
  ⟨(Matched.partOK (show Ready 16 r16x0 from ok_r16x0) eq_r16x0), eq16, (by intro e; contradiction)⟩
theorem eq_r17x0 : matchesRows Rect1.table17 5 0 r17x0 = true := by decide +kernel
theorem eq17 : matchesRows Rect1.table17 Rect1.table17.total Rect1.table17.kept (entries a17) = true := by decide +kernel
theorem layer17 : Level 17 a17 Rect1.table17 :=
  ⟨(Matched.partOK (show Ready 17 r17x0 from ok_r17x0) eq_r17x0), eq17, (by intro e; contradiction)⟩
theorem eq_r18x0 : matchesRows Rect1.table18 6 0 r18x0 = true := by decide +kernel
theorem eq18 : matchesRows Rect1.table18 Rect1.table18.total Rect1.table18.kept (entries a18) = true := by decide +kernel
theorem layer18 : Level 18 a18 Rect1.table18 :=
  ⟨(Matched.partOK (show Ready 18 r18x0 from ok_r18x0) eq_r18x0), eq18, (by intro e; contradiction)⟩
theorem eq_r19x0 : matchesRows Rect1.table19 6 0 r19x0 = true := by decide +kernel
theorem eq19 : matchesRows Rect1.table19 Rect1.table19.total Rect1.table19.kept (entries a19) = true := by decide +kernel
theorem layer19 : Level 19 a19 Rect1.table19 :=
  ⟨(Matched.partOK (show Ready 19 r19x0 from ok_r19x0) eq_r19x0), eq19, (by intro e; contradiction)⟩
theorem eq_r20x0 : matchesRows Rect1.table20 5 0 r20x0 = true := by decide +kernel
theorem eq20 : matchesRows Rect1.table20 Rect1.table20.total Rect1.table20.kept (entries a20) = true := by decide +kernel
theorem layer20 : Level 20 a20 Rect1.table20 :=
  ⟨(Matched.partOK (show Ready 20 r20x0 from ok_r20x0) eq_r20x0), eq20, (by intro e; contradiction)⟩
theorem eq_r21x0 : matchesRows Rect1.table21 5 0 r21x0 = true := by decide +kernel
theorem eq21 : matchesRows Rect1.table21 Rect1.table21.total Rect1.table21.kept (entries a21) = true := by decide +kernel
theorem layer21 : Level 21 a21 Rect1.table21 :=
  ⟨(Matched.partOK (show Ready 21 r21x0 from ok_r21x0) eq_r21x0), eq21, (by intro e; contradiction)⟩
theorem eq_r22x0 : matchesRows Rect1.table22 4 0 r22x0 = true := by decide +kernel
theorem eq22 : matchesRows Rect1.table22 Rect1.table22.total Rect1.table22.kept (entries a22) = true := by decide +kernel
theorem layer22 : Level 22 a22 Rect1.table22 :=
  ⟨(Matched.partOK (show Ready 22 r22x0 from ok_r22x0) eq_r22x0), eq22, (by intro e; contradiction)⟩
theorem eq_r23x0 : matchesRows Rect1.table23 6 0 r23x0 = true := by decide +kernel
theorem eq23 : matchesRows Rect1.table23 Rect1.table23.total Rect1.table23.kept (entries a23) = true := by decide +kernel
theorem layer23 : Level 23 a23 Rect1.table23 :=
  ⟨(Matched.partOK (show Ready 23 r23x0 from ok_r23x0) eq_r23x0), eq23, (by intro e; contradiction)⟩
theorem eq_r24x0 : matchesRows Rect1.table24 6 0 r24x0 = true := by decide +kernel
theorem eq24 : matchesRows Rect1.table24 Rect1.table24.total Rect1.table24.kept (entries a24) = true := by decide +kernel
theorem layer24 : Level 24 a24 Rect1.table24 :=
  ⟨(Matched.partOK (show Ready 24 r24x0 from ok_r24x0) eq_r24x0), eq24, (by intro e; contradiction)⟩
theorem eq_r25x0 : matchesRows Rect1.table25 5 0 r25x0 = true := by decide +kernel
theorem eq25 : matchesRows Rect1.table25 Rect1.table25.total Rect1.table25.kept (entries a25) = true := by decide +kernel
theorem layer25 : Level 25 a25 Rect1.table25 :=
  ⟨(Matched.partOK (show Ready 25 r25x0 from ok_r25x0) eq_r25x0), eq25, (by intro e; contradiction)⟩
theorem eq_r26x0 : matchesRows Rect1.table26 5 0 r26x0 = true := by decide +kernel
theorem eq26 : matchesRows Rect1.table26 Rect1.table26.total Rect1.table26.kept (entries a26) = true := by decide +kernel
theorem layer26 : Level 26 a26 Rect1.table26 :=
  ⟨(Matched.partOK (show Ready 26 r26x0 from ok_r26x0) eq_r26x0), eq26, (by intro e; contradiction)⟩
theorem eq_r27x0 : matchesRows Rect1.table27 5 0 r27x0 = true := by decide +kernel
theorem eq27 : matchesRows Rect1.table27 Rect1.table27.total Rect1.table27.kept (entries a27) = true := by decide +kernel
theorem layer27 : Level 27 a27 Rect1.table27 :=
  ⟨(Matched.partOK (show Ready 27 r27x0 from ok_r27x0) eq_r27x0), eq27, (by intro e; contradiction)⟩
theorem eq_r28x0 : matchesRows Rect1.table28 3 0 r28x0 = true := by decide +kernel
theorem eq28 : matchesRows Rect1.table28 Rect1.table28.total Rect1.table28.kept (entries a28) = true := by decide +kernel
theorem layer28 : Level 28 a28 Rect1.table28 :=
  ⟨(Matched.partOK (show Ready 28 r28x0 from ok_r28x0) eq_r28x0), eq28, (by intro e; contradiction)⟩
theorem eq_r29x0 : matchesRows Rect1.table29 5 0 r29x0 = true := by decide +kernel
theorem eq29 : matchesRows Rect1.table29 Rect1.table29.total Rect1.table29.kept (entries a29) = true := by decide +kernel
theorem layer29 : Level 29 a29 Rect1.table29 :=
  ⟨(Matched.partOK (show Ready 29 r29x0 from ok_r29x0) eq_r29x0), eq29, (by intro e; contradiction)⟩
theorem eq_r30x0 : matchesRows Rect1.table30 5 0 r30x0 = true := by decide +kernel
theorem eq30 : matchesRows Rect1.table30 Rect1.table30.total Rect1.table30.kept (entries a30) = true := by decide +kernel
theorem layer30 : Level 30 a30 Rect1.table30 :=
  ⟨(Matched.partOK (show Ready 30 r30x0 from ok_r30x0) eq_r30x0), eq30, (by intro e; contradiction)⟩
theorem eq_r31x0 : matchesRows Rect1.table31 4 0 r31x0 = true := by decide +kernel
theorem eq31 : matchesRows Rect1.table31 Rect1.table31.total Rect1.table31.kept (entries a31) = true := by decide +kernel
theorem layer31 : Level 31 a31 Rect1.table31 :=
  ⟨(Matched.partOK (show Ready 31 r31x0 from ok_r31x0) eq_r31x0), eq31, (by intro e; contradiction)⟩
theorem eq_r32x0 : matchesRows Rect1.table32 5 0 r32x0 = true := by decide +kernel
theorem eq32 : matchesRows Rect1.table32 Rect1.table32.total Rect1.table32.kept (entries a32) = true := by decide +kernel
theorem layer32 : Level 32 a32 Rect1.table32 :=
  ⟨(Matched.partOK (show Ready 32 r32x0 from ok_r32x0) eq_r32x0), eq32, (by intro e; contradiction)⟩
theorem eq_r33x0 : matchesRows Rect1.table33 6 0 r33x0 = true := by decide +kernel
theorem eq33 : matchesRows Rect1.table33 Rect1.table33.total Rect1.table33.kept (entries a33) = true := by decide +kernel
theorem layer33 : Level 33 a33 Rect1.table33 :=
  ⟨(Matched.partOK (show Ready 33 r33x0 from ok_r33x0) eq_r33x0), eq33, (by intro e; contradiction)⟩
theorem eq_r34x0 : matchesRows Rect1.table34 5 0 r34x0 = true := by decide +kernel
theorem eq34 : matchesRows Rect1.table34 Rect1.table34.total Rect1.table34.kept (entries a34) = true := by decide +kernel
theorem layer34 : Level 34 a34 Rect1.table34 :=
  ⟨(Matched.partOK (show Ready 34 r34x0 from ok_r34x0) eq_r34x0), eq34, (by intro e; contradiction)⟩
theorem eq_r35x0 : matchesRows Rect1.table35 5 0 r35x0 = true := by decide +kernel
theorem eq35 : matchesRows Rect1.table35 Rect1.table35.total Rect1.table35.kept (entries a35) = true := by decide +kernel
theorem layer35 : Level 35 a35 Rect1.table35 :=
  ⟨(Matched.partOK (show Ready 35 r35x0 from ok_r35x0) eq_r35x0), eq35, (by intro e; contradiction)⟩
theorem eq_r36x0 : matchesRows Rect1.table36 6 0 r36x0 = true := by decide +kernel
theorem eq36 : matchesRows Rect1.table36 Rect1.table36.total Rect1.table36.kept (entries a36) = true := by decide +kernel
theorem layer36 : Level 36 a36 Rect1.table36 :=
  ⟨(Matched.partOK (show Ready 36 r36x0 from ok_r36x0) eq_r36x0), eq36, (by intro e; contradiction)⟩
theorem eq_r37x0 : matchesRows Rect1.table37 8 0 r37x0 = true := by decide +kernel
theorem eq_r37x1 : matchesRows Rect1.table37 9 8 r37x1 = true := by decide +kernel
theorem eq37 : matchesRows Rect1.table37 Rect1.table37.total Rect1.table37.kept (entries a37) = true := by decide +kernel
theorem layer37 : Level 37 a37 Rect1.table37 :=
  ⟨(Matched.append (Matched.partOK (show Ready 37 r37x0 from ok_r37x0) eq_r37x0) (Matched.partOK (show Ready 37 r37x1 from ok_r37x1) eq_r37x1)), eq37, (by intro e; contradiction)⟩
theorem eq_r38x0 : matchesRows Rect1.table38 8 0 r38x0 = true := by decide +kernel
theorem eq_r38x1 : matchesRows Rect1.table38 9 8 r38x1 = true := by decide +kernel
theorem eq38 : matchesRows Rect1.table38 Rect1.table38.total Rect1.table38.kept (entries a38) = true := by decide +kernel
theorem layer38 : Level 38 a38 Rect1.table38 :=
  ⟨(Matched.append (Matched.partOK (show Ready 38 r38x0 from ok_r38x0) eq_r38x0) (Matched.partOK (show Ready 38 r38x1 from ok_r38x1) eq_r38x1)), eq38, (by intro e; contradiction)⟩
theorem eq_r39x0 : matchesRows Rect1.table39 8 0 r39x0 = true := by decide +kernel
theorem eq_r39x1 : matchesRows Rect1.table39 9 8 r39x1 = true := by decide +kernel
theorem eq39 : matchesRows Rect1.table39 Rect1.table39.total Rect1.table39.kept (entries a39) = true := by decide +kernel
theorem layer39 : Level 39 a39 Rect1.table39 :=
  ⟨(Matched.append (Matched.partOK (show Ready 39 r39x0 from ok_r39x0) eq_r39x0) (Matched.partOK (show Ready 39 r39x1 from ok_r39x1) eq_r39x1)), eq39, (by intro e; contradiction)⟩
theorem eq_r40x0 : matchesRows Rect1.table40 8 0 r40x0 = true := by decide +kernel
theorem eq_r40x1 : matchesRows Rect1.table40 9 8 r40x1 = true := by decide +kernel
theorem eq40 : matchesRows Rect1.table40 Rect1.table40.total Rect1.table40.kept (entries a40) = true := by decide +kernel
theorem layer40 : Level 40 a40 Rect1.table40 :=
  ⟨(Matched.append (Matched.partOK (show Ready 40 r40x0 from ok_r40x0) eq_r40x0) (Matched.partOK (show Ready 40 r40x1 from ok_r40x1) eq_r40x1)), eq40, (by intro e; contradiction)⟩
theorem eq_r41x0 : matchesRows Rect1.table41 8 0 r41x0 = true := by decide +kernel
theorem eq41 : matchesRows Rect1.table41 Rect1.table41.total Rect1.table41.kept (entries a41) = true := by decide +kernel
theorem layer41 : Level 41 a41 Rect1.table41 :=
  ⟨(Matched.partOK (show Ready 41 r41x0 from ok_r41x0) eq_r41x0), eq41, (by intro e; contradiction)⟩
theorem eq_r42x0 : matchesRows Rect1.table42 8 0 r42x0 = true := by decide +kernel
theorem eq42 : matchesRows Rect1.table42 Rect1.table42.total Rect1.table42.kept (entries a42) = true := by decide +kernel
theorem layer42 : Level 42 a42 Rect1.table42 :=
  ⟨(Matched.partOK (show Ready 42 r42x0 from ok_r42x0) eq_r42x0), eq42, (by intro e; contradiction)⟩
theorem eq_r43x0 : matchesRows Rect1.table43 5 0 r43x0 = true := by decide +kernel
theorem eq43 : matchesRows Rect1.table43 Rect1.table43.total Rect1.table43.kept (entries a43) = true := by decide +kernel
theorem layer43 : Level 43 a43 Rect1.table43 :=
  ⟨(Matched.partOK (show Ready 43 r43x0 from ok_r43x0) eq_r43x0), eq43, (by intro e; contradiction)⟩
theorem eq_r44x0 : matchesRows Rect1.table44 5 0 r44x0 = true := by decide +kernel
theorem eq44 : matchesRows Rect1.table44 Rect1.table44.total Rect1.table44.kept (entries a44) = true := by decide +kernel
theorem layer44 : Level 44 a44 Rect1.table44 :=
  ⟨(Matched.partOK (show Ready 44 r44x0 from ok_r44x0) eq_r44x0), eq44, (by intro e; contradiction)⟩
theorem eq_r45x0 : matchesRows Rect1.table45 6 0 r45x0 = true := by decide +kernel
theorem eq45 : matchesRows Rect1.table45 Rect1.table45.total Rect1.table45.kept (entries a45) = true := by decide +kernel
theorem layer45 : Level 45 a45 Rect1.table45 :=
  ⟨(Matched.partOK (show Ready 45 r45x0 from ok_r45x0) eq_r45x0), eq45, (by intro e; contradiction)⟩
theorem eq_r46x0 : matchesRows Rect1.table46 8 0 r46x0 = true := by decide +kernel
theorem eq46 : matchesRows Rect1.table46 Rect1.table46.total Rect1.table46.kept (entries a46) = true := by decide +kernel
theorem layer46 : Level 46 a46 Rect1.table46 :=
  ⟨(Matched.partOK (show Ready 46 r46x0 from ok_r46x0) eq_r46x0), eq46, (by intro e; contradiction)⟩
theorem eq_r47x0 : matchesRows Rect1.table47 8 0 r47x0 = true := by decide +kernel
theorem eq_r47x1 : matchesRows Rect1.table47 10 8 r47x1 = true := by decide +kernel
theorem eq47 : matchesRows Rect1.table47 Rect1.table47.total Rect1.table47.kept (entries a47) = true := by decide +kernel
theorem layer47 : Level 47 a47 Rect1.table47 :=
  ⟨(Matched.append (Matched.partOK (show Ready 47 r47x0 from ok_r47x0) eq_r47x0) (Matched.partOK (show Ready 47 r47x1 from ok_r47x1) eq_r47x1)), eq47, (by intro e; contradiction)⟩
theorem eq_r48x0 : matchesRows Rect1.table48 8 0 r48x0 = true := by decide +kernel
theorem eq_r48x1 : matchesRows Rect1.table48 9 8 r48x1 = true := by decide +kernel
theorem eq48 : matchesRows Rect1.table48 Rect1.table48.total Rect1.table48.kept (entries a48) = true := by decide +kernel
theorem layer48 : Level 48 a48 Rect1.table48 :=
  ⟨(Matched.append (Matched.partOK (show Ready 48 r48x0 from ok_r48x0) eq_r48x0) (Matched.partOK (show Ready 48 r48x1 from ok_r48x1) eq_r48x1)), eq48, (by intro e; contradiction)⟩
theorem eq_r49x0 : matchesRows Rect1.table49 8 0 r49x0 = true := by decide +kernel
theorem eq_r49x1 : matchesRows Rect1.table49 9 8 r49x1 = true := by decide +kernel
theorem eq49 : matchesRows Rect1.table49 Rect1.table49.total Rect1.table49.kept (entries a49) = true := by decide +kernel
theorem layer49 : Level 49 a49 Rect1.table49 :=
  ⟨(Matched.append (Matched.partOK (show Ready 49 r49x0 from ok_r49x0) eq_r49x0) (Matched.partOK (show Ready 49 r49x1 from ok_r49x1) eq_r49x1)), eq49, (by intro e; contradiction)⟩
theorem eq_r50x0 : matchesRows Rect1.table50 6 0 r50x0 = true := by decide +kernel
theorem eq50 : matchesRows Rect1.table50 Rect1.table50.total Rect1.table50.kept (entries a50) = true := by decide +kernel
theorem layer50 : Level 50 a50 Rect1.table50 :=
  ⟨(Matched.partOK (show Ready 50 r50x0 from ok_r50x0) eq_r50x0), eq50, (by intro e; contradiction)⟩
theorem eq_r51x0 : matchesRows Rect1.table51 7 0 r51x0 = true := by decide +kernel
theorem eq51 : matchesRows Rect1.table51 Rect1.table51.total Rect1.table51.kept (entries a51) = true := by decide +kernel
theorem layer51 : Level 51 a51 Rect1.table51 :=
  ⟨(Matched.partOK (show Ready 51 r51x0 from ok_r51x0) eq_r51x0), eq51, (by intro e; contradiction)⟩
theorem eq_r52x0 : matchesRows Rect1.table52 8 0 r52x0 = true := by decide +kernel
theorem eq_r52x1 : matchesRows Rect1.table52 9 8 r52x1 = true := by decide +kernel
theorem eq52 : matchesRows Rect1.table52 Rect1.table52.total Rect1.table52.kept (entries a52) = true := by decide +kernel
theorem layer52 : Level 52 a52 Rect1.table52 :=
  ⟨(Matched.append (Matched.partOK (show Ready 52 r52x0 from ok_r52x0) eq_r52x0) (Matched.partOK (show Ready 52 r52x1 from ok_r52x1) eq_r52x1)), eq52, (by intro e; contradiction)⟩
theorem eq_r53x0 : matchesRows Rect1.table53 8 0 r53x0 = true := by decide +kernel
theorem eq53 : matchesRows Rect1.table53 Rect1.table53.total Rect1.table53.kept (entries a53) = true := by decide +kernel
theorem layer53 : Level 53 a53 Rect1.table53 :=
  ⟨(Matched.partOK (show Ready 53 r53x0 from ok_r53x0) eq_r53x0), eq53, (by intro e; contradiction)⟩
theorem eq_r54x0 : matchesRows Rect1.table54 7 0 r54x0 = true := by decide +kernel
theorem eq54 : matchesRows Rect1.table54 Rect1.table54.total Rect1.table54.kept (entries a54) = true := by decide +kernel
theorem layer54 : Level 54 a54 Rect1.table54 :=
  ⟨(Matched.partOK (show Ready 54 r54x0 from ok_r54x0) eq_r54x0), eq54, (by intro e; contradiction)⟩
theorem eq_r55x0 : matchesRows Rect1.table55 8 0 r55x0 = true := by decide +kernel
theorem eq_r55x1 : matchesRows Rect1.table55 9 8 r55x1 = true := by decide +kernel
theorem eq55 : matchesRows Rect1.table55 Rect1.table55.total Rect1.table55.kept (entries a55) = true := by decide +kernel
theorem layer55 : Level 55 a55 Rect1.table55 :=
  ⟨(Matched.append (Matched.partOK (show Ready 55 r55x0 from ok_r55x0) eq_r55x0) (Matched.partOK (show Ready 55 r55x1 from ok_r55x1) eq_r55x1)), eq55, (by intro e; contradiction)⟩
theorem eq_r56x0 : matchesRows Rect1.table56 6 0 r56x0 = true := by decide +kernel
theorem eq56 : matchesRows Rect1.table56 Rect1.table56.total Rect1.table56.kept (entries a56) = true := by decide +kernel
theorem layer56 : Level 56 a56 Rect1.table56 :=
  ⟨(Matched.partOK (show Ready 56 r56x0 from ok_r56x0) eq_r56x0), eq56, (by intro e; contradiction)⟩
theorem eq_r57x0 : matchesRows Rect1.table57 8 0 r57x0 = true := by decide +kernel
theorem eq57 : matchesRows Rect1.table57 Rect1.table57.total Rect1.table57.kept (entries a57) = true := by decide +kernel
theorem layer57 : Level 57 a57 Rect1.table57 :=
  ⟨(Matched.partOK (show Ready 57 r57x0 from ok_r57x0) eq_r57x0), eq57, (by intro e; contradiction)⟩
theorem eq_r58x0 : matchesRows Rect1.table58 8 0 r58x0 = true := by decide +kernel
theorem eq58 : matchesRows Rect1.table58 Rect1.table58.total Rect1.table58.kept (entries a58) = true := by decide +kernel
theorem layer58 : Level 58 a58 Rect1.table58 :=
  ⟨(Matched.partOK (show Ready 58 r58x0 from ok_r58x0) eq_r58x0), eq58, (by intro e; contradiction)⟩
theorem eq_r59x0 : matchesRows Rect1.table59 6 0 r59x0 = true := by decide +kernel
theorem eq59 : matchesRows Rect1.table59 Rect1.table59.total Rect1.table59.kept (entries a59) = true := by decide +kernel
theorem layer59 : Level 59 a59 Rect1.table59 :=
  ⟨(Matched.partOK (show Ready 59 r59x0 from ok_r59x0) eq_r59x0), eq59, (by intro e; contradiction)⟩
theorem eq_r60x0 : matchesRows Rect1.table60 8 0 r60x0 = true := by decide +kernel
theorem eq60 : matchesRows Rect1.table60 Rect1.table60.total Rect1.table60.kept (entries a60) = true := by decide +kernel
theorem layer60 : Level 60 a60 Rect1.table60 :=
  ⟨(Matched.partOK (show Ready 60 r60x0 from ok_r60x0) eq_r60x0), eq60, (by intro e; contradiction)⟩
theorem eq_r61x0 : matchesRows Rect1.table61 6 0 r61x0 = true := by decide +kernel
theorem eq61 : matchesRows Rect1.table61 Rect1.table61.total Rect1.table61.kept (entries a61) = true := by decide +kernel
theorem layer61 : Level 61 a61 Rect1.table61 :=
  ⟨(Matched.partOK (show Ready 61 r61x0 from ok_r61x0) eq_r61x0), eq61, (by intro e; contradiction)⟩
theorem eq_r62x0 : matchesRows Rect1.table62 5 0 r62x0 = true := by decide +kernel
theorem eq62 : matchesRows Rect1.table62 Rect1.table62.total Rect1.table62.kept (entries a62) = true := by decide +kernel
theorem layer62 : Level 62 a62 Rect1.table62 :=
  ⟨(Matched.partOK (show Ready 62 r62x0 from ok_r62x0) eq_r62x0), eq62, (by intro e; contradiction)⟩
theorem eq_r63x0 : matchesRows Rect1.table63 6 0 r63x0 = true := by decide +kernel
theorem eq63 : matchesRows Rect1.table63 Rect1.table63.total Rect1.table63.kept (entries a63) = true := by decide +kernel
theorem layer63 : Level 63 a63 Rect1.table63 :=
  ⟨(Matched.partOK (show Ready 63 r63x0 from ok_r63x0) eq_r63x0), eq63, (by intro e; contradiction)⟩
theorem eq_r64x0 : matchesRows Rect1.table64 5 0 r64x0 = true := by decide +kernel
theorem eq64 : matchesRows Rect1.table64 Rect1.table64.total Rect1.table64.kept (entries a64) = true := by decide +kernel
theorem layer64 : Level 64 a64 Rect1.table64 :=
  ⟨(Matched.partOK (show Ready 64 r64x0 from ok_r64x0) eq_r64x0), eq64, (by intro e; contradiction)⟩
theorem eq_r65x0 : matchesRows Rect1.table65 7 0 r65x0 = true := by decide +kernel
theorem eq65 : matchesRows Rect1.table65 Rect1.table65.total Rect1.table65.kept (entries a65) = true := by decide +kernel
theorem layer65 : Level 65 a65 Rect1.table65 :=
  ⟨(Matched.partOK (show Ready 65 r65x0 from ok_r65x0) eq_r65x0), eq65, (by intro e; contradiction)⟩
theorem eq_r66x0 : matchesRows Rect1.table66 7 0 r66x0 = true := by decide +kernel
theorem eq66 : matchesRows Rect1.table66 Rect1.table66.total Rect1.table66.kept (entries a66) = true := by decide +kernel
theorem layer66 : Level 66 a66 Rect1.table66 :=
  ⟨(Matched.partOK (show Ready 66 r66x0 from ok_r66x0) eq_r66x0), eq66, (by intro e; contradiction)⟩
theorem eq_r67x0 : matchesRows Rect1.table67 6 0 r67x0 = true := by decide +kernel
theorem eq67 : matchesRows Rect1.table67 Rect1.table67.total Rect1.table67.kept (entries a67) = true := by decide +kernel
theorem layer67 : Level 67 a67 Rect1.table67 :=
  ⟨(Matched.partOK (show Ready 67 r67x0 from ok_r67x0) eq_r67x0), eq67, (by intro e; contradiction)⟩
theorem eq_r68x0 : matchesRows Rect1.table68 6 0 r68x0 = true := by decide +kernel
theorem eq68 : matchesRows Rect1.table68 Rect1.table68.total Rect1.table68.kept (entries a68) = true := by decide +kernel
theorem layer68 : Level 68 a68 Rect1.table68 :=
  ⟨(Matched.partOK (show Ready 68 r68x0 from ok_r68x0) eq_r68x0), eq68, (by intro e; contradiction)⟩
theorem eq_r69x0 : matchesRows Rect1.table69 6 0 r69x0 = true := by decide +kernel
theorem eq69 : matchesRows Rect1.table69 Rect1.table69.total Rect1.table69.kept (entries a69) = true := by decide +kernel
theorem layer69 : Level 69 a69 Rect1.table69 :=
  ⟨(Matched.partOK (show Ready 69 r69x0 from ok_r69x0) eq_r69x0), eq69, (by intro e; contradiction)⟩
theorem eq_r70x0 : matchesRows Rect1.table70 8 0 r70x0 = true := by decide +kernel
theorem eq_r70x1 : matchesRows Rect1.table70 10 8 r70x1 = true := by decide +kernel
theorem eq70 : matchesRows Rect1.table70 Rect1.table70.total Rect1.table70.kept (entries a70) = true := by decide +kernel
theorem layer70 : Level 70 a70 Rect1.table70 :=
  ⟨(Matched.append (Matched.partOK (show Ready 70 r70x0 from ok_r70x0) eq_r70x0) (Matched.partOK (show Ready 70 r70x1 from ok_r70x1) eq_r70x1)), eq70, (by intro e; contradiction)⟩
theorem eq_r71x0 : matchesRows Rect1.table71 5 0 r71x0 = true := by decide +kernel
theorem eq71 : matchesRows Rect1.table71 Rect1.table71.total Rect1.table71.kept (entries a71) = true := by decide +kernel
theorem layer71 : Level 71 a71 Rect1.table71 :=
  ⟨(Matched.partOK (show Ready 71 r71x0 from ok_r71x0) eq_r71x0), eq71, (by intro e; contradiction)⟩
theorem eq_r72x0 : matchesRows Rect1.table72 6 0 r72x0 = true := by decide +kernel
theorem eq72 : matchesRows Rect1.table72 Rect1.table72.total Rect1.table72.kept (entries a72) = true := by decide +kernel
theorem layer72 : Level 72 a72 Rect1.table72 :=
  ⟨(Matched.partOK (show Ready 72 r72x0 from ok_r72x0) eq_r72x0), eq72, (by intro e; contradiction)⟩
theorem eq_r73x0 : matchesRows Rect1.table73 7 0 r73x0 = true := by decide +kernel
theorem eq73 : matchesRows Rect1.table73 Rect1.table73.total Rect1.table73.kept (entries a73) = true := by decide +kernel
theorem layer73 : Level 73 a73 Rect1.table73 :=
  ⟨(Matched.partOK (show Ready 73 r73x0 from ok_r73x0) eq_r73x0), eq73, (by intro e; contradiction)⟩
theorem eq_r74x0 : matchesRows Rect1.table74 7 0 r74x0 = true := by decide +kernel
theorem eq74 : matchesRows Rect1.table74 Rect1.table74.total Rect1.table74.kept (entries a74) = true := by decide +kernel
theorem layer74 : Level 74 a74 Rect1.table74 :=
  ⟨(Matched.partOK (show Ready 74 r74x0 from ok_r74x0) eq_r74x0), eq74, (by intro e; contradiction)⟩
theorem eq_r75x0 : matchesRows Rect1.table75 5 0 r75x0 = true := by decide +kernel
theorem eq75 : matchesRows Rect1.table75 Rect1.table75.total Rect1.table75.kept (entries a75) = true := by decide +kernel
theorem layer75 : Level 75 a75 Rect1.table75 :=
  ⟨(Matched.partOK (show Ready 75 r75x0 from ok_r75x0) eq_r75x0), eq75, (by intro e; contradiction)⟩
theorem eq_r76x0 : matchesRows Rect1.table76 6 0 r76x0 = true := by decide +kernel
theorem eq76 : matchesRows Rect1.table76 Rect1.table76.total Rect1.table76.kept (entries a76) = true := by decide +kernel
theorem layer76 : Level 76 a76 Rect1.table76 :=
  ⟨(Matched.partOK (show Ready 76 r76x0 from ok_r76x0) eq_r76x0), eq76, (by intro e; contradiction)⟩
theorem eq_r77x0 : matchesRows Rect1.table77 5 0 r77x0 = true := by decide +kernel
theorem eq77 : matchesRows Rect1.table77 Rect1.table77.total Rect1.table77.kept (entries a77) = true := by decide +kernel
theorem layer77 : Level 77 a77 Rect1.table77 :=
  ⟨(Matched.partOK (show Ready 77 r77x0 from ok_r77x0) eq_r77x0), eq77, (by intro e; contradiction)⟩
theorem eq_r78x0 : matchesRows Rect1.table78 6 0 r78x0 = true := by decide +kernel
theorem eq78 : matchesRows Rect1.table78 Rect1.table78.total Rect1.table78.kept (entries a78) = true := by decide +kernel
theorem layer78 : Level 78 a78 Rect1.table78 :=
  ⟨(Matched.partOK (show Ready 78 r78x0 from ok_r78x0) eq_r78x0), eq78, (by intro e; contradiction)⟩
theorem eq_r79x0 : matchesRows Rect1.table79 4 0 r79x0 = true := by decide +kernel
theorem eq79 : matchesRows Rect1.table79 Rect1.table79.total Rect1.table79.kept (entries a79) = true := by decide +kernel
theorem layer79 : Level 79 a79 Rect1.table79 :=
  ⟨(Matched.partOK (show Ready 79 r79x0 from ok_r79x0) eq_r79x0), eq79, (by intro e; contradiction)⟩
theorem eq_r80x0 : matchesRows Rect1.table80 5 0 r80x0 = true := by decide +kernel
theorem eq80 : matchesRows Rect1.table80 Rect1.table80.total Rect1.table80.kept (entries a80) = true := by decide +kernel
theorem layer80 : Level 80 a80 Rect1.table80 :=
  ⟨(Matched.partOK (show Ready 80 r80x0 from ok_r80x0) eq_r80x0), eq80, (by intro e; contradiction)⟩
theorem eq_r81x0 : matchesRows Rect1.table81 5 0 r81x0 = true := by decide +kernel
theorem eq81 : matchesRows Rect1.table81 Rect1.table81.total Rect1.table81.kept (entries a81) = true := by decide +kernel
theorem layer81 : Level 81 a81 Rect1.table81 :=
  ⟨(Matched.partOK (show Ready 81 r81x0 from ok_r81x0) eq_r81x0), eq81, (by intro e; contradiction)⟩
theorem eq_r82x0 : matchesRows Rect1.table82 6 0 r82x0 = true := by decide +kernel
theorem eq82 : matchesRows Rect1.table82 Rect1.table82.total Rect1.table82.kept (entries a82) = true := by decide +kernel
theorem layer82 : Level 82 a82 Rect1.table82 :=
  ⟨(Matched.partOK (show Ready 82 r82x0 from ok_r82x0) eq_r82x0), eq82, (by intro e; contradiction)⟩
theorem eq_r83x0 : matchesRows Rect1.table83 5 0 r83x0 = true := by decide +kernel
theorem eq83 : matchesRows Rect1.table83 Rect1.table83.total Rect1.table83.kept (entries a83) = true := by decide +kernel
theorem layer83 : Level 83 a83 Rect1.table83 :=
  ⟨(Matched.partOK (show Ready 83 r83x0 from ok_r83x0) eq_r83x0), eq83, (by intro e; contradiction)⟩
theorem eq_r84x0 : matchesRows Rect1.table84 8 0 r84x0 = true := by decide +kernel
theorem eq84 : matchesRows Rect1.table84 Rect1.table84.total Rect1.table84.kept (entries a84) = true := by decide +kernel
theorem layer84 : Level 84 a84 Rect1.table84 :=
  ⟨(Matched.partOK (show Ready 84 r84x0 from ok_r84x0) eq_r84x0), eq84, (by intro e; contradiction)⟩
theorem eq_r85x0 : matchesRows Rect1.table85 6 0 r85x0 = true := by decide +kernel
theorem eq85 : matchesRows Rect1.table85 Rect1.table85.total Rect1.table85.kept (entries a85) = true := by decide +kernel
theorem layer85 : Level 85 a85 Rect1.table85 :=
  ⟨(Matched.partOK (show Ready 85 r85x0 from ok_r85x0) eq_r85x0), eq85, (by intro e; contradiction)⟩
theorem eq_r86x0 : matchesRows Rect1.table86 4 0 r86x0 = true := by decide +kernel
theorem eq86 : matchesRows Rect1.table86 Rect1.table86.total Rect1.table86.kept (entries a86) = true := by decide +kernel
theorem layer86 : Level 86 a86 Rect1.table86 :=
  ⟨(Matched.partOK (show Ready 86 r86x0 from ok_r86x0) eq_r86x0), eq86, (by intro e; contradiction)⟩
theorem eq_r87x0 : matchesRows Rect1.table87 6 0 r87x0 = true := by decide +kernel
theorem eq87 : matchesRows Rect1.table87 Rect1.table87.total Rect1.table87.kept (entries a87) = true := by decide +kernel
theorem layer87 : Level 87 a87 Rect1.table87 :=
  ⟨(Matched.partOK (show Ready 87 r87x0 from ok_r87x0) eq_r87x0), eq87, (by intro e; contradiction)⟩
theorem eq_r88x0 : matchesRows Rect1.table88 5 0 r88x0 = true := by decide +kernel
theorem eq88 : matchesRows Rect1.table88 Rect1.table88.total Rect1.table88.kept (entries a88) = true := by decide +kernel
theorem layer88 : Level 88 a88 Rect1.table88 :=
  ⟨(Matched.partOK (show Ready 88 r88x0 from ok_r88x0) eq_r88x0), eq88, (by intro e; contradiction)⟩
theorem eq_r89x0 : matchesRows Rect1.table89 5 0 r89x0 = true := by decide +kernel
theorem eq89 : matchesRows Rect1.table89 Rect1.table89.total Rect1.table89.kept (entries a89) = true := by decide +kernel
theorem layer89 : Level 89 a89 Rect1.table89 :=
  ⟨(Matched.partOK (show Ready 89 r89x0 from ok_r89x0) eq_r89x0), eq89, (by intro e; contradiction)⟩
theorem eq_r90x0 : matchesRows Rect1.table90 5 0 r90x0 = true := by decide +kernel
theorem eq90 : matchesRows Rect1.table90 Rect1.table90.total Rect1.table90.kept (entries a90) = true := by decide +kernel
theorem layer90 : Level 90 a90 Rect1.table90 :=
  ⟨(Matched.partOK (show Ready 90 r90x0 from ok_r90x0) eq_r90x0), eq90, (by intro e; contradiction)⟩
theorem eq_r91x0 : matchesRows Rect1.table91 4 0 r91x0 = true := by decide +kernel
theorem eq91 : matchesRows Rect1.table91 Rect1.table91.total Rect1.table91.kept (entries a91) = true := by decide +kernel
theorem layer91 : Level 91 a91 Rect1.table91 :=
  ⟨(Matched.partOK (show Ready 91 r91x0 from ok_r91x0) eq_r91x0), eq91, (by intro e; contradiction)⟩
theorem eq_r92x0 : matchesRows Rect1.table92 5 0 r92x0 = true := by decide +kernel
theorem eq92 : matchesRows Rect1.table92 Rect1.table92.total Rect1.table92.kept (entries a92) = true := by decide +kernel
theorem layer92 : Level 92 a92 Rect1.table92 :=
  ⟨(Matched.partOK (show Ready 92 r92x0 from ok_r92x0) eq_r92x0), eq92, (by intro e; contradiction)⟩
theorem eq_r93x0 : matchesRows Rect1.table93 5 0 r93x0 = true := by decide +kernel
theorem eq93 : matchesRows Rect1.table93 Rect1.table93.total Rect1.table93.kept (entries a93) = true := by decide +kernel
theorem layer93 : Level 93 a93 Rect1.table93 :=
  ⟨(Matched.partOK (show Ready 93 r93x0 from ok_r93x0) eq_r93x0), eq93, (by intro e; contradiction)⟩
theorem eq_r94x0 : matchesRows Rect1.table94 5 0 r94x0 = true := by decide +kernel
theorem eq94 : matchesRows Rect1.table94 Rect1.table94.total Rect1.table94.kept (entries a94) = true := by decide +kernel
theorem layer94 : Level 94 a94 Rect1.table94 :=
  ⟨(Matched.partOK (show Ready 94 r94x0 from ok_r94x0) eq_r94x0), eq94, (by intro e; contradiction)⟩
theorem eq_r95x0 : matchesRows Rect1.table95 5 0 r95x0 = true := by decide +kernel
theorem eq95 : matchesRows Rect1.table95 Rect1.table95.total Rect1.table95.kept (entries a95) = true := by decide +kernel
theorem layer95 : Level 95 a95 Rect1.table95 :=
  ⟨(Matched.partOK (show Ready 95 r95x0 from ok_r95x0) eq_r95x0), eq95, (by intro e; contradiction)⟩
theorem eq_r96x0 : matchesRows Rect1.table96 6 0 r96x0 = true := by decide +kernel
theorem eq96 : matchesRows Rect1.table96 Rect1.table96.total Rect1.table96.kept (entries a96) = true := by decide +kernel
theorem layer96 : Level 96 a96 Rect1.table96 :=
  ⟨(Matched.partOK (show Ready 96 r96x0 from ok_r96x0) eq_r96x0), eq96, (by intro e; contradiction)⟩
theorem eq_r97x0 : matchesRows Rect1.table97 5 0 r97x0 = true := by decide +kernel
theorem eq97 : matchesRows Rect1.table97 Rect1.table97.total Rect1.table97.kept (entries a97) = true := by decide +kernel
theorem layer97 : Level 97 a97 Rect1.table97 :=
  ⟨(Matched.partOK (show Ready 97 r97x0 from ok_r97x0) eq_r97x0), eq97, (by intro e; contradiction)⟩
theorem eq_r98x0 : matchesRows Rect1.table98 5 0 r98x0 = true := by decide +kernel
theorem eq98 : matchesRows Rect1.table98 Rect1.table98.total Rect1.table98.kept (entries a98) = true := by decide +kernel
theorem layer98 : Level 98 a98 Rect1.table98 :=
  ⟨(Matched.partOK (show Ready 98 r98x0 from ok_r98x0) eq_r98x0), eq98, (by intro e; contradiction)⟩
theorem eq_r99x0 : matchesRows Rect1.table99 6 0 r99x0 = true := by decide +kernel
theorem eq99 : matchesRows Rect1.table99 Rect1.table99.total Rect1.table99.kept (entries a99) = true := by decide +kernel
theorem layer99 : Level 99 a99 Rect1.table99 :=
  ⟨(Matched.partOK (show Ready 99 r99x0 from ok_r99x0) eq_r99x0), eq99, (by intro e; contradiction)⟩
theorem eq_r100x0 : matchesRows Rect1.table100 6 0 r100x0 = true := by decide +kernel
theorem eq100 : matchesRows Rect1.table100 Rect1.table100.total Rect1.table100.kept (entries a100) = true := by decide +kernel
theorem layer100 : Level 100 a100 Rect1.table100 :=
  ⟨(Matched.partOK (show Ready 100 r100x0 from ok_r100x0) eq_r100x0), eq100, (by intro e; contradiction)⟩
theorem eq_r101x0 : matchesRows Rect1.table101 5 0 r101x0 = true := by decide +kernel
theorem eq101 : matchesRows Rect1.table101 Rect1.table101.total Rect1.table101.kept (entries a101) = true := by decide +kernel
theorem layer101 : Level 101 a101 Rect1.table101 :=
  ⟨(Matched.partOK (show Ready 101 r101x0 from ok_r101x0) eq_r101x0), eq101, (by intro e; contradiction)⟩
theorem eq_r102x0 : matchesRows Rect1.table102 5 0 r102x0 = true := by decide +kernel
theorem eq102 : matchesRows Rect1.table102 Rect1.table102.total Rect1.table102.kept (entries a102) = true := by decide +kernel
theorem layer102 : Level 102 a102 Rect1.table102 :=
  ⟨(Matched.partOK (show Ready 102 r102x0 from ok_r102x0) eq_r102x0), eq102, (by intro e; contradiction)⟩
theorem eq_r103x0 : matchesRows Rect1.table103 5 0 r103x0 = true := by decide +kernel
theorem eq103 : matchesRows Rect1.table103 Rect1.table103.total Rect1.table103.kept (entries a103) = true := by decide +kernel
theorem layer103 : Level 103 a103 Rect1.table103 :=
  ⟨(Matched.partOK (show Ready 103 r103x0 from ok_r103x0) eq_r103x0), eq103, (by intro e; contradiction)⟩
theorem eq_r104x0 : matchesRows Rect1.table104 5 0 r104x0 = true := by decide +kernel
theorem eq104 : matchesRows Rect1.table104 Rect1.table104.total Rect1.table104.kept (entries a104) = true := by decide +kernel
theorem layer104 : Level 104 a104 Rect1.table104 :=
  ⟨(Matched.partOK (show Ready 104 r104x0 from ok_r104x0) eq_r104x0), eq104, (by intro e; contradiction)⟩
theorem eq_r105x0 : matchesRows Rect1.table105 6 0 r105x0 = true := by decide +kernel
theorem eq105 : matchesRows Rect1.table105 Rect1.table105.total Rect1.table105.kept (entries a105) = true := by decide +kernel
theorem layer105 : Level 105 a105 Rect1.table105 :=
  ⟨(Matched.partOK (show Ready 105 r105x0 from ok_r105x0) eq_r105x0), eq105, (by intro e; contradiction)⟩
theorem eq_r106x0 : matchesRows Rect1.table106 6 0 r106x0 = true := by decide +kernel
theorem eq106 : matchesRows Rect1.table106 Rect1.table106.total Rect1.table106.kept (entries a106) = true := by decide +kernel
theorem layer106 : Level 106 a106 Rect1.table106 :=
  ⟨(Matched.partOK (show Ready 106 r106x0 from ok_r106x0) eq_r106x0), eq106, (by intro e; contradiction)⟩
theorem eq_r107x0 : matchesRows Rect1.table107 4 0 r107x0 = true := by decide +kernel
theorem eq107 : matchesRows Rect1.table107 Rect1.table107.total Rect1.table107.kept (entries a107) = true := by decide +kernel
theorem layer107 : Level 107 a107 Rect1.table107 :=
  ⟨(Matched.partOK (show Ready 107 r107x0 from ok_r107x0) eq_r107x0), eq107, (by intro e; contradiction)⟩
theorem eq_r108x0 : matchesRows Rect1.table108 5 0 r108x0 = true := by decide +kernel
theorem eq108 : matchesRows Rect1.table108 Rect1.table108.total Rect1.table108.kept (entries a108) = true := by decide +kernel
theorem layer108 : Level 108 a108 Rect1.table108 :=
  ⟨(Matched.partOK (show Ready 108 r108x0 from ok_r108x0) eq_r108x0), eq108, (by intro e; contradiction)⟩
theorem eq_r109x0 : matchesRows Rect1.table109 4 0 r109x0 = true := by decide +kernel
theorem eq109 : matchesRows Rect1.table109 Rect1.table109.total Rect1.table109.kept (entries a109) = true := by decide +kernel
theorem layer109 : Level 109 a109 Rect1.table109 :=
  ⟨(Matched.partOK (show Ready 109 r109x0 from ok_r109x0) eq_r109x0), eq109, (by intro e; contradiction)⟩
theorem eq_r110x0 : matchesRows Rect1.table110 6 0 r110x0 = true := by decide +kernel
theorem eq110 : matchesRows Rect1.table110 Rect1.table110.total Rect1.table110.kept (entries a110) = true := by decide +kernel
theorem layer110 : Level 110 a110 Rect1.table110 :=
  ⟨(Matched.partOK (show Ready 110 r110x0 from ok_r110x0) eq_r110x0), eq110, (by intro e; contradiction)⟩
theorem eq_r111x0 : matchesRows Rect1.table111 5 0 r111x0 = true := by decide +kernel
theorem eq111 : matchesRows Rect1.table111 Rect1.table111.total Rect1.table111.kept (entries a111) = true := by decide +kernel
theorem layer111 : Level 111 a111 Rect1.table111 :=
  ⟨(Matched.partOK (show Ready 111 r111x0 from ok_r111x0) eq_r111x0), eq111, (by intro e; contradiction)⟩
theorem eq_r112x0 : matchesRows Rect1.table112 5 0 r112x0 = true := by decide +kernel
theorem eq112 : matchesRows Rect1.table112 Rect1.table112.total Rect1.table112.kept (entries a112) = true := by decide +kernel
theorem layer112 : Level 112 a112 Rect1.table112 :=
  ⟨(Matched.partOK (show Ready 112 r112x0 from ok_r112x0) eq_r112x0), eq112, (by intro e; contradiction)⟩
theorem eq_r113x0 : matchesRows Rect1.table113 5 0 r113x0 = true := by decide +kernel
theorem eq113 : matchesRows Rect1.table113 Rect1.table113.total Rect1.table113.kept (entries a113) = true := by decide +kernel
theorem layer113 : Level 113 a113 Rect1.table113 :=
  ⟨(Matched.partOK (show Ready 113 r113x0 from ok_r113x0) eq_r113x0), eq113, (by intro e; contradiction)⟩
theorem eq_r114x0 : matchesRows Rect1.table114 3 0 r114x0 = true := by decide +kernel
theorem eq114 : matchesRows Rect1.table114 Rect1.table114.total Rect1.table114.kept (entries a114) = true := by decide +kernel
theorem layer114 : Level 114 a114 Rect1.table114 :=
  ⟨(Matched.partOK (show Ready 114 r114x0 from ok_r114x0) eq_r114x0), eq114, (by intro e; contradiction)⟩
theorem eq_r115x0 : matchesRows Rect1.table115 4 0 r115x0 = true := by decide +kernel
theorem eq115 : matchesRows Rect1.table115 Rect1.table115.total Rect1.table115.kept (entries a115) = true := by decide +kernel
theorem layer115 : Level 115 a115 Rect1.table115 :=
  ⟨(Matched.partOK (show Ready 115 r115x0 from ok_r115x0) eq_r115x0), eq115, (by intro e; contradiction)⟩
theorem eq_r116x0 : matchesRows Rect1.table116 5 0 r116x0 = true := by decide +kernel
theorem eq116 : matchesRows Rect1.table116 Rect1.table116.total Rect1.table116.kept (entries a116) = true := by decide +kernel
theorem layer116 : Level 116 a116 Rect1.table116 :=
  ⟨(Matched.partOK (show Ready 116 r116x0 from ok_r116x0) eq_r116x0), eq116, (by intro e; contradiction)⟩
theorem eq_r117x0 : matchesRows Rect1.table117 3 0 r117x0 = true := by decide +kernel
theorem eq117 : matchesRows Rect1.table117 Rect1.table117.total Rect1.table117.kept (entries a117) = true := by decide +kernel
theorem layer117 : Level 117 a117 Rect1.table117 :=
  ⟨(Matched.partOK (show Ready 117 r117x0 from ok_r117x0) eq_r117x0), eq117, (by intro e; contradiction)⟩
theorem eq_r118x0 : matchesRows Rect1.table118 5 0 r118x0 = true := by decide +kernel
theorem eq118 : matchesRows Rect1.table118 Rect1.table118.total Rect1.table118.kept (entries a118) = true := by decide +kernel
theorem layer118 : Level 118 a118 Rect1.table118 :=
  ⟨(Matched.partOK (show Ready 118 r118x0 from ok_r118x0) eq_r118x0), eq118, (by intro e; contradiction)⟩
theorem eq_r119x0 : matchesRows Rect1.table119 4 0 r119x0 = true := by decide +kernel
theorem eq119 : matchesRows Rect1.table119 Rect1.table119.total Rect1.table119.kept (entries a119) = true := by decide +kernel
theorem layer119 : Level 119 a119 Rect1.table119 :=
  ⟨(Matched.partOK (show Ready 119 r119x0 from ok_r119x0) eq_r119x0), eq119, (by intro e; contradiction)⟩
theorem eq_r120x0 : matchesRows Rect1.table120 3 0 r120x0 = true := by decide +kernel
theorem eq120 : matchesRows Rect1.table120 Rect1.table120.total Rect1.table120.kept (entries a120) = true := by decide +kernel
theorem layer120 : Level 120 a120 Rect1.table120 :=
  ⟨(Matched.partOK (show Ready 120 r120x0 from ok_r120x0) eq_r120x0), eq120, (by intro e; contradiction)⟩
theorem eq_r121x0 : matchesRows Rect1.table121 4 0 r121x0 = true := by decide +kernel
theorem eq121 : matchesRows Rect1.table121 Rect1.table121.total Rect1.table121.kept (entries a121) = true := by decide +kernel
theorem layer121 : Level 121 a121 Rect1.table121 :=
  ⟨(Matched.partOK (show Ready 121 r121x0 from ok_r121x0) eq_r121x0), eq121, (by intro e; contradiction)⟩
theorem eq_r122x0 : matchesRows Rect1.table122 3 0 r122x0 = true := by decide +kernel
theorem eq122 : matchesRows Rect1.table122 Rect1.table122.total Rect1.table122.kept (entries a122) = true := by decide +kernel
theorem layer122 : Level 122 a122 Rect1.table122 :=
  ⟨(Matched.partOK (show Ready 122 r122x0 from ok_r122x0) eq_r122x0), eq122, (by intro e; contradiction)⟩
theorem eq_r123x0 : matchesRows Rect1.table123 6 0 r123x0 = true := by decide +kernel
theorem eq123 : matchesRows Rect1.table123 Rect1.table123.total Rect1.table123.kept (entries a123) = true := by decide +kernel
theorem layer123 : Level 123 a123 Rect1.table123 :=
  ⟨(Matched.partOK (show Ready 123 r123x0 from ok_r123x0) eq_r123x0), eq123, (by intro e; contradiction)⟩
theorem eq_r124x0 : matchesRows Rect1.table124 5 0 r124x0 = true := by decide +kernel
theorem eq124 : matchesRows Rect1.table124 Rect1.table124.total Rect1.table124.kept (entries a124) = true := by decide +kernel
theorem layer124 : Level 124 a124 Rect1.table124 :=
  ⟨(Matched.partOK (show Ready 124 r124x0 from ok_r124x0) eq_r124x0), eq124, (by intro e; contradiction)⟩
theorem eq_r125x0 : matchesRows Rect1.table125 4 0 r125x0 = true := by decide +kernel
theorem eq125 : matchesRows Rect1.table125 Rect1.table125.total Rect1.table125.kept (entries a125) = true := by decide +kernel
theorem layer125 : Level 125 a125 Rect1.table125 :=
  ⟨(Matched.partOK (show Ready 125 r125x0 from ok_r125x0) eq_r125x0), eq125, (by intro e; contradiction)⟩
theorem eq_r126x0 : matchesRows Rect1.table126 4 0 r126x0 = true := by decide +kernel
theorem eq126 : matchesRows Rect1.table126 Rect1.table126.total Rect1.table126.kept (entries a126) = true := by decide +kernel
theorem layer126 : Level 126 a126 Rect1.table126 :=
  ⟨(Matched.partOK (show Ready 126 r126x0 from ok_r126x0) eq_r126x0), eq126, (by intro e; contradiction)⟩
theorem eq_r127x0 : matchesRows Rect1.table127 4 0 r127x0 = true := by decide +kernel
theorem eq127 : matchesRows Rect1.table127 Rect1.table127.total Rect1.table127.kept (entries a127) = true := by decide +kernel
theorem layer127 : Level 127 a127 Rect1.table127 :=
  ⟨(Matched.partOK (show Ready 127 r127x0 from ok_r127x0) eq_r127x0), eq127, (by intro e; contradiction)⟩
theorem eq_r128x0 : matchesRows Rect1.table128 4 0 r128x0 = true := by decide +kernel
theorem eq128 : matchesRows Rect1.table128 Rect1.table128.total Rect1.table128.kept (entries a128) = true := by decide +kernel
theorem layer128 : Level 128 a128 Rect1.table128 :=
  ⟨(Matched.partOK (show Ready 128 r128x0 from ok_r128x0) eq_r128x0), eq128, (by intro e; contradiction)⟩
theorem eq_r129x0 : matchesRows Rect1.table129 5 0 r129x0 = true := by decide +kernel
theorem eq129 : matchesRows Rect1.table129 Rect1.table129.total Rect1.table129.kept (entries a129) = true := by decide +kernel
theorem layer129 : Level 129 a129 Rect1.table129 :=
  ⟨(Matched.partOK (show Ready 129 r129x0 from ok_r129x0) eq_r129x0), eq129, (by intro e; contradiction)⟩
theorem eq_r130x0 : matchesRows Rect1.table130 4 0 r130x0 = true := by decide +kernel
theorem eq130 : matchesRows Rect1.table130 Rect1.table130.total Rect1.table130.kept (entries a130) = true := by decide +kernel
theorem layer130 : Level 130 a130 Rect1.table130 :=
  ⟨(Matched.partOK (show Ready 130 r130x0 from ok_r130x0) eq_r130x0), eq130, (by intro e; contradiction)⟩
theorem eq_r131x0 : matchesRows Rect1.table131 4 0 r131x0 = true := by decide +kernel
theorem eq131 : matchesRows Rect1.table131 Rect1.table131.total Rect1.table131.kept (entries a131) = true := by decide +kernel
theorem layer131 : Level 131 a131 Rect1.table131 :=
  ⟨(Matched.partOK (show Ready 131 r131x0 from ok_r131x0) eq_r131x0), eq131, (by intro e; contradiction)⟩
theorem eq_r132x0 : matchesRows Rect1.table132 4 0 r132x0 = true := by decide +kernel
theorem eq132 : matchesRows Rect1.table132 Rect1.table132.total Rect1.table132.kept (entries a132) = true := by decide +kernel
theorem layer132 : Level 132 a132 Rect1.table132 :=
  ⟨(Matched.partOK (show Ready 132 r132x0 from ok_r132x0) eq_r132x0), eq132, (by intro e; contradiction)⟩
theorem eq_r133x0 : matchesRows Rect1.table133 4 0 r133x0 = true := by decide +kernel
theorem eq133 : matchesRows Rect1.table133 Rect1.table133.total Rect1.table133.kept (entries a133) = true := by decide +kernel
theorem layer133 : Level 133 a133 Rect1.table133 :=
  ⟨(Matched.partOK (show Ready 133 r133x0 from ok_r133x0) eq_r133x0), eq133, (by intro e; contradiction)⟩
theorem eq_r134x0 : matchesRows Rect1.table134 4 0 r134x0 = true := by decide +kernel
theorem eq134 : matchesRows Rect1.table134 Rect1.table134.total Rect1.table134.kept (entries a134) = true := by decide +kernel
theorem layer134 : Level 134 a134 Rect1.table134 :=
  ⟨(Matched.partOK (show Ready 134 r134x0 from ok_r134x0) eq_r134x0), eq134, (by intro e; contradiction)⟩
theorem eq_r135x0 : matchesRows Rect1.table135 4 0 r135x0 = true := by decide +kernel
theorem eq135 : matchesRows Rect1.table135 Rect1.table135.total Rect1.table135.kept (entries a135) = true := by decide +kernel
theorem layer135 : Level 135 a135 Rect1.table135 :=
  ⟨(Matched.partOK (show Ready 135 r135x0 from ok_r135x0) eq_r135x0), eq135, (by intro e; contradiction)⟩
theorem eq_r136x0 : matchesRows Rect1.table136 4 0 r136x0 = true := by decide +kernel
theorem eq136 : matchesRows Rect1.table136 Rect1.table136.total Rect1.table136.kept (entries a136) = true := by decide +kernel
theorem layer136 : Level 136 a136 Rect1.table136 :=
  ⟨(Matched.partOK (show Ready 136 r136x0 from ok_r136x0) eq_r136x0), eq136, (by intro e; contradiction)⟩
theorem eq_r137x0 : matchesRows Rect1.table137 3 0 r137x0 = true := by decide +kernel
theorem eq137 : matchesRows Rect1.table137 Rect1.table137.total Rect1.table137.kept (entries a137) = true := by decide +kernel
theorem layer137 : Level 137 a137 Rect1.table137 :=
  ⟨(Matched.partOK (show Ready 137 r137x0 from ok_r137x0) eq_r137x0), eq137, (by intro e; contradiction)⟩
theorem eq_r138x0 : matchesRows Rect1.table138 4 0 r138x0 = true := by decide +kernel
theorem eq138 : matchesRows Rect1.table138 Rect1.table138.total Rect1.table138.kept (entries a138) = true := by decide +kernel
theorem layer138 : Level 138 a138 Rect1.table138 :=
  ⟨(Matched.partOK (show Ready 138 r138x0 from ok_r138x0) eq_r138x0), eq138, (by intro e; contradiction)⟩
theorem eq_r139x0 : matchesRows Rect1.table139 3 0 r139x0 = true := by decide +kernel
theorem eq139 : matchesRows Rect1.table139 Rect1.table139.total Rect1.table139.kept (entries a139) = true := by decide +kernel
theorem layer139 : Level 139 a139 Rect1.table139 :=
  ⟨(Matched.partOK (show Ready 139 r139x0 from ok_r139x0) eq_r139x0), eq139, (by intro e; contradiction)⟩
theorem eq_r140x0 : matchesRows Rect1.table140 3 0 r140x0 = true := by decide +kernel
theorem eq140 : matchesRows Rect1.table140 Rect1.table140.total Rect1.table140.kept (entries a140) = true := by decide +kernel
theorem layer140 : Level 140 a140 Rect1.table140 :=
  ⟨(Matched.partOK (show Ready 140 r140x0 from ok_r140x0) eq_r140x0), eq140, (by intro e; contradiction)⟩
theorem eq_r141x0 : matchesRows Rect1.table141 3 0 r141x0 = true := by decide +kernel
theorem eq141 : matchesRows Rect1.table141 Rect1.table141.total Rect1.table141.kept (entries a141) = true := by decide +kernel
theorem layer141 : Level 141 a141 Rect1.table141 :=
  ⟨(Matched.partOK (show Ready 141 r141x0 from ok_r141x0) eq_r141x0), eq141, (by intro e; contradiction)⟩
theorem eq_r142x0 : matchesRows Rect1.table142 3 0 r142x0 = true := by decide +kernel
theorem eq142 : matchesRows Rect1.table142 Rect1.table142.total Rect1.table142.kept (entries a142) = true := by decide +kernel
theorem layer142 : Level 142 a142 Rect1.table142 :=
  ⟨(Matched.partOK (show Ready 142 r142x0 from ok_r142x0) eq_r142x0), eq142, (by intro e; contradiction)⟩
theorem eq_r143x0 : matchesRows Rect1.table143 3 0 r143x0 = true := by decide +kernel
theorem eq143 : matchesRows Rect1.table143 Rect1.table143.total Rect1.table143.kept (entries a143) = true := by decide +kernel
theorem layer143 : Level 143 a143 Rect1.table143 :=
  ⟨(Matched.partOK (show Ready 143 r143x0 from ok_r143x0) eq_r143x0), eq143, (by intro e; contradiction)⟩
theorem eq_r144x0 : matchesRows Rect1.table144 3 0 r144x0 = true := by decide +kernel
theorem eq144 : matchesRows Rect1.table144 Rect1.table144.total Rect1.table144.kept (entries a144) = true := by decide +kernel
theorem layer144 : Level 144 a144 Rect1.table144 :=
  ⟨(Matched.partOK (show Ready 144 r144x0 from ok_r144x0) eq_r144x0), eq144, (by intro e; contradiction)⟩
theorem eq_r145x0 : matchesRows Rect1.table145 3 0 r145x0 = true := by decide +kernel
theorem eq145 : matchesRows Rect1.table145 Rect1.table145.total Rect1.table145.kept (entries a145) = true := by decide +kernel
theorem layer145 : Level 145 a145 Rect1.table145 :=
  ⟨(Matched.partOK (show Ready 145 r145x0 from ok_r145x0) eq_r145x0), eq145, (by intro e; contradiction)⟩
theorem eq_r146x0 : matchesRows Rect1.table146 3 0 r146x0 = true := by decide +kernel
theorem eq146 : matchesRows Rect1.table146 Rect1.table146.total Rect1.table146.kept (entries a146) = true := by decide +kernel
theorem layer146 : Level 146 a146 Rect1.table146 :=
  ⟨(Matched.partOK (show Ready 146 r146x0 from ok_r146x0) eq_r146x0), eq146, (by intro e; contradiction)⟩
theorem eq_r147x0 : matchesRows Rect1.table147 3 0 r147x0 = true := by decide +kernel
theorem eq147 : matchesRows Rect1.table147 Rect1.table147.total Rect1.table147.kept (entries a147) = true := by decide +kernel
theorem layer147 : Level 147 a147 Rect1.table147 :=
  ⟨(Matched.partOK (show Ready 147 r147x0 from ok_r147x0) eq_r147x0), eq147, (by intro e; contradiction)⟩
theorem eq_r148x0 : matchesRows Rect1.table148 3 0 r148x0 = true := by decide +kernel
theorem eq148 : matchesRows Rect1.table148 Rect1.table148.total Rect1.table148.kept (entries a148) = true := by decide +kernel
theorem layer148 : Level 148 a148 Rect1.table148 :=
  ⟨(Matched.partOK (show Ready 148 r148x0 from ok_r148x0) eq_r148x0), eq148, (by intro e; contradiction)⟩
theorem eq_r149x0 : matchesRows Rect1.table149 3 0 r149x0 = true := by decide +kernel
theorem eq149 : matchesRows Rect1.table149 Rect1.table149.total Rect1.table149.kept (entries a149) = true := by decide +kernel
theorem layer149 : Level 149 a149 Rect1.table149 :=
  ⟨(Matched.partOK (show Ready 149 r149x0 from ok_r149x0) eq_r149x0), eq149, (by intro e; contradiction)⟩
theorem eq_r150x0 : matchesRows Rect1.table150 3 0 r150x0 = true := by decide +kernel
theorem eq150 : matchesRows Rect1.table150 Rect1.table150.total Rect1.table150.kept (entries a150) = true := by decide +kernel
theorem layer150 : Level 150 a150 Rect1.table150 :=
  ⟨(Matched.partOK (show Ready 150 r150x0 from ok_r150x0) eq_r150x0), eq150, (by intro e; contradiction)⟩
theorem eq_r151x0 : matchesRows Rect1.table151 3 0 r151x0 = true := by decide +kernel
theorem eq151 : matchesRows Rect1.table151 Rect1.table151.total Rect1.table151.kept (entries a151) = true := by decide +kernel
theorem layer151 : Level 151 a151 Rect1.table151 :=
  ⟨(Matched.partOK (show Ready 151 r151x0 from ok_r151x0) eq_r151x0), eq151, (by intro e; contradiction)⟩
theorem eq_r152x0 : matchesRows Rect1.table152 3 0 r152x0 = true := by decide +kernel
theorem eq152 : matchesRows Rect1.table152 Rect1.table152.total Rect1.table152.kept (entries a152) = true := by decide +kernel
theorem layer152 : Level 152 a152 Rect1.table152 :=
  ⟨(Matched.partOK (show Ready 152 r152x0 from ok_r152x0) eq_r152x0), eq152, (by intro e; contradiction)⟩
theorem eq_r153x0 : matchesRows Rect1.table153 3 0 r153x0 = true := by decide +kernel
theorem eq153 : matchesRows Rect1.table153 Rect1.table153.total Rect1.table153.kept (entries a153) = true := by decide +kernel
theorem layer153 : Level 153 a153 Rect1.table153 :=
  ⟨(Matched.partOK (show Ready 153 r153x0 from ok_r153x0) eq_r153x0), eq153, (by intro e; contradiction)⟩
theorem eq_r154x0 : matchesRows Rect1.table154 3 0 r154x0 = true := by decide +kernel
theorem eq154 : matchesRows Rect1.table154 Rect1.table154.total Rect1.table154.kept (entries a154) = true := by decide +kernel
theorem layer154 : Level 154 a154 Rect1.table154 :=
  ⟨(Matched.partOK (show Ready 154 r154x0 from ok_r154x0) eq_r154x0), eq154, (by intro e; contradiction)⟩
theorem eq_r155x0 : matchesRows Rect1.table155 3 0 r155x0 = true := by decide +kernel
theorem eq155 : matchesRows Rect1.table155 Rect1.table155.total Rect1.table155.kept (entries a155) = true := by decide +kernel
theorem layer155 : Level 155 a155 Rect1.table155 :=
  ⟨(Matched.partOK (show Ready 155 r155x0 from ok_r155x0) eq_r155x0), eq155, (by intro e; contradiction)⟩
theorem eq_r156x0 : matchesRows Rect1.table156 3 0 r156x0 = true := by decide +kernel
theorem eq156 : matchesRows Rect1.table156 Rect1.table156.total Rect1.table156.kept (entries a156) = true := by decide +kernel
theorem layer156 : Level 156 a156 Rect1.table156 :=
  ⟨(Matched.partOK (show Ready 156 r156x0 from ok_r156x0) eq_r156x0), eq156, (by intro e; contradiction)⟩
theorem eq_r157x0 : matchesRows Rect1.table157 3 0 r157x0 = true := by decide +kernel
theorem eq157 : matchesRows Rect1.table157 Rect1.table157.total Rect1.table157.kept (entries a157) = true := by decide +kernel
theorem layer157 : Level 157 a157 Rect1.table157 :=
  ⟨(Matched.partOK (show Ready 157 r157x0 from ok_r157x0) eq_r157x0), eq157, (by intro e; contradiction)⟩
theorem eq_r158x0 : matchesRows Rect1.table158 3 0 r158x0 = true := by decide +kernel
theorem eq158 : matchesRows Rect1.table158 Rect1.table158.total Rect1.table158.kept (entries a158) = true := by decide +kernel
theorem layer158 : Level 158 a158 Rect1.table158 :=
  ⟨(Matched.partOK (show Ready 158 r158x0 from ok_r158x0) eq_r158x0), eq158, (by intro e; contradiction)⟩
theorem eq_r159x0 : matchesRows Rect1.table159 3 0 r159x0 = true := by decide +kernel
theorem eq159 : matchesRows Rect1.table159 Rect1.table159.total Rect1.table159.kept (entries a159) = true := by decide +kernel
theorem layer159 : Level 159 a159 Rect1.table159 :=
  ⟨(Matched.partOK (show Ready 159 r159x0 from ok_r159x0) eq_r159x0), eq159, (by intro e; contradiction)⟩
theorem eq_r160x0 : matchesRows Rect1.table160 3 0 r160x0 = true := by decide +kernel
theorem eq160 : matchesRows Rect1.table160 Rect1.table160.total Rect1.table160.kept (entries a160) = true := by decide +kernel
theorem layer160 : Level 160 a160 Rect1.table160 :=
  ⟨(Matched.partOK (show Ready 160 r160x0 from ok_r160x0) eq_r160x0), eq160, (by intro e; contradiction)⟩
theorem eq_r161x0 : matchesRows Rect1.table161 3 0 r161x0 = true := by decide +kernel
theorem eq161 : matchesRows Rect1.table161 Rect1.table161.total Rect1.table161.kept (entries a161) = true := by decide +kernel
theorem layer161 : Level 161 a161 Rect1.table161 :=
  ⟨(Matched.partOK (show Ready 161 r161x0 from ok_r161x0) eq_r161x0), eq161, (by intro e; contradiction)⟩
theorem eq_r162x0 : matchesRows Rect1.table162 3 0 r162x0 = true := by decide +kernel
theorem eq162 : matchesRows Rect1.table162 Rect1.table162.total Rect1.table162.kept (entries a162) = true := by decide +kernel
theorem layer162 : Level 162 a162 Rect1.table162 :=
  ⟨(Matched.partOK (show Ready 162 r162x0 from ok_r162x0) eq_r162x0), eq162, (by intro e; contradiction)⟩
theorem eq_r163x0 : matchesRows Rect1.table163 3 0 r163x0 = true := by decide +kernel
theorem eq163 : matchesRows Rect1.table163 Rect1.table163.total Rect1.table163.kept (entries a163) = true := by decide +kernel
theorem layer163 : Level 163 a163 Rect1.table163 :=
  ⟨(Matched.partOK (show Ready 163 r163x0 from ok_r163x0) eq_r163x0), eq163, (by intro e; contradiction)⟩
theorem eq_r164x0 : matchesRows Rect1.table164 2 0 r164x0 = true := by decide +kernel
theorem eq164 : matchesRows Rect1.table164 Rect1.table164.total Rect1.table164.kept (entries a164) = true := by decide +kernel
theorem layer164 : Level 164 a164 Rect1.table164 :=
  ⟨(Matched.partOK (show Ready 164 r164x0 from ok_r164x0) eq_r164x0), eq164, (by intro e; contradiction)⟩
theorem eq_r165x0 : matchesRows Rect1.table165 2 0 r165x0 = true := by decide +kernel
theorem eq165 : matchesRows Rect1.table165 Rect1.table165.total Rect1.table165.kept (entries a165) = true := by decide +kernel
theorem layer165 : Level 165 a165 Rect1.table165 :=
  ⟨(Matched.partOK (show Ready 165 r165x0 from ok_r165x0) eq_r165x0), eq165, (by intro e; contradiction)⟩
theorem eq_r166x0 : matchesRows Rect1.table166 3 0 r166x0 = true := by decide +kernel
theorem eq166 : matchesRows Rect1.table166 Rect1.table166.total Rect1.table166.kept (entries a166) = true := by decide +kernel
theorem layer166 : Level 166 a166 Rect1.table166 :=
  ⟨(Matched.partOK (show Ready 166 r166x0 from ok_r166x0) eq_r166x0), eq166, (by intro e; contradiction)⟩
theorem eq_r167x0 : matchesRows Rect1.table167 3 0 r167x0 = true := by decide +kernel
theorem eq167 : matchesRows Rect1.table167 Rect1.table167.total Rect1.table167.kept (entries a167) = true := by decide +kernel
theorem layer167 : Level 167 a167 Rect1.table167 :=
  ⟨(Matched.partOK (show Ready 167 r167x0 from ok_r167x0) eq_r167x0), eq167, (by intro e; contradiction)⟩
theorem eq_r168x0 : matchesRows Rect1.table168 3 0 r168x0 = true := by decide +kernel
theorem eq168 : matchesRows Rect1.table168 Rect1.table168.total Rect1.table168.kept (entries a168) = true := by decide +kernel
theorem layer168 : Level 168 a168 Rect1.table168 :=
  ⟨(Matched.partOK (show Ready 168 r168x0 from ok_r168x0) eq_r168x0), eq168, (by intro e; contradiction)⟩
theorem eq_r169x0 : matchesRows Rect1.table169 3 0 r169x0 = true := by decide +kernel
theorem eq169 : matchesRows Rect1.table169 Rect1.table169.total Rect1.table169.kept (entries a169) = true := by decide +kernel
theorem layer169 : Level 169 a169 Rect1.table169 :=
  ⟨(Matched.partOK (show Ready 169 r169x0 from ok_r169x0) eq_r169x0), eq169, (by intro e; contradiction)⟩
theorem eq_r170x0 : matchesRows Rect1.table170 2 0 r170x0 = true := by decide +kernel
theorem eq170 : matchesRows Rect1.table170 Rect1.table170.total Rect1.table170.kept (entries a170) = true := by decide +kernel
theorem layer170 : Level 170 a170 Rect1.table170 :=
  ⟨(Matched.partOK (show Ready 170 r170x0 from ok_r170x0) eq_r170x0), eq170, (by intro e; contradiction)⟩
theorem eq_r171x0 : matchesRows Rect1.table171 3 0 r171x0 = true := by decide +kernel
theorem eq171 : matchesRows Rect1.table171 Rect1.table171.total Rect1.table171.kept (entries a171) = true := by decide +kernel
theorem layer171 : Level 171 a171 Rect1.table171 :=
  ⟨(Matched.partOK (show Ready 171 r171x0 from ok_r171x0) eq_r171x0), eq171, (by intro e; contradiction)⟩
theorem eq_r172x0 : matchesRows Rect1.table172 3 0 r172x0 = true := by decide +kernel
theorem eq172 : matchesRows Rect1.table172 Rect1.table172.total Rect1.table172.kept (entries a172) = true := by decide +kernel
theorem layer172 : Level 172 a172 Rect1.table172 :=
  ⟨(Matched.partOK (show Ready 172 r172x0 from ok_r172x0) eq_r172x0), eq172, (by intro e; contradiction)⟩
theorem eq_r173x0 : matchesRows Rect1.table173 2 0 r173x0 = true := by decide +kernel
theorem eq173 : matchesRows Rect1.table173 Rect1.table173.total Rect1.table173.kept (entries a173) = true := by decide +kernel
theorem layer173 : Level 173 a173 Rect1.table173 :=
  ⟨(Matched.partOK (show Ready 173 r173x0 from ok_r173x0) eq_r173x0), eq173, (by intro e; contradiction)⟩
theorem eq_r174x0 : matchesRows Rect1.table174 2 0 r174x0 = true := by decide +kernel
theorem eq174 : matchesRows Rect1.table174 Rect1.table174.total Rect1.table174.kept (entries a174) = true := by decide +kernel
theorem layer174 : Level 174 a174 Rect1.table174 :=
  ⟨(Matched.partOK (show Ready 174 r174x0 from ok_r174x0) eq_r174x0), eq174, (by intro e; contradiction)⟩
theorem eq_r175x0 : matchesRows Rect1.table175 2 0 r175x0 = true := by decide +kernel
theorem eq175 : matchesRows Rect1.table175 Rect1.table175.total Rect1.table175.kept (entries a175) = true := by decide +kernel
theorem layer175 : Level 175 a175 Rect1.table175 :=
  ⟨(Matched.partOK (show Ready 175 r175x0 from ok_r175x0) eq_r175x0), eq175, (by intro e; contradiction)⟩
theorem eq_r176x0 : matchesRows Rect1.table176 2 0 r176x0 = true := by decide +kernel
theorem eq176 : matchesRows Rect1.table176 Rect1.table176.total Rect1.table176.kept (entries a176) = true := by decide +kernel
theorem layer176 : Level 176 a176 Rect1.table176 :=
  ⟨(Matched.partOK (show Ready 176 r176x0 from ok_r176x0) eq_r176x0), eq176, (by intro e; contradiction)⟩
theorem eq_r177x0 : matchesRows Rect1.table177 2 0 r177x0 = true := by decide +kernel
theorem eq177 : matchesRows Rect1.table177 Rect1.table177.total Rect1.table177.kept (entries a177) = true := by decide +kernel
theorem layer177 : Level 177 a177 Rect1.table177 :=
  ⟨(Matched.partOK (show Ready 177 r177x0 from ok_r177x0) eq_r177x0), eq177, (by intro e; contradiction)⟩
theorem eq_r178x0 : matchesRows Rect1.table178 2 0 r178x0 = true := by decide +kernel
theorem eq178 : matchesRows Rect1.table178 Rect1.table178.total Rect1.table178.kept (entries a178) = true := by decide +kernel
theorem layer178 : Level 178 a178 Rect1.table178 :=
  ⟨(Matched.partOK (show Ready 178 r178x0 from ok_r178x0) eq_r178x0), eq178, (by intro e; contradiction)⟩
theorem eq_r179x0 : matchesRows Rect1.table179 2 0 r179x0 = true := by decide +kernel
theorem eq179 : matchesRows Rect1.table179 Rect1.table179.total Rect1.table179.kept (entries a179) = true := by decide +kernel
theorem layer179 : Level 179 a179 Rect1.table179 :=
  ⟨(Matched.partOK (show Ready 179 r179x0 from ok_r179x0) eq_r179x0), eq179, (by intro e; contradiction)⟩
theorem eq_r180x0 : matchesRows Rect1.table180 3 0 r180x0 = true := by decide +kernel
theorem eq180 : matchesRows Rect1.table180 Rect1.table180.total Rect1.table180.kept (entries a180) = true := by decide +kernel
theorem layer180 : Level 180 a180 Rect1.table180 :=
  ⟨(Matched.partOK (show Ready 180 r180x0 from ok_r180x0) eq_r180x0), eq180, (by intro e; contradiction)⟩
theorem eq_r181x0 : matchesRows Rect1.table181 2 0 r181x0 = true := by decide +kernel
theorem eq181 : matchesRows Rect1.table181 Rect1.table181.total Rect1.table181.kept (entries a181) = true := by decide +kernel
theorem layer181 : Level 181 a181 Rect1.table181 :=
  ⟨(Matched.partOK (show Ready 181 r181x0 from ok_r181x0) eq_r181x0), eq181, (by intro e; contradiction)⟩
theorem eq_r182x0 : matchesRows Rect1.table182 1 0 r182x0 = true := by decide +kernel
theorem eq182 : matchesRows Rect1.table182 Rect1.table182.total Rect1.table182.kept (entries a182) = true := by decide +kernel
theorem layer182 : Level 182 a182 Rect1.table182 :=
  ⟨(Matched.partOK (show Ready 182 r182x0 from ok_r182x0) eq_r182x0), eq182, (by intro e; contradiction)⟩
theorem eq_r183x0 : matchesRows Rect1.table183 1 0 r183x0 = true := by decide +kernel
theorem eq183 : matchesRows Rect1.table183 Rect1.table183.total Rect1.table183.kept (entries a183) = true := by decide +kernel
theorem layer183 : Level 183 a183 Rect1.table183 :=
  ⟨(Matched.partOK (show Ready 183 r183x0 from ok_r183x0) eq_r183x0), eq183, (by intro e; contradiction)⟩
theorem eq_r184x0 : matchesRows Rect1.table184 1 0 r184x0 = true := by decide +kernel
theorem eq184 : matchesRows Rect1.table184 Rect1.table184.total Rect1.table184.kept (entries a184) = true := by decide +kernel
theorem layer184 : Level 184 a184 Rect1.table184 :=
  ⟨(Matched.partOK (show Ready 184 r184x0 from ok_r184x0) eq_r184x0), eq184, (by intro e; contradiction)⟩
theorem eq_r185x0 : matchesRows Rect1.table185 1 0 r185x0 = true := by decide +kernel
theorem eq185 : matchesRows Rect1.table185 Rect1.table185.total Rect1.table185.kept (entries a185) = true := by decide +kernel
theorem layer185 : Level 185 a185 Rect1.table185 :=
  ⟨(Matched.partOK (show Ready 185 r185x0 from ok_r185x0) eq_r185x0), eq185, (by intro e; contradiction)⟩
theorem eq_r186x0 : matchesRows Rect1.table186 1 0 r186x0 = true := by decide +kernel
theorem eq186 : matchesRows Rect1.table186 Rect1.table186.total Rect1.table186.kept (entries a186) = true := by decide +kernel
theorem layer186 : Level 186 a186 Rect1.table186 :=
  ⟨(Matched.partOK (show Ready 186 r186x0 from ok_r186x0) eq_r186x0), eq186, (by intro e; contradiction)⟩
theorem eq_r187x0 : matchesRows Rect1.table187 1 0 r187x0 = true := by decide +kernel
theorem eq187 : matchesRows Rect1.table187 Rect1.table187.total Rect1.table187.kept (entries a187) = true := by decide +kernel
theorem layer187 : Level 187 a187 Rect1.table187 :=
  ⟨(Matched.partOK (show Ready 187 r187x0 from ok_r187x0) eq_r187x0), eq187, (by intro e; contradiction)⟩
theorem eq_r188x0 : matchesRows Rect1.table188 1 0 r188x0 = true := by decide +kernel
theorem eq188 : matchesRows Rect1.table188 Rect1.table188.total Rect1.table188.kept (entries a188) = true := by decide +kernel
theorem layer188 : Level 188 a188 Rect1.table188 :=
  ⟨(Matched.partOK (show Ready 188 r188x0 from ok_r188x0) eq_r188x0), eq188, (by intro e; contradiction)⟩
theorem eq_r189x0 : matchesRows Rect1.table189 1 0 r189x0 = true := by decide +kernel
theorem eq189 : matchesRows Rect1.table189 Rect1.table189.total Rect1.table189.kept (entries a189) = true := by decide +kernel
theorem layer189 : Level 189 a189 Rect1.table189 :=
  ⟨(Matched.partOK (show Ready 189 r189x0 from ok_r189x0) eq_r189x0), eq189, (by intro e; contradiction)⟩
theorem eq_r190x0 : matchesRows Rect1.table190 1 0 r190x0 = true := by decide +kernel
theorem eq190 : matchesRows Rect1.table190 Rect1.table190.total Rect1.table190.kept (entries a190) = true := by decide +kernel
theorem layer190 : Level 190 a190 Rect1.table190 :=
  ⟨(Matched.partOK (show Ready 190 r190x0 from ok_r190x0) eq_r190x0), eq190, (by intro e; contradiction)⟩
theorem eq_r191x0 : matchesRows Rect1.table191 1 0 r191x0 = true := by decide +kernel
theorem eq191 : matchesRows Rect1.table191 Rect1.table191.total Rect1.table191.kept (entries a191) = true := by decide +kernel
theorem layer191 : Level 191 a191 Rect1.table191 :=
  ⟨(Matched.partOK (show Ready 191 r191x0 from ok_r191x0) eq_r191x0), eq191, (by intro e; contradiction)⟩
theorem eq_r192x0 : matchesRows Rect1.table192 1 0 r192x0 = true := by decide +kernel
theorem eq192 : matchesRows Rect1.table192 Rect1.table192.total Rect1.table192.kept (entries a192) = true := by decide +kernel
theorem layer192 : Level 192 a192 Rect1.table192 :=
  ⟨(Matched.partOK (show Ready 192 r192x0 from ok_r192x0) eq_r192x0), eq192, (by intro e; contradiction)⟩
theorem eq_r193x0 : matchesRows Rect1.table193 1 0 r193x0 = true := by decide +kernel
theorem eq193 : matchesRows Rect1.table193 Rect1.table193.total Rect1.table193.kept (entries a193) = true := by decide +kernel
theorem layer193 : Level 193 a193 Rect1.table193 :=
  ⟨(Matched.partOK (show Ready 193 r193x0 from ok_r193x0) eq_r193x0), eq193, (by intro e; contradiction)⟩
theorem eq_r194x0 : matchesRows Rect1.table194 1 0 r194x0 = true := by decide +kernel
theorem eq194 : matchesRows Rect1.table194 Rect1.table194.total Rect1.table194.kept (entries a194) = true := by decide +kernel
theorem layer194 : Level 194 a194 Rect1.table194 :=
  ⟨(Matched.partOK (show Ready 194 r194x0 from ok_r194x0) eq_r194x0), eq194, (by intro e; contradiction)⟩
theorem eq_r195x0 : matchesRows Rect1.table195 1 0 r195x0 = true := by decide +kernel
theorem eq195 : matchesRows Rect1.table195 Rect1.table195.total Rect1.table195.kept (entries a195) = true := by decide +kernel
theorem layer195 : Level 195 a195 Rect1.table195 :=
  ⟨(Matched.partOK (show Ready 195 r195x0 from ok_r195x0) eq_r195x0), eq195, (by intro e; contradiction)⟩
theorem eq_r196x0 : matchesRows Rect1.table196 1 0 r196x0 = true := by decide +kernel
theorem eq196 : matchesRows Rect1.table196 Rect1.table196.total Rect1.table196.kept (entries a196) = true := by decide +kernel
theorem layer196 : Level 196 a196 Rect1.table196 :=
  ⟨(Matched.partOK (show Ready 196 r196x0 from ok_r196x0) eq_r196x0), eq196, (by intro e; contradiction)⟩
theorem eq_r197x0 : matchesRows Rect1.table197 1 0 r197x0 = true := by decide +kernel
theorem eq197 : matchesRows Rect1.table197 Rect1.table197.total Rect1.table197.kept (entries a197) = true := by decide +kernel
theorem layer197 : Level 197 a197 Rect1.table197 :=
  ⟨(Matched.partOK (show Ready 197 r197x0 from ok_r197x0) eq_r197x0), eq197, (by intro e; contradiction)⟩
theorem eq_r198x0 : matchesRows Rect1.table198 1 0 r198x0 = true := by decide +kernel
theorem eq198 : matchesRows Rect1.table198 Rect1.table198.total Rect1.table198.kept (entries a198) = true := by decide +kernel
theorem layer198 : Level 198 a198 Rect1.table198 :=
  ⟨(Matched.partOK (show Ready 198 r198x0 from ok_r198x0) eq_r198x0), eq198, (by intro e; contradiction)⟩
theorem eq_r199x0 : matchesRows Rect1.table199 1 0 r199x0 = true := by decide +kernel
theorem eq199 : matchesRows Rect1.table199 Rect1.table199.total Rect1.table199.kept (entries a199) = true := by decide +kernel
theorem layer199 : Level 199 a199 Rect1.table199 :=
  ⟨(Matched.partOK (show Ready 199 r199x0 from ok_r199x0) eq_r199x0), eq199, (by intro e; contradiction)⟩
theorem eq_r200x0 : matchesRows Rect1.table200 1 0 r200x0 = true := by decide +kernel
theorem eq200 : matchesRows Rect1.table200 Rect1.table200.total Rect1.table200.kept (entries a200) = true := by decide +kernel
theorem layer200 : Level 200 a200 Rect1.table200 :=
  ⟨(Matched.partOK (show Ready 200 r200x0 from ok_r200x0) eq_r200x0), eq200, (by intro e; contradiction)⟩
theorem eq_r201x0 : matchesRows Rect1.table201 1 0 r201x0 = true := by decide +kernel
theorem eq201 : matchesRows Rect1.table201 Rect1.table201.total Rect1.table201.kept (entries a201) = true := by decide +kernel
theorem layer201 : Level 201 a201 Rect1.table201 :=
  ⟨(Matched.partOK (show Ready 201 r201x0 from ok_r201x0) eq_r201x0), eq201, (by intro e; contradiction)⟩
theorem eq_r202x0 : matchesRows Rect1.table202 1 0 r202x0 = true := by decide +kernel
theorem eq202 : matchesRows Rect1.table202 Rect1.table202.total Rect1.table202.kept (entries a202) = true := by decide +kernel
theorem layer202 : Level 202 a202 Rect1.table202 :=
  ⟨(Matched.partOK (show Ready 202 r202x0 from ok_r202x0) eq_r202x0), eq202, (by intro e; contradiction)⟩
theorem eq_r203x0 : matchesRows Rect1.table203 1 0 r203x0 = true := by decide +kernel
theorem eq203 : matchesRows Rect1.table203 Rect1.table203.total Rect1.table203.kept (entries a203) = true := by decide +kernel
theorem layer203 : Level 203 a203 Rect1.table203 :=
  ⟨(Matched.partOK (show Ready 203 r203x0 from ok_r203x0) eq_r203x0), eq203, (by intro e; contradiction)⟩
theorem eq_r204x0 : matchesRows Rect1.table204 1 0 r204x0 = true := by decide +kernel
theorem eq204 : matchesRows Rect1.table204 Rect1.table204.total Rect1.table204.kept (entries a204) = true := by decide +kernel
theorem layer204 : Level 204 a204 Rect1.table204 :=
  ⟨(Matched.partOK (show Ready 204 r204x0 from ok_r204x0) eq_r204x0), eq204, (by intro e; contradiction)⟩
theorem eq_r205x0 : matchesRows Rect1.table205 1 0 r205x0 = true := by decide +kernel
theorem eq205 : matchesRows Rect1.table205 Rect1.table205.total Rect1.table205.kept (entries a205) = true := by decide +kernel
theorem layer205 : Level 205 a205 Rect1.table205 :=
  ⟨(Matched.partOK (show Ready 205 r205x0 from ok_r205x0) eq_r205x0), eq205, (by intro e; contradiction)⟩
theorem eq_r206x0 : matchesRows Rect1.table206 1 0 r206x0 = true := by decide +kernel
theorem eq206 : matchesRows Rect1.table206 Rect1.table206.total Rect1.table206.kept (entries a206) = true := by decide +kernel
theorem layer206 : Level 206 a206 Rect1.table206 :=
  ⟨(Matched.partOK (show Ready 206 r206x0 from ok_r206x0) eq_r206x0), eq206, (by intro e; contradiction)⟩
theorem eq_r207x0 : matchesRows Rect1.table207 1 0 r207x0 = true := by decide +kernel
theorem eq207 : matchesRows Rect1.table207 Rect1.table207.total Rect1.table207.kept (entries a207) = true := by decide +kernel
theorem layer207 : Level 207 a207 Rect1.table207 :=
  ⟨(Matched.partOK (show Ready 207 r207x0 from ok_r207x0) eq_r207x0), eq207, (by intro e; contradiction)⟩
theorem eq_r208x0 : matchesRows Rect1.table208 1 0 r208x0 = true := by decide +kernel
theorem eq208 : matchesRows Rect1.table208 Rect1.table208.total Rect1.table208.kept (entries a208) = true := by decide +kernel
theorem layer208 : Level 208 a208 Rect1.table208 :=
  ⟨(Matched.partOK (show Ready 208 r208x0 from ok_r208x0) eq_r208x0), eq208, (by intro e; contradiction)⟩
theorem eq_r209x0 : matchesRows Rect1.table209 1 0 r209x0 = true := by decide +kernel
theorem eq209 : matchesRows Rect1.table209 Rect1.table209.total Rect1.table209.kept (entries a209) = true := by decide +kernel
theorem layer209 : Level 209 a209 Rect1.table209 :=
  ⟨(Matched.partOK (show Ready 209 r209x0 from ok_r209x0) eq_r209x0), eq209, (by intro e; contradiction)⟩
theorem eq_r210x0 : matchesRows Rect1.table210 1 0 r210x0 = true := by decide +kernel
theorem eq210 : matchesRows Rect1.table210 Rect1.table210.total Rect1.table210.kept (entries a210) = true := by decide +kernel
theorem layer210 : Level 210 a210 Rect1.table210 :=
  ⟨(Matched.partOK (show Ready 210 r210x0 from ok_r210x0) eq_r210x0), eq210, (by intro e; contradiction)⟩
theorem eq_r211x0 : matchesRows Rect1.table211 1 0 r211x0 = true := by decide +kernel
theorem eq211 : matchesRows Rect1.table211 Rect1.table211.total Rect1.table211.kept (entries a211) = true := by decide +kernel
theorem layer211 : Level 211 a211 Rect1.table211 :=
  ⟨(Matched.partOK (show Ready 211 r211x0 from ok_r211x0) eq_r211x0), eq211, (by intro e; contradiction)⟩
theorem eq_r212x0 : matchesRows Rect1.table212 1 0 r212x0 = true := by decide +kernel
theorem eq212 : matchesRows Rect1.table212 Rect1.table212.total Rect1.table212.kept (entries a212) = true := by decide +kernel
theorem layer212 : Level 212 a212 Rect1.table212 :=
  ⟨(Matched.partOK (show Ready 212 r212x0 from ok_r212x0) eq_r212x0), eq212, (by intro e; contradiction)⟩
theorem eq_r213x0 : matchesRows Rect1.table213 1 0 r213x0 = true := by decide +kernel
theorem eq213 : matchesRows Rect1.table213 Rect1.table213.total Rect1.table213.kept (entries a213) = true := by decide +kernel
theorem layer213 : Level 213 a213 Rect1.table213 :=
  ⟨(Matched.partOK (show Ready 213 r213x0 from ok_r213x0) eq_r213x0), eq213, (by intro e; contradiction)⟩
theorem eq_r214x0 : matchesRows Rect1.table214 1 0 r214x0 = true := by decide +kernel
theorem eq214 : matchesRows Rect1.table214 Rect1.table214.total Rect1.table214.kept (entries a214) = true := by decide +kernel
theorem layer214 : Level 214 a214 Rect1.table214 :=
  ⟨(Matched.partOK (show Ready 214 r214x0 from ok_r214x0) eq_r214x0), eq214, (by intro e; contradiction)⟩
theorem eq_r215x0 : matchesRows Rect1.table215 1 0 r215x0 = true := by decide +kernel
theorem eq215 : matchesRows Rect1.table215 Rect1.table215.total Rect1.table215.kept (entries a215) = true := by decide +kernel
theorem layer215 : Level 215 a215 Rect1.table215 :=
  ⟨(Matched.partOK (show Ready 215 r215x0 from ok_r215x0) eq_r215x0), eq215, (by intro e; contradiction)⟩
theorem eq_r216x0 : matchesRows Rect1.table216 1 0 r216x0 = true := by decide +kernel
theorem eq216 : matchesRows Rect1.table216 Rect1.table216.total Rect1.table216.kept (entries a216) = true := by decide +kernel
theorem layer216 : Level 216 a216 Rect1.table216 :=
  ⟨(Matched.partOK (show Ready 216 r216x0 from ok_r216x0) eq_r216x0), eq216, (by intro e; contradiction)⟩
theorem eq_r217x0 : matchesRows Rect1.table217 1 0 r217x0 = true := by decide +kernel
theorem eq217 : matchesRows Rect1.table217 Rect1.table217.total Rect1.table217.kept (entries a217) = true := by decide +kernel
theorem layer217 : Level 217 a217 Rect1.table217 :=
  ⟨(Matched.partOK (show Ready 217 r217x0 from ok_r217x0) eq_r217x0), eq217, (by intro e; contradiction)⟩
theorem eq_r218x0 : matchesRows Rect1.table218 1 0 r218x0 = true := by decide +kernel
theorem eq218 : matchesRows Rect1.table218 Rect1.table218.total Rect1.table218.kept (entries a218) = true := by decide +kernel
theorem layer218 : Level 218 a218 Rect1.table218 :=
  ⟨(Matched.partOK (show Ready 218 r218x0 from ok_r218x0) eq_r218x0), eq218, (by intro e; contradiction)⟩
theorem eq_r219x0 : matchesRows Rect1.table219 1 0 r219x0 = true := by decide +kernel
theorem eq219 : matchesRows Rect1.table219 Rect1.table219.total Rect1.table219.kept (entries a219) = true := by decide +kernel
theorem layer219 : Level 219 a219 Rect1.table219 :=
  ⟨(Matched.partOK (show Ready 219 r219x0 from ok_r219x0) eq_r219x0), eq219, (by intro e; contradiction)⟩
theorem eq_r220x0 : matchesRows Rect1.table220 1 0 r220x0 = true := by decide +kernel
theorem eq220 : matchesRows Rect1.table220 Rect1.table220.total Rect1.table220.kept (entries a220) = true := by decide +kernel
theorem layer220 : Level 220 a220 Rect1.table220 :=
  ⟨(Matched.partOK (show Ready 220 r220x0 from ok_r220x0) eq_r220x0), eq220, (by intro e; contradiction)⟩
theorem eq_r221x0 : matchesRows Rect1.table221 1 0 r221x0 = true := by decide +kernel
theorem eq221 : matchesRows Rect1.table221 Rect1.table221.total Rect1.table221.kept (entries a221) = true := by decide +kernel
theorem layer221 : Level 221 a221 Rect1.table221 :=
  ⟨(Matched.partOK (show Ready 221 r221x0 from ok_r221x0) eq_r221x0), eq221, (by intro e; contradiction)⟩
theorem eq_r222x0 : matchesRows Rect1.table222 1 0 r222x0 = true := by decide +kernel
theorem eq222 : matchesRows Rect1.table222 Rect1.table222.total Rect1.table222.kept (entries a222) = true := by decide +kernel
theorem layer222 : Level 222 a222 Rect1.table222 :=
  ⟨(Matched.partOK (show Ready 222 r222x0 from ok_r222x0) eq_r222x0), eq222, (by intro e; contradiction)⟩
theorem eq_r223x0 : matchesRows Rect1.table223 1 0 r223x0 = true := by decide +kernel
theorem eq223 : matchesRows Rect1.table223 Rect1.table223.total Rect1.table223.kept (entries a223) = true := by decide +kernel
theorem layer223 : Level 223 a223 Rect1.table223 :=
  ⟨(Matched.partOK (show Ready 223 r223x0 from ok_r223x0) eq_r223x0), eq223, (by intro e; contradiction)⟩
theorem eq_r224x0 : matchesRows Rect1.table224 1 0 r224x0 = true := by decide +kernel
theorem eq224 : matchesRows Rect1.table224 Rect1.table224.total Rect1.table224.kept (entries a224) = true := by decide +kernel
theorem layer224 : Level 224 a224 Rect1.table224 :=
  ⟨(Matched.partOK (show Ready 224 r224x0 from ok_r224x0) eq_r224x0), eq224, (by intro e; contradiction)⟩
theorem eq_r225x0 : matchesRows Rect1.table225 1 0 r225x0 = true := by decide +kernel
theorem eq225 : matchesRows Rect1.table225 Rect1.table225.total Rect1.table225.kept (entries a225) = true := by decide +kernel
theorem layer225 : Level 225 a225 Rect1.table225 :=
  ⟨(Matched.partOK (show Ready 225 r225x0 from ok_r225x0) eq_r225x0), eq225, (by intro e; contradiction)⟩
theorem eq_r226x0 : matchesRows Rect1.table226 1 0 r226x0 = true := by decide +kernel
theorem eq226 : matchesRows Rect1.table226 Rect1.table226.total Rect1.table226.kept (entries a226) = true := by decide +kernel
theorem layer226 : Level 226 a226 Rect1.table226 :=
  ⟨(Matched.partOK (show Ready 226 r226x0 from ok_r226x0) eq_r226x0), eq226, (by intro e; contradiction)⟩
theorem eq_r227x0 : matchesRows Rect1.table227 1 0 r227x0 = true := by decide +kernel
theorem eq227 : matchesRows Rect1.table227 Rect1.table227.total Rect1.table227.kept (entries a227) = true := by decide +kernel
theorem layer227 : Level 227 a227 Rect1.table227 :=
  ⟨(Matched.partOK (show Ready 227 r227x0 from ok_r227x0) eq_r227x0), eq227, (by intro e; contradiction)⟩
theorem eq_r228x0 : matchesRows Rect1.table228 1 0 r228x0 = true := by decide +kernel
theorem eq228 : matchesRows Rect1.table228 Rect1.table228.total Rect1.table228.kept (entries a228) = true := by decide +kernel
theorem layer228 : Level 228 a228 Rect1.table228 :=
  ⟨(Matched.partOK (show Ready 228 r228x0 from ok_r228x0) eq_r228x0), eq228, (by intro e; contradiction)⟩
theorem eq_r229x0 : matchesRows Rect1.table229 1 0 r229x0 = true := by decide +kernel
theorem eq229 : matchesRows Rect1.table229 Rect1.table229.total Rect1.table229.kept (entries a229) = true := by decide +kernel
theorem layer229 : Level 229 a229 Rect1.table229 :=
  ⟨(Matched.partOK (show Ready 229 r229x0 from ok_r229x0) eq_r229x0), eq229, (by intro e; contradiction)⟩
theorem eq_r230x0 : matchesRows Rect1.table230 1 0 r230x0 = true := by decide +kernel
theorem eq230 : matchesRows Rect1.table230 Rect1.table230.total Rect1.table230.kept (entries a230) = true := by decide +kernel
theorem layer230 : Level 230 a230 Rect1.table230 :=
  ⟨(Matched.partOK (show Ready 230 r230x0 from ok_r230x0) eq_r230x0), eq230, (by intro e; contradiction)⟩
theorem eq_r231x0 : matchesRows Rect1.table231 1 0 r231x0 = true := by decide +kernel
theorem eq231 : matchesRows Rect1.table231 Rect1.table231.total Rect1.table231.kept (entries a231) = true := by decide +kernel
theorem layer231 : Level 231 a231 Rect1.table231 :=
  ⟨(Matched.partOK (show Ready 231 r231x0 from ok_r231x0) eq_r231x0), eq231, (by intro e; contradiction)⟩
theorem eq_r232x0 : matchesRows Rect1.table232 1 0 r232x0 = true := by decide +kernel
theorem eq232 : matchesRows Rect1.table232 Rect1.table232.total Rect1.table232.kept (entries a232) = true := by decide +kernel
theorem layer232 : Level 232 a232 Rect1.table232 :=
  ⟨(Matched.partOK (show Ready 232 r232x0 from ok_r232x0) eq_r232x0), eq232, (by intro e; contradiction)⟩
theorem eq_r233x0 : matchesRows Rect1.table233 1 0 r233x0 = true := by decide +kernel
theorem eq233 : matchesRows Rect1.table233 Rect1.table233.total Rect1.table233.kept (entries a233) = true := by decide +kernel
theorem layer233 : Level 233 a233 Rect1.table233 :=
  ⟨(Matched.partOK (show Ready 233 r233x0 from ok_r233x0) eq_r233x0), eq233, (by intro e; contradiction)⟩
theorem eq_r234x0 : matchesRows Rect1.table234 1 0 r234x0 = true := by decide +kernel
theorem eq234 : matchesRows Rect1.table234 Rect1.table234.total Rect1.table234.kept (entries a234) = true := by decide +kernel
theorem layer234 : Level 234 a234 Rect1.table234 :=
  ⟨(Matched.partOK (show Ready 234 r234x0 from ok_r234x0) eq_r234x0), eq234, (by intro e; contradiction)⟩
theorem eq_r235x0 : matchesRows Rect1.table235 1 0 r235x0 = true := by decide +kernel
theorem eq235 : matchesRows Rect1.table235 Rect1.table235.total Rect1.table235.kept (entries a235) = true := by decide +kernel
theorem layer235 : Level 235 a235 Rect1.table235 :=
  ⟨(Matched.partOK (show Ready 235 r235x0 from ok_r235x0) eq_r235x0), eq235, (by intro e; contradiction)⟩
theorem eq_r236x0 : matchesRows Rect1.table236 1 0 r236x0 = true := by decide +kernel
theorem eq236 : matchesRows Rect1.table236 Rect1.table236.total Rect1.table236.kept (entries a236) = true := by decide +kernel
theorem layer236 : Level 236 a236 Rect1.table236 :=
  ⟨(Matched.partOK (show Ready 236 r236x0 from ok_r236x0) eq_r236x0), eq236, (by intro e; contradiction)⟩
theorem eq_r237x0 : matchesRows Rect1.table237 1 0 r237x0 = true := by decide +kernel
theorem eq237 : matchesRows Rect1.table237 Rect1.table237.total Rect1.table237.kept (entries a237) = true := by decide +kernel
theorem layer237 : Level 237 a237 Rect1.table237 :=
  ⟨(Matched.partOK (show Ready 237 r237x0 from ok_r237x0) eq_r237x0), eq237, (by intro e; contradiction)⟩
theorem eq_r238x0 : matchesRows Rect1.table238 1 0 r238x0 = true := by decide +kernel
theorem eq238 : matchesRows Rect1.table238 Rect1.table238.total Rect1.table238.kept (entries a238) = true := by decide +kernel
theorem layer238 : Level 238 a238 Rect1.table238 :=
  ⟨(Matched.partOK (show Ready 238 r238x0 from ok_r238x0) eq_r238x0), eq238, (by intro e; contradiction)⟩
theorem eq_r239x0 : matchesRows Rect1.table239 1 0 r239x0 = true := by decide +kernel
theorem eq239 : matchesRows Rect1.table239 Rect1.table239.total Rect1.table239.kept (entries a239) = true := by decide +kernel
theorem layer239 : Level 239 a239 Rect1.table239 :=
  ⟨(Matched.partOK (show Ready 239 r239x0 from ok_r239x0) eq_r239x0), eq239, (by intro e; contradiction)⟩
theorem eq_r240x0 : matchesRows Rect1.table240 1 0 r240x0 = true := by decide +kernel
theorem eq240 : matchesRows Rect1.table240 Rect1.table240.total Rect1.table240.kept (entries a240) = true := by decide +kernel
theorem layer240 : Level 240 a240 Rect1.table240 :=
  ⟨(Matched.partOK (show Ready 240 r240x0 from ok_r240x0) eq_r240x0), eq240, (by intro e; contradiction)⟩
theorem eq_r241x0 : matchesRows Rect1.table241 1 0 r241x0 = true := by decide +kernel
theorem eq241 : matchesRows Rect1.table241 Rect1.table241.total Rect1.table241.kept (entries a241) = true := by decide +kernel
theorem layer241 : Level 241 a241 Rect1.table241 :=
  ⟨(Matched.partOK (show Ready 241 r241x0 from ok_r241x0) eq_r241x0), eq241, (by intro e; contradiction)⟩
theorem eq_r242x0 : matchesRows Rect1.table242 1 0 r242x0 = true := by decide +kernel
theorem eq242 : matchesRows Rect1.table242 Rect1.table242.total Rect1.table242.kept (entries a242) = true := by decide +kernel
theorem layer242 : Level 242 a242 Rect1.table242 :=
  ⟨(Matched.partOK (show Ready 242 r242x0 from ok_r242x0) eq_r242x0), eq242, (by intro e; contradiction)⟩
theorem eq_r243x0 : matchesRows Rect1.table243 1 0 r243x0 = true := by decide +kernel
theorem eq243 : matchesRows Rect1.table243 Rect1.table243.total Rect1.table243.kept (entries a243) = true := by decide +kernel
theorem layer243 : Level 243 a243 Rect1.table243 :=
  ⟨(Matched.partOK (show Ready 243 r243x0 from ok_r243x0) eq_r243x0), eq243, (by intro e; contradiction)⟩
theorem eq_r244x0 : matchesRows Rect1.table244 1 0 r244x0 = true := by decide +kernel
theorem eq244 : matchesRows Rect1.table244 Rect1.table244.total Rect1.table244.kept (entries a244) = true := by decide +kernel
theorem layer244 : Level 244 a244 Rect1.table244 :=
  ⟨(Matched.partOK (show Ready 244 r244x0 from ok_r244x0) eq_r244x0), eq244, (by intro e; contradiction)⟩
theorem eq_r245x0 : matchesRows Rect1.table245 1 0 r245x0 = true := by decide +kernel
theorem eq245 : matchesRows Rect1.table245 Rect1.table245.total Rect1.table245.kept (entries a245) = true := by decide +kernel
theorem layer245 : Level 245 a245 Rect1.table245 :=
  ⟨(Matched.partOK (show Ready 245 r245x0 from ok_r245x0) eq_r245x0), eq245, (by intro e; contradiction)⟩
theorem eq_r246x0 : matchesRows Rect1.table246 1 0 r246x0 = true := by decide +kernel
theorem eq246 : matchesRows Rect1.table246 Rect1.table246.total Rect1.table246.kept (entries a246) = true := by decide +kernel
theorem layer246 : Level 246 a246 Rect1.table246 :=
  ⟨(Matched.partOK (show Ready 246 r246x0 from ok_r246x0) eq_r246x0), eq246, (by intro e; contradiction)⟩
theorem eq_r247x0 : matchesRows Rect1.table247 1 0 r247x0 = true := by decide +kernel
theorem eq247 : matchesRows Rect1.table247 Rect1.table247.total Rect1.table247.kept (entries a247) = true := by decide +kernel
theorem layer247 : Level 247 a247 Rect1.table247 :=
  ⟨(Matched.partOK (show Ready 247 r247x0 from ok_r247x0) eq_r247x0), eq247, (by intro e; contradiction)⟩
theorem eq_r248x0 : matchesRows Rect1.table248 1 0 r248x0 = true := by decide +kernel
theorem eq248 : matchesRows Rect1.table248 Rect1.table248.total Rect1.table248.kept (entries a248) = true := by decide +kernel
theorem layer248 : Level 248 a248 Rect1.table248 :=
  ⟨(Matched.partOK (show Ready 248 r248x0 from ok_r248x0) eq_r248x0), eq248, (by intro e; contradiction)⟩
theorem eq_r249x0 : matchesRows Rect1.table249 1 0 r249x0 = true := by decide +kernel
theorem eq249 : matchesRows Rect1.table249 Rect1.table249.total Rect1.table249.kept (entries a249) = true := by decide +kernel
theorem layer249 : Level 249 a249 Rect1.table249 :=
  ⟨(Matched.partOK (show Ready 249 r249x0 from ok_r249x0) eq_r249x0), eq249, (by intro e; contradiction)⟩
theorem eq_r250x0 : matchesRows Rect1.table250 1 0 r250x0 = true := by decide +kernel
theorem eq250 : matchesRows Rect1.table250 Rect1.table250.total Rect1.table250.kept (entries a250) = true := by decide +kernel
theorem layer250 : Level 250 a250 Rect1.table250 :=
  ⟨(Matched.partOK (show Ready 250 r250x0 from ok_r250x0) eq_r250x0), eq250, (by intro e; contradiction)⟩
theorem eq_r251x0 : matchesRows Rect1.table251 1 0 r251x0 = true := by decide +kernel
theorem eq251 : matchesRows Rect1.table251 Rect1.table251.total Rect1.table251.kept (entries a251) = true := by decide +kernel
theorem layer251 : Level 251 a251 Rect1.table251 :=
  ⟨(Matched.partOK (show Ready 251 r251x0 from ok_r251x0) eq_r251x0), eq251, (by intro e; contradiction)⟩
theorem eq_r252x0 : matchesRows Rect1.table252 1 0 r252x0 = true := by decide +kernel
theorem eq252 : matchesRows Rect1.table252 Rect1.table252.total Rect1.table252.kept (entries a252) = true := by decide +kernel
theorem layer252 : Level 252 a252 Rect1.table252 :=
  ⟨(Matched.partOK (show Ready 252 r252x0 from ok_r252x0) eq_r252x0), eq252, (by intro e; contradiction)⟩
theorem eq_r253x0 : matchesRows Rect1.table253 1 0 r253x0 = true := by decide +kernel
theorem eq253 : matchesRows Rect1.table253 Rect1.table253.total Rect1.table253.kept (entries a253) = true := by decide +kernel
theorem layer253 : Level 253 a253 Rect1.table253 :=
  ⟨(Matched.partOK (show Ready 253 r253x0 from ok_r253x0) eq_r253x0), eq253, (by intro e; contradiction)⟩
theorem eq_r254x0 : matchesRows Rect1.table254 1 0 r254x0 = true := by decide +kernel
theorem eq254 : matchesRows Rect1.table254 Rect1.table254.total Rect1.table254.kept (entries a254) = true := by decide +kernel
theorem layer254 : Level 254 a254 Rect1.table254 :=
  ⟨(Matched.partOK (show Ready 254 r254x0 from ok_r254x0) eq_r254x0), eq254, (by intro e; contradiction)⟩
theorem eq_r255x0 : matchesRows Rect1.table255 1 0 r255x0 = true := by decide +kernel
theorem eq255 : matchesRows Rect1.table255 Rect1.table255.total Rect1.table255.kept (entries a255) = true := by decide +kernel
theorem layer255 : Level 255 a255 Rect1.table255 :=
  ⟨(Matched.partOK (show Ready 255 r255x0 from ok_r255x0) eq_r255x0), eq255, (by intro e; contradiction)⟩
theorem eq_r256x0 : matchesRows Rect1.table256 1 0 r256x0 = true := by decide +kernel
theorem eq256 : matchesRows Rect1.table256 Rect1.table256.total Rect1.table256.kept (entries a256) = true := by decide +kernel
theorem layer256 : Level 256 a256 Rect1.table256 :=
  ⟨(Matched.partOK (show Ready 256 r256x0 from ok_r256x0) eq_r256x0), eq256, (by intro e; contradiction)⟩
theorem eq_r257x0 : matchesRows Rect1.table257 1 0 r257x0 = true := by decide +kernel
theorem eq257 : matchesRows Rect1.table257 Rect1.table257.total Rect1.table257.kept (entries a257) = true := by decide +kernel
theorem layer257 : Level 257 a257 Rect1.table257 :=
  ⟨(Matched.partOK (show Ready 257 r257x0 from ok_r257x0) eq_r257x0), eq257, (by intro e; contradiction)⟩
theorem eq_r258x0 : matchesRows Rect1.table258 1 0 r258x0 = true := by decide +kernel
theorem eq258 : matchesRows Rect1.table258 Rect1.table258.total Rect1.table258.kept (entries a258) = true := by decide +kernel
theorem layer258 : Level 258 a258 Rect1.table258 :=
  ⟨(Matched.partOK (show Ready 258 r258x0 from ok_r258x0) eq_r258x0), eq258, (by intro e; contradiction)⟩
theorem eq259 : matchesRows Rect1.table259 Rect1.table259.total Rect1.table259.kept (entries a259) = true := by decide +kernel
theorem layer259 : Level 259 a259 Rect1.table259 :=
  ⟨Matched.empty, eq259, (by intro e; contradiction)⟩
theorem eq260 : matchesRows Rect1.table260 Rect1.table260.total Rect1.table260.kept (entries a260) = true := by decide +kernel
theorem layer260 : Level 260 a260 Rect1.table260 :=
  ⟨Matched.empty, eq260, (by intro e; contradiction)⟩
theorem eq261 : matchesRows Rect1.table261 Rect1.table261.total Rect1.table261.kept (entries a261) = true := by decide +kernel
theorem layer261 : Level 261 a261 Rect1.table261 :=
  ⟨Matched.empty, eq261, (by intro e; contradiction)⟩
theorem eq262 : matchesRows Rect1.table262 Rect1.table262.total Rect1.table262.kept (entries a262) = true := by decide +kernel
theorem layer262 : Level 262 a262 Rect1.table262 :=
  ⟨Matched.empty, eq262, (by intro e; contradiction)⟩
theorem eq263 : matchesRows Rect1.table263 Rect1.table263.total Rect1.table263.kept (entries a263) = true := by decide +kernel
theorem layer263 : Level 263 a263 Rect1.table263 :=
  ⟨Matched.empty, eq263, (by intro e; contradiction)⟩
theorem eq264 : matchesRows Rect1.table264 Rect1.table264.total Rect1.table264.kept (entries a264) = true := by decide +kernel
theorem layer264 : Level 264 a264 Rect1.table264 :=
  ⟨Matched.empty, eq264, (by intro e; contradiction)⟩
theorem eq265 : matchesRows Rect1.table265 Rect1.table265.total Rect1.table265.kept (entries a265) = true := by decide +kernel
theorem layer265 : Level 265 a265 Rect1.table265 :=
  ⟨Matched.empty, eq265, (by intro e; contradiction)⟩
theorem eq266 : matchesRows Rect1.table266 Rect1.table266.total Rect1.table266.kept (entries a266) = true := by decide +kernel
theorem layer266 : Level 266 a266 Rect1.table266 :=
  ⟨Matched.empty, eq266, (by intro e; contradiction)⟩
theorem eq267 : matchesRows Rect1.table267 Rect1.table267.total Rect1.table267.kept (entries a267) = true := by decide +kernel
theorem layer267 : Level 267 a267 Rect1.table267 :=
  ⟨Matched.empty, eq267, (by intro e; contradiction)⟩
theorem eq268 : matchesRows Rect1.table268 Rect1.table268.total Rect1.table268.kept (entries a268) = true := by decide +kernel
theorem layer268 : Level 268 a268 Rect1.table268 :=
  ⟨Matched.empty, eq268, (by intro e; contradiction)⟩
theorem eq269 : matchesRows Rect1.table269 Rect1.table269.total Rect1.table269.kept (entries a269) = true := by decide +kernel
theorem layer269 : Level 269 a269 Rect1.table269 :=
  ⟨Matched.empty, eq269, (by intro e; contradiction)⟩
theorem eq270 : matchesRows Rect1.table270 Rect1.table270.total Rect1.table270.kept (entries a270) = true := by decide +kernel
theorem layer270 : Level 270 a270 Rect1.table270 :=
  ⟨Matched.empty, eq270, (by intro e; contradiction)⟩
theorem eq271 : matchesRows Rect1.table271 Rect1.table271.total Rect1.table271.kept (entries a271) = true := by decide +kernel
theorem layer271 : Level 271 a271 Rect1.table271 :=
  ⟨Matched.empty, eq271, (by intro e; contradiction)⟩
theorem eq272 : matchesRows Rect1.table272 Rect1.table272.total Rect1.table272.kept (entries a272) = true := by decide +kernel
theorem layer272 : Level 272 a272 Rect1.table272 :=
  ⟨Matched.empty, eq272, (by intro e; contradiction)⟩
theorem eq273 : matchesRows Rect1.table273 Rect1.table273.total Rect1.table273.kept (entries a273) = true := by decide +kernel
theorem layer273 : Level 273 a273 Rect1.table273 :=
  ⟨Matched.empty, eq273, (by intro e; contradiction)⟩
theorem eq274 : matchesRows Rect1.table274 Rect1.table274.total Rect1.table274.kept (entries a274) = true := by decide +kernel
theorem layer274 : Level 274 a274 Rect1.table274 :=
  ⟨Matched.empty, eq274, (by intro e; contradiction)⟩
theorem eq275 : matchesRows Rect1.table275 Rect1.table275.total Rect1.table275.kept (entries a275) = true := by decide +kernel
theorem layer275 : Level 275 a275 Rect1.table275 :=
  ⟨Matched.empty, eq275, (by intro e; contradiction)⟩
theorem eq276 : matchesRows Rect1.table276 Rect1.table276.total Rect1.table276.kept (entries a276) = true := by decide +kernel
theorem layer276 : Level 276 a276 Rect1.table276 :=
  ⟨Matched.empty, eq276, (by intro e; contradiction)⟩
theorem eq277 : matchesRows Rect1.table277 Rect1.table277.total Rect1.table277.kept (entries a277) = true := by decide +kernel
theorem layer277 : Level 277 a277 Rect1.table277 :=
  ⟨Matched.empty, eq277, (by intro e; contradiction)⟩
theorem eq278 : matchesRows Rect1.table278 Rect1.table278.total Rect1.table278.kept (entries a278) = true := by decide +kernel
theorem layer278 : Level 278 a278 Rect1.table278 :=
  ⟨Matched.empty, eq278, (by intro e; contradiction)⟩
theorem eq279 : matchesRows Rect1.table279 Rect1.table279.total Rect1.table279.kept (entries a279) = true := by decide +kernel
theorem layer279 : Level 279 a279 Rect1.table279 :=
  ⟨Matched.empty, eq279, (by intro e; contradiction)⟩
theorem eq280 : matchesRows Rect1.table280 Rect1.table280.total Rect1.table280.kept (entries a280) = true := by decide +kernel
theorem layer280 : Level 280 a280 Rect1.table280 :=
  ⟨Matched.empty, eq280, (by intro e; contradiction)⟩
theorem eq281 : matchesRows Rect1.table281 Rect1.table281.total Rect1.table281.kept (entries a281) = true := by decide +kernel
theorem layer281 : Level 281 a281 Rect1.table281 :=
  ⟨Matched.empty, eq281, (by intro e; contradiction)⟩
theorem eq282 : matchesRows Rect1.table282 Rect1.table282.total Rect1.table282.kept (entries a282) = true := by decide +kernel
theorem layer282 : Level 282 a282 Rect1.table282 :=
  ⟨Matched.empty, eq282, (by intro e; contradiction)⟩
theorem eq283 : matchesRows Rect1.table283 Rect1.table283.total Rect1.table283.kept (entries a283) = true := by decide +kernel
theorem layer283 : Level 283 a283 Rect1.table283 :=
  ⟨Matched.empty, eq283, (by intro e; contradiction)⟩
theorem eq284 : matchesRows Rect1.table284 Rect1.table284.total Rect1.table284.kept (entries a284) = true := by decide +kernel
theorem layer284 : Level 284 a284 Rect1.table284 :=
  ⟨Matched.empty, eq284, (by intro e; contradiction)⟩
theorem eq285 : matchesRows Rect1.table285 Rect1.table285.total Rect1.table285.kept (entries a285) = true := by decide +kernel
theorem layer285 : Level 285 a285 Rect1.table285 :=
  ⟨Matched.empty, eq285, (by intro e; contradiction)⟩
theorem eq286 : matchesRows Rect1.table286 Rect1.table286.total Rect1.table286.kept (entries a286) = true := by decide +kernel
theorem layer286 : Level 286 a286 Rect1.table286 :=
  ⟨Matched.empty, eq286, (by intro e; contradiction)⟩
theorem eq287 : matchesRows Rect1.table287 Rect1.table287.total Rect1.table287.kept (entries a287) = true := by decide +kernel
theorem layer287 : Level 287 a287 Rect1.table287 :=
  ⟨Matched.empty, eq287, (by intro e; contradiction)⟩
theorem eq288 : matchesRows Rect1.table288 Rect1.table288.total Rect1.table288.kept (entries a288) = true := by decide +kernel
theorem layer288 : Level 288 a288 Rect1.table288 :=
  ⟨Matched.empty, eq288, (by intro e; contradiction)⟩
theorem eq289 : matchesRows Rect1.table289 Rect1.table289.total Rect1.table289.kept (entries a289) = true := by decide +kernel
theorem layer289 : Level 289 a289 Rect1.table289 :=
  ⟨Matched.empty, eq289, (by intro e; contradiction)⟩
theorem coherent : Aligned 0 allArrivals Rect1.tables :=
  (.more layer0 (.more layer1 (.more layer2 (.more layer3 (.more layer4 (.more layer5 (.more layer6 (.more layer7 (.more layer8 (.more layer9 (.more layer10 (.more layer11 (.more layer12 (.more layer13 (.more layer14 (.more layer15 (.more layer16 (.more layer17 (.more layer18 (.more layer19 (.more layer20 (.more layer21 (.more layer22 (.more layer23 (.more layer24 (.more layer25 (.more layer26 (.more layer27 (.more layer28 (.more layer29 (.more layer30 (.more layer31 (.more layer32 (.more layer33 (.more layer34 (.more layer35 (.more layer36 (.more layer37 (.more layer38 (.more layer39 (.more layer40 (.more layer41 (.more layer42 (.more layer43 (.more layer44 (.more layer45 (.more layer46 (.more layer47 (.more layer48 (.more layer49 (.more layer50 (.more layer51 (.more layer52 (.more layer53 (.more layer54 (.more layer55 (.more layer56 (.more layer57 (.more layer58 (.more layer59 (.more layer60 (.more layer61 (.more layer62 (.more layer63 (.more layer64 (.more layer65 (.more layer66 (.more layer67 (.more layer68 (.more layer69 (.more layer70 (.more layer71 (.more layer72 (.more layer73 (.more layer74 (.more layer75 (.more layer76 (.more layer77 (.more layer78 (.more layer79 (.more layer80 (.more layer81 (.more layer82 (.more layer83 (.more layer84 (.more layer85 (.more layer86 (.more layer87 (.more layer88 (.more layer89 (.more layer90 (.more layer91 (.more layer92 (.more layer93 (.more layer94 (.more layer95 (.more layer96 (.more layer97 (.more layer98 (.more layer99 (.more layer100 (.more layer101 (.more layer102 (.more layer103 (.more layer104 (.more layer105 (.more layer106 (.more layer107 (.more layer108 (.more layer109 (.more layer110 (.more layer111 (.more layer112 (.more layer113 (.more layer114 (.more layer115 (.more layer116 (.more layer117 (.more layer118 (.more layer119 (.more layer120 (.more layer121 (.more layer122 (.more layer123 (.more layer124 (.more layer125 (.more layer126 (.more layer127 (.more layer128 (.more layer129 (.more layer130 (.more layer131 (.more layer132 (.more layer133 (.more layer134 (.more layer135 (.more layer136 (.more layer137 (.more layer138 (.more layer139 (.more layer140 (.more layer141 (.more layer142 (.more layer143 (.more layer144 (.more layer145 (.more layer146 (.more layer147 (.more layer148 (.more layer149 (.more layer150 (.more layer151 (.more layer152 (.more layer153 (.more layer154 (.more layer155 (.more layer156 (.more layer157 (.more layer158 (.more layer159 (.more layer160 (.more layer161 (.more layer162 (.more layer163 (.more layer164 (.more layer165 (.more layer166 (.more layer167 (.more layer168 (.more layer169 (.more layer170 (.more layer171 (.more layer172 (.more layer173 (.more layer174 (.more layer175 (.more layer176 (.more layer177 (.more layer178 (.more layer179 (.more layer180 (.more layer181 (.more layer182 (.more layer183 (.more layer184 (.more layer185 (.more layer186 (.more layer187 (.more layer188 (.more layer189 (.more layer190 (.more layer191 (.more layer192 (.more layer193 (.more layer194 (.more layer195 (.more layer196 (.more layer197 (.more layer198 (.more layer199 (.more layer200 (.more layer201 (.more layer202 (.more layer203 (.more layer204 (.more layer205 (.more layer206 (.more layer207 (.more layer208 (.more layer209 (.more layer210 (.more layer211 (.more layer212 (.more layer213 (.more layer214 (.more layer215 (.more layer216 (.more layer217 (.more layer218 (.more layer219 (.more layer220 (.more layer221 (.more layer222 (.more layer223 (.more layer224 (.more layer225 (.more layer226 (.more layer227 (.more layer228 (.more layer229 (.more layer230 (.more layer231 (.more layer232 (.more layer233 (.more layer234 (.more layer235 (.more layer236 (.more layer237 (.more layer238 (.more layer239 (.more layer240 (.more layer241 (.more layer242 (.more layer243 (.more layer244 (.more layer245 (.more layer246 (.more layer247 (.more layer248 (.more layer249 (.more layer250 (.more layer251 (.more layer252 (.more layer253 (.more layer254 (.more layer255 (.more layer256 (.more layer257 (.more layer258 (.more layer259 (.more layer260 (.more layer261 (.more layer262 (.more layer263 (.more layer264 (.more layer265 (.more layer266 (.more layer267 (.more layer268 (.more layer269 (.more layer270 (.more layer271 (.more layer272 (.more layer273 (.more layer274 (.more layer275 (.more layer276 (.more layer277 (.more layer278 (.more layer279 (.more layer280 (.more layer281 (.more layer282 (.more layer283 (.more layer284 (.more layer285 (.more layer286 (.more layer287 (.more layer288 (.more layer289 .done))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
theorem verified : Valid :=
  ⟨levels.2.1,levels.2.2,rfl,rfl,rfl,rfl,hard_ok.1,hard_ok.2.1,
   hard_ok.2.2,coherent,Rect1.complete⟩
#print axioms verified
end Linked1
