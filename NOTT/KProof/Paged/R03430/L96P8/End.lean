module

public import NOTT.KProof.Paged.R03430.L96P8.Setup
public import NOTT.KProof.Paged.R03430.L96P8.Pages00000
public import NOTT.KProof.Paged.R03430.L96P8.Pages00001
public import NOTT.KProof.Paged.R03430.L96P8.Pages00002
public import NOTT.KProof.Paged.R03430.L96P8.Pages00003
public import NOTT.KProof.Paged.R03430.L96P8.Pages00004
public import NOTT.KProof.Paged.R03430.L96P8.Pages00005
public import NOTT.KProof.Paged.R03430.L96P8.Pages00006
public import NOTT.KProof.Paged.R03430.L96P8.Pages00007
public import NOTT.KProof.Paged.R03430.L96P8.Pages00008
public import NOTT.KProof.Paged.R03430.L96P8.Pages00009

@[expose] public section

namespace NOTTKernel.R03430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00000_1 passB000P00000_2) (Sparse.join passB000P00000_3 (Sparse.join passB000P00000_4 passB000P00000_5))) (Sparse.join (Sparse.join passB000P00000_6 passB000P00000_7) (Sparse.join passB000P00000_8 (Sparse.join passB000P00001_1 passB000P00001_2)))) (Sparse.join (Sparse.join (Sparse.join passB000P00001_3 passB000P00001_4) (Sparse.join passB000P00001_5 (Sparse.join passB000P00001_6 passB000P00001_7))) (Sparse.join (Sparse.join passB000P00001_8 passB000P00002_1) (Sparse.join passB000P00002_2 (Sparse.join passB000P00002_3 passB000P00002_4))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00002_5 passB000P00002_6) (Sparse.join passB000P00002_7 (Sparse.join passB000P00002_8 passB000P00003_1))) (Sparse.join (Sparse.join passB000P00003_2 passB000P00003_3) (Sparse.join passB000P00003_4 (Sparse.join passB000P00003_5 passB000P00003_6)))) (Sparse.join (Sparse.join (Sparse.join passB000P00003_7 passB000P00003_8) (Sparse.join passB000P00004_1 (Sparse.join passB000P00004_2 passB000P00004_3))) (Sparse.join (Sparse.join passB000P00004_4 passB000P00004_5) (Sparse.join passB000P00004_6 (Sparse.join passB000P00004_7 passB000P00004_8)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00005_1 passB000P00005_2) (Sparse.join passB000P00005_3 (Sparse.join passB000P00005_4 passB000P00005_5))) (Sparse.join (Sparse.join passB000P00005_6 passB000P00005_7) (Sparse.join passB000P00005_8 (Sparse.join passB000P00006_1 passB000P00006_2)))) (Sparse.join (Sparse.join (Sparse.join passB000P00006_3 passB000P00006_4) (Sparse.join passB000P00006_5 (Sparse.join passB000P00006_6 passB000P00006_7))) (Sparse.join (Sparse.join passB000P00006_8 passB000P00007_1) (Sparse.join passB000P00007_2 (Sparse.join passB000P00007_3 passB000P00007_4))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00007_5 passB000P00007_6) (Sparse.join passB000P00007_7 (Sparse.join passB000P00007_8 passB000P00008_1))) (Sparse.join (Sparse.join passB000P00008_2 passB000P00008_3) (Sparse.join passB000P00008_4 (Sparse.join passB000P00008_5 passB000P00008_6)))) (Sparse.join (Sparse.join (Sparse.join passB000P00008_7 passB000P00008_8) (Sparse.join passB000P00009_1 (Sparse.join passB000P00009_2 passB000P00009_3))) (Sparse.join (Sparse.join passB000P00009_4 (Sparse.join passB000P00009_5 passB000P00009_6)) (Sparse.join passB000P00009_7 (Sparse.join passB000P00009_8 passB000P00010_1))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00010_2 passB000P00010_3) (Sparse.join passB000P00010_4 (Sparse.join passB000P00010_5 passB000P00010_6))) (Sparse.join (Sparse.join passB000P00010_7 passB000P00010_8) (Sparse.join passB000P00011_1 (Sparse.join passB000P00011_2 passB000P00011_3)))) (Sparse.join (Sparse.join (Sparse.join passB000P00011_4 passB000P00011_5) (Sparse.join passB000P00011_6 (Sparse.join passB000P00011_7 passB000P00011_8))) (Sparse.join (Sparse.join passB000P00012_1 passB000P00012_2) (Sparse.join passB000P00012_3 (Sparse.join passB000P00012_4 passB000P00012_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00012_6 passB000P00012_7) (Sparse.join passB000P00012_8 (Sparse.join passB000P00013_1 passB000P00013_2))) (Sparse.join (Sparse.join passB000P00013_3 passB000P00013_4) (Sparse.join passB000P00013_5 (Sparse.join passB000P00013_6 passB000P00013_7)))) (Sparse.join (Sparse.join (Sparse.join passB000P00013_8 passB000P00014_1) (Sparse.join passB000P00014_2 (Sparse.join passB000P00014_3 passB000P00014_4))) (Sparse.join (Sparse.join passB000P00014_5 passB000P00014_6) (Sparse.join passB000P00014_7 (Sparse.join passB000P00014_8 passB000P00015_1)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00015_2 passB000P00015_3) (Sparse.join passB000P00015_4 (Sparse.join passB000P00015_5 passB000P00015_6))) (Sparse.join (Sparse.join passB000P00015_7 passB000P00015_8) (Sparse.join passB000P00016_1 (Sparse.join passB000P00016_2 passB000P00016_3)))) (Sparse.join (Sparse.join (Sparse.join passB000P00016_4 passB000P00016_5) (Sparse.join passB000P00016_6 (Sparse.join passB000P00016_7 passB000P00016_8))) (Sparse.join (Sparse.join passB000P00017_1 passB000P00017_2) (Sparse.join passB000P00017_3 (Sparse.join passB000P00017_4 passB000P00017_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00017_6 passB000P00017_7) (Sparse.join passB000P00017_8 (Sparse.join passB000P00018_1 passB000P00018_2))) (Sparse.join (Sparse.join passB000P00018_3 passB000P00018_4) (Sparse.join passB000P00018_5 (Sparse.join passB000P00018_6 passB000P00018_7)))) (Sparse.join (Sparse.join (Sparse.join passB000P00018_8 passB000P00019_1) (Sparse.join passB000P00019_2 (Sparse.join passB000P00019_3 passB000P00019_4))) (Sparse.join (Sparse.join passB000P00019_5 (Sparse.join passB000P00019_6 passB000P00019_7)) (Sparse.join passB000P00019_8 (Sparse.join passB000P00020_1 passB000P00020_2))))))))
end NOTTKernel.R03430
namespace NOTTKernel.R03430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB001 (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00000_1 (Sparse.join passB001P00000_2 passB001P00000_3)) (Sparse.join (Sparse.join passB001P00000_4 passB001P00000_5) (Sparse.join passB001P00000_6 passB001P00000_7))) (Sparse.join (Sparse.join passB001P00000_8 (Sparse.join passB001P00001_1 passB001P00001_2)) (Sparse.join (Sparse.join passB001P00001_3 passB001P00001_4) (Sparse.join passB001P00001_5 passB001P00001_6)))) (Sparse.join (Sparse.join (Sparse.join passB001P00001_7 (Sparse.join passB001P00001_8 passB001P00002_1)) (Sparse.join (Sparse.join passB001P00002_2 passB001P00002_3) (Sparse.join passB001P00002_4 passB001P00002_5))) (Sparse.join (Sparse.join passB001P00002_6 (Sparse.join passB001P00002_7 passB001P00002_8)) (Sparse.join (Sparse.join passB001P00003_1 passB001P00003_2) (Sparse.join passB001P00003_3 passB001P00003_4)))))
end NOTTKernel.R03430
namespace NOTTKernel.R03430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R03430
namespace NOTTKernel.R03430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 7 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R03430
namespace NOTTKernel.R03430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 9 rootB004 (Sparse.join (Sparse.join (Sparse.join passB004P00000_1 passB004P00000_2) (Sparse.join passB004P00000_3 passB004P00000_4)) (Sparse.join (Sparse.join passB004P00000_5 passB004P00000_6) (Sparse.join passB004P00000_7 passB004P00000_8)))
end NOTTKernel.R03430
namespace NOTTKernel.R03430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB005 (Sparse.join (Sparse.join (Sparse.join passB005P00000_1 passB005P00000_2) (Sparse.join passB005P00000_3 (Sparse.join passB005P00000_4 passB005P00000_5))) (Sparse.join (Sparse.join passB005P00000_6 passB005P00000_7) (Sparse.join passB005P00000_8 (Sparse.join passB005P00001_1 passB005P00001_2))))
end NOTTKernel.R03430
namespace NOTTKernel.R03430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03430
namespace NOTTKernel.R03430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 21 rootB008 (Sparse.join passB008P00000_1 passB008P00000_2)
end NOTTKernel.R03430
namespace NOTTKernel.R03430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 23 rootB009 (Sparse.join passB009P00000_1 passB009P00000_2)
end NOTTKernel.R03430
namespace NOTTKernel.R03430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03430
namespace NOTTKernel.R03430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03430
namespace NOTTKernel.R03430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 75 rootB016 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB016P00000_1 passB016P00000_2) (Sparse.join passB016P00000_3 passB016P00000_4)) (Sparse.join (Sparse.join passB016P00000_5 passB016P00000_6) (Sparse.join passB016P00000_7 passB016P00000_8))) (Sparse.join (Sparse.join (Sparse.join passB016P00001_1 passB016P00001_2) (Sparse.join passB016P00001_3 passB016P00001_4)) (Sparse.join (Sparse.join passB016P00001_5 passB016P00001_6) (Sparse.join passB016P00001_7 passB016P00001_8)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB016P00002_1 passB016P00002_2) (Sparse.join passB016P00002_3 passB016P00002_4)) (Sparse.join (Sparse.join passB016P00002_5 passB016P00002_6) (Sparse.join passB016P00002_7 passB016P00002_8))) (Sparse.join (Sparse.join (Sparse.join passB016P00003_1 passB016P00003_2) (Sparse.join passB016P00003_3 passB016P00003_4)) (Sparse.join (Sparse.join passB016P00003_5 passB016P00003_6) (Sparse.join passB016P00003_7 (Sparse.join passB016P00003_8 passB016P00004_1))))))
end NOTTKernel.R03430
namespace NOTTKernel.R03430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03430
namespace NOTTKernel.R03430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB021 : batchB021.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 130 rootB021 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB021P00000_1 passB021P00000_2) (Sparse.join passB021P00000_3 passB021P00000_4)) (Sparse.join (Sparse.join passB021P00000_5 passB021P00000_6) (Sparse.join passB021P00000_7 passB021P00000_8))) (Sparse.join (Sparse.join (Sparse.join passB021P00001_1 passB021P00001_2) (Sparse.join passB021P00001_3 passB021P00001_4)) (Sparse.join (Sparse.join passB021P00001_5 passB021P00001_6) (Sparse.join passB021P00001_7 (Sparse.join passB021P00001_8 passB021P00002_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB021P00002_2 passB021P00002_3) (Sparse.join passB021P00002_4 passB021P00002_5)) (Sparse.join (Sparse.join passB021P00002_6 passB021P00002_7) (Sparse.join passB021P00002_8 (Sparse.join passB021P00003_1 passB021P00003_2)))) (Sparse.join (Sparse.join (Sparse.join passB021P00003_3 passB021P00003_4) (Sparse.join passB021P00003_5 passB021P00003_6)) (Sparse.join (Sparse.join passB021P00003_7 passB021P00003_8) (Sparse.join passB021P00004_1 (Sparse.join passB021P00004_2 passB021P00004_3)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB021P00004_4 passB021P00004_5) (Sparse.join passB021P00004_6 passB021P00004_7)) (Sparse.join (Sparse.join passB021P00004_8 passB021P00005_1) (Sparse.join passB021P00005_2 (Sparse.join passB021P00005_3 passB021P00005_4)))) (Sparse.join (Sparse.join (Sparse.join passB021P00005_5 passB021P00005_6) (Sparse.join passB021P00005_7 passB021P00005_8)) (Sparse.join (Sparse.join passB021P00006_1 passB021P00006_2) (Sparse.join passB021P00006_3 (Sparse.join passB021P00006_4 passB021P00006_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB021P00006_6 passB021P00006_7) (Sparse.join passB021P00006_8 passB021P00007_1)) (Sparse.join (Sparse.join passB021P00007_2 passB021P00007_3) (Sparse.join passB021P00007_4 (Sparse.join passB021P00007_5 passB021P00007_6)))) (Sparse.join (Sparse.join (Sparse.join passB021P00007_7 passB021P00007_8) (Sparse.join passB021P00008_1 passB021P00008_2)) (Sparse.join (Sparse.join passB021P00008_3 passB021P00008_4) (Sparse.join passB021P00008_5 (Sparse.join passB021P00008_6 passB021P00008_7))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB021P00008_8 passB021P00009_1) (Sparse.join passB021P00009_2 passB021P00009_3)) (Sparse.join (Sparse.join passB021P00009_4 passB021P00009_5) (Sparse.join passB021P00009_6 (Sparse.join passB021P00009_7 passB021P00009_8)))) (Sparse.join (Sparse.join (Sparse.join passB021P00010_1 passB021P00010_2) (Sparse.join passB021P00010_3 passB021P00010_4)) (Sparse.join (Sparse.join passB021P00010_5 passB021P00010_6) (Sparse.join passB021P00010_7 (Sparse.join passB021P00010_8 passB021P00011_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB021P00011_2 passB021P00011_3) (Sparse.join passB021P00011_4 passB021P00011_5)) (Sparse.join (Sparse.join passB021P00011_6 passB021P00011_7) (Sparse.join passB021P00011_8 (Sparse.join passB021P00012_1 passB021P00012_2)))) (Sparse.join (Sparse.join (Sparse.join passB021P00012_3 passB021P00012_4) (Sparse.join passB021P00012_5 passB021P00012_6)) (Sparse.join (Sparse.join passB021P00012_7 passB021P00012_8) (Sparse.join passB021P00013_1 (Sparse.join passB021P00013_2 passB021P00013_3)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB021P00013_4 passB021P00013_5) (Sparse.join passB021P00013_6 passB021P00013_7)) (Sparse.join (Sparse.join passB021P00013_8 passB021P00014_1) (Sparse.join passB021P00014_2 (Sparse.join passB021P00014_3 passB021P00014_4)))) (Sparse.join (Sparse.join (Sparse.join passB021P00014_5 passB021P00014_6) (Sparse.join passB021P00014_7 passB021P00014_8)) (Sparse.join (Sparse.join passB021P00015_1 passB021P00015_2) (Sparse.join passB021P00015_3 (Sparse.join passB021P00015_4 passB021P00015_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB021P00015_6 passB021P00015_7) (Sparse.join passB021P00015_8 passB021P00016_1)) (Sparse.join (Sparse.join passB021P00016_2 passB021P00016_3) (Sparse.join passB021P00016_4 (Sparse.join passB021P00016_5 passB021P00016_6)))) (Sparse.join (Sparse.join (Sparse.join passB021P00016_7 passB021P00016_8) (Sparse.join passB021P00017_1 passB021P00017_2)) (Sparse.join (Sparse.join passB021P00017_3 passB021P00017_4) (Sparse.join passB021P00017_5 (Sparse.join passB021P00017_6 passB021P00017_7)))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB021P00017_8 passB021P00018_1) (Sparse.join passB021P00018_2 passB021P00018_3)) (Sparse.join (Sparse.join passB021P00018_4 passB021P00018_5) (Sparse.join passB021P00018_6 (Sparse.join passB021P00018_7 passB021P00018_8)))) (Sparse.join (Sparse.join (Sparse.join passB021P00019_1 passB021P00019_2) (Sparse.join passB021P00019_3 passB021P00019_4)) (Sparse.join (Sparse.join passB021P00019_5 passB021P00019_6) (Sparse.join passB021P00019_7 (Sparse.join passB021P00019_8 passB021P00020_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB021P00020_2 passB021P00020_3) (Sparse.join passB021P00020_4 passB021P00020_5)) (Sparse.join (Sparse.join passB021P00020_6 passB021P00020_7) (Sparse.join passB021P00020_8 (Sparse.join passB021P00021_1 passB021P00021_2)))) (Sparse.join (Sparse.join (Sparse.join passB021P00021_3 passB021P00021_4) (Sparse.join passB021P00021_5 passB021P00021_6)) (Sparse.join (Sparse.join passB021P00021_7 passB021P00021_8) (Sparse.join passB021P00022_1 (Sparse.join passB021P00022_2 passB021P00022_3)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB021P00022_4 passB021P00022_5) (Sparse.join passB021P00022_6 passB021P00022_7)) (Sparse.join (Sparse.join passB021P00022_8 passB021P00023_1) (Sparse.join passB021P00023_2 (Sparse.join passB021P00023_3 passB021P00023_4)))) (Sparse.join (Sparse.join (Sparse.join passB021P00023_5 passB021P00023_6) (Sparse.join passB021P00023_7 passB021P00023_8)) (Sparse.join (Sparse.join passB021P00024_1 passB021P00024_2) (Sparse.join passB021P00024_3 (Sparse.join passB021P00024_4 passB021P00024_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB021P00024_6 passB021P00024_7) (Sparse.join passB021P00024_8 passB021P00025_1)) (Sparse.join (Sparse.join passB021P00025_2 passB021P00025_3) (Sparse.join passB021P00025_4 (Sparse.join passB021P00025_5 passB021P00025_6)))) (Sparse.join (Sparse.join (Sparse.join passB021P00025_7 passB021P00025_8) (Sparse.join passB021P00026_1 passB021P00026_2)) (Sparse.join (Sparse.join passB021P00026_3 passB021P00026_4) (Sparse.join passB021P00026_5 (Sparse.join passB021P00026_6 passB021P00026_7))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB021P00026_8 passB021P00027_1) (Sparse.join passB021P00027_2 passB021P00027_3)) (Sparse.join (Sparse.join passB021P00027_4 passB021P00027_5) (Sparse.join passB021P00027_6 (Sparse.join passB021P00027_7 passB021P00027_8)))) (Sparse.join (Sparse.join (Sparse.join passB021P00028_1 passB021P00028_2) (Sparse.join passB021P00028_3 passB021P00028_4)) (Sparse.join (Sparse.join passB021P00028_5 passB021P00028_6) (Sparse.join passB021P00028_7 (Sparse.join passB021P00028_8 passB021P00029_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB021P00029_2 passB021P00029_3) (Sparse.join passB021P00029_4 passB021P00029_5)) (Sparse.join (Sparse.join passB021P00029_6 passB021P00029_7) (Sparse.join passB021P00029_8 (Sparse.join passB021P00030_1 passB021P00030_2)))) (Sparse.join (Sparse.join (Sparse.join passB021P00030_3 passB021P00030_4) (Sparse.join passB021P00030_5 passB021P00030_6)) (Sparse.join (Sparse.join passB021P00030_7 passB021P00030_8) (Sparse.join passB021P00031_1 (Sparse.join passB021P00031_2 passB021P00031_3)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB021P00031_4 passB021P00031_5) (Sparse.join passB021P00031_6 passB021P00031_7)) (Sparse.join (Sparse.join passB021P00031_8 passB021P00032_1) (Sparse.join passB021P00032_2 (Sparse.join passB021P00032_3 passB021P00032_4)))) (Sparse.join (Sparse.join (Sparse.join passB021P00032_5 passB021P00032_6) (Sparse.join passB021P00032_7 passB021P00032_8)) (Sparse.join (Sparse.join passB021P00033_1 passB021P00033_2) (Sparse.join passB021P00033_3 (Sparse.join passB021P00033_4 passB021P00033_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB021P00033_6 passB021P00033_7) (Sparse.join passB021P00033_8 passB021P00034_1)) (Sparse.join (Sparse.join passB021P00034_2 passB021P00034_3) (Sparse.join passB021P00034_4 (Sparse.join passB021P00034_5 passB021P00034_6)))) (Sparse.join (Sparse.join (Sparse.join passB021P00034_7 passB021P00034_8) (Sparse.join passB021P00035_1 passB021P00035_2)) (Sparse.join (Sparse.join passB021P00035_3 passB021P00035_4) (Sparse.join passB021P00035_5 (Sparse.join passB021P00035_6 passB021P00035_7)))))))))
end NOTTKernel.R03430
namespace NOTTKernel.R03430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB022 : batchB022.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 131 rootB022 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB022P00000_1 passB022P00000_2) (Sparse.join passB022P00000_3 passB022P00000_4)) (Sparse.join (Sparse.join passB022P00000_5 passB022P00000_6) (Sparse.join passB022P00000_7 passB022P00000_8))) (Sparse.join (Sparse.join (Sparse.join passB022P00001_1 passB022P00001_2) (Sparse.join passB022P00001_3 passB022P00001_4)) (Sparse.join (Sparse.join passB022P00001_5 passB022P00001_6) (Sparse.join passB022P00001_7 (Sparse.join passB022P00001_8 passB022P00002_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB022P00002_2 passB022P00002_3) (Sparse.join passB022P00002_4 passB022P00002_5)) (Sparse.join (Sparse.join passB022P00002_6 passB022P00002_7) (Sparse.join passB022P00002_8 passB022P00003_1))) (Sparse.join (Sparse.join (Sparse.join passB022P00003_2 passB022P00003_3) (Sparse.join passB022P00003_4 passB022P00003_5)) (Sparse.join (Sparse.join passB022P00003_6 passB022P00003_7) (Sparse.join passB022P00003_8 (Sparse.join passB022P00004_1 passB022P00004_2))))))
end NOTTKernel.R03430
namespace NOTTKernel.R03430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB023 : batchB023.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 135 rootB023 (Sparse.join passB023P00000_1 passB023P00000_2)
end NOTTKernel.R03430
namespace NOTTKernel.R03430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB024 : batchB024.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 139 rootB024 (Sparse.join passB024P00000_1 passB024P00000_2)
end NOTTKernel.R03430
namespace NOTTKernel.R03430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB025 : batchB025.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03430
namespace NOTTKernel.R03430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB005) (Sparse.both passB006 (Sparse.both passB008 passB009)))) (Sparse.both (Sparse.both (Sparse.both passB010 passB014) (Sparse.both passB016 passB017)) (Sparse.both (Sparse.both passB021 passB022) (Sparse.both passB023 (Sparse.both passB024 passB025)))))
end NOTTKernel.R03430
namespace NOTTKernel.R03430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,11,2],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03430
