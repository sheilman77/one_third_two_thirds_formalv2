module

public import NOTT.KProof.Paged.R09288.L96P8.Setup
public import NOTT.KProof.Paged.R09288.L96P8.Pages00000
public import NOTT.KProof.Paged.R09288.L96P8.Pages00001
public import NOTT.KProof.Paged.R09288.L96P8.Pages00002
public import NOTT.KProof.Paged.R09288.L96P8.Pages00003
public import NOTT.KProof.Paged.R09288.L96P8.Pages00004

@[expose] public section

namespace NOTTKernel.R09288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09288
namespace NOTTKernel.R09288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00000_1 (Sparse.join passB001P00000_2 passB001P00000_3)) (Sparse.join (Sparse.join passB001P00000_4 passB001P00000_5) (Sparse.join passB001P00000_6 passB001P00000_7))) (Sparse.join (Sparse.join (Sparse.join passB001P00000_8 passB001P00001_1) (Sparse.join passB001P00001_2 passB001P00001_3)) (Sparse.join (Sparse.join passB001P00001_4 passB001P00001_5) (Sparse.join passB001P00001_6 passB001P00001_7)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00001_8 passB001P00002_1) (Sparse.join passB001P00002_2 passB001P00002_3)) (Sparse.join (Sparse.join passB001P00002_4 passB001P00002_5) (Sparse.join passB001P00002_6 passB001P00002_7))) (Sparse.join (Sparse.join (Sparse.join passB001P00002_8 passB001P00003_1) (Sparse.join passB001P00003_2 passB001P00003_3)) (Sparse.join (Sparse.join passB001P00003_4 passB001P00003_5) (Sparse.join passB001P00003_6 passB001P00003_7))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00003_8 passB001P00004_1) (Sparse.join passB001P00004_2 passB001P00004_3)) (Sparse.join (Sparse.join passB001P00004_4 passB001P00004_5) (Sparse.join passB001P00004_6 passB001P00004_7))) (Sparse.join (Sparse.join (Sparse.join passB001P00004_8 passB001P00005_1) (Sparse.join passB001P00005_2 passB001P00005_3)) (Sparse.join (Sparse.join passB001P00005_4 passB001P00005_5) (Sparse.join passB001P00005_6 passB001P00005_7)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00005_8 passB001P00006_1) (Sparse.join passB001P00006_2 passB001P00006_3)) (Sparse.join (Sparse.join passB001P00006_4 passB001P00006_5) (Sparse.join passB001P00006_6 passB001P00006_7))) (Sparse.join (Sparse.join (Sparse.join passB001P00006_8 passB001P00007_1) (Sparse.join passB001P00007_2 passB001P00007_3)) (Sparse.join (Sparse.join passB001P00007_4 passB001P00007_5) (Sparse.join passB001P00007_6 passB001P00007_7)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00007_8 (Sparse.join passB001P00008_1 passB001P00008_2)) (Sparse.join (Sparse.join passB001P00008_3 passB001P00008_4) (Sparse.join passB001P00008_5 passB001P00008_6))) (Sparse.join (Sparse.join (Sparse.join passB001P00008_7 passB001P00008_8) (Sparse.join passB001P00009_1 passB001P00009_2)) (Sparse.join (Sparse.join passB001P00009_3 passB001P00009_4) (Sparse.join passB001P00009_5 passB001P00009_6)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00009_7 passB001P00009_8) (Sparse.join passB001P00010_1 passB001P00010_2)) (Sparse.join (Sparse.join passB001P00010_3 passB001P00010_4) (Sparse.join passB001P00010_5 passB001P00010_6))) (Sparse.join (Sparse.join (Sparse.join passB001P00010_7 passB001P00010_8) (Sparse.join passB001P00011_1 passB001P00011_2)) (Sparse.join (Sparse.join passB001P00011_3 passB001P00011_4) (Sparse.join passB001P00011_5 passB001P00011_6))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00011_7 passB001P00011_8) (Sparse.join passB001P00012_1 passB001P00012_2)) (Sparse.join (Sparse.join passB001P00012_3 passB001P00012_4) (Sparse.join passB001P00012_5 passB001P00012_6))) (Sparse.join (Sparse.join (Sparse.join passB001P00012_7 passB001P00012_8) (Sparse.join passB001P00013_1 passB001P00013_2)) (Sparse.join (Sparse.join passB001P00013_3 passB001P00013_4) (Sparse.join passB001P00013_5 passB001P00013_6)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00013_7 passB001P00013_8) (Sparse.join passB001P00014_1 passB001P00014_2)) (Sparse.join (Sparse.join passB001P00014_3 passB001P00014_4) (Sparse.join passB001P00014_5 passB001P00014_6))) (Sparse.join (Sparse.join (Sparse.join passB001P00014_7 passB001P00014_8) (Sparse.join passB001P00015_1 passB001P00015_2)) (Sparse.join (Sparse.join passB001P00015_3 passB001P00015_4) (Sparse.join passB001P00015_5 passB001P00015_6)))))))
end NOTTKernel.R09288
namespace NOTTKernel.R09288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09288
namespace NOTTKernel.R09288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09288
namespace NOTTKernel.R09288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 21 rootB005 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB005P00000_1 passB005P00000_2) (Sparse.join passB005P00000_3 passB005P00000_4)) (Sparse.join (Sparse.join passB005P00000_5 passB005P00000_6) (Sparse.join passB005P00000_7 (Sparse.join passB005P00000_8 passB005P00001_1)))) (Sparse.join (Sparse.join (Sparse.join passB005P00001_2 passB005P00001_3) (Sparse.join passB005P00001_4 passB005P00001_5)) (Sparse.join (Sparse.join passB005P00001_6 passB005P00001_7) (Sparse.join passB005P00001_8 (Sparse.join passB005P00002_1 passB005P00002_2))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB005P00002_3 passB005P00002_4) (Sparse.join passB005P00002_5 passB005P00002_6)) (Sparse.join (Sparse.join passB005P00002_7 passB005P00002_8) (Sparse.join passB005P00003_1 (Sparse.join passB005P00003_2 passB005P00003_3)))) (Sparse.join (Sparse.join (Sparse.join passB005P00003_4 passB005P00003_5) (Sparse.join passB005P00003_6 passB005P00003_7)) (Sparse.join (Sparse.join passB005P00003_8 passB005P00004_1) (Sparse.join passB005P00004_2 (Sparse.join passB005P00004_3 passB005P00004_4)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB005P00004_5 passB005P00004_6) (Sparse.join passB005P00004_7 passB005P00004_8)) (Sparse.join (Sparse.join passB005P00005_1 passB005P00005_2) (Sparse.join passB005P00005_3 (Sparse.join passB005P00005_4 passB005P00005_5)))) (Sparse.join (Sparse.join (Sparse.join passB005P00005_6 passB005P00005_7) (Sparse.join passB005P00005_8 passB005P00006_1)) (Sparse.join (Sparse.join passB005P00006_2 passB005P00006_3) (Sparse.join passB005P00006_4 (Sparse.join passB005P00006_5 passB005P00006_6))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB005P00006_7 passB005P00006_8) (Sparse.join passB005P00007_1 passB005P00007_2)) (Sparse.join (Sparse.join passB005P00007_3 passB005P00007_4) (Sparse.join passB005P00007_5 (Sparse.join passB005P00007_6 passB005P00007_7)))) (Sparse.join (Sparse.join (Sparse.join passB005P00007_8 passB005P00008_1) (Sparse.join passB005P00008_2 (Sparse.join passB005P00008_3 passB005P00008_4))) (Sparse.join (Sparse.join passB005P00008_5 passB005P00008_6) (Sparse.join passB005P00008_7 (Sparse.join passB005P00008_8 passB005P00009_1)))))))
end NOTTKernel.R09288
namespace NOTTKernel.R09288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09288
namespace NOTTKernel.R09288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09288
namespace NOTTKernel.R09288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 277 rootB018 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB018P00000_1 (Sparse.join passB018P00000_2 passB018P00000_3)) (Sparse.join (Sparse.join passB018P00000_4 passB018P00000_5) (Sparse.join passB018P00000_6 passB018P00000_7))) (Sparse.join (Sparse.join (Sparse.join passB018P00000_8 passB018P00001_1) (Sparse.join passB018P00001_2 passB018P00001_3)) (Sparse.join (Sparse.join passB018P00001_4 passB018P00001_5) (Sparse.join passB018P00001_6 passB018P00001_7)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB018P00001_8 passB018P00002_1) (Sparse.join passB018P00002_2 passB018P00002_3)) (Sparse.join (Sparse.join passB018P00002_4 passB018P00002_5) (Sparse.join passB018P00002_6 passB018P00002_7))) (Sparse.join (Sparse.join (Sparse.join passB018P00002_8 passB018P00003_1) (Sparse.join passB018P00003_2 passB018P00003_3)) (Sparse.join (Sparse.join passB018P00003_4 passB018P00003_5) (Sparse.join passB018P00003_6 passB018P00003_7))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB018P00003_8 (Sparse.join passB018P00004_1 passB018P00004_2)) (Sparse.join (Sparse.join passB018P00004_3 passB018P00004_4) (Sparse.join passB018P00004_5 passB018P00004_6))) (Sparse.join (Sparse.join (Sparse.join passB018P00004_7 passB018P00004_8) (Sparse.join passB018P00005_1 passB018P00005_2)) (Sparse.join (Sparse.join passB018P00005_3 passB018P00005_4) (Sparse.join passB018P00005_5 passB018P00005_6)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB018P00005_7 passB018P00005_8) (Sparse.join passB018P00006_1 passB018P00006_2)) (Sparse.join (Sparse.join passB018P00006_3 passB018P00006_4) (Sparse.join passB018P00006_5 passB018P00006_6))) (Sparse.join (Sparse.join (Sparse.join passB018P00006_7 passB018P00006_8) (Sparse.join passB018P00007_1 passB018P00007_2)) (Sparse.join (Sparse.join passB018P00007_3 passB018P00007_4) (Sparse.join passB018P00007_5 passB018P00007_6))))))
end NOTTKernel.R09288
namespace NOTTKernel.R09288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09288
namespace NOTTKernel.R09288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB005 passB006) (Sparse.both passB008 (Sparse.both passB018 passB019))))
end NOTTKernel.R09288
namespace NOTTKernel.R09288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,31,21],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09288
