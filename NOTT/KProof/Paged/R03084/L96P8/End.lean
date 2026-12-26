module

public import NOTT.KProof.Paged.R03084.L96P8.Setup
public import NOTT.KProof.Paged.R03084.L96P8.Pages00000
public import NOTT.KProof.Paged.R03084.L96P8.Pages00001
public import NOTT.KProof.Paged.R03084.L96P8.Pages00002
public import NOTT.KProof.Paged.R03084.L96P8.Pages00003
public import NOTT.KProof.Paged.R03084.L96P8.Pages00004
public import NOTT.KProof.Paged.R03084.L96P8.Pages00005
public import NOTT.KProof.Paged.R03084.L96P8.Pages00006
public import NOTT.KProof.Paged.R03084.L96P8.Pages00007
public import NOTT.KProof.Paged.R03084.L96P8.Pages00008
public import NOTT.KProof.Paged.R03084.L96P8.Pages00009
public import NOTT.KProof.Paged.R03084.L96P8.Pages00010
public import NOTT.KProof.Paged.R03084.L96P8.Pages00011
public import NOTT.KProof.Paged.R03084.L96P8.Pages00012
public import NOTT.KProof.Paged.R03084.L96P8.Pages00013
public import NOTT.KProof.Paged.R03084.L96P8.Pages00014
public import NOTT.KProof.Paged.R03084.L96P8.Pages00015
public import NOTT.KProof.Paged.R03084.L96P8.Pages00016
public import NOTT.KProof.Paged.R03084.L96P8.Pages00017
public import NOTT.KProof.Paged.R03084.L96P8.Pages00018
public import NOTT.KProof.Paged.R03084.L96P8.Pages00019

@[expose] public section

