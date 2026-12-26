import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06579
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,31,63,7],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033744655763,[],[[130321915606100000,4,6,7],[42722429043980000,7,7,8],[4424537939540000000,27,9418],[37494061960000000,1,0],[37494061960000000,1,1],[37494061960000000,1,2],[37494061960000000,1,3],[37494061960000000,1,4],[37494061960000000,1,5],[37494061960000000,1,6],[37494061960000000,1,7],[37494061960000000,1,8]]⟩
def wire : List Int := (([9,6,-38174978287916,26,0,0,0,4458282595301,-26547227637240,0,1,1,0,4454533189105,-26547227637240,1,0,3749406196,2,1,1,4454533189105,0,1,0,3749406196,3,2,1,4450783782909,0,2,2,7498812392,1,7498812392,5,2,1,4450783782909,-26547227637240,1,1,7498812392,7,3,1,5508900350602] ++ ([0,2,5,-3174349703079,3,-3174349703079,9,2,1,4450783782909,-26547227637240,1,1,7498812392,11,3,1,4447034376713,0,2,9,11248218588,3,11248218588,13,3,1,4447034376713,-26547227637240,2,9,11248218588,5,11248218588,15,4,1,5505150944406,0,3,13,-4232466270772,11,-4232466270772,7,14997624784,23,4] ++ [1,5505150944406,0,1,7,14997624784,31,5,1,5596275892772,0,2,23,-455624741830,15,-455624741830,63,6,1,5687400841138,0,1,31,-546749690196,95,6,1,4194432975954,0,1,31,8411057500908,127,7,1,4285557924320,0,2,95,-637874638562,63,9812900417726,191,7,1,1557887358156,0,1])) ++ ([63,28906594380874,255,8,1,156044441338,0,2,191,11214743334544,127,33036107863856,263,4,1,5352855909264,0,1,7,624177765352,271,5,1,5349106503068,0,2,263,18747030980,15,780222206690,279,5,1,5349106503068,0,2,263,18747030980,23,780222206690,287,6,1,5440231451434,0,3,279,-546749690196] ++ ([271,-546749690196,31,936266648028,319,7,1,5531356399800,0,2,287,-637874638562,63,1092311089366,351,7,1,4038388534616,0,2,287,9812900417726,95,1092311089366,383,8,1,4129513482982,0,3,351,-728999586928,319,11214743334544,127,1248355530704,447,8,1,1401842916818,0,2,319,33036107863856,191,1248355530704,511,9] ++ [1,0,0,3,447,12616586251362,383,37165621346838,255,1404399972042])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,263,271,279,287,319,351,383,447,511],26,511,-38174978287916,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4458282595301,-26547227637240,36313393421838,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,263,271,279,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,4454533189105,-26547227637240,36309644015642,[(0, 3749406196)],[1,3,5,7,9,11,13,15,23,31,63,95,127,191,255,263,271,279,287,319,351,383,447,511]⟩] [⟨2,4454533189105,0,36309644015642,[(0, 3749406196)],[2,3,7,11,15,23,31,63,95,127,191,255,263,271,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,4450783782909,0,36302145203250,[(2, 7498812392),(1, 7498812392)],[3,7,11,15,23,31,63,95,127,191,255,263,271,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4450783782909,-26547227637240,36302145203250,[(1, 7498812392)],[5,7,13,15,23,31,63,95,127,191,255,263,271,279,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5508900350602,0,40538360880218,[(5, -3174349703079),(3, -3174349703079)],[7,15,23,31,63,95,127,191,255,263,271,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4450783782909,-26547227637240,36302145203250,[(1, 7498812392)],[9,11,13,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4447034376713,0,36290896984662,[(9, 11248218588),(3, 11248218588)],[11,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4447034376713,-26547227637240,36290896984662,[(9, 11248218588),(5, 11248218588)],[13,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,5505150944406,0,40523363255434,[(13, -4232466270772),(11, -4232466270772),(7, 14997624784)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5505150944406,0,40523363255434,[(7, 14997624784)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,5596275892772,0,40978987997264,[(23, -455624741830),(15, -455624741830)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,5687400841138,0,41525737687460,[(31, -546749690196)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,4194432975954,0,33802633197336,[(31, 8411057500908)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,4285557924320,0,34440507835898,[(95, -637874638562),(63, 9812900417726)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨15,1557887358156,0,12619143306586,[(63, 28906594380874)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,156044441338,0,1404399972042,[(191, 11214743334544),(127, 33036107863856)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,5352855909264,0,44486816817440,[(7, 624177765352)],[263,271,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,5349106503068,0,44468069786460,[(263, 18747030980),(15, 780222206690)],[271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5349106503068,0,44468069786460,[(263, 18747030980),(23, 780222206690)],[279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,5440231451434,0,45014819476656,[(279, -546749690196),(271, -546749690196),(31, 936266648028)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,5531356399800,0,45652694115218,[(287, -637874638562),(63, 1092311089366)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,4038388534616,0,36436621759910,[(287, 9812900417726),(95, 1092311089366)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,4129513482982,0,37165621346838,[(351, -728999586928),(319, 11214743334544),(127, 1248355530704)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,1401842916818,0,12616586251362,[(319, 33036107863856),(191, 1248355530704)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 12616586251362),(383, 37165621346838),(255, 1404399972042)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,263,271,279,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(25, 183, 674958840873858),(24, 50, -486833753004746),(23, 100, -3186866246261308),(22, 39, -1244899475798696),(21, 39, -1636057056476904),(20, 28, -1159322636334610),(19, 6, -243714044751024),(18, 11, -451737674325134),(17, 3, -122141706021165),(16, 33, -45077806189374),(15, 11, -152916814055970),(14, 22, -742317541818220),(13, 11, -372353473143440),(12, 11, -470889352245584),(11, 11, -464875105653428),(10, 3, -123969246442869),(9, 8, -335893987050429),(8, 2, -129399418975960),(7, 3, -114457445552220),(6, 1, -64710957706568),(5, 3, -124014239317221),(4, 1, -64710957706568),(3, 2, -76327460138656),(2, 1, -38171228881720),(1, 1, -64718456518960),(0, 1, -64722205925156)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,0,[]⟩,⟨9,9,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06579

namespace NOTTKernel.R06579
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06579

namespace NOTTKernel.R06579
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06579

namespace NOTTKernel.R06579
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06579

namespace NOTTKernel.R06579
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06579

namespace NOTTKernel.R06579
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06579

namespace NOTTKernel.R06579
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,31,63,7],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06579
