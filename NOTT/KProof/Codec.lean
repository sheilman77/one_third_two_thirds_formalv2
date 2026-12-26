module

public import Std

@[expose] public section

/- Each positive difference between consecutive cursor positions is one digit.
   Encoded packets are just input data. Only a checked theorem can rule out a case. -/
namespace NOTTKernel
set_option autoImplicit false

def positions (base : Nat) : Nat → Nat → Nat → List Nat
  | 0, _, _ => []
  | n+1, prev, v =>
    let next := prev + v % base
    next :: positions base n next (v / base)

def steps (chunks : List (Nat × Nat × Nat × Nat)) : List Nat :=
  chunks.flatMap fun (base, len, prev, v) => positions base len prev v

example : steps [(8, 3, 0, 209), (4, 2, 6, 9)] = [1, 3, 6, 7, 9] := by decide +kernel
end NOTTKernel
