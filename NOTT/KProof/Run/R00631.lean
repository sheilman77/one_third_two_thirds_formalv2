import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005106621374,[],[[175557158304900000,0,2,3],[401690146053300000,0,3,4],[372652996632500000,0,4,5],[2504984950470000,7,2,3],[12524924752350000000,25,6,20,157],[7295173390000000,1,0],[7295173390000000,1,1],[7295173390000000,1,2],[7295173390000000,1,3],[7295173390000000,1,4],[7295173390000000,1,5],[7295173390000000,1,6]]⟩
def wire : List Int := (([7,4,-5080148417465,22,0,0,0,255605116419,0,0,1,1,1,317137000024,0,1,0,-61531883605,2,1,1,254875599080,0,1,0,729517339,3,2,1,316407482685,0,2,2,-123063767210,1,1459034678,5,2,1,3647586695,0,1,1,626978826658,7,3,1,2918069356] ++ [0,2,5,2188552017,3,940468239987,9,2,1,566905977732,0,1,1,1256033627633,11,3,1,566176460393,0,2,9,2188552017,3,1006264649925,13,3,1,253416564403,0,2,9,940468239987,5,-749306933124,15,4,1,252687047064,0,3,13,2918069356,11,1253957653316,7,-999075910832,19,3]) ++ ([1,315677965346,0,1,3,4019090012550,23,4,1,2188552017,0,2,19,1253957653316,7,4019819529889,27,4,1,565446943054,0,2,19,756495672217,11,2918069356,31,5,1,251957529725,0,3,27,1567447066645,23,-1248844888540,15,3647586695,37,3,1,2918069356,0,1,5,3728718518342,39,4] ++ ([1,2188552017,0,2,37,2918069356,7,3729448035681,45,4,1,252687047064,0,2,37,-999075910832,13,3729448035681,47,5,1,251957529725,0,3,45,3647586695,39,-1248844888540,15,3730177553020,55,5,1,1459034678,0,2,39,4020549047228,23,3647586695,63,6,1,251228012386,0,3,55,-1498613866248] ++ [47,4377104034,31,4377104034,111,6,1,729517339,0,1,47,1507368074316,127,7,1,0,0,2,111,5106621373,63,1758596086702])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,111,127],22,127,-5080148417465,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,255605116419,0,1335180361669,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,111,127]⟩] [⟨1,317137000024,0,1396712245274,[(0, -61531883605)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,111,127]⟩]) (HAppend.hAppend [⟨2,254875599080,0,1584949339376,[(0, 729517339)],[2,3,7,11,15,19,23,27,31,39,47,55,63,111,127]⟩] (HAppend.hAppend [⟨3,316407482685,0,1708013106586,[(2, -123063767210),(1, 1459034678)],[3,7,11,15,19,23,27,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3647586695,0,769733418616,[(1, 626978826658)],[5,7,13,15,23,31,37,39,45,47,55,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2918069356,0,767544866599,[(5, 2188552017),(3, 940468239987)],[7,15,23,31,39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,566905977732,0,2710007086774,[(1, 1256033627633)],[9,11,13,15,27,31,45,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,566176460393,0,3020578430747,[(9, 2188552017),(3, 1006264649925)],[11,15,27,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,253416564403,0,1769538846787,[(9, 940468239987),(5, -749306933124)],[13,15,31,45,47,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,252687047064,0,1766620777431,[(13, 2918069356),(11, 1253957653316),(7, -999075910832)],[15,31,47,63,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,315677965346,0,1517587460465,[(3, 4019090012550)],[19,23,27,31,55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,2188552017,0,263629807149,[(19, 1253957653316),(7, 4019819529889)],[23,31,55,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,565446943054,0,3330420257381,[(19, 756495672217),(11, 2918069356)],[27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,251957529725,0,1762973190736,[(27, 1567447066645),(23, -1248844888540),(15, 3647586695)],[31,63,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,2918069356,0,266547876505,[(5, 3728718518342)],[37,39,45,47,55,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,2188552017,0,263629807149,[(37, 2918069356),(7, 3729448035681)],[39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,252687047064,0,1516122282384,[(37, -999075910832),(13, 3729448035681)],[45,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,251957529725,0,1512474695689,[(45, 3647586695),(39, -1248844888540),(15, 3730177553020)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,1459034678,0,259982220454,[(39, 4020549047228),(23, 3647586695)],[55,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,251228012386,0,1758596086702,[(55, -1498613866248),(47, 4377104034),(31, 4377104034)],[63,127]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨20,729517339,0,5106621373,[(47, 1507368074316)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(111, 5106621373),(63, 1758596086702)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,111]⟩
def initial : Sparse.Cells := [(21, 57, 25564838232652),(20, 15, 9736535346210),(19, 42, -58109332075637),(18, 9, 12820002578089),(17, 15, -12873985768530),(16, 3, -2535349636526),(15, 4, -2569001155820),(14, 1, -785982956070),(13, 18, -44712268522086),(12, 5, -12996411111424),(11, 5, -711430388478),(10, 2, -2304523908628),(9, 8, -32626618606269),(8, 2, -8209186840986),(7, 3, -12213632755298),(6, 1, -3885646673437),(5, 3, -12974280376149),(4, 1, -4514701474412),(3, 2, -10342703933728),(2, 1, -5079418900126),(1, 1, -5141680301070),(0, 1, -5080148417465)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,120,[]⟩]
def batchB001 : List Choice := [⟨2,41,[]⟩,⟨3,25,[]⟩]
def batchB003 : List Choice := [⟨5,62,[]⟩,⟨7,20,[]⟩,⟨9,11,[]⟩]
def batchB006 : List Choice := [⟨11,6,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨37,4,[]⟩,⟨39,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R00631

namespace NOTTKernel.R00631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00631

namespace NOTTKernel.R00631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00631

namespace NOTTKernel.R00631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00631

namespace NOTTKernel.R00631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 20, 3015830744291195370839351283854139293999189739123523150125752881233251107050262416366447402383508589249624283225852571695265848832280805533330094085619489228845106854206481272968602275460484065195203338791501497438612660774093930176070799194558197014954205585538459120989501263719110590954995467406899748754712201940384197617571151423245192643783179542433305373412137447959253147243025155592089359194459469358203037518813894111100904254983032943005752241006577741907194519186021581744574610229602781341475293438181799026094052077219601804408481545326279489204436971016584996080617165156030156540971322238754813129584757736119635123338567219080598442737685)] 14 435066060979762673154596537395479181241882625)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 10, 302399392236243336288167873232315045966767428691514886665663874330099505194796269630219151255388892803144045110278861441890085824462720295549432422228585684514762578990197512890089429969631664751058052579836449751693902853771410531243416264865778655176563095378237466059953942590661566992980775659000261277172994252198998426399043485717)] 1 39),(Sparse.frame 127 [(562949953421312, 20, 3015830744291195370839351283854139293999189739123523150125752881233251107050262416366447402383508589249624283225852571695265848832280805533330094085619489228845106854206481272968602275460484065195203338791501497438612660774093930176070799194558197014954205585538459120989501263719110590954995467406899748754712201940384197617571151423245192643783179542433305373412137447959253147243025155592089359194459469358203037518813894111100904254983032943005752241006577741907194519186021581744574610229602781341475293438181799026094052077219601804408481545326279489204436971016584996080617165156030156540971322238754813129584757736119635123338567219080598442737685)] 10 24730642336394491460089087547401)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 120 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 24 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00631

namespace NOTTKernel.R00631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00631

namespace NOTTKernel.R00631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00631

namespace NOTTKernel.R00631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00631

namespace NOTTKernel.R00631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00631

namespace NOTTKernel.R00631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB006))
end NOTTKernel.R00631

namespace NOTTKernel.R00631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00631
