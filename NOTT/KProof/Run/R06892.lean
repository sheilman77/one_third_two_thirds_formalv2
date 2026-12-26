import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06892
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,37],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026491025648,[],[[235277777420600000,4,3,4],[38236111128970000,7,4,5],[1470833338691000000000,5,5,7],[117638888710300000000,25,7,20,173],[33113782060000000,1,0],[33113782060000000,1,1],[33113782060000000,1,2],[33113782060000000,1,3],[33113782060000000,1,4],[33113782060000000,1,5],[33113782060000000,1,6],[33113782060000000,1,7]]⟩
def wire : List Int := (([8,1,-18317933848556,26,0,0,0,2379268799851,0,0,1,1,1,2375957421645,0,1,0,3311378206,2,1,1,2375957421645,0,1,0,3311378206,3,2,1,2543928265402,0,2,2,-335941687514,1,-335941687514,5,2,1,4965120146204,0,1,1,-5178325449118,7,3,1,5133090989961] ++ ([0,2,5,-503912531271,3,-7767488173677,11,3,1,16556891028,0,1,3,7582114123122,15,4,1,2605719615587,0,2,11,-10356650898236,7,10109485497496,21,3,1,2369334665235,0,1,5,7787356442907,23,4,1,2537305508992,0,2,21,-671883375028,7,10383141923876,31,5,1,9934134618,0,2] ++ [23,12636856871870,15,12978927404845,37,3,1,5843753203513,0,1,5,-2635899171927,39,4,1,6011724047270,0,2,37,-671883375028,7,-3514532229236,47,5,1,3484352672896,0,2,39,12636856871870,15,-4393165286545,53,4,1,3247967722544,0,2,37,10383141923876,21,-3514532229236,55,5,1,3415938566301,0,3])) ++ ([53,-839854218785,39,12978927404845,23,-4393165286545,63,6,1,888567191927,0,3,55,15164228246244,47,15574712885814,31,-5271798343854,95,6,1,6622756412,0,1,31,19868269236,127,7,1,885255813721,0,2,95,-6150431401163,63,23179647442,165,4,1,4958497389792,0,1,37,3541023254884,167,5,1,5126468233549] ++ ([0,2,165,-839854218785,39,4426279068605,175,6,1,2599096859175,0,2,167,15164228246244,47,5311534882326,181,5,1,2362711908823,0,2,165,12978927404845,53,4426279068605,183,6,1,2530682752580,0,3,181,-1007825062542,167,15574712885814,55,5311534882326,191,7,1,3311378206,0,3,183,17691599620618,175,18170498366783] ++ [63,6196790696047,255,8,1,0,0,2,191,26491025648,127,7082046509768])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,165,167,175,181,183,191,255],26,255,-18317933848556,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2379268799851,0,10823243698264,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,165,167,175,181,183,191,255]⟩] (HAppend.hAppend [⟨1,2375957421645,0,10819932320058,[(0, 3311378206)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,165,167,175,181,183,191,255]⟩] [⟨2,2375957421645,0,10819932320058,[(0, 3311378206)],[2,3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩])) (HAppend.hAppend [⟨3,2543928265402,0,11155874007572,[(2, -335941687514),(1, -335941687514)],[3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4965120146204,0,20703813317590,[(1, -5178325449118)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,165,167,175,181,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5133090989961,0,23971482173587,[(5, -503912531271),(3, -7767488173677)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,16556891028,0,3573759884450,[(3, 7582114123122)],[11,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2605719615587,0,13930410782686,[(11, -10356650898236),(7, 10109485497496)],[15,31,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2369334665235,0,12916456874683,[(5, 7787356442907)],[21,23,31,53,55,63,95,127,181,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2537305508992,0,13588340249711,[(21, -671883375028),(7, 10383141923876)],[23,31,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,9934134618,0,951483377841,[(23, 12636856871870),(15, 12978927404845)],[31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,5843753203513,0,30930797673030,[(5, -2635899171927)],[37,39,47,53,55,63,127,165,167,175,181,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,6011724047270,0,34366437372784,[(37, -671883375028),(7, -3514532229236)],[39,47,55,63,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3484352672896,0,21797994607509,[(39, 12636856871870),(15, -4393165286545)],[47,63,127,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,3247967722544,0,20547655749154,[(37, 10383141923876),(21, -3514532229236)],[53,55,63,127,181,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,3415938566301,0,21387509967939,[(53, -839854218785),(39, 12978927404845),(23, -4393165286545)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,888567191927,0,6223281721695,[(55, 15164228246244),(47, 15574712885814),(31, -5271798343854)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,6622756412,0,931615108605,[(31, 19868269236)],[95,127,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨18,885255813721,0,7082046509768,[(95, -6150431401163),(63, 23179647442)],[127,255]⟩] (HAppend.hAppend (List.replicate 37 (default : Site)) [⟨19,4958497389792,0,29689192988569,[(37, 3541023254884)],[165,167,175,181,183,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,5126468233549,0,33292803532080,[(165, -839854218785),(39, 4426279068605)],[167,175,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,2599096859175,0,18196989392431,[(167, 15164228246244),(47, 5311534882326)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨22,2362711908823,0,16710265583724,[(165, 12978927404845),(53, 4426279068605)],[181,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,2530682752580,0,17718090646266,[(181, -1007825062542),(167, 15574712885814),(55, 5311534882326)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,3311378206,0,26491025648,[(183, 17691599620618),(175, 18170498366783),(63, 6196790696047)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(191, 26491025648),(127, 7082046509768)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,165,167,175,181,183,191]⟩
def initial : Sparse.Cells := [(25, 97, 251856027280505),(24, 60, 223826886937734),(23, 18, -206197378451316),(22, 3, -35722167167772),(21, 14, -171225300577160),(20, 5, -119899854048828),(19, 1, -22587823836511),(18, 37, -235596042057525),(17, 9, -35794845746242),(16, 28, -145096343829192),(15, 10, -178540795299420),(14, 2, -34965828873316),(13, 9, -174950401700486),(12, 4, -114177292267952),(11, 1, -26128847091395),(10, 9, -35973660169366),(9, 4, -62061014193782),(8, 1, -15705591476561),(7, 5, -89354710487289),(6, 2, -22136900069484),(5, 3, -76832965113821),(4, 1, -23492947919468),(3, 2, -37301128315728),(2, 1, -18314622470350),(1, 1, -18314622470350),(0, 1, -18317933848556)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,23,[]⟩,⟨2,27,[]⟩,⟨3,20,[]⟩,⟨5,7,[]⟩,⟨7,7,[]⟩]
def batchB005 : List Choice := [⟨11,24,[]⟩,⟨15,8,[]⟩,⟨21,13,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨165,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨181,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R06892

namespace NOTTKernel.R06892
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06892

namespace NOTTKernel.R06892
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06892

namespace NOTTKernel.R06892
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06892

namespace NOTTKernel.R06892
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06892

namespace NOTTKernel.R06892
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06892

namespace NOTTKernel.R06892
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R06892

namespace NOTTKernel.R06892
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,37],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06892
