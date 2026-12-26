import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05591
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,2,79],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000001,[],[[24679585563800000,0,5,6],[35496294867870000,7,4,5],[31017873287880000,7,5,6],[15633936643940000000,1,7],[1550893664394000000000,5,6,7],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6]]⟩
def wire : List Int := (([8,2,-12968800973746,31,0,0,0,1650893664392,0,0,1,1,0,1638393664392,0,1,0,12500000000,2,1,1,3960236569357,0,1,0,-2309342904965,3,2,1,3947736569357,0,2,2,25000000000,1,-4618685809930,5,2,1,1625893664392,0,1,1,25000000000,7,3,1,4817496978298] ++ ([0,2,5,-9574809941718,3,-2609281226823,9,2,1,1625893664392,0,1,1,25000000000,11,3,1,3935236569357,0,2,9,-6928028714895,3,37500000000,13,3,1,1613393664392,0,2,9,37500000000,5,37500000000,15,4,1,4804996978298,0,3,13,-12766413255624,11,-3479041635764,7,50000000000,23,4] ++ [1,373107082571,0,1,7,17777559582908,31,5,1,360607082571,0,2,23,62500000000,15,22221949478635,39,4,1,4481889895727,0,1,7,1342428330284,47,5,1,4469389895727,0,2,39,62500000000,15,1678035412855,55,5,1,37500000000,0,2,39,22221949478635,23,1678035412855,63,6,1,25000000000])) ++ (([0,3,55,75000000000,47,26666339374362,31,2013642495426,66,2,1,3947736569357,0,1,2,271795855638,67,3,1,3935236569357,0,2,66,37500000000,3,284295855638,71,4,1,4804996978298,0,2,67,-3479041635764,7,296795855638,75,4,1,3922736569357,0,2,67,50000000000,11,296795855638,79,5] ++ [1,4792496978298,0,3,75,-4348802044705,71,62500000000,15,309295855638,87,5,1,360607082571,0,2,71,22221949478635,23,309295855638,95,6,1,348107082571,0,3,87,75000000000,79,26666339374362,31,321795855638,103,5,1,4469389895727,0,2,71,1678035412855,39,62500000000,111,6,1,4456889895727,0,3]) ++ ([103,75000000000,79,2013642495426,47,75000000000,119,6,1,25000000000,0,3,103,26666339374362,87,2013642495426,55,75000000000,127,7,1,12500000000,0,4,119,87500000000,111,31110729270089,95,2349249577997,63,87500000000,207,6,1,4779996978298,0,1,79,75000000000,223,7,1,335607082571,0,2,207,31110729270089] ++ [95,87500000000,239,7,1,4444389895727,0,2,207,2349249577997,111,87500000000,255,8,1,0,0,3,239,35555119165816,223,2684856660568,127,100000000000])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,207,223,239,255],31,255,-12968800973746,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1650893664392,0,10180785054045,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,1638393664392,0,10168285054045,[(0, 12500000000)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,207,223,239,255]⟩] [⟨2,3960236569357,0,17133813768940,[(0, -2309342904965)],[2,3,7,11,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3947736569357,0,17108813768940,[(2, 25000000000),(1, -4618685809930)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1625893664392,0,10143285054045,[(1, 25000000000)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4817496978298,0,19718094995763,[(5, -9574809941718),(3, -2609281226823)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1625893664392,0,11694178718437,[(1, 25000000000)],[9,11,13,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3935236569357,0,20944050338297,[(9, -6928028714895),(3, 37500000000)],[11,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1613393664392,0,11656678718437,[(9, 37500000000),(5, 37500000000)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4804996978298,0,24423091974061,[(13, -12766413255624),(11, -3479041635764),(7, 50000000000)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,373107082571,0,1940535412855,[(7, 17777559582908)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,360607082571,0,2201142495426,[(23, 62500000000),(15, 22221949478635)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4481889895727,0,22484449478635,[(7, 1342428330284)],[39,47,55,63,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4469389895727,0,26853839374362,[(39, 62500000000),(15, 1678035412855)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,37500000000,0,262500000000,[(39, 22221949478635),(23, 1678035412855)],[55,63,119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,25000000000,0,187500000000,[(55, 75000000000),(47, 26666339374362),(31, 2013642495426)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨16,3947736569357,0,20981550338297,[(2, 271795855638)],[66,67,71,75,79,87,95,103,111,119,127,207,223,239,255]⟩] [⟨17,3935236569357,0,20944050338297,[(66, 37500000000),(3, 284295855638)],[67,71,75,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,4804996978298,0,24423091974061,[(67, -3479041635764),(7, 296795855638)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3922736569357,0,24766786907654,[(67, 50000000000),(11, 296795855638)],[75,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,4792496978298,0,29115588952359,[(75, -4348802044705),(71, 62500000000),(15, 309295855638)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,360607082571,0,2201142495426,[(71, 22221949478635),(23, 309295855638)],[87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,348107082571,0,2449249577997,[(87, 75000000000),(79, 26666339374362),(31, 321795855638)],[95,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,4469389895727,0,26853839374362,[(71, 1678035412855),(39, 62500000000)],[103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,4456889895727,0,31210729270089,[(103, 75000000000),(79, 2013642495426),(47, 75000000000)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,25000000000,0,187500000000,[(103, 26666339374362),(87, 2013642495426),(55, 75000000000)],[119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,12500000000,0,100000000000,[(119, 87500000000),(111, 31110729270089),(95, 2349249577997),(63, 87500000000)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨27,4779996978298,0,33795585930657,[(79, 75000000000)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,335607082571,0,2684856660568,[(207, 31110729270089),(95, 87500000000)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,4444389895727,0,35555119165816,[(207, 2349249577997),(111, 87500000000)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(239, 35555119165816),(223, 2684856660568),(127, 100000000000)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,207,223,239]⟩
def initial : Sparse.Cells := [(30, 252, 2467108600160498),(29, 60, -1115815749479556),(28, 60, 342148508356600),(27, 20, -412644651276040),(26, 132, 933177291700414),(25, 24, 112637943079462),(24, 40, -753656089763456),(23, 9, -163597734909574),(22, 40, 129078574230860),(21, 9, 9711530809892),(20, 20, -414144651276040),(19, 6, -98800459758298),(18, 6, -117327928346059),(17, 3, -47228386974184),(16, 1, -15006348023073),(15, 28, 102167710230108),(14, 6, 7954310351052),(13, 11, -217686553486362),(12, 3, -56525519040645),(11, 11, -4029847202250),(10, 3, -7220125282773),(9, 8, -174772817748557),(8, 2, -25787601947492),(7, 3, -52612460351028),(6, 1, -12931300973746),(5, 3, -60552804031497),(4, 1, -12931300973746),(3, 2, -32828130662387),(2, 1, -15278143878711),(1, 1, -12956300973746),(0, 1, -12968800973746)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05591

namespace NOTTKernel.R05591
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05591

namespace NOTTKernel.R05591
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05591

namespace NOTTKernel.R05591
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05591

namespace NOTTKernel.R05591
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05591

namespace NOTTKernel.R05591
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05591

namespace NOTTKernel.R05591
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,2,79],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05591
