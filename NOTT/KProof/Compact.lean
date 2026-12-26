module

public import NOTT.KProof.Chunks

@[expose] public section

namespace NOTTKernel.Sparse
set_option autoImplicit false

/- Checkpoints are suggestions. The kernel checks the decoded values against
   the execution, so no compressor or file format needs to be trusted. -/
def signed (x : Nat) : Int :=
  if x % 2 == 0 then .ofNat (x / 2) else .negSucc (x / 2)

def cells (base : Nat) : Nat → Nat → Cells
  | 0, _ => []
  | n+1, x =>
    let a := x / 2048
    let b := a / base
    (x % 2048, signed (a % base), signed (b % base)) :: cells base n (b / base)

def siblings : Nat → Nat → List Nat
  | 0, _ => []
  | n+1, x => x % 2048 :: siblings n (x / 2048)

def frame (fuel : Nat) (chunks : List (Nat × Nat × Nat)) (n bits : Nat) :
    Nat × Cells × List Nat :=
  (fuel, chunks.flatMap (fun (base,len,x) => cells base len x), siblings n bits)
end NOTTKernel.Sparse
