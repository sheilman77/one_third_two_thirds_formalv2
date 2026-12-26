import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01852
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048691714799,[],[[50887181371800000,4,3,4],[38662536230050000,7,4,5],[22744487132470000000,1,6],[1598760869015000000000,5,5,6],[1758620940272000,13,2,4,5],[69559592570000000,1,0],[69559592570000000,1,1],[69559592570000000,1,2],[69559592570000000,1,3],[69559592570000000,1,4],[69559592570000000,1,5]]⟩
def wire : List Int := (([7,2,-15331470246774,27,0,0,0,2316184468787,0,0,1,1,0,2346274377569,0,1,0,-30089908782,2,1,1,4905992584582,0,1,0,-2589808115795,3,2,1,4936082493364,0,2,2,-60179817564,1,-5179616231590,5,2,1,580697478040,0,1,1,3531153799058,7,3,1,3170505593835] ++ ([0,2,5,-7769424347385,3,5296730698587,9,2,1,1793400736556,0,1,1,1105747282026,11,3,1,4383208852351,0,2,9,-7769424347385,3,1658620923039,13,3,1,27823837027,0,2,9,5296730698587,5,1658620923039,15,4,1,2617631952822,0,3,13,-10359232463180,11,7062307598116,7,2211494564052,18,2] ++ [1,2302272550274,0,1,2,5207440068616,19,3,1,2332362459056,0,2,18,-90269726346,3,7811160102924,23,4,1,566785559527,0,2,19,7062307598116,7,10414880137232,27,4,1,1779488818043,0,2,19,2211494564052,11,10414880137232,31,5,1,13911918514,0,3,27,8827884497645,23,2764368205065,15,13018600171540])) ++ ([34,2,1,5567768510300,0,1,2,-1323551851436,35,3,1,5597858419082,0,2,34,-90269726346,3,-1985327777154,39,4,1,3832281519553,0,2,35,7062307598116,7,-2647103702872,43,4,1,5044984778069,0,2,35,2211494564052,11,-2647103702872,47,5,1,3279407878540,0,3,43,8827884497645,39,2764368205065] ++ ([15,-3308879628590,50,3,1,2964048475992,0,2,34,7811160102924,18,-1985327777154,51,4,1,2994138384774,0,3,50,-120359635128,35,10414880137232,19,-2647103702872,55,5,1,1228561485245,0,3,51,8827884497645,39,13018600171540,23,-3308879628590,59,5,1,2441264743761,0,3,51,2764368205065,43,13018600171540,27,-3308879628590] ++ [63,6,1,675687844232,0,4,59,10593461397174,55,3317241846078,47,15622320205848,31,-3970655554308,111,6,1,2603720034308,0,1,47,4054127065392,127,7,1,0,0,2,111,18226040240156,63,4729814909624])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,111,127],27,127,-15331470246774,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2316184468787,0,8578211876991,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,111,127]⟩] [⟨1,2346274377569,0,8608301785773,[(0, -30089908782)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,111,127]⟩]) (HAppend.hAppend [⟨2,4905992584582,0,15703005500767,[(0, -2589808115795)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,111,127]⟩] (HAppend.hAppend [⟨3,4936082493364,0,18396995261421,[(2, -60179817564),(1, -5179616231590)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,580697478040,0,5077147986715,[(1, 3531153799058)],[5,7,13,15,23,31,39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3170505593835,0,13938407697613,[(5, -7769424347385),(3, 5296730698587)],[7,15,23,31,39,47,55,63,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1793400736556,0,8715257762263,[(1, 1105747282026)],[9,11,13,15,27,31,43,47,59,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4383208852351,0,20001923990193,[(9, -7769424347385),(3, 1658620923039)],[11,15,27,31,43,47,59,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,27823837027,0,3418527063676,[(9, 5296730698587),(5, 1658620923039)],[13,15,31,47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2617631952822,0,13777759526856,[(13, -10359232463180),(11, 7062307598116),(7, 2211494564052)],[15,31,47,63,111,127]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,2302272550274,0,10495565432151,[(2, 5207440068616)],[18,19,23,27,31,50,51,55,59,63,127]⟩] (HAppend.hAppend [⟨11,2332362459056,0,10585835158497,[(18, -90269726346),(3, 7811160102924)],[19,23,27,31,51,55,59,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,566785559527,0,3523527560381,[(19, 7062307598116),(7, 10414880137232)],[23,31,55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1779488818043,0,9587043852961,[(19, 2211494564052),(11, 10414880137232)],[27,31,59,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,13911918514,0,759159355316,[(27, 8827884497645),(23, 2764368205065),(15, 13018600171540)],[31,63,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨15,5567768510300,0,24565741721143,[(2, -1323551851436)],[34,35,39,43,47,50,51,55,59,63,111,127]⟩] (HAppend.hAppend [⟨16,5597858419082,0,27289821390579,[(34, -90269726346),(3, -1985327777154)],[35,39,43,47,51,55,59,63,111,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,3832281519553,0,21065656927242,[(35, 7062307598116),(7, -2647103702872)],[39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,5044984778069,0,28341876478338,[(35, 2211494564052),(11, -2647103702872)],[43,47,59,63,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,3279407878540,0,20352135115472,[(43, 8827884497645),(39, 2764368205065),(15, -3308879628590)],[47,63,111,127]⟩] (List.replicate 2 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,2964048475992,0,16754581618219,[(34, 7811160102924),(18, -1985327777154)],[50,51,55,59,63,127]⟩] (HAppend.hAppend [⟨21,2994138384774,0,16874941253347,[(50, -120359635128),(35, 10414880137232),(19, -2647103702872)],[51,55,59,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨22,1228561485245,0,8047056755702,[(51, 8827884497645),(39, 13018600171540),(23, -3308879628590)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,2441264743761,0,15323276306798,[(51, 2764368205065),(43, 13018600171540),(27, -3308879628590)],[59,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨24,675687844232,0,4729814909624,[(59, 10593461397174),(55, 3317241846078),(47, 15622320205848),(31, -3970655554308)],[63,127]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨25,2603720034308,0,18226040240156,[(47, 4054127065392)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(111, 18226040240156),(63, 4729814909624)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,111]⟩
def initial : Sparse.Cells := [(26, 100, 431640612546850),(25, 20, -209100169039690),(24, 80, -102165215986500),(23, 20, -195651545335320),(22, 20, -98635284654040),(21, 8, -100603038593032),(20, 2, -26132836182188),(19, 20, -290182710347530),(18, 6, -120365847420514),(17, 6, -96111782250194),(16, 3, -61828390061938),(15, 1, -19244830214005),(14, 20, -28943033545450),(13, 6, -55055928219994),(12, 6, -30801863049674),(11, 3, -35704422381730),(10, 1, -12713838293953),(9, 8, -116787559864362),(8, 2, -19130867608402),(7, 3, -57230629942116),(6, 1, -14255812873530),(5, 3, -47529003873988),(4, 1, -11830406356498),(3, 2, -38522634567279),(2, 1, -17921278362569),(1, 1, -15361560155556),(0, 1, -15331470246774)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,10,[]⟩,⟨7,2,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,0,[]⟩,⟨18,3,[]⟩,⟨19,2,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01852

namespace NOTTKernel.R01852
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01852

namespace NOTTKernel.R01852
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01852

namespace NOTTKernel.R01852
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01852

namespace NOTTKernel.R01852
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01852

namespace NOTTKernel.R01852
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01852

namespace NOTTKernel.R01852
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01852
