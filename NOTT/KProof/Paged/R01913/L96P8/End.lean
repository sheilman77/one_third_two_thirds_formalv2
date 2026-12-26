module

public import NOTT.KProof.Paged.R01913.L96P8.Setup
public import NOTT.KProof.Paged.R01913.L96P8.Pages00000
public import NOTT.KProof.Paged.R01913.L96P8.Pages00001
public import NOTT.KProof.Paged.R01913.L96P8.Pages00002
public import NOTT.KProof.Paged.R01913.L96P8.Pages00003
public import NOTT.KProof.Paged.R01913.L96P8.Pages00004
public import NOTT.KProof.Paged.R01913.L96P8.Pages00005
public import NOTT.KProof.Paged.R01913.L96P8.Pages00006
public import NOTT.KProof.Paged.R01913.L96P8.Pages00007
public import NOTT.KProof.Paged.R01913.L96P8.Pages00008
public import NOTT.KProof.Paged.R01913.L96P8.Pages00009
public import NOTT.KProof.Paged.R01913.L96P8.Pages00010
public import NOTT.KProof.Paged.R01913.L96P8.Pages00011
public import NOTT.KProof.Paged.R01913.L96P8.Pages00012
public import NOTT.KProof.Paged.R01913.L96P8.Pages00013
public import NOTT.KProof.Paged.R01913.L96P8.Pages00014
public import NOTT.KProof.Paged.R01913.L96P8.Pages00015
public import NOTT.KProof.Paged.R01913.L96P8.Pages00016
public import NOTT.KProof.Paged.R01913.L96P8.Pages00017
public import NOTT.KProof.Paged.R01913.L96P8.Pages00018
public import NOTT.KProof.Paged.R01913.L96P8.Pages00019

@[expose] public section

namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00000_1 passB000P00000_2) (Sparse.join passB000P00000_3 passB000P00000_4)) (Sparse.join (Sparse.join passB000P00000_5 passB000P00000_6) (Sparse.join passB000P00000_7 passB000P00000_8))) (Sparse.join (Sparse.join (Sparse.join passB000P00001_1 passB000P00001_2) (Sparse.join passB000P00001_3 passB000P00001_4)) (Sparse.join (Sparse.join passB000P00001_5 passB000P00001_6) (Sparse.join passB000P00001_7 (Sparse.join passB000P00001_8 passB000P00002_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00002_2 passB000P00002_3) (Sparse.join passB000P00002_4 passB000P00002_5)) (Sparse.join (Sparse.join passB000P00002_6 passB000P00002_7) (Sparse.join passB000P00002_8 (Sparse.join passB000P00003_1 passB000P00003_2)))) (Sparse.join (Sparse.join (Sparse.join passB000P00003_3 passB000P00003_4) (Sparse.join passB000P00003_5 passB000P00003_6)) (Sparse.join (Sparse.join passB000P00003_7 passB000P00003_8) (Sparse.join passB000P00004_1 (Sparse.join passB000P00004_2 passB000P00004_3)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00004_4 passB000P00004_5) (Sparse.join passB000P00004_6 passB000P00004_7)) (Sparse.join (Sparse.join passB000P00004_8 passB000P00005_1) (Sparse.join passB000P00005_2 (Sparse.join passB000P00005_3 passB000P00005_4)))) (Sparse.join (Sparse.join (Sparse.join passB000P00005_5 passB000P00005_6) (Sparse.join passB000P00005_7 passB000P00005_8)) (Sparse.join (Sparse.join passB000P00006_1 passB000P00006_2) (Sparse.join passB000P00006_3 (Sparse.join passB000P00006_4 passB000P00006_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00006_6 passB000P00006_7) (Sparse.join passB000P00006_8 passB000P00007_1)) (Sparse.join (Sparse.join passB000P00007_2 passB000P00007_3) (Sparse.join passB000P00007_4 (Sparse.join passB000P00007_5 passB000P00007_6)))) (Sparse.join (Sparse.join (Sparse.join passB000P00007_7 passB000P00007_8) (Sparse.join passB000P00008_1 passB000P00008_2)) (Sparse.join (Sparse.join passB000P00008_3 passB000P00008_4) (Sparse.join passB000P00008_5 (Sparse.join passB000P00008_6 passB000P00008_7))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00008_8 passB000P00009_1) (Sparse.join passB000P00009_2 passB000P00009_3)) (Sparse.join (Sparse.join passB000P00009_4 passB000P00009_5) (Sparse.join passB000P00009_6 (Sparse.join passB000P00009_7 passB000P00009_8)))) (Sparse.join (Sparse.join (Sparse.join passB000P00010_1 passB000P00010_2) (Sparse.join passB000P00010_3 passB000P00010_4)) (Sparse.join (Sparse.join passB000P00010_5 passB000P00010_6) (Sparse.join passB000P00010_7 (Sparse.join passB000P00010_8 passB000P00011_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00011_2 passB000P00011_3) (Sparse.join passB000P00011_4 passB000P00011_5)) (Sparse.join (Sparse.join passB000P00011_6 passB000P00011_7) (Sparse.join passB000P00011_8 (Sparse.join passB000P00012_1 passB000P00012_2)))) (Sparse.join (Sparse.join (Sparse.join passB000P00012_3 passB000P00012_4) (Sparse.join passB000P00012_5 passB000P00012_6)) (Sparse.join (Sparse.join passB000P00012_7 passB000P00012_8) (Sparse.join passB000P00013_1 (Sparse.join passB000P00013_2 passB000P00013_3)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00013_4 passB000P00013_5) (Sparse.join passB000P00013_6 passB000P00013_7)) (Sparse.join (Sparse.join passB000P00013_8 passB000P00014_1) (Sparse.join passB000P00014_2 (Sparse.join passB000P00014_3 passB000P00014_4)))) (Sparse.join (Sparse.join (Sparse.join passB000P00014_5 passB000P00014_6) (Sparse.join passB000P00014_7 passB000P00014_8)) (Sparse.join (Sparse.join passB000P00015_1 passB000P00015_2) (Sparse.join passB000P00015_3 (Sparse.join passB000P00015_4 passB000P00015_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00015_6 passB000P00015_7) (Sparse.join passB000P00015_8 passB000P00016_1)) (Sparse.join (Sparse.join passB000P00016_2 passB000P00016_3) (Sparse.join passB000P00016_4 (Sparse.join passB000P00016_5 passB000P00016_6)))) (Sparse.join (Sparse.join (Sparse.join passB000P00016_7 passB000P00016_8) (Sparse.join passB000P00017_1 passB000P00017_2)) (Sparse.join (Sparse.join passB000P00017_3 passB000P00017_4) (Sparse.join passB000P00017_5 (Sparse.join passB000P00017_6 passB000P00017_7)))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00017_8 passB000P00018_1) (Sparse.join passB000P00018_2 passB000P00018_3)) (Sparse.join (Sparse.join passB000P00018_4 passB000P00018_5) (Sparse.join passB000P00018_6 passB000P00018_7))) (Sparse.join (Sparse.join (Sparse.join passB000P00018_8 passB000P00019_1) (Sparse.join passB000P00019_2 passB000P00019_3)) (Sparse.join (Sparse.join passB000P00019_4 passB000P00019_5) (Sparse.join passB000P00019_6 (Sparse.join passB000P00019_7 passB000P00019_8))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00020_1 passB000P00020_2) (Sparse.join passB000P00020_3 passB000P00020_4)) (Sparse.join (Sparse.join passB000P00020_5 passB000P00020_6) (Sparse.join passB000P00020_7 (Sparse.join passB000P00020_8 passB000P00021_1)))) (Sparse.join (Sparse.join (Sparse.join passB000P00021_2 passB000P00021_3) (Sparse.join passB000P00021_4 passB000P00021_5)) (Sparse.join (Sparse.join passB000P00021_6 passB000P00021_7) (Sparse.join passB000P00021_8 (Sparse.join passB000P00022_1 passB000P00022_2)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00022_3 passB000P00022_4) (Sparse.join passB000P00022_5 passB000P00022_6)) (Sparse.join (Sparse.join passB000P00022_7 passB000P00022_8) (Sparse.join passB000P00023_1 (Sparse.join passB000P00023_2 passB000P00023_3)))) (Sparse.join (Sparse.join (Sparse.join passB000P00023_4 passB000P00023_5) (Sparse.join passB000P00023_6 passB000P00023_7)) (Sparse.join (Sparse.join passB000P00023_8 passB000P00024_1) (Sparse.join passB000P00024_2 (Sparse.join passB000P00024_3 passB000P00024_4))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00024_5 passB000P00024_6) (Sparse.join passB000P00024_7 passB000P00024_8)) (Sparse.join (Sparse.join passB000P00025_1 passB000P00025_2) (Sparse.join passB000P00025_3 (Sparse.join passB000P00025_4 passB000P00025_5)))) (Sparse.join (Sparse.join (Sparse.join passB000P00025_6 passB000P00025_7) (Sparse.join passB000P00025_8 passB000P00026_1)) (Sparse.join (Sparse.join passB000P00026_2 passB000P00026_3) (Sparse.join passB000P00026_4 (Sparse.join passB000P00026_5 passB000P00026_6))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00026_7 passB000P00026_8) (Sparse.join passB000P00027_1 passB000P00027_2)) (Sparse.join (Sparse.join passB000P00027_3 passB000P00027_4) (Sparse.join passB000P00027_5 (Sparse.join passB000P00027_6 passB000P00027_7)))) (Sparse.join (Sparse.join (Sparse.join passB000P00027_8 passB000P00028_1) (Sparse.join passB000P00028_2 passB000P00028_3)) (Sparse.join (Sparse.join passB000P00028_4 passB000P00028_5) (Sparse.join passB000P00028_6 (Sparse.join passB000P00028_7 passB000P00028_8))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00029_1 passB000P00029_2) (Sparse.join passB000P00029_3 passB000P00029_4)) (Sparse.join (Sparse.join passB000P00029_5 passB000P00029_6) (Sparse.join passB000P00029_7 (Sparse.join passB000P00029_8 passB000P00030_1)))) (Sparse.join (Sparse.join (Sparse.join passB000P00030_2 passB000P00030_3) (Sparse.join passB000P00030_4 passB000P00030_5)) (Sparse.join (Sparse.join passB000P00030_6 passB000P00030_7) (Sparse.join passB000P00030_8 (Sparse.join passB000P00031_1 passB000P00031_2)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00031_3 passB000P00031_4) (Sparse.join passB000P00031_5 passB000P00031_6)) (Sparse.join (Sparse.join passB000P00031_7 passB000P00031_8) (Sparse.join passB000P00032_1 (Sparse.join passB000P00032_2 passB000P00032_3)))) (Sparse.join (Sparse.join (Sparse.join passB000P00032_4 passB000P00032_5) (Sparse.join passB000P00032_6 passB000P00032_7)) (Sparse.join (Sparse.join passB000P00032_8 passB000P00033_1) (Sparse.join passB000P00033_2 (Sparse.join passB000P00033_3 passB000P00033_4))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00033_5 passB000P00033_6) (Sparse.join passB000P00033_7 passB000P00033_8)) (Sparse.join (Sparse.join passB000P00034_1 passB000P00034_2) (Sparse.join passB000P00034_3 (Sparse.join passB000P00034_4 passB000P00034_5)))) (Sparse.join (Sparse.join (Sparse.join passB000P00034_6 passB000P00034_7) (Sparse.join passB000P00034_8 passB000P00035_1)) (Sparse.join (Sparse.join passB000P00035_2 passB000P00035_3) (Sparse.join passB000P00035_4 (Sparse.join passB000P00035_5 passB000P00035_6)))))))))
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB001 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00000_1 passB001P00000_2) (Sparse.join passB001P00000_3 passB001P00000_4)) (Sparse.join (Sparse.join passB001P00000_5 passB001P00000_6) (Sparse.join passB001P00000_7 passB001P00000_8))) (Sparse.join (Sparse.join (Sparse.join passB001P00001_1 passB001P00001_2) (Sparse.join passB001P00001_3 passB001P00001_4)) (Sparse.join (Sparse.join passB001P00001_5 passB001P00001_6) (Sparse.join passB001P00001_7 passB001P00001_8)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00002_1 passB001P00002_2) (Sparse.join passB001P00002_3 passB001P00002_4)) (Sparse.join (Sparse.join passB001P00002_5 passB001P00002_6) (Sparse.join passB001P00002_7 passB001P00002_8))) (Sparse.join (Sparse.join (Sparse.join passB001P00003_1 passB001P00003_2) (Sparse.join passB001P00003_3 passB001P00003_4)) (Sparse.join (Sparse.join passB001P00003_5 passB001P00003_6) (Sparse.join passB001P00003_7 passB001P00003_8))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00004_1 passB001P00004_2) (Sparse.join passB001P00004_3 passB001P00004_4)) (Sparse.join (Sparse.join passB001P00004_5 passB001P00004_6) (Sparse.join passB001P00004_7 passB001P00004_8))) (Sparse.join (Sparse.join (Sparse.join passB001P00005_1 passB001P00005_2) (Sparse.join passB001P00005_3 passB001P00005_4)) (Sparse.join (Sparse.join passB001P00005_5 passB001P00005_6) (Sparse.join passB001P00005_7 passB001P00005_8)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00006_1 passB001P00006_2) (Sparse.join passB001P00006_3 passB001P00006_4)) (Sparse.join (Sparse.join passB001P00006_5 passB001P00006_6) (Sparse.join passB001P00006_7 passB001P00006_8))) (Sparse.join (Sparse.join (Sparse.join passB001P00007_1 passB001P00007_2) (Sparse.join passB001P00007_3 passB001P00007_4)) (Sparse.join (Sparse.join passB001P00007_5 passB001P00007_6) (Sparse.join passB001P00007_7 passB001P00007_8)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00008_1 passB001P00008_2) (Sparse.join passB001P00008_3 passB001P00008_4)) (Sparse.join (Sparse.join passB001P00008_5 passB001P00008_6) (Sparse.join passB001P00008_7 passB001P00008_8))) (Sparse.join (Sparse.join (Sparse.join passB001P00009_1 passB001P00009_2) (Sparse.join passB001P00009_3 passB001P00009_4)) (Sparse.join (Sparse.join passB001P00009_5 passB001P00009_6) (Sparse.join passB001P00009_7 passB001P00009_8)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00010_1 passB001P00010_2) (Sparse.join passB001P00010_3 passB001P00010_4)) (Sparse.join (Sparse.join passB001P00010_5 passB001P00010_6) (Sparse.join passB001P00010_7 passB001P00010_8))) (Sparse.join (Sparse.join (Sparse.join passB001P00011_1 passB001P00011_2) (Sparse.join passB001P00011_3 passB001P00011_4)) (Sparse.join (Sparse.join passB001P00011_5 passB001P00011_6) (Sparse.join passB001P00011_7 passB001P00011_8))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00012_1 passB001P00012_2) (Sparse.join passB001P00012_3 passB001P00012_4)) (Sparse.join (Sparse.join passB001P00012_5 passB001P00012_6) (Sparse.join passB001P00012_7 passB001P00012_8))) (Sparse.join (Sparse.join (Sparse.join passB001P00013_1 passB001P00013_2) (Sparse.join passB001P00013_3 passB001P00013_4)) (Sparse.join (Sparse.join passB001P00013_5 passB001P00013_6) (Sparse.join passB001P00013_7 passB001P00013_8)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00014_1 passB001P00014_2) (Sparse.join passB001P00014_3 passB001P00014_4)) (Sparse.join (Sparse.join passB001P00014_5 passB001P00014_6) (Sparse.join passB001P00014_7 passB001P00014_8))) (Sparse.join (Sparse.join (Sparse.join passB001P00015_1 passB001P00015_2) (Sparse.join passB001P00015_3 passB001P00015_4)) (Sparse.join (Sparse.join passB001P00015_5 passB001P00015_6) (Sparse.join passB001P00015_7 passB001P00015_8)))))))
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00000_1 (Sparse.join passB002P00000_2 passB002P00000_3)) (Sparse.join (Sparse.join passB002P00000_4 passB002P00000_5) (Sparse.join passB002P00000_6 passB002P00000_7))) (Sparse.join (Sparse.join passB002P00000_8 (Sparse.join passB002P00001_1 passB002P00001_2)) (Sparse.join (Sparse.join passB002P00001_3 passB002P00001_4) (Sparse.join passB002P00001_5 passB002P00001_6)))) (Sparse.join (Sparse.join (Sparse.join passB002P00001_7 (Sparse.join passB002P00001_8 passB002P00002_1)) (Sparse.join (Sparse.join passB002P00002_2 passB002P00002_3) (Sparse.join passB002P00002_4 passB002P00002_5))) (Sparse.join (Sparse.join (Sparse.join passB002P00002_6 passB002P00002_7) (Sparse.join passB002P00002_8 passB002P00003_1)) (Sparse.join (Sparse.join passB002P00003_2 passB002P00003_3) (Sparse.join passB002P00003_4 passB002P00003_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00003_6 (Sparse.join passB002P00003_7 passB002P00003_8)) (Sparse.join (Sparse.join passB002P00004_1 passB002P00004_2) (Sparse.join passB002P00004_3 passB002P00004_4))) (Sparse.join (Sparse.join (Sparse.join passB002P00004_5 passB002P00004_6) (Sparse.join passB002P00004_7 passB002P00004_8)) (Sparse.join (Sparse.join passB002P00005_1 passB002P00005_2) (Sparse.join passB002P00005_3 passB002P00005_4)))) (Sparse.join (Sparse.join (Sparse.join passB002P00005_5 (Sparse.join passB002P00005_6 passB002P00005_7)) (Sparse.join (Sparse.join passB002P00005_8 passB002P00006_1) (Sparse.join passB002P00006_2 passB002P00006_3))) (Sparse.join (Sparse.join (Sparse.join passB002P00006_4 passB002P00006_5) (Sparse.join passB002P00006_6 passB002P00006_7)) (Sparse.join (Sparse.join passB002P00006_8 passB002P00007_1) (Sparse.join passB002P00007_2 passB002P00007_3)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00007_4 (Sparse.join passB002P00007_5 passB002P00007_6)) (Sparse.join (Sparse.join passB002P00007_7 passB002P00007_8) (Sparse.join passB002P00008_1 passB002P00008_2))) (Sparse.join (Sparse.join (Sparse.join passB002P00008_3 passB002P00008_4) (Sparse.join passB002P00008_5 passB002P00008_6)) (Sparse.join (Sparse.join passB002P00008_7 passB002P00008_8) (Sparse.join passB002P00009_1 passB002P00009_2)))) (Sparse.join (Sparse.join (Sparse.join passB002P00009_3 (Sparse.join passB002P00009_4 passB002P00009_5)) (Sparse.join (Sparse.join passB002P00009_6 passB002P00009_7) (Sparse.join passB002P00009_8 passB002P00010_1))) (Sparse.join (Sparse.join (Sparse.join passB002P00010_2 passB002P00010_3) (Sparse.join passB002P00010_4 passB002P00010_5)) (Sparse.join (Sparse.join passB002P00010_6 passB002P00010_7) (Sparse.join passB002P00010_8 passB002P00011_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00011_2 (Sparse.join passB002P00011_3 passB002P00011_4)) (Sparse.join (Sparse.join passB002P00011_5 passB002P00011_6) (Sparse.join passB002P00011_7 passB002P00011_8))) (Sparse.join (Sparse.join (Sparse.join passB002P00012_1 passB002P00012_2) (Sparse.join passB002P00012_3 passB002P00012_4)) (Sparse.join (Sparse.join passB002P00012_5 passB002P00012_6) (Sparse.join passB002P00012_7 passB002P00012_8)))) (Sparse.join (Sparse.join (Sparse.join passB002P00013_1 (Sparse.join passB002P00013_2 passB002P00013_3)) (Sparse.join (Sparse.join passB002P00013_4 passB002P00013_5) (Sparse.join passB002P00013_6 passB002P00013_7))) (Sparse.join (Sparse.join (Sparse.join passB002P00013_8 passB002P00014_1) (Sparse.join passB002P00014_2 passB002P00014_3)) (Sparse.join (Sparse.join passB002P00014_4 passB002P00014_5) (Sparse.join passB002P00014_6 passB002P00014_7))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00014_8 (Sparse.join passB002P00015_1 passB002P00015_2)) (Sparse.join (Sparse.join passB002P00015_3 passB002P00015_4) (Sparse.join passB002P00015_5 passB002P00015_6))) (Sparse.join (Sparse.join (Sparse.join passB002P00015_7 passB002P00015_8) (Sparse.join passB002P00016_1 passB002P00016_2)) (Sparse.join (Sparse.join passB002P00016_3 passB002P00016_4) (Sparse.join passB002P00016_5 passB002P00016_6)))) (Sparse.join (Sparse.join (Sparse.join passB002P00016_7 (Sparse.join passB002P00016_8 passB002P00017_1)) (Sparse.join (Sparse.join passB002P00017_2 passB002P00017_3) (Sparse.join passB002P00017_4 passB002P00017_5))) (Sparse.join (Sparse.join (Sparse.join passB002P00017_6 passB002P00017_7) (Sparse.join passB002P00017_8 passB002P00018_1)) (Sparse.join (Sparse.join passB002P00018_2 passB002P00018_3) (Sparse.join passB002P00018_4 passB002P00018_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00018_6 (Sparse.join passB002P00018_7 passB002P00018_8)) (Sparse.join (Sparse.join passB002P00019_1 passB002P00019_2) (Sparse.join passB002P00019_3 passB002P00019_4))) (Sparse.join (Sparse.join (Sparse.join passB002P00019_5 passB002P00019_6) (Sparse.join passB002P00019_7 passB002P00019_8)) (Sparse.join (Sparse.join passB002P00020_1 passB002P00020_2) (Sparse.join passB002P00020_3 passB002P00020_4)))) (Sparse.join (Sparse.join (Sparse.join passB002P00020_5 (Sparse.join passB002P00020_6 passB002P00020_7)) (Sparse.join (Sparse.join passB002P00020_8 passB002P00021_1) (Sparse.join passB002P00021_2 passB002P00021_3))) (Sparse.join (Sparse.join (Sparse.join passB002P00021_4 passB002P00021_5) (Sparse.join passB002P00021_6 passB002P00021_7)) (Sparse.join (Sparse.join passB002P00021_8 passB002P00022_1) (Sparse.join passB002P00022_2 passB002P00022_3)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00022_4 (Sparse.join passB002P00022_5 passB002P00022_6)) (Sparse.join (Sparse.join passB002P00022_7 passB002P00022_8) (Sparse.join passB002P00023_1 passB002P00023_2))) (Sparse.join (Sparse.join (Sparse.join passB002P00023_3 passB002P00023_4) (Sparse.join passB002P00023_5 passB002P00023_6)) (Sparse.join (Sparse.join passB002P00023_7 passB002P00023_8) (Sparse.join passB002P00024_1 passB002P00024_2)))) (Sparse.join (Sparse.join (Sparse.join passB002P00024_3 (Sparse.join passB002P00024_4 passB002P00024_5)) (Sparse.join (Sparse.join passB002P00024_6 passB002P00024_7) (Sparse.join passB002P00024_8 passB002P00025_1))) (Sparse.join (Sparse.join (Sparse.join passB002P00025_2 passB002P00025_3) (Sparse.join passB002P00025_4 passB002P00025_5)) (Sparse.join (Sparse.join passB002P00025_6 passB002P00025_7) (Sparse.join passB002P00025_8 passB002P00026_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00026_2 (Sparse.join passB002P00026_3 passB002P00026_4)) (Sparse.join (Sparse.join passB002P00026_5 passB002P00026_6) (Sparse.join passB002P00026_7 passB002P00026_8))) (Sparse.join (Sparse.join (Sparse.join passB002P00027_1 passB002P00027_2) (Sparse.join passB002P00027_3 passB002P00027_4)) (Sparse.join (Sparse.join passB002P00027_5 passB002P00027_6) (Sparse.join passB002P00027_7 passB002P00027_8)))) (Sparse.join (Sparse.join (Sparse.join passB002P00028_1 (Sparse.join passB002P00028_2 passB002P00028_3)) (Sparse.join (Sparse.join passB002P00028_4 passB002P00028_5) (Sparse.join passB002P00028_6 passB002P00028_7))) (Sparse.join (Sparse.join (Sparse.join passB002P00028_8 passB002P00029_1) (Sparse.join passB002P00029_2 passB002P00029_3)) (Sparse.join (Sparse.join passB002P00029_4 passB002P00029_5) (Sparse.join passB002P00029_6 passB002P00029_7)))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00029_8 (Sparse.join passB002P00030_1 passB002P00030_2)) (Sparse.join (Sparse.join passB002P00030_3 passB002P00030_4) (Sparse.join passB002P00030_5 passB002P00030_6))) (Sparse.join (Sparse.join passB002P00030_7 (Sparse.join passB002P00030_8 passB002P00031_1)) (Sparse.join (Sparse.join passB002P00031_2 passB002P00031_3) (Sparse.join passB002P00031_4 passB002P00031_5)))) (Sparse.join (Sparse.join (Sparse.join passB002P00031_6 (Sparse.join passB002P00031_7 passB002P00031_8)) (Sparse.join (Sparse.join passB002P00032_1 passB002P00032_2) (Sparse.join passB002P00032_3 passB002P00032_4))) (Sparse.join (Sparse.join (Sparse.join passB002P00032_5 passB002P00032_6) (Sparse.join passB002P00032_7 passB002P00032_8)) (Sparse.join (Sparse.join passB002P00033_1 passB002P00033_2) (Sparse.join passB002P00033_3 passB002P00033_4))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00033_5 (Sparse.join passB002P00033_6 passB002P00033_7)) (Sparse.join (Sparse.join passB002P00033_8 passB002P00034_1) (Sparse.join passB002P00034_2 passB002P00034_3))) (Sparse.join (Sparse.join (Sparse.join passB002P00034_4 passB002P00034_5) (Sparse.join passB002P00034_6 passB002P00034_7)) (Sparse.join (Sparse.join passB002P00034_8 passB002P00035_1) (Sparse.join passB002P00035_2 passB002P00035_3)))) (Sparse.join (Sparse.join (Sparse.join passB002P00035_4 (Sparse.join passB002P00035_5 passB002P00035_6)) (Sparse.join (Sparse.join passB002P00035_7 passB002P00035_8) (Sparse.join passB002P00036_1 passB002P00036_2))) (Sparse.join (Sparse.join (Sparse.join passB002P00036_3 passB002P00036_4) (Sparse.join passB002P00036_5 passB002P00036_6)) (Sparse.join (Sparse.join passB002P00036_7 passB002P00036_8) (Sparse.join passB002P00037_1 passB002P00037_2)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00037_3 (Sparse.join passB002P00037_4 passB002P00037_5)) (Sparse.join (Sparse.join passB002P00037_6 passB002P00037_7) (Sparse.join passB002P00037_8 passB002P00038_1))) (Sparse.join (Sparse.join (Sparse.join passB002P00038_2 passB002P00038_3) (Sparse.join passB002P00038_4 passB002P00038_5)) (Sparse.join (Sparse.join passB002P00038_6 passB002P00038_7) (Sparse.join passB002P00038_8 passB002P00039_1)))) (Sparse.join (Sparse.join (Sparse.join passB002P00039_2 (Sparse.join passB002P00039_3 passB002P00039_4)) (Sparse.join (Sparse.join passB002P00039_5 passB002P00039_6) (Sparse.join passB002P00039_7 passB002P00039_8))) (Sparse.join (Sparse.join (Sparse.join passB002P00040_1 passB002P00040_2) (Sparse.join passB002P00040_3 passB002P00040_4)) (Sparse.join (Sparse.join passB002P00040_5 passB002P00040_6) (Sparse.join passB002P00040_7 passB002P00040_8))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00041_1 (Sparse.join passB002P00041_2 passB002P00041_3)) (Sparse.join (Sparse.join passB002P00041_4 passB002P00041_5) (Sparse.join passB002P00041_6 passB002P00041_7))) (Sparse.join (Sparse.join (Sparse.join passB002P00041_8 passB002P00042_1) (Sparse.join passB002P00042_2 passB002P00042_3)) (Sparse.join (Sparse.join passB002P00042_4 passB002P00042_5) (Sparse.join passB002P00042_6 passB002P00042_7)))) (Sparse.join (Sparse.join (Sparse.join passB002P00042_8 (Sparse.join passB002P00043_1 passB002P00043_2)) (Sparse.join (Sparse.join passB002P00043_3 passB002P00043_4) (Sparse.join passB002P00043_5 passB002P00043_6))) (Sparse.join (Sparse.join (Sparse.join passB002P00043_7 passB002P00043_8) (Sparse.join passB002P00044_1 passB002P00044_2)) (Sparse.join (Sparse.join passB002P00044_3 passB002P00044_4) (Sparse.join passB002P00044_5 passB002P00044_6))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00044_7 (Sparse.join passB002P00044_8 passB002P00045_1)) (Sparse.join (Sparse.join passB002P00045_2 passB002P00045_3) (Sparse.join passB002P00045_4 passB002P00045_5))) (Sparse.join (Sparse.join (Sparse.join passB002P00045_6 passB002P00045_7) (Sparse.join passB002P00045_8 passB002P00046_1)) (Sparse.join (Sparse.join passB002P00046_2 passB002P00046_3) (Sparse.join passB002P00046_4 passB002P00046_5)))) (Sparse.join (Sparse.join (Sparse.join passB002P00046_6 (Sparse.join passB002P00046_7 passB002P00046_8)) (Sparse.join (Sparse.join passB002P00047_1 passB002P00047_2) (Sparse.join passB002P00047_3 passB002P00047_4))) (Sparse.join (Sparse.join (Sparse.join passB002P00047_5 passB002P00047_6) (Sparse.join passB002P00047_7 passB002P00047_8)) (Sparse.join (Sparse.join passB002P00048_1 passB002P00048_2) (Sparse.join passB002P00048_3 passB002P00048_4))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00048_5 (Sparse.join passB002P00048_6 passB002P00048_7)) (Sparse.join (Sparse.join passB002P00048_8 passB002P00049_1) (Sparse.join passB002P00049_2 passB002P00049_3))) (Sparse.join (Sparse.join (Sparse.join passB002P00049_4 passB002P00049_5) (Sparse.join passB002P00049_6 passB002P00049_7)) (Sparse.join (Sparse.join passB002P00049_8 passB002P00050_1) (Sparse.join passB002P00050_2 passB002P00050_3)))) (Sparse.join (Sparse.join (Sparse.join passB002P00050_4 (Sparse.join passB002P00050_5 passB002P00050_6)) (Sparse.join (Sparse.join passB002P00050_7 passB002P00050_8) (Sparse.join passB002P00051_1 passB002P00051_2))) (Sparse.join (Sparse.join (Sparse.join passB002P00051_3 passB002P00051_4) (Sparse.join passB002P00051_5 passB002P00051_6)) (Sparse.join (Sparse.join passB002P00051_7 passB002P00051_8) (Sparse.join passB002P00052_1 passB002P00052_2)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00052_3 (Sparse.join passB002P00052_4 passB002P00052_5)) (Sparse.join (Sparse.join passB002P00052_6 passB002P00052_7) (Sparse.join passB002P00052_8 passB002P00053_1))) (Sparse.join (Sparse.join (Sparse.join passB002P00053_2 passB002P00053_3) (Sparse.join passB002P00053_4 passB002P00053_5)) (Sparse.join (Sparse.join passB002P00053_6 passB002P00053_7) (Sparse.join passB002P00053_8 passB002P00054_1)))) (Sparse.join (Sparse.join (Sparse.join passB002P00054_2 (Sparse.join passB002P00054_3 passB002P00054_4)) (Sparse.join (Sparse.join passB002P00054_5 passB002P00054_6) (Sparse.join passB002P00054_7 passB002P00054_8))) (Sparse.join (Sparse.join (Sparse.join passB002P00055_1 passB002P00055_2) (Sparse.join passB002P00055_3 passB002P00055_4)) (Sparse.join (Sparse.join passB002P00055_5 passB002P00055_6) (Sparse.join passB002P00055_7 passB002P00055_8))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00056_1 (Sparse.join passB002P00056_2 passB002P00056_3)) (Sparse.join (Sparse.join passB002P00056_4 passB002P00056_5) (Sparse.join passB002P00056_6 passB002P00056_7))) (Sparse.join (Sparse.join (Sparse.join passB002P00056_8 passB002P00057_1) (Sparse.join passB002P00057_2 passB002P00057_3)) (Sparse.join (Sparse.join passB002P00057_4 passB002P00057_5) (Sparse.join passB002P00057_6 passB002P00057_7)))) (Sparse.join (Sparse.join (Sparse.join passB002P00057_8 (Sparse.join passB002P00058_1 passB002P00058_2)) (Sparse.join (Sparse.join passB002P00058_3 passB002P00058_4) (Sparse.join passB002P00058_5 passB002P00058_6))) (Sparse.join (Sparse.join (Sparse.join passB002P00058_7 passB002P00058_8) (Sparse.join passB002P00059_1 passB002P00059_2)) (Sparse.join (Sparse.join passB002P00059_3 passB002P00059_4) (Sparse.join passB002P00059_5 passB002P00059_6)))))))))
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 7 rootB003 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB003P00000_1 passB003P00000_2) (Sparse.join passB003P00000_3 passB003P00000_4)) (Sparse.join (Sparse.join passB003P00000_5 passB003P00000_6) (Sparse.join passB003P00000_7 (Sparse.join passB003P00000_8 passB003P00001_1)))) (Sparse.join (Sparse.join (Sparse.join passB003P00001_2 passB003P00001_3) (Sparse.join passB003P00001_4 (Sparse.join passB003P00001_5 passB003P00001_6))) (Sparse.join (Sparse.join passB003P00001_7 passB003P00001_8) (Sparse.join passB003P00002_1 (Sparse.join passB003P00002_2 passB003P00002_3))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB003P00002_4 passB003P00002_5) (Sparse.join passB003P00002_6 (Sparse.join passB003P00002_7 passB003P00002_8))) (Sparse.join (Sparse.join passB003P00003_1 passB003P00003_2) (Sparse.join passB003P00003_3 (Sparse.join passB003P00003_4 passB003P00003_5)))) (Sparse.join (Sparse.join (Sparse.join passB003P00003_6 passB003P00003_7) (Sparse.join passB003P00003_8 (Sparse.join passB003P00004_1 passB003P00004_2))) (Sparse.join (Sparse.join passB003P00004_3 passB003P00004_4) (Sparse.join passB003P00004_5 (Sparse.join passB003P00004_6 passB003P00004_7)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB003P00004_8 passB003P00005_1) (Sparse.join passB003P00005_2 passB003P00005_3)) (Sparse.join (Sparse.join passB003P00005_4 passB003P00005_5) (Sparse.join passB003P00005_6 (Sparse.join passB003P00005_7 passB003P00005_8)))) (Sparse.join (Sparse.join (Sparse.join passB003P00006_1 passB003P00006_2) (Sparse.join passB003P00006_3 (Sparse.join passB003P00006_4 passB003P00006_5))) (Sparse.join (Sparse.join passB003P00006_6 passB003P00006_7) (Sparse.join passB003P00006_8 (Sparse.join passB003P00007_1 passB003P00007_2))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB003P00007_3 passB003P00007_4) (Sparse.join passB003P00007_5 (Sparse.join passB003P00007_6 passB003P00007_7))) (Sparse.join (Sparse.join passB003P00007_8 passB003P00008_1) (Sparse.join passB003P00008_2 (Sparse.join passB003P00008_3 passB003P00008_4)))) (Sparse.join (Sparse.join (Sparse.join passB003P00008_5 passB003P00008_6) (Sparse.join passB003P00008_7 (Sparse.join passB003P00008_8 passB003P00009_1))) (Sparse.join (Sparse.join passB003P00009_2 passB003P00009_3) (Sparse.join passB003P00009_4 (Sparse.join passB003P00009_5 passB003P00009_6))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB003P00009_7 passB003P00009_8) (Sparse.join passB003P00010_1 passB003P00010_2)) (Sparse.join (Sparse.join passB003P00010_3 passB003P00010_4) (Sparse.join passB003P00010_5 (Sparse.join passB003P00010_6 passB003P00010_7)))) (Sparse.join (Sparse.join (Sparse.join passB003P00010_8 passB003P00011_1) (Sparse.join passB003P00011_2 (Sparse.join passB003P00011_3 passB003P00011_4))) (Sparse.join (Sparse.join passB003P00011_5 passB003P00011_6) (Sparse.join passB003P00011_7 (Sparse.join passB003P00011_8 passB003P00012_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB003P00012_2 passB003P00012_3) (Sparse.join passB003P00012_4 (Sparse.join passB003P00012_5 passB003P00012_6))) (Sparse.join (Sparse.join passB003P00012_7 passB003P00012_8) (Sparse.join passB003P00013_1 (Sparse.join passB003P00013_2 passB003P00013_3)))) (Sparse.join (Sparse.join (Sparse.join passB003P00013_4 passB003P00013_5) (Sparse.join passB003P00013_6 (Sparse.join passB003P00013_7 passB003P00013_8))) (Sparse.join (Sparse.join passB003P00014_1 passB003P00014_2) (Sparse.join passB003P00014_3 (Sparse.join passB003P00014_4 passB003P00014_5)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB003P00014_6 passB003P00014_7) (Sparse.join passB003P00014_8 passB003P00015_1)) (Sparse.join (Sparse.join passB003P00015_2 passB003P00015_3) (Sparse.join passB003P00015_4 (Sparse.join passB003P00015_5 passB003P00015_6)))) (Sparse.join (Sparse.join (Sparse.join passB003P00015_7 passB003P00015_8) (Sparse.join passB003P00016_1 (Sparse.join passB003P00016_2 passB003P00016_3))) (Sparse.join (Sparse.join passB003P00016_4 passB003P00016_5) (Sparse.join passB003P00016_6 (Sparse.join passB003P00016_7 passB003P00016_8))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB003P00017_1 passB003P00017_2) (Sparse.join passB003P00017_3 (Sparse.join passB003P00017_4 passB003P00017_5))) (Sparse.join (Sparse.join passB003P00017_6 passB003P00017_7) (Sparse.join passB003P00017_8 (Sparse.join passB003P00018_1 passB003P00018_2)))) (Sparse.join (Sparse.join (Sparse.join passB003P00018_3 passB003P00018_4) (Sparse.join passB003P00018_5 (Sparse.join passB003P00018_6 passB003P00018_7))) (Sparse.join (Sparse.join passB003P00018_8 passB003P00019_1) (Sparse.join passB003P00019_2 (Sparse.join passB003P00019_3 passB003P00019_4))))))))
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 13 rootB006 (Sparse.join (Sparse.join passB006P00000_1 passB006P00000_2) (Sparse.join passB006P00000_3 passB006P00000_4))
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 15 rootB007 (Sparse.join passB007P00000_1 (Sparse.join passB007P00000_2 passB007P00000_3))
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 23 rootB010 (Sparse.join passB010P00000_1 passB010P00000_2)
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 37 rootB013 (Sparse.join passB013P00000_1 (Sparse.join passB013P00000_2 passB013P00000_3))
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 39 rootB014 (Sparse.join passB014P00000_1 passB014P00000_2)
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 77 rootB019 (Sparse.join passB019P00000_1 (Sparse.join passB019P00000_2 passB019P00000_3))
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 79 rootB020 (Sparse.join passB020P00000_1 passB020P00000_2)
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB021 : batchB021.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB025 : batchB025.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 133 rootB025 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB025P00000_1 (Sparse.join passB025P00000_2 passB025P00000_3)) (Sparse.join passB025P00000_4 (Sparse.join passB025P00000_5 passB025P00000_6))) (Sparse.join (Sparse.join passB025P00000_7 (Sparse.join passB025P00000_8 passB025P00001_1)) (Sparse.join passB025P00001_2 (Sparse.join passB025P00001_3 passB025P00001_4)))) (Sparse.join (Sparse.join (Sparse.join passB025P00001_5 (Sparse.join passB025P00001_6 passB025P00001_7)) (Sparse.join passB025P00001_8 (Sparse.join passB025P00002_1 passB025P00002_2))) (Sparse.join (Sparse.join passB025P00002_3 (Sparse.join passB025P00002_4 passB025P00002_5)) (Sparse.join passB025P00002_6 (Sparse.join passB025P00002_7 passB025P00002_8))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB025P00003_1 (Sparse.join passB025P00003_2 passB025P00003_3)) (Sparse.join passB025P00003_4 (Sparse.join passB025P00003_5 passB025P00003_6))) (Sparse.join (Sparse.join passB025P00003_7 (Sparse.join passB025P00003_8 passB025P00004_1)) (Sparse.join passB025P00004_2 (Sparse.join passB025P00004_3 passB025P00004_4)))) (Sparse.join (Sparse.join (Sparse.join passB025P00004_5 (Sparse.join passB025P00004_6 passB025P00004_7)) (Sparse.join passB025P00004_8 (Sparse.join passB025P00005_1 passB025P00005_2))) (Sparse.join (Sparse.join passB025P00005_3 (Sparse.join passB025P00005_4 passB025P00005_5)) (Sparse.join (Sparse.join passB025P00005_6 passB025P00005_7) (Sparse.join passB025P00005_8 passB025P00006_1)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB025P00006_2 (Sparse.join passB025P00006_3 passB025P00006_4)) (Sparse.join passB025P00006_5 (Sparse.join passB025P00006_6 passB025P00006_7))) (Sparse.join (Sparse.join passB025P00006_8 (Sparse.join passB025P00007_1 passB025P00007_2)) (Sparse.join passB025P00007_3 (Sparse.join passB025P00007_4 passB025P00007_5)))) (Sparse.join (Sparse.join (Sparse.join passB025P00007_6 (Sparse.join passB025P00007_7 passB025P00007_8)) (Sparse.join passB025P00008_1 (Sparse.join passB025P00008_2 passB025P00008_3))) (Sparse.join (Sparse.join passB025P00008_4 (Sparse.join passB025P00008_5 passB025P00008_6)) (Sparse.join (Sparse.join passB025P00008_7 passB025P00008_8) (Sparse.join passB025P00009_1 passB025P00009_2))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB025P00009_3 (Sparse.join passB025P00009_4 passB025P00009_5)) (Sparse.join passB025P00009_6 (Sparse.join passB025P00009_7 passB025P00009_8))) (Sparse.join (Sparse.join passB025P00010_1 (Sparse.join passB025P00010_2 passB025P00010_3)) (Sparse.join passB025P00010_4 (Sparse.join passB025P00010_5 passB025P00010_6)))) (Sparse.join (Sparse.join (Sparse.join passB025P00010_7 (Sparse.join passB025P00010_8 passB025P00011_1)) (Sparse.join passB025P00011_2 (Sparse.join passB025P00011_3 passB025P00011_4))) (Sparse.join (Sparse.join passB025P00011_5 (Sparse.join passB025P00011_6 passB025P00011_7)) (Sparse.join (Sparse.join passB025P00011_8 passB025P00012_1) (Sparse.join passB025P00012_2 passB025P00012_3)))))))
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB026 : batchB026.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 135 rootB026 (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB026P00000_1 passB026P00000_2) (Sparse.join passB026P00000_3 (Sparse.join passB026P00000_4 passB026P00000_5))) (Sparse.join (Sparse.join passB026P00000_6 passB026P00000_7) (Sparse.join passB026P00000_8 (Sparse.join passB026P00001_1 passB026P00001_2)))) (Sparse.join (Sparse.join (Sparse.join passB026P00001_3 passB026P00001_4) (Sparse.join passB026P00001_5 (Sparse.join passB026P00001_6 passB026P00001_7))) (Sparse.join (Sparse.join passB026P00001_8 (Sparse.join passB026P00002_1 passB026P00002_2)) (Sparse.join passB026P00002_3 (Sparse.join passB026P00002_4 passB026P00002_5)))))
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB027 : batchB027.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 141 rootB027 (Sparse.join (Sparse.join passB027P00000_1 passB027P00000_2) (Sparse.join passB027P00000_3 passB027P00000_4))
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB028 : batchB028.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 143 rootB028 (Sparse.join passB028P00000_1 passB028P00000_2)
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB029 : batchB029.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB004))) (Sparse.both (Sparse.both passB005 (Sparse.both passB006 passB007)) (Sparse.both passB008 (Sparse.both passB009 passB010)))) (Sparse.both (Sparse.both (Sparse.both passB011 (Sparse.both passB013 passB014)) (Sparse.both passB015 (Sparse.both passB019 passB020))) (Sparse.both (Sparse.both passB021 (Sparse.both passB025 passB026)) (Sparse.both passB027 (Sparse.both passB028 passB029)))))
end NOTTKernel.R01913
namespace NOTTKernel.R01913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,5,13,5],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01913
