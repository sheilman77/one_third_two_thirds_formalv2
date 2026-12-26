module

public import NOTT.KProof.Paged.R04021.L96P8.Setup
public import NOTT.KProof.Paged.R04021.L96P8.Pages00000
public import NOTT.KProof.Paged.R04021.L96P8.Pages00001
public import NOTT.KProof.Paged.R04021.L96P8.Pages00002
public import NOTT.KProof.Paged.R04021.L96P8.Pages00003
public import NOTT.KProof.Paged.R04021.L96P8.Pages00004
public import NOTT.KProof.Paged.R04021.L96P8.Pages00005
public import NOTT.KProof.Paged.R04021.L96P8.Pages00006
public import NOTT.KProof.Paged.R04021.L96P8.Pages00007
public import NOTT.KProof.Paged.R04021.L96P8.Pages00008

@[expose] public section

namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00000_1 passB000P00000_2) (Sparse.join passB000P00000_3 passB000P00000_4)) (Sparse.join (Sparse.join passB000P00000_5 passB000P00000_6) (Sparse.join passB000P00000_7 passB000P00000_8))) (Sparse.join (Sparse.join (Sparse.join passB000P00001_1 passB000P00001_2) (Sparse.join passB000P00001_3 passB000P00001_4)) (Sparse.join (Sparse.join passB000P00001_5 passB000P00001_6) (Sparse.join passB000P00001_7 passB000P00001_8)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00002_1 passB000P00002_2) (Sparse.join passB000P00002_3 passB000P00002_4)) (Sparse.join (Sparse.join passB000P00002_5 passB000P00002_6) (Sparse.join passB000P00002_7 passB000P00002_8))) (Sparse.join (Sparse.join (Sparse.join passB000P00003_1 passB000P00003_2) (Sparse.join passB000P00003_3 passB000P00003_4)) (Sparse.join (Sparse.join passB000P00003_5 passB000P00003_6) (Sparse.join passB000P00003_7 passB000P00003_8))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00004_1 passB000P00004_2) (Sparse.join passB000P00004_3 passB000P00004_4)) (Sparse.join (Sparse.join passB000P00004_5 passB000P00004_6) (Sparse.join passB000P00004_7 passB000P00004_8))) (Sparse.join (Sparse.join (Sparse.join passB000P00005_1 passB000P00005_2) (Sparse.join passB000P00005_3 passB000P00005_4)) (Sparse.join (Sparse.join passB000P00005_5 passB000P00005_6) (Sparse.join passB000P00005_7 passB000P00005_8)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00006_1 passB000P00006_2) (Sparse.join passB000P00006_3 passB000P00006_4)) (Sparse.join (Sparse.join passB000P00006_5 passB000P00006_6) (Sparse.join passB000P00006_7 passB000P00006_8))) (Sparse.join (Sparse.join (Sparse.join passB000P00007_1 passB000P00007_2) (Sparse.join passB000P00007_3 passB000P00007_4)) (Sparse.join (Sparse.join passB000P00007_5 passB000P00007_6) (Sparse.join passB000P00007_7 (Sparse.join passB000P00007_8 passB000P00008_1))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00008_2 passB000P00008_3) (Sparse.join passB000P00008_4 passB000P00008_5)) (Sparse.join (Sparse.join passB000P00008_6 passB000P00008_7) (Sparse.join passB000P00008_8 passB000P00009_1))) (Sparse.join (Sparse.join (Sparse.join passB000P00009_2 passB000P00009_3) (Sparse.join passB000P00009_4 passB000P00009_5)) (Sparse.join (Sparse.join passB000P00009_6 passB000P00009_7) (Sparse.join passB000P00009_8 passB000P00010_1)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00010_2 passB000P00010_3) (Sparse.join passB000P00010_4 passB000P00010_5)) (Sparse.join (Sparse.join passB000P00010_6 passB000P00010_7) (Sparse.join passB000P00010_8 passB000P00011_1))) (Sparse.join (Sparse.join (Sparse.join passB000P00011_2 passB000P00011_3) (Sparse.join passB000P00011_4 passB000P00011_5)) (Sparse.join (Sparse.join passB000P00011_6 passB000P00011_7) (Sparse.join passB000P00011_8 (Sparse.join passB000P00012_1 passB000P00012_2)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00012_3 passB000P00012_4) (Sparse.join passB000P00012_5 passB000P00012_6)) (Sparse.join (Sparse.join passB000P00012_7 passB000P00012_8) (Sparse.join passB000P00013_1 passB000P00013_2))) (Sparse.join (Sparse.join (Sparse.join passB000P00013_3 passB000P00013_4) (Sparse.join passB000P00013_5 passB000P00013_6)) (Sparse.join (Sparse.join passB000P00013_7 passB000P00013_8) (Sparse.join passB000P00014_1 passB000P00014_2)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00014_3 passB000P00014_4) (Sparse.join passB000P00014_5 passB000P00014_6)) (Sparse.join (Sparse.join passB000P00014_7 passB000P00014_8) (Sparse.join passB000P00015_1 passB000P00015_2))) (Sparse.join (Sparse.join (Sparse.join passB000P00015_3 passB000P00015_4) (Sparse.join passB000P00015_5 passB000P00015_6)) (Sparse.join (Sparse.join passB000P00015_7 passB000P00015_8) (Sparse.join passB000P00016_1 (Sparse.join passB000P00016_2 passB000P00016_3))))))))
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB001 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00000_1 passB001P00000_2) (Sparse.join passB001P00000_3 passB001P00000_4)) (Sparse.join (Sparse.join passB001P00000_5 passB001P00000_6) (Sparse.join passB001P00000_7 (Sparse.join passB001P00000_8 passB001P00001_1)))) (Sparse.join (Sparse.join (Sparse.join passB001P00001_2 passB001P00001_3) (Sparse.join passB001P00001_4 passB001P00001_5)) (Sparse.join (Sparse.join passB001P00001_6 passB001P00001_7) (Sparse.join passB001P00001_8 (Sparse.join passB001P00002_1 passB001P00002_2))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00002_3 passB001P00002_4) (Sparse.join passB001P00002_5 passB001P00002_6)) (Sparse.join (Sparse.join passB001P00002_7 passB001P00002_8) (Sparse.join passB001P00003_1 (Sparse.join passB001P00003_2 passB001P00003_3)))) (Sparse.join (Sparse.join (Sparse.join passB001P00003_4 passB001P00003_5) (Sparse.join passB001P00003_6 passB001P00003_7)) (Sparse.join (Sparse.join passB001P00003_8 passB001P00004_1) (Sparse.join passB001P00004_2 (Sparse.join passB001P00004_3 passB001P00004_4)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00004_5 passB001P00004_6) (Sparse.join passB001P00004_7 passB001P00004_8)) (Sparse.join (Sparse.join passB001P00005_1 passB001P00005_2) (Sparse.join passB001P00005_3 (Sparse.join passB001P00005_4 passB001P00005_5)))) (Sparse.join (Sparse.join (Sparse.join passB001P00005_6 passB001P00005_7) (Sparse.join passB001P00005_8 passB001P00006_1)) (Sparse.join (Sparse.join passB001P00006_2 passB001P00006_3) (Sparse.join passB001P00006_4 (Sparse.join passB001P00006_5 passB001P00006_6))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00006_7 passB001P00006_8) (Sparse.join passB001P00007_1 passB001P00007_2)) (Sparse.join (Sparse.join passB001P00007_3 passB001P00007_4) (Sparse.join passB001P00007_5 (Sparse.join passB001P00007_6 passB001P00007_7)))) (Sparse.join (Sparse.join (Sparse.join passB001P00007_8 passB001P00008_1) (Sparse.join passB001P00008_2 (Sparse.join passB001P00008_3 passB001P00008_4))) (Sparse.join (Sparse.join passB001P00008_5 passB001P00008_6) (Sparse.join passB001P00008_7 (Sparse.join passB001P00008_8 passB001P00009_1)))))))
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00000_1 (Sparse.join passB002P00000_2 passB002P00000_3)) (Sparse.join (Sparse.join passB002P00000_4 passB002P00000_5) (Sparse.join passB002P00000_6 passB002P00000_7))) (Sparse.join (Sparse.join passB002P00000_8 (Sparse.join passB002P00001_1 passB002P00001_2)) (Sparse.join (Sparse.join passB002P00001_3 passB002P00001_4) (Sparse.join passB002P00001_5 passB002P00001_6)))) (Sparse.join (Sparse.join (Sparse.join passB002P00001_7 (Sparse.join passB002P00001_8 passB002P00002_1)) (Sparse.join (Sparse.join passB002P00002_2 passB002P00002_3) (Sparse.join passB002P00002_4 passB002P00002_5))) (Sparse.join (Sparse.join passB002P00002_6 (Sparse.join passB002P00002_7 passB002P00002_8)) (Sparse.join (Sparse.join passB002P00003_1 passB002P00003_2) (Sparse.join passB002P00003_3 passB002P00003_4))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00003_5 (Sparse.join passB002P00003_6 passB002P00003_7)) (Sparse.join (Sparse.join passB002P00003_8 passB002P00004_1) (Sparse.join passB002P00004_2 passB002P00004_3))) (Sparse.join (Sparse.join passB002P00004_4 (Sparse.join passB002P00004_5 passB002P00004_6)) (Sparse.join (Sparse.join passB002P00004_7 passB002P00004_8) (Sparse.join passB002P00005_1 passB002P00005_2)))) (Sparse.join (Sparse.join (Sparse.join passB002P00005_3 (Sparse.join passB002P00005_4 passB002P00005_5)) (Sparse.join (Sparse.join passB002P00005_6 passB002P00005_7) (Sparse.join passB002P00005_8 passB002P00006_1))) (Sparse.join (Sparse.join passB002P00006_2 (Sparse.join passB002P00006_3 passB002P00006_4)) (Sparse.join (Sparse.join passB002P00006_5 passB002P00006_6) (Sparse.join passB002P00006_7 passB002P00006_8))))))
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 7 rootB003 (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB003P00000_1 (Sparse.join passB003P00000_2 passB003P00000_3)) (Sparse.join passB003P00000_4 (Sparse.join passB003P00000_5 passB003P00000_6))) (Sparse.join (Sparse.join passB003P00000_7 (Sparse.join passB003P00000_8 passB003P00001_1)) (Sparse.join (Sparse.join passB003P00001_2 passB003P00001_3) (Sparse.join passB003P00001_4 passB003P00001_5)))) (Sparse.join (Sparse.join (Sparse.join passB003P00001_6 (Sparse.join passB003P00001_7 passB003P00001_8)) (Sparse.join (Sparse.join passB003P00002_1 passB003P00002_2) (Sparse.join passB003P00002_3 passB003P00002_4))) (Sparse.join (Sparse.join passB003P00002_5 (Sparse.join passB003P00002_6 passB003P00002_7)) (Sparse.join (Sparse.join passB003P00002_8 passB003P00003_1) (Sparse.join passB003P00003_2 passB003P00003_3)))))
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 9 rootB004 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB004P00000_1 passB004P00000_2) (Sparse.join passB004P00000_3 (Sparse.join passB004P00000_4 passB004P00000_5))) (Sparse.join (Sparse.join passB004P00000_6 passB004P00000_7) (Sparse.join passB004P00000_8 (Sparse.join passB004P00001_1 passB004P00001_2)))) (Sparse.join (Sparse.join (Sparse.join passB004P00001_3 passB004P00001_4) (Sparse.join passB004P00001_5 (Sparse.join passB004P00001_6 passB004P00001_7))) (Sparse.join (Sparse.join passB004P00001_8 (Sparse.join passB004P00002_1 passB004P00002_2)) (Sparse.join passB004P00002_3 (Sparse.join passB004P00002_4 passB004P00002_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB004P00002_6 passB004P00002_7) (Sparse.join passB004P00002_8 (Sparse.join passB004P00003_1 passB004P00003_2))) (Sparse.join (Sparse.join passB004P00003_3 (Sparse.join passB004P00003_4 passB004P00003_5)) (Sparse.join passB004P00003_6 (Sparse.join passB004P00003_7 passB004P00003_8)))) (Sparse.join (Sparse.join (Sparse.join passB004P00004_1 passB004P00004_2) (Sparse.join passB004P00004_3 (Sparse.join passB004P00004_4 passB004P00004_5))) (Sparse.join (Sparse.join passB004P00004_6 (Sparse.join passB004P00004_7 passB004P00004_8)) (Sparse.join passB004P00005_1 (Sparse.join passB004P00005_2 passB004P00005_3))))))
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB005 (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB005P00000_1 passB005P00000_2) (Sparse.join passB005P00000_3 (Sparse.join passB005P00000_4 passB005P00000_5))) (Sparse.join (Sparse.join passB005P00000_6 passB005P00000_7) (Sparse.join passB005P00000_8 (Sparse.join passB005P00001_1 passB005P00001_2)))) (Sparse.join (Sparse.join (Sparse.join passB005P00001_3 passB005P00001_4) (Sparse.join passB005P00001_5 (Sparse.join passB005P00001_6 passB005P00001_7))) (Sparse.join (Sparse.join passB005P00001_8 passB005P00002_1) (Sparse.join passB005P00002_2 (Sparse.join passB005P00002_3 passB005P00002_4)))))
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 13 rootB006 (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB006P00000_1 passB006P00000_2) (Sparse.join passB006P00000_3 passB006P00000_4)) (Sparse.join (Sparse.join passB006P00000_5 passB006P00000_6) (Sparse.join passB006P00000_7 passB006P00000_8))) (Sparse.join (Sparse.join (Sparse.join passB006P00001_1 passB006P00001_2) (Sparse.join passB006P00001_3 passB006P00001_4)) (Sparse.join (Sparse.join passB006P00001_5 passB006P00001_6) (Sparse.join passB006P00001_7 passB006P00001_8))))
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 15 rootB007 (Sparse.join (Sparse.join (Sparse.join passB007P00000_1 passB007P00000_2) (Sparse.join passB007P00000_3 passB007P00000_4)) (Sparse.join (Sparse.join passB007P00000_5 passB007P00000_6) (Sparse.join passB007P00000_7 (Sparse.join passB007P00000_8 passB007P00001_1))))
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 23 rootB008 (Sparse.join (Sparse.join (Sparse.join passB008P00000_1 passB008P00000_2) (Sparse.join passB008P00000_3 passB008P00000_4)) (Sparse.join (Sparse.join passB008P00000_5 passB008P00000_6) (Sparse.join passB008P00000_7 (Sparse.join passB008P00000_8 passB008P00001_1))))
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 31 rootB009 (Sparse.join (Sparse.join passB009P00000_1 passB009P00000_2) (Sparse.join passB009P00000_3 passB009P00000_4))
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 34 rootB010 (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB010P00000_1 (Sparse.join passB010P00000_2 passB010P00000_3)) (Sparse.join passB010P00000_4 (Sparse.join passB010P00000_5 passB010P00000_6))) (Sparse.join (Sparse.join passB010P00000_7 (Sparse.join passB010P00000_8 passB010P00001_1)) (Sparse.join passB010P00001_2 (Sparse.join passB010P00001_3 passB010P00001_4)))) (Sparse.join (Sparse.join (Sparse.join passB010P00001_5 (Sparse.join passB010P00001_6 passB010P00001_7)) (Sparse.join passB010P00001_8 (Sparse.join passB010P00002_1 passB010P00002_2))) (Sparse.join (Sparse.join passB010P00002_3 (Sparse.join passB010P00002_4 passB010P00002_5)) (Sparse.join (Sparse.join passB010P00002_6 passB010P00002_7) (Sparse.join passB010P00002_8 passB010P00003_1)))))
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 35 rootB011 (Sparse.join (Sparse.join (Sparse.join passB011P00000_1 (Sparse.join passB011P00000_2 passB011P00000_3)) (Sparse.join (Sparse.join passB011P00000_4 passB011P00000_5) (Sparse.join passB011P00000_6 passB011P00000_7))) (Sparse.join (Sparse.join (Sparse.join passB011P00000_8 passB011P00001_1) (Sparse.join passB011P00001_2 passB011P00001_3)) (Sparse.join (Sparse.join passB011P00001_4 passB011P00001_5) (Sparse.join passB011P00001_6 passB011P00001_7))))
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 39 rootB012 (Sparse.join (Sparse.join passB012P00000_1 (Sparse.join passB012P00000_2 passB012P00000_3)) (Sparse.join (Sparse.join passB012P00000_4 passB012P00000_5) (Sparse.join passB012P00000_6 passB012P00000_7)))
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 43 rootB013 (Sparse.join (Sparse.join passB013P00000_1 passB013P00000_2) (Sparse.join passB013P00000_3 (Sparse.join passB013P00000_4 passB013P00000_5)))
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 47 rootB014 (Sparse.join passB014P00000_1 (Sparse.join passB014P00000_2 passB014P00000_3))
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 55 rootB015 (Sparse.join passB015P00000_1 (Sparse.join passB015P00000_2 passB015P00000_3))
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 95 rootB017 (Sparse.join passB017P00000_1 passB017P00000_2)
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 151 rootB019 (Sparse.join passB019P00000_1 passB019P00000_2)
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB022 : batchB022.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB004))) (Sparse.both (Sparse.both passB005 (Sparse.both passB006 passB007)) (Sparse.both passB008 (Sparse.both passB009 passB010)))) (Sparse.both (Sparse.both (Sparse.both passB011 passB012) (Sparse.both passB013 (Sparse.both passB014 passB015))) (Sparse.both (Sparse.both passB016 (Sparse.both passB017 passB018)) (Sparse.both passB019 (Sparse.both passB020 passB022)))))
end NOTTKernel.R04021
namespace NOTTKernel.R04021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,23,2],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04021
