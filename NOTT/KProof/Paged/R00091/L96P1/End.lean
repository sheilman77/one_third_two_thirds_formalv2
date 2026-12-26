module

public import NOTT.KProof.Paged.R00091.L96P1.Setup
public import NOTT.KProof.Paged.R00091.L96P1.Pages00000
public import NOTT.KProof.Paged.R00091.L96P1.Pages00001

@[expose] public section

namespace NOTTKernel.R00091
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join (Sparse.join (Sparse.join passB000P00000_1 (Sparse.join passB000P00000_2 passB000P00000_3)) (Sparse.join passB000P00000_4 (Sparse.join passB000P00000_5 passB000P00000_6))) (Sparse.join (Sparse.join passB000P00000_7 (Sparse.join passB000P00000_8 passB000P00001_1)) (Sparse.join passB000P00001_2 (Sparse.join passB000P00001_3 passB000P00001_4))))
end NOTTKernel.R00091
namespace NOTTKernel.R00091
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00091
namespace NOTTKernel.R00091
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R00091
namespace NOTTKernel.R00091
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,0,2],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00091
