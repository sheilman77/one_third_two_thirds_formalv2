import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215828991947414709672692,[],[[8917538761923515634293500000,4,3,4],[3490421694879237612455300000,7,4,5],[3591908192617984086211880000,7,5,6],[343541079779200000,24,6,1214711769170000,8602688867880647],[1596032538990340708250000000,1,0],[1596032538990340708250000000,1,1],[1596032538990340708250000000,1,2],[1596032538990340708250000000,1,3],[1596032538990340708250000000,1,4],[1596032538990340708250000000,1,5],[1596032538990340708250000000,1,6]]⟩
def wire : List Int := (([7,0,-22151240136332,26,0,0,1,3444608228863,0,0,1,1,1,3496738825813,0,1,0,-52130596950,2,1,1,3443294310138,0,1,0,1313918725,3,2,1,4230388380675,0,2,2,-1574188141074,1,-1467299109724,5,2,1,3495424907088,0,1,1,2627837450,7,3,1,4996716645155] ++ ([0,2,5,-4503875214201,3,-2298984793440,9,2,1,2707852428859,0,1,1,1577772793908,11,3,1,3441501983721,0,2,9,-2200948664586,3,2366659190862,13,3,1,2706538510134,0,2,9,3941756175,5,2366659190862,15,4,1,4207830248201,0,3,13,-6005166952268,11,-3065313057920,7,3155545587816,23,4] ++ [1,2088431786692,0,1,7,11633139433852,31,5,1,1299545389738,0,2,23,3944431984770,15,14541424292315,39,4,1,4176891451370,0,1,7,3279300775140,47,5,1,3388005054416,0,2,39,3944431984770,15,4099125968925,55,5,1,1268606592907,0,2,39,14541424292315,23,4099125968925,63,6,1,479720195953])) ++ ([0,3,55,4733318381724,47,17449709150778,31,4918951162710,67,3,1,3750668184722,0,1,3,1439160587859,71,4,1,4516996449202,0,2,67,-3065313057920,7,1918880783812,75,4,1,2961781787768,0,2,67,3155545587816,11,1918880783812,79,5,1,3728110052248,0,3,75,-3831641322400,71,3944431984770,15,2398600979765] ++ ([87,5,1,1608711590739,0,2,71,14541424292315,23,2398600979765,95,6,1,819825193785,0,3,87,4733318381724,79,17449709150778,31,2878321175718,103,5,1,3697171255417,0,2,71,4099125968925,39,2398600979765,111,6,1,2908284858463,0,3,103,4733318381724,79,4918951162710,47,2878321175718,119,6,1,788886396954] ++ [0,3,103,17449709150778,87,4918951162710,55,2878321175718,127,7,1,0,0,4,119,5522204778678,111,20357994009241,95,5738776356495,63,3358041371671])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127],26,127,-22151240136332,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3444608228863,0,18342833827561,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨1,3496738825813,0,18394964424511,[(0, -52130596950)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127]⟩] [⟨2,3443294310138,0,19950452221658,[(0, 1313918725)],[2,3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,4230388380675,0,21524640362732,[(2, -1574188141074),(1, -1467299109724)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3495424907088,0,19179909065290,[(1, 2627837450)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4996716645155,0,23823625156172,[(5, -4503875214201),(3, -2298984793440)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2707852428859,0,16817191630603,[(1, 1577772793908)],[9,11,13,15,31,47,63,75,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3441501983721,0,19753103768776,[(9, -2200948664586),(3, 2366659190862)],[11,15,31,47,63,75,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2706538510134,0,16813249874428,[(9, 3941756175),(5, 2366659190862)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4207830248201,0,22818416826696,[(13, -6005166952268),(11, -3065313057920),(7, 3155545587816)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2088431786692,0,12190485722320,[(7, 11633139433852)],[23,31,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,1299545389738,0,8276992534381,[(23, 3944431984770),(15, 14541424292315)],[31,63,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,4176891451370,0,22632784045710,[(7, 3279300775140)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3388005054416,0,20807750522449,[(39, 3944431984770),(15, 4099125968925)],[47,63,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,1268606592907,0,8091359753395,[(39, 14541424292315),(23, 4099125968925)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,479720195953,0,3358041371671,[(55, 4733318381724),(47, 17449709150778),(31, 4918951162710)],[63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,3750668184722,0,21917267175783,[(3, 1439160587859)],[67,71,75,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,4516996449202,0,24982580233703,[(67, -3065313057920),(7, 1918880783812)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,2961781787768,0,19356844184873,[(67, 3155545587816),(11, 1918880783812)],[75,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3728110052248,0,23188485507273,[(75, -3831641322400),(71, 3944431984770),(15, 2398600979765)],[79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,1608711590739,0,10441155941388,[(71, 14541424292315),(23, 2398600979765)],[87,95,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,819825193785,0,5738776356495,[(87, 4733318381724),(79, 17449709150778),(31, 2878321175718)],[95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,3697171255417,0,22971913929456,[(71, 4099125968925),(39, 2398600979765)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,2908284858463,0,20357994009241,[(103, 4733318381724),(79, 4918951162710),(47, 2878321175718)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,788886396954,0,5522204778678,[(103, 17449709150778),(87, 4918951162710),(55, 2878321175718)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 5522204778678),(111, 20357994009241),(95, 5738776356495),(63, 3358041371671)],[127]⟩]))))))).toArray,[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(25, 124, 113950624066994),(24, 22, -112755266187672),(23, 37, -625453140943140),(22, 8, -164755855478233),(21, 37, -214026587001574),(20, 8, -87482847885147),(19, 18, -398152559987367),(18, 5, -97936741922824),(17, 5, -123587818688973),(16, 2, -44516463025969),(15, 28, -114908548870556),(14, 6, -56735772386504),(13, 11, -220613926393010),(12, 3, -68859469573180),(11, 11, -112014023829754),(10, 3, -43797953597044),(9, 8, -196380760525540),(8, 2, -40455739888169),(7, 3, -65488012423923),(6, 1, -20625597939374),(5, 3, -78697371898600),(4, 1, -22200742895832),(3, 2, -47394784201687),(2, 1, -22149926217607),(1, 1, -22203370733282),(0, 1, -22151240136332)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,5,[]⟩,⟨1,4,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00234

namespace NOTTKernel.R00234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00234

namespace NOTTKernel.R00234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00234

namespace NOTTKernel.R00234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00234

namespace NOTTKernel.R00234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00234

namespace NOTTKernel.R00234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00234

namespace NOTTKernel.R00234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00234
