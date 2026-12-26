module

public import NOTT.KProof.Cover.C022

@[expose] public section

namespace NOTTKernel
open Insertion.Tree
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

theorem ordered : target = keysB01097 := finishCoverage coverB01097
#print axioms ordered
end NOTTKernel
