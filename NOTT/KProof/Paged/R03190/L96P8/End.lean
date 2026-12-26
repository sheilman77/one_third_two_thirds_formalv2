module

public import NOTT.KProof.Paged.R03190.L96P8.Setup
public import NOTT.KProof.Paged.R03190.L96P8.Pages00000
public import NOTT.KProof.Paged.R03190.L96P8.Pages00001
public import NOTT.KProof.Paged.R03190.L96P8.Pages00002
public import NOTT.KProof.Paged.R03190.L96P8.Pages00003
public import NOTT.KProof.Paged.R03190.L96P8.Pages00004
public import NOTT.KProof.Paged.R03190.L96P8.Pages00005
public import NOTT.KProof.Paged.R03190.L96P8.Pages00006
public import NOTT.KProof.Paged.R03190.L96P8.Pages00007
public import NOTT.KProof.Paged.R03190.L96P8.Pages00008
public import NOTT.KProof.Paged.R03190.L96P8.Pages00009
public import NOTT.KProof.Paged.R03190.L96P8.Pages00010
public import NOTT.KProof.Paged.R03190.L96P8.Pages00011
public import NOTT.KProof.Paged.R03190.L96P8.Pages00012
public import NOTT.KProof.Paged.R03190.L96P8.Pages00013
public import NOTT.KProof.Paged.R03190.L96P8.Pages00014
public import NOTT.KProof.Paged.R03190.L96P8.Pages00015
public import NOTT.KProof.Paged.R03190.L96P8.Pages00016
public import NOTT.KProof.Paged.R03190.L96P8.Pages00017
public import NOTT.KProof.Paged.R03190.L96P8.Pages00018

@[expose] public section

