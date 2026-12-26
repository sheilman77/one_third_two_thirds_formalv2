import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01036
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,9,95],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036121016080,[],[[89905355828800000,4,5,6],[1216606409172000000000,5,3,6],[2367132381809000000000,5,6,7],[2917380250807000,12,4,6],[129991369996200000000,25,7,20,173],[45151270100000000,1,0],[45151270100000000,1,1],[45151270100000000,1,2],[45151270100000000,1,3],[45151270100000000,1,4],[45151270100000000,1,5],[45151270100000000,1,6],[45151270100000000,1,7]]⟩
def wire : List Int := (([8,4,-18369477154539,25,0,0,0,2635948416002,0,0,1,1,1,3848039698164,0,1,0,-1212091282162,2,1,1,2631433288992,0,1,0,4515127010,3,2,1,3843524571154,0,2,2,-2424182564324,1,9030254020,5,2,1,3843524571154,0,1,1,9030254020,7,3,1,3904460543188] ++ ([0,2,5,-182807916102,3,-182807916102,9,2,1,3842895233663,0,1,1,10288929002,11,3,1,3838380106653,0,2,9,13545381030,3,15433393503,13,3,1,3838380106653,0,2,9,13545381030,5,15433393503,15,4,1,3899316078687,0,3,13,-243743888136,11,-243743888136,7,20577858004,23,4] ++ [1,982565165371,0,1,7,11687581511268,31,5,1,977420700870,0,2,23,25722322505,15,14609476889085,39,4,1,2935440758847,0,1,7,3876079137364,47,5,1,2930296294346,0,2,39,25722322505,15,4845098921705,55,5,1,13545381030,0,2,39,14609476889085,23,4845098921705,63,6,1,8400916529])) ++ ([0,3,55,30866787006,47,17531372266902,31,5814118706046,73,3,1,4071704462259,0,1,9,-686427685788,75,4,1,4067189335249,0,2,73,18060508040,11,-915236914384,77,4,1,4067189335249,0,2,73,18060508040,13,-915236914384,79,5,1,4128125307283,0,3,77,-304679860170,75,-304679860170,15,-1144046142980] ++ ([95,6,1,1206229929466,0,2,79,17531372266902,31,-1372855371576,111,6,1,3159105522942,0,2,79,5814118706046,47,-1372855371576,127,7,1,237210145125,0,3,111,20453267644719,95,6783138490387,63,-1601664600172,223,7,1,969019784341,0,1,95,1660471015875,255,8,1,0,0,2,223,7752158274728] ++ [127,1897681161000])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,223,255],25,255,-18369477154539,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2635948416002,0,14257088427391,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,223,255]⟩] [⟨1,3848039698164,0,16685786118725,[(0, -1212091282162)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,2631433288992,0,14252573300381,[(0, 4515127010)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,3843524571154,0,16676755864705,[(2, -2424182564324),(1, 9030254020)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3843524571154,0,16676755864705,[(1, 9030254020)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3904460543188,0,16859563780807,[(5, -182807916102),(3, -182807916102)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3842895233663,0,20489413648853,[(1, 10288929002)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3838380106653,0,20475868267823,[(9, 13545381030),(3, 15433393503)],[11,15,31,47,63,75,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3838380106653,0,20475868267823,[(9, 13545381030),(5, 15433393503)],[13,15,31,47,63,77,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3899316078687,0,20719612155959,[(13, -243743888136),(11, -243743888136),(7, 20577858004)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,982565165371,0,5171982269539,[(7, 11687581511268)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,977420700870,0,6110135266874,[(23, 25722322505),(15, 14609476889085)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,2935440758847,0,14936360236919,[(7, 3876079137364)],[39,47,55,63,111,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2930296294346,0,17827388827730,[(39, 25722322505),(15, 4845098921705)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,13545381030,0,326883347834,[(39, 14609476889085),(23, 4845098921705)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,8400916529,0,296016560828,[(55, 30866787006),(47, 17531372266902),(31, 5814118706046)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨16,4071704462259,0,25925572566159,[(9, -686427685788)],[73,75,77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,4067189335249,0,25907512058119,[(73, 18060508040),(11, -915236914384)],[75,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,4067189335249,0,25907512058119,[(73, 18060508040),(13, -915236914384)],[77,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,4128125307283,0,26212191918289,[(77, -304679860170),(75, -304679860170),(15, -1144046142980)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,1206229929466,0,8680819651387,[(79, 17531372266902),(31, -1372855371576)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,3159105522942,0,22350948805719,[(79, 5814118706046),(47, -1372855371576)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,237210145125,0,1897681161000,[(111, 20453267644719),(95, 6783138490387),(63, -1601664600172)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨23,969019784341,0,7752158274728,[(95, 1660471015875)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(223, 7752158274728),(127, 1897681161000)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(24, 106, 372156753460406),(23, 26, -94055531104932),(22, 80, 112841676542410),(21, 26, -414536111791274),(20, 26, -137227777517682),(19, 15, -315987014740121),(18, 3, -61184959430062),(17, 4, -82873907542796),(16, 1, -20257707193487),(15, 28, 1305615143426),(14, 6, -15910580032776),(13, 11, -170659468554507),(12, 3, -48854407293429),(11, 11, -69109937693755),(10, 3, -25419900171717),(9, 8, -160643019602233),(8, 2, -39114838915847),(7, 3, -59888550114197),(6, 1, -19571279507699),(5, 3, -60482644705521),(4, 1, -19572538182681),(3, 2, -40361682774534),(2, 1, -18364962027529),(1, 1, -19581568436701),(0, 1, -18369477154539)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,5,[]⟩,⟨2,8,[]⟩,⟨3,5,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,21,[9,10]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,0,[]⟩,⟨55,13,[1,2]⟩,⟨63,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01036

namespace NOTTKernel.R01036
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01036

namespace NOTTKernel.R01036
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01036

namespace NOTTKernel.R01036
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01036

namespace NOTTKernel.R01036
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01036

namespace NOTTKernel.R01036
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01036

namespace NOTTKernel.R01036
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,9,95],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01036
