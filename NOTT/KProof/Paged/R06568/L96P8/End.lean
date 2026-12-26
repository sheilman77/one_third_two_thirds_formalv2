module

public import NOTT.KProof.Paged.R06568.L96P8.Setup
public import NOTT.KProof.Paged.R06568.L96P8.Pages00000
public import NOTT.KProof.Paged.R06568.L96P8.Pages00001
public import NOTT.KProof.Paged.R06568.L96P8.Pages00002
public import NOTT.KProof.Paged.R06568.L96P8.Pages00003
public import NOTT.KProof.Paged.R06568.L96P8.Pages00004
public import NOTT.KProof.Paged.R06568.L96P8.Pages00005
public import NOTT.KProof.Paged.R06568.L96P8.Pages00006
public import NOTT.KProof.Paged.R06568.L96P8.Pages00007
public import NOTT.KProof.Paged.R06568.L96P8.Pages00008
public import NOTT.KProof.Paged.R06568.L96P8.Pages00009
public import NOTT.KProof.Paged.R06568.L96P8.Pages00010
public import NOTT.KProof.Paged.R06568.L96P8.Pages00011

@[expose] public section

namespace NOTTKernel.R06568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00000_1 passB000P00000_2) (Sparse.join passB000P00000_3 passB000P00000_4)) (Sparse.join (Sparse.join passB000P00000_5 passB000P00000_6) (Sparse.join passB000P00000_7 (Sparse.join passB000P00000_8 passB000P00001_1)))) (Sparse.join (Sparse.join (Sparse.join passB000P00001_2 passB000P00001_3) (Sparse.join passB000P00001_4 (Sparse.join passB000P00001_5 passB000P00001_6))) (Sparse.join (Sparse.join passB000P00001_7 passB000P00001_8) (Sparse.join passB000P00002_1 (Sparse.join passB000P00002_2 passB000P00002_3))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00002_4 passB000P00002_5) (Sparse.join passB000P00002_6 (Sparse.join passB000P00002_7 passB000P00002_8))) (Sparse.join (Sparse.join passB000P00003_1 passB000P00003_2) (Sparse.join passB000P00003_3 (Sparse.join passB000P00003_4 passB000P00003_5)))) (Sparse.join (Sparse.join (Sparse.join passB000P00003_6 passB000P00003_7) (Sparse.join passB000P00003_8 (Sparse.join passB000P00004_1 passB000P00004_2))) (Sparse.join (Sparse.join passB000P00004_3 passB000P00004_4) (Sparse.join passB000P00004_5 (Sparse.join passB000P00004_6 passB000P00004_7)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00004_8 passB000P00005_1) (Sparse.join passB000P00005_2 (Sparse.join passB000P00005_3 passB000P00005_4))) (Sparse.join (Sparse.join passB000P00005_5 passB000P00005_6) (Sparse.join passB000P00005_7 (Sparse.join passB000P00005_8 passB000P00006_1)))) (Sparse.join (Sparse.join (Sparse.join passB000P00006_2 passB000P00006_3) (Sparse.join passB000P00006_4 (Sparse.join passB000P00006_5 passB000P00006_6))) (Sparse.join (Sparse.join passB000P00006_7 passB000P00006_8) (Sparse.join passB000P00007_1 (Sparse.join passB000P00007_2 passB000P00007_3))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00007_4 passB000P00007_5) (Sparse.join passB000P00007_6 (Sparse.join passB000P00007_7 passB000P00007_8))) (Sparse.join (Sparse.join passB000P00008_1 passB000P00008_2) (Sparse.join passB000P00008_3 (Sparse.join passB000P00008_4 passB000P00008_5)))) (Sparse.join (Sparse.join (Sparse.join passB000P00008_6 passB000P00008_7) (Sparse.join passB000P00008_8 (Sparse.join passB000P00009_1 passB000P00009_2))) (Sparse.join (Sparse.join passB000P00009_3 passB000P00009_4) (Sparse.join passB000P00009_5 (Sparse.join passB000P00009_6 passB000P00009_7))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00009_8 passB000P00010_1) (Sparse.join passB000P00010_2 passB000P00010_3)) (Sparse.join (Sparse.join passB000P00010_4 passB000P00010_5) (Sparse.join passB000P00010_6 (Sparse.join passB000P00010_7 passB000P00010_8)))) (Sparse.join (Sparse.join (Sparse.join passB000P00011_1 passB000P00011_2) (Sparse.join passB000P00011_3 (Sparse.join passB000P00011_4 passB000P00011_5))) (Sparse.join (Sparse.join passB000P00011_6 passB000P00011_7) (Sparse.join passB000P00011_8 (Sparse.join passB000P00012_1 passB000P00012_2))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00012_3 passB000P00012_4) (Sparse.join passB000P00012_5 (Sparse.join passB000P00012_6 passB000P00012_7))) (Sparse.join (Sparse.join passB000P00012_8 passB000P00013_1) (Sparse.join passB000P00013_2 (Sparse.join passB000P00013_3 passB000P00013_4)))) (Sparse.join (Sparse.join (Sparse.join passB000P00013_5 passB000P00013_6) (Sparse.join passB000P00013_7 (Sparse.join passB000P00013_8 passB000P00014_1))) (Sparse.join (Sparse.join passB000P00014_2 passB000P00014_3) (Sparse.join passB000P00014_4 (Sparse.join passB000P00014_5 passB000P00014_6)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00014_7 passB000P00014_8) (Sparse.join passB000P00015_1 (Sparse.join passB000P00015_2 passB000P00015_3))) (Sparse.join (Sparse.join passB000P00015_4 passB000P00015_5) (Sparse.join passB000P00015_6 (Sparse.join passB000P00015_7 passB000P00015_8)))) (Sparse.join (Sparse.join (Sparse.join passB000P00016_1 passB000P00016_2) (Sparse.join passB000P00016_3 (Sparse.join passB000P00016_4 passB000P00016_5))) (Sparse.join (Sparse.join passB000P00016_6 passB000P00016_7) (Sparse.join passB000P00016_8 (Sparse.join passB000P00017_1 passB000P00017_2))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00017_3 passB000P00017_4) (Sparse.join passB000P00017_5 (Sparse.join passB000P00017_6 passB000P00017_7))) (Sparse.join (Sparse.join passB000P00017_8 passB000P00018_1) (Sparse.join passB000P00018_2 (Sparse.join passB000P00018_3 passB000P00018_4)))) (Sparse.join (Sparse.join (Sparse.join passB000P00018_5 passB000P00018_6) (Sparse.join passB000P00018_7 (Sparse.join passB000P00018_8 passB000P00019_1))) (Sparse.join (Sparse.join passB000P00019_2 passB000P00019_3) (Sparse.join passB000P00019_4 (Sparse.join passB000P00019_5 passB000P00019_6)))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00019_7 passB000P00019_8) (Sparse.join passB000P00020_1 passB000P00020_2)) (Sparse.join (Sparse.join passB000P00020_3 passB000P00020_4) (Sparse.join passB000P00020_5 (Sparse.join passB000P00020_6 passB000P00020_7)))) (Sparse.join (Sparse.join (Sparse.join passB000P00020_8 passB000P00021_1) (Sparse.join passB000P00021_2 (Sparse.join passB000P00021_3 passB000P00021_4))) (Sparse.join (Sparse.join passB000P00021_5 passB000P00021_6) (Sparse.join passB000P00021_7 (Sparse.join passB000P00021_8 passB000P00022_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00022_2 passB000P00022_3) (Sparse.join passB000P00022_4 (Sparse.join passB000P00022_5 passB000P00022_6))) (Sparse.join (Sparse.join passB000P00022_7 passB000P00022_8) (Sparse.join passB000P00023_1 (Sparse.join passB000P00023_2 passB000P00023_3)))) (Sparse.join (Sparse.join (Sparse.join passB000P00023_4 passB000P00023_5) (Sparse.join passB000P00023_6 (Sparse.join passB000P00023_7 passB000P00023_8))) (Sparse.join (Sparse.join passB000P00024_1 passB000P00024_2) (Sparse.join passB000P00024_3 (Sparse.join passB000P00024_4 passB000P00024_5)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00024_6 passB000P00024_7) (Sparse.join passB000P00024_8 (Sparse.join passB000P00025_1 passB000P00025_2))) (Sparse.join (Sparse.join passB000P00025_3 passB000P00025_4) (Sparse.join passB000P00025_5 (Sparse.join passB000P00025_6 passB000P00025_7)))) (Sparse.join (Sparse.join (Sparse.join passB000P00025_8 passB000P00026_1) (Sparse.join passB000P00026_2 (Sparse.join passB000P00026_3 passB000P00026_4))) (Sparse.join (Sparse.join passB000P00026_5 passB000P00026_6) (Sparse.join passB000P00026_7 (Sparse.join passB000P00026_8 passB000P00027_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00027_2 passB000P00027_3) (Sparse.join passB000P00027_4 (Sparse.join passB000P00027_5 passB000P00027_6))) (Sparse.join (Sparse.join passB000P00027_7 passB000P00027_8) (Sparse.join passB000P00028_1 (Sparse.join passB000P00028_2 passB000P00028_3)))) (Sparse.join (Sparse.join (Sparse.join passB000P00028_4 passB000P00028_5) (Sparse.join passB000P00028_6 (Sparse.join passB000P00028_7 passB000P00028_8))) (Sparse.join (Sparse.join passB000P00029_1 passB000P00029_2) (Sparse.join passB000P00029_3 (Sparse.join passB000P00029_4 passB000P00029_5))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00029_6 passB000P00029_7) (Sparse.join passB000P00029_8 passB000P00030_1)) (Sparse.join (Sparse.join passB000P00030_2 passB000P00030_3) (Sparse.join passB000P00030_4 (Sparse.join passB000P00030_5 passB000P00030_6)))) (Sparse.join (Sparse.join (Sparse.join passB000P00030_7 passB000P00030_8) (Sparse.join passB000P00031_1 (Sparse.join passB000P00031_2 passB000P00031_3))) (Sparse.join (Sparse.join passB000P00031_4 passB000P00031_5) (Sparse.join passB000P00031_6 (Sparse.join passB000P00031_7 passB000P00031_8))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00032_1 passB000P00032_2) (Sparse.join passB000P00032_3 (Sparse.join passB000P00032_4 passB000P00032_5))) (Sparse.join (Sparse.join passB000P00032_6 passB000P00032_7) (Sparse.join passB000P00032_8 (Sparse.join passB000P00033_1 passB000P00033_2)))) (Sparse.join (Sparse.join (Sparse.join passB000P00033_3 passB000P00033_4) (Sparse.join passB000P00033_5 (Sparse.join passB000P00033_6 passB000P00033_7))) (Sparse.join (Sparse.join passB000P00033_8 passB000P00034_1) (Sparse.join passB000P00034_2 (Sparse.join passB000P00034_3 passB000P00034_4)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00034_5 passB000P00034_6) (Sparse.join passB000P00034_7 (Sparse.join passB000P00034_8 passB000P00035_1))) (Sparse.join (Sparse.join passB000P00035_2 passB000P00035_3) (Sparse.join passB000P00035_4 (Sparse.join passB000P00035_5 passB000P00035_6)))) (Sparse.join (Sparse.join (Sparse.join passB000P00035_7 passB000P00035_8) (Sparse.join passB000P00036_1 (Sparse.join passB000P00036_2 passB000P00036_3))) (Sparse.join (Sparse.join passB000P00036_4 passB000P00036_5) (Sparse.join passB000P00036_6 (Sparse.join passB000P00036_7 passB000P00036_8))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00037_1 passB000P00037_2) (Sparse.join passB000P00037_3 (Sparse.join passB000P00037_4 passB000P00037_5))) (Sparse.join (Sparse.join passB000P00037_6 passB000P00037_7) (Sparse.join passB000P00037_8 (Sparse.join passB000P00038_1 passB000P00038_2)))) (Sparse.join (Sparse.join (Sparse.join passB000P00038_3 passB000P00038_4) (Sparse.join passB000P00038_5 (Sparse.join passB000P00038_6 passB000P00038_7))) (Sparse.join (Sparse.join passB000P00038_8 passB000P00039_1) (Sparse.join passB000P00039_2 (Sparse.join passB000P00039_3 passB000P00039_4))))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00039_5 passB000P00039_6) (Sparse.join passB000P00039_7 passB000P00039_8)) (Sparse.join (Sparse.join passB000P00040_1 passB000P00040_2) (Sparse.join passB000P00040_3 (Sparse.join passB000P00040_4 passB000P00040_5)))) (Sparse.join (Sparse.join (Sparse.join passB000P00040_6 passB000P00040_7) (Sparse.join passB000P00040_8 (Sparse.join passB000P00041_1 passB000P00041_2))) (Sparse.join (Sparse.join passB000P00041_3 passB000P00041_4) (Sparse.join passB000P00041_5 (Sparse.join passB000P00041_6 passB000P00041_7))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00041_8 passB000P00042_1) (Sparse.join passB000P00042_2 (Sparse.join passB000P00042_3 passB000P00042_4))) (Sparse.join (Sparse.join passB000P00042_5 passB000P00042_6) (Sparse.join passB000P00042_7 (Sparse.join passB000P00042_8 passB000P00043_1)))) (Sparse.join (Sparse.join (Sparse.join passB000P00043_2 passB000P00043_3) (Sparse.join passB000P00043_4 (Sparse.join passB000P00043_5 passB000P00043_6))) (Sparse.join (Sparse.join passB000P00043_7 passB000P00043_8) (Sparse.join passB000P00044_1 (Sparse.join passB000P00044_2 passB000P00044_3)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00044_4 passB000P00044_5) (Sparse.join passB000P00044_6 (Sparse.join passB000P00044_7 passB000P00044_8))) (Sparse.join (Sparse.join passB000P00045_1 passB000P00045_2) (Sparse.join passB000P00045_3 (Sparse.join passB000P00045_4 passB000P00045_5)))) (Sparse.join (Sparse.join (Sparse.join passB000P00045_6 passB000P00045_7) (Sparse.join passB000P00045_8 (Sparse.join passB000P00046_1 passB000P00046_2))) (Sparse.join (Sparse.join passB000P00046_3 passB000P00046_4) (Sparse.join passB000P00046_5 (Sparse.join passB000P00046_6 passB000P00046_7))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00046_8 passB000P00047_1) (Sparse.join passB000P00047_2 (Sparse.join passB000P00047_3 passB000P00047_4))) (Sparse.join (Sparse.join passB000P00047_5 passB000P00047_6) (Sparse.join passB000P00047_7 (Sparse.join passB000P00047_8 passB000P00048_1)))) (Sparse.join (Sparse.join (Sparse.join passB000P00048_2 passB000P00048_3) (Sparse.join passB000P00048_4 (Sparse.join passB000P00048_5 passB000P00048_6))) (Sparse.join (Sparse.join passB000P00048_7 passB000P00048_8) (Sparse.join passB000P00049_1 (Sparse.join passB000P00049_2 passB000P00049_3))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00049_4 passB000P00049_5) (Sparse.join passB000P00049_6 passB000P00049_7)) (Sparse.join (Sparse.join passB000P00049_8 passB000P00050_1) (Sparse.join passB000P00050_2 (Sparse.join passB000P00050_3 passB000P00050_4)))) (Sparse.join (Sparse.join (Sparse.join passB000P00050_5 passB000P00050_6) (Sparse.join passB000P00050_7 (Sparse.join passB000P00050_8 passB000P00051_1))) (Sparse.join (Sparse.join passB000P00051_2 passB000P00051_3) (Sparse.join passB000P00051_4 (Sparse.join passB000P00051_5 passB000P00051_6))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00051_7 passB000P00051_8) (Sparse.join passB000P00052_1 (Sparse.join passB000P00052_2 passB000P00052_3))) (Sparse.join (Sparse.join passB000P00052_4 passB000P00052_5) (Sparse.join passB000P00052_6 (Sparse.join passB000P00052_7 passB000P00052_8)))) (Sparse.join (Sparse.join (Sparse.join passB000P00053_1 passB000P00053_2) (Sparse.join passB000P00053_3 (Sparse.join passB000P00053_4 passB000P00053_5))) (Sparse.join (Sparse.join passB000P00053_6 passB000P00053_7) (Sparse.join passB000P00053_8 (Sparse.join passB000P00054_1 passB000P00054_2)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00054_3 passB000P00054_4) (Sparse.join passB000P00054_5 (Sparse.join passB000P00054_6 passB000P00054_7))) (Sparse.join (Sparse.join passB000P00054_8 passB000P00055_1) (Sparse.join passB000P00055_2 (Sparse.join passB000P00055_3 passB000P00055_4)))) (Sparse.join (Sparse.join (Sparse.join passB000P00055_5 passB000P00055_6) (Sparse.join passB000P00055_7 (Sparse.join passB000P00055_8 passB000P00056_1))) (Sparse.join (Sparse.join passB000P00056_2 passB000P00056_3) (Sparse.join passB000P00056_4 (Sparse.join passB000P00056_5 passB000P00056_6))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00056_7 passB000P00056_8) (Sparse.join passB000P00057_1 (Sparse.join passB000P00057_2 passB000P00057_3))) (Sparse.join (Sparse.join passB000P00057_4 passB000P00057_5) (Sparse.join passB000P00057_6 (Sparse.join passB000P00057_7 passB000P00057_8)))) (Sparse.join (Sparse.join (Sparse.join passB000P00058_1 passB000P00058_2) (Sparse.join passB000P00058_3 (Sparse.join passB000P00058_4 passB000P00058_5))) (Sparse.join (Sparse.join passB000P00058_6 passB000P00058_7) (Sparse.join passB000P00058_8 (Sparse.join passB000P00059_1 passB000P00059_2)))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00059_3 passB000P00059_4) (Sparse.join passB000P00059_5 passB000P00059_6)) (Sparse.join (Sparse.join passB000P00059_7 passB000P00059_8) (Sparse.join passB000P00060_1 (Sparse.join passB000P00060_2 passB000P00060_3)))) (Sparse.join (Sparse.join (Sparse.join passB000P00060_4 passB000P00060_5) (Sparse.join passB000P00060_6 (Sparse.join passB000P00060_7 passB000P00060_8))) (Sparse.join (Sparse.join passB000P00061_1 passB000P00061_2) (Sparse.join passB000P00061_3 (Sparse.join passB000P00061_4 passB000P00061_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00061_6 passB000P00061_7) (Sparse.join passB000P00061_8 (Sparse.join passB000P00062_1 passB000P00062_2))) (Sparse.join (Sparse.join passB000P00062_3 passB000P00062_4) (Sparse.join passB000P00062_5 (Sparse.join passB000P00062_6 passB000P00062_7)))) (Sparse.join (Sparse.join (Sparse.join passB000P00062_8 passB000P00063_1) (Sparse.join passB000P00063_2 (Sparse.join passB000P00063_3 passB000P00063_4))) (Sparse.join (Sparse.join passB000P00063_5 passB000P00063_6) (Sparse.join passB000P00063_7 (Sparse.join passB000P00063_8 passB000P00064_1)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00064_2 passB000P00064_3) (Sparse.join passB000P00064_4 (Sparse.join passB000P00064_5 passB000P00064_6))) (Sparse.join (Sparse.join passB000P00064_7 passB000P00064_8) (Sparse.join passB000P00065_1 (Sparse.join passB000P00065_2 passB000P00065_3)))) (Sparse.join (Sparse.join (Sparse.join passB000P00065_4 passB000P00065_5) (Sparse.join passB000P00065_6 (Sparse.join passB000P00065_7 passB000P00065_8))) (Sparse.join (Sparse.join passB000P00066_1 passB000P00066_2) (Sparse.join passB000P00066_3 (Sparse.join passB000P00066_4 passB000P00066_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00066_6 passB000P00066_7) (Sparse.join passB000P00066_8 (Sparse.join passB000P00067_1 passB000P00067_2))) (Sparse.join (Sparse.join passB000P00067_3 passB000P00067_4) (Sparse.join passB000P00067_5 (Sparse.join passB000P00067_6 passB000P00067_7)))) (Sparse.join (Sparse.join (Sparse.join passB000P00067_8 passB000P00068_1) (Sparse.join passB000P00068_2 (Sparse.join passB000P00068_3 passB000P00068_4))) (Sparse.join (Sparse.join passB000P00068_5 passB000P00068_6) (Sparse.join passB000P00068_7 (Sparse.join passB000P00068_8 passB000P00069_1))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00069_2 passB000P00069_3) (Sparse.join passB000P00069_4 passB000P00069_5)) (Sparse.join (Sparse.join passB000P00069_6 passB000P00069_7) (Sparse.join passB000P00069_8 (Sparse.join passB000P00070_1 passB000P00070_2)))) (Sparse.join (Sparse.join (Sparse.join passB000P00070_3 passB000P00070_4) (Sparse.join passB000P00070_5 (Sparse.join passB000P00070_6 passB000P00070_7))) (Sparse.join (Sparse.join passB000P00070_8 passB000P00071_1) (Sparse.join passB000P00071_2 (Sparse.join passB000P00071_3 passB000P00071_4))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00071_5 passB000P00071_6) (Sparse.join passB000P00071_7 (Sparse.join passB000P00071_8 passB000P00072_1))) (Sparse.join (Sparse.join passB000P00072_2 passB000P00072_3) (Sparse.join passB000P00072_4 (Sparse.join passB000P00072_5 passB000P00072_6)))) (Sparse.join (Sparse.join (Sparse.join passB000P00072_7 passB000P00072_8) (Sparse.join passB000P00073_1 (Sparse.join passB000P00073_2 passB000P00073_3))) (Sparse.join (Sparse.join passB000P00073_4 passB000P00073_5) (Sparse.join passB000P00073_6 (Sparse.join passB000P00073_7 passB000P00073_8)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00074_1 passB000P00074_2) (Sparse.join passB000P00074_3 (Sparse.join passB000P00074_4 passB000P00074_5))) (Sparse.join (Sparse.join passB000P00074_6 passB000P00074_7) (Sparse.join passB000P00074_8 (Sparse.join passB000P00075_1 passB000P00075_2)))) (Sparse.join (Sparse.join (Sparse.join passB000P00075_3 passB000P00075_4) (Sparse.join passB000P00075_5 (Sparse.join passB000P00075_6 passB000P00075_7))) (Sparse.join (Sparse.join passB000P00075_8 passB000P00076_1) (Sparse.join passB000P00076_2 (Sparse.join passB000P00076_3 passB000P00076_4))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00076_5 passB000P00076_6) (Sparse.join passB000P00076_7 (Sparse.join passB000P00076_8 passB000P00077_1))) (Sparse.join (Sparse.join passB000P00077_2 passB000P00077_3) (Sparse.join passB000P00077_4 (Sparse.join passB000P00077_5 passB000P00077_6)))) (Sparse.join (Sparse.join (Sparse.join passB000P00077_7 passB000P00077_8) (Sparse.join passB000P00078_1 (Sparse.join passB000P00078_2 passB000P00078_3))) (Sparse.join (Sparse.join passB000P00078_4 passB000P00078_5) (Sparse.join passB000P00078_6 (Sparse.join passB000P00078_7 passB000P00078_8))))))))))
end NOTTKernel.R06568
namespace NOTTKernel.R06568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB001 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00000_1 passB001P00000_2) (Sparse.join passB001P00000_3 (Sparse.join passB001P00000_4 passB001P00000_5))) (Sparse.join (Sparse.join passB001P00000_6 passB001P00000_7) (Sparse.join passB001P00000_8 (Sparse.join passB001P00001_1 passB001P00001_2)))) (Sparse.join (Sparse.join (Sparse.join passB001P00001_3 passB001P00001_4) (Sparse.join passB001P00001_5 (Sparse.join passB001P00001_6 passB001P00001_7))) (Sparse.join (Sparse.join passB001P00001_8 (Sparse.join passB001P00002_1 passB001P00002_2)) (Sparse.join passB001P00002_3 (Sparse.join passB001P00002_4 passB001P00002_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00002_6 passB001P00002_7) (Sparse.join passB001P00002_8 (Sparse.join passB001P00003_1 passB001P00003_2))) (Sparse.join (Sparse.join passB001P00003_3 passB001P00003_4) (Sparse.join passB001P00003_5 (Sparse.join passB001P00003_6 passB001P00003_7)))) (Sparse.join (Sparse.join (Sparse.join passB001P00003_8 passB001P00004_1) (Sparse.join passB001P00004_2 (Sparse.join passB001P00004_3 passB001P00004_4))) (Sparse.join (Sparse.join passB001P00004_5 (Sparse.join passB001P00004_6 passB001P00004_7)) (Sparse.join passB001P00004_8 (Sparse.join passB001P00005_1 passB001P00005_2)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00005_3 passB001P00005_4) (Sparse.join passB001P00005_5 (Sparse.join passB001P00005_6 passB001P00005_7))) (Sparse.join (Sparse.join passB001P00005_8 passB001P00006_1) (Sparse.join passB001P00006_2 (Sparse.join passB001P00006_3 passB001P00006_4)))) (Sparse.join (Sparse.join (Sparse.join passB001P00006_5 passB001P00006_6) (Sparse.join passB001P00006_7 (Sparse.join passB001P00006_8 passB001P00007_1))) (Sparse.join (Sparse.join passB001P00007_2 (Sparse.join passB001P00007_3 passB001P00007_4)) (Sparse.join passB001P00007_5 (Sparse.join passB001P00007_6 passB001P00007_7))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00007_8 passB001P00008_1) (Sparse.join passB001P00008_2 (Sparse.join passB001P00008_3 passB001P00008_4))) (Sparse.join (Sparse.join passB001P00008_5 passB001P00008_6) (Sparse.join passB001P00008_7 (Sparse.join passB001P00008_8 passB001P00009_1)))) (Sparse.join (Sparse.join (Sparse.join passB001P00009_2 passB001P00009_3) (Sparse.join passB001P00009_4 (Sparse.join passB001P00009_5 passB001P00009_6))) (Sparse.join (Sparse.join passB001P00009_7 (Sparse.join passB001P00009_8 passB001P00010_1)) (Sparse.join passB001P00010_2 (Sparse.join passB001P00010_3 passB001P00010_4)))))))
end NOTTKernel.R06568
namespace NOTTKernel.R06568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R06568
namespace NOTTKernel.R06568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 7 rootB003 (Sparse.join (Sparse.join passB003P00000_1 passB003P00000_2) (Sparse.join passB003P00000_3 passB003P00000_4))
end NOTTKernel.R06568
namespace NOTTKernel.R06568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 9 rootB004 (Sparse.join (Sparse.join passB004P00000_1 passB004P00000_2) (Sparse.join passB004P00000_3 (Sparse.join passB004P00000_4 passB004P00000_5)))
end NOTTKernel.R06568
namespace NOTTKernel.R06568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB005 (Sparse.join (Sparse.join passB005P00000_1 (Sparse.join passB005P00000_2 passB005P00000_3)) (Sparse.join (Sparse.join passB005P00000_4 passB005P00000_5) (Sparse.join passB005P00000_6 passB005P00000_7)))
end NOTTKernel.R06568
namespace NOTTKernel.R06568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06568
namespace NOTTKernel.R06568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 15 rootB007 (Sparse.join passB007P00000_1 passB007P00000_2)
end NOTTKernel.R06568
namespace NOTTKernel.R06568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 23 rootB008 (Sparse.join passB008P00000_1 passB008P00000_2)
end NOTTKernel.R06568
namespace NOTTKernel.R06568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06568
namespace NOTTKernel.R06568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06568
namespace NOTTKernel.R06568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB004))) (Sparse.both (Sparse.both passB005 (Sparse.both passB006 passB007)) (Sparse.both passB008 (Sparse.both passB009 passB011))))
end NOTTKernel.R06568
namespace NOTTKernel.R06568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,31,5],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06568
