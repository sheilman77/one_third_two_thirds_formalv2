import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10394
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10049964784786,[],[[20377521503900000,4,6,7],[47819354566990000,7,7,8],[10028578656524000000,32,8,500,4721,9442,3],[55516427540000000,1,0],[55516427540000000,1,1],[55516427540000000,1,2],[55516427540000000,1,3],[55516427540000000,1,4],[55516427540000000,1,5],[55516427540000000,1,6],[55516427540000000,1,7],[55516427540000000,1,8]]⟩
def wire : List Int := (([9,7,-43002114433320,25,0,0,0,5064254113046,0,0,1,1,0,5058702470292,0,1,0,5551642754,2,1,0,5058702470292,0,1,0,5551642754,3,2,1,5053150827538,0,2,2,11103285508,1,11103285508,5,2,1,5053150827538,0,1,1,11103285508,7,3,1,6236149242547] ++ [0,2,5,-3548995245027,3,-3548995245027,15,4,1,6230597599793,0,1,7,22206571016,23,4,1,6230597599793,0,1,7,22206571016,31,5,1,6239880792694,0,2,23,-46415964505,15,-46415964505,47,5,1,6225045957039,0,1,15,27758213770,63,6,1,6249163985595,0,2,47,-144708171336]) ++ ([31,-55699157406,95,6,1,6015719099247,0,1,31,1344970160682,127,7,1,6025002292148,0,2,95,-64982350307,63,1569131854129,191,7,1,462067207764,0,1,63,40509677444817,255,8,1,237905514317,0,2,191,1793293547576,127,46296774222648,263,4,1,5998243728230,0,1,7,951622057268,271,5] ++ ([1,5992692085476,0,2,263,27758213770,15,1189527571585,279,5,1,5992692085476,0,2,263,27758213770,23,1189527571585,287,6,1,6001975278377,0,3,279,-55699157406,271,-55699157406,31,1427433085902,303,6,1,5987140442722,0,2,271,33309856524,47,1427433085902,319,7,1,6011258471278,0,3,303,-168826199892] ++ [287,-64982350307,63,1665338600219,351,7,1,5777813584930,0,2,287,1569131854129,95,1665338600219,383,8,1,5787096777831,0,3,351,-74265543208,319,1793293547576,127,1903244114536,447,8,1,224161693447,0,2,319,46296774222648,191,1903244114536,511,9,1,0,0,3,447,2017455241023,383,52083871000479,255,2141149628853])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511],25,511,-43002114433320,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5064254113046,0,40803293097061,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] [⟨1,5058702470292,0,40797741454307,[(0, 5551642754)],[1,3,5,7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,5058702470292,0,40797741454307,[(0, 5551642754)],[2,3,7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,5053150827538,0,40786638168799,[(2, 11103285508),(1, 11103285508)],[3,7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5053150827538,0,40786638168799,[(1, 11103285508)],[5,7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6236149242547,0,44335633413826,[(5, -3548995245027),(3, -3548995245027)],[7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,6230597599793,0,44313426842810,[(7, 22206571016)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6230597599793,0,44328261678465,[(7, 22206571016)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6239880792694,0,44374677642970,[(23, -46415964505),(15, -46415964505)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,6225045957039,0,44285668629040,[(15, 27758213770)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,6249163985595,0,44430376800376,[(47, -144708171336),(31, -55699157406)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,6015719099247,0,48372941501194,[(31, 1344970160682)],[95,127,255,351,383,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨12,6025002292148,0,48437923851501,[(95, -64982350307),(63, 1569131854129)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,462067207764,0,3920699355559,[(63, 40509677444817)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨14,237905514317,0,2141149628853,[(191, 1793293547576),(127, 46296774222648)],[255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5998243728230,0,48206471334073,[(7, 951622057268)],[263,271,279,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,5992692085476,0,48178713120303,[(263, 27758213770),(15, 1189527571585)],[271,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,5992692085476,0,48193547955958,[(263, 27758213770),(23, 1189527571585)],[279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,6001975278377,0,48249247113364,[(279, -55699157406),(271, -55699157406),(31, 1427433085902)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,5987140442722,0,48145403263779,[(271, 33309856524),(47, 1427433085902)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,6011258471278,0,48314229463671,[(303, -168826199892),(287, -64982350307),(63, 1665338600219)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,5777813584930,0,52009605457271,[(287, 1569131854129),(95, 1665338600219)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,5787096777831,0,52083871000479,[(351, -74265543208),(319, 1793293547576),(127, 1903244114536)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,224161693447,0,2017455241023,[(319, 46296774222648),(191, 1903244114536)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 2017455241023),(383, 52083871000479),(255, 2141149628853)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(24, 144, 756999454663770),(23, 45, -2775696597378),(22, 75, -3267169183240938),(21, 24, -1049768305675806),(20, 36, -1631602088431098),(19, 9, -407604696758640),(18, 18, -816722546754090),(17, 6, -272633385259593),(16, 6, -272633385259593),(15, 3, -136748498078451),(14, 24, -21519067472346),(13, 9, -54986677212432),(12, 15, -677123645527818),(11, 6, -271282163897352),(10, 9, -419573774215785),(9, 3, -139453469895897),(8, 6, -279351984861444),(7, 3, -139536744537207),(6, 3, -139536744537207),(5, 3, -139603364250255),(4, 1, -42985459505058),(3, 2, -85970919010116),(2, 1, -42996562790566),(1, 1, -42996562790566),(0, 1, -43002114433320)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[1]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10394

namespace NOTTKernel.R10394
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10394

namespace NOTTKernel.R10394
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10394

namespace NOTTKernel.R10394
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10394

namespace NOTTKernel.R10394
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10394

namespace NOTTKernel.R10394
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10394

namespace NOTTKernel.R10394
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10394
