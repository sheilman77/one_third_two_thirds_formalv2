module

public import NOTT.KProof.Paged.R09064.L96P8.Setup
public import NOTT.KProof.Paged.R09064.L96P8.Pages00000
public import NOTT.KProof.Paged.R09064.L96P8.Pages00001
public import NOTT.KProof.Paged.R09064.L96P8.Pages00002
public import NOTT.KProof.Paged.R09064.L96P8.Pages00003
public import NOTT.KProof.Paged.R09064.L96P8.Pages00004
public import NOTT.KProof.Paged.R09064.L96P8.Pages00005
public import NOTT.KProof.Paged.R09064.L96P8.Pages00006
public import NOTT.KProof.Paged.R09064.L96P8.Pages00007
public import NOTT.KProof.Paged.R09064.L96P8.Pages00008
public import NOTT.KProof.Paged.R09064.L96P8.Pages00009
public import NOTT.KProof.Paged.R09064.L96P8.Pages00010
public import NOTT.KProof.Paged.R09064.L96P8.Pages00011
public import NOTT.KProof.Paged.R09064.L96P8.Pages00012
public import NOTT.KProof.Paged.R09064.L96P8.Pages00013
public import NOTT.KProof.Paged.R09064.L96P8.Pages00014
public import NOTT.KProof.Paged.R09064.L96P8.Pages00015

@[expose] public section

