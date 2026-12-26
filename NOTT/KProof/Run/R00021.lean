import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,0,1,1,17],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10045958199052,[],[[13824199844910000,7,1,2],[180829859464700000,4,2,3],[34046407104310000,7,3,4],[18159582944890000000,1,5],[1596342115784000000000,5,4,5],[76596998420000000,1,0],[76596998420000000,1,1],[76596998420000000,1,2],[76596998420000000,1,3],[76596998420000000,1,4]]⟩
def wire : List Int := (([6,3,-11234377920070,28,0,0,0,2329501418532,0,0,1,1,1,4896051420743,0,1,0,-2566550002211,2,1,1,595821247054,0,1,0,1733680171478,3,2,1,3162371249265,0,2,2,-5133100004422,1,3467360342956,4,1,1,1764318970844,0,1,0,565182447688,5,2,1,4330868973055] ++ ([0,2,4,-5133100004422,1,1130364895376,6,2,1,30638799366,0,2,4,3467360342956,2,1130364895376,7,3,1,2597188801577,0,3,6,-7699650006633,5,5201040514434,3,1695547343064,9,2,1,2314182018850,0,1,1,5163738803786,11,3,1,580501847372,0,2,9,5201040514434,3,7745608205679,13,3] ++ [1,1748999571162,0,2,9,1695547343064,5,7745608205679,15,4,1,15319399684,0,3,13,6934720685912,11,2260729790752,7,10327477607572,17,2,1,5100348199764,0,1,1,-408593558042,19,3,1,3366668028286,0,2,17,5201040514434,3,-612890337063,21,3,1,4535165752076,0,2,17,1695547343064,5,-612890337063])) ++ (([23,4,1,2801485580598,0,3,21,6934720685912,19,2260729790752,7,-817187116084,25,3,1,2518478797871,0,2,17,7745608205679,9,-612890337063,27,4,1,784798626393,0,3,25,6934720685912,19,10327477607572,11,-817187116084,29,4,1,1953296350183,0,3,25,2260729790752,21,10327477607572,13,-817187116084,31,5] ++ [1,219616178705,0,4,29,8668400857390,27,2825912238440,23,12909347009465,15,-1021483895105,49,3,1,4880732021059,0,1,17,658848536115,51,4,1,3147051849581,0,2,49,6934720685912,19,878464714820,53,4,1,4315549573371,0,2,49,2260729790752,21,878464714820,55,5,1,2581869401893,0,3,53,8668400857390]) ++ ([51,2825912238440,23,1098080893525,57,4,1,2298862619166,0,2,49,10327477607572,25,878464714820,59,5,1,565182447688,0,3,57,8668400857390,51,12909347009465,27,1098080893525,61,5,1,1733680171478,0,3,57,2825912238440,53,12909347009465,29,1098080893525,63,6,1,0,0,4,61,10402081028868,59,3391094686128] ++ [55,15491216411358,31,1317697072230])))
def view : Image := ⟨[0,1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,49,51,53,55,57,59,61,63],28,63,-11234377920070,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2329501418532,0,5788085844918,[],[0,1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,49,51,53,55,57,59,61,63]⟩] (HAppend.hAppend [⟨1,4896051420743,0,12921722286097,[(0, -2566550002211)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,49,51,53,55,57,59,61,63]⟩] [⟨2,595821247054,0,4054405673440,[(0, 1733680171478)],[2,3,6,7,11,15,19,23,27,31,51,55,59,63]⟩])) (HAppend.hAppend [⟨3,3162371249265,0,10302551173556,[(2, -5133100004422),(1, 3467360342956)],[3,7,11,15,19,23,27,31,51,55,59,63]⟩] (HAppend.hAppend [⟨4,1764318970844,0,6391401121020,[(0, 565182447688)],[4,5,6,7,13,15,21,23,29,31,53,55,61,63]⟩] [⟨5,4330868973055,0,14976542068716,[(4, -5133100004422),(1, 1130364895376)],[5,7,13,15,21,23,29,31,53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨6,30638799366,0,2924040778064,[(4, 3467360342956),(2, 1130364895376)],[6,7,15,23,31,55,63]⟩] (HAppend.hAppend [⟨7,2597188801577,0,10623690784697,[(6, -7699650006633),(5, 5201040514434),(3, 1695547343064)],[7,15,23,31,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨8,2314182018850,0,7757983482311,[(1, 5163738803786)],[9,11,13,15,25,27,29,31,57,59,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,580501847372,0,2556942967877,[(9, 5201040514434),(3, 7745608205679)],[11,15,27,31,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨10,1748999571162,0,7230933863037,[(9, 1695547343064),(5, 7745608205679)],[13,15,29,31,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,15319399684,0,296213177125,[(13, 6934720685912),(11, 2260729790752),(7, 10327477607572)],[15,31,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,5100348199764,0,18823938202261,[(1, -408593558042)],[17,19,21,23,25,27,29,31,49,51,53,55,57,59,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,3366668028286,0,14471086918242,[(17, 5201040514434),(3, -612890337063)],[19,23,27,31,51,55,59,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨14,4535165752076,0,20313575537192,[(17, 1695547343064),(5, -612890337063)],[21,23,29,31,53,55,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,2801485580598,0,14227044081695,[(21, 6934720685912),(19, 2260729790752),(7, -817187116084)],[23,31,55,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,2518478797871,0,11078329996582,[(17, 7745608205679),(9, -612890337063)],[25,27,29,31,57,59,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,784798626393,0,4143609310670,[(25, 6934720685912),(19, 10327477607572),(11, -817187116084)],[27,31,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,1953296350183,0,9986097929620,[(25, 2260729790752),(21, 10327477607572),(13, -817187116084)],[29,31,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,219616178705,0,1317697072230,[(29, 8668400857390),(27, 2825912238440),(23, 12909347009465),(15, -1021483895105)],[31,63]⟩] (List.replicate 17 (default : Site)))) (HAppend.hAppend [⟨20,4880732021059,0,22386973151090,[(17, 658848536115)],[49,51,53,55,57,59,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,3147051849581,0,16300441695593,[(49, 6934720685912),(19, 878464714820)],[51,55,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,4315549573371,0,23311428038333,[(49, 2260729790752),(21, 878464714820)],[53,55,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨23,2581869401893,0,15491216411358,[(53, 8668400857390),(51, 2825912238440),(23, 1098080893525)],[55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,2298862619166,0,12059495543518,[(49, 10327477607572),(25, 878464714820)],[57,59,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨25,565182447688,0,3391094686128,[(57, 8668400857390),(51, 12909347009465),(27, 1098080893525)],[59,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨26,1733680171478,0,10402081028868,[(57, 2825912238440),(53, 12909347009465),(29, 1098080893525)],[61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,0,0,0,[(61, 10402081028868),(59, 3391094686128),(55, 15491216411358),(31, 1317697072230)],[63]⟩]))))))).toArray,[1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,49,51,53,55,57,59,61]⟩
def initial : Sparse.Cells := [(27, 90, 407008467397494),(26, 15, -43945207917018),(25, 15, 8637189653532),(24, 3, -17180258637198),(23, 20, -156244651975580),(22, 4, -50867162324090),(21, 4, -39182185086190),(20, 1, -13550672944208),(19, 40, 29131290795260),(18, 8, -44797558857110),(17, 8, -21427604381310),(16, 2, -15713992730202),(15, 12, -125349527670920),(14, 3, -42212613315094),(13, 3, -35201626972354),(12, 1, -14209521480323),(11, 12, -13902880434360),(10, 3, -19923283867782),(9, 3, -12912297525042),(8, 1, -8637189118495),(7, 6, -70618516116960),(6, 2, -15572167982642),(5, 2, -28472858503709),(4, 1, -10669195472382),(3, 2, -24967365332339),(2, 1, -9500697748592),(1, 1, -13800927922281),(0, 1, -11234377920070)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,10,[]⟩,⟨3,2,[]⟩,⟨4,4,[]⟩,⟨5,0,[]⟩,⟨6,3,[]⟩,⟨7,2,[]⟩,⟨9,4,[]⟩,⟨11,4,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨49,0,[]⟩,⟨51,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨57,0,[]⟩,⟨59,0,[]⟩,⟨61,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00021

namespace NOTTKernel.R00021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00021

namespace NOTTKernel.R00021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00021

namespace NOTTKernel.R00021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00021

namespace NOTTKernel.R00021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00021

namespace NOTTKernel.R00021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00021

namespace NOTTKernel.R00021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,0,1,1,17],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00021
