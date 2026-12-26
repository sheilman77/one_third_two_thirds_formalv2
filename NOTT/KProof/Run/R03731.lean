import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,13,79],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022049143248,[],[[30849231297600000,7,4,5],[345753843512000000,4,5,6],[127064537491000000000,5,3,6],[33332300405350000000,1,7],[27561429060000000,1,0],[27561429060000000,1,1],[27561429060000000,1,2],[27561429060000000,1,3],[27561429060000000,1,4],[27561429060000000,1,5],[27561429060000000,1,6]]⟩
def wire : List Int := (([8,2,-28930064833166,28,0,0,0,3352523040874,0,0,1,1,0,3476831435459,0,1,0,-124308394585,2,1,1,4368233339947,0,1,0,-1015710299073,3,2,1,4492541734532,0,2,2,-248616789170,1,-2031420598146,5,2,1,3474075292553,0,1,1,5512285812,7,3,1,4489785591626] ++ ([0,2,5,-3047130897219,3,8268428718,9,2,1,3219946217571,0,1,1,513770435776,11,3,1,4235656516644,0,2,9,-3047130897219,3,770655653664,13,3,1,3468898872742,0,2,9,-746857965513,5,15529259433,15,4,1,4484609171815,0,3,13,-4062841196292,11,-995810620684,7,20705679244,23,4] ++ [1,635348675059,0,1,7,15417747666268,31,5,1,630172255248,0,2,23,25882099055,15,19272184582835,34,2,1,3741153093605,0,1,2,1254160492684,35,3,1,3865461488190,0,2,34,-372925183755,3,1881240739026,39,4,1,3862705345284,0,2,35,11024571624,7,2508320985368,43,4,1,3608576270302])) ++ ([0,2,35,1027540871552,11,2508320985368,47,5,1,3857528925473,0,3,43,-1244763275855,39,25882099055,15,3135401231710,55,5,1,8268428717,0,2,39,19272184582835,23,3135401231710,63,6,1,3092008906,0,3,55,31058518866,47,23126621499402,31,3762481478052,77,4,1,6799036904371,0,1,13,-13320552126516] ++ ([79,5,1,7814747203444,0,2,77,-5078551495365,15,-16650690158145,95,6,1,3960310286877,0,2,79,23126621499402,31,-19980828189774,111,6,1,7187666957102,0,2,79,3762481478052,47,-19980828189774,127,7,1,3333230040535,0,3,111,26981058415969,95,4389561724394,63,-23310966221403,207,6,1,4481517162909,0,1] ++ [79,19999380243210,223,7,1,627080246342,0,2,207,26981058415969,95,23332610283745,239,7,1,3854436916567,0,2,207,4389561724394,111,23332610283745,255,8,1,0,0,3,239,30835495332536,223,5016641970736,127,26665840324280])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,207,223,239,255],28,255,-28930064833166,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3352523040874,0,18773154513729,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3476831435459,0,18897462908314,[(0, -124308394585)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,207,223,239,255]⟩] [⟨2,4368233339947,0,21698733159269,[(0, -1015710299073)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,4492541734532,0,21947349948439,[(2, -248616789170),(1, -2031420598146)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3474075292553,0,18891950622502,[(1, 5512285812)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4489785591626,0,21939081519721,[(5, -3047130897219),(3, 8268428718)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3219946217571,0,21579841001959,[(1, 513770435776)],[9,11,13,15,31,43,47,63,77,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4235656516644,0,25393729543080,[(9, -3047130897219),(3, 770655653664)],[11,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3468898872742,0,22326698967472,[(9, -746857965513),(5, 15529259433)],[13,15,31,47,63,77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4484609171815,0,26389540163764,[(13, -4062841196292),(11, -995810620684),(7, 20705679244)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,635348675059,0,6521333853453,[(7, 15417747666268)],[23,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,630172255248,0,7117355580929,[(23, 25882099055),(15, 19272184582835)],[31,63,95,127,223,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3741153093605,0,22296216592447,[(2, 1254160492684)],[34,35,39,43,47,55,63,111,127,239,255]⟩] [⟨13,3865461488190,0,22669141776202,[(34, -372925183755),(3, 1881240739026)],[35,39,43,47,55,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,3862705345284,0,22658117204578,[(35, 11024571624),(7, 2508320985368)],[39,47,55,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,3608576270302,0,25236732326424,[(35, 1027540871552),(11, 2508320985368)],[43,47,63,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,3857528925473,0,26481495602279,[(43, -1244763275855),(39, 25882099055),(15, 3135401231710)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,8268428717,0,3385932621743,[(39, 19272184582835),(23, 3135401231710)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,3092008906,0,3354874102877,[(55, 31058518866),(47, 23126621499402),(31, 3762481478052)],[63,127,255]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6799036904371,0,46397322258518,[(13, -13320552126516)],[77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨20,7814747203444,0,51475873753883,[(77, -5078551495365),(15, -16650690158145)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,3960310286877,0,28349252254481,[(79, 23126621499402),(31, -19980828189774)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,7187666957102,0,53646898740249,[(79, 3762481478052),(47, -19980828189774)],[111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,3333230040535,0,26665840324280,[(111, 26981058415969),(95, 4389561724394),(63, -23310966221403)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4481517162909,0,31997700386705,[(79, 19999380243210)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,627080246342,0,5016641970736,[(207, 26981058415969),(95, 23332610283745)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,3854436916567,0,30835495332536,[(207, 4389561724394),(111, 23332610283745)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 30835495332536),(223, 5016641970736),(127, 26665840324280)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(27, 162, 334134056276638),(26, 40, -958862370278408),(25, 31, -140408124756564),(24, 10, -282388757031914),(23, 91, -2382122632592126),(22, 30, -1420347539002784),(21, 21, -617814767842985),(20, 10, -482382559464014),(19, 2, -84961896693026),(18, 40, -313134225581581),(17, 9, -94450934688700),(16, 20, -575973230523810),(15, 6, -167301266650976),(14, 6, -172383848150616),(13, 3, -86582244092564),(12, 1, -28691614639555),(11, 11, -146909313285477),(10, 3, -47106397730224),(9, 8, -254058038515098),(8, 2, -58320792439994),(7, 3, -91326608129172),(6, 1, -28540602791975),(5, 3, -93359640729028),(4, 1, -29048860941939),(3, 2, -61280185747306),(2, 1, -29945775132239),(1, 1, -29054373227751),(0, 1, -28930064833166)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,30,[]⟩,⟨3,28,[]⟩]
def batchB002 : List Choice := [⟨5,39,[]⟩,⟨7,30,[]⟩,⟨9,10,[]⟩,⟨11,8,[]⟩]
def batchB006 : List Choice := [⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,21,[]⟩,⟨31,4,[]⟩,⟨34,9,[]⟩,⟨35,8,[]⟩,⟨39,6,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R03731

namespace NOTTKernel.R03731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03731

namespace NOTTKernel.R03731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03731

namespace NOTTKernel.R03731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03731

namespace NOTTKernel.R03731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03731

namespace NOTTKernel.R03731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03731

namespace NOTTKernel.R03731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03731

namespace NOTTKernel.R03731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R03731

namespace NOTTKernel.R03731
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,13,79],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03731
