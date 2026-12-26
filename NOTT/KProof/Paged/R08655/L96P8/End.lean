module

public import NOTT.KProof.Paged.R08655.L96P8.Setup
public import NOTT.KProof.Paged.R08655.L96P8.Pages00000
public import NOTT.KProof.Paged.R08655.L96P8.Pages00001
public import NOTT.KProof.Paged.R08655.L96P8.Pages00002
public import NOTT.KProof.Paged.R08655.L96P8.Pages00003
public import NOTT.KProof.Paged.R08655.L96P8.Pages00004

@[expose] public section

namespace NOTTKernel.R08655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08655
namespace NOTTKernel.R08655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00000_1 passB001P00000_2) (Sparse.join passB001P00000_3 passB001P00000_4)) (Sparse.join (Sparse.join passB001P00000_5 passB001P00000_6) (Sparse.join passB001P00000_7 passB001P00000_8))) (Sparse.join (Sparse.join (Sparse.join passB001P00001_1 passB001P00001_2) (Sparse.join passB001P00001_3 passB001P00001_4)) (Sparse.join (Sparse.join passB001P00001_5 passB001P00001_6) (Sparse.join passB001P00001_7 passB001P00001_8)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00002_1 passB001P00002_2) (Sparse.join passB001P00002_3 passB001P00002_4)) (Sparse.join (Sparse.join passB001P00002_5 passB001P00002_6) (Sparse.join passB001P00002_7 passB001P00002_8))) (Sparse.join (Sparse.join (Sparse.join passB001P00003_1 passB001P00003_2) (Sparse.join passB001P00003_3 passB001P00003_4)) (Sparse.join (Sparse.join passB001P00003_5 passB001P00003_6) (Sparse.join passB001P00003_7 (Sparse.join passB001P00003_8 passB001P00004_1)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00004_2 passB001P00004_3) (Sparse.join passB001P00004_4 passB001P00004_5)) (Sparse.join (Sparse.join passB001P00004_6 passB001P00004_7) (Sparse.join passB001P00004_8 passB001P00005_1))) (Sparse.join (Sparse.join (Sparse.join passB001P00005_2 passB001P00005_3) (Sparse.join passB001P00005_4 passB001P00005_5)) (Sparse.join (Sparse.join passB001P00005_6 passB001P00005_7) (Sparse.join passB001P00005_8 (Sparse.join passB001P00006_1 passB001P00006_2))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00006_3 passB001P00006_4) (Sparse.join passB001P00006_5 passB001P00006_6)) (Sparse.join (Sparse.join passB001P00006_7 passB001P00006_8) (Sparse.join passB001P00007_1 passB001P00007_2))) (Sparse.join (Sparse.join (Sparse.join passB001P00007_3 passB001P00007_4) (Sparse.join passB001P00007_5 passB001P00007_6)) (Sparse.join (Sparse.join passB001P00007_7 passB001P00007_8) (Sparse.join passB001P00008_1 (Sparse.join passB001P00008_2 passB001P00008_3))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00008_4 passB001P00008_5) (Sparse.join passB001P00008_6 passB001P00008_7)) (Sparse.join (Sparse.join passB001P00008_8 passB001P00009_1) (Sparse.join passB001P00009_2 passB001P00009_3))) (Sparse.join (Sparse.join (Sparse.join passB001P00009_4 passB001P00009_5) (Sparse.join passB001P00009_6 passB001P00009_7)) (Sparse.join (Sparse.join passB001P00009_8 passB001P00010_1) (Sparse.join passB001P00010_2 (Sparse.join passB001P00010_3 passB001P00010_4))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00010_5 passB001P00010_6) (Sparse.join passB001P00010_7 passB001P00010_8)) (Sparse.join (Sparse.join passB001P00011_1 passB001P00011_2) (Sparse.join passB001P00011_3 passB001P00011_4))) (Sparse.join (Sparse.join (Sparse.join passB001P00011_5 passB001P00011_6) (Sparse.join passB001P00011_7 passB001P00011_8)) (Sparse.join (Sparse.join passB001P00012_1 passB001P00012_2) (Sparse.join passB001P00012_3 (Sparse.join passB001P00012_4 passB001P00012_5)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00012_6 passB001P00012_7) (Sparse.join passB001P00012_8 passB001P00013_1)) (Sparse.join (Sparse.join passB001P00013_2 passB001P00013_3) (Sparse.join passB001P00013_4 passB001P00013_5))) (Sparse.join (Sparse.join (Sparse.join passB001P00013_6 passB001P00013_7) (Sparse.join passB001P00013_8 passB001P00014_1)) (Sparse.join (Sparse.join passB001P00014_2 passB001P00014_3) (Sparse.join passB001P00014_4 (Sparse.join passB001P00014_5 passB001P00014_6))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00014_7 passB001P00014_8) (Sparse.join passB001P00015_1 passB001P00015_2)) (Sparse.join (Sparse.join passB001P00015_3 passB001P00015_4) (Sparse.join passB001P00015_5 passB001P00015_6))) (Sparse.join (Sparse.join (Sparse.join passB001P00015_7 passB001P00015_8) (Sparse.join passB001P00016_1 passB001P00016_2)) (Sparse.join (Sparse.join passB001P00016_3 passB001P00016_4) (Sparse.join passB001P00016_5 (Sparse.join passB001P00016_6 passB001P00016_7))))))))
end NOTTKernel.R08655
namespace NOTTKernel.R08655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 7 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R08655
namespace NOTTKernel.R08655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08655
namespace NOTTKernel.R08655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 21 rootB005 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB005P00000_1 passB005P00000_2) (Sparse.join passB005P00000_3 passB005P00000_4)) (Sparse.join (Sparse.join passB005P00000_5 passB005P00000_6) (Sparse.join passB005P00000_7 (Sparse.join passB005P00000_8 passB005P00001_1)))) (Sparse.join (Sparse.join (Sparse.join passB005P00001_2 passB005P00001_3) (Sparse.join passB005P00001_4 passB005P00001_5)) (Sparse.join (Sparse.join passB005P00001_6 passB005P00001_7) (Sparse.join passB005P00001_8 (Sparse.join passB005P00002_1 passB005P00002_2))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB005P00002_3 passB005P00002_4) (Sparse.join passB005P00002_5 passB005P00002_6)) (Sparse.join (Sparse.join passB005P00002_7 passB005P00002_8) (Sparse.join passB005P00003_1 (Sparse.join passB005P00003_2 passB005P00003_3)))) (Sparse.join (Sparse.join (Sparse.join passB005P00003_4 passB005P00003_5) (Sparse.join passB005P00003_6 (Sparse.join passB005P00003_7 passB005P00003_8))) (Sparse.join (Sparse.join passB005P00004_1 passB005P00004_2) (Sparse.join passB005P00004_3 (Sparse.join passB005P00004_4 passB005P00004_5)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB005P00004_6 passB005P00004_7) (Sparse.join passB005P00004_8 passB005P00005_1)) (Sparse.join (Sparse.join passB005P00005_2 passB005P00005_3) (Sparse.join passB005P00005_4 (Sparse.join passB005P00005_5 passB005P00005_6)))) (Sparse.join (Sparse.join (Sparse.join passB005P00005_7 passB005P00005_8) (Sparse.join passB005P00006_1 (Sparse.join passB005P00006_2 passB005P00006_3))) (Sparse.join (Sparse.join passB005P00006_4 passB005P00006_5) (Sparse.join passB005P00006_6 (Sparse.join passB005P00006_7 passB005P00006_8))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB005P00007_1 passB005P00007_2) (Sparse.join passB005P00007_3 passB005P00007_4)) (Sparse.join (Sparse.join passB005P00007_5 passB005P00007_6) (Sparse.join passB005P00007_7 (Sparse.join passB005P00007_8 passB005P00008_1)))) (Sparse.join (Sparse.join (Sparse.join passB005P00008_2 passB005P00008_3) (Sparse.join passB005P00008_4 (Sparse.join passB005P00008_5 passB005P00008_6))) (Sparse.join (Sparse.join passB005P00008_7 passB005P00008_8) (Sparse.join passB005P00009_1 (Sparse.join passB005P00009_2 passB005P00009_3)))))))
end NOTTKernel.R08655
namespace NOTTKernel.R08655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 23 rootB006 (Sparse.join passB006P00000_1 passB006P00000_2)
end NOTTKernel.R08655
namespace NOTTKernel.R08655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08655
namespace NOTTKernel.R08655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08655
namespace NOTTKernel.R08655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 149 rootB015 (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB015P00000_1 (Sparse.join passB015P00000_2 passB015P00000_3)) (Sparse.join (Sparse.join passB015P00000_4 passB015P00000_5) (Sparse.join passB015P00000_6 passB015P00000_7))) (Sparse.join (Sparse.join (Sparse.join passB015P00000_8 passB015P00001_1) (Sparse.join passB015P00001_2 passB015P00001_3)) (Sparse.join (Sparse.join passB015P00001_4 passB015P00001_5) (Sparse.join passB015P00001_6 passB015P00001_7)))) (Sparse.join (Sparse.join (Sparse.join passB015P00001_8 (Sparse.join passB015P00002_1 passB015P00002_2)) (Sparse.join (Sparse.join passB015P00002_3 passB015P00002_4) (Sparse.join passB015P00002_5 passB015P00002_6))) (Sparse.join (Sparse.join (Sparse.join passB015P00002_7 passB015P00002_8) (Sparse.join passB015P00003_1 passB015P00003_2)) (Sparse.join (Sparse.join passB015P00003_3 passB015P00003_4) (Sparse.join passB015P00003_5 passB015P00003_6)))))
end NOTTKernel.R08655
namespace NOTTKernel.R08655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08655
namespace NOTTKernel.R08655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB021 : batchB021.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 277 rootB021 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB021P00000_1 passB021P00000_2) (Sparse.join passB021P00000_3 passB021P00000_4)) (Sparse.join (Sparse.join passB021P00000_5 passB021P00000_6) (Sparse.join passB021P00000_7 (Sparse.join passB021P00000_8 passB021P00001_1)))) (Sparse.join (Sparse.join (Sparse.join passB021P00001_2 passB021P00001_3) (Sparse.join passB021P00001_4 passB021P00001_5)) (Sparse.join (Sparse.join passB021P00001_6 passB021P00001_7) (Sparse.join passB021P00001_8 (Sparse.join passB021P00002_1 passB021P00002_2))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB021P00002_3 passB021P00002_4) (Sparse.join passB021P00002_5 passB021P00002_6)) (Sparse.join (Sparse.join passB021P00002_7 passB021P00002_8) (Sparse.join passB021P00003_1 (Sparse.join passB021P00003_2 passB021P00003_3)))) (Sparse.join (Sparse.join (Sparse.join passB021P00003_4 passB021P00003_5) (Sparse.join passB021P00003_6 passB021P00003_7)) (Sparse.join (Sparse.join passB021P00003_8 passB021P00004_1) (Sparse.join passB021P00004_2 (Sparse.join passB021P00004_3 passB021P00004_4))))))
end NOTTKernel.R08655
namespace NOTTKernel.R08655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB022 : batchB022.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 279 rootB022 (Sparse.join passB022P00000_1 passB022P00000_2)
end NOTTKernel.R08655
namespace NOTTKernel.R08655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB023 : batchB023.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08655
namespace NOTTKernel.R08655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB027 : batchB027.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 405 rootB027 (Sparse.join passB027P00000_1 (Sparse.join passB027P00000_2 passB027P00000_3))
end NOTTKernel.R08655
namespace NOTTKernel.R08655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB028 : batchB028.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08655
namespace NOTTKernel.R08655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB005) (Sparse.both passB006 passB007))) (Sparse.both (Sparse.both (Sparse.both passB010 passB015) (Sparse.both passB016 passB021)) (Sparse.both (Sparse.both passB022 passB023) (Sparse.both passB027 passB028))))
end NOTTKernel.R08655
namespace NOTTKernel.R08655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,21,21],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08655
