import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,159],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031204769849,[],[[223908305560100000,3,5,6,5],[38804584721990000,7,6,7],[22425502522510000000,1,8],[1641375416598000000000,5,7,8],[34671966500000000,1,0],[34671966500000000,1,1],[34671966500000000,1,2],[34671966500000000,1,3],[34671966500000000,1,4],[34671966500000000,1,5],[34671966500000000,1,6],[34671966500000000,1,7]]⟩
def wire : List Int := (([9,5,-21113808984938,28,0,0,0,2270287825449,0,0,1,1,0,2266820628799,0,1,0,3467196650,2,1,0,2266820628799,0,1,0,3467196650,3,2,0,2263353432149,0,2,2,6934393300,1,6934393300,5,2,1,2263353432149,0,1,1,6934393300,7,3,1,2468120959670] ++ ([0,2,5,-614302582563,3,-614302582563,9,2,1,2263353432149,0,1,1,6934393300,11,3,1,2259886235499,0,2,9,10401589950,3,10401589950,13,3,1,2259886235499,0,2,9,10401589950,5,10401589950,15,4,1,2464653763020,0,3,13,-819070110084,11,-819070110084,7,13868786600,23,4] ++ [1,5070517132884,0,1,7,-10409584692856,31,5,1,5067049936234,0,2,23,17335983250,15,-13011980866070,39,4,1,17335983249,0,1,7,9803139905684,47,5,1,13868786599,0,2,39,17335983250,15,12253924882105,55,5,1,2619732156463,0,2,39,-13011980866070,23,12253924882105,63,6,1,2616264959813])) ++ ([0,3,55,20803179900,47,-15614377039284,31,14704709858526,95,6,1,2457719369721,0,1,31,15655983399078,127,7,1,6934393300,0,2,95,17155494834947,63,18265313965591,151,5,1,5664757575237,0,1,23,-2971202211765,159,6,1,5661290378587,0,2,151,20803179900,31,-3565442654118,183,6,1,3213972598816] ++ ([0,2,151,14704709858526,55,-3565442654118,191,7,1,3210505402166,0,3,183,24270376550,159,17155494834947,63,-4159683096471,223,7,1,3051959812074,0,2,159,18265313965591,95,-4159683096471,255,8,1,601174835653,0,3,223,19606279811368,191,20874644532104,127,-4753923538824,415,7,1,5060115542934,0,1,159,4208223849571] ++ [447,8,1,2609330566513,0,2,415,19606279811368,191,4809398685224,479,8,1,2450784976421,0,2,415,20874644532104,223,4809398685224,511,9,1,0,0,3,479,22057064787789,447,23483975098617,255,5410573520877])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511],28,511,-21113808984938,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2270287825449,0,12524161804681,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2266820628799,0,12520694608031,[(0, 3467196650)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] [⟨2,2266820628799,0,12520694608031,[(0, 3467196650)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,2263353432149,0,12513760214731,[(2, 6934393300),(1, 6934393300)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2263353432149,0,12513760214731,[(1, 6934393300)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2468120959670,0,13128062797294,[(5, -614302582563),(3, -614302582563)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2263353432149,0,14752843270331,[(1, 6934393300)],[9,11,13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2259886235499,0,14742441680381,[(9, 10401589950),(3, 10401589950)],[11,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2259886235499,0,14742441680381,[(9, 10401589950),(5, 10401589950)],[13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2464653763020,0,15561511790465,[(13, -819070110084),(11, -819070110084),(7, 13868786600)],[15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5070517132884,0,31196692009649,[(7, -10409584692856)],[23,31,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5067049936234,0,33468128216078,[(23, 17335983250),(15, -13011980866070)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,17335983249,0,3324922891610,[(7, 9803139905684)],[39,47,55,63,127,183,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,13868786599,0,3307586908360,[(39, 17335983250),(15, 12253924882105)],[47,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2619732156463,0,18942767127544,[(39, -13011980866070),(23, 12253924882105)],[55,63,127,183,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,2616264959813,0,18921963947644,[(55, 20803179900),(47, -15614377039284),(31, 14704709858526)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨16,2457719369721,0,17812144817000,[(31, 15655983399078)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,6934393300,0,656649982053,[(95, 17155494834947),(63, 18265313965591)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,5664757575237,0,41014198288057,[(23, -2971202211765)],[151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,5661290378587,0,43282167297836,[(151, 20803179900),(31, -3565442654118)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨20,3213972598816,0,26309488429531,[(151, 14704709858526),(55, -3565442654118)],[183,191,255,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,3210505402166,0,26285218052981,[(183, 24270376550),(159, 17155494834947),(63, -4159683096471)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,3051959812074,0,25016853332245,[(159, 18265313965591),(95, -4159683096471)],[223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,601174835653,0,5410573520877,[(223, 19606279811368),(191, 20874644532104),(127, -4753923538824)],[255,511]⟩] (List.replicate 159 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,5060115542934,0,42931709319893,[(159, 4208223849571)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,2609330566513,0,23483975098617,[(415, 19606279811368),(191, 4809398685224)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,2450784976421,0,22057064787789,[(415, 20874644532104),(223, 4809398685224)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 22057064787789),(447, 23483975098617),(255, 5410573520877)],[511]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(27, 219, 741211899015759),(26, 39, -560629955698709),(25, 65, -1185179428062612),(24, 14, -460635442546614),(23, 115, -521878580257651),(22, 25, -512474503732151),(21, 51, -1244311235821574),(20, 9, -216973779174363),(19, 14, -519550576440608),(18, 3, -105295490646516),(17, 39, -134453689111294),(16, 11, -202881808748636),(15, 28, -631711114583623),(14, 6, -134399762178717),(13, 11, -112332206357474),(12, 3, -35743710215601),(11, 11, -375097626138494),(10, 3, -96381884011221),(9, 8, -174671903148463),(8, 2, -42186011610076),(7, 3, -63279017415114),(6, 1, -21103407394988),(5, 3, -65153129932653),(4, 1, -21103407394988),(3, 2, -42206814789976),(2, 1, -21110341788288),(1, 1, -21110341788288),(0, 1, -21113808984938)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,39,[]⟩,⟨7,26,[]⟩,⟨9,25,[]⟩]
def batchB003 : List Choice := [⟨11,15,[]⟩,⟨13,15,[]⟩,⟨15,11,[]⟩,⟨23,0,[]⟩,⟨31,4,[]⟩,⟨39,21,[18]⟩,⟨47,10,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,2,[]⟩]
def batchB013 : List Choice := [⟨127,3,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB013))⟩
end NOTTKernel.R01790

namespace NOTTKernel.R01790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01790

namespace NOTTKernel.R01790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01790

namespace NOTTKernel.R01790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01790

namespace NOTTKernel.R01790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01790

namespace NOTTKernel.R01790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01790

namespace NOTTKernel.R01790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01790

namespace NOTTKernel.R01790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB013))
end NOTTKernel.R01790

namespace NOTTKernel.R01790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,159],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01790
