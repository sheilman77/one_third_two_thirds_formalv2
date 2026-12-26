import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04368
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,13,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011364452025,[],[[46521410357830000,7,4,5],[6971384849380000000,1,6],[30200668522850000000,1,7],[1633494740001000000000,5,5,7],[14205565030000000,1,0],[14205565030000000,1,1],[14205565030000000,1,2],[14205565030000000,1,3],[14205565030000000,1,4],[14205565030000000,1,5]]⟩
def wire : List Int := (([8,2,-32587466123038,25,0,0,0,3725728676240,0,0,1,1,0,3724308119737,0,1,0,1420556503,2,1,1,3724308119737,0,1,0,1420556503,3,2,1,6512671957679,0,2,2,-5576727675884,1,-5576727675884,5,2,1,3722887563234,0,1,1,2841113006,7,3,1,6511251401176] ++ ([0,2,5,-8365091513826,3,4261669509,9,2,1,3722887563234,0,1,1,2841113006,11,3,1,6511251401176,0,2,9,-8365091513826,3,4261669509,13,3,1,3721467006731,0,2,9,4261669509,5,4261669509,15,4,1,6509830844673,0,3,13,-11153455351768,11,5682226012,7,5682226012,23,4] ++ [1,701400154447,0,1,7,23239404986916,31,5,1,699979597944,0,2,23,7102782515,15,29049256233645,35,3,1,7896402956957,0,1,3,-4151192997834,39,4,1,7894982400454,0,2,35,5682226012,7,-5534923997112,43,4,1,7894982400454,0,2,35,5682226012,11,-5534923997112,47,5,1,7893561843951])) ++ ([0,3,43,7102782515,39,7102782515,15,-6918654996390,55,5,1,2085131153725,0,2,39,29049256233645,23,-6918654996390,63,6,1,2083710597222,0,3,55,8523339018,47,34859107480374,31,-8302385995668,77,4,1,3024328521793,0,1,13,2788553939752,79,5,1,5812692359735,0,2,77,-13941819189710,15,3485692424690] ++ ([95,6,1,2841113006,0,2,79,34859107480374,31,4182830909628,111,6,1,7196423359013,0,2,79,-8302385995668,47,4182830909628,127,7,1,1386572112284,0,3,111,40668958727103,95,-9686116994946,63,4879969394566,191,7,1,697138484938,0,1,63,9706004785988,255,8,1,0,0,2,191,5577107879504] ++ [127,11092576898272])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,191,255],25,255,-32587466123038,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3725728676240,0,20474968738068,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,191,255]⟩] [⟨1,3724308119737,0,20473548181565,[(0, 1420556503)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,191,255]⟩]) (HAppend.hAppend [⟨2,3724308119737,0,23263332576010,[(0, 1420556503)],[2,3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend [⟨3,6512671957679,0,28840060251894,[(2, -5576727675884),(1, -5576727675884)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3722887563234,0,20470707068559,[(1, 2841113006)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6511251401176,0,28835798582385,[(5, -8365091513826),(3, 4261669509)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3722887563234,0,23489353364340,[(1, 2841113006)],[9,11,13,15,31,43,47,63,77,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6511251401176,0,34644229272611,[(9, -8365091513826),(3, 4261669509)],[11,15,31,43,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3721467006731,0,23485091694831,[(9, 4261669509),(5, 4261669509)],[13,15,31,47,63,77,79,95,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6509830844673,0,34638547046599,[(13, -11153455351768),(11, 5682226012),(7, 5682226012)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,701400154447,0,5596393595469,[(7, 23239404986916)],[23,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,699979597944,0,5589290812954,[(23, 7102782515),(15, 29049256233645)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,7896402956957,0,44346574464167,[(3, -4151192997834)],[35,39,43,47,55,63,111,127,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,7894982400454,0,44340892238155,[(35, 5682226012),(7, -5534923997112)],[39,47,55,63,111,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,7894982400454,0,50149322928381,[(35, 5682226012),(11, -5534923997112)],[43,47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,7893561843951,0,50142220145866,[(43, 7102782515),(39, 7102782515),(15, -6918654996390)],[47,63,111,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2085131153725,0,15291636004510,[(39, 29049256233645),(23, -6918654996390)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,2083710597222,0,15283112665492,[(55, 8523339018),(47, 34859107480374),(31, -8302385995668)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨18,3024328521793,0,22323748193990,[(13, 2788553939752)],[77,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,5812692359735,0,36265567383700,[(77, -13941819189710),(15, 3485692424690)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,2841113006,0,1406459903326,[(79, 34859107480374),(31, 4182830909628)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,7196423359013,0,51761535625375,[(79, -8302385995668),(47, 4182830909628)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,1386572112284,0,11092576898272,[(111, 40668958727103),(95, -9686116994946),(63, 4879969394566)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,697138484938,0,5577107879504,[(63, 9706004785988)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 5577107879504),(127, 11092576898272)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(24, 123, 194513893246416),(23, 37, -197521353249667),(22, 86, -768279358296957),(21, 28, -1203485992949476),(20, 21, -124031090080218),(19, 10, -381540217812290),(18, 2, -59580777688536),(17, 37, -556643530331223),(16, 8, -141543447106365),(15, 18, -814212871553810),(14, 5, -218486659132993),(13, 5, -218486659132993),(12, 2, -84627932480506),(11, 11, -137093087077576),(10, 3, -47547104152427),(9, 8, -321961341141854),(8, 2, -65157885568040),(7, 3, -117265319113175),(6, 1, -32583204453529),(5, 3, -117265319113175),(4, 1, -32583204453529),(3, 2, -76325546484838),(2, 1, -32586045566535),(1, 1, -32586045566535),(0, 1, -32587466123038)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,19,[]⟩,⟨3,18,[]⟩,⟨5,19,[]⟩,⟨7,16,[]⟩,⟨9,10,[]⟩,⟨11,7,[]⟩]
def batchB006 : List Choice := [⟨13,8,[]⟩,⟨15,6,[]⟩,⟨23,15,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R04368

namespace NOTTKernel.R04368
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04368

namespace NOTTKernel.R04368
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04368

namespace NOTTKernel.R04368
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04368

namespace NOTTKernel.R04368
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04368

namespace NOTTKernel.R04368
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04368

namespace NOTTKernel.R04368
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R04368

namespace NOTTKernel.R04368
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,13,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04368