namespace NOTTKernel.R03190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00000_1 (Sparse.join passB000P00000_2 passB000P00000_3)) (Sparse.join passB000P00000_4 (Sparse.join passB000P00000_5 passB000P00000_6))) (Sparse.join (Sparse.join passB000P00000_7 (Sparse.join passB000P00000_8 passB000P00001_1)) (Sparse.join (Sparse.join passB000P00001_2 passB000P00001_3) (Sparse.join passB000P00001_4 passB000P00001_5)))) (Sparse.join (Sparse.join (Sparse.join passB000P00001_6 (Sparse.join passB000P00001_7 passB000P00001_8)) (Sparse.join (Sparse.join passB000P00002_1 passB000P00002_2) (Sparse.join passB000P00002_3 passB000P00002_4))) (Sparse.join (Sparse.join passB000P00002_5 (Sparse.join passB000P00002_6 passB000P00002_7)) (Sparse.join (Sparse.join passB000P00002_8 passB000P00003_1) (Sparse.join passB000P00003_2 passB000P00003_3))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00003_4 (Sparse.join passB000P00003_5 passB000P00003_6)) (Sparse.join passB000P00003_7 (Sparse.join passB000P00003_8 passB000P00004_1))) (Sparse.join (Sparse.join passB000P00004_2 (Sparse.join passB000P00004_3 passB000P00004_4)) (Sparse.join (Sparse.join passB000P00004_5 passB000P00004_6) (Sparse.join passB000P00004_7 passB000P00004_8)))) (Sparse.join (Sparse.join (Sparse.join passB000P00005_1 (Sparse.join passB000P00005_2 passB000P00005_3)) (Sparse.join (Sparse.join passB000P00005_4 passB000P00005_5) (Sparse.join passB000P00005_6 passB000P00005_7))) (Sparse.join (Sparse.join passB000P00005_8 (Sparse.join passB000P00006_1 passB000P00006_2)) (Sparse.join (Sparse.join passB000P00006_3 passB000P00006_4) (Sparse.join passB000P00006_5 passB000P00006_6)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00006_7 (Sparse.join passB000P00006_8 passB000P00007_1)) (Sparse.join passB000P00007_2 (Sparse.join passB000P00007_3 passB000P00007_4))) (Sparse.join (Sparse.join passB000P00007_5 (Sparse.join passB000P00007_6 passB000P00007_7)) (Sparse.join (Sparse.join passB000P00007_8 passB000P00008_1) (Sparse.join passB000P00008_2 passB000P00008_3)))) (Sparse.join (Sparse.join (Sparse.join passB000P00008_4 (Sparse.join passB000P00008_5 passB000P00008_6)) (Sparse.join (Sparse.join passB000P00008_7 passB000P00008_8) (Sparse.join passB000P00009_1 passB000P00009_2))) (Sparse.join (Sparse.join passB000P00009_3 (Sparse.join passB000P00009_4 passB000P00009_5)) (Sparse.join (Sparse.join passB000P00009_6 passB000P00009_7) (Sparse.join passB000P00009_8 passB000P00010_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00010_2 (Sparse.join passB000P00010_3 passB000P00010_4)) (Sparse.join (Sparse.join passB000P00010_5 passB000P00010_6) (Sparse.join passB000P00010_7 passB000P00010_8))) (Sparse.join (Sparse.join passB000P00011_1 (Sparse.join passB000P00011_2 passB000P00011_3)) (Sparse.join (Sparse.join passB000P00011_4 passB000P00011_5) (Sparse.join passB000P00011_6 passB000P00011_7)))) (Sparse.join (Sparse.join (Sparse.join passB000P00011_8 (Sparse.join passB000P00012_1 passB000P00012_2)) (Sparse.join (Sparse.join passB000P00012_3 passB000P00012_4) (Sparse.join passB000P00012_5 passB000P00012_6))) (Sparse.join (Sparse.join passB000P00012_7 (Sparse.join passB000P00012_8 passB000P00013_1)) (Sparse.join (Sparse.join passB000P00013_2 passB000P00013_3) (Sparse.join passB000P00013_4 passB000P00013_5))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00013_6 (Sparse.join passB000P00013_7 passB000P00013_8)) (Sparse.join passB000P00014_1 (Sparse.join passB000P00014_2 passB000P00014_3))) (Sparse.join (Sparse.join passB000P00014_4 (Sparse.join passB000P00014_5 passB000P00014_6)) (Sparse.join (Sparse.join passB000P00014_7 passB000P00014_8) (Sparse.join passB000P00015_1 passB000P00015_2)))) (Sparse.join (Sparse.join (Sparse.join passB000P00015_3 (Sparse.join passB000P00015_4 passB000P00015_5)) (Sparse.join (Sparse.join passB000P00015_6 passB000P00015_7) (Sparse.join passB000P00015_8 passB000P00016_1))) (Sparse.join (Sparse.join passB000P00016_2 (Sparse.join passB000P00016_3 passB000P00016_4)) (Sparse.join (Sparse.join passB000P00016_5 passB000P00016_6) (Sparse.join passB000P00016_7 passB000P00016_8))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00017_1 (Sparse.join passB000P00017_2 passB000P00017_3)) (Sparse.join passB000P00017_4 (Sparse.join passB000P00017_5 passB000P00017_6))) (Sparse.join (Sparse.join passB000P00017_7 (Sparse.join passB000P00017_8 passB000P00018_1)) (Sparse.join (Sparse.join passB000P00018_2 passB000P00018_3) (Sparse.join passB000P00018_4 passB000P00018_5)))) (Sparse.join (Sparse.join (Sparse.join passB000P00018_6 (Sparse.join passB000P00018_7 passB000P00018_8)) (Sparse.join (Sparse.join passB000P00019_1 passB000P00019_2) (Sparse.join passB000P00019_3 passB000P00019_4))) (Sparse.join (Sparse.join passB000P00019_5 (Sparse.join passB000P00019_6 passB000P00019_7)) (Sparse.join (Sparse.join passB000P00019_8 passB000P00020_1) (Sparse.join passB000P00020_2 passB000P00020_3)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00020_4 (Sparse.join passB000P00020_5 passB000P00020_6)) (Sparse.join passB000P00020_7 (Sparse.join passB000P00020_8 passB000P00021_1))) (Sparse.join (Sparse.join passB000P00021_2 (Sparse.join passB000P00021_3 passB000P00021_4)) (Sparse.join (Sparse.join passB000P00021_5 passB000P00021_6) (Sparse.join passB000P00021_7 passB000P00021_8)))) (Sparse.join (Sparse.join (Sparse.join passB000P00022_1 (Sparse.join passB000P00022_2 passB000P00022_3)) (Sparse.join (Sparse.join passB000P00022_4 passB000P00022_5) (Sparse.join passB000P00022_6 passB000P00022_7))) (Sparse.join (Sparse.join passB000P00022_8 (Sparse.join passB000P00023_1 passB000P00023_2)) (Sparse.join (Sparse.join passB000P00023_3 passB000P00023_4) (Sparse.join passB000P00023_5 passB000P00023_6))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00023_7 (Sparse.join passB000P00023_8 passB000P00024_1)) (Sparse.join (Sparse.join passB000P00024_2 passB000P00024_3) (Sparse.join passB000P00024_4 passB000P00024_5))) (Sparse.join (Sparse.join passB000P00024_6 (Sparse.join passB000P00024_7 passB000P00024_8)) (Sparse.join (Sparse.join passB000P00025_1 passB000P00025_2) (Sparse.join passB000P00025_3 passB000P00025_4)))) (Sparse.join (Sparse.join (Sparse.join passB000P00025_5 (Sparse.join passB000P00025_6 passB000P00025_7)) (Sparse.join (Sparse.join passB000P00025_8 passB000P00026_1) (Sparse.join passB000P00026_2 passB000P00026_3))) (Sparse.join (Sparse.join passB000P00026_4 (Sparse.join passB000P00026_5 passB000P00026_6)) (Sparse.join (Sparse.join passB000P00026_7 passB000P00026_8) (Sparse.join passB000P00027_1 passB000P00027_2)))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00027_3 (Sparse.join passB000P00027_4 passB000P00027_5)) (Sparse.join passB000P00027_6 (Sparse.join passB000P00027_7 passB000P00027_8))) (Sparse.join (Sparse.join passB000P00028_1 (Sparse.join passB000P00028_2 passB000P00028_3)) (Sparse.join (Sparse.join passB000P00028_4 passB000P00028_5) (Sparse.join passB000P00028_6 passB000P00028_7)))) (Sparse.join (Sparse.join (Sparse.join passB000P00028_8 (Sparse.join passB000P00029_1 passB000P00029_2)) (Sparse.join (Sparse.join passB000P00029_3 passB000P00029_4) (Sparse.join passB000P00029_5 passB000P00029_6))) (Sparse.join (Sparse.join passB000P00029_7 (Sparse.join passB000P00029_8 passB000P00030_1)) (Sparse.join (Sparse.join passB000P00030_2 passB000P00030_3) (Sparse.join passB000P00030_4 passB000P00030_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00030_6 (Sparse.join passB000P00030_7 passB000P00030_8)) (Sparse.join passB000P00031_1 (Sparse.join passB000P00031_2 passB000P00031_3))) (Sparse.join (Sparse.join passB000P00031_4 (Sparse.join passB000P00031_5 passB000P00031_6)) (Sparse.join (Sparse.join passB000P00031_7 passB000P00031_8) (Sparse.join passB000P00032_1 passB000P00032_2)))) (Sparse.join (Sparse.join (Sparse.join passB000P00032_3 (Sparse.join passB000P00032_4 passB000P00032_5)) (Sparse.join (Sparse.join passB000P00032_6 passB000P00032_7) (Sparse.join passB000P00032_8 passB000P00033_1))) (Sparse.join (Sparse.join passB000P00033_2 (Sparse.join passB000P00033_3 passB000P00033_4)) (Sparse.join (Sparse.join passB000P00033_5 passB000P00033_6) (Sparse.join passB000P00033_7 passB000P00033_8)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00034_1 (Sparse.join passB000P00034_2 passB000P00034_3)) (Sparse.join passB000P00034_4 (Sparse.join passB000P00034_5 passB000P00034_6))) (Sparse.join (Sparse.join passB000P00034_7 (Sparse.join passB000P00034_8 passB000P00035_1)) (Sparse.join (Sparse.join passB000P00035_2 passB000P00035_3) (Sparse.join passB000P00035_4 passB000P00035_5)))) (Sparse.join (Sparse.join (Sparse.join passB000P00035_6 (Sparse.join passB000P00035_7 passB000P00035_8)) (Sparse.join (Sparse.join passB000P00036_1 passB000P00036_2) (Sparse.join passB000P00036_3 passB000P00036_4))) (Sparse.join (Sparse.join passB000P00036_5 (Sparse.join passB000P00036_6 passB000P00036_7)) (Sparse.join (Sparse.join passB000P00036_8 passB000P00037_1) (Sparse.join passB000P00037_2 passB000P00037_3))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00037_4 (Sparse.join passB000P00037_5 passB000P00037_6)) (Sparse.join (Sparse.join passB000P00037_7 passB000P00037_8) (Sparse.join passB000P00038_1 passB000P00038_2))) (Sparse.join (Sparse.join passB000P00038_3 (Sparse.join passB000P00038_4 passB000P00038_5)) (Sparse.join (Sparse.join passB000P00038_6 passB000P00038_7) (Sparse.join passB000P00038_8 passB000P00039_1)))) (Sparse.join (Sparse.join (Sparse.join passB000P00039_2 (Sparse.join passB000P00039_3 passB000P00039_4)) (Sparse.join (Sparse.join passB000P00039_5 passB000P00039_6) (Sparse.join passB000P00039_7 passB000P00039_8))) (Sparse.join (Sparse.join passB000P00040_1 (Sparse.join passB000P00040_2 passB000P00040_3)) (Sparse.join (Sparse.join passB000P00040_4 passB000P00040_5) (Sparse.join passB000P00040_6 passB000P00040_7))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00040_8 (Sparse.join passB000P00041_1 passB000P00041_2)) (Sparse.join passB000P00041_3 (Sparse.join passB000P00041_4 passB000P00041_5))) (Sparse.join (Sparse.join passB000P00041_6 (Sparse.join passB000P00041_7 passB000P00041_8)) (Sparse.join (Sparse.join passB000P00042_1 passB000P00042_2) (Sparse.join passB000P00042_3 passB000P00042_4)))) (Sparse.join (Sparse.join (Sparse.join passB000P00042_5 (Sparse.join passB000P00042_6 passB000P00042_7)) (Sparse.join (Sparse.join passB000P00042_8 passB000P00043_1) (Sparse.join passB000P00043_2 passB000P00043_3))) (Sparse.join (Sparse.join passB000P00043_4 (Sparse.join passB000P00043_5 passB000P00043_6)) (Sparse.join (Sparse.join passB000P00043_7 passB000P00043_8) (Sparse.join passB000P00044_1 passB000P00044_2))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00044_3 (Sparse.join passB000P00044_4 passB000P00044_5)) (Sparse.join (Sparse.join passB000P00044_6 passB000P00044_7) (Sparse.join passB000P00044_8 passB000P00045_1))) (Sparse.join (Sparse.join passB000P00045_2 (Sparse.join passB000P00045_3 passB000P00045_4)) (Sparse.join (Sparse.join passB000P00045_5 passB000P00045_6) (Sparse.join passB000P00045_7 passB000P00045_8)))) (Sparse.join (Sparse.join (Sparse.join passB000P00046_1 (Sparse.join passB000P00046_2 passB000P00046_3)) (Sparse.join (Sparse.join passB000P00046_4 passB000P00046_5) (Sparse.join passB000P00046_6 passB000P00046_7))) (Sparse.join (Sparse.join passB000P00046_8 (Sparse.join passB000P00047_1 passB000P00047_2)) (Sparse.join (Sparse.join passB000P00047_3 passB000P00047_4) (Sparse.join passB000P00047_5 passB000P00047_6)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00047_7 (Sparse.join passB000P00047_8 passB000P00048_1)) (Sparse.join passB000P00048_2 (Sparse.join passB000P00048_3 passB000P00048_4))) (Sparse.join (Sparse.join passB000P00048_5 (Sparse.join passB000P00048_6 passB000P00048_7)) (Sparse.join (Sparse.join passB000P00048_8 passB000P00049_1) (Sparse.join passB000P00049_2 passB000P00049_3)))) (Sparse.join (Sparse.join (Sparse.join passB000P00049_4 (Sparse.join passB000P00049_5 passB000P00049_6)) (Sparse.join (Sparse.join passB000P00049_7 passB000P00049_8) (Sparse.join passB000P00050_1 passB000P00050_2))) (Sparse.join (Sparse.join passB000P00050_3 (Sparse.join passB000P00050_4 passB000P00050_5)) (Sparse.join (Sparse.join passB000P00050_6 passB000P00050_7) (Sparse.join passB000P00050_8 passB000P00051_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB000P00051_2 (Sparse.join passB000P00051_3 passB000P00051_4)) (Sparse.join (Sparse.join passB000P00051_5 passB000P00051_6) (Sparse.join passB000P00051_7 passB000P00051_8))) (Sparse.join (Sparse.join passB000P00052_1 (Sparse.join passB000P00052_2 passB000P00052_3)) (Sparse.join (Sparse.join passB000P00052_4 passB000P00052_5) (Sparse.join passB000P00052_6 passB000P00052_7)))) (Sparse.join (Sparse.join (Sparse.join passB000P00052_8 (Sparse.join passB000P00053_1 passB000P00053_2)) (Sparse.join (Sparse.join passB000P00053_3 passB000P00053_4) (Sparse.join passB000P00053_5 passB000P00053_6))) (Sparse.join (Sparse.join passB000P00053_7 (Sparse.join passB000P00053_8 passB000P00054_1)) (Sparse.join (Sparse.join passB000P00054_2 passB000P00054_3) (Sparse.join passB000P00054_4 passB000P00054_5)))))))))
end NOTTKernel.R03190
namespace NOTTKernel.R03190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB001 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00000_1 passB001P00000_2) (Sparse.join passB001P00000_3 passB001P00000_4)) (Sparse.join (Sparse.join passB001P00000_5 passB001P00000_6) (Sparse.join passB001P00000_7 passB001P00000_8))) (Sparse.join (Sparse.join (Sparse.join passB001P00001_1 passB001P00001_2) (Sparse.join passB001P00001_3 passB001P00001_4)) (Sparse.join (Sparse.join passB001P00001_5 passB001P00001_6) (Sparse.join passB001P00001_7 (Sparse.join passB001P00001_8 passB001P00002_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00002_2 passB001P00002_3) (Sparse.join passB001P00002_4 passB001P00002_5)) (Sparse.join (Sparse.join passB001P00002_6 passB001P00002_7) (Sparse.join passB001P00002_8 (Sparse.join passB001P00003_1 passB001P00003_2)))) (Sparse.join (Sparse.join (Sparse.join passB001P00003_3 passB001P00003_4) (Sparse.join passB001P00003_5 passB001P00003_6)) (Sparse.join (Sparse.join passB001P00003_7 passB001P00003_8) (Sparse.join passB001P00004_1 (Sparse.join passB001P00004_2 passB001P00004_3)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00004_4 passB001P00004_5) (Sparse.join passB001P00004_6 passB001P00004_7)) (Sparse.join (Sparse.join passB001P00004_8 passB001P00005_1) (Sparse.join passB001P00005_2 passB001P00005_3))) (Sparse.join (Sparse.join (Sparse.join passB001P00005_4 passB001P00005_5) (Sparse.join passB001P00005_6 passB001P00005_7)) (Sparse.join (Sparse.join passB001P00005_8 passB001P00006_1) (Sparse.join passB001P00006_2 (Sparse.join passB001P00006_3 passB001P00006_4))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00006_5 passB001P00006_6) (Sparse.join passB001P00006_7 passB001P00006_8)) (Sparse.join (Sparse.join passB001P00007_1 passB001P00007_2) (Sparse.join passB001P00007_3 (Sparse.join passB001P00007_4 passB001P00007_5)))) (Sparse.join (Sparse.join (Sparse.join passB001P00007_6 passB001P00007_7) (Sparse.join passB001P00007_8 passB001P00008_1)) (Sparse.join (Sparse.join passB001P00008_2 passB001P00008_3) (Sparse.join passB001P00008_4 (Sparse.join passB001P00008_5 passB001P00008_6))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00008_7 passB001P00008_8) (Sparse.join passB001P00009_1 passB001P00009_2)) (Sparse.join (Sparse.join passB001P00009_3 passB001P00009_4) (Sparse.join passB001P00009_5 passB001P00009_6))) (Sparse.join (Sparse.join (Sparse.join passB001P00009_7 passB001P00009_8) (Sparse.join passB001P00010_1 passB001P00010_2)) (Sparse.join (Sparse.join passB001P00010_3 passB001P00010_4) (Sparse.join passB001P00010_5 (Sparse.join passB001P00010_6 passB001P00010_7))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00010_8 passB001P00011_1) (Sparse.join passB001P00011_2 passB001P00011_3)) (Sparse.join (Sparse.join passB001P00011_4 passB001P00011_5) (Sparse.join passB001P00011_6 (Sparse.join passB001P00011_7 passB001P00011_8)))) (Sparse.join (Sparse.join (Sparse.join passB001P00012_1 passB001P00012_2) (Sparse.join passB001P00012_3 passB001P00012_4)) (Sparse.join (Sparse.join passB001P00012_5 passB001P00012_6) (Sparse.join passB001P00012_7 (Sparse.join passB001P00012_8 passB001P00013_1)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00013_2 passB001P00013_3) (Sparse.join passB001P00013_4 passB001P00013_5)) (Sparse.join (Sparse.join passB001P00013_6 passB001P00013_7) (Sparse.join passB001P00013_8 (Sparse.join passB001P00014_1 passB001P00014_2)))) (Sparse.join (Sparse.join (Sparse.join passB001P00014_3 passB001P00014_4) (Sparse.join passB001P00014_5 passB001P00014_6)) (Sparse.join (Sparse.join passB001P00014_7 passB001P00014_8) (Sparse.join passB001P00015_1 (Sparse.join passB001P00015_2 passB001P00015_3))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB001P00015_4 passB001P00015_5) (Sparse.join passB001P00015_6 passB001P00015_7)) (Sparse.join (Sparse.join passB001P00015_8 passB001P00016_1) (Sparse.join passB001P00016_2 (Sparse.join passB001P00016_3 passB001P00016_4)))) (Sparse.join (Sparse.join (Sparse.join passB001P00016_5 passB001P00016_6) (Sparse.join passB001P00016_7 passB001P00016_8)) (Sparse.join (Sparse.join passB001P00017_1 passB001P00017_2) (Sparse.join passB001P00017_3 (Sparse.join passB001P00017_4 passB001P00017_5))))))))
end NOTTKernel.R03190
namespace NOTTKernel.R03190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 (Sparse.join passB002P00000_2 passB002P00000_3))
end NOTTKernel.R03190
namespace NOTTKernel.R03190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 7 rootB003 (Sparse.join (Sparse.join passB003P00000_1 passB003P00000_2) (Sparse.join passB003P00000_3 (Sparse.join passB003P00000_4 passB003P00000_5)))
end NOTTKernel.R03190
namespace NOTTKernel.R03190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 9 rootB004 (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB004P00000_1 passB004P00000_2) (Sparse.join passB004P00000_3 (Sparse.join passB004P00000_4 passB004P00000_5))) (Sparse.join (Sparse.join passB004P00000_6 (Sparse.join passB004P00000_7 passB004P00000_8)) (Sparse.join passB004P00001_1 (Sparse.join passB004P00001_2 passB004P00001_3)))) (Sparse.join (Sparse.join (Sparse.join passB004P00001_4 passB004P00001_5) (Sparse.join passB004P00001_6 (Sparse.join passB004P00001_7 passB004P00001_8))) (Sparse.join (Sparse.join passB004P00002_1 (Sparse.join passB004P00002_2 passB004P00002_3)) (Sparse.join passB004P00002_4 (Sparse.join passB004P00002_5 passB004P00002_6)))))
end NOTTKernel.R03190
namespace NOTTKernel.R03190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB005 (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB005P00000_1 passB005P00000_2) (Sparse.join passB005P00000_3 passB005P00000_4)) (Sparse.join (Sparse.join passB005P00000_5 passB005P00000_6) (Sparse.join passB005P00000_7 (Sparse.join passB005P00000_8 passB005P00001_1)))) (Sparse.join (Sparse.join (Sparse.join passB005P00001_2 passB005P00001_3) (Sparse.join passB005P00001_4 (Sparse.join passB005P00001_5 passB005P00001_6))) (Sparse.join (Sparse.join passB005P00001_7 passB005P00001_8) (Sparse.join passB005P00002_1 (Sparse.join passB005P00002_2 passB005P00002_3)))))
end NOTTKernel.R03190
namespace NOTTKernel.R03190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 13 rootB006 (Sparse.join passB006P00000_1 (Sparse.join passB006P00000_2 passB006P00000_3))
end NOTTKernel.R03190
namespace NOTTKernel.R03190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 15 rootB007 (Sparse.join passB007P00000_1 (Sparse.join passB007P00000_2 passB007P00000_3))
end NOTTKernel.R03190
namespace NOTTKernel.R03190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 21 rootB008 (Sparse.join passB008P00000_1 passB008P00000_2)
end NOTTKernel.R03190
namespace NOTTKernel.R03190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 23 rootB009 (Sparse.join passB009P00000_1 passB009P00000_2)
end NOTTKernel.R03190
namespace NOTTKernel.R03190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03190
namespace NOTTKernel.R03190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03190
namespace NOTTKernel.R03190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03190
namespace NOTTKernel.R03190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB022 : batchB022.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 130 rootB022 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB022P00000_1 (Sparse.join passB022P00000_2 passB022P00000_3)) (Sparse.join passB022P00000_4 (Sparse.join passB022P00000_5 passB022P00000_6))) (Sparse.join (Sparse.join passB022P00000_7 (Sparse.join passB022P00000_8 passB022P00001_1)) (Sparse.join (Sparse.join passB022P00001_2 passB022P00001_3) (Sparse.join passB022P00001_4 passB022P00001_5)))) (Sparse.join (Sparse.join (Sparse.join passB022P00001_6 (Sparse.join passB022P00001_7 passB022P00001_8)) (Sparse.join (Sparse.join passB022P00002_1 passB022P00002_2) (Sparse.join passB022P00002_3 passB022P00002_4))) (Sparse.join (Sparse.join passB022P00002_5 (Sparse.join passB022P00002_6 passB022P00002_7)) (Sparse.join (Sparse.join passB022P00002_8 passB022P00003_1) (Sparse.join passB022P00003_2 passB022P00003_3))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB022P00003_4 (Sparse.join passB022P00003_5 passB022P00003_6)) (Sparse.join passB022P00003_7 (Sparse.join passB022P00003_8 passB022P00004_1))) (Sparse.join (Sparse.join passB022P00004_2 (Sparse.join passB022P00004_3 passB022P00004_4)) (Sparse.join (Sparse.join passB022P00004_5 passB022P00004_6) (Sparse.join passB022P00004_7 passB022P00004_8)))) (Sparse.join (Sparse.join (Sparse.join passB022P00005_1 (Sparse.join passB022P00005_2 passB022P00005_3)) (Sparse.join (Sparse.join passB022P00005_4 passB022P00005_5) (Sparse.join passB022P00005_6 passB022P00005_7))) (Sparse.join (Sparse.join passB022P00005_8 (Sparse.join passB022P00006_1 passB022P00006_2)) (Sparse.join (Sparse.join passB022P00006_3 passB022P00006_4) (Sparse.join passB022P00006_5 passB022P00006_6)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB022P00006_7 (Sparse.join passB022P00006_8 passB022P00007_1)) (Sparse.join passB022P00007_2 (Sparse.join passB022P00007_3 passB022P00007_4))) (Sparse.join (Sparse.join passB022P00007_5 (Sparse.join passB022P00007_6 passB022P00007_7)) (Sparse.join (Sparse.join passB022P00007_8 passB022P00008_1) (Sparse.join passB022P00008_2 passB022P00008_3)))) (Sparse.join (Sparse.join (Sparse.join passB022P00008_4 (Sparse.join passB022P00008_5 passB022P00008_6)) (Sparse.join (Sparse.join passB022P00008_7 passB022P00008_8) (Sparse.join passB022P00009_1 passB022P00009_2))) (Sparse.join (Sparse.join passB022P00009_3 (Sparse.join passB022P00009_4 passB022P00009_5)) (Sparse.join (Sparse.join passB022P00009_6 passB022P00009_7) (Sparse.join passB022P00009_8 passB022P00010_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB022P00010_2 (Sparse.join passB022P00010_3 passB022P00010_4)) (Sparse.join passB022P00010_5 (Sparse.join passB022P00010_6 passB022P00010_7))) (Sparse.join (Sparse.join passB022P00010_8 (Sparse.join passB022P00011_1 passB022P00011_2)) (Sparse.join (Sparse.join passB022P00011_3 passB022P00011_4) (Sparse.join passB022P00011_5 passB022P00011_6)))) (Sparse.join (Sparse.join (Sparse.join passB022P00011_7 (Sparse.join passB022P00011_8 passB022P00012_1)) (Sparse.join (Sparse.join passB022P00012_2 passB022P00012_3) (Sparse.join passB022P00012_4 passB022P00012_5))) (Sparse.join (Sparse.join passB022P00012_6 (Sparse.join passB022P00012_7 passB022P00012_8)) (Sparse.join (Sparse.join passB022P00013_1 passB022P00013_2) (Sparse.join passB022P00013_3 passB022P00013_4))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB022P00013_5 (Sparse.join passB022P00013_6 passB022P00013_7)) (Sparse.join passB022P00013_8 (Sparse.join passB022P00014_1 passB022P00014_2))) (Sparse.join (Sparse.join passB022P00014_3 (Sparse.join passB022P00014_4 passB022P00014_5)) (Sparse.join (Sparse.join passB022P00014_6 passB022P00014_7) (Sparse.join passB022P00014_8 passB022P00015_1)))) (Sparse.join (Sparse.join (Sparse.join passB022P00015_2 (Sparse.join passB022P00015_3 passB022P00015_4)) (Sparse.join (Sparse.join passB022P00015_5 passB022P00015_6) (Sparse.join passB022P00015_7 passB022P00015_8))) (Sparse.join (Sparse.join passB022P00016_1 (Sparse.join passB022P00016_2 passB022P00016_3)) (Sparse.join (Sparse.join passB022P00016_4 passB022P00016_5) (Sparse.join passB022P00016_6 passB022P00016_7))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB022P00016_8 (Sparse.join passB022P00017_1 passB022P00017_2)) (Sparse.join passB022P00017_3 (Sparse.join passB022P00017_4 passB022P00017_5))) (Sparse.join (Sparse.join passB022P00017_6 (Sparse.join passB022P00017_7 passB022P00017_8)) (Sparse.join (Sparse.join passB022P00018_1 passB022P00018_2) (Sparse.join passB022P00018_3 passB022P00018_4)))) (Sparse.join (Sparse.join (Sparse.join passB022P00018_5 (Sparse.join passB022P00018_6 passB022P00018_7)) (Sparse.join (Sparse.join passB022P00018_8 passB022P00019_1) (Sparse.join passB022P00019_2 passB022P00019_3))) (Sparse.join (Sparse.join passB022P00019_4 (Sparse.join passB022P00019_5 passB022P00019_6)) (Sparse.join (Sparse.join passB022P00019_7 passB022P00019_8) (Sparse.join passB022P00020_1 passB022P00020_2)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB022P00020_3 (Sparse.join passB022P00020_4 passB022P00020_5)) (Sparse.join passB022P00020_6 (Sparse.join passB022P00020_7 passB022P00020_8))) (Sparse.join (Sparse.join passB022P00021_1 (Sparse.join passB022P00021_2 passB022P00021_3)) (Sparse.join (Sparse.join passB022P00021_4 passB022P00021_5) (Sparse.join passB022P00021_6 passB022P00021_7)))) (Sparse.join (Sparse.join (Sparse.join passB022P00021_8 (Sparse.join passB022P00022_1 passB022P00022_2)) (Sparse.join (Sparse.join passB022P00022_3 passB022P00022_4) (Sparse.join passB022P00022_5 passB022P00022_6))) (Sparse.join (Sparse.join passB022P00022_7 (Sparse.join passB022P00022_8 passB022P00023_1)) (Sparse.join (Sparse.join passB022P00023_2 passB022P00023_3) (Sparse.join passB022P00023_4 passB022P00023_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB022P00023_6 (Sparse.join passB022P00023_7 passB022P00023_8)) (Sparse.join passB022P00024_1 (Sparse.join passB022P00024_2 passB022P00024_3))) (Sparse.join (Sparse.join passB022P00024_4 (Sparse.join passB022P00024_5 passB022P00024_6)) (Sparse.join (Sparse.join passB022P00024_7 passB022P00024_8) (Sparse.join passB022P00025_1 passB022P00025_2)))) (Sparse.join (Sparse.join (Sparse.join passB022P00025_3 (Sparse.join passB022P00025_4 passB022P00025_5)) (Sparse.join (Sparse.join passB022P00025_6 passB022P00025_7) (Sparse.join passB022P00025_8 passB022P00026_1))) (Sparse.join (Sparse.join passB022P00026_2 (Sparse.join passB022P00026_3 passB022P00026_4)) (Sparse.join (Sparse.join passB022P00026_5 passB022P00026_6) (Sparse.join passB022P00026_7 passB022P00026_8)))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB022P00027_1 (Sparse.join passB022P00027_2 passB022P00027_3)) (Sparse.join passB022P00027_4 (Sparse.join passB022P00027_5 passB022P00027_6))) (Sparse.join (Sparse.join passB022P00027_7 (Sparse.join passB022P00027_8 passB022P00028_1)) (Sparse.join (Sparse.join passB022P00028_2 passB022P00028_3) (Sparse.join passB022P00028_4 passB022P00028_5)))) (Sparse.join (Sparse.join (Sparse.join passB022P00028_6 (Sparse.join passB022P00028_7 passB022P00028_8)) (Sparse.join (Sparse.join passB022P00029_1 passB022P00029_2) (Sparse.join passB022P00029_3 passB022P00029_4))) (Sparse.join (Sparse.join passB022P00029_5 (Sparse.join passB022P00029_6 passB022P00029_7)) (Sparse.join (Sparse.join passB022P00029_8 passB022P00030_1) (Sparse.join passB022P00030_2 passB022P00030_3))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB022P00030_4 (Sparse.join passB022P00030_5 passB022P00030_6)) (Sparse.join passB022P00030_7 (Sparse.join passB022P00030_8 passB022P00031_1))) (Sparse.join (Sparse.join passB022P00031_2 (Sparse.join passB022P00031_3 passB022P00031_4)) (Sparse.join (Sparse.join passB022P00031_5 passB022P00031_6) (Sparse.join passB022P00031_7 passB022P00031_8)))) (Sparse.join (Sparse.join (Sparse.join passB022P00032_1 (Sparse.join passB022P00032_2 passB022P00032_3)) (Sparse.join (Sparse.join passB022P00032_4 passB022P00032_5) (Sparse.join passB022P00032_6 passB022P00032_7))) (Sparse.join (Sparse.join passB022P00032_8 (Sparse.join passB022P00033_1 passB022P00033_2)) (Sparse.join (Sparse.join passB022P00033_3 passB022P00033_4) (Sparse.join passB022P00033_5 passB022P00033_6)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB022P00033_7 (Sparse.join passB022P00033_8 passB022P00034_1)) (Sparse.join passB022P00034_2 (Sparse.join passB022P00034_3 passB022P00034_4))) (Sparse.join (Sparse.join passB022P00034_5 (Sparse.join passB022P00034_6 passB022P00034_7)) (Sparse.join (Sparse.join passB022P00034_8 passB022P00035_1) (Sparse.join passB022P00035_2 passB022P00035_3)))) (Sparse.join (Sparse.join (Sparse.join passB022P00035_4 (Sparse.join passB022P00035_5 passB022P00035_6)) (Sparse.join (Sparse.join passB022P00035_7 passB022P00035_8) (Sparse.join passB022P00036_1 passB022P00036_2))) (Sparse.join (Sparse.join passB022P00036_3 (Sparse.join passB022P00036_4 passB022P00036_5)) (Sparse.join (Sparse.join passB022P00036_6 passB022P00036_7) (Sparse.join passB022P00036_8 passB022P00037_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB022P00037_2 (Sparse.join passB022P00037_3 passB022P00037_4)) (Sparse.join passB022P00037_5 (Sparse.join passB022P00037_6 passB022P00037_7))) (Sparse.join (Sparse.join passB022P00037_8 (Sparse.join passB022P00038_1 passB022P00038_2)) (Sparse.join (Sparse.join passB022P00038_3 passB022P00038_4) (Sparse.join passB022P00038_5 passB022P00038_6)))) (Sparse.join (Sparse.join (Sparse.join passB022P00038_7 (Sparse.join passB022P00038_8 passB022P00039_1)) (Sparse.join (Sparse.join passB022P00039_2 passB022P00039_3) (Sparse.join passB022P00039_4 passB022P00039_5))) (Sparse.join (Sparse.join passB022P00039_6 (Sparse.join passB022P00039_7 passB022P00039_8)) (Sparse.join (Sparse.join passB022P00040_1 passB022P00040_2) (Sparse.join passB022P00040_3 passB022P00040_4))))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB022P00040_5 (Sparse.join passB022P00040_6 passB022P00040_7)) (Sparse.join passB022P00040_8 (Sparse.join passB022P00041_1 passB022P00041_2))) (Sparse.join (Sparse.join passB022P00041_3 (Sparse.join passB022P00041_4 passB022P00041_5)) (Sparse.join (Sparse.join passB022P00041_6 passB022P00041_7) (Sparse.join passB022P00041_8 passB022P00042_1)))) (Sparse.join (Sparse.join (Sparse.join passB022P00042_2 (Sparse.join passB022P00042_3 passB022P00042_4)) (Sparse.join (Sparse.join passB022P00042_5 passB022P00042_6) (Sparse.join passB022P00042_7 passB022P00042_8))) (Sparse.join (Sparse.join passB022P00043_1 (Sparse.join passB022P00043_2 passB022P00043_3)) (Sparse.join (Sparse.join passB022P00043_4 passB022P00043_5) (Sparse.join passB022P00043_6 passB022P00043_7))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB022P00043_8 (Sparse.join passB022P00044_1 passB022P00044_2)) (Sparse.join passB022P00044_3 (Sparse.join passB022P00044_4 passB022P00044_5))) (Sparse.join (Sparse.join passB022P00044_6 (Sparse.join passB022P00044_7 passB022P00044_8)) (Sparse.join (Sparse.join passB022P00045_1 passB022P00045_2) (Sparse.join passB022P00045_3 passB022P00045_4)))) (Sparse.join (Sparse.join (Sparse.join passB022P00045_5 (Sparse.join passB022P00045_6 passB022P00045_7)) (Sparse.join (Sparse.join passB022P00045_8 passB022P00046_1) (Sparse.join passB022P00046_2 passB022P00046_3))) (Sparse.join (Sparse.join passB022P00046_4 (Sparse.join passB022P00046_5 passB022P00046_6)) (Sparse.join (Sparse.join passB022P00046_7 passB022P00046_8) (Sparse.join passB022P00047_1 passB022P00047_2)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB022P00047_3 (Sparse.join passB022P00047_4 passB022P00047_5)) (Sparse.join passB022P00047_6 (Sparse.join passB022P00047_7 passB022P00047_8))) (Sparse.join (Sparse.join passB022P00048_1 (Sparse.join passB022P00048_2 passB022P00048_3)) (Sparse.join (Sparse.join passB022P00048_4 passB022P00048_5) (Sparse.join passB022P00048_6 passB022P00048_7)))) (Sparse.join (Sparse.join (Sparse.join passB022P00048_8 (Sparse.join passB022P00049_1 passB022P00049_2)) (Sparse.join (Sparse.join passB022P00049_3 passB022P00049_4) (Sparse.join passB022P00049_5 passB022P00049_6))) (Sparse.join (Sparse.join passB022P00049_7 (Sparse.join passB022P00049_8 passB022P00050_1)) (Sparse.join (Sparse.join passB022P00050_2 passB022P00050_3) (Sparse.join passB022P00050_4 passB022P00050_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB022P00050_6 (Sparse.join passB022P00050_7 passB022P00050_8)) (Sparse.join (Sparse.join passB022P00051_1 passB022P00051_2) (Sparse.join passB022P00051_3 passB022P00051_4))) (Sparse.join (Sparse.join passB022P00051_5 (Sparse.join passB022P00051_6 passB022P00051_7)) (Sparse.join (Sparse.join passB022P00051_8 passB022P00052_1) (Sparse.join passB022P00052_2 passB022P00052_3)))) (Sparse.join (Sparse.join (Sparse.join passB022P00052_4 (Sparse.join passB022P00052_5 passB022P00052_6)) (Sparse.join (Sparse.join passB022P00052_7 passB022P00052_8) (Sparse.join passB022P00053_1 passB022P00053_2))) (Sparse.join (Sparse.join passB022P00053_3 (Sparse.join passB022P00053_4 passB022P00053_5)) (Sparse.join (Sparse.join passB022P00053_6 passB022P00053_7) (Sparse.join passB022P00053_8 passB022P00054_1)))))))))
end NOTTKernel.R03190
namespace NOTTKernel.R03190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB023 : batchB023.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 131 rootB023 (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB023P00000_1 passB023P00000_2) (Sparse.join passB023P00000_3 passB023P00000_4)) (Sparse.join (Sparse.join passB023P00000_5 passB023P00000_6) (Sparse.join passB023P00000_7 passB023P00000_8))) (Sparse.join (Sparse.join (Sparse.join passB023P00001_1 passB023P00001_2) (Sparse.join passB023P00001_3 passB023P00001_4)) (Sparse.join (Sparse.join passB023P00001_5 passB023P00001_6) (Sparse.join passB023P00001_7 (Sparse.join passB023P00001_8 passB023P00002_1))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB023P00002_2 passB023P00002_3) (Sparse.join passB023P00002_4 passB023P00002_5)) (Sparse.join (Sparse.join passB023P00002_6 passB023P00002_7) (Sparse.join passB023P00002_8 (Sparse.join passB023P00003_1 passB023P00003_2)))) (Sparse.join (Sparse.join (Sparse.join passB023P00003_3 passB023P00003_4) (Sparse.join passB023P00003_5 passB023P00003_6)) (Sparse.join (Sparse.join passB023P00003_7 passB023P00003_8) (Sparse.join passB023P00004_1 (Sparse.join passB023P00004_2 passB023P00004_3)))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB023P00004_4 passB023P00004_5) (Sparse.join passB023P00004_6 passB023P00004_7)) (Sparse.join (Sparse.join passB023P00004_8 passB023P00005_1) (Sparse.join passB023P00005_2 (Sparse.join passB023P00005_3 passB023P00005_4)))) (Sparse.join (Sparse.join (Sparse.join passB023P00005_5 passB023P00005_6) (Sparse.join passB023P00005_7 passB023P00005_8)) (Sparse.join (Sparse.join passB023P00006_1 passB023P00006_2) (Sparse.join passB023P00006_3 (Sparse.join passB023P00006_4 passB023P00006_5))))) (Sparse.join (Sparse.join (Sparse.join (Sparse.join passB023P00006_6 passB023P00006_7) (Sparse.join passB023P00006_8 passB023P00007_1)) (Sparse.join (Sparse.join passB023P00007_2 passB023P00007_3) (Sparse.join passB023P00007_4 (Sparse.join passB023P00007_5 passB023P00007_6)))) (Sparse.join (Sparse.join (Sparse.join passB023P00007_7 passB023P00007_8) (Sparse.join passB023P00008_1 passB023P00008_2)) (Sparse.join (Sparse.join passB023P00008_3 passB023P00008_4) (Sparse.join passB023P00008_5 (Sparse.join passB023P00008_6 passB023P00008_7)))))))
end NOTTKernel.R03190
namespace NOTTKernel.R03190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB024 : batchB024.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 135 rootB024 (Sparse.join (Sparse.join passB024P00000_1 passB024P00000_2) (Sparse.join passB024P00000_3 (Sparse.join passB024P00000_4 passB024P00000_5)))
end NOTTKernel.R03190
namespace NOTTKernel.R03190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB025 : batchB025.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 139 rootB025 (Sparse.join (Sparse.join passB025P00000_1 (Sparse.join passB025P00000_2 passB025P00000_3)) (Sparse.join (Sparse.join passB025P00000_4 passB025P00000_5) (Sparse.join passB025P00000_6 passB025P00000_7)))
end NOTTKernel.R03190
namespace NOTTKernel.R03190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB026 : batchB026.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03190
namespace NOTTKernel.R03190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB028 : batchB028.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03190
namespace NOTTKernel.R03190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB005) (Sparse.both passB006 (Sparse.both passB007 passB008)))) (Sparse.both (Sparse.both (Sparse.both passB009 passB010) (Sparse.both passB011 (Sparse.both passB016 passB022))) (Sparse.both (Sparse.both passB023 passB024) (Sparse.both passB025 (Sparse.both passB026 passB028)))))
end NOTTKernel.R03190
namespace NOTTKernel.R03190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,3,23,2],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03190
