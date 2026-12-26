import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05597
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,2,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10075363276607,[],[[38459644912150000,7,4,5],[30770177543920000,7,5,6],[15479292867720000000,1,7],[1538508877196000000000,5,6,7],[94204095760000000,1,0],[94204095760000000,1,1],[94204095760000000,1,2],[94204095760000000,1,3],[94204095760000000,1,4],[94204095760000000,1,5],[94204095760000000,1,6]]⟩
def wire : List Int := (([8,2,-12535680366429,28,0,0,0,1613872153802,0,0,1,1,0,1604451744226,0,1,0,9420409576,2,1,1,3907753384277,0,1,0,-2293881230475,3,2,1,3898332974701,0,2,2,18840819152,1,-4587762460950,5,2,1,1595031334650,0,1,1,18840819152,7,3,1,4844827039417] ++ ([0,2,5,-9749387114301,3,-2839482194148,9,2,1,1595031334650,0,1,1,18840819152,11,3,1,3888912565125,0,2,9,-6881643691425,3,28261228728,13,3,1,1585610925074,0,2,9,28261228728,5,28261228728,15,4,1,4835406629841,0,3,13,-12999182819068,11,-3785976258864,7,37681638304,23,4] ++ [1,33527664335,0,1,7,19245197500328,31,5,1,24107254759,0,2,23,47102047880,15,24056496875410,39,4,1,4839560603810,0,1,7,21065742428,47,5,1,4830140194234,0,2,39,47102047880,15,26332178035,55,5,1,28261228728,0,2,39,24056496875410,23,26332178035,63,6,1,18840819152])) ++ ([0,3,55,56522457456,47,28867796250492,31,31598613642,66,2,1,3898332974701,0,1,2,18840819152,67,3,1,3888912565125,0,2,66,28261228728,3,28261228728,71,4,1,4835406629841,0,2,67,-3785976258864,7,37681638304,75,4,1,3879492155549,0,2,67,37681638304,11,37681638304,79,5] ++ ([1,4825986220265,0,3,75,-4732470323580,71,47102047880,15,47102047880,87,5,1,24107254759,0,2,71,24056496875410,23,47102047880,95,6,1,14686845183,0,3,87,56522457456,79,28867796250492,31,56522457456,103,5,1,4830140194234,0,2,71,26332178035,39,47102047880,111,6,1,4820719784658,0,3] ++ [103,56522457456,79,31598613642,47,56522457456,119,6,1,18840819152,0,3,103,28867796250492,87,31598613642,55,56522457456,127,7,1,9420409576,0,4,119,65942867032,111,33679095625574,95,36865049249,63,65942867032,255,8,1,0,0,1,127,75363276608])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,255],28,255,-12535680366429,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1613872153802,0,9739924445948,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend [⟨1,1604451744226,0,9730504036372,[(0, 9420409576)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,255]⟩] [⟨2,3907753384277,0,16640408956525,[(0, -2293881230475)],[2,3,7,11,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend [⟨3,3898332974701,0,16621568137373,[(2, 18840819152),(1, -4587762460950)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1595031334650,0,9711663217220,[(1, 18840819152)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4844827039417,0,19461050331521,[(5, -9749387114301),(3, -2839482194148)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1595031334650,0,11254326068383,[(1, 18840819152)],[9,11,13,15,31,47,63,75,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3888912565125,0,20439271399859,[(9, -6881643691425),(3, 28261228728)],[11,15,31,47,63,75,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1585610925074,0,11226064839655,[(9, 28261228728),(5, 28261228728)],[13,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4835406629841,0,24225247658723,[(13, -12999182819068),(11, -3785976258864),(7, 37681638304)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,33527664335,0,215852831193,[(7, 19245197500328)],[23,31,55,63,87,95,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,24107254759,0,168750783313,[(23, 47102047880),(15, 24056496875410)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4839560603810,0,24254325476506,[(7, 21065742428)],[39,47,55,63,103,111,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4830140194234,0,29009102394132,[(39, 47102047880),(15, 26332178035)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,28261228728,0,197828601096,[(39, 24056496875410),(23, 26332178035)],[55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,18840819152,0,141306143640,[(55, 56522457456),(47, 28867796250492),(31, 31598613642)],[63,127,255]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨16,3898332974701,0,20467532628587,[(2, 18840819152)],[66,67,71,75,79,87,95,103,111,119,127,255]⟩] [⟨17,3888912565125,0,20439271399859,[(66, 28261228728),(3, 28261228728)],[67,71,75,79,87,95,103,111,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,4835406629841,0,24225247658723,[(67, -3785976258864),(7, 37681638304)],[71,79,87,95,103,111,119,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,3879492155549,0,24247554252769,[(67, 37681638304),(11, 37681638304)],[75,79,95,111,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨20,4825986220265,0,28980024576349,[(75, -4732470323580),(71, 47102047880),(15, 47102047880)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,24107254759,0,168750783313,[(71, 24056496875410),(23, 47102047880)],[87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,14686845183,0,112228325857,[(87, 56522457456),(79, 28867796250492),(31, 56522457456)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4830140194234,0,29009102394132,[(71, 26332178035),(39, 47102047880)],[103,111,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4820719784658,0,33754458902182,[(103, 56522457456),(79, 31598613642),(47, 56522457456)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,18840819152,0,141306143640,[(103, 28867796250492),(87, 31598613642),(55, 56522457456)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,9420409576,0,75363276608,[(119, 65942867032),(111, 33679095625574),(95, 36865049249),(63, 65942867032)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨27,0,0,0,[(127, 75363276608)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127]⟩
def initial : Sparse.Cells := [(27, 132, 972056401425190),(26, 132, 962108448912934),(25, 24, 118105130434039),(24, 40, -824749097722084),(23, 9, -177254095381375),(22, 40, 203741951325566),(21, 9, 24599288076575),(20, 20, -416492708001180),(19, 6, -97681874024524),(18, 6, -117756077984656),(17, 3, -46650680287123),(16, 1, -14810720777752),(15, 28, 112943008796829),(14, 6, 10326249216897),(13, 11, -232764715761489),(12, 3, -59797316608569),(11, 11, 17148997091211),(10, 3, -2124921334869),(9, 8, -173319362720840),(8, 2, -24958315817946),(7, 3, -51257283567225),(6, 1, -12507419137701),(5, 3, -59860513835853),(4, 1, -12507419137701),(3, 2, -31924743195555),(2, 1, -14829561596904),(1, 1, -12526259956853),(0, 1, -12535680366429)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,22,[1]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05597

namespace NOTTKernel.R05597
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05597

namespace NOTTKernel.R05597
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05597

namespace NOTTKernel.R05597
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05597

namespace NOTTKernel.R05597
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05597

namespace NOTTKernel.R05597
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05597

namespace NOTTKernel.R05597
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,2,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05597
