import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,2,79],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10079258507720,[],[[40290482649100000,4,4,5],[47985475867540000,7,5,6],[32393583225650000000,1,7],[1569096577655000000000,5,6,7],[99073134650000000,1,0],[99073134650000000,1,1],[99073134650000000,1,2],[99073134650000000,1,3],[99073134650000000,1,4],[99073134650000000,1,5],[99073134650000000,1,6]]⟩
def wire : List Int := (([8,2,-28936790494946,33,0,0,0,3308709516818,0,0,1,1,0,3298802203353,0,1,0,9907313465,2,1,1,6060577783696,0,1,0,-2751868266878,3,2,1,6050670470231,0,2,2,19814626930,1,-5503736533756,5,2,1,3318226361257,0,1,1,-38848315808,7,3,1,6099426099504] ++ ([0,2,5,-8343599214741,3,-146266887819,9,2,1,3288894889888,0,1,1,19814626930,11,3,1,6040763156766,0,2,9,-8255604800634,3,29721940395,13,3,1,3308319047792,0,2,9,-58272473712,5,29721940395,15,4,1,6089518786039,0,3,13,-11124798952988,11,-195022517092,7,39629253860,21,3] ++ [1,2876082749933,0,1,5,1326430833972,23,4,1,5657282488180,0,2,21,-11124798952988,7,1768574445296,29,4,1,2866175436468,0,2,21,39629253860,13,1768574445296,31,5,1,5647375174715,0,3,29,-13905998691235,23,49536567325,15,2210718056620,39,4,1,471865551720,0,1,7,22510242191136,47,5])) ++ (([1,461958238255,0,2,39,49536567325,15,28137802738920,55,5,1,29721940396,0,2,39,2210718056620,23,28137802738920,63,6,1,19814626931,0,3,55,59443880790,47,2652861667944,31,33765363286704,66,2,1,7711024901675,0,1,2,-3300894235958,67,3,1,7701117588210,0,2,66,29721940395,3,-4951341353937] ++ [71,4,1,7749873217483,0,2,67,-195022517092,7,-6601788471916,75,4,1,7691210274745,0,2,67,39629253860,11,-6601788471916,79,5,1,7739965904018,0,3,75,-243778146365,71,49536567325,15,-8252235589895,87,5,1,7307729606159,0,2,71,2210718056620,23,-8252235589895,95,6,1,7297822292694,0,3]) ++ ([87,59443880790,79,2652861667944,31,-9902682707874,103,5,1,2122312669699,0,2,71,28137802738920,39,-8252235589895,111,6,1,2112405356234,0,3,103,59443880790,79,33765363286704,47,-9902682707874,119,6,1,1680169058375,0,3,103,2652861667944,87,33765363286704,55,-9902682707874,127,7,1,1670261744910,0,4,119,69351194255] ++ [111,3095005279268,95,39392923834488,63,-11553129825853,207,6,1,6069704159108,0,1,79,10021570469460,223,7,1,5627560547784,0,2,207,3095005279268,95,11691832214370,239,7,1,442143611324,0,2,207,39392923834488,111,11691832214370,255,8,1,0,0,3,239,3537148890592,223,45020484382272,127,13362093959280])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,207,223,239,255],33,255,-28936790494946,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3308709516818,0,18216828044889,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3298802203353,0,18206920731424,[(0, 9907313465)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,207,223,239,255]⟩] [⟨2,6060577783696,0,26462916001084,[(0, -2751868266878)],[2,3,7,11,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6050670470231,0,26443101374154,[(2, 19814626930),(1, -5503736533756)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3318226361257,0,18245769047232,[(1, -38848315808)],[5,7,13,15,21,23,29,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6099426099504,0,26589368261973,[(5, -8343599214741),(3, -146266887819)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,3288894889888,0,21416557113591,[(1, 19814626930)],[9,11,13,15,29,31,47,63,75,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6040763156766,0,32404606023199,[(9, -8255604800634),(3, 29721940395)],[11,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3308319047792,0,21474829587303,[(9, -58272473712),(5, 29721940395)],[13,15,29,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6089518786039,0,32599628540291,[(13, -11124798952988),(11, -195022517092),(7, 39629253860)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,2876082749933,0,18881411800149,[(5, 1326430833972)],[21,23,29,31,55,63,87,95,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,5657282488180,0,30006210753137,[(21, -11124798952988),(7, 1768574445296)],[23,31,55,63,87,95,119,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,2866175436468,0,21668328728896,[(21, 39629253860),(13, 1768574445296)],[29,31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,5647375174715,0,35574327420131,[(29, -13905998691235),(23, 49536567325),(15, 2210718056620)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,471865551720,0,4079126070837,[(7, 22510242191136)],[39,47,55,63,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,461958238255,0,4461825801371,[(39, 49536567325),(15, 28137802738920)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,29721940396,0,1868408014217,[(39, 2210718056620),(23, 28137802738920)],[55,63,119,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,19814626931,0,1808964133427,[(55, 59443880790),(47, 2652861667944),(31, 33765363286704)],[63,127,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,7711024901675,0,43260927147975,[(2, -3300894235958)],[66,67,71,75,79,87,95,103,111,119,127,207,223,239,255]⟩] [⟨19,7701117588210,0,43231205207580,[(66, 29721940395),(3, -4951341353937)],[67,71,75,79,87,95,103,111,119,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,7749873217483,0,43426227724672,[(67, -195022517092),(7, -6601788471916)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,7691210274745,0,48750566245301,[(67, 39629253860),(11, -6601788471916)],[75,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,7739965904018,0,48994344391666,[(75, -243778146365),(71, 49536567325),(15, -8252235589895)],[79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,7307729606159,0,47196808440239,[(71, 2210718056620),(23, -8252235589895)],[87,95,119,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,7297822292694,0,52755017793768,[(87, 59443880790),(79, 2652861667944),(31, -9902682707874)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2122312669699,0,15288424985752,[(71, 28137802738920),(39, -8252235589895)],[103,111,119,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,2112405356234,0,15228981104962,[(103, 59443880790),(79, 33765363286704),(47, -9902682707874)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1680169058375,0,13431445153535,[(103, 2652861667944),(87, 33765363286704),(55, -9902682707874)],[119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,1670261744910,0,13362093959280,[(119, 69351194255),(111, 3095005279268),(95, 39392923834488),(63, -11553129825853)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨29,6069704159108,0,42930072725080,[(79, 10021570469460)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,5627560547784,0,45020484382272,[(207, 3095005279268),(95, 11691832214370)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,442143611324,0,3537148890592,[(207, 39392923834488),(111, 11691832214370)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,0,0,0,[(239, 3537148890592),(223, 45020484382272),(127, 13362093959280)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,207,223,239]⟩
def initial : Sparse.Cells := [(32, 269, 2102452029308444),(31, 60, 150062231111645),(30, 65, -1876080257706958),(29, 20, -623177962261655),(28, 144, -1234231892515763),(27, 26, -281048640912711),(26, 40, -482291571891260),(25, 9, -127154231020771),(24, 45, -1840934850677313),(23, 10, -391958077558291),(22, 20, -823609371650855),(21, 6, -233851148594086),(20, 6, -235053738920215),(19, 3, -110961977615392),(18, 1, -34989552997782),(17, 33, -146988459554640),(16, 7, -54146941257067),(15, 11, -98440720094210),(14, 3, -36170601764391),(13, 15, -530478833016837),(12, 3, -81963873104022),(11, 4, -137159704618216),(10, 1, -27639300663317),(9, 8, -287521149943154),(8, 2, -57901350585157),(7, 3, -103202693324526),(6, 1, -28907068554551),(5, 3, -103701328337799),(4, 1, -28965731497289),(3, 2, -66099463850131),(2, 1, -31688658761824),(1, 1, -28926883181481),(0, 1, -28936790494946)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,18,[]⟩,⟨3,20,[]⟩,⟨5,26,[]⟩,⟨7,22,[]⟩]
def batchB004 : List Choice := [⟨9,8,[]⟩,⟨11,3,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩,⟨21,8,[]⟩,⟨23,6,[]⟩,⟨29,3,[]⟩,⟨31,0,[]⟩,⟨39,20,[]⟩,⟨47,4,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R03396

namespace NOTTKernel.R03396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03396

namespace NOTTKernel.R03396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03396

namespace NOTTKernel.R03396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03396

namespace NOTTKernel.R03396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03396

namespace NOTTKernel.R03396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03396

namespace NOTTKernel.R03396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R03396

namespace NOTTKernel.R03396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,2,79],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03396
