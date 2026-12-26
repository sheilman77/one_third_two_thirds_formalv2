import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02949
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,23,87],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005283194543,[],[[435922715053300000,0,2,3],[526635076964300000,0,3,4],[3750824791410000000,1,7],[6603993180000000,1,0],[6603993180000000,1,1],[6603993180000000,1,2],[6603993180000000,1,3],[6603993180000000,1,4],[6603993180000000,1,5],[6603993180000000,1,6]]⟩
def wire : List Int := (([8,2,-6747605549140,26,0,0,0,379705274367,0,0,1,1,0,379044875049,0,1,0,660399318,2,1,1,379044875049,0,1,0,660399318,3,2,1,378384475731,0,2,2,1320798636,1,1320798636,5,2,1,378384475731,0,1,1,1320798636,7,3,1,377724076413] ++ ([0,2,5,1981197954,3,1981197954,9,2,1,378384475731,0,1,1,4360547949169,11,3,1,377724076413,0,2,9,1981197954,3,4361208348487,13,3,1,377724076413,0,2,9,1981197954,5,1981197954,15,4,1,377063677095,0,3,13,2641597272,11,2641597272,7,2641597272,19,3] ++ [1,377724076413,0,1,3,5268331967597,23,4,1,377063677095,0,2,19,2641597272,7,5268992366915,27,4,1,377063677095,0,2,19,4361868747805,11,2641597272,31,5,1,376403277777,0,3,27,3301996590,23,3301996590,15,3301996590,39,4,1,377063677095,0,1,7,2641597272,47,5])) ++ ([1,376403277777,0,2,39,3301996590,15,3301996590,55,5,1,376403277777,0,2,39,5269652766233,23,3301996590,63,6,1,375742878459,0,3,55,3962395908,47,3962395908,31,3962395908,87,5,1,376403277777,0,1,23,3301996590,95,6,1,375742878459,0,2,87,3962395908,31,3962395908] ++ ([119,6,1,375742878459,0,2,87,3962395908,55,3962395908,127,7,1,375082479141,0,3,119,4622795226,95,4622795226,63,4622795226,215,6,1,1320798636,0,1,87,2250494874846,223,7,1,660399318,0,2,215,4622795226,95,2625577353987,247,7,1,660399318,0,2,215,4622795226] ++ [119,2625577353987,255,8,1,0,0,3,247,5283194544,223,5283194544,127,3000659833128])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,215,223,247,255],26,255,-6747605549140,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,379705274367,0,2644728934209,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨1,379044875049,0,2644068534891,[(0, 660399318)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] [⟨2,379044875049,0,2644068534891,[(0, 660399318)],[2,3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend [⟨3,378384475731,0,2642747736255,[(2, 1320798636),(1, 1320798636)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,378384475731,0,2642747736255,[(1, 1320798636)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,377724076413,0,2640766538301,[(5, 1981197954),(3, 1981197954)],[7,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,378384475731,0,2642747736255,[(1, 4360547949169)],[9,11,13,15,27,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,377724076413,0,2640766538301,[(9, 1981197954),(3, 4361208348487)],[11,15,27,31,47,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,377724076413,0,2640766538301,[(9, 1981197954),(5, 1981197954)],[13,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,377063677095,0,2638124941029,[(13, 2641597272),(11, 2641597272),(7, 2641597272)],[15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,377724076413,0,2266344458478,[(3, 5268331967597)],[19,23,27,31,55,63,87,95,119,127,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,377063677095,0,2263702861206,[(19, 2641597272),(7, 5268992366915)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,377063677095,0,2638124941029,[(19, 4361868747805),(11, 2641597272)],[27,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,376403277777,0,2634822944439,[(27, 3301996590),(23, 3301996590),(15, 3301996590)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,377063677095,0,3012547020852,[(7, 2641597272)],[39,47,55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,376403277777,0,3009245024262,[(39, 3301996590),(15, 3301996590)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,376403277777,0,2634822944439,[(39, 5269652766233),(23, 3301996590)],[55,63,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,375742878459,0,3005282628354,[(55, 3962395908),(47, 3962395908),(31, 3962395908)],[63,127,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨18,376403277777,0,2260400864616,[(23, 3301996590)],[87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,375742878459,0,2630860548531,[(87, 3962395908),(31, 3962395908)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,375742878459,0,2630860548531,[(87, 3962395908),(55, 3962395908)],[119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,375082479141,0,3000659833128,[(119, 4622795226),(95, 4622795226),(63, 4622795226)],[127,255]⟩] (HAppend.hAppend (List.replicate 87 (default : Site)) [⟨22,1320798636,0,9905989770,[(87, 2250494874846)],[215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,660399318,0,5283194544,[(215, 4622795226),(95, 2625577353987)],[223,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨24,660399318,0,5283194544,[(215, 4622795226),(119, 2625577353987)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(247, 5283194544),(223, 5283194544),(127, 3000659833128)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(25, 119, 65458623241808),(24, 18, 18975326883909),(23, 28, 11860422374313),(22, 5, 3895730425595),(21, 73, -184668320783782),(20, 13, -19076023119647),(19, 23, -52446701169113),(18, 5, -7356743948635),(17, 37, -113483060546520),(16, 8, -11770790317816),(15, 11, -56677786550938),(14, 3, -20223004667880),(13, 18, -45181092326362),(12, 5, -1376170487849),(11, 5, -7373253931585),(10, 2, -2954584767178),(9, 8, -36491103845548),(8, 2, -9128059155931),(7, 3, -7153248008097),(6, 1, -2386397200653),(5, 3, -20230929459696),(4, 1, -6745624351186),(3, 2, -13491248702372),(2, 1, -6746945149822),(1, 1, -6746945149822),(0, 1, -6747605549140)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,58,[]⟩,⟨3,24,[]⟩]
def batchB002 : List Choice := [⟨5,53,[]⟩,⟨7,18,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,12,[]⟩]
def batchB007 : List Choice := [⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R02949

namespace NOTTKernel.R02949
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02949

namespace NOTTKernel.R02949
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02949

namespace NOTTKernel.R02949
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02949

namespace NOTTKernel.R02949
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02949

namespace NOTTKernel.R02949
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02949

namespace NOTTKernel.R02949
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02949

namespace NOTTKernel.R02949
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB007))
end NOTTKernel.R02949

namespace NOTTKernel.R02949
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,23,87],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02949