namespace NOTTKernel.R09064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00000_1 passB000P00000_2) (Sparse.join passB000P00000_3 passB000P00000_4)) (Sparse.join (Sparse.join passB000P00000_5 passB000P00000_6) (Sparse.join passB000P00000_7 (Sparse.join passB000P00000_8 passB000P00001_1)))) (Sparse.join (Sparse.join (Sparse.join passB000P00001_2 passB000P00001_3) (Sparse.join passB000P00001_4 passB000P00001_5)) (Sparse.join (Sparse.join passB000P00001_6 passB000P00001_7) (Sparse.join passB000P00001_8 (Sparse.join passB000P00002_1 passB000P00002_2))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00002_3 passB000P00002_4) (Sparse.join passB000P00002_5 passB000P00002_6)) (Sparse.join (Sparse.join passB000P00002_7 passB000P00002_8) (Sparse.join passB000P00003_1 (Sparse.join passB000P00003_2 passB000P00003_3)))) (Sparse.join (Sparse.join (Sparse.join passB000P00003_4 passB000P00003_5) (Sparse.join passB000P00003_6 (Sparse.join passB000P00003_7 passB000P00003_8))) (Sparse.join (Sparse.join passB000P00004_1 passB000P00004_2) (Sparse.join passB000P00004_3 (Sparse.join passB000P00004_4 passB000P00004_5)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00004_6 passB000P00004_7) (Sparse.join passB000P00004_8 passB000P00005_1)) (Sparse.join (Sparse.join passB000P00005_2 passB000P00005_3) (Sparse.join passB000P00005_4 (Sparse.join passB000P00005_5 passB000P00005_6)))) (Sparse.join (Sparse.join (Sparse.join passB000P00005_7 passB000P00005_8) (Sparse.join passB000P00006_1 (Sparse.join passB000P00006_2 passB000P00006_3))) (Sparse.join (Sparse.join passB000P00006_4 passB000P00006_5) (Sparse.join passB000P00006_6 (Sparse.join passB000P00006_7 passB000P00006_8))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00007_1 passB000P00007_2) (Sparse.join passB000P00007_3 passB000P00007_4)) (Sparse.join (Sparse.join passB000P00007_5 passB000P00007_6) (Sparse.join passB000P00007_7 (Sparse.join passB000P00007_8 passB000P00008_1)))) (Sparse.join (Sparse.join (Sparse.join passB000P00008_2 passB000P00008_3) (Sparse.join passB000P00008_4 (Sparse.join passB000P00008_5 passB000P00008_6))) (Sparse.join (Sparse.join passB000P00008_7 passB000P00008_8) (Sparse.join passB000P00009_1 (Sparse.join passB000P00009_2 passB000P00009_3))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00009_4 passB000P00009_5) (Sparse.join passB000P00009_6 passB000P00009_7)) (Sparse.join (Sparse.join passB000P00009_8 passB000P00010_1) (Sparse.join passB000P00010_2 (Sparse.join passB000P00010_3 passB000P00010_4)))) (Sparse.join (Sparse.join (Sparse.join passB000P00010_5 passB000P00010_6) (Sparse.join passB000P00010_7 (Sparse.join passB000P00010_8 passB000P00011_1))) (Sparse.join (Sparse.join passB000P00011_2 passB000P00011_3) (Sparse.join passB000P00011_4 (Sparse.join passB000P00011_5 passB000P00011_6))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00011_7 passB000P00011_8) (Sparse.join passB000P00012_1 passB000P00012_2)) (Sparse.join (Sparse.join passB000P00012_3 passB000P00012_4) (Sparse.join passB000P00012_5 (Sparse.join passB000P00012_6 passB000P00012_7)))) (Sparse.join (Sparse.join (Sparse.join passB000P00012_8 passB000P00013_1) (Sparse.join passB000P00013_2 (Sparse.join passB000P00013_3 passB000P00013_4))) (Sparse.join (Sparse.join passB000P00013_5 passB000P00013_6) (Sparse.join passB000P00013_7 (Sparse.join passB000P00013_8 passB000P00014_1)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00014_2 passB000P00014_3) (Sparse.join passB000P00014_4 passB000P00014_5)) (Sparse.join (Sparse.join passB000P00014_6 passB000P00014_7) (Sparse.join passB000P00014_8 (Sparse.join passB000P00015_1 passB000P00015_2)))) (Sparse.join (Sparse.join (Sparse.join passB000P00015_3 passB000P00015_4) (Sparse.join passB000P00015_5 (Sparse.join passB000P00015_6 passB000P00015_7))) (Sparse.join (Sparse.join passB000P00015_8 passB000P00016_1) (Sparse.join passB000P00016_2 (Sparse.join passB000P00016_3 passB000P00016_4))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00016_5 passB000P00016_6) (Sparse.join passB000P00016_7 passB000P00016_8)) (Sparse.join (Sparse.join passB000P00017_1 passB000P00017_2) (Sparse.join passB000P00017_3 (Sparse.join passB000P00017_4 passB000P00017_5)))) (Sparse.join (Sparse.join (Sparse.join passB000P00017_6 passB000P00017_7) (Sparse.join passB000P00017_8 (Sparse.join passB000P00018_1 passB000P00018_2))) (Sparse.join (Sparse.join passB000P00018_3 passB000P00018_4) (Sparse.join passB000P00018_5 (Sparse.join passB000P00018_6 passB000P00018_7)))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00018_8 passB000P00019_1) (Sparse.join passB000P00019_2 passB000P00019_3)) (Sparse.join (Sparse.join passB000P00019_4 passB000P00019_5) (Sparse.join passB000P00019_6 (Sparse.join passB000P00019_7 passB000P00019_8)))) (Sparse.join (Sparse.join (Sparse.join passB000P00020_1 passB000P00020_2) (Sparse.join passB000P00020_3 passB000P00020_4)) (Sparse.join (Sparse.join passB000P00020_5 passB000P00020_6) (Sparse.join passB000P00020_7 (Sparse.join passB000P00020_8 passB000P00021_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00021_2 passB000P00021_3) (Sparse.join passB000P00021_4 passB000P00021_5)) (Sparse.join (Sparse.join passB000P00021_6 passB000P00021_7) (Sparse.join passB000P00021_8 (Sparse.join passB000P00022_1 passB000P00022_2)))) (Sparse.join (Sparse.join (Sparse.join passB000P00022_3 passB000P00022_4) (Sparse.join passB000P00022_5 (Sparse.join passB000P00022_6 passB000P00022_7))) (Sparse.join (Sparse.join passB000P00022_8 passB000P00023_1) (Sparse.join passB000P00023_2 (Sparse.join passB000P00023_3 passB000P00023_4)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00023_5 passB000P00023_6) (Sparse.join passB000P00023_7 passB000P00023_8)) (Sparse.join (Sparse.join passB000P00024_1 passB000P00024_2) (Sparse.join passB000P00024_3 (Sparse.join passB000P00024_4 passB000P00024_5)))) (Sparse.join (Sparse.join (Sparse.join passB000P00024_6 passB000P00024_7) (Sparse.join passB000P00024_8 (Sparse.join passB000P00025_1 passB000P00025_2))) (Sparse.join (Sparse.join passB000P00025_3 passB000P00025_4) (Sparse.join passB000P00025_5 (Sparse.join passB000P00025_6 passB000P00025_7))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00025_8 passB000P00026_1) (Sparse.join passB000P00026_2 passB000P00026_3)) (Sparse.join (Sparse.join passB000P00026_4 passB000P00026_5) (Sparse.join passB000P00026_6 (Sparse.join passB000P00026_7 passB000P00026_8)))) (Sparse.join (Sparse.join (Sparse.join passB000P00027_1 passB000P00027_2) (Sparse.join passB000P00027_3 (Sparse.join passB000P00027_4 passB000P00027_5))) (Sparse.join (Sparse.join passB000P00027_6 passB000P00027_7) (Sparse.join passB000P00027_8 (Sparse.join passB000P00028_1 passB000P00028_2))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00028_3 passB000P00028_4) (Sparse.join passB000P00028_5 passB000P00028_6)) (Sparse.join (Sparse.join passB000P00028_7 passB000P00028_8) (Sparse.join passB000P00029_1 (Sparse.join passB000P00029_2 passB000P00029_3)))) (Sparse.join (Sparse.join (Sparse.join passB000P00029_4 passB000P00029_5) (Sparse.join passB000P00029_6 (Sparse.join passB000P00029_7 passB000P00029_8))) (Sparse.join (Sparse.join passB000P00030_1 passB000P00030_2) (Sparse.join passB000P00030_3 (Sparse.join passB000P00030_4 passB000P00030_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00030_6 passB000P00030_7) (Sparse.join passB000P00030_8 passB000P00031_1)) (Sparse.join (Sparse.join passB000P00031_2 passB000P00031_3) (Sparse.join passB000P00031_4 (Sparse.join passB000P00031_5 passB000P00031_6)))) (Sparse.join (Sparse.join (Sparse.join passB000P00031_7 passB000P00031_8) (Sparse.join passB000P00032_1 (Sparse.join passB000P00032_2 passB000P00032_3))) (Sparse.join (Sparse.join passB000P00032_4 passB000P00032_5) (Sparse.join passB000P00032_6 (Sparse.join passB000P00032_7 passB000P00032_8)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00033_1 passB000P00033_2) (Sparse.join passB000P00033_3 passB000P00033_4)) (Sparse.join (Sparse.join passB000P00033_5 passB000P00033_6) (Sparse.join passB000P00033_7 (Sparse.join passB000P00033_8 passB000P00034_1)))) (Sparse.join (Sparse.join (Sparse.join passB000P00034_2 passB000P00034_3) (Sparse.join passB000P00034_4 (Sparse.join passB000P00034_5 passB000P00034_6))) (Sparse.join (Sparse.join passB000P00034_7 passB000P00034_8) (Sparse.join passB000P00035_1 (Sparse.join passB000P00035_2 passB000P00035_3))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00035_4 passB000P00035_5) (Sparse.join passB000P00035_6 passB000P00035_7)) (Sparse.join (Sparse.join passB000P00035_8 passB000P00036_1) (Sparse.join passB000P00036_2 (Sparse.join passB000P00036_3 passB000P00036_4)))) (Sparse.join (Sparse.join (Sparse.join passB000P00036_5 passB000P00036_6) (Sparse.join passB000P00036_7 (Sparse.join passB000P00036_8 passB000P00037_1))) (Sparse.join (Sparse.join passB000P00037_2 passB000P00037_3) (Sparse.join passB000P00037_4 (Sparse.join passB000P00037_5 passB000P00037_6)))))))))
end NOTTKernel.R09064
namespace NOTTKernel.R09064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00000_1 passB001P00000_2) (Sparse.join passB001P00000_3 passB001P00000_4)) (Sparse.join (Sparse.join passB001P00000_5 passB001P00000_6) (Sparse.join passB001P00000_7 (Sparse.join passB001P00000_8 passB001P00001_1)))) (Sparse.join (Sparse.join (Sparse.join passB001P00001_2 passB001P00001_3) (Sparse.join passB001P00001_4 passB001P00001_5)) (Sparse.join (Sparse.join passB001P00001_6 passB001P00001_7) (Sparse.join passB001P00001_8 (Sparse.join passB001P00002_1 passB001P00002_2))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00002_3 passB001P00002_4) (Sparse.join passB001P00002_5 passB001P00002_6)) (Sparse.join (Sparse.join passB001P00002_7 passB001P00002_8) (Sparse.join passB001P00003_1 (Sparse.join passB001P00003_2 passB001P00003_3)))) (Sparse.join (Sparse.join (Sparse.join passB001P00003_4 passB001P00003_5) (Sparse.join passB001P00003_6 passB001P00003_7)) (Sparse.join (Sparse.join passB001P00003_8 passB001P00004_1) (Sparse.join passB001P00004_2 (Sparse.join passB001P00004_3 passB001P00004_4)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00004_5 passB001P00004_6) (Sparse.join passB001P00004_7 passB001P00004_8)) (Sparse.join (Sparse.join passB001P00005_1 passB001P00005_2) (Sparse.join passB001P00005_3 (Sparse.join passB001P00005_4 passB001P00005_5)))) (Sparse.join (Sparse.join (Sparse.join passB001P00005_6 passB001P00005_7) (Sparse.join passB001P00005_8 passB001P00006_1)) (Sparse.join (Sparse.join passB001P00006_2 passB001P00006_3) (Sparse.join passB001P00006_4 (Sparse.join passB001P00006_5 passB001P00006_6))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00006_7 passB001P00006_8) (Sparse.join passB001P00007_1 passB001P00007_2)) (Sparse.join (Sparse.join passB001P00007_3 passB001P00007_4) (Sparse.join passB001P00007_5 (Sparse.join passB001P00007_6 passB001P00007_7)))) (Sparse.join (Sparse.join (Sparse.join passB001P00007_8 passB001P00008_1) (Sparse.join passB001P00008_2 (Sparse.join passB001P00008_3 passB001P00008_4))) (Sparse.join (Sparse.join passB001P00008_5 passB001P00008_6) (Sparse.join passB001P00008_7 (Sparse.join passB001P00008_8 passB001P00009_1))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00009_2 passB001P00009_3) (Sparse.join passB001P00009_4 passB001P00009_5)) (Sparse.join (Sparse.join passB001P00009_6 passB001P00009_7) (Sparse.join passB001P00009_8 (Sparse.join passB001P00010_1 passB001P00010_2)))) (Sparse.join (Sparse.join (Sparse.join passB001P00010_3 passB001P00010_4) (Sparse.join passB001P00010_5 passB001P00010_6)) (Sparse.join (Sparse.join passB001P00010_7 passB001P00010_8) (Sparse.join passB001P00011_1 (Sparse.join passB001P00011_2 passB001P00011_3))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00011_4 passB001P00011_5) (Sparse.join passB001P00011_6 passB001P00011_7)) (Sparse.join (Sparse.join passB001P00011_8 passB001P00012_1) (Sparse.join passB001P00012_2 (Sparse.join passB001P00012_3 passB001P00012_4)))) (Sparse.join (Sparse.join (Sparse.join passB001P00012_5 passB001P00012_6) (Sparse.join passB001P00012_7 passB001P00012_8)) (Sparse.join (Sparse.join passB001P00013_1 passB001P00013_2) (Sparse.join passB001P00013_3 (Sparse.join passB001P00013_4 passB001P00013_5)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00013_6 passB001P00013_7) (Sparse.join passB001P00013_8 passB001P00014_1)) (Sparse.join (Sparse.join passB001P00014_2 passB001P00014_3) (Sparse.join passB001P00014_4 (Sparse.join passB001P00014_5 passB001P00014_6)))) (Sparse.join (Sparse.join (Sparse.join passB001P00014_7 passB001P00014_8) (Sparse.join passB001P00015_1 passB001P00015_2)) (Sparse.join (Sparse.join passB001P00015_3 passB001P00015_4) (Sparse.join passB001P00015_5 (Sparse.join passB001P00015_6 passB001P00015_7))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00015_8 passB001P00016_1) (Sparse.join passB001P00016_2 passB001P00016_3)) (Sparse.join (Sparse.join passB001P00016_4 passB001P00016_5) (Sparse.join passB001P00016_6 (Sparse.join passB001P00016_7 passB001P00016_8)))) (Sparse.join (Sparse.join (Sparse.join passB001P00017_1 passB001P00017_2) (Sparse.join passB001P00017_3 (Sparse.join passB001P00017_4 passB001P00017_5))) (Sparse.join (Sparse.join passB001P00017_6 passB001P00017_7) (Sparse.join passB001P00017_8 (Sparse.join passB001P00018_1 passB001P00018_2)))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00018_3 passB001P00018_4) (Sparse.join passB001P00018_5 passB001P00018_6)) (Sparse.join (Sparse.join passB001P00018_7 passB001P00018_8) (Sparse.join passB001P00019_1 (Sparse.join passB001P00019_2 passB001P00019_3)))) (Sparse.join (Sparse.join (Sparse.join passB001P00019_4 passB001P00019_5) (Sparse.join passB001P00019_6 passB001P00019_7)) (Sparse.join (Sparse.join passB001P00019_8 passB001P00020_1) (Sparse.join passB001P00020_2 (Sparse.join passB001P00020_3 passB001P00020_4))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00020_5 passB001P00020_6) (Sparse.join passB001P00020_7 passB001P00020_8)) (Sparse.join (Sparse.join passB001P00021_1 passB001P00021_2) (Sparse.join passB001P00021_3 (Sparse.join passB001P00021_4 passB001P00021_5)))) (Sparse.join (Sparse.join (Sparse.join passB001P00021_6 passB001P00021_7) (Sparse.join passB001P00021_8 passB001P00022_1)) (Sparse.join (Sparse.join passB001P00022_2 passB001P00022_3) (Sparse.join passB001P00022_4 (Sparse.join passB001P00022_5 passB001P00022_6)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00022_7 passB001P00022_8) (Sparse.join passB001P00023_1 passB001P00023_2)) (Sparse.join (Sparse.join passB001P00023_3 passB001P00023_4) (Sparse.join passB001P00023_5 (Sparse.join passB001P00023_6 passB001P00023_7)))) (Sparse.join (Sparse.join (Sparse.join passB001P00023_8 passB001P00024_1) (Sparse.join passB001P00024_2 passB001P00024_3)) (Sparse.join (Sparse.join passB001P00024_4 passB001P00024_5) (Sparse.join passB001P00024_6 (Sparse.join passB001P00024_7 passB001P00024_8))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00025_1 passB001P00025_2) (Sparse.join passB001P00025_3 passB001P00025_4)) (Sparse.join (Sparse.join passB001P00025_5 passB001P00025_6) (Sparse.join passB001P00025_7 (Sparse.join passB001P00025_8 passB001P00026_1)))) (Sparse.join (Sparse.join (Sparse.join passB001P00026_2 passB001P00026_3) (Sparse.join passB001P00026_4 (Sparse.join passB001P00026_5 passB001P00026_6))) (Sparse.join (Sparse.join passB001P00026_7 passB001P00026_8) (Sparse.join passB001P00027_1 (Sparse.join passB001P00027_2 passB001P00027_3))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00027_4 passB001P00027_5) (Sparse.join passB001P00027_6 passB001P00027_7)) (Sparse.join (Sparse.join passB001P00027_8 passB001P00028_1) (Sparse.join passB001P00028_2 (Sparse.join passB001P00028_3 passB001P00028_4)))) (Sparse.join (Sparse.join (Sparse.join passB001P00028_5 passB001P00028_6) (Sparse.join passB001P00028_7 passB001P00028_8)) (Sparse.join (Sparse.join passB001P00029_1 passB001P00029_2) (Sparse.join passB001P00029_3 (Sparse.join passB001P00029_4 passB001P00029_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00029_6 passB001P00029_7) (Sparse.join passB001P00029_8 passB001P00030_1)) (Sparse.join (Sparse.join passB001P00030_2 passB001P00030_3) (Sparse.join passB001P00030_4 (Sparse.join passB001P00030_5 passB001P00030_6)))) (Sparse.join (Sparse.join (Sparse.join passB001P00030_7 passB001P00030_8) (Sparse.join passB001P00031_1 (Sparse.join passB001P00031_2 passB001P00031_3))) (Sparse.join (Sparse.join passB001P00031_4 passB001P00031_5) (Sparse.join passB001P00031_6 (Sparse.join passB001P00031_7 passB001P00031_8)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00032_1 passB001P00032_2) (Sparse.join passB001P00032_3 passB001P00032_4)) (Sparse.join (Sparse.join passB001P00032_5 passB001P00032_6) (Sparse.join passB001P00032_7 (Sparse.join passB001P00032_8 passB001P00033_1)))) (Sparse.join (Sparse.join (Sparse.join passB001P00033_2 passB001P00033_3) (Sparse.join passB001P00033_4 passB001P00033_5)) (Sparse.join (Sparse.join passB001P00033_6 passB001P00033_7) (Sparse.join passB001P00033_8 (Sparse.join passB001P00034_1 passB001P00034_2))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00034_3 passB001P00034_4) (Sparse.join passB001P00034_5 passB001P00034_6)) (Sparse.join (Sparse.join passB001P00034_7 passB001P00034_8) (Sparse.join passB001P00035_1 (Sparse.join passB001P00035_2 passB001P00035_3)))) (Sparse.join (Sparse.join (Sparse.join passB001P00035_4 passB001P00035_5) (Sparse.join passB001P00035_6 (Sparse.join passB001P00035_7 passB001P00035_8))) (Sparse.join (Sparse.join passB001P00036_1 passB001P00036_2) (Sparse.join passB001P00036_3 (Sparse.join passB001P00036_4 passB001P00036_5)))))))))
end NOTTKernel.R09064
namespace NOTTKernel.R09064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 7 rootB002 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00000_1 passB002P00000_2) (Sparse.join passB002P00000_3 passB002P00000_4)) (Sparse.join (Sparse.join passB002P00000_5 passB002P00000_6) (Sparse.join passB002P00000_7 passB002P00000_8))) (Sparse.join (Sparse.join (Sparse.join passB002P00001_1 passB002P00001_2) (Sparse.join passB002P00001_3 passB002P00001_4)) (Sparse.join (Sparse.join passB002P00001_5 passB002P00001_6) (Sparse.join passB002P00001_7 passB002P00001_8)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00002_1 passB002P00002_2) (Sparse.join passB002P00002_3 passB002P00002_4)) (Sparse.join (Sparse.join passB002P00002_5 passB002P00002_6) (Sparse.join passB002P00002_7 passB002P00002_8))) (Sparse.join (Sparse.join (Sparse.join passB002P00003_1 passB002P00003_2) (Sparse.join passB002P00003_3 passB002P00003_4)) (Sparse.join (Sparse.join passB002P00003_5 passB002P00003_6) (Sparse.join passB002P00003_7 (Sparse.join passB002P00003_8 passB002P00004_1)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00004_2 passB002P00004_3) (Sparse.join passB002P00004_4 passB002P00004_5)) (Sparse.join (Sparse.join passB002P00004_6 passB002P00004_7) (Sparse.join passB002P00004_8 passB002P00005_1))) (Sparse.join (Sparse.join (Sparse.join passB002P00005_2 passB002P00005_3) (Sparse.join passB002P00005_4 passB002P00005_5)) (Sparse.join (Sparse.join passB002P00005_6 passB002P00005_7) (Sparse.join passB002P00005_8 passB002P00006_1)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00006_2 passB002P00006_3) (Sparse.join passB002P00006_4 passB002P00006_5)) (Sparse.join (Sparse.join passB002P00006_6 passB002P00006_7) (Sparse.join passB002P00006_8 passB002P00007_1))) (Sparse.join (Sparse.join (Sparse.join passB002P00007_2 passB002P00007_3) (Sparse.join passB002P00007_4 passB002P00007_5)) (Sparse.join (Sparse.join passB002P00007_6 passB002P00007_7) (Sparse.join passB002P00007_8 (Sparse.join passB002P00008_1 passB002P00008_2))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00008_3 passB002P00008_4) (Sparse.join passB002P00008_5 passB002P00008_6)) (Sparse.join (Sparse.join passB002P00008_7 passB002P00008_8) (Sparse.join passB002P00009_1 passB002P00009_2))) (Sparse.join (Sparse.join (Sparse.join passB002P00009_3 passB002P00009_4) (Sparse.join passB002P00009_5 passB002P00009_6)) (Sparse.join (Sparse.join passB002P00009_7 passB002P00009_8) (Sparse.join passB002P00010_1 passB002P00010_2)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00010_3 passB002P00010_4) (Sparse.join passB002P00010_5 passB002P00010_6)) (Sparse.join (Sparse.join passB002P00010_7 passB002P00010_8) (Sparse.join passB002P00011_1 passB002P00011_2))) (Sparse.join (Sparse.join (Sparse.join passB002P00011_3 passB002P00011_4) (Sparse.join passB002P00011_5 passB002P00011_6)) (Sparse.join (Sparse.join passB002P00011_7 passB002P00011_8) (Sparse.join passB002P00012_1 (Sparse.join passB002P00012_2 passB002P00012_3)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00012_4 passB002P00012_5) (Sparse.join passB002P00012_6 passB002P00012_7)) (Sparse.join (Sparse.join passB002P00012_8 passB002P00013_1) (Sparse.join passB002P00013_2 passB002P00013_3))) (Sparse.join (Sparse.join (Sparse.join passB002P00013_4 passB002P00013_5) (Sparse.join passB002P00013_6 passB002P00013_7)) (Sparse.join (Sparse.join passB002P00013_8 passB002P00014_1) (Sparse.join passB002P00014_2 (Sparse.join passB002P00014_3 passB002P00014_4))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB002P00014_5 passB002P00014_6) (Sparse.join passB002P00014_7 passB002P00014_8)) (Sparse.join (Sparse.join passB002P00015_1 passB002P00015_2) (Sparse.join passB002P00015_3 passB002P00015_4))) (Sparse.join (Sparse.join (Sparse.join passB002P00015_5 passB002P00015_6) (Sparse.join passB002P00015_7 passB002P00015_8)) (Sparse.join (Sparse.join passB002P00016_1 passB002P00016_2) (Sparse.join passB002P00016_3 (Sparse.join passB002P00016_4 passB002P00016_5))))))))
end NOTTKernel.R09064
namespace NOTTKernel.R09064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB003 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB003P00000_1 passB003P00000_2) (Sparse.join passB003P00000_3 (Sparse.join passB003P00000_4 passB003P00000_5))) (Sparse.join (Sparse.join passB003P00000_6 passB003P00000_7) (Sparse.join passB003P00000_8 (Sparse.join passB003P00001_1 passB003P00001_2)))) (Sparse.join (Sparse.join (Sparse.join passB003P00001_3 passB003P00001_4) (Sparse.join passB003P00001_5 (Sparse.join passB003P00001_6 passB003P00001_7))) (Sparse.join (Sparse.join passB003P00001_8 (Sparse.join passB003P00002_1 passB003P00002_2)) (Sparse.join passB003P00002_3 (Sparse.join passB003P00002_4 passB003P00002_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB003P00002_6 passB003P00002_7) (Sparse.join passB003P00002_8 (Sparse.join passB003P00003_1 passB003P00003_2))) (Sparse.join (Sparse.join passB003P00003_3 passB003P00003_4) (Sparse.join passB003P00003_5 (Sparse.join passB003P00003_6 passB003P00003_7)))) (Sparse.join (Sparse.join (Sparse.join passB003P00003_8 passB003P00004_1) (Sparse.join passB003P00004_2 (Sparse.join passB003P00004_3 passB003P00004_4))) (Sparse.join (Sparse.join passB003P00004_5 (Sparse.join passB003P00004_6 passB003P00004_7)) (Sparse.join passB003P00004_8 (Sparse.join passB003P00005_1 passB003P00005_2))))))
end NOTTKernel.R09064
namespace NOTTKernel.R09064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 15 rootB004 (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB004P00000_1 passB004P00000_2) (Sparse.join passB004P00000_3 (Sparse.join passB004P00000_4 passB004P00000_5))) (Sparse.join (Sparse.join passB004P00000_6 (Sparse.join passB004P00000_7 passB004P00000_8)) (Sparse.join passB004P00001_1 (Sparse.join passB004P00001_2 passB004P00001_3)))) (Sparse.join (Sparse.join (Sparse.join passB004P00001_4 passB004P00001_5) (Sparse.join passB004P00001_6 (Sparse.join passB004P00001_7 passB004P00001_8))) (Sparse.join (Sparse.join passB004P00002_1 (Sparse.join passB004P00002_2 passB004P00002_3)) (Sparse.join passB004P00002_4 (Sparse.join passB004P00002_5 passB004P00002_6)))))
end NOTTKernel.R09064
namespace NOTTKernel.R09064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 21 rootB005 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB005P00000_1 passB005P00000_2) (Sparse.join passB005P00000_3 (Sparse.join passB005P00000_4 passB005P00000_5))) (Sparse.join (Sparse.join passB005P00000_6 (Sparse.join passB005P00000_7 passB005P00000_8)) (Sparse.join passB005P00001_1 (Sparse.join passB005P00001_2 passB005P00001_3)))) (Sparse.join (Sparse.join (Sparse.join passB005P00001_4 (Sparse.join passB005P00001_5 passB005P00001_6)) (Sparse.join passB005P00001_7 (Sparse.join passB005P00001_8 passB005P00002_1))) (Sparse.join (Sparse.join passB005P00002_2 (Sparse.join passB005P00002_3 passB005P00002_4)) (Sparse.join passB005P00002_5 (Sparse.join passB005P00002_6 passB005P00002_7))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB005P00002_8 passB005P00003_1) (Sparse.join passB005P00003_2 (Sparse.join passB005P00003_3 passB005P00003_4))) (Sparse.join (Sparse.join passB005P00003_5 (Sparse.join passB005P00003_6 passB005P00003_7)) (Sparse.join passB005P00003_8 (Sparse.join passB005P00004_1 passB005P00004_2)))) (Sparse.join (Sparse.join (Sparse.join passB005P00004_3 (Sparse.join passB005P00004_4 passB005P00004_5)) (Sparse.join passB005P00004_6 (Sparse.join passB005P00004_7 passB005P00004_8))) (Sparse.join (Sparse.join passB005P00005_1 (Sparse.join passB005P00005_2 passB005P00005_3)) (Sparse.join passB005P00005_4 (Sparse.join passB005P00005_5 passB005P00005_6))))))
end NOTTKernel.R09064
namespace NOTTKernel.R09064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 23 rootB006 (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB006P00000_1 passB006P00000_2) (Sparse.join passB006P00000_3 (Sparse.join passB006P00000_4 passB006P00000_5))) (Sparse.join (Sparse.join passB006P00000_6 (Sparse.join passB006P00000_7 passB006P00000_8)) (Sparse.join passB006P00001_1 (Sparse.join passB006P00001_2 passB006P00001_3)))) (Sparse.join (Sparse.join (Sparse.join passB006P00001_4 passB006P00001_5) (Sparse.join passB006P00001_6 (Sparse.join passB006P00001_7 passB006P00001_8))) (Sparse.join (Sparse.join passB006P00002_1 (Sparse.join passB006P00002_2 passB006P00002_3)) (Sparse.join passB006P00002_4 (Sparse.join passB006P00002_5 passB006P00002_6)))))
end NOTTKernel.R09064
namespace NOTTKernel.R09064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 31 rootB007 (Sparse.join (Sparse.join passB007P00000_1 (Sparse.join passB007P00000_2 passB007P00000_3)) (Sparse.join passB007P00000_4 (Sparse.join passB007P00000_5 passB007P00000_6)))
end NOTTKernel.R09064
namespace NOTTKernel.R09064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 47 rootB008 (Sparse.join (Sparse.join passB008P00000_1 (Sparse.join passB008P00000_2 passB008P00000_3)) (Sparse.join (Sparse.join passB008P00000_4 passB008P00000_5) (Sparse.join passB008P00000_6 passB008P00000_7)))
end NOTTKernel.R09064
namespace NOTTKernel.R09064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 63 rootB009 (Sparse.join passB009P00000_1 (Sparse.join passB009P00000_2 passB009P00000_3))
end NOTTKernel.R09064
namespace NOTTKernel.R09064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09064
namespace NOTTKernel.R09064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB022 : batchB022.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 263 rootB022 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB022P00000_1 (Sparse.join passB022P00000_2 passB022P00000_3)) (Sparse.join (Sparse.join passB022P00000_4 passB022P00000_5) (Sparse.join passB022P00000_6 passB022P00000_7))) (Sparse.join (Sparse.join passB022P00000_8 (Sparse.join passB022P00001_1 passB022P00001_2)) (Sparse.join (Sparse.join passB022P00001_3 passB022P00001_4) (Sparse.join passB022P00001_5 passB022P00001_6)))) (Sparse.join (Sparse.join (Sparse.join passB022P00001_7 (Sparse.join passB022P00001_8 passB022P00002_1)) (Sparse.join (Sparse.join passB022P00002_2 passB022P00002_3) (Sparse.join passB022P00002_4 passB022P00002_5))) (Sparse.join (Sparse.join passB022P00002_6 (Sparse.join passB022P00002_7 passB022P00002_8)) (Sparse.join (Sparse.join passB022P00003_1 passB022P00003_2) (Sparse.join passB022P00003_3 passB022P00003_4))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB022P00003_5 (Sparse.join passB022P00003_6 passB022P00003_7)) (Sparse.join (Sparse.join passB022P00003_8 passB022P00004_1) (Sparse.join passB022P00004_2 passB022P00004_3))) (Sparse.join (Sparse.join passB022P00004_4 (Sparse.join passB022P00004_5 passB022P00004_6)) (Sparse.join (Sparse.join passB022P00004_7 passB022P00004_8) (Sparse.join passB022P00005_1 passB022P00005_2)))) (Sparse.join (Sparse.join (Sparse.join passB022P00005_3 (Sparse.join passB022P00005_4 passB022P00005_5)) (Sparse.join (Sparse.join passB022P00005_6 passB022P00005_7) (Sparse.join passB022P00005_8 passB022P00006_1))) (Sparse.join (Sparse.join (Sparse.join passB022P00006_2 passB022P00006_3) (Sparse.join passB022P00006_4 passB022P00006_5)) (Sparse.join (Sparse.join passB022P00006_6 passB022P00006_7) (Sparse.join passB022P00006_8 passB022P00007_1))))))
end NOTTKernel.R09064
namespace NOTTKernel.R09064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB023 : batchB023.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 271 rootB023 (Sparse.join (Sparse.join (Sparse.join passB023P00000_1 (Sparse.join passB023P00000_2 passB023P00000_3)) (Sparse.join passB023P00000_4 (Sparse.join passB023P00000_5 passB023P00000_6))) (Sparse.join (Sparse.join passB023P00000_7 (Sparse.join passB023P00000_8 passB023P00001_1)) (Sparse.join (Sparse.join passB023P00001_2 passB023P00001_3) (Sparse.join passB023P00001_4 passB023P00001_5))))
end NOTTKernel.R09064
namespace NOTTKernel.R09064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB024 : batchB024.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 279 rootB024 (Sparse.join (Sparse.join (Sparse.join passB024P00000_1 passB024P00000_2) (Sparse.join passB024P00000_3 passB024P00000_4)) (Sparse.join (Sparse.join passB024P00000_5 passB024P00000_6) (Sparse.join passB024P00000_7 (Sparse.join passB024P00000_8 passB024P00001_1))))
end NOTTKernel.R09064
namespace NOTTKernel.R09064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB025 : batchB025.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 287 rootB025 (Sparse.join passB025P00000_1 (Sparse.join passB025P00000_2 passB025P00000_3))
end NOTTKernel.R09064
namespace NOTTKernel.R09064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB026 : batchB026.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 303 rootB026 (Sparse.join (Sparse.join passB026P00000_1 passB026P00000_2) (Sparse.join passB026P00000_3 passB026P00000_4))
end NOTTKernel.R09064
namespace NOTTKernel.R09064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB027 : batchB027.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09064
namespace NOTTKernel.R09064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB005) (Sparse.both passB006 passB007))) (Sparse.both (Sparse.both (Sparse.both passB008 passB009) (Sparse.both passB010 passB022)) (Sparse.both (Sparse.both passB023 passB024) (Sparse.both passB025 (Sparse.both passB026 passB027)))))
end NOTTKernel.R09064
namespace NOTTKernel.R09064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,47,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09064
