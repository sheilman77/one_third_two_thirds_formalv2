import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,95,479],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005660302330,[],[[369202378240500000,4,5,6],[6307976217595000000,27,10450],[5660302330000000,1,0],[5660302330000000,1,1],[5660302330000000,1,2],[5660302330000000,1,3],[5660302330000000,1,4],[5660302330000000,1,5],[5660302330000000,1,6],[5660302330000000,1,7],[5660302330000000,1,8],[5660302330000000,1,9]]⟩
def wire : List Int := (([10,6,-64521353108880,28,0,0,0,6313636519923,-37847857305570,0,1,1,0,6313070489690,-37847857305570,1,0,566030233,2,1,1,6313070489690,0,1,0,566030233,3,2,1,6312504459457,0,2,2,1132060466,1,1132060466,5,2,1,6312504459457,-37847857305570,1,1,1132060466,7,3,1,6580717760584] ++ ([0,2,5,-804639903381,3,-804639903381,9,2,1,6312504459457,-37847857305570,1,1,1132060466,11,3,1,6311938429224,0,2,9,1698090699,3,1698090699,13,3,1,6311938429224,-37847857305570,2,9,1698090699,5,1698090699,15,4,1,6580151730351,0,3,13,-1072853204508,11,-1072853204508,7,2264120932,23,4] ++ [1,6580151730351,0,1,7,2264120932,31,5,1,6848365031478,0,2,23,-1341066505635,15,-1341066505635,39,4,1,2619348616587,0,1,7,15845476575988,47,5,1,2618782586354,0,2,39,2830151165,15,19806845719985,55,5,1,2618782586354,0,2,39,2830151165,23,19806845719985,63,6,1,2886995887481])) ++ ([0,3,55,-1609279806762,47,-1609279806762,31,23768214863982,95,6,1,10271043452291,0,1,31,-20536070524878,127,7,1,6309674308294,0,2,95,27729584007979,63,-23958748945691,159,6,1,6847799001245,0,1,31,3396181398,191,7,1,2886429857248,0,2,159,27729584007979,63,3962211631,223,7,1,10270477422058] ++ ([0,2,159,-23958748945691,95,3962211631,255,8,1,6309108278061,0,3,223,31690953151976,191,-27381427366504,127,4528241864,351,7,1,10270477422058,0,1,95,3962211631,383,8,1,6309108278061,0,2,351,31690953151976,127,4528241864,479,8,1,10269911391825,0,2,351,4528241864,223,4528241864,511,9] ++ [1,6308542247828,0,3,479,35652322295973,383,5094272097,255,5094272097,991,9,1,3961369143997,0,1,479,56776880230452,1023,10,1,0,0,2,991,39613691439970,511,63085422478280])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,991,1023],28,1023,-64521353108880,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,6313636519923,-37847857305570,49149136703213,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,991,1023]⟩] (HAppend.hAppend [⟨1,6313070489690,-37847857305570,49148570672980,[(0, 566030233)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,991,1023]⟩] [⟨2,6313070489690,0,49148570672980,[(0, 566030233)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,991,1023]⟩])) (HAppend.hAppend [⟨3,6312504459457,0,49147438612514,[(2, 1132060466),(1, 1132060466)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6312504459457,-37847857305570,49147438612514,[(1, 1132060466)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6580717760584,0,49952078515895,[(5, -804639903381),(3, -804639903381)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,991,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,6312504459457,-37847857305570,52839462394918,[(1, 1132060466)],[9,11,13,15,31,47,63,95,127,159,191,223,255,351,383,479,511,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6311938429224,0,52837764304219,[(9, 1698090699),(3, 1698090699)],[11,15,31,47,63,95,127,159,191,223,255,351,383,479,511,991,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6311938429224,-37847857305570,52837764304219,[(9, 1698090699),(5, 1698090699)],[13,15,31,47,63,95,127,159,191,223,255,351,383,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6580151730351,0,53910617508727,[(13, -1072853204508),(11, -1072853204508),(7, 2264120932)],[15,31,47,63,95,127,159,191,223,255,351,383,479,511,991,1023]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6580151730351,0,53910617508727,[(7, 2264120932)],[23,31,55,63,95,127,159,191,223,255,351,383,479,511,991,1023]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,6848365031478,0,59481266459486,[(23, -1341066505635),(15, -1341066505635)],[31,63,95,127,159,191,223,255,351,383,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2619348616587,0,34106601939907,[(7, 15845476575988)],[39,47,55,63,127,191,255,383,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2618782586354,0,34103771788742,[(39, 2830151165),(15, 19806845719985)],[47,63,127,191,255,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2618782586354,0,34103771788742,[(39, 2830151165),(23, 19806845719985)],[55,63,127,191,255,383,511,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,2886995887481,0,35713051595504,[(55, -1609279806762),(47, -1609279806762),(31, 23768214863982)],[63,127,191,255,383,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨16,10271043452291,0,90824629000220,[(31, -20536070524878)],[95,127,223,255,351,383,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,6309674308294,0,63095044992241,[(95, 27729584007979),(63, -23958748945691)],[127,255,383,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,6847799001245,0,63438673391852,[(31, 3396181398)],[159,191,223,255,479,511,991,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,2886429857248,0,35709089383873,[(159, 27729584007979),(63, 3962211631)],[191,255,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,10270477422058,0,94781469902353,[(159, -23958748945691),(95, 3962211631)],[223,255,479,511,991,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6309108278061,0,63090516750377,[(223, 31690953151976),(191, -27381427366504),(127, 4528241864)],[255,511,1023]⟩] (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨22,10270477422058,0,94781469902353,[(95, 3962211631)],[351,383,479,511,991,1023]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,6309108278061,0,63090516750377,[(351, 31690953151976),(127, 4528241864)],[383,511,1023]⟩] (List.replicate 95 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,10269911391825,0,96390571670422,[(351, 4528241864),(223, 4528241864)],[479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,6308542247828,0,63085422478280,[(479, 35652322295973),(383, 5094272097),(255, 5094272097)],[511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 479 (default : Site)) [⟨26,3961369143997,0,39613691439970,[(479, 56776880230452)],[991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(991, 39613691439970),(511, 63085422478280)],[1023]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,991]⟩
def initial : Sparse.Cells := [(27, 216, 143592828412935),(26, 33, -1045342684789374),(25, 183, -11662948617841941),(24, 33, -2918979732394290),(23, 50, -3237480583505168),(22, 11, -960491158471432),(21, 100, -6683779078524142),(20, 22, -1958638005904370),(19, 39, -1728876464964116),(18, 11, -734600609030337),(17, 39, -2625766511138168),(16, 11, -960534742799373),(15, 28, -1299412221947216),(14, 6, -284973519825162),(13, 11, -513893341885187),(12, 3, -148436455036722),(11, 11, -734637967025715),(10, 3, -195966092401890),(9, 8, -523920143061840),(8, 2, -204731628466104),(7, 3, -193553870782446),(6, 1, -102367512323751),(5, 3, -195972884764686),(4, 1, -102367512323751),(3, 2, -129039310036362),(2, 1, -64520787078647),(1, 1, -102368644384217),(0, 1, -102369210414450)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,24,[]⟩,⟨3,17,[]⟩]
def batchB002 : List Choice := [⟨5,79,[]⟩,⟨7,15,[]⟩]
def batchB004 : List Choice := [⟨9,56,[]⟩,⟨11,7,[]⟩,⟨13,19,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,6,[]⟩,⟨31,4,[]⟩,⟨39,20,[]⟩,⟨47,8,[]⟩,⟨55,8,[]⟩,⟨63,4,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 batchB008))⟩
end NOTTKernel.R06189

namespace NOTTKernel.R06189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06189

namespace NOTTKernel.R06189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06189

namespace NOTTKernel.R06189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06189

namespace NOTTKernel.R06189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06189

namespace NOTTKernel.R06189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06189

namespace NOTTKernel.R06189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06189

namespace NOTTKernel.R06189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06189

namespace NOTTKernel.R06189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 passB008))
end NOTTKernel.R06189

namespace NOTTKernel.R06189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,95,479],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06189
