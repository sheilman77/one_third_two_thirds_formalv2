module

public import NOTT.KProof.Paged.R09871.L96P8.Setup
public import NOTT.KProof.Paged.R09871.L96P8.Pages00000
public import NOTT.KProof.Paged.R09871.L96P8.Pages00001
public import NOTT.KProof.Paged.R09871.L96P8.Pages00002
public import NOTT.KProof.Paged.R09871.L96P8.Pages00003
public import NOTT.KProof.Paged.R09871.L96P8.Pages00004

@[expose] public section

namespace NOTTKernel.R09871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00000_1 passB000P00000_2) (Sparse.join passB000P00000_3 passB000P00000_4)) (Sparse.join (Sparse.join passB000P00000_5 passB000P00000_6) (Sparse.join passB000P00000_7 passB000P00000_8))) (Sparse.join (Sparse.join (Sparse.join passB000P00001_1 passB000P00001_2) (Sparse.join passB000P00001_3 passB000P00001_4)) (Sparse.join (Sparse.join passB000P00001_5 passB000P00001_6) (Sparse.join passB000P00001_7 passB000P00001_8)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00002_1 passB000P00002_2) (Sparse.join passB000P00002_3 passB000P00002_4)) (Sparse.join (Sparse.join passB000P00002_5 passB000P00002_6) (Sparse.join passB000P00002_7 passB000P00002_8))) (Sparse.join (Sparse.join (Sparse.join passB000P00003_1 passB000P00003_2) (Sparse.join passB000P00003_3 passB000P00003_4)) (Sparse.join (Sparse.join passB000P00003_5 passB000P00003_6) (Sparse.join passB000P00003_7 (Sparse.join passB000P00003_8 passB000P00004_1)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00004_2 passB000P00004_3) (Sparse.join passB000P00004_4 passB000P00004_5)) (Sparse.join (Sparse.join passB000P00004_6 passB000P00004_7) (Sparse.join passB000P00004_8 passB000P00005_1))) (Sparse.join (Sparse.join (Sparse.join passB000P00005_2 passB000P00005_3) (Sparse.join passB000P00005_4 passB000P00005_5)) (Sparse.join (Sparse.join passB000P00005_6 passB000P00005_7) (Sparse.join passB000P00005_8 passB000P00006_1)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00006_2 passB000P00006_3) (Sparse.join passB000P00006_4 passB000P00006_5)) (Sparse.join (Sparse.join passB000P00006_6 passB000P00006_7) (Sparse.join passB000P00006_8 passB000P00007_1))) (Sparse.join (Sparse.join (Sparse.join passB000P00007_2 passB000P00007_3) (Sparse.join passB000P00007_4 passB000P00007_5)) (Sparse.join (Sparse.join passB000P00007_6 passB000P00007_7) (Sparse.join passB000P00007_8 (Sparse.join passB000P00008_1 passB000P00008_2))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00008_3 passB000P00008_4) (Sparse.join passB000P00008_5 passB000P00008_6)) (Sparse.join (Sparse.join passB000P00008_7 passB000P00008_8) (Sparse.join passB000P00009_1 passB000P00009_2))) (Sparse.join (Sparse.join (Sparse.join passB000P00009_3 passB000P00009_4) (Sparse.join passB000P00009_5 passB000P00009_6)) (Sparse.join (Sparse.join passB000P00009_7 passB000P00009_8) (Sparse.join passB000P00010_1 passB000P00010_2)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00010_3 passB000P00010_4) (Sparse.join passB000P00010_5 passB000P00010_6)) (Sparse.join (Sparse.join passB000P00010_7 passB000P00010_8) (Sparse.join passB000P00011_1 passB000P00011_2))) (Sparse.join (Sparse.join (Sparse.join passB000P00011_3 passB000P00011_4) (Sparse.join passB000P00011_5 passB000P00011_6)) (Sparse.join (Sparse.join passB000P00011_7 passB000P00011_8) (Sparse.join passB000P00012_1 (Sparse.join passB000P00012_2 passB000P00012_3)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00012_4 passB000P00012_5) (Sparse.join passB000P00012_6 passB000P00012_7)) (Sparse.join (Sparse.join passB000P00012_8 passB000P00013_1) (Sparse.join passB000P00013_2 passB000P00013_3))) (Sparse.join (Sparse.join (Sparse.join passB000P00013_4 passB000P00013_5) (Sparse.join passB000P00013_6 passB000P00013_7)) (Sparse.join (Sparse.join passB000P00013_8 passB000P00014_1) (Sparse.join passB000P00014_2 passB000P00014_3)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00014_4 passB000P00014_5) (Sparse.join passB000P00014_6 passB000P00014_7)) (Sparse.join (Sparse.join passB000P00014_8 passB000P00015_1) (Sparse.join passB000P00015_2 passB000P00015_3))) (Sparse.join (Sparse.join (Sparse.join passB000P00015_4 passB000P00015_5) (Sparse.join passB000P00015_6 passB000P00015_7)) (Sparse.join (Sparse.join passB000P00015_8 passB000P00016_1) (Sparse.join passB000P00016_2 (Sparse.join passB000P00016_3 passB000P00016_4)))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00016_5 passB000P00016_6) (Sparse.join passB000P00016_7 passB000P00016_8)) (Sparse.join (Sparse.join passB000P00017_1 passB000P00017_2) (Sparse.join passB000P00017_3 passB000P00017_4))) (Sparse.join (Sparse.join (Sparse.join passB000P00017_5 passB000P00017_6) (Sparse.join passB000P00017_7 passB000P00017_8)) (Sparse.join (Sparse.join passB000P00018_1 passB000P00018_2) (Sparse.join passB000P00018_3 passB000P00018_4)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00018_5 passB000P00018_6) (Sparse.join passB000P00018_7 passB000P00018_8)) (Sparse.join (Sparse.join passB000P00019_1 passB000P00019_2) (Sparse.join passB000P00019_3 passB000P00019_4))) (Sparse.join (Sparse.join (Sparse.join passB000P00019_5 passB000P00019_6) (Sparse.join passB000P00019_7 passB000P00019_8)) (Sparse.join (Sparse.join passB000P00020_1 passB000P00020_2) (Sparse.join passB000P00020_3 (Sparse.join passB000P00020_4 passB000P00020_5)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00020_6 passB000P00020_7) (Sparse.join passB000P00020_8 passB000P00021_1)) (Sparse.join (Sparse.join passB000P00021_2 passB000P00021_3) (Sparse.join passB000P00021_4 passB000P00021_5))) (Sparse.join (Sparse.join (Sparse.join passB000P00021_6 passB000P00021_7) (Sparse.join passB000P00021_8 passB000P00022_1)) (Sparse.join (Sparse.join passB000P00022_2 passB000P00022_3) (Sparse.join passB000P00022_4 passB000P00022_5)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00022_6 passB000P00022_7) (Sparse.join passB000P00022_8 passB000P00023_1)) (Sparse.join (Sparse.join passB000P00023_2 passB000P00023_3) (Sparse.join passB000P00023_4 passB000P00023_5))) (Sparse.join (Sparse.join (Sparse.join passB000P00023_6 passB000P00023_7) (Sparse.join passB000P00023_8 passB000P00024_1)) (Sparse.join (Sparse.join passB000P00024_2 passB000P00024_3) (Sparse.join passB000P00024_4 (Sparse.join passB000P00024_5 passB000P00024_6))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00024_7 passB000P00024_8) (Sparse.join passB000P00025_1 passB000P00025_2)) (Sparse.join (Sparse.join passB000P00025_3 passB000P00025_4) (Sparse.join passB000P00025_5 passB000P00025_6))) (Sparse.join (Sparse.join (Sparse.join passB000P00025_7 passB000P00025_8) (Sparse.join passB000P00026_1 passB000P00026_2)) (Sparse.join (Sparse.join passB000P00026_3 passB000P00026_4) (Sparse.join passB000P00026_5 passB000P00026_6)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00026_7 passB000P00026_8) (Sparse.join passB000P00027_1 passB000P00027_2)) (Sparse.join (Sparse.join passB000P00027_3 passB000P00027_4) (Sparse.join passB000P00027_5 passB000P00027_6))) (Sparse.join (Sparse.join (Sparse.join passB000P00027_7 passB000P00027_8) (Sparse.join passB000P00028_1 passB000P00028_2)) (Sparse.join (Sparse.join passB000P00028_3 passB000P00028_4) (Sparse.join passB000P00028_5 (Sparse.join passB000P00028_6 passB000P00028_7)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00028_8 passB000P00029_1) (Sparse.join passB000P00029_2 passB000P00029_3)) (Sparse.join (Sparse.join passB000P00029_4 passB000P00029_5) (Sparse.join passB000P00029_6 passB000P00029_7))) (Sparse.join (Sparse.join (Sparse.join passB000P00029_8 passB000P00030_1) (Sparse.join passB000P00030_2 passB000P00030_3)) (Sparse.join (Sparse.join passB000P00030_4 passB000P00030_5) (Sparse.join passB000P00030_6 (Sparse.join passB000P00030_7 passB000P00030_8))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00031_1 passB000P00031_2) (Sparse.join passB000P00031_3 passB000P00031_4)) (Sparse.join (Sparse.join passB000P00031_5 passB000P00031_6) (Sparse.join passB000P00031_7 passB000P00031_8))) (Sparse.join (Sparse.join (Sparse.join passB000P00032_1 passB000P00032_2) (Sparse.join passB000P00032_3 passB000P00032_4)) (Sparse.join (Sparse.join passB000P00032_5 passB000P00032_6) (Sparse.join passB000P00032_7 (Sparse.join passB000P00032_8 passB000P00033_1)))))))))
end NOTTKernel.R09871
namespace NOTTKernel.R09871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09871
namespace NOTTKernel.R09871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09871
namespace NOTTKernel.R09871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09871
namespace NOTTKernel.R09871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 19 rootB005 (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB005P00000_1 (Sparse.join passB005P00000_2 passB005P00000_3)) (Sparse.join (Sparse.join passB005P00000_4 passB005P00000_5) (Sparse.join passB005P00000_6 passB005P00000_7))) (Sparse.join (Sparse.join (Sparse.join passB005P00000_8 passB005P00001_1) (Sparse.join passB005P00001_2 passB005P00001_3)) (Sparse.join (Sparse.join passB005P00001_4 passB005P00001_5) (Sparse.join passB005P00001_6 passB005P00001_7)))) (Sparse.join (Sparse.join (Sparse.join passB005P00001_8 (Sparse.join passB005P00002_1 passB005P00002_2)) (Sparse.join (Sparse.join passB005P00002_3 passB005P00002_4) (Sparse.join passB005P00002_5 passB005P00002_6))) (Sparse.join (Sparse.join (Sparse.join passB005P00002_7 passB005P00002_8) (Sparse.join passB005P00003_1 passB005P00003_2)) (Sparse.join (Sparse.join passB005P00003_3 passB005P00003_4) (Sparse.join passB005P00003_5 passB005P00003_6)))))
end NOTTKernel.R09871
namespace NOTTKernel.R09871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 23 rootB006 (Sparse.join passB006P00000_1 passB006P00000_2)
end NOTTKernel.R09871
namespace NOTTKernel.R09871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09871
namespace NOTTKernel.R09871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB005) (Sparse.both passB006 passB007)))
end NOTTKernel.R09871
namespace NOTTKernel.R09871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,13,63,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09871
