module

public import NOTT.KProof.Paged.R00933.L96P8.Setup
public import NOTT.KProof.Paged.R00933.L96P8.Pages00000
public import NOTT.KProof.Paged.R00933.L96P8.Pages00001
public import NOTT.KProof.Paged.R00933.L96P8.Pages00002
public import NOTT.KProof.Paged.R00933.L96P8.Pages00003
public import NOTT.KProof.Paged.R00933.L96P8.Pages00004
public import NOTT.KProof.Paged.R00933.L96P8.Pages00005
public import NOTT.KProof.Paged.R00933.L96P8.Pages00006
public import NOTT.KProof.Paged.R00933.L96P8.Pages00007
public import NOTT.KProof.Paged.R00933.L96P8.Pages00008

@[expose] public section

namespace NOTTKernel.R00933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00000_1 passB000P00000_2) (Sparse.join passB000P00000_3 passB000P00000_4)) (Sparse.join (Sparse.join passB000P00000_5 passB000P00000_6) (Sparse.join passB000P00000_7 passB000P00000_8))) (Sparse.join (Sparse.join (Sparse.join passB000P00001_1 passB000P00001_2) (Sparse.join passB000P00001_3 passB000P00001_4)) (Sparse.join (Sparse.join passB000P00001_5 passB000P00001_6) (Sparse.join passB000P00001_7 passB000P00001_8)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00002_1 passB000P00002_2) (Sparse.join passB000P00002_3 passB000P00002_4)) (Sparse.join (Sparse.join passB000P00002_5 passB000P00002_6) (Sparse.join passB000P00002_7 passB000P00002_8))) (Sparse.join (Sparse.join (Sparse.join passB000P00003_1 passB000P00003_2) (Sparse.join passB000P00003_3 passB000P00003_4)) (Sparse.join (Sparse.join passB000P00003_5 passB000P00003_6) (Sparse.join passB000P00003_7 (Sparse.join passB000P00003_8 passB000P00004_1)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00004_2 passB000P00004_3) (Sparse.join passB000P00004_4 passB000P00004_5)) (Sparse.join (Sparse.join passB000P00004_6 passB000P00004_7) (Sparse.join passB000P00004_8 passB000P00005_1))) (Sparse.join (Sparse.join (Sparse.join passB000P00005_2 passB000P00005_3) (Sparse.join passB000P00005_4 passB000P00005_5)) (Sparse.join (Sparse.join passB000P00005_6 passB000P00005_7) (Sparse.join passB000P00005_8 passB000P00006_1)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00006_2 passB000P00006_3) (Sparse.join passB000P00006_4 passB000P00006_5)) (Sparse.join (Sparse.join passB000P00006_6 passB000P00006_7) (Sparse.join passB000P00006_8 passB000P00007_1))) (Sparse.join (Sparse.join (Sparse.join passB000P00007_2 passB000P00007_3) (Sparse.join passB000P00007_4 passB000P00007_5)) (Sparse.join (Sparse.join passB000P00007_6 passB000P00007_7) (Sparse.join passB000P00007_8 (Sparse.join passB000P00008_1 passB000P00008_2))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00008_3 passB000P00008_4) (Sparse.join passB000P00008_5 passB000P00008_6)) (Sparse.join (Sparse.join passB000P00008_7 passB000P00008_8) (Sparse.join passB000P00009_1 passB000P00009_2))) (Sparse.join (Sparse.join (Sparse.join passB000P00009_3 passB000P00009_4) (Sparse.join passB000P00009_5 passB000P00009_6)) (Sparse.join (Sparse.join passB000P00009_7 passB000P00009_8) (Sparse.join passB000P00010_1 passB000P00010_2)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00010_3 passB000P00010_4) (Sparse.join passB000P00010_5 passB000P00010_6)) (Sparse.join (Sparse.join passB000P00010_7 passB000P00010_8) (Sparse.join passB000P00011_1 passB000P00011_2))) (Sparse.join (Sparse.join (Sparse.join passB000P00011_3 passB000P00011_4) (Sparse.join passB000P00011_5 passB000P00011_6)) (Sparse.join (Sparse.join passB000P00011_7 passB000P00011_8) (Sparse.join passB000P00012_1 (Sparse.join passB000P00012_2 passB000P00012_3)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00012_4 passB000P00012_5) (Sparse.join passB000P00012_6 passB000P00012_7)) (Sparse.join (Sparse.join passB000P00012_8 passB000P00013_1) (Sparse.join passB000P00013_2 passB000P00013_3))) (Sparse.join (Sparse.join (Sparse.join passB000P00013_4 passB000P00013_5) (Sparse.join passB000P00013_6 passB000P00013_7)) (Sparse.join (Sparse.join passB000P00013_8 passB000P00014_1) (Sparse.join passB000P00014_2 (Sparse.join passB000P00014_3 passB000P00014_4))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00014_5 passB000P00014_6) (Sparse.join passB000P00014_7 passB000P00014_8)) (Sparse.join (Sparse.join passB000P00015_1 passB000P00015_2) (Sparse.join passB000P00015_3 passB000P00015_4))) (Sparse.join (Sparse.join (Sparse.join passB000P00015_5 passB000P00015_6) (Sparse.join passB000P00015_7 passB000P00015_8)) (Sparse.join (Sparse.join passB000P00016_1 passB000P00016_2) (Sparse.join passB000P00016_3 (Sparse.join passB000P00016_4 passB000P00016_5))))))))
end NOTTKernel.R00933
namespace NOTTKernel.R00933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00000_1 passB001P00000_2) (Sparse.join passB001P00000_3 (Sparse.join passB001P00000_4 passB001P00000_5))) (Sparse.join (Sparse.join passB001P00000_6 (Sparse.join passB001P00000_7 passB001P00000_8)) (Sparse.join passB001P00001_1 (Sparse.join passB001P00001_2 passB001P00001_3)))) (Sparse.join (Sparse.join (Sparse.join passB001P00001_4 (Sparse.join passB001P00001_5 passB001P00001_6)) (Sparse.join passB001P00001_7 (Sparse.join passB001P00001_8 passB001P00002_1))) (Sparse.join (Sparse.join passB001P00002_2 (Sparse.join passB001P00002_3 passB001P00002_4)) (Sparse.join passB001P00002_5 (Sparse.join passB001P00002_6 passB001P00002_7)))))
end NOTTKernel.R00933
namespace NOTTKernel.R00933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB002 (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00000_1 passB002P00000_2) (Sparse.join passB002P00000_3 passB002P00000_4)) (Sparse.join (Sparse.join passB002P00000_5 passB002P00000_6) (Sparse.join passB002P00000_7 (Sparse.join passB002P00000_8 passB002P00001_1)))) (Sparse.join (Sparse.join (Sparse.join passB002P00001_2 passB002P00001_3) (Sparse.join passB002P00001_4 passB002P00001_5)) (Sparse.join (Sparse.join passB002P00001_6 passB002P00001_7) (Sparse.join passB002P00001_8 (Sparse.join passB002P00002_1 passB002P00002_2)))))
end NOTTKernel.R00933
namespace NOTTKernel.R00933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB003 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB003P00000_1 (Sparse.join passB003P00000_2 passB003P00000_3)) (Sparse.join passB003P00000_4 (Sparse.join passB003P00000_5 passB003P00000_6))) (Sparse.join (Sparse.join passB003P00000_7 (Sparse.join passB003P00000_8 passB003P00001_1)) (Sparse.join (Sparse.join passB003P00001_2 passB003P00001_3) (Sparse.join passB003P00001_4 passB003P00001_5)))) (Sparse.join (Sparse.join (Sparse.join passB003P00001_6 (Sparse.join passB003P00001_7 passB003P00001_8)) (Sparse.join (Sparse.join passB003P00002_1 passB003P00002_2) (Sparse.join passB003P00002_3 passB003P00002_4))) (Sparse.join (Sparse.join passB003P00002_5 (Sparse.join passB003P00002_6 passB003P00002_7)) (Sparse.join (Sparse.join passB003P00002_8 passB003P00003_1) (Sparse.join passB003P00003_2 passB003P00003_3))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB003P00003_4 (Sparse.join passB003P00003_5 passB003P00003_6)) (Sparse.join (Sparse.join passB003P00003_7 passB003P00003_8) (Sparse.join passB003P00004_1 passB003P00004_2))) (Sparse.join (Sparse.join passB003P00004_3 (Sparse.join passB003P00004_4 passB003P00004_5)) (Sparse.join (Sparse.join passB003P00004_6 passB003P00004_7) (Sparse.join passB003P00004_8 passB003P00005_1)))) (Sparse.join (Sparse.join (Sparse.join passB003P00005_2 (Sparse.join passB003P00005_3 passB003P00005_4)) (Sparse.join (Sparse.join passB003P00005_5 passB003P00005_6) (Sparse.join passB003P00005_7 passB003P00005_8))) (Sparse.join (Sparse.join passB003P00006_1 (Sparse.join passB003P00006_2 passB003P00006_3)) (Sparse.join (Sparse.join passB003P00006_4 passB003P00006_5) (Sparse.join passB003P00006_6 passB003P00006_7)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB003P00006_8 (Sparse.join passB003P00007_1 passB003P00007_2)) (Sparse.join (Sparse.join passB003P00007_3 passB003P00007_4) (Sparse.join passB003P00007_5 passB003P00007_6))) (Sparse.join (Sparse.join passB003P00007_7 (Sparse.join passB003P00007_8 passB003P00008_1)) (Sparse.join (Sparse.join passB003P00008_2 passB003P00008_3) (Sparse.join passB003P00008_4 passB003P00008_5)))) (Sparse.join (Sparse.join (Sparse.join passB003P00008_6 (Sparse.join passB003P00008_7 passB003P00008_8)) (Sparse.join (Sparse.join passB003P00009_1 passB003P00009_2) (Sparse.join passB003P00009_3 passB003P00009_4))) (Sparse.join (Sparse.join passB003P00009_5 (Sparse.join passB003P00009_6 passB003P00009_7)) (Sparse.join (Sparse.join passB003P00009_8 passB003P00010_1) (Sparse.join passB003P00010_2 passB003P00010_3))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB003P00010_4 (Sparse.join passB003P00010_5 passB003P00010_6)) (Sparse.join (Sparse.join passB003P00010_7 passB003P00010_8) (Sparse.join passB003P00011_1 passB003P00011_2))) (Sparse.join (Sparse.join passB003P00011_3 (Sparse.join passB003P00011_4 passB003P00011_5)) (Sparse.join (Sparse.join passB003P00011_6 passB003P00011_7) (Sparse.join passB003P00011_8 passB003P00012_1)))) (Sparse.join (Sparse.join (Sparse.join passB003P00012_2 (Sparse.join passB003P00012_3 passB003P00012_4)) (Sparse.join (Sparse.join passB003P00012_5 passB003P00012_6) (Sparse.join passB003P00012_7 passB003P00012_8))) (Sparse.join (Sparse.join passB003P00013_1 (Sparse.join passB003P00013_2 passB003P00013_3)) (Sparse.join (Sparse.join passB003P00013_4 passB003P00013_5) (Sparse.join passB003P00013_6 passB003P00013_7)))))))
end NOTTKernel.R00933
namespace NOTTKernel.R00933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 7 rootB004 (Sparse.join (Sparse.join (Sparse.join passB004P00000_1 (Sparse.join passB004P00000_2 passB004P00000_3)) (Sparse.join (Sparse.join passB004P00000_4 passB004P00000_5) (Sparse.join passB004P00000_6 passB004P00000_7))) (Sparse.join (Sparse.join (Sparse.join passB004P00000_8 passB004P00001_1) (Sparse.join passB004P00001_2 passB004P00001_3)) (Sparse.join (Sparse.join passB004P00001_4 passB004P00001_5) (Sparse.join passB004P00001_6 passB004P00001_7))))
end NOTTKernel.R00933
namespace NOTTKernel.R00933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 9 rootB005 (Sparse.join (Sparse.join (Sparse.join passB005P00000_1 (Sparse.join passB005P00000_2 passB005P00000_3)) (Sparse.join (Sparse.join passB005P00000_4 passB005P00000_5) (Sparse.join passB005P00000_6 passB005P00000_7))) (Sparse.join (Sparse.join passB005P00000_8 (Sparse.join passB005P00001_1 passB005P00001_2)) (Sparse.join (Sparse.join passB005P00001_3 passB005P00001_4) (Sparse.join passB005P00001_5 passB005P00001_6))))
end NOTTKernel.R00933
namespace NOTTKernel.R00933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB006 (Sparse.join passB006P00000_1 (Sparse.join passB006P00000_2 passB006P00000_3))
end NOTTKernel.R00933
namespace NOTTKernel.R00933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 13 rootB007 (Sparse.join (Sparse.join (Sparse.join passB007P00000_1 passB007P00000_2) (Sparse.join passB007P00000_3 (Sparse.join passB007P00000_4 passB007P00000_5))) (Sparse.join (Sparse.join passB007P00000_6 passB007P00000_7) (Sparse.join passB007P00000_8 (Sparse.join passB007P00001_1 passB007P00001_2))))
end NOTTKernel.R00933
namespace NOTTKernel.R00933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 15 rootB008 (Sparse.join passB008P00000_1 passB008P00000_2)
end NOTTKernel.R00933
namespace NOTTKernel.R00933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 23 rootB009 (Sparse.join (Sparse.join (Sparse.join passB009P00000_1 passB009P00000_2) (Sparse.join passB009P00000_3 passB009P00000_4)) (Sparse.join (Sparse.join passB009P00000_5 passB009P00000_6) (Sparse.join passB009P00000_7 passB009P00000_8)))
end NOTTKernel.R00933
namespace NOTTKernel.R00933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00933
namespace NOTTKernel.R00933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00933
namespace NOTTKernel.R00933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 133 rootB019 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB019P00000_1 passB019P00000_2) (Sparse.join passB019P00000_3 passB019P00000_4)) (Sparse.join (Sparse.join passB019P00000_5 passB019P00000_6) (Sparse.join passB019P00000_7 passB019P00000_8))) (Sparse.join (Sparse.join (Sparse.join passB019P00001_1 passB019P00001_2) (Sparse.join passB019P00001_3 passB019P00001_4)) (Sparse.join (Sparse.join passB019P00001_5 passB019P00001_6) (Sparse.join passB019P00001_7 (Sparse.join passB019P00001_8 passB019P00002_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB019P00002_2 passB019P00002_3) (Sparse.join passB019P00002_4 passB019P00002_5)) (Sparse.join (Sparse.join passB019P00002_6 passB019P00002_7) (Sparse.join passB019P00002_8 passB019P00003_1))) (Sparse.join (Sparse.join (Sparse.join passB019P00003_2 passB019P00003_3) (Sparse.join passB019P00003_4 passB019P00003_5)) (Sparse.join (Sparse.join passB019P00003_6 passB019P00003_7) (Sparse.join passB019P00003_8 (Sparse.join passB019P00004_1 passB019P00004_2)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB019P00004_3 passB019P00004_4) (Sparse.join passB019P00004_5 passB019P00004_6)) (Sparse.join (Sparse.join passB019P00004_7 passB019P00004_8) (Sparse.join passB019P00005_1 passB019P00005_2))) (Sparse.join (Sparse.join (Sparse.join passB019P00005_3 passB019P00005_4) (Sparse.join passB019P00005_5 passB019P00005_6)) (Sparse.join (Sparse.join passB019P00005_7 passB019P00005_8) (Sparse.join passB019P00006_1 (Sparse.join passB019P00006_2 passB019P00006_3))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB019P00006_4 passB019P00006_5) (Sparse.join passB019P00006_6 passB019P00006_7)) (Sparse.join (Sparse.join passB019P00006_8 passB019P00007_1) (Sparse.join passB019P00007_2 passB019P00007_3))) (Sparse.join (Sparse.join (Sparse.join passB019P00007_4 passB019P00007_5) (Sparse.join passB019P00007_6 passB019P00007_7)) (Sparse.join (Sparse.join passB019P00007_8 passB019P00008_1) (Sparse.join passB019P00008_2 (Sparse.join passB019P00008_3 passB019P00008_4))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB019P00008_5 passB019P00008_6) (Sparse.join passB019P00008_7 passB019P00008_8)) (Sparse.join (Sparse.join passB019P00009_1 passB019P00009_2) (Sparse.join passB019P00009_3 passB019P00009_4))) (Sparse.join (Sparse.join (Sparse.join passB019P00009_5 passB019P00009_6) (Sparse.join passB019P00009_7 passB019P00009_8)) (Sparse.join (Sparse.join passB019P00010_1 passB019P00010_2) (Sparse.join passB019P00010_3 (Sparse.join passB019P00010_4 passB019P00010_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB019P00010_6 passB019P00010_7) (Sparse.join passB019P00010_8 passB019P00011_1)) (Sparse.join (Sparse.join passB019P00011_2 passB019P00011_3) (Sparse.join passB019P00011_4 passB019P00011_5))) (Sparse.join (Sparse.join (Sparse.join passB019P00011_6 passB019P00011_7) (Sparse.join passB019P00011_8 passB019P00012_1)) (Sparse.join (Sparse.join passB019P00012_2 passB019P00012_3) (Sparse.join passB019P00012_4 (Sparse.join passB019P00012_5 passB019P00012_6)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB019P00012_7 passB019P00012_8) (Sparse.join passB019P00013_1 passB019P00013_2)) (Sparse.join (Sparse.join passB019P00013_3 passB019P00013_4) (Sparse.join passB019P00013_5 passB019P00013_6))) (Sparse.join (Sparse.join (Sparse.join passB019P00013_7 passB019P00013_8) (Sparse.join passB019P00014_1 passB019P00014_2)) (Sparse.join (Sparse.join passB019P00014_3 passB019P00014_4) (Sparse.join passB019P00014_5 (Sparse.join passB019P00014_6 passB019P00014_7))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB019P00014_8 passB019P00015_1) (Sparse.join passB019P00015_2 passB019P00015_3)) (Sparse.join (Sparse.join passB019P00015_4 passB019P00015_5) (Sparse.join passB019P00015_6 (Sparse.join passB019P00015_7 passB019P00015_8)))) (Sparse.join (Sparse.join (Sparse.join passB019P00016_1 passB019P00016_2) (Sparse.join passB019P00016_3 passB019P00016_4)) (Sparse.join (Sparse.join passB019P00016_5 passB019P00016_6) (Sparse.join passB019P00016_7 (Sparse.join passB019P00016_8 passB019P00017_1))))))))
end NOTTKernel.R00933
namespace NOTTKernel.R00933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 135 rootB020 (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB020P00000_1 passB020P00000_2) (Sparse.join passB020P00000_3 (Sparse.join passB020P00000_4 passB020P00000_5))) (Sparse.join (Sparse.join passB020P00000_6 passB020P00000_7) (Sparse.join passB020P00000_8 (Sparse.join passB020P00001_1 passB020P00001_2)))) (Sparse.join (Sparse.join (Sparse.join passB020P00001_3 passB020P00001_4) (Sparse.join passB020P00001_5 (Sparse.join passB020P00001_6 passB020P00001_7))) (Sparse.join (Sparse.join passB020P00001_8 (Sparse.join passB020P00002_1 passB020P00002_2)) (Sparse.join passB020P00002_3 (Sparse.join passB020P00002_4 passB020P00002_5)))))
end NOTTKernel.R00933
namespace NOTTKernel.R00933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB021 : batchB021.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 141 rootB021 (Sparse.join (Sparse.join passB021P00000_1 (Sparse.join passB021P00000_2 passB021P00000_3)) (Sparse.join (Sparse.join passB021P00000_4 passB021P00000_5) (Sparse.join passB021P00000_6 passB021P00000_7)))
end NOTTKernel.R00933
namespace NOTTKernel.R00933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB022 : batchB022.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00933
namespace NOTTKernel.R00933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB023 : batchB023.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 151 rootB023 (Sparse.join (Sparse.join (Sparse.join passB023P00000_1 (Sparse.join passB023P00000_2 passB023P00000_3)) (Sparse.join passB023P00000_4 (Sparse.join passB023P00000_5 passB023P00000_6))) (Sparse.join (Sparse.join passB023P00000_7 (Sparse.join passB023P00000_8 passB023P00001_1)) (Sparse.join passB023P00001_2 (Sparse.join passB023P00001_3 passB023P00001_4))))
end NOTTKernel.R00933
namespace NOTTKernel.R00933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB024 : batchB024.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00933
namespace NOTTKernel.R00933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB005) (Sparse.both passB006 (Sparse.both passB007 passB008)))) (Sparse.both (Sparse.both (Sparse.both passB009 passB010) (Sparse.both passB014 passB019)) (Sparse.both (Sparse.both passB020 passB021) (Sparse.both passB022 (Sparse.both passB023 passB024)))))
end NOTTKernel.R00933
namespace NOTTKernel.R00933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,5],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00933