namespace NOTTKernel.R03084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00000_1 passB000P00000_2) (Sparse.join passB000P00000_3 (Sparse.join passB000P00000_4 passB000P00000_5))) (Sparse.join (Sparse.join passB000P00000_6 (Sparse.join passB000P00000_7 passB000P00000_8)) (Sparse.join passB000P00001_1 (Sparse.join passB000P00001_2 passB000P00001_3)))) (Sparse.join (Sparse.join (Sparse.join passB000P00001_4 (Sparse.join passB000P00001_5 passB000P00001_6)) (Sparse.join passB000P00001_7 (Sparse.join passB000P00001_8 passB000P00002_1))) (Sparse.join (Sparse.join passB000P00002_2 (Sparse.join passB000P00002_3 passB000P00002_4)) (Sparse.join passB000P00002_5 (Sparse.join passB000P00002_6 passB000P00002_7))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00002_8 (Sparse.join passB000P00003_1 passB000P00003_2)) (Sparse.join passB000P00003_3 (Sparse.join passB000P00003_4 passB000P00003_5))) (Sparse.join (Sparse.join passB000P00003_6 (Sparse.join passB000P00003_7 passB000P00003_8)) (Sparse.join passB000P00004_1 (Sparse.join passB000P00004_2 passB000P00004_3)))) (Sparse.join (Sparse.join (Sparse.join passB000P00004_4 (Sparse.join passB000P00004_5 passB000P00004_6)) (Sparse.join passB000P00004_7 (Sparse.join passB000P00004_8 passB000P00005_1))) (Sparse.join (Sparse.join passB000P00005_2 (Sparse.join passB000P00005_3 passB000P00005_4)) (Sparse.join passB000P00005_5 (Sparse.join passB000P00005_6 passB000P00005_7)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00005_8 (Sparse.join passB000P00006_1 passB000P00006_2)) (Sparse.join passB000P00006_3 (Sparse.join passB000P00006_4 passB000P00006_5))) (Sparse.join (Sparse.join passB000P00006_6 (Sparse.join passB000P00006_7 passB000P00006_8)) (Sparse.join passB000P00007_1 (Sparse.join passB000P00007_2 passB000P00007_3)))) (Sparse.join (Sparse.join (Sparse.join passB000P00007_4 (Sparse.join passB000P00007_5 passB000P00007_6)) (Sparse.join passB000P00007_7 (Sparse.join passB000P00007_8 passB000P00008_1))) (Sparse.join (Sparse.join passB000P00008_2 (Sparse.join passB000P00008_3 passB000P00008_4)) (Sparse.join passB000P00008_5 (Sparse.join passB000P00008_6 passB000P00008_7))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00008_8 (Sparse.join passB000P00009_1 passB000P00009_2)) (Sparse.join passB000P00009_3 (Sparse.join passB000P00009_4 passB000P00009_5))) (Sparse.join (Sparse.join passB000P00009_6 (Sparse.join passB000P00009_7 passB000P00009_8)) (Sparse.join passB000P00010_1 (Sparse.join passB000P00010_2 passB000P00010_3)))) (Sparse.join (Sparse.join (Sparse.join passB000P00010_4 (Sparse.join passB000P00010_5 passB000P00010_6)) (Sparse.join passB000P00010_7 (Sparse.join passB000P00010_8 passB000P00011_1))) (Sparse.join (Sparse.join passB000P00011_2 (Sparse.join passB000P00011_3 passB000P00011_4)) (Sparse.join passB000P00011_5 (Sparse.join passB000P00011_6 passB000P00011_7))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00011_8 passB000P00012_1) (Sparse.join passB000P00012_2 (Sparse.join passB000P00012_3 passB000P00012_4))) (Sparse.join (Sparse.join passB000P00012_5 (Sparse.join passB000P00012_6 passB000P00012_7)) (Sparse.join passB000P00012_8 (Sparse.join passB000P00013_1 passB000P00013_2)))) (Sparse.join (Sparse.join (Sparse.join passB000P00013_3 (Sparse.join passB000P00013_4 passB000P00013_5)) (Sparse.join passB000P00013_6 (Sparse.join passB000P00013_7 passB000P00013_8))) (Sparse.join (Sparse.join passB000P00014_1 (Sparse.join passB000P00014_2 passB000P00014_3)) (Sparse.join passB000P00014_4 (Sparse.join passB000P00014_5 passB000P00014_6))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00014_7 (Sparse.join passB000P00014_8 passB000P00015_1)) (Sparse.join passB000P00015_2 (Sparse.join passB000P00015_3 passB000P00015_4))) (Sparse.join (Sparse.join passB000P00015_5 (Sparse.join passB000P00015_6 passB000P00015_7)) (Sparse.join passB000P00015_8 (Sparse.join passB000P00016_1 passB000P00016_2)))) (Sparse.join (Sparse.join (Sparse.join passB000P00016_3 (Sparse.join passB000P00016_4 passB000P00016_5)) (Sparse.join passB000P00016_6 (Sparse.join passB000P00016_7 passB000P00016_8))) (Sparse.join (Sparse.join passB000P00017_1 (Sparse.join passB000P00017_2 passB000P00017_3)) (Sparse.join passB000P00017_4 (Sparse.join passB000P00017_5 passB000P00017_6)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00017_7 (Sparse.join passB000P00017_8 passB000P00018_1)) (Sparse.join passB000P00018_2 (Sparse.join passB000P00018_3 passB000P00018_4))) (Sparse.join (Sparse.join passB000P00018_5 (Sparse.join passB000P00018_6 passB000P00018_7)) (Sparse.join passB000P00018_8 (Sparse.join passB000P00019_1 passB000P00019_2)))) (Sparse.join (Sparse.join (Sparse.join passB000P00019_3 (Sparse.join passB000P00019_4 passB000P00019_5)) (Sparse.join passB000P00019_6 (Sparse.join passB000P00019_7 passB000P00019_8))) (Sparse.join (Sparse.join passB000P00020_1 (Sparse.join passB000P00020_2 passB000P00020_3)) (Sparse.join passB000P00020_4 (Sparse.join passB000P00020_5 passB000P00020_6))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00020_7 (Sparse.join passB000P00020_8 passB000P00021_1)) (Sparse.join passB000P00021_2 (Sparse.join passB000P00021_3 passB000P00021_4))) (Sparse.join (Sparse.join passB000P00021_5 (Sparse.join passB000P00021_6 passB000P00021_7)) (Sparse.join passB000P00021_8 (Sparse.join passB000P00022_1 passB000P00022_2)))) (Sparse.join (Sparse.join (Sparse.join passB000P00022_3 (Sparse.join passB000P00022_4 passB000P00022_5)) (Sparse.join passB000P00022_6 (Sparse.join passB000P00022_7 passB000P00022_8))) (Sparse.join (Sparse.join passB000P00023_1 (Sparse.join passB000P00023_2 passB000P00023_3)) (Sparse.join passB000P00023_4 (Sparse.join passB000P00023_5 passB000P00023_6)))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00023_7 passB000P00023_8) (Sparse.join passB000P00024_1 (Sparse.join passB000P00024_2 passB000P00024_3))) (Sparse.join (Sparse.join passB000P00024_4 (Sparse.join passB000P00024_5 passB000P00024_6)) (Sparse.join passB000P00024_7 (Sparse.join passB000P00024_8 passB000P00025_1)))) (Sparse.join (Sparse.join (Sparse.join passB000P00025_2 (Sparse.join passB000P00025_3 passB000P00025_4)) (Sparse.join passB000P00025_5 (Sparse.join passB000P00025_6 passB000P00025_7))) (Sparse.join (Sparse.join passB000P00025_8 (Sparse.join passB000P00026_1 passB000P00026_2)) (Sparse.join passB000P00026_3 (Sparse.join passB000P00026_4 passB000P00026_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00026_6 (Sparse.join passB000P00026_7 passB000P00026_8)) (Sparse.join passB000P00027_1 (Sparse.join passB000P00027_2 passB000P00027_3))) (Sparse.join (Sparse.join passB000P00027_4 (Sparse.join passB000P00027_5 passB000P00027_6)) (Sparse.join passB000P00027_7 (Sparse.join passB000P00027_8 passB000P00028_1)))) (Sparse.join (Sparse.join (Sparse.join passB000P00028_2 (Sparse.join passB000P00028_3 passB000P00028_4)) (Sparse.join passB000P00028_5 (Sparse.join passB000P00028_6 passB000P00028_7))) (Sparse.join (Sparse.join passB000P00028_8 (Sparse.join passB000P00029_1 passB000P00029_2)) (Sparse.join passB000P00029_3 (Sparse.join passB000P00029_4 passB000P00029_5)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00029_6 (Sparse.join passB000P00029_7 passB000P00029_8)) (Sparse.join passB000P00030_1 (Sparse.join passB000P00030_2 passB000P00030_3))) (Sparse.join (Sparse.join passB000P00030_4 (Sparse.join passB000P00030_5 passB000P00030_6)) (Sparse.join passB000P00030_7 (Sparse.join passB000P00030_8 passB000P00031_1)))) (Sparse.join (Sparse.join (Sparse.join passB000P00031_2 (Sparse.join passB000P00031_3 passB000P00031_4)) (Sparse.join passB000P00031_5 (Sparse.join passB000P00031_6 passB000P00031_7))) (Sparse.join (Sparse.join passB000P00031_8 (Sparse.join passB000P00032_1 passB000P00032_2)) (Sparse.join passB000P00032_3 (Sparse.join passB000P00032_4 passB000P00032_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00032_6 (Sparse.join passB000P00032_7 passB000P00032_8)) (Sparse.join passB000P00033_1 (Sparse.join passB000P00033_2 passB000P00033_3))) (Sparse.join (Sparse.join passB000P00033_4 (Sparse.join passB000P00033_5 passB000P00033_6)) (Sparse.join passB000P00033_7 (Sparse.join passB000P00033_8 passB000P00034_1)))) (Sparse.join (Sparse.join (Sparse.join passB000P00034_2 (Sparse.join passB000P00034_3 passB000P00034_4)) (Sparse.join passB000P00034_5 (Sparse.join passB000P00034_6 passB000P00034_7))) (Sparse.join (Sparse.join passB000P00034_8 (Sparse.join passB000P00035_1 passB000P00035_2)) (Sparse.join passB000P00035_3 (Sparse.join passB000P00035_4 passB000P00035_5))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00035_6 passB000P00035_7) (Sparse.join passB000P00035_8 (Sparse.join passB000P00036_1 passB000P00036_2))) (Sparse.join (Sparse.join passB000P00036_3 (Sparse.join passB000P00036_4 passB000P00036_5)) (Sparse.join passB000P00036_6 (Sparse.join passB000P00036_7 passB000P00036_8)))) (Sparse.join (Sparse.join (Sparse.join passB000P00037_1 (Sparse.join passB000P00037_2 passB000P00037_3)) (Sparse.join passB000P00037_4 (Sparse.join passB000P00037_5 passB000P00037_6))) (Sparse.join (Sparse.join passB000P00037_7 (Sparse.join passB000P00037_8 passB000P00038_1)) (Sparse.join passB000P00038_2 (Sparse.join passB000P00038_3 passB000P00038_4))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00038_5 (Sparse.join passB000P00038_6 passB000P00038_7)) (Sparse.join passB000P00038_8 (Sparse.join passB000P00039_1 passB000P00039_2))) (Sparse.join (Sparse.join passB000P00039_3 (Sparse.join passB000P00039_4 passB000P00039_5)) (Sparse.join passB000P00039_6 (Sparse.join passB000P00039_7 passB000P00039_8)))) (Sparse.join (Sparse.join (Sparse.join passB000P00040_1 (Sparse.join passB000P00040_2 passB000P00040_3)) (Sparse.join passB000P00040_4 (Sparse.join passB000P00040_5 passB000P00040_6))) (Sparse.join (Sparse.join passB000P00040_7 (Sparse.join passB000P00040_8 passB000P00041_1)) (Sparse.join passB000P00041_2 (Sparse.join passB000P00041_3 passB000P00041_4)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00041_5 (Sparse.join passB000P00041_6 passB000P00041_7)) (Sparse.join passB000P00041_8 (Sparse.join passB000P00042_1 passB000P00042_2))) (Sparse.join (Sparse.join passB000P00042_3 (Sparse.join passB000P00042_4 passB000P00042_5)) (Sparse.join passB000P00042_6 (Sparse.join passB000P00042_7 passB000P00042_8)))) (Sparse.join (Sparse.join (Sparse.join passB000P00043_1 (Sparse.join passB000P00043_2 passB000P00043_3)) (Sparse.join passB000P00043_4 (Sparse.join passB000P00043_5 passB000P00043_6))) (Sparse.join (Sparse.join passB000P00043_7 (Sparse.join passB000P00043_8 passB000P00044_1)) (Sparse.join passB000P00044_2 (Sparse.join passB000P00044_3 passB000P00044_4))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00044_5 (Sparse.join passB000P00044_6 passB000P00044_7)) (Sparse.join passB000P00044_8 (Sparse.join passB000P00045_1 passB000P00045_2))) (Sparse.join (Sparse.join passB000P00045_3 (Sparse.join passB000P00045_4 passB000P00045_5)) (Sparse.join passB000P00045_6 (Sparse.join passB000P00045_7 passB000P00045_8)))) (Sparse.join (Sparse.join (Sparse.join passB000P00046_1 (Sparse.join passB000P00046_2 passB000P00046_3)) (Sparse.join passB000P00046_4 (Sparse.join passB000P00046_5 passB000P00046_6))) (Sparse.join (Sparse.join passB000P00046_7 (Sparse.join passB000P00046_8 passB000P00047_1)) (Sparse.join passB000P00047_2 (Sparse.join passB000P00047_3 passB000P00047_4))))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00047_5 passB000P00047_6) (Sparse.join passB000P00047_7 (Sparse.join passB000P00047_8 passB000P00048_1))) (Sparse.join (Sparse.join passB000P00048_2 (Sparse.join passB000P00048_3 passB000P00048_4)) (Sparse.join passB000P00048_5 (Sparse.join passB000P00048_6 passB000P00048_7)))) (Sparse.join (Sparse.join (Sparse.join passB000P00048_8 (Sparse.join passB000P00049_1 passB000P00049_2)) (Sparse.join passB000P00049_3 (Sparse.join passB000P00049_4 passB000P00049_5))) (Sparse.join (Sparse.join passB000P00049_6 (Sparse.join passB000P00049_7 passB000P00049_8)) (Sparse.join passB000P00050_1 (Sparse.join passB000P00050_2 passB000P00050_3))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00050_4 (Sparse.join passB000P00050_5 passB000P00050_6)) (Sparse.join passB000P00050_7 (Sparse.join passB000P00050_8 passB000P00051_1))) (Sparse.join (Sparse.join passB000P00051_2 (Sparse.join passB000P00051_3 passB000P00051_4)) (Sparse.join passB000P00051_5 (Sparse.join passB000P00051_6 passB000P00051_7)))) (Sparse.join (Sparse.join (Sparse.join passB000P00051_8 (Sparse.join passB000P00052_1 passB000P00052_2)) (Sparse.join passB000P00052_3 (Sparse.join passB000P00052_4 passB000P00052_5))) (Sparse.join (Sparse.join passB000P00052_6 (Sparse.join passB000P00052_7 passB000P00052_8)) (Sparse.join passB000P00053_1 (Sparse.join passB000P00053_2 passB000P00053_3)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00053_4 (Sparse.join passB000P00053_5 passB000P00053_6)) (Sparse.join passB000P00053_7 (Sparse.join passB000P00053_8 passB000P00054_1))) (Sparse.join (Sparse.join passB000P00054_2 (Sparse.join passB000P00054_3 passB000P00054_4)) (Sparse.join passB000P00054_5 (Sparse.join passB000P00054_6 passB000P00054_7)))) (Sparse.join (Sparse.join (Sparse.join passB000P00054_8 (Sparse.join passB000P00055_1 passB000P00055_2)) (Sparse.join passB000P00055_3 (Sparse.join passB000P00055_4 passB000P00055_5))) (Sparse.join (Sparse.join passB000P00055_6 (Sparse.join passB000P00055_7 passB000P00055_8)) (Sparse.join passB000P00056_1 (Sparse.join passB000P00056_2 passB000P00056_3))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00056_4 (Sparse.join passB000P00056_5 passB000P00056_6)) (Sparse.join passB000P00056_7 (Sparse.join passB000P00056_8 passB000P00057_1))) (Sparse.join (Sparse.join passB000P00057_2 (Sparse.join passB000P00057_3 passB000P00057_4)) (Sparse.join passB000P00057_5 (Sparse.join passB000P00057_6 passB000P00057_7)))) (Sparse.join (Sparse.join (Sparse.join passB000P00057_8 (Sparse.join passB000P00058_1 passB000P00058_2)) (Sparse.join passB000P00058_3 (Sparse.join passB000P00058_4 passB000P00058_5))) (Sparse.join (Sparse.join passB000P00058_6 (Sparse.join passB000P00058_7 passB000P00058_8)) (Sparse.join passB000P00059_1 (Sparse.join passB000P00059_2 passB000P00059_3))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00059_4 passB000P00059_5) (Sparse.join passB000P00059_6 (Sparse.join passB000P00059_7 passB000P00059_8))) (Sparse.join (Sparse.join passB000P00060_1 (Sparse.join passB000P00060_2 passB000P00060_3)) (Sparse.join passB000P00060_4 (Sparse.join passB000P00060_5 passB000P00060_6)))) (Sparse.join (Sparse.join (Sparse.join passB000P00060_7 (Sparse.join passB000P00060_8 passB000P00061_1)) (Sparse.join passB000P00061_2 (Sparse.join passB000P00061_3 passB000P00061_4))) (Sparse.join (Sparse.join passB000P00061_5 (Sparse.join passB000P00061_6 passB000P00061_7)) (Sparse.join passB000P00061_8 (Sparse.join passB000P00062_1 passB000P00062_2))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00062_3 (Sparse.join passB000P00062_4 passB000P00062_5)) (Sparse.join passB000P00062_6 (Sparse.join passB000P00062_7 passB000P00062_8))) (Sparse.join (Sparse.join passB000P00063_1 (Sparse.join passB000P00063_2 passB000P00063_3)) (Sparse.join passB000P00063_4 (Sparse.join passB000P00063_5 passB000P00063_6)))) (Sparse.join (Sparse.join (Sparse.join passB000P00063_7 (Sparse.join passB000P00063_8 passB000P00064_1)) (Sparse.join passB000P00064_2 (Sparse.join passB000P00064_3 passB000P00064_4))) (Sparse.join (Sparse.join passB000P00064_5 (Sparse.join passB000P00064_6 passB000P00064_7)) (Sparse.join passB000P00064_8 (Sparse.join passB000P00065_1 passB000P00065_2)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00065_3 (Sparse.join passB000P00065_4 passB000P00065_5)) (Sparse.join passB000P00065_6 (Sparse.join passB000P00065_7 passB000P00065_8))) (Sparse.join (Sparse.join passB000P00066_1 (Sparse.join passB000P00066_2 passB000P00066_3)) (Sparse.join passB000P00066_4 (Sparse.join passB000P00066_5 passB000P00066_6)))) (Sparse.join (Sparse.join (Sparse.join passB000P00066_7 (Sparse.join passB000P00066_8 passB000P00067_1)) (Sparse.join passB000P00067_2 (Sparse.join passB000P00067_3 passB000P00067_4))) (Sparse.join (Sparse.join passB000P00067_5 (Sparse.join passB000P00067_6 passB000P00067_7)) (Sparse.join passB000P00067_8 (Sparse.join passB000P00068_1 passB000P00068_2))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00068_3 (Sparse.join passB000P00068_4 passB000P00068_5)) (Sparse.join passB000P00068_6 (Sparse.join passB000P00068_7 passB000P00068_8))) (Sparse.join (Sparse.join passB000P00069_1 (Sparse.join passB000P00069_2 passB000P00069_3)) (Sparse.join passB000P00069_4 (Sparse.join passB000P00069_5 passB000P00069_6)))) (Sparse.join (Sparse.join (Sparse.join passB000P00069_7 (Sparse.join passB000P00069_8 passB000P00070_1)) (Sparse.join passB000P00070_2 (Sparse.join passB000P00070_3 passB000P00070_4))) (Sparse.join (Sparse.join passB000P00070_5 (Sparse.join passB000P00070_6 passB000P00070_7)) (Sparse.join passB000P00070_8 (Sparse.join passB000P00071_1 passB000P00071_2)))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00071_3 passB000P00071_4) (Sparse.join passB000P00071_5 (Sparse.join passB000P00071_6 passB000P00071_7))) (Sparse.join (Sparse.join passB000P00071_8 (Sparse.join passB000P00072_1 passB000P00072_2)) (Sparse.join passB000P00072_3 (Sparse.join passB000P00072_4 passB000P00072_5)))) (Sparse.join (Sparse.join (Sparse.join passB000P00072_6 (Sparse.join passB000P00072_7 passB000P00072_8)) (Sparse.join passB000P00073_1 (Sparse.join passB000P00073_2 passB000P00073_3))) (Sparse.join (Sparse.join passB000P00073_4 (Sparse.join passB000P00073_5 passB000P00073_6)) (Sparse.join passB000P00073_7 (Sparse.join passB000P00073_8 passB000P00074_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00074_2 (Sparse.join passB000P00074_3 passB000P00074_4)) (Sparse.join passB000P00074_5 (Sparse.join passB000P00074_6 passB000P00074_7))) (Sparse.join (Sparse.join passB000P00074_8 (Sparse.join passB000P00075_1 passB000P00075_2)) (Sparse.join passB000P00075_3 (Sparse.join passB000P00075_4 passB000P00075_5)))) (Sparse.join (Sparse.join (Sparse.join passB000P00075_6 (Sparse.join passB000P00075_7 passB000P00075_8)) (Sparse.join passB000P00076_1 (Sparse.join passB000P00076_2 passB000P00076_3))) (Sparse.join (Sparse.join passB000P00076_4 (Sparse.join passB000P00076_5 passB000P00076_6)) (Sparse.join passB000P00076_7 (Sparse.join passB000P00076_8 passB000P00077_1)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00077_2 (Sparse.join passB000P00077_3 passB000P00077_4)) (Sparse.join passB000P00077_5 (Sparse.join passB000P00077_6 passB000P00077_7))) (Sparse.join (Sparse.join passB000P00077_8 (Sparse.join passB000P00078_1 passB000P00078_2)) (Sparse.join passB000P00078_3 (Sparse.join passB000P00078_4 passB000P00078_5)))) (Sparse.join (Sparse.join (Sparse.join passB000P00078_6 (Sparse.join passB000P00078_7 passB000P00078_8)) (Sparse.join passB000P00079_1 (Sparse.join passB000P00079_2 passB000P00079_3))) (Sparse.join (Sparse.join passB000P00079_4 (Sparse.join passB000P00079_5 passB000P00079_6)) (Sparse.join passB000P00079_7 (Sparse.join passB000P00079_8 passB000P00080_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00080_2 (Sparse.join passB000P00080_3 passB000P00080_4)) (Sparse.join passB000P00080_5 (Sparse.join passB000P00080_6 passB000P00080_7))) (Sparse.join (Sparse.join passB000P00080_8 (Sparse.join passB000P00081_1 passB000P00081_2)) (Sparse.join passB000P00081_3 (Sparse.join passB000P00081_4 passB000P00081_5)))) (Sparse.join (Sparse.join (Sparse.join passB000P00081_6 (Sparse.join passB000P00081_7 passB000P00081_8)) (Sparse.join passB000P00082_1 (Sparse.join passB000P00082_2 passB000P00082_3))) (Sparse.join (Sparse.join passB000P00082_4 (Sparse.join passB000P00082_5 passB000P00082_6)) (Sparse.join passB000P00082_7 (Sparse.join passB000P00082_8 passB000P00083_1))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00083_2 (Sparse.join passB000P00083_3 passB000P00083_4)) (Sparse.join passB000P00083_5 (Sparse.join passB000P00083_6 passB000P00083_7))) (Sparse.join (Sparse.join passB000P00083_8 (Sparse.join passB000P00084_1 passB000P00084_2)) (Sparse.join passB000P00084_3 (Sparse.join passB000P00084_4 passB000P00084_5)))) (Sparse.join (Sparse.join (Sparse.join passB000P00084_6 (Sparse.join passB000P00084_7 passB000P00084_8)) (Sparse.join passB000P00085_1 (Sparse.join passB000P00085_2 passB000P00085_3))) (Sparse.join (Sparse.join passB000P00085_4 (Sparse.join passB000P00085_5 passB000P00085_6)) (Sparse.join passB000P00085_7 (Sparse.join passB000P00085_8 passB000P00086_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00086_2 (Sparse.join passB000P00086_3 passB000P00086_4)) (Sparse.join passB000P00086_5 (Sparse.join passB000P00086_6 passB000P00086_7))) (Sparse.join (Sparse.join passB000P00086_8 (Sparse.join passB000P00087_1 passB000P00087_2)) (Sparse.join passB000P00087_3 (Sparse.join passB000P00087_4 passB000P00087_5)))) (Sparse.join (Sparse.join (Sparse.join passB000P00087_6 (Sparse.join passB000P00087_7 passB000P00087_8)) (Sparse.join passB000P00088_1 (Sparse.join passB000P00088_2 passB000P00088_3))) (Sparse.join (Sparse.join passB000P00088_4 (Sparse.join passB000P00088_5 passB000P00088_6)) (Sparse.join passB000P00088_7 (Sparse.join passB000P00088_8 passB000P00089_1)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00089_2 (Sparse.join passB000P00089_3 passB000P00089_4)) (Sparse.join passB000P00089_5 (Sparse.join passB000P00089_6 passB000P00089_7))) (Sparse.join (Sparse.join passB000P00089_8 (Sparse.join passB000P00090_1 passB000P00090_2)) (Sparse.join passB000P00090_3 (Sparse.join passB000P00090_4 passB000P00090_5)))) (Sparse.join (Sparse.join (Sparse.join passB000P00090_6 (Sparse.join passB000P00090_7 passB000P00090_8)) (Sparse.join passB000P00091_1 (Sparse.join passB000P00091_2 passB000P00091_3))) (Sparse.join (Sparse.join passB000P00091_4 (Sparse.join passB000P00091_5 passB000P00091_6)) (Sparse.join passB000P00091_7 (Sparse.join passB000P00091_8 passB000P00092_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00092_2 (Sparse.join passB000P00092_3 passB000P00092_4)) (Sparse.join passB000P00092_5 (Sparse.join passB000P00092_6 passB000P00092_7))) (Sparse.join (Sparse.join passB000P00092_8 (Sparse.join passB000P00093_1 passB000P00093_2)) (Sparse.join passB000P00093_3 (Sparse.join passB000P00093_4 passB000P00093_5)))) (Sparse.join (Sparse.join (Sparse.join passB000P00093_6 (Sparse.join passB000P00093_7 passB000P00093_8)) (Sparse.join passB000P00094_1 (Sparse.join passB000P00094_2 passB000P00094_3))) (Sparse.join (Sparse.join passB000P00094_4 (Sparse.join passB000P00094_5 passB000P00094_6)) (Sparse.join passB000P00094_7 (Sparse.join passB000P00094_8 passB000P00095_1))))))))))
end NOTTKernel.R03084
namespace NOTTKernel.R03084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB001 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00000_1 (Sparse.join passB001P00000_2 passB001P00000_3)) (Sparse.join (Sparse.join passB001P00000_4 passB001P00000_5) (Sparse.join passB001P00000_6 passB001P00000_7))) (Sparse.join (Sparse.join (Sparse.join passB001P00000_8 passB001P00001_1) (Sparse.join passB001P00001_2 passB001P00001_3)) (Sparse.join (Sparse.join passB001P00001_4 passB001P00001_5) (Sparse.join passB001P00001_6 passB001P00001_7)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00001_8 passB001P00002_1) (Sparse.join passB001P00002_2 passB001P00002_3)) (Sparse.join (Sparse.join passB001P00002_4 passB001P00002_5) (Sparse.join passB001P00002_6 passB001P00002_7))) (Sparse.join (Sparse.join (Sparse.join passB001P00002_8 passB001P00003_1) (Sparse.join passB001P00003_2 passB001P00003_3)) (Sparse.join (Sparse.join passB001P00003_4 passB001P00003_5) (Sparse.join passB001P00003_6 passB001P00003_7))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00003_8 passB001P00004_1) (Sparse.join passB001P00004_2 passB001P00004_3)) (Sparse.join (Sparse.join passB001P00004_4 passB001P00004_5) (Sparse.join passB001P00004_6 passB001P00004_7))) (Sparse.join (Sparse.join (Sparse.join passB001P00004_8 passB001P00005_1) (Sparse.join passB001P00005_2 passB001P00005_3)) (Sparse.join (Sparse.join passB001P00005_4 passB001P00005_5) (Sparse.join passB001P00005_6 passB001P00005_7)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00005_8 passB001P00006_1) (Sparse.join passB001P00006_2 passB001P00006_3)) (Sparse.join (Sparse.join passB001P00006_4 passB001P00006_5) (Sparse.join passB001P00006_6 passB001P00006_7))) (Sparse.join (Sparse.join (Sparse.join passB001P00006_8 passB001P00007_1) (Sparse.join passB001P00007_2 passB001P00007_3)) (Sparse.join (Sparse.join passB001P00007_4 passB001P00007_5) (Sparse.join passB001P00007_6 passB001P00007_7)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00007_8 passB001P00008_1) (Sparse.join passB001P00008_2 passB001P00008_3)) (Sparse.join (Sparse.join passB001P00008_4 passB001P00008_5) (Sparse.join passB001P00008_6 passB001P00008_7))) (Sparse.join (Sparse.join (Sparse.join passB001P00008_8 passB001P00009_1) (Sparse.join passB001P00009_2 passB001P00009_3)) (Sparse.join (Sparse.join passB001P00009_4 passB001P00009_5) (Sparse.join passB001P00009_6 passB001P00009_7)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00009_8 passB001P00010_1) (Sparse.join passB001P00010_2 passB001P00010_3)) (Sparse.join (Sparse.join passB001P00010_4 passB001P00010_5) (Sparse.join passB001P00010_6 passB001P00010_7))) (Sparse.join (Sparse.join (Sparse.join passB001P00010_8 passB001P00011_1) (Sparse.join passB001P00011_2 passB001P00011_3)) (Sparse.join (Sparse.join passB001P00011_4 passB001P00011_5) (Sparse.join passB001P00011_6 passB001P00011_7))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00011_8 passB001P00012_1) (Sparse.join passB001P00012_2 passB001P00012_3)) (Sparse.join (Sparse.join passB001P00012_4 passB001P00012_5) (Sparse.join passB001P00012_6 passB001P00012_7))) (Sparse.join (Sparse.join (Sparse.join passB001P00012_8 passB001P00013_1) (Sparse.join passB001P00013_2 passB001P00013_3)) (Sparse.join (Sparse.join passB001P00013_4 passB001P00013_5) (Sparse.join passB001P00013_6 passB001P00013_7)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00013_8 passB001P00014_1) (Sparse.join passB001P00014_2 passB001P00014_3)) (Sparse.join (Sparse.join passB001P00014_4 passB001P00014_5) (Sparse.join passB001P00014_6 passB001P00014_7))) (Sparse.join (Sparse.join (Sparse.join passB001P00014_8 passB001P00015_1) (Sparse.join passB001P00015_2 passB001P00015_3)) (Sparse.join (Sparse.join passB001P00015_4 passB001P00015_5) (Sparse.join passB001P00015_6 passB001P00015_7))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00015_8 passB001P00016_1) (Sparse.join passB001P00016_2 passB001P00016_3)) (Sparse.join (Sparse.join passB001P00016_4 passB001P00016_5) (Sparse.join passB001P00016_6 passB001P00016_7))) (Sparse.join (Sparse.join (Sparse.join passB001P00016_8 passB001P00017_1) (Sparse.join passB001P00017_2 passB001P00017_3)) (Sparse.join (Sparse.join passB001P00017_4 passB001P00017_5) (Sparse.join passB001P00017_6 passB001P00017_7)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00017_8 passB001P00018_1) (Sparse.join passB001P00018_2 passB001P00018_3)) (Sparse.join (Sparse.join passB001P00018_4 passB001P00018_5) (Sparse.join passB001P00018_6 passB001P00018_7))) (Sparse.join (Sparse.join (Sparse.join passB001P00018_8 passB001P00019_1) (Sparse.join passB001P00019_2 passB001P00019_3)) (Sparse.join (Sparse.join passB001P00019_4 passB001P00019_5) (Sparse.join passB001P00019_6 passB001P00019_7))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00019_8 passB001P00020_1) (Sparse.join passB001P00020_2 passB001P00020_3)) (Sparse.join (Sparse.join passB001P00020_4 passB001P00020_5) (Sparse.join passB001P00020_6 passB001P00020_7))) (Sparse.join (Sparse.join (Sparse.join passB001P00020_8 passB001P00021_1) (Sparse.join passB001P00021_2 passB001P00021_3)) (Sparse.join (Sparse.join passB001P00021_4 passB001P00021_5) (Sparse.join passB001P00021_6 passB001P00021_7)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00021_8 passB001P00022_1) (Sparse.join passB001P00022_2 passB001P00022_3)) (Sparse.join (Sparse.join passB001P00022_4 passB001P00022_5) (Sparse.join passB001P00022_6 passB001P00022_7))) (Sparse.join (Sparse.join (Sparse.join passB001P00022_8 passB001P00023_1) (Sparse.join passB001P00023_2 passB001P00023_3)) (Sparse.join (Sparse.join passB001P00023_4 passB001P00023_5) (Sparse.join passB001P00023_6 passB001P00023_7)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00023_8 passB001P00024_1) (Sparse.join passB001P00024_2 passB001P00024_3)) (Sparse.join (Sparse.join passB001P00024_4 passB001P00024_5) (Sparse.join passB001P00024_6 passB001P00024_7))) (Sparse.join (Sparse.join (Sparse.join passB001P00024_8 passB001P00025_1) (Sparse.join passB001P00025_2 passB001P00025_3)) (Sparse.join (Sparse.join passB001P00025_4 passB001P00025_5) (Sparse.join passB001P00025_6 passB001P00025_7)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00025_8 passB001P00026_1) (Sparse.join passB001P00026_2 passB001P00026_3)) (Sparse.join (Sparse.join passB001P00026_4 passB001P00026_5) (Sparse.join passB001P00026_6 passB001P00026_7))) (Sparse.join (Sparse.join (Sparse.join passB001P00026_8 passB001P00027_1) (Sparse.join passB001P00027_2 passB001P00027_3)) (Sparse.join (Sparse.join passB001P00027_4 passB001P00027_5) (Sparse.join passB001P00027_6 passB001P00027_7))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00027_8 passB001P00028_1) (Sparse.join passB001P00028_2 passB001P00028_3)) (Sparse.join (Sparse.join passB001P00028_4 passB001P00028_5) (Sparse.join passB001P00028_6 passB001P00028_7))) (Sparse.join (Sparse.join (Sparse.join passB001P00028_8 passB001P00029_1) (Sparse.join passB001P00029_2 passB001P00029_3)) (Sparse.join (Sparse.join passB001P00029_4 passB001P00029_5) (Sparse.join passB001P00029_6 passB001P00029_7)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00029_8 passB001P00030_1) (Sparse.join passB001P00030_2 passB001P00030_3)) (Sparse.join (Sparse.join passB001P00030_4 passB001P00030_5) (Sparse.join passB001P00030_6 passB001P00030_7))) (Sparse.join (Sparse.join (Sparse.join passB001P00030_8 passB001P00031_1) (Sparse.join passB001P00031_2 passB001P00031_3)) (Sparse.join (Sparse.join passB001P00031_4 passB001P00031_5) (Sparse.join passB001P00031_6 passB001P00031_7))))))))
end NOTTKernel.R03084
namespace NOTTKernel.R03084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join (Sparse.join passB002P00000_1 (Sparse.join passB002P00000_2 passB002P00000_3)) (Sparse.join (Sparse.join passB002P00000_4 passB002P00000_5) (Sparse.join passB002P00000_6 passB002P00000_7)))
end NOTTKernel.R03084
namespace NOTTKernel.R03084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 7 rootB003 (Sparse.join (Sparse.join (Sparse.join passB003P00000_1 (Sparse.join passB003P00000_2 passB003P00000_3)) (Sparse.join (Sparse.join passB003P00000_4 passB003P00000_5) (Sparse.join passB003P00000_6 passB003P00000_7))) (Sparse.join (Sparse.join passB003P00000_8 (Sparse.join passB003P00001_1 passB003P00001_2)) (Sparse.join (Sparse.join passB003P00001_3 passB003P00001_4) (Sparse.join passB003P00001_5 passB003P00001_6))))
end NOTTKernel.R03084
namespace NOTTKernel.R03084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 9 rootB004 (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB004P00000_1 (Sparse.join passB004P00000_2 passB004P00000_3)) (Sparse.join passB004P00000_4 (Sparse.join passB004P00000_5 passB004P00000_6))) (Sparse.join (Sparse.join passB004P00000_7 (Sparse.join passB004P00000_8 passB004P00001_1)) (Sparse.join (Sparse.join passB004P00001_2 passB004P00001_3) (Sparse.join passB004P00001_4 passB004P00001_5)))) (Sparse.join (Sparse.join (Sparse.join passB004P00001_6 (Sparse.join passB004P00001_7 passB004P00001_8)) (Sparse.join (Sparse.join passB004P00002_1 passB004P00002_2) (Sparse.join passB004P00002_3 passB004P00002_4))) (Sparse.join (Sparse.join passB004P00002_5 (Sparse.join passB004P00002_6 passB004P00002_7)) (Sparse.join (Sparse.join passB004P00002_8 passB004P00003_1) (Sparse.join passB004P00003_2 passB004P00003_3)))))
end NOTTKernel.R03084
namespace NOTTKernel.R03084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB005 (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB005P00000_1 (Sparse.join passB005P00000_2 passB005P00000_3)) (Sparse.join (Sparse.join passB005P00000_4 passB005P00000_5) (Sparse.join passB005P00000_6 passB005P00000_7))) (Sparse.join (Sparse.join (Sparse.join passB005P00000_8 passB005P00001_1) (Sparse.join passB005P00001_2 passB005P00001_3)) (Sparse.join (Sparse.join passB005P00001_4 passB005P00001_5) (Sparse.join passB005P00001_6 passB005P00001_7)))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB005P00001_8 passB005P00002_1) (Sparse.join passB005P00002_2 passB005P00002_3)) (Sparse.join (Sparse.join passB005P00002_4 passB005P00002_5) (Sparse.join passB005P00002_6 passB005P00002_7))) (Sparse.join (Sparse.join (Sparse.join passB005P00002_8 passB005P00003_1) (Sparse.join passB005P00003_2 passB005P00003_3)) (Sparse.join (Sparse.join passB005P00003_4 passB005P00003_5) (Sparse.join passB005P00003_6 passB005P00003_7)))))
end NOTTKernel.R03084
namespace NOTTKernel.R03084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 13 rootB006 (Sparse.join (Sparse.join passB006P00000_1 passB006P00000_2) (Sparse.join passB006P00000_3 (Sparse.join passB006P00000_4 passB006P00000_5)))
end NOTTKernel.R03084
namespace NOTTKernel.R03084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 15 rootB007 (Sparse.join (Sparse.join passB007P00000_1 passB007P00000_2) (Sparse.join passB007P00000_3 passB007P00000_4))
end NOTTKernel.R03084
namespace NOTTKernel.R03084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 21 rootB008 (Sparse.join (Sparse.join passB008P00000_1 (Sparse.join passB008P00000_2 passB008P00000_3)) (Sparse.join (Sparse.join passB008P00000_4 passB008P00000_5) (Sparse.join passB008P00000_6 passB008P00000_7)))
end NOTTKernel.R03084
namespace NOTTKernel.R03084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 23 rootB009 (Sparse.join (Sparse.join passB009P00000_1 passB009P00000_2) (Sparse.join passB009P00000_3 (Sparse.join passB009P00000_4 passB009P00000_5)))
end NOTTKernel.R03084
namespace NOTTKernel.R03084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 29 rootB010 (Sparse.join passB010P00000_1 (Sparse.join passB010P00000_2 passB010P00000_3))
end NOTTKernel.R03084
namespace NOTTKernel.R03084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 31 rootB011 (Sparse.join passB011P00000_1 passB011P00000_2)
end NOTTKernel.R03084
namespace NOTTKernel.R03084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03084
namespace NOTTKernel.R03084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03084
namespace NOTTKernel.R03084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03084
namespace NOTTKernel.R03084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB021 : batchB021.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 131 rootB021 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB021P00000_1 (Sparse.join passB021P00000_2 passB021P00000_3)) (Sparse.join passB021P00000_4 (Sparse.join passB021P00000_5 passB021P00000_6))) (Sparse.join (Sparse.join passB021P00000_7 (Sparse.join passB021P00000_8 passB021P00001_1)) (Sparse.join passB021P00001_2 (Sparse.join passB021P00001_3 passB021P00001_4)))) (Sparse.join (Sparse.join (Sparse.join passB021P00001_5 (Sparse.join passB021P00001_6 passB021P00001_7)) (Sparse.join passB021P00001_8 (Sparse.join passB021P00002_1 passB021P00002_2))) (Sparse.join (Sparse.join passB021P00002_3 (Sparse.join passB021P00002_4 passB021P00002_5)) (Sparse.join (Sparse.join passB021P00002_6 passB021P00002_7) (Sparse.join passB021P00002_8 passB021P00003_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB021P00003_2 (Sparse.join passB021P00003_3 passB021P00003_4)) (Sparse.join passB021P00003_5 (Sparse.join passB021P00003_6 passB021P00003_7))) (Sparse.join (Sparse.join passB021P00003_8 (Sparse.join passB021P00004_1 passB021P00004_2)) (Sparse.join (Sparse.join passB021P00004_3 passB021P00004_4) (Sparse.join passB021P00004_5 passB021P00004_6)))) (Sparse.join (Sparse.join (Sparse.join passB021P00004_7 (Sparse.join passB021P00004_8 passB021P00005_1)) (Sparse.join passB021P00005_2 (Sparse.join passB021P00005_3 passB021P00005_4))) (Sparse.join (Sparse.join passB021P00005_5 (Sparse.join passB021P00005_6 passB021P00005_7)) (Sparse.join (Sparse.join passB021P00005_8 passB021P00006_1) (Sparse.join passB021P00006_2 passB021P00006_3))))))
end NOTTKernel.R03084
namespace NOTTKernel.R03084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB022 : batchB022.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 135 rootB022 (Sparse.join passB022P00000_1 passB022P00000_2)
end NOTTKernel.R03084
namespace NOTTKernel.R03084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB023 : batchB023.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 139 rootB023 (Sparse.join (Sparse.join passB023P00000_1 (Sparse.join passB023P00000_2 passB023P00000_3)) (Sparse.join passB023P00000_4 (Sparse.join passB023P00000_5 passB023P00000_6)))
end NOTTKernel.R03084
namespace NOTTKernel.R03084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB024 : batchB024.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03084
namespace NOTTKernel.R03084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB005) (Sparse.both passB006 (Sparse.both passB007 passB008)))) (Sparse.both (Sparse.both (Sparse.both passB009 passB010) (Sparse.both passB011 (Sparse.both passB012 passB014))) (Sparse.both (Sparse.both passB017 passB021) (Sparse.both passB022 (Sparse.both passB023 passB024)))))
end NOTTKernel.R03084
namespace NOTTKernel.R03084
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,2,31,3],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03084
