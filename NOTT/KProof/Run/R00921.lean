import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00921
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043726786721,[],[[131208068849300000,4,3,4],[43439596557540000,7,4,5],[1958175231093000000000,5,5,7],[119289221233050000000,25,7,20,173],[54658483400000000,1,0],[54658483400000000,1,1],[54658483400000000,1,2],[54658483400000000,1,3],[54658483400000000,1,4],[54658483400000000,1,5],[54658483400000000,1,6],[54658483400000000,1,7]]⟩
def wire : List Int := (([8,4,-18935815914472,28,0,0,0,2429511211378,0,0,1,1,1,2519564837161,0,1,0,-90053625783,2,1,1,2424045363038,0,1,0,5465848340,3,2,1,5551965392352,0,2,2,-6255840058628,1,-6064801110382,5,2,1,2514098988821,0,1,1,10931696680,7,3,1,5642019018135] ++ ([0,2,5,-9383760087942,3,-270160877349,9,2,1,1106498826206,0,1,1,2826132021910,11,3,1,4138899381397,0,2,9,-9097201665573,3,4239198032865,13,3,1,1101032977866,0,2,9,16397545020,5,4239198032865,15,4,1,4228953007180,0,3,13,-12511680117256,11,-360214503132,7,5652264043820,23,4] ++ [1,1429463555975,0,1,7,16850221848640,31,5,1,16397545020,0,2,23,7065330054775,15,21062777310800,35,3,1,5974108737580,0,1,3,-1266430035684,39,4,1,6064162363363,0,2,35,-360214503132,7,-1688573380912,43,4,1,4561042726625,0,2,35,5652264043820,11,-1688573380912,47,5,1,4651096352408])) ++ ([0,3,43,-450268128915,39,7065330054775,15,-2110716726140,55,5,1,1851606901203,0,2,39,21062777310800,23,-2110716726140,63,6,1,438540890248,0,3,55,8478396065730,47,25275332772960,31,-2532860071368,87,5,1,1423997707635,0,1,23,27329241700,95,6,1,10931696680,0,2,87,8478396065730,31,32795090040] ++ ([119,6,1,1846141052863,0,2,87,-2532860071368,55,32795090040,127,7,1,433075041908,0,3,119,9891462076685,95,-2955003416596,63,38260938380,167,5,1,5631087321455,0,1,39,2165375209540,175,6,1,4218021310500,0,2,167,8478396065730,47,2598450251448,183,6,1,1418531859295,0,2,167,25275332772960] ++ [55,2598450251448,191,7,1,5465848340,0,3,183,9891462076685,175,29487888235120,63,3031525293356,247,7,1,1413066010955,0,2,183,38260938380,119,3031525293356,255,8,1,0,0,3,247,11304528087640,191,43726786720,127,3464600335264])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,167,175,183,191,247,255],28,255,-18935815914472,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2429511211378,0,11845965143399,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (HAppend.hAppend [⟨1,2519564837161,0,11936018769182,[(0, -90053625783)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] [⟨2,2424045363038,0,17931942976146,[(0, 5465848340)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩])) (HAppend.hAppend [⟨3,5551965392352,0,24187783034774,[(2, -6255840058628),(1, -6064801110382)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2514098988821,0,13332687235117,[(1, 10931696680)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5642019018135,0,24457943912123,[(5, -9383760087942),(3, -270160877349)],[7,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1106498826206,0,9109886747272,[(1, 2826132021910)],[9,11,13,15,31,43,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4138899381397,0,21244954816376,[(9, -9097201665573),(3, 4239198032865)],[11,15,31,43,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1101032977866,0,9093489202252,[(9, 16397545020),(5, 4239198032865)],[13,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4228953007180,0,21605169319508,[(13, -12511680117256),(11, -360214503132),(7, 5652264043820)],[15,31,47,63,95,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1429463555975,0,7607722063483,[(7, 16850221848640)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,16397545020,0,542392008708,[(23, 7065330054775),(15, 21062777310800)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,5974108737580,0,32256210953474,[(3, -1266430035684)],[35,39,43,47,55,63,119,127,167,175,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,6064162363363,0,32616425456606,[(35, -360214503132),(7, -1688573380912)],[39,47,55,63,119,127,167,175,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,4561042726625,0,27900316724121,[(35, 5652264043820),(11, -1688573380912)],[43,47,63,127,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,4651096352408,0,28350584853036,[(43, -450268128915),(39, 7065330054775),(15, -2110716726140)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,1851606901203,0,11553648145806,[(39, 21062777310800),(23, -2110716726140)],[55,63,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,438540890248,0,3075252080076,[(55, 8478396065730),(47, 25275332772960),(31, -2532860071368)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,1423997707635,0,8987992984398,[(23, 27329241700)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,10931696680,0,509596918668,[(87, 8478396065730),(31, 32795090040)],[95,127,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨20,1846141052863,0,13356062411949,[(87, -2532860071368),(55, 32795090040)],[119,127,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,433075041908,0,3464600335264,[(119, 9891462076685),(95, -2955003416596),(63, 38260938380)],[127,255]⟩] (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨22,5631087321455,0,35210521636365,[(39, 2165375209540)],[167,175,183,191,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4218021310500,0,29531615021840,[(167, 8478396065730),(47, 2598450251448)],[175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,1418531859295,0,9935188863405,[(167, 25275332772960),(55, 2598450251448)],[183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,5465848340,0,43726786720,[(183, 9891462076685),(175, 29487888235120),(63, 3031525293356)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨26,1413066010955,0,11304528087640,[(183, 38260938380),(119, 3031525293356)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(247, 11304528087640),(191, 43726786720),(127, 3464600335264)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,167,175,183,191,247]⟩
def initial : Sparse.Cells := [(27, 159, 682490563463269),(26, 24, -116886342786791),(25, 73, 392469997444382),(24, 13, -47315837530782),(23, 23, -459526856739286),(22, 5, -126984874409677),(21, 62, -82399041514610),(20, 11, -103414675681865),(19, 14, -28171875019609),(18, 3, -28583227190592),(17, 37, -19664180544387),(16, 8, -67495228997489),(15, 18, -421706067184323),(14, 5, -113666316795446),(13, 5, -137811750457377),(12, 2, -52809720846765),(11, 11, -25384582016647),(10, 3, -28665214915692),(9, 8, -186417575751680),(8, 2, -30959079784035),(7, 3, -67095403893585),(6, 1, -16199737518345),(5, 3, -79215880461612),(4, 1, -19014937843575),(3, 2, -50276860775397),(2, 1, -18930350066132),(1, 1, -19025869540255),(0, 1, -18935815914472)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,10,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,10,[]⟩,⟨11,4,[]⟩,⟨13,6,[]⟩,⟨15,3,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00921

namespace NOTTKernel.R00921
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00921

namespace NOTTKernel.R00921
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00921

namespace NOTTKernel.R00921
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00921

namespace NOTTKernel.R00921
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00921

namespace NOTTKernel.R00921
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00921

namespace NOTTKernel.R00921
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00921
